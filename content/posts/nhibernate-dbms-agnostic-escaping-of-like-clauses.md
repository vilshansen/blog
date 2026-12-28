---
title: "NHibernate DBMS-agnostic Escaping of LIKE Clauses"
date: 2020-05-31 # Adjust to original post date if desired
draft: false
tags: ["dotnet", "nhibernate", "sql", "oracle", "mssql"]
summary: "How MSSQL and Oracle handle escaping special characters in SQL LIKE clauses—and where NHibernate falls short."
---

All software developers struggle with MSSQL vs. Oracle idiosyncrasies at some point in their career. In this post I'll recount a recent personal experience I had where the particular idiosyncrasies of MSSQL and Oracle clashed, and where a not-quite-fixed bug prevented NHibernate from providing a solution to the problem.

But first, an explanation of the problem I needed to solve.

I was working on the functionality behind the search field in a user interface. The search terms entered by the user were (after being properly sanitised) converted into an SQL `SELECT` statement with a `LIKE` clause and was subsequently sent to the underlying DBMS to be executed. NHibernate handled the conversion behind the scenes.

Here is an example of a resulting SQL statement:

```sql
SELECT * FROM SomeTable WHERE Name LIKE '%UserQuery%';
```
Where UserQuery is the text entered by the user in the search field.

Now, suppose the underlying DBMS is MSSQL and some rows in the database contains the following strings in some VARCHAR fields:

```
Foo [number_1], Foo [number_2], Foo [number_3]
```

Now the user enters the following search string in the search field:

```
Foo [number_1]
```

Naïvely, I'd expect the search to be converted by NHibernate into the following SQL statement:

```sql
SELECT * FROM SomeTable WHERE Name LIKE '%Foo [number_1]%';
```

NHibernate did in fact convert the user query to this SQL statement, but that statement returns 0 rows (given the database contents above).

Why? Because the `_` (underscore) takes on a special meaning in a LIKE clause.

Underscore is interpreted as being part of a regular expression rather than being taken literally. Indeed, the four characters [ `^ _ %` all take on a special meaning for MSSQL, but only in a LIKE clause.

That's why you must escape occurrences of these four characters in your select statements if you want to search for them literally. Oracle takes a similar stance, except here only the characters `_ %` need to be escaped.

The actual query is determined by NHibernate. That means NHibernate must be instructed to escape occurrences of these characters. But there is currently no way to do so, so it must be done manually through simple string replacement before pushing the input parameters to NHibernate.

But that's not all.

As always, MSSQL and Oracle do many things differently. MSSQL defines a default escape char `[]` meaning you can escape the aforementioned special chars by encapsulating them in `[]`, so `^` becomes `[^]`, etc. Oracle explicitly does not define a default escape char. You must define the escape char used by adding `ESCAPE '\'` to your statement (if you used `\` as the escape char).

Revisiting the query from above, the resulting escaped SQL statement for MSSQL looks like this (we need to escape `[` and `_`):

```sql
SELECT * FROM SomeTable WHERE Name LIKE '%Foo [[]number[_]1]%';
```

For Oracle it looks like this (we only need to escape `_` in this case):

```sql
SELECT * FROM SomeTable WHERE Name LIKE '%Foo [number\_1]%' ESCAPE '\';
```

Now both queries return 1 row as expected.

How do we get NHibernate to create these queries? In a pinch, it could be done manually for MSSQL by escaping the prerequisite characters between `%` and `%` before passing the query to NHibernate, but that would be hack-ish, to say the least. Preferably, NHibernate would take care of things automatically when it detected a character that requires escaping.

NHibernate currently offers two static methods for creating LIKE clauses:

Where UserQuery is the text entered by the user in the search field.

Now, suppose the underlying DBMS is MSSQL and some rows in the database contains the following strings in some VARCHAR fields:

```
Foo [number_1], Foo [number_2], Foo [number_3]
```

Now the user enters the following search string in the search field:

```
Foo [number_1]
```

Naïvely, I'd expect the search to be converted by NHibernate into the following SQL statement:

```sql
SELECT * FROM SomeTable WHERE Name LIKE '%Foo [number_1]%';
```

NHibernate did in fact convert the user query to this SQL statement, but that statement returns 0 rows (given the database contents above).

Why? Because the `_` (underscore) takes on a special meaning in a LIKE clause.

Underscore is interpreted as being part of a regular expression rather than being taken literally. Indeed, the four characters [ `^ _ %` all take on a special meaning for MSSQL, but only in a LIKE clause.

That's why you must escape occurrences of these four characters in your select statements if you want to search for them literally. Oracle takes a similar stance, except here only the characters `_ %` need to be escaped.

The actual query is determined by NHibernate. That means NHibernate must be instructed to escape occurrences of these characters. But there is currently no way to do so, so it must be done manually through simple string replacement before pushing the input parameters to NHibernate.

But that's not all.

As always, MSSQL and Oracle do many things differently. MSSQL defines a default escape char [] meaning you can escape the aforementioned special chars by encapsulating them in `[]`, so `^` becomes `[^]`, etc. Oracle explicitly does not define a default escape char. You must define the escape char used by adding `ESCAPE '\'` to your statement (if you used `\` as the escape char).

Revisiting the query from above, the resulting escaped SQL statement for MSSQL looks like this (we need to escape `[` and `_`):

```sql
SELECT * FROM SomeTable WHERE Name LIKE '%Foo [[]number[_]1]%';
```

For Oracle it looks like this (we only need to escape `_` in this case):

```sql
SELECT * FROM SomeTable WHERE Name LIKE '%Foo [number\_1]%' ESCAPE '\';
```

Now both queries return 1 row as expected.

How do we get NHibernate to create these queries? In a pinch, it could be done manually for MSSQL by escaping the prerequisite characters between `%` and `%` before passing the query to NHibernate, but that would be hack-ish, to say the least. Preferably, NHibernate would take care of things automatically when it detected a character that requires escaping.

NHibernate currently offers two static methods for creating LIKE clauses:

```
Restrictions.Like() and Restrictions.InsensitiveLike().
```

In this case, a case-insensitive search was required, so `Restrictions.InsensitiveLike()` was the way to go. Alas, NHibernate does not automatically escape any characters at all, so the hack-ish solution described above is required for that DBMS. For Oracle, I have found no workable solution to case-insensitive searches, because the Oracle syntax requires changes outside the quotes (`'`) in the statement, and NHibernate does not add the prerequisite `ESCAPE '\'` syntax to the final query.

There is an overloaded version of the (case-sensitive) `Like()` method that takes an argument called `escapeChar` that specifies which character is used as the escape character in the LIKE clause. This is a bug fixed (sort of) in https://nhibernate.jira.com/browse/NH-938.

What that means is that if you add the escapeChar parameter to the call to `Restrictions.Like()`, and you're running an Oracle DBMS, NHibernate will add `ESCAPE '\'` to the query automatically. If you're running MSSQL, NHibernate won't add anything, because it's not required by the DBMS.

For whatever reason, that bugfix did not add an overloaded method for `Restrictions.InsensitiveLike()`, so the only way I know to do a DBMS-agnostic selection using a LIKE clause with NHibernate is if you can accept the search being case-sensitive.
