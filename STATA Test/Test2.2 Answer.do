// 打开"习题2"数据文件，进行如下操作：
use "习题2.dta", clear
* 或者如果是 Excel 文件：
* import excel "习题2.xlsx", firstrow clear

// 1）绘制变量Y1（客户满意度）的直方图，并给图形增加标题名"习题结果-直方图"。

histogram Y1, title("习题结果-直方图") bin(20) frequency

// 2）绘制变量Y1（客户满意度）、Y2（客户再次购买行为）的条形图，使用的统计量是它们的中位数，以xueli变量作为分组变量，
// 并给图形增加标题名"习题结果-条形图"。
graph bar (median) Y1 Y2, over(xueli) title("习题结果-条形图")

// 3）绘制变量Y1（客户满意度）、Y2（客户再次购买行为）的点// 图，使用的统计量是它们的中位数，
// 以xueli变量作为分组变量，并给图形增加标题名"习题结果-点图。

graph dot (median) Y1 Y2, over(xueli) title("习题结果-点图")