import 'package:and_or/and_or.dart' as and_or;

void main(List<String> arguments) {
  and_or.and(value1: true, value2: true);
  and_or.and(value1: true, value2: false);
  and_or.and(value1: false, value2: true);
  and_or.and(value1: false, value2: false);

  and_or.or(value1: true, value2: false);
  and_or.or(value1: true, value2: true);
  and_or.or(value1: false, value2: true);
  and_or.or(value1: false, value2: false);
}
