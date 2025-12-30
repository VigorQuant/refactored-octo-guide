// 房屋的价格如何决定?一种理论认为,房价由房屋性能所决定,称为"特征价格法" (hedonic price)。数据集 hprice2a. dta 包含美国波士顿506个社区的房屋中位数价格的横截面数据。考虑以下特征价格回归:

// lprice, = B + B2*lnox; + B3*ldist; + B4* rooms; + B5*stratio + /e

// 其中,price 为房价的对数, Inox 为空气污染程度的对数,ldist 为社区到就业中心距离的对数,rooms 为房屋的平均房间数, stratio 为社区学校的学生-教师比例,下标i表示社区。

use hprice2a.dta,clear
list in 1/5
keep lprice lnox ldist rooms stratio

// (1)使用普通标准误进行回归,并评论解释变量系数的符号、统计显著性及经济意义。
reg lprice lnox ldist rooms stratio

// (2)使用稳健标准误进行回归,稳健标准误与普通标准误差别大吗?
reg lprice lnox ldist rooms stratio,robust

// (3)使用稳健标准误,以5%的显著性水平,检验 H0:B3 = B5； 
test ldist = stratio

// (4)使用稳健标准误,以5%的显著性水平,分别检验 H0:B4 = 0.31 与 H0:B4 = 0.30；
test rooms = 0.31
test rooms = 0.30
