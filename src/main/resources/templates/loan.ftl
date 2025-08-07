<#-- Dummy data for demonstration -->
<#assign loans = [
    {"id": 1, "name": "Alice", "amount": 5000, "type": "Personal", "status": "Approved"},
    {"id": 2, "name": "Bob", "amount": 12000, "type": "Home", "status": "Pending"},
    {"id": 3, "name": "Charlie", "amount": 8000, "type": "Auto", "status": "Rejected"},
    {"id": 4, "name": "Diana", "amount": 15000, "type": "Home", "status": "Approved"},
    {"id": 5, "name": "Eve", "amount": 3000, "type": "Personal", "status": "Pending"},
    {"id": 6, "name": "Frank", "amount": 10000, "type": "Auto", "status": "Approved"},
    {"id": 7, "name": "Grace", "amount": 7000, "type": "Personal", "status": "Rejected"}
]>
<#assign page = 1>
<#assign pageSize = 3>
<#assign totalPages = (loans?size / pageSize)?ceiling>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Loan Portal - Spring Boot Freemarker</title>
    <style>
        body {
            background: linear-gradient(135deg, #f8ffae 0%, #43c6ac 100%);
            font-family: 'Segoe UI', Arial, sans-serif;
            margin: 0;
            padding: 0;
        }
        .container {
            background: rgba(255,255,255,0.97);
            max-width: 900px;
            margin: 40px auto;
            border-radius: 18px;
            box-shadow: 0 8px 32px rgba(67,198,172,0.25);
            padding: 40px;
        }
        h1 {
            color: #43c6ac;
            text-align: center;
            margin-bottom: 18px;
        }
        .subtitle {
            color: #333;
            text-align: center;
            margin-bottom: 32px;
            font-size: 1.2em;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 32px;
        }
        th, td {
            padding: 12px;
            border-bottom: 1px solid #43c6ac;
            text-align: left;
        }
        th {
            background: #43c6ac;
            color: #fff;
        }
        tr:nth-child(even) {
            background: #f8ffae;
        }
        .loan-list {
            margin-bottom: 32px;
        }
        .loan-item {
            background: #e0f7fa;
            border-radius: 8px;
            padding: 12px;
            margin-bottom: 8px;
            box-shadow: 0 2px 8px rgba(67,198,172,0.08);
        }
        .pagination {
            display: flex;
            justify-content: center;
            gap: 8px;
            margin-bottom: 24px;
        }
        .page-link {
            background: #43c6ac;
            color: #fff;
            border: none;
            border-radius: 6px;
            padding: 8px 16px;
            font-size: 1em;
            cursor: pointer;
            text-decoration: none;
            transition: background 0.2s;
        }
        .page-link.active, .page-link:hover {
            background: #f8ffae;
            color: #43c6ac;
        }
        .action-btn {
            padding: 6px 14px;
            margin-right: 4px;
            border-radius: 5px;
            font-size: 0.95em;
            text-decoration: none;
            color: #fff;
            transition: background 0.2s;
        }
        .action-btn.view { background: #2196f3; }
        .action-btn.edit { background: #ff9800; }
        .action-btn.delete { background: #e53935; }
        .action-btn:hover { opacity: 0.8; }
        .footer {
            text-align: center;
            margin-top: 32px;
            color: #888;
            font-size: 0.9em;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Loan Dashboard</h1>
        <div class="subtitle">Browse your loans and applications</div>

        <h2>Loan Table</h2>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Applicant</th>
                    <th>Amount</th>
                    <th>Type</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <#list loans as loan>
                <tr>
                    <td>${loan.id}</td>
                    <td>${loan.name}</td>
                    <td>${loan.amount?string.currency}</td>
                    <td>${loan.type}</td>
                    <td>${loan.status}</td>
                    <td>
                        <a href="/loan/view/${loan.id}" class="action-btn view">View</a>
                        <a href="/loan/edit/${loan.id}" class="action-btn edit">Edit</a>
                        <a href="/loan/delete/${loan.id}" class="action-btn delete">Delete</a>
                    </td>
                </tr>
                </#list>
            </tbody>
        </table>

        <h2>Loan List (Page ${page} of ${totalPages})</h2>
        <div class="loan-list">
            <#list loans?chunk(pageSize)[page-1] as loan>
            <div class="loan-item">
                <strong>${loan.name}</strong> applied for <span style="color:#43c6ac;">${loan.amount?string.currency}</span> (${loan.type}) - <em>${loan.status}</em>
                <span style="float:right;">
                    <a href="/loan/view/${loan.id}" class="action-btn view">View</a>
                    <a href="/loan/edit/${loan.id}" class="action-btn edit">Edit</a>
                    <a href="/loan/delete/${loan.id}" class="action-btn delete">Delete</a>
                </span>
            </div>
            </#list>
        </div>

        <div class="pagination">
            <#list 1..totalPages as p>
                <a href="?page=${p}" class="page-link <#if p==page>active</#if>">${p}</a>
            </#list>
        </div>

        <div class="footer">
            &copy; ${.now?string("yyyy")} My Spring Boot Freemarker App
        </div>
    </div>