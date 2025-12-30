*************************************************************
* Woody's Restaurant Site Selection - woody_analysis.do
* 数据集：Woody3.dta
* 分析内容：(1)-(3)
*************************************************************

* Step 0: 初始化与读取数据
clear all
use Woody3.dta, clear

* 查看变量前几行（可选）
list in 1/10

* Step (1): 多元回归分析
display "====== (1) 多元线性回归：销售额 ~ 竞争者 + 居民人数 + 收入 ======"
regress y competitors pop income

* Step (2): 拟合优度与变量系数解释
display "====== (2) 回归结果解释 ======"
display " - 查看 R-squared 判断整体拟合优度"
display " - 各变量系数符号与显著性："
display "   * competitors：应为负，竞争者越多可能销售越低"
display "   * pop：应为正，人口多带来更多客户"
display "   * income：应为正，收入高可能意味着更高消费"

* （在回归输出中查看系数符号、p值和R-squared进行解释）

* Step (3): 应用于选址策略
display "====== (3) 选址策略建议 ======"
display " - 根据模型，建议选址在人口多、收入高、竞争对手较少的区域"
display " - 可以对目标新区域输入其人口、收入、竞争者数量，用模型预测销售潜力"
display " - 示例："
display "   predict y_hat if pop==100000 & income==20000 & competitors==3"

* 示例预测新地点（可自定义数值）
gen new_pop = 100000
gen new_income = 20000
gen new_comp = 3
display "==== 模拟一个新站点的销售预测 ===="
display " 新地点: pop = 100000, income = 20000, competitors = 3"
display " 请输入："
display " regress y competitors pop income"
display " 生成预测变量："
display " predict yhat"
display " 或者手动带入模型系数进行计算"

*************************************************************
* END OF SCRIPT
*************************************************************
