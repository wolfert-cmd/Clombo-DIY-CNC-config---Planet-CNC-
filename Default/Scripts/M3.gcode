(Start spindle CW)

G09

o<toolcheck> if [#<_hw_input|6> EQ 0]
  (msg,ERROR: Tool change cylinder is not retracted! Spindle start aborted.)
  M2
o<toolcheck> endif

o<probecheck> if [#<_current_tool> EQ 99]
  (msg,ERROR: Probe loaded! Spindle start aborted.)
  M2
o<probecheck> endif

o<toolcheck> if [#<_current_tool> EQ 0]
  (msg,ERROR: no tool loaded! Spindle start aborted.)
  M2
o<toolcheck> endif

(starting spindle fan and purge air)

M63 P1 Q25000 E98
M62 P5 Q1
M64 H1 P6 Q1

M3

o<chk> if[LNOT[ACTIVE[]]]
  M99
o<chk> endif


(expr, exec(1, "#VFD_Run"))
G09
o<vfdwait3> while [#<_vfd_ready> EQ 0]
  G4 P0.2
  G09
o<vfdwait3> endwhile
o<vfdfail3a> if [#<_vfd_ready> EQ [-1]]
  (msg,Spindle did not reach speed in time - program aborted)
  M2
o<vfdfail3a> endif
o<vfdfail3b> if [#<_vfd_ready> EQ [-2]]
  (msg,No communication with V20 - program aborted)
  M2
o<vfdfail3b> endif
o<vfdfail3c> if [#<_vfd_ready> EQ [-4]]
  (msg,V20 drive fault - program aborted)
  M2
o<vfdfail3c> endif


(o<PlanetCNC> if [#<_spindle_delay_start> GT 0])
(G04 P[20*#<_spindlespeed_rpm>/24000+2])
(startup time calculated from VFD full speed time times target speed divided by max speed plus safety factor)
(o<PlanetCNC> endif)