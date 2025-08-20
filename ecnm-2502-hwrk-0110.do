clear all

set seed 20250813

set obs 250
generate double x = rnormal(0,1)      // x_i ~ N(0,1)
generate double y = rchi2(5)          // y_i ~ chi-square with 5 degrees of freedom

summarize x y

* Hist & kernel for x
twoway (hist x, frequency bin(20)) (kdensity x), ///
    title("x ~ N(0,1): Histogram + Kernel") ///
    xtitle("x") ytitle("Frequency/Density") name(gx, replace)

* Hist & kernel for y
twoway (hist y, frequency bin(20)) (kdensity y), ///
    title("y ~ Chi-square(5): Histogram + Kernel") ///
    xtitle("y") ytitle("Frequency/Density") name(gy, replace)

* Receive Python variable 'a' into Stata macro
display "Parameter a = " `a'

generate double W = `a' * x
generate double Z = `a' + x

summarize W Z

graph export "hist_kern_x.png", name(gx) replace
graph export "hist_kern_y.png", name(gy) replace

