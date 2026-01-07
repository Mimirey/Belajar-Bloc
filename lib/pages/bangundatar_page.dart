import 'package:belajarbloc/bloc/bangundatar_bloc.dart';
import 'package:belajarbloc/events/bangundatar_event.dart';
import 'package:belajarbloc/state/bangundatar_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BangundatarPage extends StatelessWidget {
  BangundatarPage({super.key});

  final panjangc= TextEditingController();
  final lebarc= TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Hitung Bangun Datar"),),
      body:  Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  margin: EdgeInsets.all(5),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "input panjang",
                      border: OutlineInputBorder()
                    ),
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  controller: panjangc,
                  ),
                )),
              Expanded(
                child: Container(
                  margin: EdgeInsets.all(5),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "input lebar",
                      border: OutlineInputBorder()
                    ),
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  controller: lebarc,
                  ),
                )),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  margin: EdgeInsets.all(5),
                  child: ElevatedButton(onPressed: (){
                    context.read<BangundatarBloc>().add(
                      keliling(
                        panjang: int.tryParse(panjangc.text)?? 0, 
                        lebar: int.tryParse(lebarc.text)?? 0
                      )
                    );
                  }, child: Text("keliling"))
                )),
              Expanded(
                child: Container(
                  margin: EdgeInsets.all(5),
                  child: ElevatedButton(onPressed: (){
                    context.read<BangundatarBloc>().add(
                      luas(
                        panjang: int.tryParse(panjangc.text)?? 0, 
                        lebar: int.tryParse(lebarc.text)?? 0)
                    );
                  }, child: Text("luas"))
                )),
            ],
          ),
          BlocBuilder<BangundatarBloc, BangundatarState>
          (builder: (context, state){
            return Text(
              'Hasil : ${state.hasil ?? 0}',
              style: TextStyle(fontSize: 24),
            );
          })
          
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(padding: EdgeInsets.all(10),
        child: Container(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(onPressed: (){
            panjangc.clear();
            lebarc.clear();
            context.read<BangundatarBloc>().add(reset());
          }, child: Text("Reset")),
        ),))
    );
  }
}