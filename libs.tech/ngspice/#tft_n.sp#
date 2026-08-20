* --- Oxide TFT Behavioural Model
* Drain Current as function of Vgs, Vds
* Ignoring Subtreshold Slope, Id = 0 if Vgs > Vth
* Region linear Id = uCᵢ (W/L) [(Vgs−Vth)·Vds − Vds²/2]
* Saturacion Id = (uCᵢ/2)(W/L)(Vgs−Vth)²

.include tech_params.sp

.subckt tft_n d g s w=10u l=10u m=1
+ mu_ci=mu_ci_n vth=vth_n
+ lambda=0.005 delta=50m

* internal probe nodes (plot these while debugging!)
Bvgt   vgt_i  0  V={max(V(g,s)-vth, 0)}
Bveff  vdse_i 0  V={ 0.5*( V(d,s)+V(vgt_i)
+   - sqrt((V(d,s)-V(vgt_i))*(V(d,s)-V(vgt_i)) + delta*delta) ) }

* the transistor: one current source, d -> s
Bid    d s  I={ m*mu_ci*(w/l)
+              * ( V(vgt_i)*V(vdse_i) - 0.5*V(vdse_i)*V(vdse_i) )
+              * (1 + lambda*V(d,s)) }

* crude but essential: gate capacitance so transient sims aren't instantaneous
Cgs g s {0.5*cox_n*w*l*m}
Cgd g d {0.5*cox_n*w*l*m}

.ends tft_n