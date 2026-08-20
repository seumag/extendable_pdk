v {xschem version=3.4.5 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N 100 20 200 20 {
lab=GND}
N 100 -50 100 -40 {
lab=out}
N 100 -40 200 -40 {
lab=out}
N 130 -80 130 -40 {
lab=out}
N 280 -40 280 -30 {
lab=out}
N 200 -40 280 -40 {
lab=out}
N 200 20 280 20 {
lab=GND}
C {gnd.sym} 100 20 0 0 {name=l1 lab=GND}
C {gnd.sym} -140 -70 0 0 {name=l2 lab=GND}
C {gnd.sym} -60 -70 0 0 {name=l3 lab=GND}
C {lab_pin.sym} -140 -130 3 1 {name=p4 sig_type=std_logic lab=Vg}
C {code.sym} 80 -290 0 0 {name=s1 only_toplevel=false value=".tran 10n 2000u uic
.save all"}
C {code.sym} -55 -290 0 0 {name=s0 only_toplevel=false value=".include /home/sebastian/proyectos/PLD/Layouts/toy_pdk/libs.tech/ngspice/tft_n.sp"}
C {lab_pin.sym} 130 -80 2 0 {name=p5 sig_type=std_logic lab=out
}
C {vsource.sym} -140 -100 0 0 {name=V1 value="PULSE(0 3 10u 100n 100n 500u 1000u)" savecurrent=false}
C {r_semi.sym} 80 -150 1 0 {name=X2 w=1u l=10u}
C {code.sym} -195 -290 0 0 {name=s2 only_toplevel=false value=".include /home/sebastian/proyectos/PLD/Layouts/toy_pdk/libs.tech/ngspice/r_semi.sp"}
C {lab_pin.sym} 100 -130 3 1 {name=p2 sig_type=std_logic lab=Vg}
C {mim_cap.sym} 190 0 0 0 {}
C {code.sym} -325 -280 0 0 {name=s3 only_toplevel=false value=".include /home/sebastian/proyectos/PLD/Layouts/toy_pdk/libs.tech/ngspice/mim_cap.sp"}
