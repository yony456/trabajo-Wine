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
     <div>
        <h1>Analisis Exploratorio</h1>
        <hr>
        <%
           String ruta=application.getRealPath("/wine.arff");    
           Instances wine=DataSource.read(ruta);
           int natributos=wine.numAttributes();
           int ninstancias= wine.numInstances();
           //out.print(wine.numAttributes());
           //out.print("<br>");
           //out.print(wine.numInstances());
        %>
        <!-- ITERACION DE ATRIBUTOS EM WINE -->>
        <table border="1">
            <tr>
                <%
                    for(int i=0; i< natributos; i++){
                %>
                <td><%=wine.attribute(i).name() %></td>
               <%
                    }
               %>
               <td>Clasificar</td>
            </tr>
            <!-- ITERACION DE REGISTRO N WINE -->
            <%
               for(int i=0; i< ninstancias; i++){
            %>
            <tr>
                <td><%=wine.instance(i).value(0) %></td>
                <td><%=wine.instance(i).value(1) %></td>
                <td><%=wine.instance(i).value(2) %></td>
                <td><%=wine.instance(i).value(3) %></td>
                <td><%=wine.instance(i).value(4) %></td>
                <td><%=wine.instance(i).value(5) %></td>
                <td><%=wine.instance(i).value(6) %></td>
                <td><%=wine.instance(i).value(7) %></td>
                <td><%=wine.instance(i).value(8) %></td>
                <td><%=wine.instance(i).value(9) %></td>
                <td><%=wine.instance(i).value(10) %></td>
                <td><%=wine.instance(i).value(11) %></td>
                <td><%=wine.instance(i).value(12) %></td>
                <!-- NUESTRO TARGET -->
                <td><%=wine.instance(i).stringValue(13) %></td>
                <!-- reelenamos la columna adisional -->
                <td>
                   <a href="clasificar_wine.jsp?v0=<%=wine.instance(i).value(0) %>&v1=<%=wine.instance(i).value(1) %>&v2=<%=wine.instance(i).value(2) %>&v3=<%=wine.instance(i).value(3) %>&v4=<%=wine.instance(i).value(4) %>&v5=<%=wine.instance(i).value(5) %>&v6=<%=wine.instance(i).value(6) %>&v7=<%=wine.instance(i).value(7) %>&v8=<%=wine.instance(i).value(8) %>&v9=<%=wine.instance(i).value(9) %>&v10=<%=wine.instance(i).value(10) %>&v11=<%=wine.instance(i).value(11) %>&v12=<%=wine.instance(i).value(12) %>">Clasifivcar</a>
                </td>
            </tr>
            <%
               }
            %>
        </table>
    </div>
</body>
</html>