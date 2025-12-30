* 1.使用"数据3E"数据文件为例，使用独立样本T检验过程检验amountc与amountd之间是否存在明显的差别。
ttest amountc = amountd, unpaired

* 2. 使用"数据3E"数据文件为例，使用配对样本T检验过程检验 amountc与amountd之间是否存在明显的差别。
ttest amountc = amountd

* 3. 使用"数据3E"数据文件为例，对amountc变量执行单一样本标准差的假设检验，检验其标准差是否等于100。
sdtest amountc = 100

* 4. 使用"数据3E"数据文件为例，通过双样本方差（标准差）假设检验判断amountc和amountd两个变量样本的波动情况是否相同。

sdtest amountc = amountd


