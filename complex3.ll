; ModuleID = 'cminus'
source_filename = "/home/vboxuser/lab/USTC-Compiler-Engineering-2025/tests/2-ir-gen/autogen/testcases/lv3/complex3.cminus"

declare i32 @input()

declare void @output(i32)

declare void @outputFloat(float)

declare void @neg_idx_except()

define i32 @gcd(i32 %u, i32 %v) {
label_entry:
  %op0 = alloca i32
  store i32 %u, i32* %op0
  %op1 = alloca i32
  store i32 %v, i32* %op1
  %op2 = load i32, i32* %op1
  %op3 = icmp eq i32 %op2, 0
  %op4 = zext i1 %op3 to i32
  %op5 = icmp ne i32 %op4, 0
  br i1 %op5, label %label6, label %label9
label6:                                                ; preds = %label_entry
  %op7 = load i32, i32* %op0
  ret i32 %op7
label8:
  ret i32 0
label9:                                                ; preds = %label_entry
  %op10 = load i32, i32* %op1
  %op11 = load i32, i32* %op0
  %op12 = load i32, i32* %op0
  %op13 = load i32, i32* %op1
  %op14 = sdiv i32 %op12, %op13
  %op15 = load i32, i32* %op1
  %op16 = mul i32 %op14, %op15
  %op17 = sub i32 %op11, %op16
  %op18 = call i32 @gcd(i32 %op10, i32 %op17)
  ret i32 %op18
}
define void @main() {
label_entry:
  %op0 = alloca i32
  %op1 = alloca i32
  %op2 = alloca i32
  %op3 = call i32 @input()
  store i32 %op3, i32* %op0
  %op4 = call i32 @input()
  store i32 %op4, i32* %op1
  %op5 = load i32, i32* %op0
  %op6 = load i32, i32* %op1
  %op7 = icmp slt i32 %op5, %op6
  %op8 = zext i1 %op7 to i32
  %op9 = icmp ne i32 %op8, 0
  br i1 %op9, label %label10, label %label14
label10:                                                ; preds = %label_entry
  %op11 = load i32, i32* %op0
  store i32 %op11, i32* %op2
  %op12 = load i32, i32* %op1
  store i32 %op12, i32* %op0
  %op13 = load i32, i32* %op2
  store i32 %op13, i32* %op1
  br label %label14
label14:                                                ; preds = %label_entry, %label10
  %op15 = load i32, i32* %op0
  %op16 = load i32, i32* %op1
  %op17 = call i32 @gcd(i32 %op15, i32 %op16)
  store i32 %op17, i32* %op2
  %op18 = load i32, i32* %op2
  call void @output(i32 %op18)
  ret void
}
