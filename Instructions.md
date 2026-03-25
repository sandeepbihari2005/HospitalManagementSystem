# Hospital Management System - Setup Guide for IntelliJ IDEA

## Prerequisites
- **Java Development Kit (JDK)**: Version 8 or newer installed (Java 11 is specified in pom.xml).
- **IntelliJ IDEA Ultimate**: For deploying web applications easily via Tomcat (Community can be used with Smart Tomcat plugin).
- **MySQL Server**: Installed and running locally.
- **Apache Tomcat**: Version 8.5/9.0 installed and configured locally.
- **Maven**: Bundled with IntelliJ or installed separately.

## 1. Database Setup
1. Open your MySQL client (e.g., MySQL Workbench or Command Line).
2. If you haven't opened it, locate the `database.sql` script generated inside `d:\MY PROJECT\HospitalManagementSystem\`.
3. Execute all the queries in the `database.sql` file. This creates the `hospital_db` database, tables, and default users.
4. Navigate to `src/main/java/com/hms/util/DBConnection.java` within IntelliJ.
5. Update the `USER` and `PASSWORD` constants with your personal MySQL credentials if they differ from what is currently there.

## 2. Opening the Project in IntelliJ IDEA
1. Open IntelliJ IDEA.
2. Go to **File > Open**. Navigate to `d:\MY PROJECT\HospitalManagementSystem` and open the folder.
3. IntelliJ will detect the `pom.xml` file. Wait for it to recognize as a Maven Project and download dependencies (Servlets, JSP, MySQL Connector).

## 3. Configuring Tomcat Server in IntelliJ
1. Go to the top right and click **Add Configuration** (or **Run > Edit Configurations...**).
2. Click the **`+`** icon in the top left corner.
3. Select **Tomcat Server -> Local**.
4. In the **Name** field, type `Tomcat 9.0` (or whatever your version is).
5. Next to the **Application Server** field, click **Configure...** and locate your Apache Tomcat installation directory. Click OK.
6. Now switch to the **Deployment** tab in the configuration window.
7. Click the **`+`** icon at the bottom, and select **Artifact...**
8. Choose `HospitalManagementSystem:war exploded`.
9. The **Application context** field at the bottom should appear. Set it to a simple path, e.g., `/HMS` or just `/`.
10. Click **Apply** and **OK**.

## 4. Running the Project
1. Select your new Tomcat Server configuration in the dropdown menu at the top right.
2. Click the green **Run** triangle button.
3. IntelliJ will build the `.war` file, deploy it to Tomcat, and open an integrated browser or your default browser at `http://localhost:8080/` (or whatever address matching your application context).

## 5. System Test Credentials
After navigating to the index page, you can test the roles:
- **Admin Section:** Username: `admin` | Password: `admin123`
- **Receptionist Section:** Username: `receptionist` | Password: `rec123`
