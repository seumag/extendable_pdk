* --- Metal-Insulator-Metal  Capacitor ---
.include tech_params.sp

.subckt mim_cap b t  w=50u l=50u
C1 b t {cox_n*l*w}
.ends