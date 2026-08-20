* --- Oxide TFT process constants (the "materials database") ---


.param eps0=8.854e-12  
.param epsr_ins=6.5
.param t_ins=200n
.param mu_fe_n=1e-2
.param vth_n=1.0
.param rho_semi=5*1e-3
.param t_semi=50n

* --- derived constants (computed once, consumed everywhere) ---
.param cox_n={eps0*epsr_ins/t_ins}
.param mu_ci_n={mu_fe_n*cox_n}
.param rsheet_semi={rho_semi/t_semi}