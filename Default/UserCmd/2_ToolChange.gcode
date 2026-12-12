(Clombo CNC - tool change with tool list)
(Lists all tools T1..T99 from the tool table. Rows alternate in color, current tool is orange)
#<tn> = #<_current_tool>
#<row> = 0
(dlgname,Tool Change, opt=1)
(dlg,Current tool  T#<_current_tool,0>  |  #<_current_toolname>, typ=label, x=20, w=460, color=0xffa500)
o<t1> if [#<_tool_exists|1> NE 0]
  o<c1> if [#<_current_tool> EQ 1]
    (dlg,T01  |  #<_tool_name|1>, typ=label, x=20, w=460, color=0xffa500)
  o<c1> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T01  |  #<_tool_name|1>, typ=label, x=20, w=460, color=0xffffff)
  o<c1> else
    (dlg,T01  |  #<_tool_name|1>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c1> endif
  #<row> = [#<row> + 1]
o<t1> endif
o<t2> if [#<_tool_exists|2> NE 0]
  o<c2> if [#<_current_tool> EQ 2]
    (dlg,T02  |  #<_tool_name|2>, typ=label, x=20, w=460, color=0xffa500)
  o<c2> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T02  |  #<_tool_name|2>, typ=label, x=20, w=460, color=0xffffff)
  o<c2> else
    (dlg,T02  |  #<_tool_name|2>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c2> endif
  #<row> = [#<row> + 1]
o<t2> endif
o<t3> if [#<_tool_exists|3> NE 0]
  o<c3> if [#<_current_tool> EQ 3]
    (dlg,T03  |  #<_tool_name|3>, typ=label, x=20, w=460, color=0xffa500)
  o<c3> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T03  |  #<_tool_name|3>, typ=label, x=20, w=460, color=0xffffff)
  o<c3> else
    (dlg,T03  |  #<_tool_name|3>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c3> endif
  #<row> = [#<row> + 1]
o<t3> endif
o<t4> if [#<_tool_exists|4> NE 0]
  o<c4> if [#<_current_tool> EQ 4]
    (dlg,T04  |  #<_tool_name|4>, typ=label, x=20, w=460, color=0xffa500)
  o<c4> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T04  |  #<_tool_name|4>, typ=label, x=20, w=460, color=0xffffff)
  o<c4> else
    (dlg,T04  |  #<_tool_name|4>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c4> endif
  #<row> = [#<row> + 1]
o<t4> endif
o<t5> if [#<_tool_exists|5> NE 0]
  o<c5> if [#<_current_tool> EQ 5]
    (dlg,T05  |  #<_tool_name|5>, typ=label, x=20, w=460, color=0xffa500)
  o<c5> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T05  |  #<_tool_name|5>, typ=label, x=20, w=460, color=0xffffff)
  o<c5> else
    (dlg,T05  |  #<_tool_name|5>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c5> endif
  #<row> = [#<row> + 1]
o<t5> endif
o<t6> if [#<_tool_exists|6> NE 0]
  o<c6> if [#<_current_tool> EQ 6]
    (dlg,T06  |  #<_tool_name|6>, typ=label, x=20, w=460, color=0xffa500)
  o<c6> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T06  |  #<_tool_name|6>, typ=label, x=20, w=460, color=0xffffff)
  o<c6> else
    (dlg,T06  |  #<_tool_name|6>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c6> endif
  #<row> = [#<row> + 1]
o<t6> endif
o<t7> if [#<_tool_exists|7> NE 0]
  o<c7> if [#<_current_tool> EQ 7]
    (dlg,T07  |  #<_tool_name|7>, typ=label, x=20, w=460, color=0xffa500)
  o<c7> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T07  |  #<_tool_name|7>, typ=label, x=20, w=460, color=0xffffff)
  o<c7> else
    (dlg,T07  |  #<_tool_name|7>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c7> endif
  #<row> = [#<row> + 1]
o<t7> endif
o<t8> if [#<_tool_exists|8> NE 0]
  o<c8> if [#<_current_tool> EQ 8]
    (dlg,T08  |  #<_tool_name|8>, typ=label, x=20, w=460, color=0xffa500)
  o<c8> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T08  |  #<_tool_name|8>, typ=label, x=20, w=460, color=0xffffff)
  o<c8> else
    (dlg,T08  |  #<_tool_name|8>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c8> endif
  #<row> = [#<row> + 1]
o<t8> endif
o<t9> if [#<_tool_exists|9> NE 0]
  o<c9> if [#<_current_tool> EQ 9]
    (dlg,T09  |  #<_tool_name|9>, typ=label, x=20, w=460, color=0xffa500)
  o<c9> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T09  |  #<_tool_name|9>, typ=label, x=20, w=460, color=0xffffff)
  o<c9> else
    (dlg,T09  |  #<_tool_name|9>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c9> endif
  #<row> = [#<row> + 1]
o<t9> endif
o<t10> if [#<_tool_exists|10> NE 0]
  o<c10> if [#<_current_tool> EQ 10]
    (dlg,T10  |  #<_tool_name|10>, typ=label, x=20, w=460, color=0xffa500)
  o<c10> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T10  |  #<_tool_name|10>, typ=label, x=20, w=460, color=0xffffff)
  o<c10> else
    (dlg,T10  |  #<_tool_name|10>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c10> endif
  #<row> = [#<row> + 1]
o<t10> endif
o<t11> if [#<_tool_exists|11> NE 0]
  o<c11> if [#<_current_tool> EQ 11]
    (dlg,T11  |  #<_tool_name|11>, typ=label, x=20, w=460, color=0xffa500)
  o<c11> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T11  |  #<_tool_name|11>, typ=label, x=20, w=460, color=0xffffff)
  o<c11> else
    (dlg,T11  |  #<_tool_name|11>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c11> endif
  #<row> = [#<row> + 1]
o<t11> endif
o<t12> if [#<_tool_exists|12> NE 0]
  o<c12> if [#<_current_tool> EQ 12]
    (dlg,T12  |  #<_tool_name|12>, typ=label, x=20, w=460, color=0xffa500)
  o<c12> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T12  |  #<_tool_name|12>, typ=label, x=20, w=460, color=0xffffff)
  o<c12> else
    (dlg,T12  |  #<_tool_name|12>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c12> endif
  #<row> = [#<row> + 1]
o<t12> endif
o<t13> if [#<_tool_exists|13> NE 0]
  o<c13> if [#<_current_tool> EQ 13]
    (dlg,T13  |  #<_tool_name|13>, typ=label, x=20, w=460, color=0xffa500)
  o<c13> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T13  |  #<_tool_name|13>, typ=label, x=20, w=460, color=0xffffff)
  o<c13> else
    (dlg,T13  |  #<_tool_name|13>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c13> endif
  #<row> = [#<row> + 1]
o<t13> endif
o<t14> if [#<_tool_exists|14> NE 0]
  o<c14> if [#<_current_tool> EQ 14]
    (dlg,T14  |  #<_tool_name|14>, typ=label, x=20, w=460, color=0xffa500)
  o<c14> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T14  |  #<_tool_name|14>, typ=label, x=20, w=460, color=0xffffff)
  o<c14> else
    (dlg,T14  |  #<_tool_name|14>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c14> endif
  #<row> = [#<row> + 1]
o<t14> endif
o<t15> if [#<_tool_exists|15> NE 0]
  o<c15> if [#<_current_tool> EQ 15]
    (dlg,T15  |  #<_tool_name|15>, typ=label, x=20, w=460, color=0xffa500)
  o<c15> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T15  |  #<_tool_name|15>, typ=label, x=20, w=460, color=0xffffff)
  o<c15> else
    (dlg,T15  |  #<_tool_name|15>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c15> endif
  #<row> = [#<row> + 1]
o<t15> endif
o<t16> if [#<_tool_exists|16> NE 0]
  o<c16> if [#<_current_tool> EQ 16]
    (dlg,T16  |  #<_tool_name|16>, typ=label, x=20, w=460, color=0xffa500)
  o<c16> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T16  |  #<_tool_name|16>, typ=label, x=20, w=460, color=0xffffff)
  o<c16> else
    (dlg,T16  |  #<_tool_name|16>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c16> endif
  #<row> = [#<row> + 1]
o<t16> endif
o<t17> if [#<_tool_exists|17> NE 0]
  o<c17> if [#<_current_tool> EQ 17]
    (dlg,T17  |  #<_tool_name|17>, typ=label, x=20, w=460, color=0xffa500)
  o<c17> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T17  |  #<_tool_name|17>, typ=label, x=20, w=460, color=0xffffff)
  o<c17> else
    (dlg,T17  |  #<_tool_name|17>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c17> endif
  #<row> = [#<row> + 1]
o<t17> endif
o<t18> if [#<_tool_exists|18> NE 0]
  o<c18> if [#<_current_tool> EQ 18]
    (dlg,T18  |  #<_tool_name|18>, typ=label, x=20, w=460, color=0xffa500)
  o<c18> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T18  |  #<_tool_name|18>, typ=label, x=20, w=460, color=0xffffff)
  o<c18> else
    (dlg,T18  |  #<_tool_name|18>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c18> endif
  #<row> = [#<row> + 1]
o<t18> endif
o<t19> if [#<_tool_exists|19> NE 0]
  o<c19> if [#<_current_tool> EQ 19]
    (dlg,T19  |  #<_tool_name|19>, typ=label, x=20, w=460, color=0xffa500)
  o<c19> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T19  |  #<_tool_name|19>, typ=label, x=20, w=460, color=0xffffff)
  o<c19> else
    (dlg,T19  |  #<_tool_name|19>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c19> endif
  #<row> = [#<row> + 1]
o<t19> endif
o<t20> if [#<_tool_exists|20> NE 0]
  o<c20> if [#<_current_tool> EQ 20]
    (dlg,T20  |  #<_tool_name|20>, typ=label, x=20, w=460, color=0xffa500)
  o<c20> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T20  |  #<_tool_name|20>, typ=label, x=20, w=460, color=0xffffff)
  o<c20> else
    (dlg,T20  |  #<_tool_name|20>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c20> endif
  #<row> = [#<row> + 1]
o<t20> endif
o<t21> if [#<_tool_exists|21> NE 0]
  o<c21> if [#<_current_tool> EQ 21]
    (dlg,T21  |  #<_tool_name|21>, typ=label, x=20, w=460, color=0xffa500)
  o<c21> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T21  |  #<_tool_name|21>, typ=label, x=20, w=460, color=0xffffff)
  o<c21> else
    (dlg,T21  |  #<_tool_name|21>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c21> endif
  #<row> = [#<row> + 1]
o<t21> endif
o<t22> if [#<_tool_exists|22> NE 0]
  o<c22> if [#<_current_tool> EQ 22]
    (dlg,T22  |  #<_tool_name|22>, typ=label, x=20, w=460, color=0xffa500)
  o<c22> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T22  |  #<_tool_name|22>, typ=label, x=20, w=460, color=0xffffff)
  o<c22> else
    (dlg,T22  |  #<_tool_name|22>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c22> endif
  #<row> = [#<row> + 1]
o<t22> endif
o<t23> if [#<_tool_exists|23> NE 0]
  o<c23> if [#<_current_tool> EQ 23]
    (dlg,T23  |  #<_tool_name|23>, typ=label, x=20, w=460, color=0xffa500)
  o<c23> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T23  |  #<_tool_name|23>, typ=label, x=20, w=460, color=0xffffff)
  o<c23> else
    (dlg,T23  |  #<_tool_name|23>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c23> endif
  #<row> = [#<row> + 1]
o<t23> endif
o<t24> if [#<_tool_exists|24> NE 0]
  o<c24> if [#<_current_tool> EQ 24]
    (dlg,T24  |  #<_tool_name|24>, typ=label, x=20, w=460, color=0xffa500)
  o<c24> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T24  |  #<_tool_name|24>, typ=label, x=20, w=460, color=0xffffff)
  o<c24> else
    (dlg,T24  |  #<_tool_name|24>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c24> endif
  #<row> = [#<row> + 1]
o<t24> endif
o<t25> if [#<_tool_exists|25> NE 0]
  o<c25> if [#<_current_tool> EQ 25]
    (dlg,T25  |  #<_tool_name|25>, typ=label, x=20, w=460, color=0xffa500)
  o<c25> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T25  |  #<_tool_name|25>, typ=label, x=20, w=460, color=0xffffff)
  o<c25> else
    (dlg,T25  |  #<_tool_name|25>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c25> endif
  #<row> = [#<row> + 1]
o<t25> endif
o<t26> if [#<_tool_exists|26> NE 0]
  o<c26> if [#<_current_tool> EQ 26]
    (dlg,T26  |  #<_tool_name|26>, typ=label, x=20, w=460, color=0xffa500)
  o<c26> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T26  |  #<_tool_name|26>, typ=label, x=20, w=460, color=0xffffff)
  o<c26> else
    (dlg,T26  |  #<_tool_name|26>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c26> endif
  #<row> = [#<row> + 1]
o<t26> endif
o<t27> if [#<_tool_exists|27> NE 0]
  o<c27> if [#<_current_tool> EQ 27]
    (dlg,T27  |  #<_tool_name|27>, typ=label, x=20, w=460, color=0xffa500)
  o<c27> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T27  |  #<_tool_name|27>, typ=label, x=20, w=460, color=0xffffff)
  o<c27> else
    (dlg,T27  |  #<_tool_name|27>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c27> endif
  #<row> = [#<row> + 1]
o<t27> endif
o<t28> if [#<_tool_exists|28> NE 0]
  o<c28> if [#<_current_tool> EQ 28]
    (dlg,T28  |  #<_tool_name|28>, typ=label, x=20, w=460, color=0xffa500)
  o<c28> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T28  |  #<_tool_name|28>, typ=label, x=20, w=460, color=0xffffff)
  o<c28> else
    (dlg,T28  |  #<_tool_name|28>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c28> endif
  #<row> = [#<row> + 1]
o<t28> endif
o<t29> if [#<_tool_exists|29> NE 0]
  o<c29> if [#<_current_tool> EQ 29]
    (dlg,T29  |  #<_tool_name|29>, typ=label, x=20, w=460, color=0xffa500)
  o<c29> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T29  |  #<_tool_name|29>, typ=label, x=20, w=460, color=0xffffff)
  o<c29> else
    (dlg,T29  |  #<_tool_name|29>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c29> endif
  #<row> = [#<row> + 1]
o<t29> endif
o<t30> if [#<_tool_exists|30> NE 0]
  o<c30> if [#<_current_tool> EQ 30]
    (dlg,T30  |  #<_tool_name|30>, typ=label, x=20, w=460, color=0xffa500)
  o<c30> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T30  |  #<_tool_name|30>, typ=label, x=20, w=460, color=0xffffff)
  o<c30> else
    (dlg,T30  |  #<_tool_name|30>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c30> endif
  #<row> = [#<row> + 1]
o<t30> endif
o<t31> if [#<_tool_exists|31> NE 0]
  o<c31> if [#<_current_tool> EQ 31]
    (dlg,T31  |  #<_tool_name|31>, typ=label, x=20, w=460, color=0xffa500)
  o<c31> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T31  |  #<_tool_name|31>, typ=label, x=20, w=460, color=0xffffff)
  o<c31> else
    (dlg,T31  |  #<_tool_name|31>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c31> endif
  #<row> = [#<row> + 1]
o<t31> endif
o<t32> if [#<_tool_exists|32> NE 0]
  o<c32> if [#<_current_tool> EQ 32]
    (dlg,T32  |  #<_tool_name|32>, typ=label, x=20, w=460, color=0xffa500)
  o<c32> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T32  |  #<_tool_name|32>, typ=label, x=20, w=460, color=0xffffff)
  o<c32> else
    (dlg,T32  |  #<_tool_name|32>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c32> endif
  #<row> = [#<row> + 1]
o<t32> endif
o<t33> if [#<_tool_exists|33> NE 0]
  o<c33> if [#<_current_tool> EQ 33]
    (dlg,T33  |  #<_tool_name|33>, typ=label, x=20, w=460, color=0xffa500)
  o<c33> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T33  |  #<_tool_name|33>, typ=label, x=20, w=460, color=0xffffff)
  o<c33> else
    (dlg,T33  |  #<_tool_name|33>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c33> endif
  #<row> = [#<row> + 1]
o<t33> endif
o<t34> if [#<_tool_exists|34> NE 0]
  o<c34> if [#<_current_tool> EQ 34]
    (dlg,T34  |  #<_tool_name|34>, typ=label, x=20, w=460, color=0xffa500)
  o<c34> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T34  |  #<_tool_name|34>, typ=label, x=20, w=460, color=0xffffff)
  o<c34> else
    (dlg,T34  |  #<_tool_name|34>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c34> endif
  #<row> = [#<row> + 1]
o<t34> endif
o<t35> if [#<_tool_exists|35> NE 0]
  o<c35> if [#<_current_tool> EQ 35]
    (dlg,T35  |  #<_tool_name|35>, typ=label, x=20, w=460, color=0xffa500)
  o<c35> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T35  |  #<_tool_name|35>, typ=label, x=20, w=460, color=0xffffff)
  o<c35> else
    (dlg,T35  |  #<_tool_name|35>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c35> endif
  #<row> = [#<row> + 1]
o<t35> endif
o<t36> if [#<_tool_exists|36> NE 0]
  o<c36> if [#<_current_tool> EQ 36]
    (dlg,T36  |  #<_tool_name|36>, typ=label, x=20, w=460, color=0xffa500)
  o<c36> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T36  |  #<_tool_name|36>, typ=label, x=20, w=460, color=0xffffff)
  o<c36> else
    (dlg,T36  |  #<_tool_name|36>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c36> endif
  #<row> = [#<row> + 1]
o<t36> endif
o<t37> if [#<_tool_exists|37> NE 0]
  o<c37> if [#<_current_tool> EQ 37]
    (dlg,T37  |  #<_tool_name|37>, typ=label, x=20, w=460, color=0xffa500)
  o<c37> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T37  |  #<_tool_name|37>, typ=label, x=20, w=460, color=0xffffff)
  o<c37> else
    (dlg,T37  |  #<_tool_name|37>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c37> endif
  #<row> = [#<row> + 1]
o<t37> endif
o<t38> if [#<_tool_exists|38> NE 0]
  o<c38> if [#<_current_tool> EQ 38]
    (dlg,T38  |  #<_tool_name|38>, typ=label, x=20, w=460, color=0xffa500)
  o<c38> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T38  |  #<_tool_name|38>, typ=label, x=20, w=460, color=0xffffff)
  o<c38> else
    (dlg,T38  |  #<_tool_name|38>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c38> endif
  #<row> = [#<row> + 1]
o<t38> endif
o<t39> if [#<_tool_exists|39> NE 0]
  o<c39> if [#<_current_tool> EQ 39]
    (dlg,T39  |  #<_tool_name|39>, typ=label, x=20, w=460, color=0xffa500)
  o<c39> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T39  |  #<_tool_name|39>, typ=label, x=20, w=460, color=0xffffff)
  o<c39> else
    (dlg,T39  |  #<_tool_name|39>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c39> endif
  #<row> = [#<row> + 1]
o<t39> endif
o<t40> if [#<_tool_exists|40> NE 0]
  o<c40> if [#<_current_tool> EQ 40]
    (dlg,T40  |  #<_tool_name|40>, typ=label, x=20, w=460, color=0xffa500)
  o<c40> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T40  |  #<_tool_name|40>, typ=label, x=20, w=460, color=0xffffff)
  o<c40> else
    (dlg,T40  |  #<_tool_name|40>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c40> endif
  #<row> = [#<row> + 1]
o<t40> endif
o<t41> if [#<_tool_exists|41> NE 0]
  o<c41> if [#<_current_tool> EQ 41]
    (dlg,T41  |  #<_tool_name|41>, typ=label, x=20, w=460, color=0xffa500)
  o<c41> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T41  |  #<_tool_name|41>, typ=label, x=20, w=460, color=0xffffff)
  o<c41> else
    (dlg,T41  |  #<_tool_name|41>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c41> endif
  #<row> = [#<row> + 1]
o<t41> endif
o<t42> if [#<_tool_exists|42> NE 0]
  o<c42> if [#<_current_tool> EQ 42]
    (dlg,T42  |  #<_tool_name|42>, typ=label, x=20, w=460, color=0xffa500)
  o<c42> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T42  |  #<_tool_name|42>, typ=label, x=20, w=460, color=0xffffff)
  o<c42> else
    (dlg,T42  |  #<_tool_name|42>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c42> endif
  #<row> = [#<row> + 1]
o<t42> endif
o<t43> if [#<_tool_exists|43> NE 0]
  o<c43> if [#<_current_tool> EQ 43]
    (dlg,T43  |  #<_tool_name|43>, typ=label, x=20, w=460, color=0xffa500)
  o<c43> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T43  |  #<_tool_name|43>, typ=label, x=20, w=460, color=0xffffff)
  o<c43> else
    (dlg,T43  |  #<_tool_name|43>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c43> endif
  #<row> = [#<row> + 1]
o<t43> endif
o<t44> if [#<_tool_exists|44> NE 0]
  o<c44> if [#<_current_tool> EQ 44]
    (dlg,T44  |  #<_tool_name|44>, typ=label, x=20, w=460, color=0xffa500)
  o<c44> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T44  |  #<_tool_name|44>, typ=label, x=20, w=460, color=0xffffff)
  o<c44> else
    (dlg,T44  |  #<_tool_name|44>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c44> endif
  #<row> = [#<row> + 1]
o<t44> endif
o<t45> if [#<_tool_exists|45> NE 0]
  o<c45> if [#<_current_tool> EQ 45]
    (dlg,T45  |  #<_tool_name|45>, typ=label, x=20, w=460, color=0xffa500)
  o<c45> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T45  |  #<_tool_name|45>, typ=label, x=20, w=460, color=0xffffff)
  o<c45> else
    (dlg,T45  |  #<_tool_name|45>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c45> endif
  #<row> = [#<row> + 1]
o<t45> endif
o<t46> if [#<_tool_exists|46> NE 0]
  o<c46> if [#<_current_tool> EQ 46]
    (dlg,T46  |  #<_tool_name|46>, typ=label, x=20, w=460, color=0xffa500)
  o<c46> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T46  |  #<_tool_name|46>, typ=label, x=20, w=460, color=0xffffff)
  o<c46> else
    (dlg,T46  |  #<_tool_name|46>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c46> endif
  #<row> = [#<row> + 1]
o<t46> endif
o<t47> if [#<_tool_exists|47> NE 0]
  o<c47> if [#<_current_tool> EQ 47]
    (dlg,T47  |  #<_tool_name|47>, typ=label, x=20, w=460, color=0xffa500)
  o<c47> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T47  |  #<_tool_name|47>, typ=label, x=20, w=460, color=0xffffff)
  o<c47> else
    (dlg,T47  |  #<_tool_name|47>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c47> endif
  #<row> = [#<row> + 1]
o<t47> endif
o<t48> if [#<_tool_exists|48> NE 0]
  o<c48> if [#<_current_tool> EQ 48]
    (dlg,T48  |  #<_tool_name|48>, typ=label, x=20, w=460, color=0xffa500)
  o<c48> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T48  |  #<_tool_name|48>, typ=label, x=20, w=460, color=0xffffff)
  o<c48> else
    (dlg,T48  |  #<_tool_name|48>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c48> endif
  #<row> = [#<row> + 1]
o<t48> endif
o<t49> if [#<_tool_exists|49> NE 0]
  o<c49> if [#<_current_tool> EQ 49]
    (dlg,T49  |  #<_tool_name|49>, typ=label, x=20, w=460, color=0xffa500)
  o<c49> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T49  |  #<_tool_name|49>, typ=label, x=20, w=460, color=0xffffff)
  o<c49> else
    (dlg,T49  |  #<_tool_name|49>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c49> endif
  #<row> = [#<row> + 1]
o<t49> endif
o<t50> if [#<_tool_exists|50> NE 0]
  o<c50> if [#<_current_tool> EQ 50]
    (dlg,T50  |  #<_tool_name|50>, typ=label, x=20, w=460, color=0xffa500)
  o<c50> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T50  |  #<_tool_name|50>, typ=label, x=20, w=460, color=0xffffff)
  o<c50> else
    (dlg,T50  |  #<_tool_name|50>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c50> endif
  #<row> = [#<row> + 1]
o<t50> endif
o<t51> if [#<_tool_exists|51> NE 0]
  o<c51> if [#<_current_tool> EQ 51]
    (dlg,T51  |  #<_tool_name|51>, typ=label, x=20, w=460, color=0xffa500)
  o<c51> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T51  |  #<_tool_name|51>, typ=label, x=20, w=460, color=0xffffff)
  o<c51> else
    (dlg,T51  |  #<_tool_name|51>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c51> endif
  #<row> = [#<row> + 1]
o<t51> endif
o<t52> if [#<_tool_exists|52> NE 0]
  o<c52> if [#<_current_tool> EQ 52]
    (dlg,T52  |  #<_tool_name|52>, typ=label, x=20, w=460, color=0xffa500)
  o<c52> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T52  |  #<_tool_name|52>, typ=label, x=20, w=460, color=0xffffff)
  o<c52> else
    (dlg,T52  |  #<_tool_name|52>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c52> endif
  #<row> = [#<row> + 1]
o<t52> endif
o<t53> if [#<_tool_exists|53> NE 0]
  o<c53> if [#<_current_tool> EQ 53]
    (dlg,T53  |  #<_tool_name|53>, typ=label, x=20, w=460, color=0xffa500)
  o<c53> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T53  |  #<_tool_name|53>, typ=label, x=20, w=460, color=0xffffff)
  o<c53> else
    (dlg,T53  |  #<_tool_name|53>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c53> endif
  #<row> = [#<row> + 1]
o<t53> endif
o<t54> if [#<_tool_exists|54> NE 0]
  o<c54> if [#<_current_tool> EQ 54]
    (dlg,T54  |  #<_tool_name|54>, typ=label, x=20, w=460, color=0xffa500)
  o<c54> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T54  |  #<_tool_name|54>, typ=label, x=20, w=460, color=0xffffff)
  o<c54> else
    (dlg,T54  |  #<_tool_name|54>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c54> endif
  #<row> = [#<row> + 1]
o<t54> endif
o<t55> if [#<_tool_exists|55> NE 0]
  o<c55> if [#<_current_tool> EQ 55]
    (dlg,T55  |  #<_tool_name|55>, typ=label, x=20, w=460, color=0xffa500)
  o<c55> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T55  |  #<_tool_name|55>, typ=label, x=20, w=460, color=0xffffff)
  o<c55> else
    (dlg,T55  |  #<_tool_name|55>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c55> endif
  #<row> = [#<row> + 1]
o<t55> endif
o<t56> if [#<_tool_exists|56> NE 0]
  o<c56> if [#<_current_tool> EQ 56]
    (dlg,T56  |  #<_tool_name|56>, typ=label, x=20, w=460, color=0xffa500)
  o<c56> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T56  |  #<_tool_name|56>, typ=label, x=20, w=460, color=0xffffff)
  o<c56> else
    (dlg,T56  |  #<_tool_name|56>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c56> endif
  #<row> = [#<row> + 1]
o<t56> endif
o<t57> if [#<_tool_exists|57> NE 0]
  o<c57> if [#<_current_tool> EQ 57]
    (dlg,T57  |  #<_tool_name|57>, typ=label, x=20, w=460, color=0xffa500)
  o<c57> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T57  |  #<_tool_name|57>, typ=label, x=20, w=460, color=0xffffff)
  o<c57> else
    (dlg,T57  |  #<_tool_name|57>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c57> endif
  #<row> = [#<row> + 1]
o<t57> endif
o<t58> if [#<_tool_exists|58> NE 0]
  o<c58> if [#<_current_tool> EQ 58]
    (dlg,T58  |  #<_tool_name|58>, typ=label, x=20, w=460, color=0xffa500)
  o<c58> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T58  |  #<_tool_name|58>, typ=label, x=20, w=460, color=0xffffff)
  o<c58> else
    (dlg,T58  |  #<_tool_name|58>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c58> endif
  #<row> = [#<row> + 1]
o<t58> endif
o<t59> if [#<_tool_exists|59> NE 0]
  o<c59> if [#<_current_tool> EQ 59]
    (dlg,T59  |  #<_tool_name|59>, typ=label, x=20, w=460, color=0xffa500)
  o<c59> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T59  |  #<_tool_name|59>, typ=label, x=20, w=460, color=0xffffff)
  o<c59> else
    (dlg,T59  |  #<_tool_name|59>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c59> endif
  #<row> = [#<row> + 1]
o<t59> endif
o<t60> if [#<_tool_exists|60> NE 0]
  o<c60> if [#<_current_tool> EQ 60]
    (dlg,T60  |  #<_tool_name|60>, typ=label, x=20, w=460, color=0xffa500)
  o<c60> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T60  |  #<_tool_name|60>, typ=label, x=20, w=460, color=0xffffff)
  o<c60> else
    (dlg,T60  |  #<_tool_name|60>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c60> endif
  #<row> = [#<row> + 1]
o<t60> endif
o<t61> if [#<_tool_exists|61> NE 0]
  o<c61> if [#<_current_tool> EQ 61]
    (dlg,T61  |  #<_tool_name|61>, typ=label, x=20, w=460, color=0xffa500)
  o<c61> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T61  |  #<_tool_name|61>, typ=label, x=20, w=460, color=0xffffff)
  o<c61> else
    (dlg,T61  |  #<_tool_name|61>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c61> endif
  #<row> = [#<row> + 1]
o<t61> endif
o<t62> if [#<_tool_exists|62> NE 0]
  o<c62> if [#<_current_tool> EQ 62]
    (dlg,T62  |  #<_tool_name|62>, typ=label, x=20, w=460, color=0xffa500)
  o<c62> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T62  |  #<_tool_name|62>, typ=label, x=20, w=460, color=0xffffff)
  o<c62> else
    (dlg,T62  |  #<_tool_name|62>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c62> endif
  #<row> = [#<row> + 1]
o<t62> endif
o<t63> if [#<_tool_exists|63> NE 0]
  o<c63> if [#<_current_tool> EQ 63]
    (dlg,T63  |  #<_tool_name|63>, typ=label, x=20, w=460, color=0xffa500)
  o<c63> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T63  |  #<_tool_name|63>, typ=label, x=20, w=460, color=0xffffff)
  o<c63> else
    (dlg,T63  |  #<_tool_name|63>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c63> endif
  #<row> = [#<row> + 1]
o<t63> endif
o<t64> if [#<_tool_exists|64> NE 0]
  o<c64> if [#<_current_tool> EQ 64]
    (dlg,T64  |  #<_tool_name|64>, typ=label, x=20, w=460, color=0xffa500)
  o<c64> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T64  |  #<_tool_name|64>, typ=label, x=20, w=460, color=0xffffff)
  o<c64> else
    (dlg,T64  |  #<_tool_name|64>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c64> endif
  #<row> = [#<row> + 1]
o<t64> endif
o<t65> if [#<_tool_exists|65> NE 0]
  o<c65> if [#<_current_tool> EQ 65]
    (dlg,T65  |  #<_tool_name|65>, typ=label, x=20, w=460, color=0xffa500)
  o<c65> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T65  |  #<_tool_name|65>, typ=label, x=20, w=460, color=0xffffff)
  o<c65> else
    (dlg,T65  |  #<_tool_name|65>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c65> endif
  #<row> = [#<row> + 1]
o<t65> endif
o<t66> if [#<_tool_exists|66> NE 0]
  o<c66> if [#<_current_tool> EQ 66]
    (dlg,T66  |  #<_tool_name|66>, typ=label, x=20, w=460, color=0xffa500)
  o<c66> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T66  |  #<_tool_name|66>, typ=label, x=20, w=460, color=0xffffff)
  o<c66> else
    (dlg,T66  |  #<_tool_name|66>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c66> endif
  #<row> = [#<row> + 1]
o<t66> endif
o<t67> if [#<_tool_exists|67> NE 0]
  o<c67> if [#<_current_tool> EQ 67]
    (dlg,T67  |  #<_tool_name|67>, typ=label, x=20, w=460, color=0xffa500)
  o<c67> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T67  |  #<_tool_name|67>, typ=label, x=20, w=460, color=0xffffff)
  o<c67> else
    (dlg,T67  |  #<_tool_name|67>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c67> endif
  #<row> = [#<row> + 1]
o<t67> endif
o<t68> if [#<_tool_exists|68> NE 0]
  o<c68> if [#<_current_tool> EQ 68]
    (dlg,T68  |  #<_tool_name|68>, typ=label, x=20, w=460, color=0xffa500)
  o<c68> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T68  |  #<_tool_name|68>, typ=label, x=20, w=460, color=0xffffff)
  o<c68> else
    (dlg,T68  |  #<_tool_name|68>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c68> endif
  #<row> = [#<row> + 1]
o<t68> endif
o<t69> if [#<_tool_exists|69> NE 0]
  o<c69> if [#<_current_tool> EQ 69]
    (dlg,T69  |  #<_tool_name|69>, typ=label, x=20, w=460, color=0xffa500)
  o<c69> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T69  |  #<_tool_name|69>, typ=label, x=20, w=460, color=0xffffff)
  o<c69> else
    (dlg,T69  |  #<_tool_name|69>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c69> endif
  #<row> = [#<row> + 1]
o<t69> endif
o<t70> if [#<_tool_exists|70> NE 0]
  o<c70> if [#<_current_tool> EQ 70]
    (dlg,T70  |  #<_tool_name|70>, typ=label, x=20, w=460, color=0xffa500)
  o<c70> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T70  |  #<_tool_name|70>, typ=label, x=20, w=460, color=0xffffff)
  o<c70> else
    (dlg,T70  |  #<_tool_name|70>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c70> endif
  #<row> = [#<row> + 1]
o<t70> endif
o<t71> if [#<_tool_exists|71> NE 0]
  o<c71> if [#<_current_tool> EQ 71]
    (dlg,T71  |  #<_tool_name|71>, typ=label, x=20, w=460, color=0xffa500)
  o<c71> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T71  |  #<_tool_name|71>, typ=label, x=20, w=460, color=0xffffff)
  o<c71> else
    (dlg,T71  |  #<_tool_name|71>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c71> endif
  #<row> = [#<row> + 1]
o<t71> endif
o<t72> if [#<_tool_exists|72> NE 0]
  o<c72> if [#<_current_tool> EQ 72]
    (dlg,T72  |  #<_tool_name|72>, typ=label, x=20, w=460, color=0xffa500)
  o<c72> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T72  |  #<_tool_name|72>, typ=label, x=20, w=460, color=0xffffff)
  o<c72> else
    (dlg,T72  |  #<_tool_name|72>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c72> endif
  #<row> = [#<row> + 1]
o<t72> endif
o<t73> if [#<_tool_exists|73> NE 0]
  o<c73> if [#<_current_tool> EQ 73]
    (dlg,T73  |  #<_tool_name|73>, typ=label, x=20, w=460, color=0xffa500)
  o<c73> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T73  |  #<_tool_name|73>, typ=label, x=20, w=460, color=0xffffff)
  o<c73> else
    (dlg,T73  |  #<_tool_name|73>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c73> endif
  #<row> = [#<row> + 1]
o<t73> endif
o<t74> if [#<_tool_exists|74> NE 0]
  o<c74> if [#<_current_tool> EQ 74]
    (dlg,T74  |  #<_tool_name|74>, typ=label, x=20, w=460, color=0xffa500)
  o<c74> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T74  |  #<_tool_name|74>, typ=label, x=20, w=460, color=0xffffff)
  o<c74> else
    (dlg,T74  |  #<_tool_name|74>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c74> endif
  #<row> = [#<row> + 1]
o<t74> endif
o<t75> if [#<_tool_exists|75> NE 0]
  o<c75> if [#<_current_tool> EQ 75]
    (dlg,T75  |  #<_tool_name|75>, typ=label, x=20, w=460, color=0xffa500)
  o<c75> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T75  |  #<_tool_name|75>, typ=label, x=20, w=460, color=0xffffff)
  o<c75> else
    (dlg,T75  |  #<_tool_name|75>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c75> endif
  #<row> = [#<row> + 1]
o<t75> endif
o<t76> if [#<_tool_exists|76> NE 0]
  o<c76> if [#<_current_tool> EQ 76]
    (dlg,T76  |  #<_tool_name|76>, typ=label, x=20, w=460, color=0xffa500)
  o<c76> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T76  |  #<_tool_name|76>, typ=label, x=20, w=460, color=0xffffff)
  o<c76> else
    (dlg,T76  |  #<_tool_name|76>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c76> endif
  #<row> = [#<row> + 1]
o<t76> endif
o<t77> if [#<_tool_exists|77> NE 0]
  o<c77> if [#<_current_tool> EQ 77]
    (dlg,T77  |  #<_tool_name|77>, typ=label, x=20, w=460, color=0xffa500)
  o<c77> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T77  |  #<_tool_name|77>, typ=label, x=20, w=460, color=0xffffff)
  o<c77> else
    (dlg,T77  |  #<_tool_name|77>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c77> endif
  #<row> = [#<row> + 1]
o<t77> endif
o<t78> if [#<_tool_exists|78> NE 0]
  o<c78> if [#<_current_tool> EQ 78]
    (dlg,T78  |  #<_tool_name|78>, typ=label, x=20, w=460, color=0xffa500)
  o<c78> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T78  |  #<_tool_name|78>, typ=label, x=20, w=460, color=0xffffff)
  o<c78> else
    (dlg,T78  |  #<_tool_name|78>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c78> endif
  #<row> = [#<row> + 1]
o<t78> endif
o<t79> if [#<_tool_exists|79> NE 0]
  o<c79> if [#<_current_tool> EQ 79]
    (dlg,T79  |  #<_tool_name|79>, typ=label, x=20, w=460, color=0xffa500)
  o<c79> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T79  |  #<_tool_name|79>, typ=label, x=20, w=460, color=0xffffff)
  o<c79> else
    (dlg,T79  |  #<_tool_name|79>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c79> endif
  #<row> = [#<row> + 1]
o<t79> endif
o<t80> if [#<_tool_exists|80> NE 0]
  o<c80> if [#<_current_tool> EQ 80]
    (dlg,T80  |  #<_tool_name|80>, typ=label, x=20, w=460, color=0xffa500)
  o<c80> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T80  |  #<_tool_name|80>, typ=label, x=20, w=460, color=0xffffff)
  o<c80> else
    (dlg,T80  |  #<_tool_name|80>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c80> endif
  #<row> = [#<row> + 1]
o<t80> endif
o<t81> if [#<_tool_exists|81> NE 0]
  o<c81> if [#<_current_tool> EQ 81]
    (dlg,T81  |  #<_tool_name|81>, typ=label, x=20, w=460, color=0xffa500)
  o<c81> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T81  |  #<_tool_name|81>, typ=label, x=20, w=460, color=0xffffff)
  o<c81> else
    (dlg,T81  |  #<_tool_name|81>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c81> endif
  #<row> = [#<row> + 1]
o<t81> endif
o<t82> if [#<_tool_exists|82> NE 0]
  o<c82> if [#<_current_tool> EQ 82]
    (dlg,T82  |  #<_tool_name|82>, typ=label, x=20, w=460, color=0xffa500)
  o<c82> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T82  |  #<_tool_name|82>, typ=label, x=20, w=460, color=0xffffff)
  o<c82> else
    (dlg,T82  |  #<_tool_name|82>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c82> endif
  #<row> = [#<row> + 1]
o<t82> endif
o<t83> if [#<_tool_exists|83> NE 0]
  o<c83> if [#<_current_tool> EQ 83]
    (dlg,T83  |  #<_tool_name|83>, typ=label, x=20, w=460, color=0xffa500)
  o<c83> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T83  |  #<_tool_name|83>, typ=label, x=20, w=460, color=0xffffff)
  o<c83> else
    (dlg,T83  |  #<_tool_name|83>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c83> endif
  #<row> = [#<row> + 1]
o<t83> endif
o<t84> if [#<_tool_exists|84> NE 0]
  o<c84> if [#<_current_tool> EQ 84]
    (dlg,T84  |  #<_tool_name|84>, typ=label, x=20, w=460, color=0xffa500)
  o<c84> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T84  |  #<_tool_name|84>, typ=label, x=20, w=460, color=0xffffff)
  o<c84> else
    (dlg,T84  |  #<_tool_name|84>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c84> endif
  #<row> = [#<row> + 1]
o<t84> endif
o<t85> if [#<_tool_exists|85> NE 0]
  o<c85> if [#<_current_tool> EQ 85]
    (dlg,T85  |  #<_tool_name|85>, typ=label, x=20, w=460, color=0xffa500)
  o<c85> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T85  |  #<_tool_name|85>, typ=label, x=20, w=460, color=0xffffff)
  o<c85> else
    (dlg,T85  |  #<_tool_name|85>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c85> endif
  #<row> = [#<row> + 1]
o<t85> endif
o<t86> if [#<_tool_exists|86> NE 0]
  o<c86> if [#<_current_tool> EQ 86]
    (dlg,T86  |  #<_tool_name|86>, typ=label, x=20, w=460, color=0xffa500)
  o<c86> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T86  |  #<_tool_name|86>, typ=label, x=20, w=460, color=0xffffff)
  o<c86> else
    (dlg,T86  |  #<_tool_name|86>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c86> endif
  #<row> = [#<row> + 1]
o<t86> endif
o<t87> if [#<_tool_exists|87> NE 0]
  o<c87> if [#<_current_tool> EQ 87]
    (dlg,T87  |  #<_tool_name|87>, typ=label, x=20, w=460, color=0xffa500)
  o<c87> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T87  |  #<_tool_name|87>, typ=label, x=20, w=460, color=0xffffff)
  o<c87> else
    (dlg,T87  |  #<_tool_name|87>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c87> endif
  #<row> = [#<row> + 1]
o<t87> endif
o<t88> if [#<_tool_exists|88> NE 0]
  o<c88> if [#<_current_tool> EQ 88]
    (dlg,T88  |  #<_tool_name|88>, typ=label, x=20, w=460, color=0xffa500)
  o<c88> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T88  |  #<_tool_name|88>, typ=label, x=20, w=460, color=0xffffff)
  o<c88> else
    (dlg,T88  |  #<_tool_name|88>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c88> endif
  #<row> = [#<row> + 1]
o<t88> endif
o<t89> if [#<_tool_exists|89> NE 0]
  o<c89> if [#<_current_tool> EQ 89]
    (dlg,T89  |  #<_tool_name|89>, typ=label, x=20, w=460, color=0xffa500)
  o<c89> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T89  |  #<_tool_name|89>, typ=label, x=20, w=460, color=0xffffff)
  o<c89> else
    (dlg,T89  |  #<_tool_name|89>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c89> endif
  #<row> = [#<row> + 1]
o<t89> endif
o<t90> if [#<_tool_exists|90> NE 0]
  o<c90> if [#<_current_tool> EQ 90]
    (dlg,T90  |  #<_tool_name|90>, typ=label, x=20, w=460, color=0xffa500)
  o<c90> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T90  |  #<_tool_name|90>, typ=label, x=20, w=460, color=0xffffff)
  o<c90> else
    (dlg,T90  |  #<_tool_name|90>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c90> endif
  #<row> = [#<row> + 1]
o<t90> endif
o<t91> if [#<_tool_exists|91> NE 0]
  o<c91> if [#<_current_tool> EQ 91]
    (dlg,T91  |  #<_tool_name|91>, typ=label, x=20, w=460, color=0xffa500)
  o<c91> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T91  |  #<_tool_name|91>, typ=label, x=20, w=460, color=0xffffff)
  o<c91> else
    (dlg,T91  |  #<_tool_name|91>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c91> endif
  #<row> = [#<row> + 1]
o<t91> endif
o<t92> if [#<_tool_exists|92> NE 0]
  o<c92> if [#<_current_tool> EQ 92]
    (dlg,T92  |  #<_tool_name|92>, typ=label, x=20, w=460, color=0xffa500)
  o<c92> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T92  |  #<_tool_name|92>, typ=label, x=20, w=460, color=0xffffff)
  o<c92> else
    (dlg,T92  |  #<_tool_name|92>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c92> endif
  #<row> = [#<row> + 1]
o<t92> endif
o<t93> if [#<_tool_exists|93> NE 0]
  o<c93> if [#<_current_tool> EQ 93]
    (dlg,T93  |  #<_tool_name|93>, typ=label, x=20, w=460, color=0xffa500)
  o<c93> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T93  |  #<_tool_name|93>, typ=label, x=20, w=460, color=0xffffff)
  o<c93> else
    (dlg,T93  |  #<_tool_name|93>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c93> endif
  #<row> = [#<row> + 1]
o<t93> endif
o<t94> if [#<_tool_exists|94> NE 0]
  o<c94> if [#<_current_tool> EQ 94]
    (dlg,T94  |  #<_tool_name|94>, typ=label, x=20, w=460, color=0xffa500)
  o<c94> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T94  |  #<_tool_name|94>, typ=label, x=20, w=460, color=0xffffff)
  o<c94> else
    (dlg,T94  |  #<_tool_name|94>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c94> endif
  #<row> = [#<row> + 1]
o<t94> endif
o<t95> if [#<_tool_exists|95> NE 0]
  o<c95> if [#<_current_tool> EQ 95]
    (dlg,T95  |  #<_tool_name|95>, typ=label, x=20, w=460, color=0xffa500)
  o<c95> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T95  |  #<_tool_name|95>, typ=label, x=20, w=460, color=0xffffff)
  o<c95> else
    (dlg,T95  |  #<_tool_name|95>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c95> endif
  #<row> = [#<row> + 1]
o<t95> endif
o<t96> if [#<_tool_exists|96> NE 0]
  o<c96> if [#<_current_tool> EQ 96]
    (dlg,T96  |  #<_tool_name|96>, typ=label, x=20, w=460, color=0xffa500)
  o<c96> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T96  |  #<_tool_name|96>, typ=label, x=20, w=460, color=0xffffff)
  o<c96> else
    (dlg,T96  |  #<_tool_name|96>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c96> endif
  #<row> = [#<row> + 1]
o<t96> endif
o<t97> if [#<_tool_exists|97> NE 0]
  o<c97> if [#<_current_tool> EQ 97]
    (dlg,T97  |  #<_tool_name|97>, typ=label, x=20, w=460, color=0xffa500)
  o<c97> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T97  |  #<_tool_name|97>, typ=label, x=20, w=460, color=0xffffff)
  o<c97> else
    (dlg,T97  |  #<_tool_name|97>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c97> endif
  #<row> = [#<row> + 1]
o<t97> endif
o<t98> if [#<_tool_exists|98> NE 0]
  o<c98> if [#<_current_tool> EQ 98]
    (dlg,T98  |  #<_tool_name|98>, typ=label, x=20, w=460, color=0xffa500)
  o<c98> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T98  |  #<_tool_name|98>, typ=label, x=20, w=460, color=0xffffff)
  o<c98> else
    (dlg,T98  |  #<_tool_name|98>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c98> endif
  #<row> = [#<row> + 1]
o<t98> endif
o<t99> if [#<_tool_exists|99> NE 0]
  o<c99> if [#<_current_tool> EQ 99]
    (dlg,T99  |  #<_tool_name|99>, typ=label, x=20, w=460, color=0xffa500)
  o<c99> elseif [[#<row> MOD 2] EQ 0]
    (dlg,T99  |  #<_tool_name|99>, typ=label, x=20, w=460, color=0xffffff)
  o<c99> else
    (dlg,T99  |  #<_tool_name|99>, typ=label, x=20, w=460, color=0x8fb8ff)
  o<c99> endif
  #<row> = [#<row> + 1]
o<t99> endif
(dlg,Tool No., x=0, dec=0, def=tn, min=0, max=99, param=tn)
(dlgshow)
(print,Tool change to T#<tn,0>)
T#<tn> M6
