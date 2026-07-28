import 'package:flutter/material.dart';
import 'package:tasky/core/constanst/app_sizes.dart';
import 'package:tasky/core/theme/theme_controller.dart';
import 'package:tasky/core/widgets/custom_check_box.dart';
import 'package:tasky/core/widgets/custom_svg_picture.dart';
import 'package:tasky/models/task_model.dart';
import 'package:tasky/features/tasks/high_priority_screen.dart';

class HighPriorityTasksWidget extends StatelessWidget {
  const HighPriorityTasksWidget({
    super.key,
    required this.tasks,
    required this.onTap,
    required this.refresh,
  });

  final List<TaskModel> tasks;
  final Function(bool?, int?) onTap;
  final Function refresh;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(AppSizes.r20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding:  EdgeInsets.all(AppSizes.pw16),
                  child: Text(
                    'High Priority Tasks',
                    style: TextStyle(
                      color: Color(0xFF15B86C),
                      fontSize:AppSizes.sp14,
                    ),
                  ),
                ),
                ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: tasks.reversed.where((e) => e.isHighPriority).length > 4
                      ? 4
                      : tasks.reversed.where((e) => e.isHighPriority).length,
                  itemBuilder: (BuildContext context, int index) {
                    final task = tasks.reversed.where((e) => e.isHighPriority).toList()[index];
                    return Row(
                      children: [
                        CustomCheckBox(
                          value: task.isDone,
                          onChanged: (bool? value) {
                            final index = tasks.indexWhere((e) => e.id == task.id);
                            onTap(value, index);
                          },
                        ),
                        Flexible(
                          child: Text(
                            task.taskName,
                            style: task.isDone
                                ? Theme.of(context).textTheme.titleLarge
                                : Theme.of(context).textTheme.titleMedium,
                            maxLines: 1,
                          ),
                        ),
                      ],
                    );
                  },
                )
              ],
            ),
          ),
          GestureDetector(
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (BuildContext context) {
                    return HighPriorityScreen();
                  },
                ),
              );

              refresh();
            },
            child: Padding(
              padding:  EdgeInsets.all(AppSizes.pw16),
              child: Container(
                height:AppSizes.h56,
                width:AppSizes.w48,
                padding: EdgeInsets.all(AppSizes.pw8),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: ThemeController.isDark() ? Color(0xFF6E6E6E) : Color(0xFFD1DAD6),
                  ),
                ),
                child: CustomSvgPicture(
                  path: "assets/images/arrow_up_right.svg",
                  height:AppSizes.h24 ,
                  width:AppSizes.w24 ,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
