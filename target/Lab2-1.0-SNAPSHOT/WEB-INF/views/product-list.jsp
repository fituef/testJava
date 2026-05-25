<%-- 
    Document   : product-detail
    Created on : May 22, 2026, 10:33:30 AM
    Author     : ADMIN
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Product List</title>

        <!-- Google Font -->
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

        <!-- Font Awesome -->
        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"/>

        <style>

            *{
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }

            body{
                font-family: 'Poppins', sans-serif;
                background:
                    linear-gradient(135deg,#0f172a,#111827,#1e293b);
                min-height: 100vh;
                padding: 40px;
                color: white;
            }

            .title{
                text-align: center;
                margin-bottom: 50px;
            }

            .title h1{
                font-size: 42px;
                margin-bottom: 10px;
                background: linear-gradient(to right,#38bdf8,#818cf8);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
            }

            .title p{
                color: #94a3b8;
                font-size: 16px;
            }

            .product-grid{
                display: grid;
                grid-template-columns: repeat(auto-fit,minmax(300px,1fr));
                gap: 30px;
            }

            .product-card{
                background: rgba(255,255,255,0.06);
                border: 1px solid rgba(255,255,255,0.08);
                backdrop-filter: blur(16px);
                border-radius: 24px;
                overflow: hidden;
                transition: 0.4s;
                position: relative;
            }

            .product-card:hover{
                transform: translateY(-10px) scale(1.02);
                box-shadow: 0 20px 40px rgba(0,0,0,0.4);
            }

            .product-image{
                width: 100%;
                height: 240px;
                overflow: hidden;
                background: white;
            }

            .product-image img{
                width: 100%;
                height: 100%;
                object-fit: cover;
                transition: 0.4s;
            }

            .product-card:hover img{
                transform: scale(1.08);
            }

            .product-content{
                padding: 25px;
            }

            .brand{
                color: #38bdf8;
                font-size: 14px;
                font-weight: 600;
                text-transform: uppercase;
                margin-bottom: 10px;
                letter-spacing: 1px;
            }

            .product-name{
                font-size: 24px;
                font-weight: 700;
                margin-bottom: 15px;
                line-height: 1.4;
            }

            .description{
                color: #cbd5e1;
                font-size: 14px;
                line-height: 1.7;
                margin-bottom: 20px;
                height: 70px;
                overflow: hidden;
            }

            .price{
                font-size: 28px;
                font-weight: 700;
                color: #22c55e;
                margin-bottom: 20px;
            }

            .meta{
                display: flex;
                justify-content: space-between;
                margin-bottom: 20px;
                color: #cbd5e1;
                font-size: 14px;
            }

            .meta i{
                color: #38bdf8;
                margin-right: 6px;
            }

            .rating{
                color: #facc15;
                margin-bottom: 20px;
            }

            .buttons{
                display: flex;
                gap: 15px;
            }

            .btn{
                flex: 1;
                border: none;
                padding: 14px;
                border-radius: 12px;
                cursor: pointer;
                font-size: 15px;
                font-weight: 600;
                transition: 0.3s;
            }

            .btn-buy{
                background: linear-gradient(135deg,#06b6d4,#3b82f6);
                color: white;
            }

            .btn-buy:hover{
                transform: translateY(-2px);
                box-shadow: 0 10px 25px rgba(59,130,246,0.4);
            }

            .btn-cart{
                background: rgba(255,255,255,0.08);
                color: white;
                border: 1px solid rgba(255,255,255,0.1);
            }

            .btn-cart:hover{
                background: rgba(255,255,255,0.14);
            }

            .status{
                position: absolute;
                top: 18px;
                right: 18px;
                background: #22c55e;
                color: white;
                padding: 8px 14px;
                border-radius: 30px;
                font-size: 12px;
                font-weight: 600;
            }

            @media(max-width: 768px){

                body{
                    padding: 20px;
                }

                .title h1{
                    font-size: 32px;
                }

                .product-name{
                    font-size: 20px;
                }

                .price{
                    font-size: 24px;
                }
            }

        </style>
    </head>

    <body>

        <div class="title">
            <h1>Tech Product Collection</h1>
            <p>Modern Technology Store Interface</p>
        </div>

        <div class="product-grid">

            <c:forEach items="${products}" var="p">

                <div class="product-card">

                    <div class="status">
                        Available
                    </div>

                    <div class="product-image">
                        <img src="${p.imageUrl}"
                             alt="${p.name}">
                    </div>

                    <div class="product-content">

                        <div class="brand">
                            ${p.brand}
                        </div>

                        <div class="product-name">
                            ${p.name}
                        </div>

                        <div class="description">
                            ${p.description}
                        </div>

                        <div class="price">
                            ${p.price} VND
                        </div>

                        <div class="meta">

                            <div>
                                <i class="fa-solid fa-layer-group"></i>
                                ${p.category}
                            </div>

                            <div>
                                <i class="fa-solid fa-box"></i>
                                ${p.quantity}
                            </div>

                        </div>

                        <div class="rating">

                            <i class="fa-solid fa-star"></i>
                            ${p.rating}/5

                        </div>

                        <div class="buttons">

                            <a href="product-detail?id=${p.id}" class="btn btn-buy">
                                <i class="fa-solid fa-eye"></i>
                                View Detail
                            </a>

                            <button class="btn btn-cart">
                                <i class="fa-solid fa-cart-shopping"></i>
                                Cart
                            </button>

                        </div>

                    </div>

                </div>

            </c:forEach>

        </div>

    </body>
</html>