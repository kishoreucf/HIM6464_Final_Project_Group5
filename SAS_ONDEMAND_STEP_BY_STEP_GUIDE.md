# Step-by-Step Guide: Running the Final Project in SAS OnDemand for Academics (ODA)

Follow these steps to run `Final_Project.sas` in SAS OnDemand for Academics and download your self-contained `Final_Project.html` report and SAS Log.

---

## 1. Log in to SAS OnDemand for Academics
1. Go to [https://welcome.oda.sas.com/](https://welcome.oda.sas.com/) and sign in with your SAS account.
2. Under **Applications**, click **SAS Studio**.

---

## 2. Open Your `HIM6464` Folder
1. In the left **Server Files and Folders** panel, expand **Files (Home)** (or your `sasuser.v94` folder where `HIM6464` is located).
2. Make sure both `bc.sas7bdat` and the updated `Final_Project.sas` (from `code/Final_Project.sas`) are uploaded into your `HIM6464` folder.
   - If you already have an older `Final_Project.sas` in SAS Studio, upload the updated one and choose to overwrite it.

---

## 3. Check Your Path
Line 8 of `code/Final_Project.sas` is already set to your SAS OnDemand folder path:
```sas
%let sas_path = /home/u64541413/sasuser.v94/HIM6464;
```
*(If you ever move the folder, right-click the folder -> **Properties** -> copy the **Location** path and update line 8.)*

---

## 4. Run `Final_Project.sas`
1. Double-click `Final_Project.sas` in SAS Studio to open it.
2. Click the **Run** button (running person icon) or press **F3**.
3. The program uses `ods html5 ... options(bitmap_mode='inline');`, which embeds all graphs directly inside `Final_Project.html`. You do **not** need to download any separate PNG image files.

---

## 5. Download Your Deliverables
1. In the left sidebar under `HIM6464`, right-click `Final_Project.html` -> **Download File**.
2. Open the downloaded `Final_Project.html` in your browser to confirm all tables and charts display properly.
3. Click the **Log** tab in SAS Studio and verify there are 0 errors, then save/copy the log to `output/Final_Project.log` if needed.
4. Upload `Final_Project.html` to Canvas.
