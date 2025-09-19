<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Users Management</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 20px;
            background-color: #f4f4f4;
        }
        h2 {
            color: #333;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            background-color: white;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #4CAF50;
            color: white;
        }
        tr:hover {
            background-color: #f5f5f5;
        }
        form {
            margin: 10px 0;
            display: flex;
            gap: 10px;
            align-items: center;
        }
        input[type="text"], input[type="email"] {
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 4px;
            width: 150px;
        }
        button {
            padding: 8px 16px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
        }
        .add-form button {
            background-color: #4CAF50;
            color: white;
        }
        .delete-form button {
            background-color: #f44336;
            color: white;
        }
        .update-form button {
            background-color: #2196F3;
            color: white;
        }
        .actions-cell {
            display: flex;
            gap: 5px;
            flex-wrap: wrap;
        }
        .add-section {
            background-color: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            margin-bottom: 20px;
        }
    </style>
</head>
<body>

<h2>Users Management System</h2>

<!-- Форма добавления пользователя -->
<div class="add-section">
    <h3>Add New User</h3>
    <form class="add-form" action="/users/add" method="post">
        <input type="text" name="firstName" placeholder="First Name" required>
        <input type="text" name="lastName" placeholder="Last Name" required>
        <input type="email" name="email" placeholder="Email" required>
        <button type="submit">Add User</button>
    </form>
</div>

<!-- Таблица пользователей -->
<table>
    <thead>
    <tr>
        <th>ID</th>
        <th>First Name</th>
        <th>Last Name</th>
        <th>Email</th>
        <th>Actions</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="user" items="${users}">
        <tr>
            <td>${user.id}</td>
            <td>${user.firstName}</td>
            <td>${user.lastName}</td>
            <td>${user.email}</td>
            <td class="actions-cell">
                <!-- Форма обновления пользователя -->
                <form class="update-form" action="/users/update" method="post">
                    <input type="hidden" name="id" value="${user.id}">
                    <input type="text" name="firstName" value="${user.firstName}" required>
                    <input type="text" name="lastName" value="${user.lastName}" required>
                    <input type="email" name="email" value="${user.email}" required>
                    <button type="submit">Update</button>
                </form>

                <!-- Форма удаления пользователя -->
                <form class="delete-form" action="/users/delete" method="post">
                    <input type="hidden" name="id" value="${user.id}">
                    <button type="submit">Delete</button>
                </form>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>

</body>
</html>