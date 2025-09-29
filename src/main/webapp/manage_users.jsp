<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="utf-8">
    <title>Manage Users</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha1/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
  </head>
  <body>
    <div class="sidebar">
         <div class="users">
            <h2><i class="fas fa-file-alt"></i>Manage Users</h2>
         </div>
        <ul>
            <li><a href="admin1.jsp"><i class="fas fa-user-shield"></i> Go to Admin Dashboard</a></li>
            <li><a href="feedback_reports.jsp"><i class="fas fa-file-alt"></i> View Feedback Reports</a></li>
            <li><a href="average_ratings.jsp"><i class="fas fa-chart-bar"></i> View Average Ratings</a></li>
        </ul>
    </div>
    <div class="content">
        <h1 class="Welcome">Manage Users</h1>
        <p>Select an option from the sidebar to get started.</p>
        <div class="buttons">
            <button type="button" class="btn ">Add User</button>
            <button type="button" class="btn ">Remove User</button>
        </div>
        <div class="table">
            <table class="table table-striped">
                <thead>
                    <tr>
                        <th>User ID</th>
                        <th>Name</th>
                        <th>Role</th>
                        <th>Email</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>1</td>
                        <td>John Doe</td>
                        <td>Teacher</td>
                        <td>Hi</td>
                        <td>Hello</td>
                    </tr>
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
    .users{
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
            padding: 40px;
        }
        .content h1 {
            margin-top: 0;
        }
        .content p {
            font-size: 18px;
        }
        .btn{
            margin-right: 10px;
            margin-top: 10px;
            background-color: #343a40;
            color: white;
        }
        .table{
            margin-top: 20px;
            box-shadow: #adaeaf 0px 0px 2px;
        }
    </style>
  </body>
</html>