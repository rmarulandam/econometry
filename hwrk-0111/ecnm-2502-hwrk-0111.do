clear
set more off
set obs 100
gen double i = (_n - 50)/25
gen n = _n

* Density values
gen double dn   = normalden(i)
gen double dt1  = tden(1, i)
gen double dt5  = tden(5, i)
gen double dt100= tden(100, i)