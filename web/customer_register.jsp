<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Customer Registration</title>
    <style>
        body {
            background-color: #004d40;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }
.header {
            background-color: #003d33;
            color: white;
            padding: 20px;
            text-align: left;
            font-size: 28px;
            font-weight: bold;
        }
         .navbar {
            background-color: #ffffff;
            padding: 12px;
            display: flex;
            justify-content: center;
            gap: 30px;
            border-bottom: 1px solid #ccc;
        }

        .navbar a {
            text-decoration: none;
            color: #004d40;
            font-weight: bold;
            transition: all 0.3s ease;
            padding: 8px 12px;
            border-radius: 5px;
        }

        .navbar a:hover {
            background-color: #004d40;
            color: white;
        }
        .container {
            background-color: #f8f8f8;
            margin: 30px auto;
            padding: 30px;
            width: 80%;
            box-shadow: 0 0 10px rgba(0,0,0,0.3);
        }

        h2 {
            margin-top: 0;
            color: #333;
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-spacing: 15px;
        }

        td {
            vertical-align: top;
        }

        label {
            font-weight: bold;
            display: block;
            margin-bottom: 5px;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"],
        select,
        textarea {
            width: 95%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        textarea {
            height: 60px;
        }

        .buttons {
            margin-top: 20px;
        }

        .buttons input {
            background-color: #004d40;
            color: #fff;
            padding: 10px 20px;
            border: none;
            margin-right: 15px;
            border-radius: 5px;
            cursor: pointer;
        }

        .buttons input:hover {
            background-color: #00332d;
        }
    </style>
</head>
<body>
    
<div class="header">
    ONLINE BIDDING SYSTEM
    
</div>

<div class="navbar">
    <a href="Home.html">HOME</a>
    <a href="about.jsp">ABOUT US</a>
   
    
    <a href="products.jsp">ALL PRODUCTS</a>
    <a href="register.jsp">REGISTER</a>
    <a href="login.jsp">LOGIN</a>
    <a href="contact_us.jsp">CONTACT US</a>
</div>


<div class="container">
    <h2>Customer Registration Form</h2>
    <form action="customer_registration.jsp" method="post">
        <fieldset>
            <legend><strong>Personal Details</strong></legend>
            <table>
                <tr>
                    <td>
                        <label>UserName*</label>
                        <input type="text" name="username" required>
                    </td>
                    <td>
                        <label>Mobile*</label>
                        <input type="text" name="mobile" required>
                    </td>
                    <td>
                        <label>Email*</label>
                        <input type="email" name="email" required>
                    </td>
                </tr>
                <tr>
                    <td>
                        <label>Password*</label>
                        <input type="password" name="password" required>
                    </td>
                    <td>
                        <label>Confirm Password*</label>
                        <input type="password" name="confirm_password" required>
                    </td>
                    <td></td>
                </tr>
            </table>
        </fieldset>

        <br>

        <fieldset>
            <legend><strong>Address Details</strong></legend>
            <table>
                <tr>
                    <td>
                        <label>City*</label>
                        <input type="text" name="city" required>
                    </td>
                    <td>
                        <label>State</label>
                        <select name="state" required>
                            <option value="">Please Select</option>
                            <option value="UP">Uttar Pradesh</option>
                            <option value="MH">Maharashtra</option>
                            <option value="DL">Delhi</option>
                            <option value="MP">Madhya Pradesh</option>
                        </select>
                    </td>
                    <td>
                        <label>Pincode*</label>
                        <input type="text" name="pincode" required>
                    </td>
                </tr>
                <tr>
                    <td colspan="3">
                        <label>Full Address*</label>
                        <textarea name="address" required></textarea>
                    </td>
                </tr>
            </table>
        </fieldset>

        <div class="buttons">
            <input type="submit" value="Save Details">
            <input type="reset" value="Reset Form">
        </div>
    </form>
</div>

</body>
</html>