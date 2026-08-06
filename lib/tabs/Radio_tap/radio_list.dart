import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/utils/app_colors.dart';

class RadioList extends StatefulWidget {
  const RadioList({super.key});

  @override
  State<RadioList> createState() => _RadioListState();
}

class _RadioListState extends State<RadioList> {
  bool isIcon = false;
  bool isMuted = true;
  @override
  Widget build(BuildContext context) {


    return SafeArea(
      child: Padding(
        padding: EdgeInsetsGeometry.symmetric(vertical: 0, horizontal: 15),
        child: Container(
          width: 390,
          height: 133,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
          child: Column(
            crossAxisAlignment: .center,
            children: [
              SizedBox(height: 10),
              Text(
                "Radio Ibrahim Al-Akdar",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: .center,
                children: [
                  IconButton(
                    onPressed: () {
                      setState(() {
                        isIcon = !isIcon;
                      });
                    },
                    icon: Icon(
                      isIcon ? Icons.pause : Icons.play_arrow,size: 55,
                      color: AppColors.dark,
                    ),
                  ) ,
                  IconButton(
                    onPressed: () {
                      setState(() {
                        isMuted = !isMuted;
                      });
                    },
                    icon: Icon(
                      isMuted ? Icons.volume_up : Icons.volume_off,size: 30,
                      color: AppColors.dark,

                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
