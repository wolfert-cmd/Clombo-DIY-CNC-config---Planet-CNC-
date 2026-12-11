(Check Active)
o<chk_active> if[LNOT[ACTIVE[]]]
  M6
  M99
o<chk_active> endif

(Check Enable)
o<chk_enable> if [LNOT[#<_tc_enable>]]
  M6
  M99
o<chk_enable> endif

(Check Sensor)
o<chk_sensor> if[[#<_tc_toolmeasure>] AND [#<_probe_pin_1> EQ 0] AND [#<_probe_pin_2> EQ 0]]
  (msg,Sensor is not configured)
  M2
o<chk_sensor> endif

(Skip Same Tool)
o<sametool> if [#<_tc_skipsame> AND [#<_current_tool> EQ #<_selected_tool>]]
  (print,Tool Change: Skip Same Tool)
  M99
o<sametool> endif

(print,Tool Change)
(Store And Set Modal State)
M73
G17 G08 G15 G90 G91.1 G90.2 G94
M50P0
M55P0
M56P0
M57P0
M10P1
M11P1

#<toisset> = 0
#<wstartx> = #<_x>
#<wstarty> = #<_y>
#<wstartz> = #<_z>

(Init Code)
o<code> if [#<_tc_initcode_en>]
  $#<_tc_initcode>
o<code> endif

(Spindle)
#<spindle> = #<_spindle>
#<spindlespeed> = #<_spindlespeed>
o<spindleon> if [#<_tc_spindlecheck> AND [#<spindle> NE 5]]
  (print,  Spindle is ON)
  M5
o<spindleon> endif

(Move To Safe Height)
o<safeheight> if [#<_tc_safeheight_en>]
  (print,  Move to safe height)
  G53 G00 Z#<_tc_safeheight>
o<safeheight> endif

(Move To Position)
o<po> if [#<_tc_pos_en>]
  (print,  Move to position)
  o<safeheight> if [#<_tc_safeheight_en>]
    G53 G00 X#<_tc_pos_x> Y#<_tc_pos_y>
    G53 G00 Z#<_tc_pos_z>
  o<safeheight> else
    G53 G00 X#<_tc_pos_x> Y#<_tc_pos_y> Z#<_tc_pos_z>
  o<safeheight> endif
o<po> endif

(Begin Code)
o<code> if [#<_tc_begincode_en>]
  $#<_tc_begincode>
o<code> endif

G09

(Message & Pause)
o<action> if [AND[#<_tc_action>, 1]]
  o<tn> if [#<_toolchangename>]
    (msg,Change tool to\  #<_toolchangename>)
  o<tn> else
    (msg,Change tool:\  #<_current_tool,0>: #<_current_toolname>\to\  #<_selected_tool,0>: #<_selected_toolname>)
  o<tn> endif
o<action> else
  o<tn> if [#<_toolchangename>]
    (print,  Change tool to #<_toolchangename>)
  o<tn> else
    (print,  Change tool #<_current_tool,0> to #<_selected_tool,0>)
  o<tn> endif
o<action> endif
o<action> if [AND[#<_tc_action>, 2]]
  M0
o<action> endif
G09


(Configure 3D Probe)
o<probe_tool> if [#<_selected_tool> EQ 99]
  (Wait until 3D probe cable is connected and NC circuit is closed)
  o<probe_connected> while [#<_input|8> NE 0]
    (msg,Connect 3D probe cable)
  o<probe_connected> endwhile

  (Enable Probe 1 on Input 8 only after input is ready)
  #<_probe_pin_1> = 8
o<probe_tool> else
  (Disable Probe 1 for all other tools)
  #<_probe_pin_1> = 0
o<probe_tool> endif



(ATC)
o<atcen> if [#<_tc_atc_en>]
  (print,  ATC enabled)

  (Unload Tool)
  o<unload> if [#<_current_tool> GT 0]
    (print,  Unload tool #<_current_tool,0>)
    o<chk_exists> if [#<_tool_exists|#<_current_tool>> EQ 0]
      (msg,Current tool #<_current_tool,0> does not exist in tool table)
      M2
    o<chk_exists> endif

    o<skip> if [#<_tool_skipchange|#<_current_tool>> EQ 0]
      #<unposx> = #<_tool_tc_x|#<_current_tool>>
      #<unposy> = #<_tool_tc_y|#<_current_tool>>
      #<unposz> = #<_tool_tc_z|#<_current_tool>>
      o<slot> if [#<_current_slot> GT 0]
        #<unposx> = [#<unposx> + #<_slot_tc_x|#<_current_slot>>]
        #<unposy> = [#<unposy> + #<_slot_tc_y|#<_current_slot>>]
        #<unposz> = [#<unposz> + #<_slot_tc_z|#<_current_slot>>]
      o<slot> endif

      (Unload Code)
      o<code> if [#<_tc_unloadincode_en>]
        $#<_tc_unloadincode>
      o<code> endif

      (Unload In Move)
      o<unin> if [#<_tc_unload_in_en>]
        #<unposx_in1> = [#<unposx> - #<_tc_unload_in1_x>]
        #<unposy_in1> = [#<unposy> - #<_tc_unload_in1_y>]
        #<unposz_in1> = [#<unposz> - #<_tc_unload_in1_z>]
        #<unposx_in2> = [#<unposx_in1> - #<_tc_unload_in2_x>]
        #<unposy_in2> = [#<unposy_in1> - #<_tc_unload_in2_y>]
        #<unposz_in2> = [#<unposz_in1> - #<_tc_unload_in2_z>]
        (print,  Unload in2 position X#<unposx_in2> Y#<unposy_in2> Z#<unposz_in2>)
        (print,  Unload in1 position X#<unposx_in1> Y#<unposy_in1> Z#<unposz_in1>)
        o<unpos> if [#<_tc_safeheight_en>]
          G53 G00 X#<unposx_in2> Y#<unposy_in2>
          G09
          G53 G00 Z#<unposz_in2>
          G09
        o<unpos> else
          G53 G00 X#<unposx_in2> Y#<unposy_in2> Z#<unposz_in2>
          G09
        o<unpos> endif
        G53 G01 X#<unposx_in1> Y#<unposy_in1> Z#<unposz_in1> F#<_tc_atc_speed2>
        G09
        G53 G01 X#<unposx> Y#<unposy> Z#<unposz> F#<_tc_atc_speed>
        G09
      o<unin> endif

      (Unload Pin1-1)
      o<unp11> if [[#<_tc_unload_pin1> GT 0] AND [#<_tc_unload_pin1set1> GT 0]]
        M62 P#<_tc_unload_pin1> Q[#<_tc_unload_pin1set1>-1]
      o<unp11> endif
      o<und11> if [#<_tc_unload_pin1delay1> GT 0]
        G04 P#<_tc_unload_pin1delay1>
      o<und11> endif
      (Unload Pin1-2)
      o<unp12> if [[#<_tc_unload_pin1> GT 0] AND [#<_tc_unload_pin1set2> GT 0]]
        M62 P#<_tc_unload_pin1> Q[#<_tc_unload_pin1set2>-1]
      o<unp12> endif
      o<und12> if [#<_tc_unload_pin1delay2> GT 0]
        G04 P#<_tc_unload_pin1delay2>
      o<und12> endif

      (Unload Pin2-1)
      o<unp21> if [[#<_tc_unload_pin2> GT 0] AND [#<_tc_unload_pin2set1> GT 0]]
        M62 P#<_tc_unload_pin2> Q[#<_tc_unload_pin2set1>-1]
      o<unp21> endif
      o<und21> if [#<_tc_unload_pin2delay1> GT 0]
        G04 P#<_tc_unload_pin2delay1>
      o<und21> endif
      (Unload Pin2-2)
      o<unp22> if [[#<_tc_unload_pin2> GT 0] AND [#<_tc_unload_pin2set2> GT 0]]
        M62 P#<_tc_unload_pin2> Q[#<_tc_unload_pin2set2>-1]
      o<unp22> endif
      o<und22> if [#<_tc_unload_pin2delay2> GT 0]
        G04 P#<_tc_unload_pin2delay2>
      o<und22> endif

      (Unload Code)
      o<code> if [#<_tc_unloadcode_en>]
        $#<_tc_unloadcode>
      o<code> endif

      (Unload Out Move)
      o<unout> if [#<_tc_unload_out_en>]
        #<unposx_out1> = [#<unposx> + #<_tc_unload_out1_x>]
        #<unposy_out1> = [#<unposy> + #<_tc_unload_out1_y>]
        #<unposz_out1> = [#<unposz> + #<_tc_unload_out1_z>]
        #<unposx_out2> = [#<unposx_out1> + #<_tc_unload_out2_x>]
        #<unposy_out2> = [#<unposy_out1> + #<_tc_unload_out2_y>]
        #<unposz_out2> = [#<unposz_out1> + #<_tc_unload_out2_z>]
        (print,  Unload out1 position X#<unposx_out1> Y#<unposy_out1> Z#<unposz_out1>)
        (print,  Unload out2 position X#<unposx_out2> Y#<unposy_out2> Z#<unposz_out2>)
        G53 G01 X#<unposx_out1> Y#<unposy_out1> Z#<unposz_out1> F#<_tc_atc_speed>
        G09
        G53 G01 X#<unposx_out2> Y#<unposy_out2> Z#<unposz_out2> F#<_tc_atc_speed2>
        G09
        o<safeheight> if [#<_tc_safeheight_en>]
          G53 G00 Z#<_tc_safeheight>
          G09
        o<safeheight> endif
      o<unout> endif
      (Unload Out Code)
      o<code> if [#<_tc_unloadoutcode_en>]
        $#<_tc_unloadoutcode>
      o<code> endif

    o<skip> endif
  o<unload> endif

  M61 Q0

  (Load Tool)
  o<load> if [#<_selected_tool> GT 0]
    (print,  Load tool #<_selected_tool,0>)

    o<chk_exists> if [#<_tool_exists|#<_selected_tool>> EQ 0]
      (msg,Selected tool #<_selected_tool,0> does not exist in tool table)
      M2
    o<chk_exists> endif

    o<skip> if [#<_tool_skipchange|#<_selected_tool>> EQ 0]
      #<ldposx> = #<_tool_tc_x|#<_selected_tool>>
      #<ldposy> = #<_tool_tc_y|#<_selected_tool>>
      #<ldposz> = #<_tool_tc_z|#<_selected_tool>>
      o<slot> if [#<_selected_slot> GT 0]
        #<ldposx> = [#<ldposx> + #<_slot_tc_x|#<_selected_slot>>]
        #<ldposy> = [#<ldposy> + #<_slot_tc_y|#<_selected_slot>>]
        #<ldposz> = [#<ldposz> + #<_slot_tc_z|#<_selected_slot>>]
      o<slot> endif

      (Load Code)
      o<code> if [#<_tc_loadincode_en>]
        $#<_tc_loadincode>
      o<code> endif

      (Load In Move)
      o<ldin> if [#<_tc_load_in_en>]
        #<ldposx_in1> = [#<ldposx> - #<_tc_load_in1_x>]
        #<ldposy_in1> = [#<ldposy> - #<_tc_load_in1_y>]
        #<ldposz_in1> = [#<ldposz> - #<_tc_load_in1_z>]
        #<ldposx_in2> = [#<ldposx_in1> - #<_tc_load_in2_x>]
        #<ldposy_in2> = [#<ldposy_in1> - #<_tc_load_in2_y>]
        #<ldposz_in2> = [#<ldposz_in1> - #<_tc_load_in2_z>]
        (print,  Load in2 position X#<ldposx_in2> Y#<ldposy_in2> Z#<ldposz_in2>)
        (print,  Load in1 position X#<ldposx_in1> Y#<ldposy_in1> Z#<ldposz_in1>)
        o<ldpos> if [#<_tc_safeheight_en>]
          G53 G00 X#<ldposx_in2> Y#<ldposy_in2>
          G09
          G53 G00 Z#<ldposz_in2>
          G09
        o<ldpos> else
          G53 G00 X#<ldposx_in2> Y#<ldposy_in2> Z#<ldposz_in2>
          G09
        o<ldpos> endif
        G53 G01 X#<ldposx_in1> Y#<ldposy_in1> Z#<ldposz_in1> F#<_tc_atc_speed2>
        G09
        G53 G01 X#<ldposx> Y#<ldposy> Z#<ldposz> F#<_tc_atc_speed>
        G09
      o<ldin> endif

      (Load Pin1-1)
      o<ldp11> if [[#<_tc_load_pin1> GT 0] AND [#<_tc_load_pin1set1> GT 0]]
        M62 P#<_tc_load_pin1> Q[#<_tc_load_pin1set1>-1]
      o<ldp11> endif
      o<ldd11> if [#<_tc_load_pin1delay1> GT 0]
        G04 P#<_tc_load_pin1delay1>
      o<ldd11> endif
      (Load Pin1-2)
      o<ldp12> if [[#<_tc_load_pin1> GT 0] AND [#<_tc_load_pin1set2> GT 0]]
        M62 P#<_tc_load_pin1> Q[#<_tc_load_pin1set2>-1]
      o<ldp12> endif
      o<ldd12> if [#<_tc_load_pin1delay2> GT 0]
        G04 P#<_tc_load_pin1delay2>
      o<ldd12> endif

      (Load Pin2-1)
      o<ldp21> if [[#<_tc_load_pin2> GT 0] AND [#<_tc_load_pin2set1> GT 0]]
        M62 P#<_tc_load_pin2> Q[#<_tc_load_pin2set1>-1]
      o<ldp21> endif
      o<ldd21> if [#<_tc_load_pin2delay1> GT 0]
        G04 P#<_tc_load_pin2delay1>
      o<ldd21> endif
      (Load Pin2-2)
      o<ldp22> if [[#<_tc_load_pin2> GT 0] AND [#<_tc_load_pin2set2> GT 0]]
        M62 P#<_tc_load_pin2> Q[#<_tc_load_pin2set2>-1]
      o<ldp22> endif
      o<ldd22> if [#<_tc_load_pin2delay2> GT 0]
        G04 P#<_tc_load_pin2delay2>
      o<ldd22> endif

      (Load Code)
      o<code> if [#<_tc_loadcode_en>]
        $#<_tc_loadcode>
      o<code> endif

      (Load Out Move)
      o<ldout> if [#<_tc_load_out_en>]
        #<ldposx_out1> = [#<ldposx> + #<_tc_load_out1_x>]
        #<ldposy_out1> = [#<ldposy> + #<_tc_load_out1_y>]
        #<ldposz_out1> = [#<ldposz> + #<_tc_load_out1_z>]
        #<ldposx_out2> = [#<ldposx_out1> + #<_tc_load_out2_x>]
        #<ldposy_out2> = [#<ldposy_out1> + #<_tc_load_out2_y>]
        #<ldposz_out2> = [#<ldposz_out1> + #<_tc_load_out2_z>]
        (print,  Unload out1 position X#<ldposx_out1> Y#<ldposy_out1> Z#<ldposz_out1>)
        (print,  Unload out2 position X#<ldposx_out2> Y#<ldposy_out2> Z#<ldposz_out2>)
        G53 G01 X#<ldposx_out1> Y#<ldposy_out1> Z#<ldposz_out1> F#<_tc_atc_speed>
        G09
        G53 G01 X#<ldposx_out2> Y#<ldposy_out2> Z#<ldposz_out2> F#<_tc_atc_speed2>
        G09
        o<safeheight> if [#<_tc_safeheight_en>]
          G53 G00 Z#<_tc_safeheight>
          G09
        o<safeheight> endif
      o<ldout> endif

      (Load Out Code)
      o<code> if [#<_tc_loadoutcode_en>]
        $#<_tc_loadoutcode>
      o<code> endif

    o<skip> endif
  o<load> endif

  M6
o<atcen> else
  M6
o<atcen> endif

(Measure Tool Offset)
o<tomeasure> if [[#<_tc_toolmeasure> GT 0] AND [#<_tool_skipmeasure|#<_current_tool>> EQ 0]]
  G09
  (print,  Measure tool)
  #<sox> = [DEF[#<_tool_so_x|#<_current_tool>>,0]]
  #<soy> = [DEF[#<_tool_so_y|#<_current_tool>>,0]]
  #<soz> = [DEF[#<_tool_so_z|#<_current_tool>>,0]]

  G53 G00 Z#<_tooloff_safeheight>
  G53 G00 X[#<_tooloff_sensorx> - #<sox>] Y[#<_tooloff_sensory> - #<soy>]
  G53 G00 Z#<_tooloff_rapidheight>

(toolsetter air blast)
M64 H1 P3 Q1
;M64 H1 P5 Q1
G04 P0.6
M64 H1 P3 Q0
;M64 H1 P5 Q0


  M11P0
  G53 G38.2 Z-100000 F#<_tooloff_speed>
  G91 G53 G01 Z[+#<_tooloff_swdist>]

(toolsetter air blast)
M64 H1 P3 Q1
;M64 H1 P5 Q1
G04 P0.6
M64 H1 P3 Q0
;M64 H1 P5 Q0


  o<low> if [#<_tooloff_speed_low> GT 0]
    G90 G53 G38.2 Z-100000 F#<_tooloff_speed_low>
    G91 G53 G01 Z[+#<_tooloff_swdist>] F#<_tooloff_speed>
  o<low> endif
  M11P1 G90

  G53 G00 Z#<_tooloff_safeheight>
  o<chk> if[ACTIVE[] AND NOTEXISTS[#<_probe_z>]]
    (msg,Measuring failed)
    M2
  o<chk> endif

  #<off> = [#<_probe_z> - #<_tooloff_sensorz> - #<soz>]

  o<tmset> if [#<_tc_toolmeasure> EQ 2]
    (print,  Set tooltable Z#<off>)
    G10 L1 P#<_current_tool> Z#<off>
    #<toisset>=2
  o<tmset> elseif [#<_tc_toolmeasure> EQ 1]
    (print,  Set tool offset Z#<off>)
    G43.1 Z#<off>
    #<toisset>=1
  o<tmset> endif
o<tomeasure> endif

(Set Tool Offset)
o<toset> if [#<_tc_tooloff_en>]
  M72
  M71
  (print,  Enable tool offset)
  o<tois> if [#<_tc_tooloff_en> EQ 2]
    G43
  o<tois> elseif [#<_tc_tooloff_en> EQ 1]
    G43.1
  o<tois> endif
o<toset> endif

(End Code)
o<code> if [#<_tc_endcode_en>]
  $#<_tc_endcode>
o<code> endif

G09

M50 P1

(Spindle)
o<sp> if [#<_tc_spindlecheck> AND [#<spindle> EQ 3]]
  (print,  Turn spindle CW)
  M3 S#<spindlespeed>
o<sp> elseif [#<_tc_spindlecheck> AND [#<spindle> EQ 4]]
  (print,  Turn spindle CCW)
  M4 S#<spindlespeed>
o<sp> endif

(Auto Return)
o<ar> if [#<_tc_autoreturn>]
  o<chk> if [#<_z> LT #<wstartz>]
    G00 Z#<wstartz>
  o<chk> endif
  G00 X#<wstartx> Y#<wstarty>
  G00 Z#<wstartz>
o<ar> endif


