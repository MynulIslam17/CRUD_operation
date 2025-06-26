
  class ApiUrls{

  static String baseUrl="http://35.73.30.144:2008/api/v1";

 static String readProductsUrl= "$baseUrl/ReadProduct";
 static String  createProductUrl="$baseUrl/CreateProduct";
 static String  updateProductById(String id) => "$baseUrl/UpdateProduct/$id";
 static String deleteProductByIdUrl(String id)=>"$baseUrl/DeleteProduct/$id";





  }