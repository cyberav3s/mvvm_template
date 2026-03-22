import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mvvm_template/core/colors/app_colors.dart';
import 'package:mvvm_template/core/components/app_button.dart';
import 'package:mvvm_template/core/components/general_exception_widget.dart';
import 'package:mvvm_template/core/components/internet_exception_widget.dart';
import 'package:mvvm_template/core/components/loading_widget.dart';
import 'package:mvvm_template/core/routes/routes_name.dart';
import 'package:mvvm_template/data/response/api_response.dart';
import 'package:mvvm_template/view_models/controller/home/home_controller.dart';
import 'package:mvvm_template/view_models/controller/user_preference/user_preferences_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final HomeController homeVM = Get.find();
  UserPreference userPreference = UserPreference();

  @override
  void initState() {
    homeVM.getProducts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // body: InternetExceptionWidget(),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'Products',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontSize: 20),
        ),
        actions: [
          IconButton(
            onPressed: () {
              userPreference.removeUser().then((value) {
                Get.toNamed(RoutesName.loginView);
              });
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Obx(() {
        switch (homeVM.requestStatus.value) {
          case Status.LOADING:
            return LoadingWidget();
          case Status.ERROR:
            if (homeVM.error.toString() ==
                "Network Error: No Internet Connection") {
              return InternetExceptionWidget(
                onPress: () {
                  homeVM.refreshApi();
                },
              );
            } else {
              return GeneralExceptionWidget(
                onPress: () {
                  homeVM.refreshApi();
                },
                title: homeVM.error.toString(),
              );
            }
          case Status.COMPLETED:
            return GridView.builder(
              itemCount: homeVM.products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.7,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              padding: EdgeInsets.all(16),
              itemBuilder: (context, index) {
                final item = homeVM.products[index];
                return Card(
                  color: AppColors.containerColorDark.withAlpha(08),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(22),
                  ),
                  elevation: 0,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: .start,
                      mainAxisAlignment: .center,
                      mainAxisSize: MainAxisSize.max,
                      spacing: 12,
                      children: [
                        Flexible(
                          flex: 2,
                          child: Center(
                            child: CachedNetworkImage(
                              imageUrl: item.image,
                              height: 140,
                            ),
                          ),
                        ),
                        Flexible(
                          flex: 1,
                          child: Column(
                            crossAxisAlignment: .start,
                            spacing: 2,
                            children: [
                              Text(
                                item.title.toString(),
                                maxLines: 2,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              Text(
                                item.category.toString(),
                                style: Theme.of(context).textTheme.labelLarge
                                    ?.copyWith(color: AppColors.textColor2),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          crossAxisAlignment: .center,
                          mainAxisAlignment: .spaceBetween,
                          children: [
                              Text(
                                item.price.toString(),
                                maxLines: 2,
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                            AppButton(
                              title: 'Add to Card',
                              onPress: () {},
                              height: 32,
                              width: 100,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
        }
      }),
    );
  }
}
