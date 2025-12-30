*************************************************************
* Galton Dataset Analysis - galton_analysis.do
* 数据来源：Galton (1886)
* 分析内容：(1) ~ (5)
*************************************************************

* 1. 加载数据
clear all
use galton.dta, clear

* 2. (1) 计算 child 与 parent 的基本统计特征
display "====== (1) Descriptive Statistics ======"
summarize child parent

* 3. (2) 绘制散点图与线性拟合图
display "====== (2) Scatter plot and Linear Fit ======"
twoway (scatter child parent, mcolor(blue)) ///
       (lfit child parent, lcolor(red)) ///
       , title("Child vs Parent Height") ///
         ytitle("Child Height (inches)") ///
         xtitle("Parent Height (inches)")

* 4. (3) 回归模型解释说明（文本，手动解释）

* 回归模型为：child = a + b*parent + e
* 随机扰动项 e 代表未观测到但影响子女身高的因素，如营养、遗传、环境等

* 5. (4) OLS 回归估计
display "====== (4) OLS Regression of Child on Parent ======"
regress child parent

* 回归系数解释：
* _b[parent] 表示父母身高每增加 1 英寸，子女平均身高增加的英寸数
* R-squared 表示父母身高解释子女身高变异的百分比

* 6. (5) 构造 parent_dev 和 gengap
display "====== (5) Regression to the Mean Analysis ======"
summarize parent
gen parent_dev = parent - r(mean)
gen gengap = child - parent

* 对 gengap 回归 parent_dev
regress gengap parent_dev

* 回归系数显著为负，说明存在"回归均值"现象：
* 父母身高越极端（高/矮），子女身高越趋近整体平均值

*************************************************************
* END OF SCRIPT
*************************************************************
