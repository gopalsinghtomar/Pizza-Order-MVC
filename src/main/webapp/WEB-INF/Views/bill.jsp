<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Order Receipt - ${pizzaOrder.customerName}</title>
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
        }
        .receipt-card {
            background: #ffffff;
            width: 100%;
            max-width: 460px;
            border-radius: 16px;
            padding: 35px 32px;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.45);
            position: relative;
            border-top: 8px solid #00b894;
        }
        .status-badge {
            display: inline-block;
            background-color: #e6f9f3;
            color: #00b894;
            font-weight: 700;
            font-size: 12px;
            padding: 6px 14px;
            border-radius: 20px;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            margin-bottom: 12px;
        }
        .receipt-header h1 {
            font-size: 24px;
            color: #2d3436;
            margin-bottom: 4px;
        }
        .receipt-header p {
            font-size: 14px;
            color: #636e72;
            margin-bottom: 22px;
        }
        .divider {
            border: none;
            border-top: 2px dashed #dfe6e9;
            margin: 18px 0;
        }
        .bill-table {
            width: 100%;
            border-collapse: collapse;
        }
        .bill-table td {
            padding: 10px 0;
            font-size: 15px;
            color: #2d3436;
        }
        .bill-table td.label {
            color: #636e72;
            font-weight: 500;
        }
        .bill-table td.val {
            text-align: right;
            font-weight: 600;
        }
        .total-row {
            background-color: #f8f9fa;
            border-radius: 10px;
            padding: 15px 18px;
            margin-top: 15px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border: 1.5px solid #e9ecef;
        }
        .total-row span.title {
            font-size: 15px;
            font-weight: 700;
            color: #2d3436;
            text-transform: uppercase;
        }
        .total-row span.amount {
            font-size: 24px;
            font-weight: 800;
            color: #d63031;
        }
        .actions {
            display: flex;
            gap: 12px;
            margin-top: 25px;
        }
        .btn {
            flex: 1;
            text-align: center;
            padding: 12px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            text-decoration: none;
            cursor: pointer;
            border: none;
        }
        .btn-primary {
            background-color: #d63031;
            color: #ffffff;
        }
        .btn-secondary {
            background-color: #f1f2f6;
            color: #2d3436;
        }
        @media print {
            body { background: none; }
            .receipt-card { box-shadow: none; border: 1px solid #ccc; }
            .actions { display: none; }
        }
    </style>
</head>
<body>

<div class="receipt-card">
    <div class="receipt-header">
        <span class="status-badge">Order Confirmed</span>
        <h1>Thank You, ${pizzaOrder.customerName}!</h1>
        <p>Your delicious pizza is being prepared fresh.</p>
    </div>

    <hr class="divider">

    <table class="bill-table">
        <tr>
            <td class="label">Pizza Size</td>
            <td class="val">${pizzaOrder.pizzaSize} (Rs. ${unitPrice} each)</td>
        </tr>
        <tr>
            <td class="label">Extra Cheese</td>
            <td class="val">${pizzaOrder.extraCheese}</td>
        </tr>
        <tr>
            <td class="label">Quantity</td>
            <td class="val">${pizzaOrder.quantity}</td>
        </tr>
    </table>

    <hr class="divider">

    <div class="total-row">
        <span class="title">Total Payable</span>
        <span class="amount">Rs. ${totalBill}</span>
    </div>

    <div class="actions">
        <button onclick="window.print()" class="btn btn-secondary">Print Receipt</button>
        <a href="pizza" class="btn btn-primary">Order Again</a>
    </div>
</div>

</body>
</html>
