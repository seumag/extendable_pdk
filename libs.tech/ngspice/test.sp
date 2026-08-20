* output curves
.include /home/sebastian/proyectos/PLD/Layouts/toy_pdk/libs.tech/ngspice/tft_n.sp
Vg g 0 0
Vd d 0 0
X1 d g 0 tft_n w=50u l=100u
.dc Vd 0 10 10m Vg 1 10 1
.control
run
plot -i(Vd)
.endc
.end