import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Anasayfa extends StatefulWidget {
  const Anasayfa({super.key});

  @override
  State<Anasayfa> createState() => _AnasayfaState();
}

class _AnasayfaState extends State<Anasayfa> {
  var tfcontroller = TextEditingController();
  String alinanVeri ="";
  String resimAdi = "baklava.png";
  bool switchKontrol= false;
  bool checkboxKontrol= false;
  int radioDeger = 0;
  bool progresKontrol = false;
  double ilerleme = 30.0;
  var tfSaat = TextEditingController();
  var tfTarih = TextEditingController();
  var ulkelerListesi =<String>[];
  String secilenUlke = "Turkiye";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    ulkelerListesi.add("Turkiye");
    ulkelerListesi.add("İtalya");
    ulkelerListesi.add("Fransa");
    ulkelerListesi.add("Japonya");
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Widgets"),
      ),
      body:SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Text(alinanVeri),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  controller: tfcontroller,
                  decoration: InputDecoration(hintText: "Veri"),
                  keyboardType: TextInputType.number, // hangi klavyenin açılacağını
                  obscureText: true,
                ),
              ),
              ElevatedButton(onPressed: (){
                setState(() {
                  alinanVeri =tfcontroller.text;
                });
              }, child: const Text("Veriyi al")),
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(onPressed: (){
                    setState(() {
                      resimAdi = "kofte.png";
                    });
                  }, child: const Text("Resim 1")),
                  SizedBox(width: 32, height: 32,
                      child: Image.network("http://kasimadalan.pe.hu/yemekler/resimler/$resimAdi")),
                  ElevatedButton(onPressed: (){
                    setState(() {
                      resimAdi = "ayran.png";
                    });
                  }, child: const Text("Resim 2")),
                ],
              ),
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(width:200,
                    child: SwitchListTile(
                        title:  const Text("Dart"),
                        controlAffinity: ListTileControlAffinity.leading,
                        value: switchKontrol,
                        onChanged: (veri){
                          setState(() {
                            switchKontrol= veri;
                          });
                        }),
                  ),
                  SizedBox(width:200,
                    child: CheckboxListTile(
                        title:  const Text("Flutter"),
                        controlAffinity: ListTileControlAffinity.leading,
                        value: checkboxKontrol,
                        onChanged: (veri){
                          setState(() {
                            checkboxKontrol= veri!;
                          });
                        }),
                  ),
                ],
              ),
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(width:200,
                    child: RadioListTile(
                        title:  const Text("Barcelona"),
                        value: 1,
                        groupValue: radioDeger,
                        onChanged: (veri){
                          setState(() {
                            radioDeger=veri!;
                          });
                        }),
                  ),
                  SizedBox(width:200,
                    child: RadioListTile(
                        title:  const Text("Real Madrid"),
                        value: 2,
                        groupValue: radioDeger,
                        onChanged: (veri){
                          setState(() {
                            radioDeger=veri!;
                          });
                        }),
                  ),
                ],
              ),
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(onPressed: (){
                    setState(() {
                      progresKontrol = true;
                    });
                  }, child: const Text("Başla")),
                  Visibility(visible: progresKontrol ,child: const CircularProgressIndicator()),
                  ElevatedButton(onPressed: (){
                    setState(() {
                      progresKontrol = false;
                    });
                  }, child: const Text("Dur")),
                ],
              ),
              Text(ilerleme.toInt().toString()),
              Slider(max:100,min:0.0,value: ilerleme, onChanged: (veri){
                setState(() {
                  ilerleme= veri;
                });
              }),
              Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(width: 120,
                    child: TextField(
                      controller: tfSaat,
                      decoration: InputDecoration(hintText: "Saat"),
                    ),
                  ),
                  IconButton(onPressed: (){
                    showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(DateTime.now()))
                    .then((value) {
                      tfSaat.text ="${value!.hour} : ${value!.minute}";
                    });
                  }, icon: const Icon(Icons.access_time)),
                  SizedBox(width: 120,
                    child: TextField(
                      controller: tfTarih,
                      decoration: InputDecoration(hintText: "Tarih"),
                    ),
                  ),
                  IconButton(onPressed: (){
                    showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2035))
                        .then((value) {
                      tfTarih.text ="${value!.day} / ${value!.month} / ${value!.year}";
                    });;
                  }, icon: const Icon(Icons.date_range)),
                ],
              ),
              DropdownButton(
                  value: secilenUlke ,
                  icon: const Icon(Icons.arrow_drop_down),
                  items: ulkelerListesi.map((ulke) {
                    return DropdownMenuItem(value: ulke,child: Text(ulke),);
                  }).toList(),
                  onChanged: (veri){
                    setState(() {
                      secilenUlke =veri!;
                    });
                  }),
              GestureDetector(
                  onTap: (){
                    print("Container tek tıklandı");
                  },
                  onDoubleTap: (){
                    print("Container çift tıklandı");
                  },
                  onLongPress: (){
                    print("Container üzerine uzun basıldı");
                  },
                  child: Container(width:400, height: 400, color: Colors.purple,)),
              ElevatedButton(onPressed: (){
                print("Switch durum: $switchKontrol");
                print("Checkbox durum: $checkboxKontrol");
                print("Radio durum: $radioDeger");
                print("Slider durum: $ilerleme");
                print("Ulke durum: $secilenUlke");
              }, child: const Text("Göster")),
            ],
          ),
        ),
      ),
    );
  }
}
