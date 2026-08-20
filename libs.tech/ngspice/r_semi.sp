* --- Semiconductor Resistor ---
.include tech_params.sp

.subckt r_semi i d  w=2u l=20u
R1 i d {rsheet_semi*l/w}
.ends