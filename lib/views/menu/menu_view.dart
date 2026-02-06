import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:appscolaire_rsn/viewmodels/menu_viewmodel.dart';

class MenuView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<MenuViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Menu cantine")),
      body: vm.menu == null
          ? Center(
              child: ElevatedButton(
                onPressed: () => vm.loadMenu(),
                child: Text("Charger le menu"),
              ),
            )
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Plat : ${vm.menu!.plat}"),
                Text("Dessert : ${vm.menu!.dessert}"),
              ],
            ),
    );
  }
}
