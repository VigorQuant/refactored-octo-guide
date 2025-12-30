* 1. 打开数据文件
use "习题2B.dta", clear

* 2. 查看数据结构（确认变量名）
list

* 3. 绘制饼图（直接使用变量值）
graph pie 北京 天津 河北 山西 内蒙古, ///
    title("华北地区指标分布") ///
    plabel(_all name, size(small) color(white)) ///
    plabel(_all percent, gap(5) format(%2.1f)) ///
    legend(position(3) cols(1) ///
    label(1 "北京市") label(2 "天津市") ///
    label(3 "河北省") label(4 "山西省") ///
    label(5 "内蒙古自治区")) ///
    pie(1, color(red*0.8))   // 北京颜色 ///
    pie(2, color(blue*0.8))  // 天津颜色 ///
    pie(3, color(green*0.8)) // 河北颜色 ///
    pie(4, color(purple*0.8)) // 山西颜色 ///
    pie(5, color(orange*0.8)) // 内蒙古颜色

// * 4. 导出图形（可选）
graph export "华北地区饼图.png", width(1000) replace