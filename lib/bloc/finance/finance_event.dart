import 'package:equatable/equatable.dart';

import '../../models/finance_model.dart';

abstract class FinanceEvent extends Equatable{
  @override
  List<Object?>
  get props=>[];
}

class LoadFinanceEvent extends FinanceEvent{

}

class AddFinanceEvent extends FinanceEvent{
  final FinanceModel finance;
  AddFinanceEvent(
      this.finance
  );
}

class UpdateFinanceEvent extends FinanceEvent{
  final int id;
  final FinanceModel finance;
  UpdateFinanceEvent(
      this.id,
      this.finance
  );
}
class DeleteFinanceEvent extends FinanceEvent{
  final int id;
  DeleteFinanceEvent(this.id);
}