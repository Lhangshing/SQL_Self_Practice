-- Self Practice Assignment
-- 1.List All Courses with their category names
-- Question: Retrieve a list of courses along with the name of the category to which each course belongs.
Use lms;

SELECT 
    c.course_id, c.course_name, ct.category_name
FROM
    courses c
        JOIN
    categories ct ON ct.category_id = c.category_id;
    
-- 2. Count the Number of Courses in Each Category 
-- Question: For each category, count how many courses exist.

SELECT 
    ct.category_name, count(c.course_id) as num_of_courses
FROM
    courses c
        JOIN
    categories ct ON ct.category_id = c.category_id
    Group by 1
    Order by 2 DESC;

-- 3. List All Students’ Full Names and Email Addresses 
-- Question: Retrieve the full names and email addresses for all users with the role 'student. ' 


SELECT 
    CONCAT(first_name, ' ', last_name) AS full_name, email, role
FROM
    user
WHERE
    role = 'student';

-- 4. Retrieve All Modules for a Specific Course Sorted by Module Order 
-- Question: For a given course (e.g., course_id = 1), list its modules sorted by their order. 

SELECT 
    c.course_id, m.module_order, c.course_name, m.module_name
FROM
    courses c
        JOIN
    modules m ON m.course_id = c.course_id
ORDER BY 1 , 2;

-- 5. List All Content Items for a Specific Module 
-- Question: Retrieve all content items for a specific module (for example, module_id = 2). 
SELECT 
    *
FROM
    content
WHERE
    module_id = 2;
    
-- 6. Find the Average Score for a Specific Assessment 
-- Question: Calculate the average score of submissions for a given assessment (e.g., assessment_id = 1). 

SELECT 
    assessment_id, AVG(score) AS avg_score
FROM
    assessment_submission
WHERE
    assessment_id = 1;

-- 7. List All Enrollments with Student Names and Course Names 
-- Question: Retrieve a list of enrollments that shows the student’s full name, the course name, and the enrollment date. 
SELECT 
       CONCAT(u.first_name, ' ', u.last_name) AS Student_Names,
    c.course_name,
    e.enrolled_at
FROM
    enrollments e
        JOIN
    user u ON u.user_id = e.user_id
        JOIN
    courses c ON c.course_id = e.course_id
    where u.role = 'student'
ORDER BY 1;

-- 8. Retrieve All Instructors’ Full Names 
-- Question: List the full names and email addresses of all users with the role 'instructor'. 

SELECT 
    CONCAT(first_name, ' ', last_name) AS full_name, email, role
FROM
    user
WHERE
    role = 'instructor';

-- 9. Count the Number of Assessment Submissions per Assessment 
-- Question: For each assessment, count how many submissions have been made. 
Select * from assessment_submission;
Select * from assessments;
SELECT 
    a.assessment_id,
    a.assessment_name,
    COUNT(DISTINCT s.submission_id) AS num_of_assessment_submitted,
    a.assessment_type,
    s.submission_data
FROM
    assessments a
        JOIN
    assessment_submission s ON s.assessment_id = a.assessment_id
GROUP BY 1,2,5;

-- 10. List the Top Scoring Submission for Each Assessment 
-- Question: Retrieve, for each assessment, the submission that achieved the highest score. 
SELECT 
    submission_id, assessment_id, MAX(score) AS highest_score
FROM
    assessment_submission
GROUP BY 1 , 2
ORDER BY 3 DESC;

-- Retrieve Courses Created After a Specific Date 
-- Question: List courses that were created after '2023-04-01'. 
SELECT 
    *
FROM
    courses
WHERE
    created_at > '2023-04-01';

-- 12. Find Students Who Have Not Submitted Any Assessments 
-- Question: Retrieve a list of students who do not have any records in the assessment_submission table.
SELECT 
    u.*
FROM
    user u
        LEFT JOIN
    assessment_submission s ON s.user_id = u.user_id
WHERE
    s.user_id IS NULL AND u.role = 'student';

-- 13. List the Content for Courses in the 'Programming' Category 
-- Question: Retrieve all content items for courses whose category is 'Programming'. 
SELECT 
    c.*, ct.category_name
FROM
    courses c
   LEFT JOIN
    categories ct ON ct.category_id = c.category_id
WHERE
    ct.category_name = 'Programming';

-- 14. Retrieve Modules That Have No Associated Content 
-- Question: List modules that do not have any content items linked to them.
Select m.*
FROM
    modules m
        LEFT JOIN
    content c ON c.module_id = m.module_id
WHERE
    m.module_id IS NULL;

-- 15. List Courses with the Total Number of Enrollments 
-- Question: For each course, display the course name along with the count of enrollments. 
SELECT 
    c.course_name,
    COUNT(DISTINCT e.enrollment_id) AS count_of_enrollments
FROM
    courses c
        LEFT JOIN
    enrollments e ON e.course_id = c.course_id
GROUP BY 1
ORDER BY 2 DESC;

-- 16. Find the Average Assessment Submission Score for Each Course 
-- Question: Calculate the average score of all assessment submissions for each course by joining courses, modules, assessments, and submissions.
 SELECT 
    AVG(s.score) AS avg_score, s.submission_id, c.course_name
FROM
    assessment_submission s
        JOIN
    assessments a ON a.assessment_id = s.assessment_id
        JOIN
    modules m ON m.module_id = a.module_id
        JOIN
    courses c ON c.course_id = m.course_id
GROUP BY 2;

-- 17. List Users with Their Number of Enrollments 
-- Question: Retrieve a list of all users along with the count of courses they are enrolled in.
SELECT 
    u.user_id,
    u.first_name,
    COUNT(DISTINCT c.course_id) AS count_of_course_enrolled
FROM
    user u
        JOIN
    enrollments e ON e.user_id = u.user_id
        JOIN
    courses c ON c.course_id = e.course_id
GROUP BY 1;

-- 18. Find the Assessment with the Highest Average Score 
-- Question: Identify the assessment that has the highest average submission score
SELECT 
    a.assessment_name, AVG(s.score) AS highest_avg_score
FROM
    assessment_submission s
        JOIN
    assessments a ON s.assessment_id = a.assessment_id
GROUP BY 1
ORDER BY 2 DESC
LIMIT 1;

-- 19. List Courses Along with Their Modules and Content in Hierarchical Order 
-- Question: Retrieve a hierarchical list that shows each course, its modules, and the content items within each module.
SELECT 
    ct.content_id, c.course_name, m.module_name, ct.content_type
FROM
    courses c
        JOIN
    modules m ON c.course_id = m.course_id
        JOIN
    content ct ON ct.module_id = m.module_id;

-- 20. Find the Total Number of Assessments Per Course 
-- Question: For each course, count the total number of assessments available by joining courses, modules, and assessments. 
SELECT 
    c.course_name,
    COUNT(DISTINCT a.assessment_id) AS total_num_of_assessments
FROM
    courses c
        JOIN
    modules m ON c.course_id = m.course_id
        JOIN
    assessments a ON a.module_id = m.module_id
GROUP BY 1
ORDER BY 2 DESC;

-- 21. List All Enrollments from May 2023 
-- Question: Retrieve all enrollment records where the enrollment date falls within May 2023. 
SELECT 
    *, MONTHNAME(enrolled_at) as Month
FROM
    enrollments
WHERE
    MONTH(enrolled_at) = 5;

-- 22. Retrieve Assessment Submission Details Along with Course and Student Information 
-- Question: For each assessment submission, display the submission details along with the corresponding course name, student name, and assessment name. 
SELECT 
    s.*,
    c.course_name,
    CONCAT(u.first_name, ' ', u.last_name) AS student_name,
    a.assessment_name
FROM
    assessment_submission s
        JOIN
    assessments a ON a.assessment_id = s.assessment_id
        JOIN
    user u ON u.user_id = s.user_id
        JOIN
    modules m ON m.module_id = a.module_id
        JOIN
    courses c ON c.course_id = m.course_id
WHERE
    role = 'student'
GROUP BY 1;

-- 23. List All Users with Their Roles 
-- Question: Retrieve a list of all users showing their full names and roles.

SELECT 
    CONCAT(first_name, ' ', last_name) AS Users, role
FROM
    user;
    
-- 24. Find the Percentage of Passing Submissions for Each Assessment 
-- Question: Assuming a passing score is 60 or above, calculate the passing percentage for each assessment. 
SELECT 
    assessment_id,
    submission_id,
    score,
    COUNT(CASE
        WHEN score > 60 THEN 1
    END) / COUNT(DISTINCT assessment_id) * 100 AS passing_percentage
FROM
    assessment_submission
GROUP BY 1 , 2 , 3;

-- 25. Find Courses That Do Not Have Any Enrollments 
-- Question: List the courses for which there are no enrollment records. 
SELECT 
    c.course_id, e.enrollment_id
FROM
    courses c
        LEFT JOIN
    enrollments e ON e.course_id = c.course_id
WHERE
    c.course_id IS NULL;
