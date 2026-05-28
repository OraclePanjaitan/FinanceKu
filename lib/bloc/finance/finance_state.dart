import 'package:equatable/equatable.dart';

import '../../models/finance_model.dart';

abstract class FinanceState extends Equatable{
  @override
  List<Object?> get props=>[];
}
class FinanceInitial extends FinanceState{

}

class FinanceLoading extends FinanceState{

}

class FinanceLoaded extends FinanceState{

  final List<FinanceModel> data;
  FinanceLoaded( this.data );
  @override
  List<Object?>
  get props=>
      [data];

}

class FinanceSuccess extends FinanceState{

}

class FinanceFailed extends FinanceState{
  final String message;
  FinanceFailed( this.message);
  @override
  List<Object?>
  get props=> [message];
}