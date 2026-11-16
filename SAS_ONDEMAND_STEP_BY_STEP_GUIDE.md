# Step-by-Step Guide: Running the Final Project in SAS OnDemand for Academics (ODA)

This quick, foolproof guide shows you exactly how to run the project code in SAS OnDemand for Academics and download your official ODS HTML report and SAS Log in less than 5 minutes.

---

## 1. Log in to SAS OnDemand for Academics
1. Go to the official SAS OnDemand login portal: [https://welcome.oda.sas.com/](https://welcome.oda.sas.com/)
2. Enter your **SAS profile email** and **password**.
3. Under **Applications**, click on **SAS Studio** to launch the cloud environment.

---

## 2. Create Your Project Folder
1. On the left sidebar in SAS Studio, locate the **Server Files and Folders** panel.
2. Expand **Files (Home)**.
3. Right-click on **Files (Home)** &rarr; select **New** &rarr; select **Folder**.
4. Name the folder: `HIM6464` and click **Save**.

---

## 3. Upload the Dataset and SAS Program
1. Click to open your new `HIM6464` folder.
2. Click the **Upload** icon (the small computer monitor with an upward arrow on the toolbar above the file tree).
3. Click **Choose Files** and upload:
   - `bc.sas7bdat` (located in your local `data/` folder)
   - `Final_Project.sas` (located in your local `code/` folder)
4. Click **Upload**. Both files will now appear inside your `HIM6464` folder on SAS Studio.

---

## 4. Get Your Exact SAS File Path (Important!)
1. Right-click on your `HIM6464` folder in the left sidebar.
2. Select **Properties**.
3. Look at the **Location** field (it will look like `/home/u12345678/HIM6464` or similar with your unique user ID).
4. Copy this location path to your clipboard.

---

## 5. Open and Run `Final_Project.sas`
1. Double-click `Final_Project.sas` in the left panel to open it in the code editor.
2. At the top of the program (around line 8), locate the line:
   ```sas
   %let sas_path = /home/uXXXXXXX/HIM6464;
   ```
3. Replace `/home/uXXXXXXX/HIM6464` with your actual copied path from Step 4. (For example: `%let sas_path = /home/u98765432/HIM6464;`).
4. Click the running person icon (**Run** button or press **F3** on your keyboard).
5. The program will execute all data management steps, descriptive tables, bivariate cross-tabulations, graphics, crude logistic regression, and adjusted logistic regression.

---

## 6. View and Download Your Deliverables
Once the program finishes running:
1. **View the Results Tab**:
   - SAS Studio will display the **Results** tab showing the full ODS HTML report.
2. **Download the HTML Notebook**:
   - In the left sidebar under `HIM6464`, right-click on the newly created `Final_Project.html` file.
   - Select **Download File**.
   - Save it to your computer (you can place it in your local `output/` folder).
3. **Download the SAS Log**:
   - In the SAS Studio code editor window, click the **Log** tab next to Code/Results.
   - Click the download icon (or select all log text &rarr; copy &rarr; paste into `output/Final_Project.log`).

---

## Summary Checklist
- [x] Folder `HIM6464` created in Files (Home).
- [x] `bc.sas7bdat` and `Final_Project.sas` uploaded.
- [x] `%let sas_path` updated with your user path.
- [x] Run button pressed (F3).
- [x] `Final_Project.html` downloaded and verified.
- [x] `Final_Project.log` saved and verified with 0 errors.
