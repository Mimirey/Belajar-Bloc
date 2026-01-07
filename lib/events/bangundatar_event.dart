abstract class BangundatarEvent {}

class luas extends BangundatarEvent{
  final int panjang;
  final int lebar;

  luas({required this.panjang, required this.lebar});
}
class keliling extends BangundatarEvent{
  final int panjang;
  final int lebar;


  keliling({required this.panjang, required this.lebar});}

class reset extends BangundatarEvent{}