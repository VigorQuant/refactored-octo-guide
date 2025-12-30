// 使用数据集 gasoline. dta 估计汽油需求函数。考虑如下回归:
// lgasq, = B₁+ B₂lincome, + Bzlgasp, + Blpnc, + Blpuc +E, (8.33)


// 其中,被解释变量 lgasg 为人均汽油消费量的对数,解释变量 lincome 为人均收入的对数,lgasp 为汽油价格指数的对数,pnc 为新车价格指数的对数,puc 为二手车价格指数的对数。


// (1)使用OLS 估计方程(8.33)。评论各变量系数的符号、显著性与经济意义。
regress lgasq lincome lgasp lpnc lpuc

// (2)计算残差,并记为el。将残差与其一阶滞后的散点图与线性拟合图画在一起。根据此图,是否可能存在自相关?
twoway (scatter e1 e1_lag) (lfit e1 e1_lag)


// (3)画残差的自相关图。
ac e1, lags(10)


// (4)使用BG 检验,检验扰动项是否存在自相关。
estat bgodfrey


// (5) 使用Q检验,检验扰动项是否存在自相关。
wntestq e1


// (6) 计算DW 统计量。
estat dwatson


// (7) 使用HAC 标准误进行回归,将截断参数设为"。
newey lgasq lincome lgasp lpnc lpuc, lag(4)


// (8) 使用迭代式 CO估计法进行 FGLS 估计。
prais ..., corc


// (9) 使用迭代式PW估计法进行 FGLS 估计。
prais ...


// (10)考虑到消费可能存在惯性,将被解释变量 lgasg 的一阶滞后作为解释变量,加入回归方程(8.33)。此滞后项是否显著?
regress lgasq lincome lgasp lpnc lpuc lgasq_lag


// (11)对于修改后的模型,再次进行 BG 检验与Q检验,是否还存在自相关?
estat bgodfrey
wntestq e1
predict e2, residual
wntestq e2
