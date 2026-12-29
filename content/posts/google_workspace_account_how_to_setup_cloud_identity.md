---
title: "Google Workspace Account: How To Setup Cloud Identity Free"
date: 2020-05-18
draft: false
tags: ["google-workspace", "cloud-identity", "sysadmin"]
summary: "How to downgrade a Google Workspace admin account to Cloud Identity Free so you can keep managing a domain without paying for an extra seat."
---

Cloud Identity Free allows you to have a "user" in your Admin Console who can manage the entire account (billing, user creation, etc.) but does not have a mailbox, Drive storage, or a monthly price tag.

That way, you can leave Google Workspace yourself while letting another family member keep their account — and still log in and administer it without paying for an extra seat.

### How to set it up

To do this, you essentially "downgrade" the admin's license from Google Workspace to Cloud Identity Free.

#### 1. Add Cloud Identity to your account

By default, your account might only have Google Workspace active. You need to enable the free identity service:

1. Log in to the [Google Admin Console](https://admin.google.com/).
2. Go to **Billing > Get more services** (or Add services / Upgrades & add-ons).
3. Click on **Cloud Identity**.
4. Find **Cloud Identity Free** and click **Get Started**. Follow the prompts to "buy" it (it will show a `$0.00` cost).

#### 2. Turn off "Auto-assign" licenses

Before you remove the paid license from the admin, ensure Google doesn't automatically give it right back to them:

1. Go to **Billing > License settings**.
2. Make sure **Automatic licensing** is turned OFF for your Google Workspace subscription.

#### 3. Swap the licenses for the Admin

1. Go to **Directory > Users** and click on the Admin user.
2. Scroll down to the **Licenses** section.
3. Unassign the Google Workspace license (this stops the billing for this user).
4. Assign the **Cloud Identity Free** license.
5. Save changes.

### Important Things to Know

- **No Inbox:** Once you remove the Workspace license, that user cannot send or receive emails via Gmail. If you need that admin to receive system alerts, set up an Email Alias or a Group that forwards those alerts to an active email address.
- **Data Loss:** If that admin account currently has files in Google Drive or emails in Gmail, back them up or migrate them before removing the license, as they will become inaccessible.
- **The "Two-User" Setup:** You will now only be billed for one user (the active Workspace user), while the second user (the Admin) remains free.

This is actually a security "best practice." Many IT pros use a separate, non-licensed admin account for daily management so that their primary email isn't walking around with full Super Admin keys all day.
