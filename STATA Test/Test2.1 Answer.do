use "习题2.dta", clear

* 1) Y1 的主要描述性统计量
summarize Y1, detail

* 2) Y2 的详细描述性统计量
summarize Y2, detail
tabstat Y2, statistics(mean sd min max p50 skewness kurtosis)

* 3) Y3 的平均数、总和、极差、方差
summarize Y3
display "平均数 = " r(mean)
display "总和 = " r(sum)
display "极差 = " r(max) - r(min)
display "方差 = " r(Var)

* 或者使用 tabstat
tabstat Y3, statistics(mean sum range variance)