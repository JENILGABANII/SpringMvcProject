<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <%@ include file="./base.jsp" %>
    <title><c:out value="${title}">Product Crud App</c:out></title>
</head>
<body>
<div class="container mt-3">
    <div class="row">
        <div class="col-md-6 offset-md-3">
            <h1 class="text-center mb-3">Change Product Detail</h1>
            <form action="${pageContext.request.contextPath}/handle-product" method="post">
            <input type="text" value="${product.id}" name="id"/>



                <!-- Product Name -->



                <div class="form-group">
                    <label for="name">Product Name</label>
                    <input type="text"
                           class="form-control"
                           id="name"
                           name="name"
                           aria-describedby="emailHelp"
                           placeholder="Enter the product name here"
                           value="${product.name}">
                </div>



                <!-- Product Description -->



                <div class="form-group">
                    <label for="description">Product Description</label>
                    <textarea class="form-control"
                              id="description"
                              name="description"
                              rows="5"
                              placeholder="Enter the product description">${product.description}</textarea>
                </div>



                <!-- Product Price -->




                <div class="form-group">
                    <label for="price">Product Price</label>
                    <input type="number"
                           class="form-control"
                           id="price"
                           name="price"
                           step="0.01"
                           min="0"
                           placeholder="Enter the product price"
                           value="${product.price}">
                </div>



                <!-- Buttons -->



                <div class="container text-center">
                    <!-- Back Button -->
                    <a href="${pageContext.request.contextPath}/"
                       class="btn btn-outline-danger me-2">Back</a>
                    <!-- Add (Submit) Button -->
                    <button type="submit" class="btn btn-warning">Update</button>
                </div>
            </form>
        </div>
    </div>
</div>
</body>
</html>