<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Dashboard</title>
    <style>
        /* Global Styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: #f5f7fa;
            color: #333;
            line-height: 1.6;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        /* Header Styles */
        header {
            background-color: #4a6fa5;
            color: white;
            padding: 20px 0;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        .header-content {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            font-size: 24px;
            font-weight: bold;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background-color: #6c8fc7;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
        }

        /* Dashboard Layout */
        .dashboard {
            display: flex;
            gap: 30px;
            margin: 30px 0;
        }

        /* Sidebar Styles */
        .sidebar {
            flex: 0 0 250px;
            background-color: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .sidebar h2 {
            margin-bottom: 20px;
            color: #4a6fa5;
            font-size: 18px;
        }

        .nav-item {
            padding: 12px 15px;
            margin-bottom: 8px;
            border-radius: 6px;
            cursor: pointer;
            transition: background-color 0.2s;
        }

        .nav-item:hover {
            background-color: #f0f5ff;
        }

        .nav-item.active {
            background-color: #e6efff;
            color: #4a6fa5;
            font-weight: 500;
        }

        /* Main Content Styles */
        .main-content {
            flex: 1;
        }

        .section-title {
            font-size: 24px;
            margin-bottom: 20px;
            color: #2c3e50;
        }

        /* Teacher/Course Cards */
        .cards-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .card {
            background-color: white;
            border-radius: 8px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }

        .card-header {
            display: flex;
            align-items: center;
            margin-bottom: 15px;
        }

        .card-avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background-color: #6c8fc7;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
            margin-right: 15px;
            font-size: 20px;
        }

        .card-title {
            font-size: 18px;
            font-weight: 600;
        }

        .card-subtitle {
            color: #7f8c8d;
            font-size: 14px;
        }

        .card-details {
            margin: 15px 0;
            color: #555;
        }

        .card-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .rating {
            color: #f39c12;
            font-weight: 500;
        }

        .btn {
            background-color: #4a6fa5;
            color: white;
            border: none;
            padding: 8px 15px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
            transition: background-color 0.2s;
        }

        .btn:hover {
            background-color: #3a5a80;
        }

        /* Feedback Form Styles */
        .feedback-section {
            background-color: white;
            border-radius: 8px;
            padding: 25px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
        }

        select, textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 16px;
        }

        textarea {
            min-height: 120px;
            resize: vertical;
        }

        .rating-input {
            display: flex;
            gap: 10px;
            margin: 10px 0;
        }

        .rating-star {
            font-size: 24px;
            color: #ddd;
            cursor: pointer;
            transition: color 0.2s;
        }

        .rating-star:hover,
        .rating-star.active {
            color: #f39c12;
        }

        .submit-btn {
            background-color: #27ae60;
            color: white;
            padding: 12px 25px;
            font-size: 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            transition: background-color 0.2s;
        }

        .submit-btn:hover {
            background-color: #219653;
        }

        /* Responsive Styles */
        @media (max-width: 900px) {
            .dashboard {
                flex-direction: column;
            }

            .sidebar {
                flex: 0 0 auto;
                margin-bottom: 20px;
            }
        }

        @media (max-width: 600px) {
            .cards-grid {
                grid-template-columns: 1fr;
            }

            .header-content {
                flex-direction: column;
                text-align: center;
                gap: 15px;
            }
        }
    </style>
</head>
<body>
    <header>
        <div class="container">
            <div class="header-content">
                <div class="logo">Student Dashboard</div>
                <div class="user-info">
                    <div class="avatar">JS</div>
                    <div>John Smith</div>
                </div>
            </div>
        </div>
    </header>

    <div class="container">
        <div class="dashboard">
            <div class="sidebar">
                <h2>Navigation</h2>
                <div class="nav-item">My Courses</div>
                <div class="nav-item">My Teachers</div>
                <div class="nav-item">Submit Feedback</div>
            </div>

 <div class="main-content">
            <div class="main-content">
                 <h1 class="section-title">My Courses</h1>

                <div class="cards-grid">

                    <div class="card">
                        <div class="card-header">
                                <div class="card-title">Mathematics 101</div>
                        </div>
                    </div>

                    <br>
                <h1 class="section-title">My Teachers & Courses</h1><br>

                <div class="cards-grid">
                    <div class="card">
                        <div class="card-header">
                            <div class="card-avatar">DR</div>
                            <div>
                                <div class="card-title">Dr. Sarah Johnson</div>
                                <div class="card-subtitle">Mathematics 101</div>
                            </div>
                        </div>
                        <div class="card-details">
                            Introduction to Calculus. Covers limits, derivatives, and integrals with applications.
                        </div>
                        <div class="card-footer">
                            <div class="rating">★★★★☆</div>
                            <button class="btn" onclick="openFeedbackForm('Dr. Sarah Johnson', 'Mathematics 101')">Submit Feedback</button>
                        </div>
                    </div>


                </div><br>

                <div class="feedback-section" id="feedbackForm">
                    <h2 class="section-title">Submit Feedback</h2>
                    <form id="feedbackFormElement">
                        <div class="form-group">
                            <label for="teacherSelect">Select Teacher/Course:</label>
                            <select id="teacherSelect" required>
                                <option value="">-- Select a teacher/course --</option>
                                <option value="Dr. Sarah Johnson - Mathematics 101">Dr. Sarah Johnson - Mathematics 101</option>
                                <option value="Prof. Michael Chen - Computer Science 201">Prof. Michael Chen - Computer Science 201</option>
                                <option value="Dr. Emily Williams - Literature 150">Dr. Emily Williams - Literature 150</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label>Rating:</label>
                            <div class="rating-input">
                                <span class="rating-star" onclick="setRating(1)">☆</span>
                                <span class="rating-star" onclick="setRating(2)">☆</span>
                                <span class="rating-star" onclick="setRating(3)">☆</span>
                                <span class="rating-star" onclick="setRating(4)">☆</span>
                                <span class="rating-star" onclick="setRating(5)">☆</span>
                            </div>
                            <input type="hidden" id="ratingValue" value="0" required>
                        </div>

                        <div class="form-group">
                            <label for="feedbackComment">Your Feedback:</label>
                            <textarea id="feedbackComment" placeholder="Share your experience with this course..." required></textarea>
                        </div>

                        <button type="submit" class="submit-btn">Submit Feedback</button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script>
        // Simple JavaScript for rating stars and form handling
        function setRating(rating) {
            document.getElementById('ratingValue').value = rating;
            const stars = document.querySelectorAll('.rating-star');

            stars.forEach((star, index) => {
                if (index < rating) {
                    star.textContent = '★';
                    star.classList.add('active');
                } else {
                    star.textContent = '☆';
                    star.classList.remove('active');
                }
            });
        }

        function openFeedbackForm(teacher, course) {
            document.getElementById('teacherSelect').value = `${teacher} - ${course}`;
            document.getElementById('feedbackForm').scrollIntoView({ behavior: 'smooth' });
        }

        document.getElementById('feedbackFormElement').addEventListener('submit', function(e) {
            e.preventDefault();
            const teacher = document.getElementById('teacherSelect').value;
            const rating = document.getElementById('ratingValue').value;
            const comment = document.getElementById('feedbackComment').value;

            if (!teacher || rating == 0 || !comment) {
                alert('Please fill out all fields');
                return;
            }

            alert(`Thank you for your feedback!\n\nTeacher/Course: ${teacher}\nRating: ${rating} stars\nComment: ${comment}`);
            this.reset();
            setRating(0); // Reset stars
        });
    </script>
</body>
</html>