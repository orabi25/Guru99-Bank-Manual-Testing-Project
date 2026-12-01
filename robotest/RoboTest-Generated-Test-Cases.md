# Generated Test Cases

**Total Cases:** 55

---

### TC_001: Manager Login - Valid Credentials
**Priority:** Critical | **Severity:** Blocker | **Type:** E2E

**Preconditions:**
- Manager is on the Bank V4 Login Page (https://demo.guru99.com/V4/)

**Test Data:**
- User ID: mngr615132
- Password: password123

**Steps:**
1. Navigate to https://demo.guru99.com/V4/
2. Enter valid User ID in the 'UserID' input field
3. Enter valid Password in the 'Password' input field
4. Click on the 'LOGIN' button

**Expected Results:**
- Manager is successfully logged in
- Redirected to the Manager Home Dashboard
- Welcome message displaying 'Manger HomePage' and Manager ID is displayed

---

### TC_002: Manager Login - Blank User ID and Password
**Priority:** High | **Severity:** Normal | **Type:** MAN

**Preconditions:**
- Manager is on the Bank V4 Login Page

**Test Data:**
- User ID: [EMPTY], 
- Password: [EMPTY], 

**Steps:**
1. Click on the 'UserID' field and press TAB
2. Click on the 'Password' field and press TAB
3. Click on the 'LOGIN' button

**Expected Results:**
- Inline validation error message 'User ID must not be blank' appears
- Inline validation error message 'Password must not be blank' appears
- Login form is not submitted

---

### TC_003: Manager Login - Invalid User ID with Valid Password
**Priority:** High | **Severity:** Critical | **Type:** E2E

**Preconditions:**
- Manager is on the Bank V4 Login Page

**Test Data:**
- User ID: invalid_mngr
- Password: password123

**Steps:**
1. Enter 'invalid_mngr' into UserID field
2. Enter 'password123' into Password field
3. Click 'LOGIN' button

**Expected Results:**
- Browser displays alert box with message 'User or Password is not valid'
- User remains on the login page after accepting alert

---

### TC_004: Manager Login - Valid User ID with Invalid Password
**Priority:** High | **Severity:** Critical | **Type:** MAN

**Preconditions:**
- Manager is on the Bank V4 Login Page

**Test Data:**
- User ID: mngr615132
- Password: WrongPassword

**Steps:**
1. Enter 'mngr615132' in UserID field
2. Enter 'WrongPassword' in Password field
3. Click 'LOGIN' button

**Expected Results:**
- Browser displays popup alert 'User or Password is not valid'
- Manager is not redirected to dashboard

---

### TC_005: Manager Logout Functionality
**Priority:** High | **Severity:** Normal | **Type:** E2E

**Preconditions:**
- Manager is logged into the Manager Dashboard

**Steps:**
1. Click on 'Log out' link in the navigation menu
2. Confirm the logout prompt alert if displayed

**Expected Results:**
- Alert confirmation 'You Have Succesfully Logged Out!!' is shown
- User is redirected back to the Login page
- Session token/cookie is invalidated

---

### TC_006: Manager Login - Password Field Masking
**Priority:** Medium | **Severity:** Minor | **Type:** MAN

**Preconditions:**
- Manager is on the Bank V4 Login Page

**Test Data:**
- Password: SensitivePass123!

**Steps:**
1. Enter 'SensitivePass123!' in the Password input field
2. Inspect the displayed characters in the field

**Expected Results:**
- Password characters are visually masked (bullets or asterisks)
- Input type attribute is set to 'password'

---

### TC_007: Manager Login - Leading and Trailing Spaces in User ID
**Priority:** Medium | **Severity:** Normal | **Type:** E2E

**Preconditions:**
- Manager is on the Bank V4 Login Page

**Test Data:**
- User ID:   mngr615132  
- Password: password123

**Steps:**
1. Enter '  mngr615132  ' in UserID field
2. Enter valid password
3. Click LOGIN

**Expected Results:**
- System handles whitespace (either trims or throws 'User or Password is not valid')
- No unhandled application crash or server error 500 occurs

---

### TC_008: New Customer - Create Customer with Valid Data
**Priority:** Critical | **Severity:** Blocker | **Type:** E2E

**Preconditions:**
- Manager is logged into the application dashboard

**Test Data:**
- Customer Name: John Doe
- Gender: Male
- DOB: 1990-05-15
- Address: 123 Financial St
- City: New York
- State: New York
- PIN: 100001
- Mobile: 9876543210
- Email: john.doe.test1@bank.com
- Password: SecurePass123

**Steps:**
1. Click on 'New Customer' in the menu
2. Enter 'John Doe' in Customer Name
3. Select Gender 'Male'
4. Input Date of Birth '1990-05-15'
5. Enter '123 Financial St' in Address
6. Enter 'New York' in City and State
7. Enter '100001' in PIN
8. Enter '9876543210' in Mobile Number
9. Enter 'john.doe.test1@bank.com' in E-mail
10. Enter 'SecurePass123' in Password
11. Click 'Submit'

**Expected Results:**
- Customer Registered Successfully! message displays
- System generates and displays a unique Customer ID
- Customer details summary table displays matching inputs

---

### TC_009: New Customer - Mandatory Blank Fields Validation
**Priority:** High | **Severity:** Normal | **Type:** MAN

**Preconditions:**
- Manager is on the New Customer page

**Steps:**
1. Click on 'Customer Name' field and press TAB
2. Click on 'Address' field and press TAB
3. Click on 'City' field and press TAB
4. Click on 'State' field and press TAB
5. Click on 'PIN' field and press TAB
6. Click on 'Mobile Number' field and press TAB
7. Click on 'E-mail' field and press TAB

**Expected Results:**
- Validation errors appear under each blank field: 'Customer name must not be blank', 'Address must not be blank', etc.
- Submit button does not process form

---

### TC_010: New Customer - Numeric Characters in Customer Name
**Priority:** High | **Severity:** Normal | **Type:** E2E

**Preconditions:**
- Manager is on New Customer page

**Test Data:**
- Customer Name: John123 Doe

**Steps:**
1. Enter 'John123 Doe' into Customer Name field
2. Focus out of the field

**Expected Results:**
- Validation message 'Numbers are not allowed' is displayed in red below the Customer Name field

---

### TC_011: New Customer - Special Characters in Customer Name
**Priority:** High | **Severity:** Normal | **Type:** MAN

**Preconditions:**
- Manager is on New Customer page

**Test Data:**
- Customer Name: John@Doe!

**Steps:**
1. Enter 'John@Doe!' in Customer Name field
2. TAB to next field

**Expected Results:**
- Validation message 'Special characters are not allowed' is displayed

---

### TC_012: New Customer - Numbers in City Field
**Priority:** Medium | **Severity:** Normal | **Type:** E2E

**Preconditions:**
- Manager is on New Customer page

**Test Data:**
- City: City42

**Steps:**
1. Enter 'City42' into City field
2. Focus away from the City input box

**Expected Results:**
- Validation error message 'Numbers are not allowed' appears below City input field

---

### TC_013: New Customer - Special Characters in State Field
**Priority:** Medium | **Severity:** Normal | **Type:** MAN

**Preconditions:**
- Manager is on New Customer page

**Test Data:**
- State: New#York$

**Steps:**
1. Enter 'New#York$' into State field
2. Press TAB key

**Expected Results:**
- Validation message 'Special characters are not allowed' displays below State field

---

### TC_014: New Customer - PIN Code Less Than 6 Digits
**Priority:** High | **Severity:** Normal | **Type:** E2E

**Preconditions:**
- Manager is on New Customer page

**Test Data:**
- PIN: 12345

**Steps:**
1. Enter '12345' (5 digits) into PIN field
2. TAB out of the field

**Expected Results:**
- Validation error 'PIN Code must have 6 Digits' is displayed

---

### TC_015: New Customer - PIN Code Exceeding 6 Digits
**Priority:** High | **Severity:** Normal | **Type:** MAN

**Preconditions:**
- Manager is on New Customer page

**Test Data:**
- PIN: 1234567

**Steps:**
1. Enter '1234567' (7 digits) into PIN field
2. Check field behavior and validation message

**Expected Results:**
- Field prevents typing 7th digit OR displays validation error 'PIN Code must have 6 Digits'

---

### TC_016: New Customer - Alphabetic Characters in PIN Code
**Priority:** High | **Severity:** Normal | **Type:** E2E

**Preconditions:**
- Manager is on New Customer page

**Test Data:**
- PIN: 123ABC

**Steps:**
1. Enter '123ABC' into PIN field
2. TAB out of field

**Expected Results:**
- Validation error message 'Characters are not allowed' is displayed

---

### TC_017: New Customer - Alphabets in Mobile Number Field
**Priority:** High | **Severity:** Normal | **Type:** MAN

**Preconditions:**
- Manager is on New Customer page

**Test Data:**
- Mobile Number: 98765PHONE

**Steps:**
1. Enter '98765PHONE' in Mobile Number field
2. TAB to Password field

**Expected Results:**
- Validation error message 'Characters are not allowed' is displayed

---

### TC_018: New Customer - Invalid Email Format (Missing @)
**Priority:** High | **Severity:** Normal | **Type:** E2E

**Preconditions:**
- Manager is on New Customer page

**Test Data:**
- Email: johndoegmail.com

**Steps:**
1. Enter 'johndoegmail.com' into E-mail field
2. TAB to next field

**Expected Results:**
- Validation message 'Email ID is not valid' is displayed

---

### TC_019: New Customer - Duplicate Email Rejection
**Priority:** Critical | **Severity:** Critical | **Type:** MAN

**Preconditions:**
- Existing customer registered with email 'existing.user@bank.com'
- Manager is on New Customer page

**Test Data:**
- Email: existing.user@bank.com

**Steps:**
1. Fill out all valid customer details
2. Enter 'existing.user@bank.com' in E-mail field
3. Click 'Submit'

**Expected Results:**
- Alert popup appears stating 'Email-ID must be unique' or 'Email-ID already exists!'
- Customer is not created

---

### TC_020: New Customer - Reset Button Functionality
**Priority:** Low | **Severity:** Minor | **Type:** E2E

**Preconditions:**
- Manager is on New Customer page

**Test Data:**
- Customer Name: Sample User
- Address: Test Address

**Steps:**
1. Enter 'Sample User' into Customer Name field
2. Enter 'Test Address' into Address field
3. Click on the 'Reset' button

**Expected Results:**
- All form input fields are cleared to blank default state

---

### TC_021: New Customer - Max Boundary Length in Address Field
**Priority:** Medium | **Severity:** Normal | **Type:** MAN

**Preconditions:**
- Manager is on New Customer page

**Test Data:**
- Address: 255 character string long address...

**Steps:**
1. Enter a 255-character string into Address field
2. Submit form with other valid details

**Expected Results:**
- Address is accepted or gracefully truncated without database overflow error

---

### TC_022: New Customer - Date of Birth Set to Future Date
**Priority:** Medium | **Severity:** Normal | **Type:** E2E

**Preconditions:**
- Manager is on New Customer page

**Test Data:**
- DOB: 2050-01-01

**Steps:**
1. Fill out required fields
2. Enter future date '2050-01-01' in Date of Birth field
3. Click 'Submit'

**Expected Results:**
- System rejects future DOB with an error message or validation alert

---

### TC_023: New Customer - Female Gender Selection
**Priority:** Medium | **Severity:** Normal | **Type:** MAN

**Preconditions:**
- Manager is on New Customer page

**Test Data:**
- Gender: Female

**Steps:**
1. Fill out valid details for a female customer
2. Select radio button 'f' (Female)
3. Click 'Submit'

**Expected Results:**
- Customer registered successfully with Gender displayed as 'female' in confirmation

---

### TC_024: Edit Customer - Load Existing Customer Details
**Priority:** Critical | **Severity:** Blocker | **Type:** E2E

**Preconditions:**
- Valid Customer ID exists in system (e.g., 55321)

**Test Data:**
- Customer ID: 55321

**Steps:**
1. Click on 'Edit Customer' menu link
2. Enter valid '55321' in Customer ID field
3. Click 'Submit'

**Expected Results:**
- Edit Customer form is displayed pre-populated with existing details of Customer ID 55321

---

### TC_025: Edit Customer - Submit Blank Customer ID
**Priority:** High | **Severity:** Normal | **Type:** MAN

**Preconditions:**
- Manager is on Edit Customer page

**Test Data:**
- Customer ID: [EMPTY], 

**Steps:**
1. Click Customer ID input field
2. Leave field blank and TAB out

**Expected Results:**
- Validation error 'Customer ID is required' or 'Customer ID must not be blank' displays

---

### TC_026: Edit Customer - Update Address and Mobile Number
**Priority:** High | **Severity:** Critical | **Type:** E2E

**Preconditions:**
- Edit Customer form loaded for Customer ID 55321

**Test Data:**
- Address: 456 Tech Park Row
- Mobile: 9123456789

**Steps:**
1. Change Address to '456 Tech Park Row'
2. Change Mobile Number to '9123456789'
3. Click 'Submit'

**Expected Results:**
- Alert or message 'Customer details updated successfully' is displayed
- Database reflects updated address and mobile number

---

### TC_027: Edit Customer - City Field Validation with Numbers
**Priority:** Medium | **Severity:** Normal | **Type:** MAN

**Preconditions:**
- Edit Customer form loaded

**Test Data:**
- City: Metro123

**Steps:**
1. Clear City field and enter 'Metro123'
2. TAB out of field

**Expected Results:**
- Validation message 'Numbers are not allowed' is displayed

---

### TC_028: Edit Customer - Non-Existent Customer ID
**Priority:** High | **Severity:** Normal | **Type:** E2E

**Preconditions:**
- Manager is on Edit Customer page

**Test Data:**
- Customer ID: 9999999

**Steps:**
1. Enter '9999999' into Customer ID field
2. Click 'Submit'

**Expected Results:**
- Alert popup appears displaying 'Customer does not exist!!'

---

### TC_029: Edit Customer - Read-Only Customer Name Field Verification
**Priority:** Medium | **Severity:** Minor | **Type:** MAN

**Preconditions:**
- Edit Customer form loaded for valid customer

**Steps:**
1. Attempt to focus and edit Customer Name field
2. Attempt to focus and edit Gender field

**Expected Results:**
- Customer Name and Gender fields are disabled/read-only and cannot be modified

---

### TC_030: Delete Customer - Delete Customer Without Active Accounts
**Priority:** Critical | **Severity:** Critical | **Type:** E2E

**Preconditions:**
- Customer exists in system with zero associated bank accounts (e.g., ID 67890)

**Test Data:**
- Customer ID: 67890

**Steps:**
1. Click on 'Delete Customer' menu item
2. Enter '67890' in Customer ID field
3. Click 'Submit'
4. Confirm pop-up dialog 'Do you really want to delete this Customer?'

**Expected Results:**
- Alert displays 'Customer deleted Successfully'
- Customer record is removed from the database

---

### TC_031: Delete Customer - Rejection When Customer Has Active Accounts
**Priority:** Critical | **Severity:** Blocker | **Type:** MAN

**Preconditions:**
- Customer ID 55321 has one or more active accounts linked

**Test Data:**
- Customer ID: 55321

**Steps:**
1. Navigate to Delete Customer page
2. Enter Customer ID '55321'
3. Click 'Submit'
4. Accept confirmation prompt

**Expected Results:**
- Alert popup error displays 'Customer cannot be deleted. First delete all accounts of this customer!'
- Customer is NOT deleted

---

### TC_032: Delete Customer - Non-Existent Customer ID
**Priority:** High | **Severity:** Normal | **Type:** E2E

**Preconditions:**
- Manager is on Delete Customer page

**Test Data:**
- Customer ID: 00000

**Steps:**
1. Enter '00000' in Customer ID field
2. Click 'Submit'
3. Accept alert confirmation if triggered

**Expected Results:**
- Alert message 'Customer does not exist!!' is shown

---

### TC_033: Delete Customer - Blank Customer ID Validation
**Priority:** High | **Severity:** Normal | **Type:** MAN

**Preconditions:**
- Manager is on Delete Customer page

**Steps:**
1. Click into Customer ID field
2. Leave field blank and press TAB

**Expected Results:**
- Validation error 'Customer ID must not be blank' appears

---

### TC_034: Delete Customer - Dismiss Confirmation Box
**Priority:** Medium | **Severity:** Normal | **Type:** E2E

**Preconditions:**
- Customer ID 67891 exists with no accounts

**Test Data:**
- Customer ID: 67891

**Steps:**
1. Navigate to Delete Customer page
2. Enter Customer ID '67891' and click 'Submit'
3. Click 'Cancel' on the browser confirmation popup

**Expected Results:**
- Deletion action is aborted
- Customer ID 67891 remains intact in system

---

### TC_035: New Account - Create Valid Savings Account (Deposit > 500)
**Priority:** Critical | **Severity:** Blocker | **Type:** E2E

**Preconditions:**
- Valid Customer ID 55321 exists

**Test Data:**
- Customer ID: 55321
- Account Type: Savings
- Initial Deposit: 1000

**Steps:**
1. Click on 'New Account' link
2. Enter Customer ID '55321'
3. Select Account Type 'Savings'
4. Enter Initial Deposit '1000'
5. Click 'Submit'

**Expected Results:**
- Account Generated Successfully message displayed
- System displays generated Account ID and Current Balance of 1000

---

### TC_036: New Account - Create Valid Current Account
**Priority:** High | **Severity:** Normal | **Type:** MAN

**Preconditions:**
- Valid Customer ID 55321 exists

**Test Data:**
- Customer ID: 55321
- Account Type: Current
- Initial Deposit: 2000

**Steps:**
1. Navigate to New Account page
2. Enter Customer ID '55321'
3. Select Account Type dropdown as 'Current'
4. Enter Initial Deposit '2000'
5. Click 'Submit'

**Expected Results:**
- Current account created successfully with initial balance 2000

---

### TC_037: New Account - Initial Deposit Less Than Minimum (499)
**Priority:** High | **Severity:** Critical | **Type:** E2E

**Preconditions:**
- Valid Customer ID exists

**Test Data:**
- Customer ID: 55321
- Initial Deposit: 499

**Steps:**
1. Go to New Account page
2. Enter valid Customer ID '55321'
3. Select 'Savings'
4. Enter '499' in Initial Deposit field
5. Click 'Submit'

**Expected Results:**
- Alert box appears stating 'Initial Deposit must be 500 or more' or submission rejected

---

### TC_038: New Account - Invalid/Non-Existent Customer ID
**Priority:** High | **Severity:** Normal | **Type:** MAN

**Preconditions:**
- Manager is on New Account page

**Test Data:**
- Customer ID: 99999
- Initial Deposit: 1000

**Steps:**
1. Enter non-existent Customer ID '99999'
2. Enter Initial Deposit '1000'
3. Click 'Submit'

**Expected Results:**
- Alert error popup displayed: 'Customer does not exist!!'
- Account is not created

---

### TC_039: New Account - Blank Customer ID
**Priority:** Medium | **Severity:** Normal | **Type:** E2E

**Preconditions:**
- Manager is on New Account page

**Steps:**
1. Click Customer ID field
2. Press TAB without typing

**Expected Results:**
- Inline error message 'Customer id must not be blank' is displayed

---

### TC_040: New Account - Non-Numeric Initial Deposit Input
**Priority:** High | **Severity:** Normal | **Type:** MAN

**Preconditions:**
- Manager is on New Account page

**Test Data:**
- Initial Deposit: 1000USD

**Steps:**
1. Enter '1000USD' into Initial Deposit field
2. TAB out of field

**Expected Results:**
- Validation error 'Characters are not allowed' is displayed

---

### TC_041: New Account - Initial Deposit Exact Boundary Value (500)
**Priority:** High | **Severity:** Normal | **Type:** E2E

**Preconditions:**
- Valid Customer ID exists

**Test Data:**
- Customer ID: 55321
- Initial Deposit: 500

**Steps:**
1. Navigate to New Account
2. Enter valid Customer ID
3. Select Account Type 'Savings'
4. Enter exact minimum deposit '500'
5. Click 'Submit'

**Expected Results:**
- Account is created successfully with opening balance of 500

---

### TC_042: Edit Account - Load Account Details with Valid Account No
**Priority:** High | **Severity:** Normal | **Type:** E2E

**Preconditions:**
- Valid Account No 12345 exists

**Test Data:**
- Account No: 12345

**Steps:**
1. Click on 'Edit Account' link
2. Enter '12345' in Account No field
3. Click 'Submit'

**Expected Results:**
- Edit Account entry page loads details of Account No 12345

---

### TC_043: Edit Account - Modify Account Type from Savings to Current
**Priority:** High | **Severity:** Normal | **Type:** MAN

**Preconditions:**
- Edit Account form loaded for Account No 12345 (Savings)

**Test Data:**
- Account Type: Current

**Steps:**
1. Change Account Type dropdown from 'Savings' to 'Current'
2. Click 'Submit'

**Expected Results:**
- Account details updated successfully message displayed
- Account type updated to Current in system

---

### TC_044: Edit Account - Invalid Account Number
**Priority:** High | **Severity:** Normal | **Type:** E2E

**Preconditions:**
- Manager is on Edit Account page

**Test Data:**
- Account No: 999000

**Steps:**
1. Enter '999000' in Account No field
2. Click 'Submit'

**Expected Results:**
- Alert popup appears: 'Account does not exist!!'

---

### TC_045: Edit Account - Blank Account No Field
**Priority:** Medium | **Severity:** Normal | **Type:** MAN

**Preconditions:**
- Manager is on Edit Account page

**Steps:**
1. Focus Account No field
2. Press TAB without typing

**Expected Results:**
- Validation message 'Account Number must not be blank' displays

---

### TC_046: Edit Account - Verify Account No and Customer ID Non-Editable
**Priority:** Medium | **Severity:** Minor | **Type:** E2E

**Preconditions:**
- Edit Account details form loaded

**Steps:**
1. Try to edit Customer ID input field
2. Try to edit Account No input field

**Expected Results:**
- Both fields are disabled/read-only and cannot be modified

---

### TC_047: Delete Account - Valid Account Deletion
**Priority:** Critical | **Severity:** Critical | **Type:** E2E

**Preconditions:**
- Account No 12346 exists with zero balance

**Test Data:**
- Account No: 12346

**Steps:**
1. Click 'Delete Account' link
2. Enter '12346' in Account No field
3. Click 'Submit'
4. Confirm pop-up dialog

**Expected Results:**
- Alert displays 'Account Deleted Successfully'
- Account 12346 is removed from database

---

### TC_048: Delete Account - Attempt Deletion on Active Non-Zero Balance Account
**Priority:** High | **Severity:** Critical | **Type:** MAN

**Preconditions:**
- Account No 12345 has non-zero positive balance

**Test Data:**
- Account No: 12345

**Steps:**
1. Navigate to Delete Account page
2. Enter '12345'
3. Click 'Submit' and confirm alert

**Expected Results:**
- System prevents deletion showing error alert 'Account cannot be deleted due to active balance' or allows deletion after clearing balance per business logic

---

### TC_049: Delete Account - Non-Existent Account Number
**Priority:** High | **Severity:** Normal | **Type:** E2E

**Preconditions:**
- Manager is on Delete Account page

**Test Data:**
- Account No: 999999

**Steps:**
1. Enter '999999' into Account No field
2. Click 'Submit'
3. Accept popup alert

**Expected Results:**
- Alert popup error 'Account does not exist!!' is shown

---

### TC_050: Delete Account - Blank Account Number
**Priority:** Medium | **Severity:** Normal | **Type:** MAN

**Preconditions:**
- Manager is on Delete Account page

**Steps:**
1. Click Account No field
2. Press TAB without typing

**Expected Results:**
- Validation error 'Account Number must not be blank' appears

---

### TC_051: Delete Account - Cancel Confirmation Prompt
**Priority:** Medium | **Severity:** Normal | **Type:** E2E

**Preconditions:**
- Account No 12347 exists

**Test Data:**
- Account No: 12347

**Steps:**
1. Enter '12347' on Delete Account form
2. Click 'Submit'
3. Click 'Cancel' on browser alert prompt

**Expected Results:**
- Deletion is canceled, Account 12347 remains unchanged

---

### TC_052: Deposit - Successful Amount Deposit
**Priority:** Critical | **Severity:** Blocker | **Type:** E2E

**Preconditions:**
- Account No 12345 exists with initial balance 1000

**Test Data:**
- Account No: 12345
- Amount: 500
- Description: Salary Deposit

**Steps:**
1. Click 'Deposit' menu option
2. Enter '12345' in Account No field
3. Enter '500' in Amount field
4. Enter 'Salary Deposit' in Description field
5. Click 'Submit'

**Expected Results:**
- Transaction details table displayed with 'Transaction details for Deposit of Account 12345'
- Current Balance increases to 1500

---

### TC_053: Deposit - Blank Account Number
**Priority:** High | **Severity:** Normal | **Type:** MAN

**Preconditions:**
- Manager is on Deposit page

**Steps:**
1. Focus Account No input
2. Leave blank and TAB out

**Expected Results:**
- Validation error 'Account Number must not be blank' displays

---

### TC_054: Deposit - Zero Amount Deposit Rejection
**Priority:** High | **Severity:** Normal | **Type:** E2E

**Preconditions:**
- Manager is on Deposit page

**Test Data:**
- Account No: 12345
- Amount: 0
- Description: Zero deposit

**Steps:**
1. Enter Account No '12345'
2. Enter Amount '0'
3. Enter Description 'Zero deposit'
4. Click 'Submit'

**Expected Results:**
- System prevents transaction showing error alert 'Amount must be greater than zero'

---

### TC_055: Deposit - Negative Amount Value
**Priority:** High | **Severity:** Critical | **Type:** MAN

**Preconditions:**
- Manager is on Deposit page

**Test Data:**
- Amount: -500

**Steps:**
1. Enter '-500' in Amount field
2. Focus out of Amount field

**Expected Results:**
- Validation error message 'Characters/Negative values not allowed' displays

---

