// 7.3 恩格尔曲线是否存在异方差?数据集 food. dta 包含有关每周食物开支(food_exp)与每周收入(income)的40个观测值。


// (1) 将food_exp 与 income 的散点图与线性拟合图画在一起。根据此图,是否可能存在异方差?此异方差与收入的关系是怎样的?
use food.dta, clear

twoway (scatter food_exp income, mcolor(blue)) ///
       (lfit food_exp income, lcolor(red)) ///
       , title("Food Expenditure vs Income") ///
         xtitle("Income") ///
         ytitle("Food Expenditure")


// (2) 将food_exp 对 income 进行回归。
regress food_exp income


// (3)以5%的置信度,使用BP检验,检验是否存在异方差(假设扰动项为iid)。
regress food_exp income
estat hettest


// (4)以5%的置信度,使用怀特检验,检验是否存在异方差。
regress food_exp income
estat imtest, white


// (5)定义食物开支比例 food_share 为 food_exp 除以 income,将 food_share 与 income 的散点图与线性拟合图画在一起。从图上看,是否还存在异方差?
gen food_share = food_exp / income

twoway (scatter food_share income, mcolor(green)) ///
       (lfit food_share income, lcolor(red)) ///
       , title("Food Share vs Income") ///
         xtitle("Income") ///
         ytitle("Food Share")


// (6) 将 food_share 对 income 进行回归。
regress food_share income


// (7)以5%的置信度,使用BP 检验,检验是否存在异方差(假设扰动项为iid)。
estat hettest


// (8)以5%的置信度,使用怀特检验,检验是否存在异方差。
estat imtest, white
