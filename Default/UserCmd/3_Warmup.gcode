(Clombo CNC - spindle warmup in 3 stages)
(Defaults - change here if you want other start values)
#<t1> = 2
#<s1> = 6000
#<t2> = 2
#<s2> = 12000
#<t3> = 2
#<s3> = 18000

(dlgname,Spindle Warmup, opt=1)
(dlg,Time in minutes / speed in rpm. Time 0 = skip stage, typ=label, x=20, w=320, color=0xffa500)
(dlg,Stage 1 time [min], x=0, dec=1, def=t1, min=0, max=60, param=t1)
(dlg,Stage 1 speed [rpm], x=0, dec=0, def=s1, min=0, max=24000, param=s1)
(dlg,Stage 2 time [min], x=0, dec=1, def=t2, min=0, max=60, param=t2)
(dlg,Stage 2 speed [rpm], x=0, dec=0, def=s2, min=0, max=24000, param=s2)
(dlg,Stage 3 time [min], x=0, dec=1, def=t3, min=0, max=60, param=t3)
(dlg,Stage 3 speed [rpm], x=0, dec=0, def=s3, min=0, max=24000, param=s3)
(dlgshow)

o<wu1> if [#<t1> GT 0]
  (print,Warmup stage 1: #<s1,0> rpm for #<t1,1> min)
  M3 S#<s1>
  G4 P[#<t1> * 60]
o<wu1> endif
o<wu2> if [#<t2> GT 0]
  (print,Warmup stage 2: #<s2,0> rpm for #<t2,1> min)
  M3 S#<s2>
  G4 P[#<t2> * 60]
o<wu2> endif
o<wu3> if [#<t3> GT 0]
  (print,Warmup stage 3: #<s3,0> rpm for #<t3,1> min)
  M3 S#<s3>
  G4 P[#<t3> * 60]
o<wu3> endif
M5
(print,Warmup finished)
