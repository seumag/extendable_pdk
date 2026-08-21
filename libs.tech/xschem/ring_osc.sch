v {xschem version=3.4.5 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N -230 -630 -230 -570 {
lab=Vcc}
N -230 -630 280 -630 {
lab=Vcc}
N 280 -630 280 -570 {
lab=Vcc}
N 10 -630 10 -570 {
lab=Vcc}
N -230 -470 -230 -400 {
lab=Vss}
N -230 -400 280 -400 {
lab=Vss}
N 280 -470 280 -400 {
lab=Vss}
N 10 -470 10 -400 {
lab=Vss}
N -140 -520 -70 -520 {
lab=#net1}
N 100 -520 200 -520 {
lab=#net2}
N -340 -520 -310 -520 {
lab=in}
N 370 -520 400 -520 {
lab=out}
N -350 -520 -330 -520 {
lab=in}
C {inv.sym} -250 -520 0 0 {name=x1}
C {inv.sym} -10 -520 0 0 {name=x2}
C {inv.sym} 260 -520 0 0 {name=x3}
C {iopin.sym} 400 -520 0 0 {name=p1 lab=out

}
C {iopin.sym} 10 -400 1 0 {name=p2 lab=Vss
}
C {iopin.sym} 10 -630 3 0 {name=p3 lab=Vcc
}
C {iopin.sym} -350 -520 2 0 {name=p4 lab=in

}
