<%-- 
    Document   : product-detail
    Created on : May 22, 2026, 10:33:30 AM
    Author     : ADMIN
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Product Detail</title>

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
                min-height: 100vh;
                background:
                    linear-gradient(135deg,#0f172a,#1e293b,#0f172a);
                display: flex;
                justify-content: center;
                align-items: center;
                padding: 40px;
                overflow-x: hidden;
            }

            .product-card{
                width: 1000px;
                background: rgba(255,255,255,0.06);
                backdrop-filter: blur(18px);
                border: 1px solid rgba(255,255,255,0.12);
                border-radius: 28px;
                overflow: hidden;
                display: flex;
                gap: 40px;
                padding: 40px;
                box-shadow:
                    0 10px 40px rgba(0,0,0,0.5);
                animation: fadeIn 0.8s ease;
            }

            .image-section{
                flex: 1;
                display: flex;
                justify-content: center;
                align-items: center;
            }

            .image-section img{
                width: 100%;
                max-width: 420px;
                border-radius: 22px;
                transition: 0.4s;
                box-shadow: 0 15px 30px rgba(0,0,0,0.4);
            }

            .image-section img:hover{
                transform: scale(1.05) rotate(-1deg);
            }

            .info-section{
                flex: 1;
                color: white;
                display: flex;
                flex-direction: column;
                justify-content: center;
            }

            .brand{
                color: #38bdf8;
                font-size: 18px;
                font-weight: 600;
                letter-spacing: 1px;
                margin-bottom: 10px;
                text-transform: uppercase;
            }

            .product-name{
                font-size: 40px;
                font-weight: 700;
                margin-bottom: 20px;
                line-height: 1.2;
            }

            .description{
                color: #cbd5e1;
                line-height: 1.8;
                margin-bottom: 25px;
            }

            .price{
                font-size: 36px;
                color: #22c55e;
                font-weight: 700;
                margin-bottom: 25px;
            }

            .meta{
                display: flex;
                gap: 20px;
                margin-bottom: 30px;
                flex-wrap: wrap;
            }

            .meta-item{
                background: rgba(255,255,255,0.08);
                padding: 12px 18px;
                border-radius: 14px;
                color: #e2e8f0;
                font-size: 15px;
            }

            .meta-item i{
                margin-right: 8px;
                color: #38bdf8;
            }

            .rating{
                margin-bottom: 30px;
                color: #facc15;
                font-size: 20px;
            }

            .buttons{
                display: flex;
                gap: 20px;
            }

            .btn{
                padding: 15px 28px;
                border: none;
                border-radius: 14px;
                font-size: 16px;
                font-weight: 600;
                cursor: pointer;
                transition: 0.3s;
            }

            .btn-buy{
                background: linear-gradient(135deg,#06b6d4,#3b82f6);
                color: white;
            }

            .btn-buy:hover{
                transform: translateY(-3px);
                box-shadow: 0 10px 25px rgba(59,130,246,0.5);
            }

            .btn-cart{
                background: rgba(255,255,255,0.1);
                color: white;
                border: 1px solid rgba(255,255,255,0.15);
            }

            .btn-cart:hover{
                background: rgba(255,255,255,0.18);
            }

            @keyframes fadeIn{
                from{
                    opacity: 0;
                    transform: translateY(30px);
                }
                to{
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            @media(max-width: 900px){

                .product-card{
                    flex-direction: column;
                    width: 100%;
                }

                .product-name{
                    font-size: 30px;
                }

                .price{
                    font-size: 28px;
                }
            }

        </style>
    </head>

    <body>

        <div class="product-card">

            <!-- IMAGE -->
            <div class="image-section">
                <img src="${product.imageUrl}"
                     alt="${product.name}">
            </div>

            <!-- INFO -->
            <div class="info-section">

                <div class="brand">
                    ${product.brand}
                </div>

                <div class="product-name">
                    ${product.name}
                </div>

                <div class="description">
                    ${product.description}
                </div>

                <div class="price">
                    ${product.price} VND
                </div>

                <div class="meta">

                    <div class="meta-item">
                        <i class="fa-solid fa-layer-group"></i>
                        ${product.category}
                    </div>

                    <div class="meta-item">
                        <i class="fa-solid fa-box"></i>
                        Stock: ${product.quantity}
                    </div>

                    <div class="meta-item">
                        <i class="fa-solid fa-circle-check"></i>
                        Available
                    </div>

                </div>

                <div class="rating">
                    <i class="fa-solid fa-star"></i>
                    ${product.rating}/5
                </div>

                <div class="buttons">

                    <button class="btn btn-cart">
                        <i class="fa-solid fa-cart-shopping"></i>
                        Add To Cart
                    </button>
                    <a href="product-list" class="btn btn-buy">
                        <i class="fa-solid fa-eye"></i>
                        Back to List
                    </a>
                </div>

            </div>

        </div>

    </body>
</html>