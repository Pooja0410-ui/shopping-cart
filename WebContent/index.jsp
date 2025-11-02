<%@page import="java.util.ArrayList"%>
<%@page import="java.util.List"%>
<%@page import="cn.tectetorial.dao.ProductDao"%>
<%@page import="cn.tectetorial.connector.DBCon"%>
<%@page import="cn.tectetorial.model.*"%>
<%@page import="com.mysql.cj.xdevapi.DbDoc"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	
	<%
    User auth =(User) request.getSession().getAttribute("auth");
	if(auth !=null){
		request.setAttribute("auth",auth);
	}
	
	ProductDao pd=new ProductDao(DBCon.getConnection());
	List<Product>products=pd.getAllProducts();
	
	ArrayList<Cart>cart_list=(ArrayList<Cart>)session.getAttribute("cart-list");
	if(cart_list != null){
	request.setAttribute("cart_list",cart_list);
	}
	
	%>
<!DOCTYPE html>
<html>
<head>
<style type="text/css">
.d-block{

width: 100%;
height: 90vh;
}
</style>
<meta charset="UTF-8">
<title>Welcome to shopping cart!</title>

<%@ include file="includes/head.jsp" %>
</head>
<body>
<%@ include file="includes/navbar.jsp" %>


<div id="carouselExampleControls" class="carousel slide" data-ride="carousel">
  <div class="carousel-inner">
    <div class="carousel-item active">
      <img class="d-block " src="product_images/shop-img1.jpg" alt="First slide">
    </div>
    <div class="carousel-item">
      <img class="d-block" src="product_images/shop-img2.jpg" alt="Second slide">
    </div>
    <div class="carousel-item">
      <img class="d-block" src="product_images/shop-img3.jpg" alt="Third slide">
    </div>
  </div>
  <a class="carousel-control-prev" href="#carouselExampleControls" role="button" data-slide="prev">
    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
    <span class="sr-only">Previous</span>
  </a>
  <a class="carousel-control-next" href="#carouselExampleControls" role="button" data-slide="next">
    <span class="carousel-control-next-icon" aria-hidden="true"></span>
    <span class="sr-only">Next</span>
  </a>
</div>
<div class="container">
 <div class="card-header my-3">All Products</div>
 <div class="row">
 
 <%
 if( !products.isEmpty())
 {
	 for(Product p:products)
	 { %>
		 <div class="col-md-3 my-3">
		    <div class="card w-100" style="width: 18rem;">
		     <img class="card-img-top" src="product_images/<%= p.getImage() %>" alt="Card image cap">
		       <div class="card-body">
		        <h5 class="card-title"><%= p.getName() %></h5>
		        <h6 class="price">Price: $<%= p.getPrice()%></h6>
		        <h6 class="category">Category: <%= p.getCategory() %></h6>
		         <div class="mt-3 d-flex justify-content-between">
		           <a href="add-to-cart?id=<%= p.getId() %>" class="btn btn-dark">Add to cart</a>
		           <a href="order-now?quantity=1&id=<%= p.getId() %>" class="btn btn-primary">Buy Now</a>
		         </div>
		       
		       </div>
		    </div>
		   </div>
	<%}
 }
 %>
 
  
 </div>
</div>

<%@ include file="includes/footer.jsp" %>
</body>
</html>