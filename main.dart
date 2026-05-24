
import 'package:flutter/material.dart';
import 'dart:math';

void main()=>runApp(const GearApp());

class GearApp extends StatelessWidget{
 const GearApp({super.key});
 @override
 Widget build(BuildContext c)=>MaterialApp(
  debugShowCheckedModeBanner:false,
  title:'Gear Calculator Pro',
  theme:ThemeData(useMaterial3:true),
  home:const HomePage(),
 );
}

class HomePage extends StatelessWidget{
 const HomePage({super.key});
 @override
 Widget build(BuildContext c){
  return DefaultTabController(
   length:4,
   child:Scaffold(
    appBar:AppBar(title:const Text('Gear Calculator Pro'),
      bottom:const TabBar(tabs:[
       Tab(text:'Module'),
       Tab(text:'Teeth'),
       Tab(text:'OD'),
       Tab(text:'AutoCAD')
      ])),
    body:const TabBarView(children:[ModulePage(),TeethPage(),ODPage(),CadPage()]),
   )
  );
 }
}

Widget nf(TextEditingController c,String t)=>Padding(
 padding:const EdgeInsets.all(8),
 child:TextField(controller:c,keyboardType:TextInputType.number,
 decoration:InputDecoration(labelText:t,border:const OutlineInputBorder()))
);

class ModulePage extends StatefulWidget{const ModulePage({super.key);@override State<ModulePage> createState()=>_M();}
class _M extends State<ModulePage>{
 final z1=TextEditingController(),z2=TextEditingController(),cd=TextEditingController(); String out='';
 @override Widget build(c)=>SingleChildScrollView(child:Column(children:[
 nf(z1,'Gear 1 Teeth (Z1)'),nf(z2,'Gear 2 Teeth (Z2)'),nf(cd,'Center Distance (C)'),
 ElevatedButton(onPressed:(){
  double m=(2*double.parse(cd.text))/(double.parse(z1.text)+double.parse(z2.text));
  out='Module = ${m.toStringAsFixed(2)}';
  setState((){});
 }, child:const Text('Calculate')),
 Text(out,style:const TextStyle(fontSize:20))
 ]));
}

class TeethPage extends StatefulWidget{const TeethPage({super.key);@override State<TeethPage> createState()=>_T();}
class _T extends State<TeethPage>{
 final od=TextEditingController(),teeth=TextEditingController(); String out='';
 @override Widget build(c)=>SingleChildScrollView(child:Column(children:[
 nf(od,'Outside Diameter (OD)'),nf(teeth,'Total Teeth'),
 ElevatedButton(onPressed:(){
  double m=double.parse(od.text)/(double.parse(teeth.text)+2);
  double add=m, ded=1.25*m, full=2.25*m, cp=pi*m, thick=cp/2;
  out='Module: ${m.toStringAsFixed(2)}\nAddendum: ${add.toStringAsFixed(2)}\nDedendum: ${ded.toStringAsFixed(2)}\nFull Depth: ${full.toStringAsFixed(2)}\nCircular Pitch: ${cp.toStringAsFixed(2)}\nTooth Thickness: ${thick.toStringAsFixed(2)}';
  setState((){});
 }, child:const Text('Calculate')),
 Padding(padding:const EdgeInsets.all(12),child:Text(out))
 ]));
}

class ODPage extends StatefulWidget{const ODPage({super.key);@override State<ODPage> createState()=>_O();}
class _O extends State<ODPage>{
 final z1=TextEditingController(),z2=TextEditingController(),cd=TextEditingController(); String out='';
 @override Widget build(c)=>SingleChildScrollView(child:Column(children:[
 nf(z1,'Gear 1 Teeth'),nf(z2,'Gear 2 Teeth'),nf(cd,'Center Distance'),
 ElevatedButton(onPressed:(){
  double m=(2*double.parse(cd.text))/(double.parse(z1.text)+double.parse(z2.text));
  double od1=m*(double.parse(z1.text)+2);
  double od2=m*(double.parse(z2.text)+2);
  out='Module: ${m.toStringAsFixed(2)}\nOD1: ${od1.toStringAsFixed(2)}\nOD2: ${od2.toStringAsFixed(2)}';
  setState((){});
 }, child:const Text('Calculate')),
 Text(out)
 ]));
}

class CadPage extends StatefulWidget{const CadPage({super.key);@override State<CadPage> createState()=>_C();}
class _C extends State<CadPage>{
 final m=TextEditingController(),z=TextEditingController(),pa=TextEditingController(text:'20'); String out='';
 @override Widget build(c)=>SingleChildScrollView(child:Column(children:[
 nf(m,'Module'),nf(z,'Total Teeth'),nf(pa,'Pressure Angle'),
 ElevatedButton(onPressed:(){
  double mm=double.parse(m.text), zz=double.parse(z.text);
  double pd=mm*zz, od=pd+2*mm, rd=pd-(2*1.25*mm), cp=pi*mm;
  out='Pitch Diameter: ${pd.toStringAsFixed(2)}\nOutside Diameter: ${od.toStringAsFixed(2)}\nRoot Diameter: ${rd.toStringAsFixed(2)}\nAddendum: ${mm.toStringAsFixed(2)}\nDedendum: ${(1.25*mm).toStringAsFixed(2)}\nFull Tooth Depth: ${(2.25*mm).toStringAsFixed(2)}\nCircular Pitch: ${cp.toStringAsFixed(2)}\nTooth Thickness: ${(cp/2).toStringAsFixed(2)}\nTop Tooth Width: ${(0.4*cp).toStringAsFixed(2)}\nBottom Tooth Width: ${(0.55*cp).toStringAsFixed(2)}';
  setState((){});
 }, child:const Text('Calculate')),
 Padding(padding:const EdgeInsets.all(12),child:Text(out))
 ]));
}
