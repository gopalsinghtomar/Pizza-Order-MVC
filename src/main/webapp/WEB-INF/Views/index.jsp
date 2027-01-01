<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Crust &amp; Cheese | Order Pizza</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            background: linear-gradient(135deg, #1e1e2f 0%, #2d1b2e 50%, #4a1c1c 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 30px 15px;
            color: #2d3436;
        }
        .order-card {
            background: #ffffff;
            width: 100%;
            max-width: 480px;
            border-radius: 18px;
            overflow: hidden;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.45);
        }
        .card-banner {
            background: linear-gradient(135deg, #d63031 0%, #e17055 100%);
            color: #ffffff;
            padding: 28px 30px;
            text-align: center;
        }
        .card-banner .badge {
            display: inline-block;
            background: rgba(255, 255, 255, 0.2);
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            letter-spacing: 1px;
            text-transform: uppercase;
            margin-bottom: 8px;
        }
        .card-banner h2 {
            font-size: 26px;
            font-weight: 700;
            letter-spacing: 0.5px;
        }
        .card-banner p {
            font-size: 13.5px;
            opacity: 0.9;
            margin-top: 5px;
        }
        .form-body {
            padding: 30px 32px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            font-size: 13.5px;
            font-weight: 600;
            color: #2d3436;
            margin-bottom: 8px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #dfe6e9;
            border-radius: 10px;
            font-size: 15px;
            color: #2d3436;
            background-color: #f9fbfc;
            transition: all 0.25s ease;
        }
        .form-control:focus {
            border-color: #d63031;
            background-color: #ffffff;
            box-shadow: 0 0 0 4px rgba(214, 48, 49, 0.12);
            outline: none;
        }
        .radio-group {
            display: flex;
            gap: 12px;
        }
        .radio-option {
            flex: 1;
            position: relative;
        }
        .radio-option input {
            margin-right: 6px;
            accent-color: #d63031;
            transform: scale(1.1);
        }
        .radio-box {
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 11px;
            border: 2px solid #dfe6e9;
            border-radius: 10px;
            background: #f9fbfc;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-order {
            width: 100%;
            background: linear-gradient(135deg, #d63031 0%, #c0392b 100%);
            color: #ffffff;
            border: none;
            padding: 15px;
            font-size: 16px;
            font-weight: 700;
            border-radius: 10px;
            cursor: pointer;
            letter-spacing: 0.5px;
            margin-top: 8px;
            box-shadow: 0 8px 20px rgba(214, 48, 49, 0.35);
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .btn-order:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(214, 48, 49, 0.45);
        }
    </style>
</head>
<body>

<div class="order-card">
    <div class="card-banner">
        <span class="badge">Hot &amp; Fresh Delivery</span>
        <h2>Crust &amp; Cheese Pizza</h2>
        <p>Customize your oven-fresh pizza in seconds</p>
    </div>

    <form class="form-body" action="placeOrder" method="post">
        <div class="form-group">
            <label>Customer Name</label>
            <input type="text" name="customerName" class="form-control" placeholder="Enter your full name" required>
        </div>

        <div class="form-group">
            <label>Choose Pizza Size</label>
            <select name="pizzaSize" class="form-control">
                <option value="Small">Small (7") — Rs. 150</option>
                <option value="Medium">Medium (10") — Rs. 250</option>
                <option value="Large">Large (12") — Rs. 400</option>
            </select>
        </div>

        <div class="form-group">
            <label>Extra Cheese Burst (+Rs. 50)</label>
            <div class="radio-group">
                <label class="radio-option">
                    <div class="radio-box">
                        <input type="radio" name="extraCheese" value="Yes"> Yes, Add!
                    </div>
                </label>
                <label class="radio-option">
                    <div class="radio-box">
                        <input type="radio" name="extraCheese" value="No" checked> No, Regular
                    </div>
                </label>
            </div>
        </div>

        <div class="form-group">
            <label>Quantity</label>
            <input type="number" name="quantity" class="form-control" value="1" min="1" max="10" required>
        </div>

        <button type="submit" class="btn-order">Place Order &amp; Generate Bill</button>
    </form>
</div>

</body>
</html>
