import 'package:news_app/model/category_model.dart';

List <CategoryModel> getCategoryModel() {
  List <CategoryModel> category = <CategoryModel>[];
  
  CategoryModel categoryModel = CategoryModel(categoryName: "Business", imageUrl: "https://i.pinimg.com/736x/4b/e1/6b/4be16bfdba23a2e7de50054d9efaf264.jpg");
  category.add(categoryModel);
  
  categoryModel = CategoryModel(categoryName: "Entertainment", imageUrl: "https://i.pinimg.com/736x/be/e2/83/bee2837b96545cd8262332b2d4247514.jpg");
  category.add(categoryModel);
  
  categoryModel = CategoryModel(categoryName: "General", imageUrl: "https://i.pinimg.com/1200x/f1/42/e9/f142e9577a01808d231f029601f8136c.jpg");
  category.add(categoryModel);
  
  categoryModel = CategoryModel(categoryName: "Health", imageUrl: "https://i.pinimg.com/736x/dd/c8/8a/ddc88a6dd0a234e4a1d4627264ed5246.jpg");
  category.add(categoryModel);
  
  categoryModel = CategoryModel(categoryName: "Science", imageUrl: "https://i.pinimg.com/736x/6a/0d/4e/6a0d4e02ade464ef7399a3c693fc252a.jpg");
  category.add(categoryModel);
  
  categoryModel = CategoryModel(categoryName: "Sports", imageUrl: "https://i.pinimg.com/1200x/39/4a/85/394a8514c21be4c0fc80e3d2a9879019.jpg");
  category.add(categoryModel);
  
  categoryModel = CategoryModel(categoryName: "Technology", imageUrl: "https://i.pinimg.com/736x/57/16/6a/57166a79afaabefac92058fa0b0a2709.jpg");
  category.add(categoryModel);
  
  return category;
}