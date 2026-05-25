<%-- 
    Document   : hello
    Created on : May 22, 2026, 10:22:23 AM
    Author     : ADMIN
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Modern JSP View</title>

        <!-- Google Font -->
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

        <style>
            *{
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body{
                font-family: 'Poppins', sans-serif;
                height: 100vh;
                display: flex;
                justify-content: center;
                align-items: center;
                background: linear-gradient(135deg, #4facfe, #00f2fe);
            }

            .container{
                background: white;
                padding: 50px;
                border-radius: 20px;
                box-shadow: 0 10px 30px rgba(0,0,0,0.2);
                text-align: center;
                width: 400px;
                animation: fadeIn 0.8s ease;
            }

            h1{
                color: #333;
                font-size: 32px;
                margin-bottom: 15px;
            }

            h3{
                color: #666;
                font-size: 22px;
                font-weight: 400;
            }

            .year-badge{
                margin-top: 20px;
                display: inline-block;
                background: #4facfe;
                color: white;
                padding: 10px 20px;
                border-radius: 50px;
                font-weight: 600;
                font-size: 18px;
            }

            @keyframes fadeIn{
                from{
                    opacity: 0;
                    transform: translateY(20px);
                }
                to{
                    opacity: 1;
                    transform: translateY(0);
                }
            }
        </style>
    </head>

    <body>
        <div class="container">
            <h1>${message}</h1>

            <div class="year-badge">
                ${year}
            </div>
        </div>
    </body>
</html>
