import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_cubit.dart';
import 'home_state.dart';
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() {
     return _HomePageState();
  }
}

class _HomePageState extends State<MyHomePage> {
  TextEditingController firstText = TextEditingController();
  TextEditingController secondText = TextEditingController();

  @override
  void dispose() {
    firstText.dispose();
    secondText.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(
              leading: Icon(Icons.arrow_back),
              title: Text('Калькулятор'),
              backgroundColor: Colors.deepPurpleAccent,
            ),
            body: Padding(
              padding: EdgeInsets.all(16),
              child: BlocBuilder<HomeCubit, HomeState>(
                builder: (context, state) {
                  return
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Первое число'),
                      SizedBox(height: 8),
                      TextField(
                        controller: firstText,
                        keyboardType: TextInputType.numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      SizedBox(height: 16),
                      Text('Второе число'),
                      SizedBox(height: 8),
                      TextField(
                        controller: secondText,
                        keyboardType: TextInputType.numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                context.read<HomeCubit>().calculate(
                                  firstText.text,
                                  secondText.text,
                                  '+',
                                );
                              },
                              style: 
                              ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16)),
                                padding: EdgeInsets.symmetric(vertical: 16),
                                 backgroundColor: 
                                 state.selectedOperation == '+' ?  
                                 Colors.deepPurple : 
                                 Colors.deepPurple.shade50,
                                 foregroundColor: state.selectedOperation == '+' ? 
                                 Colors.white : Colors.deepPurple,),
                              child: Text('+', style: TextStyle(fontSize: 26),),
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                context.read<HomeCubit>().calculate(
                                  firstText.text,
                                  secondText.text,
                                  '-',
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16)),
                                padding: EdgeInsets.symmetric(vertical: 16),
                                 backgroundColor: 
                                 state.selectedOperation == '-' ?  
                                 Colors.deepPurple : 
                                 Colors.deepPurple.shade50,
                                 foregroundColor: state.selectedOperation == '-' ? 
                                 Colors.white : Colors.deepPurple,),
                              child: Text('-', style: TextStyle(fontSize: 26),),
                            ),
                            ),
                          

                          SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                context.read<HomeCubit>().calculate(
                                  firstText.text,
                                  secondText.text,
                                  '*',
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16)),
                                padding: EdgeInsets.symmetric(vertical: 16),
                                 backgroundColor: 
                                 state.selectedOperation == '*' ?  
                                 Colors.deepPurple : 
                                 Colors.deepPurple.shade50,
                                 foregroundColor: state.selectedOperation == '*' ? 
                                 Colors.white : Colors.deepPurple,),
                              child: Text('×',style: TextStyle(fontSize: 26),),
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                context.read<HomeCubit>().calculate(
                                  firstText.text,
                                  secondText.text,
                                  '/',
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16)),
                                padding: EdgeInsets.symmetric(vertical: 16),
                                 backgroundColor: 
                                 state.selectedOperation == '/' ?  
                                 Colors.deepPurple : 
                                 Colors.deepPurple.shade50,
                                 foregroundColor: state.selectedOperation == '/' ? 
                                 Colors.white : Colors.deepPurple,),
                              child: Text('÷',style: TextStyle(fontSize: 26),),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 24),
                      Container(width:double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.deepPurple.shade50,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        children: [
                          Text('Результат'),
                          SizedBox(height: 8),
                          Text(state.result, style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold,
                          color: Colors.deepPurple),)
                          ],
                      ),
                      ),
                    ],
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
