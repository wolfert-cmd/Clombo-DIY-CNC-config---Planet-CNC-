(print,Stop spindle)

M5

o<chk> if[LNOT[ACTIVE[]]]
  M99
o<chk> endif


(expr, exec(0, "#VFD_Run"))
G09
o<vfdwait5> while [#<_vfd_ready> EQ 0]
  G4 P0.2
  G09
o<vfdwait5> endwhile
o<vfdfail5a> if [#<_vfd_ready> EQ [-1]]
  (msg,Spindle did not stop in time - program aborted)
  M2
o<vfdfail5a> endif
o<vfdfail5b> if [#<_vfd_ready> EQ [-2]]
  (msg,No communication with V20 - program aborted)
  M2
o<vfdfail5b> endif
o<vfdfail5c> if [#<_vfd_ready> EQ [-4]]
  (msg,V20 drive fault - program aborted)
  M2
o<vfdfail5c> endif


(o<PlanetCNC> if [#<_spindle_delay_stop> GT 0])
(G04 P[45*#<_spindlespeed_rpm>/24000+1.5])
(rampdown time calculated from VFD full speed time times target speed divided by max speed plus safety factor)
(o<PlanetCNC> endif)

M62 P5 Q0
M63 P1 Q25000 E0
M64 H1 P6 Q0