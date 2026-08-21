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
N 30 -40 100 -50 {
lab=out}
N 30 10 100 20 {
lab=GND}
N 280 -40 350 -40 {
lab=out}
N 690 -330 720 -330 {
lab=Vg}
N 690 -290 730 -290 {
lab=inv_out}
N 730 -290 740 -290 {
lab=inv_out}
N 690 -310 700 -310 {
lab=out_ring}
N 700 -310 720 -310 {
lab=out_ring}
N 630 110 640 110 {
lab=inv_out}
N 480 110 550 110 {
lab=#net1}
C {gnd.sym} 100 20 0 0 {name=l1 lab=GND}
C {gnd.sym} -140 -70 0 0 {name=l2 lab=GND}
C {lab_pin.sym} -140 -130 3 1 {name=p4 sig_type=std_logic lab=Vg}
C {code.sym} 80 -290 0 0 {name=s1 only_toplevel=false value=".tran 10n 2000u uic
.save all"}
C {code.sym} -55 -290 0 0 {name=s0 only_toplevel=false value=".include /home/sebastian/proyectos/PLD/Layouts/toy_pdk/libs.tech/ngspice/tft_n.sp"}
C {lab_pin.sym} 130 -80 2 0 {name=p5 sig_type=std_logic lab=out
}
C {vsource.sym} -140 -100 0 0 {name=V1 value="PULSE(0 3 10u 100n 100n 500u 1000u)" savecurrent=false}
C {r_semi.sym} 80 -160 1 0 {name=X2 w=1u l=100u}
C {code.sym} -195 -290 0 0 {name=s2 only_toplevel=false value=".include /home/sebastian/proyectos/PLD/Layouts/toy_pdk/libs.tech/ngspice/r_semi.sp"}
C {lab_pin.sym} 100 -140 3 1 {name=p2 sig_type=std_logic lab=Vg}
C {code.sym} -325 -280 0 0 {name=s3 only_toplevel=false value=".include /home/sebastian/proyectos/PLD/Layouts/toy_pdk/libs.tech/ngspice/mim_cap.sp"}
C {mim_cap.sym} 190 0 0 0 {name=X1 w=500u l=500u}
C {mim_cap.sym} -60 -10 0 0 {name=X3 w=500u l=500u}
C {tft_n.sym} 330 0 0 0 {name=X4 w=10u l=10u m=1}
C {gnd.sym} 400 -10 0 0 {name=l4 lab=GND}
C {inv.sym} 370 110 0 0 {name=x5}
C {lab_pin.sym} 390 70 3 1 {name=p3 sig_type=std_logic lab=Vg}
C {gnd.sym} 390 160 0 0 {name=l5 lab=GND}
C {lab_pin.sym} 310 110 0 0 {name=p6 sig_type=std_logic lab=out
}
C {lab_pin.sym} 640 110 2 0 {name=p7 sig_type=std_logic lab=inv_out

}
C {ring_osc.sym} 540 -300 0 0 {name=x6}
C {lab_pin.sym} 400 -70 3 1 {name=p8 sig_type=std_logic lab=Vg}
C {lab_pin.sym} 720 -330 3 1 {name=p9 sig_type=std_logic lab=Vg}
C {gnd.sym} 690 -270 0 0 {name=l6 lab=GND}
C {lab_pin.sym} 740 -290 0 1 {name=p10 sig_type=std_logic lab=inv_out}
C {lab_pin.sym} 720 -310 0 1 {name=p11 sig_type=std_logic lab=out_ring}
C {r_semi.sym} 530 130 0 0 {name=X7 w=25u l=100u}
