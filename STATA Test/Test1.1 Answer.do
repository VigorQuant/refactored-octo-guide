* 1) 导入Excel数据并保存
import excel "习题1.xls", firstrow clear
save "习题1.dta", replace

* 2) 为变量添加标签
label variable year "年份"
label variable profit "营业利润水平"
label variable invest "固定资产投资"
label variable labor "平均职工人数"
label variable rd "研究开发支出"

* 3) 按profit从小到大排列
gsort +profit

* 4) 按year从大到小排列
gsort -year

* 5) 将profit从数值变量转换为字符串变量
tostring profit, replace

* 6) 将profit从字符串变量转换回数值变量
destring profit, replace





