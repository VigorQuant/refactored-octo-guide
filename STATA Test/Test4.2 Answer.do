// 1）继续使用"数据5"数据文件，对中国2020年1-12月广义货币和狭义货币开展双变量相关分析，包括计算皮尔逊简单相关系数、斯皮尔曼等级相关系数、肯德尔等级相关系数及其显著性水平。

* (1) 皮尔逊相关系数（线性相关）
pwcorr 狭义货币 广义货币, sig star(0.05) obs
matrix list r(C)  // 显示相关系数矩阵
matrix list r(sig)  // 显示显著性矩阵

* (2) 斯皮尔曼等级相关（单调相关）
spearman 狭义货币 广义货币, stats(rho p)
return list  // 显示详细结果

* (3) 肯德尔等级相关（有序关联）
ktau 狭义货币 广义货币
return list


// 2）继续使用"数据5A"数据文件，以市场营销费用作为控制变量，运用偏相关分析方法，对该分支机构2003年至2019年历年公司贷款增长、零售贷款增长的相关关系进行分析。

* 方法1：使用pcorr命令（基础方法）
pcorr V4 V5 V6

* 方法2：回归残差法（推荐）
reg 公司贷款增长 营销费用
predict res_公司, resid

reg 零售贷款增长 营销费用
predict res_零售, resid

corr res_公司 res_零售
local pcorr = r(rho)
display "偏相关系数 = " %4.3f `pcorr' ", p值 = " %4.3f r(p)

