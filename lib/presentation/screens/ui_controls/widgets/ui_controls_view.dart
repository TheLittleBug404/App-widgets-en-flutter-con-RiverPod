import 'package:flutter/material.dart';

class UiControlsView extends StatefulWidget {
  const UiControlsView({super.key});

  @override
  State<UiControlsView> createState() => _UiControlsViewState();
}

enum Transportation { car, plane, boat, submarine }

class _UiControlsViewState extends State<UiControlsView> {
  bool isSwitch = true;
  bool wantsBreakfast = false;
  bool wantsLunch = false;
  bool wantsDinner = false;
  Transportation selectedTransportation = Transportation.car;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListView(
        physics: const ClampingScrollPhysics(),
        children: [
          SwitchListTile(
            title: const Text('Este es un switch'),
            subtitle: const Text('SwitchListTile'),
            value: isSwitch,
            onChanged: (value) => setState(() {
              isSwitch = !isSwitch;
            }),
          ),
          ExpansionTile(
            title: const Text('Vehiculo de transporte'),
            subtitle: Text('$selectedTransportation'),
            children: [
              RadioGroup<Transportation>(
                groupValue: selectedTransportation,
                onChanged: (Transportation? value) {
                  setState(() {
                    selectedTransportation = value!;
                  });
                },
                child: Column(
                  children: [
                    RadioListTile<Transportation>(
                      title: const Text('By Car'),
                      subtitle: const Text('Viajar por carro'),
                      value: Transportation.car,
                    ),
                    RadioListTile<Transportation>(
                      title: const Text('By Boat'),
                      subtitle: const Text('Viajar por Barco'),
                      value: Transportation.boat,
                    ),
                    RadioListTile<Transportation>(
                      title: const Text('By Plane'),
                      subtitle: const Text('Viajar por Avion'),
                      value: Transportation.plane,
                    ),
                    RadioListTile<Transportation>(
                      title: const Text('By Submarine'),
                      subtitle: const Text('Viajar por Submarino'),
                      value: Transportation.submarine,
                    ),
                  ],
                ),
              ),
            ],
          ),
          CheckboxListTile(
            title: const Text('Incluir desayuno'),
            value: wantsBreakfast, 
            onChanged: (value){
              setState(() {
                wantsBreakfast = !wantsBreakfast;
              });
            }
          ),
          CheckboxListTile(
            title: const Text('Incluir Almuerzo'),
            value: wantsLunch, 
            onChanged: (value){
              setState(() {
                wantsLunch = !wantsLunch;
              });
            }
          ),
          CheckboxListTile(
            title: const Text('Incluir cena'),
            value: wantsDinner, 
            onChanged: (value){
              setState(() {
                wantsDinner = !wantsDinner;
              });
            }
          ),
        ],
      ),
    );
  }
} //te quedaste en el video 11 de la seccion 10 .
