// 1）使用"数据4"数据文件为例进行单因素方差分析，研究消费者学历（xueli）是否会对整体接受度评价（jieshou）造成显著影响。其中整体接受度评价（jieshou）是进行单因素方差分析的响应变量，消费者学历（xueli）是因子变量。

use "数据4.dta", clear

* 1) 学历对接受度的单因素方差分析（正确写法）
oneway jieshou xueli, tabulate

* 补充检验和可视化：
* 方差齐性检验
robvar jieshou, by(xueli)

* 非参数检验（当方差不齐时）
kwallis jieshou, by(xueli)

* 事后多重比较（Tukey法）
pwmean jieshou, over(xueli) mcompare(tukey) effects

* 可视化
graph box jieshou, over(xueli) title("不同学历的接受度评分分布") ytitle("接受度评分")

// 2）使用"数据4"数据文件为例进行多因素方差分析，研究消费者性别（xingbie）、年龄（nianling）、网购频次（pinci）是否会对整体信任度评价（xinren）造成显著影响。其中整体信任度评价（xinren）是进行多因素方差分析的响应变量，消费者性别（xingbie）、年龄（nianling）、网购频次（pinci）是因子变量。

use "数据4.dta", clear

* 检查变量类型
describe xingbie nianling pinci xinren

* 3) 多因素方差分析（正确写法）
anova xinren i.xingbie##i.nianling##i.pinci

* 或者如果pinci是连续变量：
anova xinren i.xingbie##i.nianling##c.pinci

* 查看模型结果
estat esize  // 计算效应量
margins i.xingbie#i.nianling  // 简单效应分析
marginsplot  // 可视化交互效应

// 3）使用"数据4"数据文件为例进行协方差分析，设置消费者整体接受度（jieshou）为协变量，研究消费者性别（xingbie）、年龄（nianling）、网购频次（pinci）是否会对整体信任度评价（xinren）造成显著影响。其中整体信任度评价（xinren）是进行协方差分析的响应变量，消费者性别（xingbie）、年龄（nianling）、网购频次（pinci）是因子变量。

* 正确写法（分类变量直接写变量名，连续变量前加c.）
anova xinren xingbie nianling pinci c.jieshou xingbie#c.jieshou


