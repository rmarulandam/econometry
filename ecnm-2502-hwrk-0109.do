*******************************************************
* Monte Carlo & correlations — z ~ N(0,1), y=5+z, w=5+3z
* Save as: simulate_corr.do
*******************************************************

clear all

set seed 12345

*---------------------------
* 1) Generate data
*---------------------------
set obs 500
generate double z = rnormal(0,1)     // z_i ~ N(0,1)
generate double y = 5 + z            // shift only
generate double w = 5 + 3*z          // shift + scale

* Quick checks
summarize z y w

*---------------------------
* 2) Histograms (frequencies)
*---------------------------
histogram z, frequency bin(20) normal ///
    title("Histogram of z ~ N(0,1) (n=500)") ///
    xtitle("z") ytitle("Frequency") name(h_z, replace)
graph export "hist_z.png", replace

histogram y, frequency bin(20) ///
    title("Histogram of y = 5 + z (shifted)") ///
    xtitle("y") ytitle("Frequency") name(h_y, replace)
graph export "hist_y.png", replace

histogram w, frequency bin(20) ///
    title("Histogram of w = 5 + 3z (shifted & scaled)") ///
    xtitle("w") ytitle("Frequency") name(h_w, replace)
graph export "hist_w.png", replace

*---------------------------
* 3) Correlations (Stata)
*---------------------------
display as text "Pairwise correlations from Stata:"
corr z y w

*---------------------------
* 4) Correlations computed “by hand”
*    r_xy = sum((x-xbar)(y-ybar)) / ((n-1)*s_x*s_y)
*---------------------------

quietly summarize z, meanonly
scalar zbar = r(mean)
scalar sz   = r(sd)
scalar n    = r(N)

quietly summarize y, meanonly
scalar ybar = r(mean)
scalar sy   = r(sd)

quietly summarize w, meanonly
scalar wbar = r(mean)
scalar sw   = r(sd)

* Products for each pair
generate double p_zy = (z - zbar)*(y - ybar)
generate double p_zw = (z - zbar)*(w - wbar)
generate double p_yw = (y - ybar)*(w - wbar)

quietly summarize p_zy, meanonly
scalar num_zy = r(sum)
quietly summarize p_zw, meanonly
scalar num_zw = r(sum)
quietly summarize p_yw, meanonly
scalar num_yw = r(sum)

* Sample correlations
scalar r_zy = num_zy / ((n-1)*sz*sy)
scalar r_zw = num_zw / ((n-1)*sz*sw)
scalar r_yw = num_yw / ((n-1)*sy*sw)

display as text "Pairwise correlations computed manually:"
display as result "corr(z,y) = " %6.4f r_zy
display as result "corr(z,w) = " %6.4f r_zw
display as result "corr(y,w) = " %6.4f r_yw

* (Optional) Save a small table
preserve
clear
input str10 pair double r_manual
"z,y" .
"z,w" .
"y,w" .
end
replace r_manual = r_zy in 1
replace r_manual = r_zw in 2
replace r_manual = r_yw in 3
list, noobs abbreviate(12)
export delimited using "manual_correlations.csv", replace
restore

*******************************************************
* Notes for interpretation (guides while you view the graphs):
* - y = 5 + z is a pure shift of z: same shape/dispersion, center moved to 5.
* - w = 5 + 3z shifts AND stretches z: same shape, mean ~5, SD ~3.
* - Correlations with z stay near +1 because y and w are affine transforms of z
*   with positive slope (sample noise makes them slightly < 1).
*******************************************************
