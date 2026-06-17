import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: const StudentProfileScreen(),
        );
      },
    );
  }
}

class StudentProfileScreen extends StatefulWidget {
  const StudentProfileScreen({super.key});

  @override
  State<StudentProfileScreen> createState() => _StudentProfileScreenState();
}

class _StudentProfileScreenState extends State<StudentProfileScreen> {
  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      setState(() {
        isLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text("Student Profile"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),
      body: Center(
        child: isLoading ? buildShimmer() : buildProfileCard(),
      ),
    );
  }

  Widget buildShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        width: 280.w,
        height: 300.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20.r),
        ),
      ),
    );
  }

  Widget buildProfileCard() {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Container(
        width: 300.w,
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            // Avatar + Badge
            Stack(
              clipBehavior: Clip.none,
              children: [

                CircleAvatar(
                  radius: 40.r,
                  backgroundColor: Colors.indigo.shade100,
                  child: Icon(
                    Icons.person,
                    size: 45.sp,
                    color: Colors.indigo,
                  ),
                ),

                Positioned(
                  top: -2,
                  right: -5,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      "New",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10.sp,
                      ),
                    ),
                  ),
                )
              ],
            ),

            SizedBox(height: 15.h),

            Text(
              "Mohammad Aiman",
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),

            SizedBox(height: 10.h),

            Text(
              "ID: CSE-031 07998",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14.sp,
              ),
            ),

            SizedBox(height: 8.h),

            Text(
              "Computer Science & Engineering",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14.sp,
              ),
            ),

            SizedBox(height: 25.h),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                ),
                onPressed: showStudentDialog,
                icon: const Icon(Icons.info_outline),
                label: const Text("View Details"),
              ),
            ),

            SizedBox(height: 10.h),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: showCustomSnackBar,
                icon: const Icon(
                  Icons.check_circle_outline,
                  color: Colors.green,
                ),
                label: const Text(
                  "Mohammad Aiman Present",
                  style: TextStyle(color: Colors.green),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showStudentDialog() {
    showDialog(
      context: context,
      builder: (_) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Padding(
            padding: EdgeInsets.all(20.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                Text(
                  "Student Details",
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
                ),

                SizedBox(height: 20.h),

                Row(
                  children: [
                    const Icon(Icons.person),
                    SizedBox(width: 10.w),
                    const Text("Name: Mohammad Aiman"),
                  ],
                ),

                SizedBox(height: 10.h),

                Row(
                  children: [
                    const Icon(Icons.badge),
                    SizedBox(width: 10.w),
                    const Text("ID: CSE-031 07998"),
                  ],
                ),

                SizedBox(height: 10.h),

                Row(
                  children: [
                    const Icon(Icons.school),
                    SizedBox(width: 10.w),
                    const Expanded(
                      child: Text(
                        "Department: Computer Science & Engineering",
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20.h),

                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Close"),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void showCustomSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15.r),
        ),
        content: const Text(
          "Mohammad Aiman marked as Present ✅",
        ),
      ),
    );
  }
}