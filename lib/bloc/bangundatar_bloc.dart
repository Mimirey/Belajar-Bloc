import 'package:belajarbloc/events/bangundatar_event.dart';
import 'package:belajarbloc/state/bangundatar_state.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BangundatarBloc  extends Bloc<BangundatarEvent, BangundatarState>{
  BangundatarBloc():super(BangundatarState(hasil: 0)){

    on<keliling>((event,emit){
      final hasil = 2 * event.panjang + 2* event.lebar;
      emit(BangundatarState(hasil: hasil));
    });
    on<luas>((event,emit){
      final hasil = event.panjang* event.lebar;
      emit(BangundatarState(hasil: hasil));
    });
    on<reset>((event, emit){
      emit(BangundatarState(hasil: 0));
    });
  }
}