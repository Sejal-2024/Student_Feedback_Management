<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <!-- Teacher/Admin Dashboard
View feedback reports
View average ratings per teacher/course
Manage users (add/remove teachers) create this page
 -->
    <title>Teacher/Admin Dashboard</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">

  </head>
  <body>
    <div class="sidebar">
        <!-- <h2><i class="fas fa-user-shield"></i> Admin Dashboard</h2> -->
         <div class="admin">
                    <h2><i class="fas fa-user-shield"></i> Admin Dashboard</h2>

         </div>
        <ul>
            <li><a href="feedback_reports.jsp"><i class="fas fa-file-alt"></i> View Feedback Reports</a></li>
            <li><a href="average_ratings.jsp"><i class="fas fa-chart-bar"></i> View Average Ratings</a></li>
            <li><a href="manage_users.jsp"><i class="fas fa-users-cog"></i> Manage Users</a></li>
        </ul>
    </div>
    <div class="content">
        <h1 class="Welcome">Welcome to admin Dashboard</h1>
        <p>Select an option from the sidebar to get start. </p>
    </div>
    <style>
    body{
        font-family:Arial, Helvetica, sans-serif;
        margin: 0;
        padding: 0;
        display: flex;
    }
    .sidebar{
        width:250px ;
        background-color: #343a40;
        color: white;
        height:100vh ;
        padding:20px;
        box-sizing: border-box;
    }
    .admin{
        border-bottom: #bfcad4 solid 2px;
    }
    .sidebar h2{
        text-align: center;
        margin-bottom: 20px;
    }
    .sidebar ul{
        list-style-type: none;
        padding: 0;
    }
    .sidebar ul li{
        margin: 15px 0;
    }
     .sidebar ul li a {
            color: white;
            text-decoration: none;
            display: block;
            padding: 10px;
            border-radius: 5px;
        }
        .sidebar ul li a:hover {
            background-color: #495057;
        }
        .content {
            flex-grow: 1;
            /* padding applied from all the directions-distance between the content and its element */
            padding: 40px;

        }
        .content h1 {
            margin-top: 0;
        }
        .content p {
            font-size: 18px;
        }
    </style>

</body>
</html>