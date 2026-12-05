<%@page import="weka.core.DenseInstance"%>
<%@page import="weka.core.Instance"%>
<%@page import="weka.classifiers.trees.J48"%>
<%@page import="weka.classifiers.Classifier"%>
<%@page import="weka.core.converters.ConverterUtils.DataSource"%>
<%@page import="weka.core.Instances"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
     <h1>Clasificación de la muestra: </h1>
    <%
        double v0=Double.parseDouble(request.getParameter("v0"));
        double v1=Double.parseDouble(request.getParameter("v1"));
        double v2=Double.parseDouble(request.getParameter("v2"));
        double v3=Double.parseDouble(request.getParameter("v3"));
        double v4=Double.parseDouble(request.getParameter("v4"));
        double v5=Double.parseDouble(request.getParameter("v5"));
        double v6=Double.parseDouble(request.getParameter("v6"));
        double v7=Double.parseDouble(request.getParameter("v7"));
        double v8=Double.parseDouble(request.getParameter("v8"));
        double v9=Double.parseDouble(request.getParameter("v9"));
        double v10=Double.parseDouble(request.getParameter("v10"));
        double v11=Double.parseDouble(request.getParameter("v11"));
        double v12=Double.parseDouble(request.getParameter("v12"));
    %>
    <ul>
         <li>Alcohol: <%=v0 %></li>
         <li>Malic_acid: <%=v1 %></li>
         <li>Ash: <%=v2 %></li>
         <li>Alcalinity_of_ash: <%=v3 %></li>
         <li>Magnesium: <%=v4 %></li>
         <li>Total_phenols: <%=v5 %></li>
         <li>Flavanoids: <%=v6 %></li>
         <li>Nonflavanoid_phenols: <%=v7 %></li>
         <li>Proanthocyanins: <%=v8 %></li>
         <li>Color_intensity: <%=v9 %></li>
         <li>Hue: <%=v10 %></li>
         <li>OD280_OD315: <%=v11 %></li>
         <li>Proline: <%=v12 %></li>
   </ul>
   <%
   //1. obtenemos ruta del archivo
    String ruta= application.getRealPath("/wine.arff");
   //2.Declaramos nuestra data set mediasnte la lectura previamente encontyrado
    Instances wine= DataSource.read(ruta);
   //3.establecemos la variable objetivo
    wine.setClassIndex(wine.numAttributes()-1);
   //4.declaramos nuestro arbol j48 para clasificacion
    Classifier model= new J48();
   //5.Entrenamos el modelo
    model.buildClassifier(wine);
  //6.preparamos una muestra individual y establecemos valores para cada atributo
    Instance muestra= new DenseInstance(wine.numAttributes());
    muestra.setValue(0, v0);
    muestra.setValue(1, v1);
    muestra.setValue(2, v2);
    muestra.setValue(3, v3);
    muestra.setValue(4, v4);
    muestra.setValue(5, v5);
    muestra.setValue(6, v6);
    muestra.setValue(7, v7);
    muestra.setValue(8, v8);
    muestra.setValue(9, v9);
    muestra.setValue(10, v10);
    muestra.setValue(11, v11);
    muestra.setValue(12, v12);
    muestra.setDataset(wine);
   //7. Realizemos una pendiente: Obtenemos el indice de la clase y sus clase en formato texto
    double indice= model.classifyInstance(muestra);
    String clase= wine.classAttribute().value((int) indice);
   %>
   <hr>
   <h2>Predicción del modelo</h2>
   <p><%=clase %></p>
   <p><%=model %></p>
</body>
</html>