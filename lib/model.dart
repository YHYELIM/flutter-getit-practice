enum CounterMode {
  plus,
  minus;

  CounterMode next() {
    switch (this) {
      case CounterMode.plus:
        return CounterMode.minus;
      case CounterMode.minus:
        return CounterMode.plus;
    }
  }
}

//2. 의존성 주입을 하기 위해 CounterMode와 관련있는 모든 프로퍼티를 각각 모델 만들기
class CounterModel {
  int _counter = 0;

  int get counter => _counter;

  void increment(){
    _counter++;
  }

  void decrement(){
    _counter--;
  }
}

// 3. CounterMode 담당하는 모델 만들기
class CounterModeModel{
  CounterMode _counterMode = CounterMode.plus;

  CounterMode get counterMode => _counterMode;
  // CounterMode 변경 함수
  void toggleMode(){
    _counterMode = _counterMode.next();
  }
}
