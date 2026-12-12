(Clombo CNC - move to tool change position)
(Position comes from Settings > Program Options > Tool Change)
G90
G53 G0 Z#<_tc_safeheight>
G53 G0 X#<_tc_pos_x> Y#<_tc_pos_y>
G53 G0 Z#<_tc_pos_z>
