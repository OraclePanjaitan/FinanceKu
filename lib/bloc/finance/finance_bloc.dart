import 'package:flutter_bloc/flutter_bloc.dart';

import '../../repositories/finance_repository.dart';

import 'finance_event.dart';
import 'finance_state.dart';

class FinanceBloc extends Bloc<FinanceEvent,FinanceState>{
  final FinanceRepository repo;
  FinanceBloc(this.repo)
      :super(
      FinanceInitial()
  ){
    on<LoadFinanceEvent>((event,emit) async{
          emit(
              FinanceLoading()
          );
          try{
            final data=
            await repo
                .getFinance();
            emit(
                FinanceLoaded(
                    data
                )
            );
          }catch(e){
            emit(
                FinanceFailed(
                    e.toString()
                )
            );
          }
        });

    on<AddFinanceEvent>((event,emit) async{
          try{
            await repo
                .addFinance(
                event.finance
            );
            add(
                LoadFinanceEvent()
            );
          }catch(e){
            emit(
                FinanceFailed(
                    e.toString()
                )
            );
          }
        });

    on<UpdateFinanceEvent>( (event,emit) async{
          try{
            await repo
                .updateFinance(
                event.id,
                event.finance
            );
            add(
                LoadFinanceEvent()
            );
          }catch(e){
            emit(
                FinanceFailed(
                    e.toString()
                )
            );
          }
        });

    on<DeleteFinanceEvent>( (event,emit) async{
          try{
            await repo
                .deleteFinance(
                event.id
            );
            add(
                LoadFinanceEvent()
            );
          }catch(e){
            emit(
                FinanceFailed(
                    e.toString()
                )
            );
          }
        });
  }
}