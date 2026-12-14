import CongruentTunnellDefinitions135

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace CongruentTunnell135

theorem n8783193_c32_prefix0 : (solutionPrefix 8783193 32 0).length=0 := rfl

theorem n8783193_c32_row0 : (rowSolutions 8783193 32 0).length=0 := by decide +kernel
theorem n8783193_c32_prefix1 : (solutionPrefix 8783193 32 1).length=0 := by
  change (solutionPrefix 8783193 32 0 ++ rowSolutions 8783193 32 0).length=0
  rw [List.length_append, n8783193_c32_prefix0, n8783193_c32_row0]

theorem n8783193_c32_row1 : (rowSolutions 8783193 32 1).length=8 := by decide +kernel
theorem n8783193_c32_prefix2 : (solutionPrefix 8783193 32 2).length=8 := by
  change (solutionPrefix 8783193 32 1 ++ rowSolutions 8783193 32 1).length=8
  rw [List.length_append, n8783193_c32_prefix1, n8783193_c32_row1]

theorem n8783193_c32_row2 : (rowSolutions 8783193 32 2).length=0 := by decide +kernel
theorem n8783193_c32_prefix3 : (solutionPrefix 8783193 32 3).length=8 := by
  change (solutionPrefix 8783193 32 2 ++ rowSolutions 8783193 32 2).length=8
  rw [List.length_append, n8783193_c32_prefix2, n8783193_c32_row2]

theorem n8783193_c32_row3 : (rowSolutions 8783193 32 3).length=0 := by decide +kernel
theorem n8783193_c32_prefix4 : (solutionPrefix 8783193 32 4).length=8 := by
  change (solutionPrefix 8783193 32 3 ++ rowSolutions 8783193 32 3).length=8
  rw [List.length_append, n8783193_c32_prefix3, n8783193_c32_row3]

theorem n8783193_c32_row4 : (rowSolutions 8783193 32 4).length=16 := by decide +kernel
theorem n8783193_c32_prefix5 : (solutionPrefix 8783193 32 5).length=24 := by
  change (solutionPrefix 8783193 32 4 ++ rowSolutions 8783193 32 4).length=24
  rw [List.length_append, n8783193_c32_prefix4, n8783193_c32_row4]

theorem n8783193_c32_row5 : (rowSolutions 8783193 32 5).length=0 := by decide +kernel
theorem n8783193_c32_prefix6 : (solutionPrefix 8783193 32 6).length=24 := by
  change (solutionPrefix 8783193 32 5 ++ rowSolutions 8783193 32 5).length=24
  rw [List.length_append, n8783193_c32_prefix5, n8783193_c32_row5]

theorem n8783193_c32_row6 : (rowSolutions 8783193 32 6).length=0 := by decide +kernel
theorem n8783193_c32_prefix7 : (solutionPrefix 8783193 32 7).length=24 := by
  change (solutionPrefix 8783193 32 6 ++ rowSolutions 8783193 32 6).length=24
  rw [List.length_append, n8783193_c32_prefix6, n8783193_c32_row6]

theorem n8783193_c32_row7 : (rowSolutions 8783193 32 7).length=0 := by decide +kernel
theorem n8783193_c32_prefix8 : (solutionPrefix 8783193 32 8).length=24 := by
  change (solutionPrefix 8783193 32 7 ++ rowSolutions 8783193 32 7).length=24
  rw [List.length_append, n8783193_c32_prefix7, n8783193_c32_row7]

theorem n8783193_c32_row8 : (rowSolutions 8783193 32 8).length=0 := by decide +kernel
theorem n8783193_c32_prefix9 : (solutionPrefix 8783193 32 9).length=24 := by
  change (solutionPrefix 8783193 32 8 ++ rowSolutions 8783193 32 8).length=24
  rw [List.length_append, n8783193_c32_prefix8, n8783193_c32_row8]

theorem n8783193_c32_row9 : (rowSolutions 8783193 32 9).length=32 := by decide +kernel
theorem n8783193_c32_prefix10 : (solutionPrefix 8783193 32 10).length=56 := by
  change (solutionPrefix 8783193 32 9 ++ rowSolutions 8783193 32 9).length=56
  rw [List.length_append, n8783193_c32_prefix9, n8783193_c32_row9]

theorem n8783193_c32_row10 : (rowSolutions 8783193 32 10).length=8 := by decide +kernel
theorem n8783193_c32_prefix11 : (solutionPrefix 8783193 32 11).length=64 := by
  change (solutionPrefix 8783193 32 10 ++ rowSolutions 8783193 32 10).length=64
  rw [List.length_append, n8783193_c32_prefix10, n8783193_c32_row10]

theorem n8783193_c32_row11 : (rowSolutions 8783193 32 11).length=8 := by decide +kernel
theorem n8783193_c32_prefix12 : (solutionPrefix 8783193 32 12).length=72 := by
  change (solutionPrefix 8783193 32 11 ++ rowSolutions 8783193 32 11).length=72
  rw [List.length_append, n8783193_c32_prefix11, n8783193_c32_row11]

theorem n8783193_c32_row12 : (rowSolutions 8783193 32 12).length=0 := by decide +kernel
theorem n8783193_c32_prefix13 : (solutionPrefix 8783193 32 13).length=72 := by
  change (solutionPrefix 8783193 32 12 ++ rowSolutions 8783193 32 12).length=72
  rw [List.length_append, n8783193_c32_prefix12, n8783193_c32_row12]

theorem n8783193_c32_row13 : (rowSolutions 8783193 32 13).length=0 := by decide +kernel
theorem n8783193_c32_prefix14 : (solutionPrefix 8783193 32 14).length=72 := by
  change (solutionPrefix 8783193 32 13 ++ rowSolutions 8783193 32 13).length=72
  rw [List.length_append, n8783193_c32_prefix13, n8783193_c32_row13]

theorem n8783193_c32_row14 : (rowSolutions 8783193 32 14).length=0 := by decide +kernel
theorem n8783193_c32_prefix15 : (solutionPrefix 8783193 32 15).length=72 := by
  change (solutionPrefix 8783193 32 14 ++ rowSolutions 8783193 32 14).length=72
  rw [List.length_append, n8783193_c32_prefix14, n8783193_c32_row14]

theorem n8783193_c32_row15 : (rowSolutions 8783193 32 15).length=0 := by decide +kernel
theorem n8783193_c32_prefix16 : (solutionPrefix 8783193 32 16).length=72 := by
  change (solutionPrefix 8783193 32 15 ++ rowSolutions 8783193 32 15).length=72
  rw [List.length_append, n8783193_c32_prefix15, n8783193_c32_row15]

theorem n8783193_c32_row16 : (rowSolutions 8783193 32 16).length=8 := by decide +kernel
theorem n8783193_c32_prefix17 : (solutionPrefix 8783193 32 17).length=80 := by
  change (solutionPrefix 8783193 32 16 ++ rowSolutions 8783193 32 16).length=80
  rw [List.length_append, n8783193_c32_prefix16, n8783193_c32_row16]

theorem n8783193_c32_row17 : (rowSolutions 8783193 32 17).length=0 := by decide +kernel
theorem n8783193_c32_prefix18 : (solutionPrefix 8783193 32 18).length=80 := by
  change (solutionPrefix 8783193 32 17 ++ rowSolutions 8783193 32 17).length=80
  rw [List.length_append, n8783193_c32_prefix17, n8783193_c32_row17]

theorem n8783193_c32_row18 : (rowSolutions 8783193 32 18).length=0 := by decide +kernel
theorem n8783193_c32_prefix19 : (solutionPrefix 8783193 32 19).length=80 := by
  change (solutionPrefix 8783193 32 18 ++ rowSolutions 8783193 32 18).length=80
  rw [List.length_append, n8783193_c32_prefix18, n8783193_c32_row18]

theorem n8783193_c32_row19 : (rowSolutions 8783193 32 19).length=8 := by decide +kernel
theorem n8783193_c32_prefix20 : (solutionPrefix 8783193 32 20).length=88 := by
  change (solutionPrefix 8783193 32 19 ++ rowSolutions 8783193 32 19).length=88
  rw [List.length_append, n8783193_c32_prefix19, n8783193_c32_row19]

theorem n8783193_c32_row20 : (rowSolutions 8783193 32 20).length=16 := by decide +kernel
theorem n8783193_c32_prefix21 : (solutionPrefix 8783193 32 21).length=104 := by
  change (solutionPrefix 8783193 32 20 ++ rowSolutions 8783193 32 20).length=104
  rw [List.length_append, n8783193_c32_prefix20, n8783193_c32_row20]

theorem n8783193_c32_row21 : (rowSolutions 8783193 32 21).length=32 := by decide +kernel
theorem n8783193_c32_prefix22 : (solutionPrefix 8783193 32 22).length=136 := by
  change (solutionPrefix 8783193 32 21 ++ rowSolutions 8783193 32 21).length=136
  rw [List.length_append, n8783193_c32_prefix21, n8783193_c32_row21]

theorem n8783193_c32_row22 : (rowSolutions 8783193 32 22).length=0 := by decide +kernel
theorem n8783193_c32_prefix23 : (solutionPrefix 8783193 32 23).length=136 := by
  change (solutionPrefix 8783193 32 22 ++ rowSolutions 8783193 32 22).length=136
  rw [List.length_append, n8783193_c32_prefix22, n8783193_c32_row22]

theorem n8783193_c32_row23 : (rowSolutions 8783193 32 23).length=0 := by decide +kernel
theorem n8783193_c32_prefix24 : (solutionPrefix 8783193 32 24).length=136 := by
  change (solutionPrefix 8783193 32 23 ++ rowSolutions 8783193 32 23).length=136
  rw [List.length_append, n8783193_c32_prefix23, n8783193_c32_row23]

theorem n8783193_c32_row24 : (rowSolutions 8783193 32 24).length=32 := by decide +kernel
theorem n8783193_c32_prefix25 : (solutionPrefix 8783193 32 25).length=168 := by
  change (solutionPrefix 8783193 32 24 ++ rowSolutions 8783193 32 24).length=168
  rw [List.length_append, n8783193_c32_prefix24, n8783193_c32_row24]

theorem n8783193_c32_row25 : (rowSolutions 8783193 32 25).length=16 := by decide +kernel
theorem n8783193_c32_prefix26 : (solutionPrefix 8783193 32 26).length=184 := by
  change (solutionPrefix 8783193 32 25 ++ rowSolutions 8783193 32 25).length=184
  rw [List.length_append, n8783193_c32_prefix25, n8783193_c32_row25]

theorem n8783193_c32_row26 : (rowSolutions 8783193 32 26).length=0 := by decide +kernel
theorem n8783193_c32_prefix27 : (solutionPrefix 8783193 32 27).length=184 := by
  change (solutionPrefix 8783193 32 26 ++ rowSolutions 8783193 32 26).length=184
  rw [List.length_append, n8783193_c32_prefix26, n8783193_c32_row26]

theorem n8783193_c32_row27 : (rowSolutions 8783193 32 27).length=0 := by decide +kernel
theorem n8783193_c32_prefix28 : (solutionPrefix 8783193 32 28).length=184 := by
  change (solutionPrefix 8783193 32 27 ++ rowSolutions 8783193 32 27).length=184
  rw [List.length_append, n8783193_c32_prefix27, n8783193_c32_row27]

theorem n8783193_c32_row28 : (rowSolutions 8783193 32 28).length=0 := by decide +kernel
theorem n8783193_c32_prefix29 : (solutionPrefix 8783193 32 29).length=184 := by
  change (solutionPrefix 8783193 32 28 ++ rowSolutions 8783193 32 28).length=184
  rw [List.length_append, n8783193_c32_prefix28, n8783193_c32_row28]

theorem n8783193_c32_row29 : (rowSolutions 8783193 32 29).length=0 := by decide +kernel
theorem n8783193_c32_prefix30 : (solutionPrefix 8783193 32 30).length=184 := by
  change (solutionPrefix 8783193 32 29 ++ rowSolutions 8783193 32 29).length=184
  rw [List.length_append, n8783193_c32_prefix29, n8783193_c32_row29]

theorem n8783193_c32_row30 : (rowSolutions 8783193 32 30).length=16 := by decide +kernel
theorem n8783193_c32_prefix31 : (solutionPrefix 8783193 32 31).length=200 := by
  change (solutionPrefix 8783193 32 30 ++ rowSolutions 8783193 32 30).length=200
  rw [List.length_append, n8783193_c32_prefix30, n8783193_c32_row30]

theorem n8783193_c32_row31 : (rowSolutions 8783193 32 31).length=8 := by decide +kernel
theorem n8783193_c32_prefix32 : (solutionPrefix 8783193 32 32).length=208 := by
  change (solutionPrefix 8783193 32 31 ++ rowSolutions 8783193 32 31).length=208
  rw [List.length_append, n8783193_c32_prefix31, n8783193_c32_row31]

theorem n8783193_c32_row32 : (rowSolutions 8783193 32 32).length=16 := by decide +kernel
theorem n8783193_c32_prefix33 : (solutionPrefix 8783193 32 33).length=224 := by
  change (solutionPrefix 8783193 32 32 ++ rowSolutions 8783193 32 32).length=224
  rw [List.length_append, n8783193_c32_prefix32, n8783193_c32_row32]

theorem n8783193_c32_row33 : (rowSolutions 8783193 32 33).length=0 := by decide +kernel
theorem n8783193_c32_prefix34 : (solutionPrefix 8783193 32 34).length=224 := by
  change (solutionPrefix 8783193 32 33 ++ rowSolutions 8783193 32 33).length=224
  rw [List.length_append, n8783193_c32_prefix33, n8783193_c32_row33]

theorem n8783193_c32_row34 : (rowSolutions 8783193 32 34).length=16 := by decide +kernel
theorem n8783193_c32_prefix35 : (solutionPrefix 8783193 32 35).length=240 := by
  change (solutionPrefix 8783193 32 34 ++ rowSolutions 8783193 32 34).length=240
  rw [List.length_append, n8783193_c32_prefix34, n8783193_c32_row34]

theorem n8783193_c32_row35 : (rowSolutions 8783193 32 35).length=0 := by decide +kernel
theorem n8783193_c32_prefix36 : (solutionPrefix 8783193 32 36).length=240 := by
  change (solutionPrefix 8783193 32 35 ++ rowSolutions 8783193 32 35).length=240
  rw [List.length_append, n8783193_c32_prefix35, n8783193_c32_row35]

theorem n8783193_c32_row36 : (rowSolutions 8783193 32 36).length=0 := by decide +kernel
theorem n8783193_c32_prefix37 : (solutionPrefix 8783193 32 37).length=240 := by
  change (solutionPrefix 8783193 32 36 ++ rowSolutions 8783193 32 36).length=240
  rw [List.length_append, n8783193_c32_prefix36, n8783193_c32_row36]

theorem n8783193_c32_row37 : (rowSolutions 8783193 32 37).length=0 := by decide +kernel
theorem n8783193_c32_prefix38 : (solutionPrefix 8783193 32 38).length=240 := by
  change (solutionPrefix 8783193 32 37 ++ rowSolutions 8783193 32 37).length=240
  rw [List.length_append, n8783193_c32_prefix37, n8783193_c32_row37]

theorem n8783193_c32_row38 : (rowSolutions 8783193 32 38).length=0 := by decide +kernel
theorem n8783193_c32_prefix39 : (solutionPrefix 8783193 32 39).length=240 := by
  change (solutionPrefix 8783193 32 38 ++ rowSolutions 8783193 32 38).length=240
  rw [List.length_append, n8783193_c32_prefix38, n8783193_c32_row38]

theorem n8783193_c32_row39 : (rowSolutions 8783193 32 39).length=16 := by decide +kernel
theorem n8783193_c32_prefix40 : (solutionPrefix 8783193 32 40).length=256 := by
  change (solutionPrefix 8783193 32 39 ++ rowSolutions 8783193 32 39).length=256
  rw [List.length_append, n8783193_c32_prefix39, n8783193_c32_row39]

theorem n8783193_c32_row40 : (rowSolutions 8783193 32 40).length=8 := by decide +kernel
theorem n8783193_c32_prefix41 : (solutionPrefix 8783193 32 41).length=264 := by
  change (solutionPrefix 8783193 32 40 ++ rowSolutions 8783193 32 40).length=264
  rw [List.length_append, n8783193_c32_prefix40, n8783193_c32_row40]

theorem n8783193_c32_row41 : (rowSolutions 8783193 32 41).length=8 := by decide +kernel
theorem n8783193_c32_prefix42 : (solutionPrefix 8783193 32 42).length=272 := by
  change (solutionPrefix 8783193 32 41 ++ rowSolutions 8783193 32 41).length=272
  rw [List.length_append, n8783193_c32_prefix41, n8783193_c32_row41]

theorem n8783193_c32_row42 : (rowSolutions 8783193 32 42).length=0 := by decide +kernel
theorem n8783193_c32_prefix43 : (solutionPrefix 8783193 32 43).length=272 := by
  change (solutionPrefix 8783193 32 42 ++ rowSolutions 8783193 32 42).length=272
  rw [List.length_append, n8783193_c32_prefix42, n8783193_c32_row42]

theorem n8783193_c32_row43 : (rowSolutions 8783193 32 43).length=0 := by decide +kernel
theorem n8783193_c32_prefix44 : (solutionPrefix 8783193 32 44).length=272 := by
  change (solutionPrefix 8783193 32 43 ++ rowSolutions 8783193 32 43).length=272
  rw [List.length_append, n8783193_c32_prefix43, n8783193_c32_row43]

theorem n8783193_c32_row44 : (rowSolutions 8783193 32 44).length=0 := by decide +kernel
theorem n8783193_c32_prefix45 : (solutionPrefix 8783193 32 45).length=272 := by
  change (solutionPrefix 8783193 32 44 ++ rowSolutions 8783193 32 44).length=272
  rw [List.length_append, n8783193_c32_prefix44, n8783193_c32_row44]

theorem n8783193_c32_row45 : (rowSolutions 8783193 32 45).length=16 := by decide +kernel
theorem n8783193_c32_prefix46 : (solutionPrefix 8783193 32 46).length=288 := by
  change (solutionPrefix 8783193 32 45 ++ rowSolutions 8783193 32 45).length=288
  rw [List.length_append, n8783193_c32_prefix45, n8783193_c32_row45]

theorem n8783193_c32_row46 : (rowSolutions 8783193 32 46).length=0 := by decide +kernel
theorem n8783193_c32_prefix47 : (solutionPrefix 8783193 32 47).length=288 := by
  change (solutionPrefix 8783193 32 46 ++ rowSolutions 8783193 32 46).length=288
  rw [List.length_append, n8783193_c32_prefix46, n8783193_c32_row46]

theorem n8783193_c32_row47 : (rowSolutions 8783193 32 47).length=0 := by decide +kernel
theorem n8783193_c32_prefix48 : (solutionPrefix 8783193 32 48).length=288 := by
  change (solutionPrefix 8783193 32 47 ++ rowSolutions 8783193 32 47).length=288
  rw [List.length_append, n8783193_c32_prefix47, n8783193_c32_row47]

theorem n8783193_c32_row48 : (rowSolutions 8783193 32 48).length=0 := by decide +kernel
theorem n8783193_c32_prefix49 : (solutionPrefix 8783193 32 49).length=288 := by
  change (solutionPrefix 8783193 32 48 ++ rowSolutions 8783193 32 48).length=288
  rw [List.length_append, n8783193_c32_prefix48, n8783193_c32_row48]

theorem n8783193_c32_row49 : (rowSolutions 8783193 32 49).length=8 := by decide +kernel
theorem n8783193_c32_prefix50 : (solutionPrefix 8783193 32 50).length=296 := by
  change (solutionPrefix 8783193 32 49 ++ rowSolutions 8783193 32 49).length=296
  rw [List.length_append, n8783193_c32_prefix49, n8783193_c32_row49]

theorem n8783193_c32_row50 : (rowSolutions 8783193 32 50).length=0 := by decide +kernel
theorem n8783193_c32_prefix51 : (solutionPrefix 8783193 32 51).length=296 := by
  change (solutionPrefix 8783193 32 50 ++ rowSolutions 8783193 32 50).length=296
  rw [List.length_append, n8783193_c32_prefix50, n8783193_c32_row50]

theorem n8783193_c32_row51 : (rowSolutions 8783193 32 51).length=0 := by decide +kernel
theorem n8783193_c32_prefix52 : (solutionPrefix 8783193 32 52).length=296 := by
  change (solutionPrefix 8783193 32 51 ++ rowSolutions 8783193 32 51).length=296
  rw [List.length_append, n8783193_c32_prefix51, n8783193_c32_row51]

theorem n8783193_c32_row52 : (rowSolutions 8783193 32 52).length=0 := by decide +kernel
theorem n8783193_c32_prefix53 : (solutionPrefix 8783193 32 53).length=296 := by
  change (solutionPrefix 8783193 32 52 ++ rowSolutions 8783193 32 52).length=296
  rw [List.length_append, n8783193_c32_prefix52, n8783193_c32_row52]

theorem n8783193_c32_row53 : (rowSolutions 8783193 32 53).length=0 := by decide +kernel
theorem n8783193_c32_prefix54 : (solutionPrefix 8783193 32 54).length=296 := by
  change (solutionPrefix 8783193 32 53 ++ rowSolutions 8783193 32 53).length=296
  rw [List.length_append, n8783193_c32_prefix53, n8783193_c32_row53]

theorem n8783193_c32_row54 : (rowSolutions 8783193 32 54).length=16 := by decide +kernel
theorem n8783193_c32_prefix55 : (solutionPrefix 8783193 32 55).length=312 := by
  change (solutionPrefix 8783193 32 54 ++ rowSolutions 8783193 32 54).length=312
  rw [List.length_append, n8783193_c32_prefix54, n8783193_c32_row54]

theorem n8783193_c32_row55 : (rowSolutions 8783193 32 55).length=16 := by decide +kernel
theorem n8783193_c32_prefix56 : (solutionPrefix 8783193 32 56).length=328 := by
  change (solutionPrefix 8783193 32 55 ++ rowSolutions 8783193 32 55).length=328
  rw [List.length_append, n8783193_c32_prefix55, n8783193_c32_row55]

theorem n8783193_c32_row56 : (rowSolutions 8783193 32 56).length=8 := by decide +kernel
theorem n8783193_c32_prefix57 : (solutionPrefix 8783193 32 57).length=336 := by
  change (solutionPrefix 8783193 32 56 ++ rowSolutions 8783193 32 56).length=336
  rw [List.length_append, n8783193_c32_prefix56, n8783193_c32_row56]

theorem n8783193_c32_row57 : (rowSolutions 8783193 32 57).length=0 := by decide +kernel
theorem n8783193_c32_prefix58 : (solutionPrefix 8783193 32 58).length=336 := by
  change (solutionPrefix 8783193 32 57 ++ rowSolutions 8783193 32 57).length=336
  rw [List.length_append, n8783193_c32_prefix57, n8783193_c32_row57]

theorem n8783193_c32_row58 : (rowSolutions 8783193 32 58).length=0 := by decide +kernel
theorem n8783193_c32_prefix59 : (solutionPrefix 8783193 32 59).length=336 := by
  change (solutionPrefix 8783193 32 58 ++ rowSolutions 8783193 32 58).length=336
  rw [List.length_append, n8783193_c32_prefix58, n8783193_c32_row58]

theorem n8783193_c32_row59 : (rowSolutions 8783193 32 59).length=0 := by decide +kernel
theorem n8783193_c32_prefix60 : (solutionPrefix 8783193 32 60).length=336 := by
  change (solutionPrefix 8783193 32 59 ++ rowSolutions 8783193 32 59).length=336
  rw [List.length_append, n8783193_c32_prefix59, n8783193_c32_row59]

theorem n8783193_c32_row60 : (rowSolutions 8783193 32 60).length=16 := by decide +kernel
theorem n8783193_c32_prefix61 : (solutionPrefix 8783193 32 61).length=352 := by
  change (solutionPrefix 8783193 32 60 ++ rowSolutions 8783193 32 60).length=352
  rw [List.length_append, n8783193_c32_prefix60, n8783193_c32_row60]

theorem n8783193_c32_row61 : (rowSolutions 8783193 32 61).length=0 := by decide +kernel
theorem n8783193_c32_prefix62 : (solutionPrefix 8783193 32 62).length=352 := by
  change (solutionPrefix 8783193 32 61 ++ rowSolutions 8783193 32 61).length=352
  rw [List.length_append, n8783193_c32_prefix61, n8783193_c32_row61]

theorem n8783193_c32_row62 : (rowSolutions 8783193 32 62).length=0 := by decide +kernel
theorem n8783193_c32_prefix63 : (solutionPrefix 8783193 32 63).length=352 := by
  change (solutionPrefix 8783193 32 62 ++ rowSolutions 8783193 32 62).length=352
  rw [List.length_append, n8783193_c32_prefix62, n8783193_c32_row62]

theorem n8783193_c32_row63 : (rowSolutions 8783193 32 63).length=0 := by decide +kernel
theorem n8783193_c32_prefix64 : (solutionPrefix 8783193 32 64).length=352 := by
  change (solutionPrefix 8783193 32 63 ++ rowSolutions 8783193 32 63).length=352
  rw [List.length_append, n8783193_c32_prefix63, n8783193_c32_row63]

theorem n8783193_c32_row64 : (rowSolutions 8783193 32 64).length=0 := by decide +kernel
theorem n8783193_c32_prefix65 : (solutionPrefix 8783193 32 65).length=352 := by
  change (solutionPrefix 8783193 32 64 ++ rowSolutions 8783193 32 64).length=352
  rw [List.length_append, n8783193_c32_prefix64, n8783193_c32_row64]

theorem n8783193_c32_row65 : (rowSolutions 8783193 32 65).length=8 := by decide +kernel
theorem n8783193_c32_prefix66 : (solutionPrefix 8783193 32 66).length=360 := by
  change (solutionPrefix 8783193 32 65 ++ rowSolutions 8783193 32 65).length=360
  rw [List.length_append, n8783193_c32_prefix65, n8783193_c32_row65]

theorem n8783193_c32_row66 : (rowSolutions 8783193 32 66).length=16 := by decide +kernel
theorem n8783193_c32_prefix67 : (solutionPrefix 8783193 32 67).length=376 := by
  change (solutionPrefix 8783193 32 66 ++ rowSolutions 8783193 32 66).length=376
  rw [List.length_append, n8783193_c32_prefix66, n8783193_c32_row66]

theorem n8783193_c32_row67 : (rowSolutions 8783193 32 67).length=0 := by decide +kernel
theorem n8783193_c32_prefix68 : (solutionPrefix 8783193 32 68).length=376 := by
  change (solutionPrefix 8783193 32 67 ++ rowSolutions 8783193 32 67).length=376
  rw [List.length_append, n8783193_c32_prefix67, n8783193_c32_row67]

theorem n8783193_c32_row68 : (rowSolutions 8783193 32 68).length=16 := by decide +kernel
theorem n8783193_c32_prefix69 : (solutionPrefix 8783193 32 69).length=392 := by
  change (solutionPrefix 8783193 32 68 ++ rowSolutions 8783193 32 68).length=392
  rw [List.length_append, n8783193_c32_prefix68, n8783193_c32_row68]

theorem n8783193_c32_row69 : (rowSolutions 8783193 32 69).length=32 := by decide +kernel
theorem n8783193_c32_prefix70 : (solutionPrefix 8783193 32 70).length=424 := by
  change (solutionPrefix 8783193 32 69 ++ rowSolutions 8783193 32 69).length=424
  rw [List.length_append, n8783193_c32_prefix69, n8783193_c32_row69]

theorem n8783193_c32_row70 : (rowSolutions 8783193 32 70).length=16 := by decide +kernel
theorem n8783193_c32_prefix71 : (solutionPrefix 8783193 32 71).length=440 := by
  change (solutionPrefix 8783193 32 70 ++ rowSolutions 8783193 32 70).length=440
  rw [List.length_append, n8783193_c32_prefix70, n8783193_c32_row70]

theorem n8783193_c32_row71 : (rowSolutions 8783193 32 71).length=0 := by decide +kernel
theorem n8783193_c32_prefix72 : (solutionPrefix 8783193 32 72).length=440 := by
  change (solutionPrefix 8783193 32 71 ++ rowSolutions 8783193 32 71).length=440
  rw [List.length_append, n8783193_c32_prefix71, n8783193_c32_row71]

theorem n8783193_c32_row72 : (rowSolutions 8783193 32 72).length=0 := by decide +kernel
theorem n8783193_c32_prefix73 : (solutionPrefix 8783193 32 73).length=440 := by
  change (solutionPrefix 8783193 32 72 ++ rowSolutions 8783193 32 72).length=440
  rw [List.length_append, n8783193_c32_prefix72, n8783193_c32_row72]

theorem n8783193_c32_row73 : (rowSolutions 8783193 32 73).length=0 := by decide +kernel
theorem n8783193_c32_prefix74 : (solutionPrefix 8783193 32 74).length=440 := by
  change (solutionPrefix 8783193 32 73 ++ rowSolutions 8783193 32 73).length=440
  rw [List.length_append, n8783193_c32_prefix73, n8783193_c32_row73]

theorem n8783193_c32_row74 : (rowSolutions 8783193 32 74).length=0 := by decide +kernel
theorem n8783193_c32_prefix75 : (solutionPrefix 8783193 32 75).length=440 := by
  change (solutionPrefix 8783193 32 74 ++ rowSolutions 8783193 32 74).length=440
  rw [List.length_append, n8783193_c32_prefix74, n8783193_c32_row74]

theorem n8783193_c32_row75 : (rowSolutions 8783193 32 75).length=0 := by decide +kernel
theorem n8783193_c32_prefix76 : (solutionPrefix 8783193 32 76).length=440 := by
  change (solutionPrefix 8783193 32 75 ++ rowSolutions 8783193 32 75).length=440
  rw [List.length_append, n8783193_c32_prefix75, n8783193_c32_row75]

theorem n8783193_c32_row76 : (rowSolutions 8783193 32 76).length=8 := by decide +kernel
theorem n8783193_c32_prefix77 : (solutionPrefix 8783193 32 77).length=448 := by
  change (solutionPrefix 8783193 32 76 ++ rowSolutions 8783193 32 76).length=448
  rw [List.length_append, n8783193_c32_prefix76, n8783193_c32_row76]

theorem n8783193_c32_row77 : (rowSolutions 8783193 32 77).length=0 := by decide +kernel
theorem n8783193_c32_prefix78 : (solutionPrefix 8783193 32 78).length=448 := by
  change (solutionPrefix 8783193 32 77 ++ rowSolutions 8783193 32 77).length=448
  rw [List.length_append, n8783193_c32_prefix77, n8783193_c32_row77]

theorem n8783193_c32_row78 : (rowSolutions 8783193 32 78).length=0 := by decide +kernel
theorem n8783193_c32_prefix79 : (solutionPrefix 8783193 32 79).length=448 := by
  change (solutionPrefix 8783193 32 78 ++ rowSolutions 8783193 32 78).length=448
  rw [List.length_append, n8783193_c32_prefix78, n8783193_c32_row78]

theorem n8783193_c32_row79 : (rowSolutions 8783193 32 79).length=8 := by decide +kernel
theorem n8783193_c32_prefix80 : (solutionPrefix 8783193 32 80).length=456 := by
  change (solutionPrefix 8783193 32 79 ++ rowSolutions 8783193 32 79).length=456
  rw [List.length_append, n8783193_c32_prefix79, n8783193_c32_row79]

theorem n8783193_c32_row80 : (rowSolutions 8783193 32 80).length=0 := by decide +kernel
theorem n8783193_c32_prefix81 : (solutionPrefix 8783193 32 81).length=456 := by
  change (solutionPrefix 8783193 32 80 ++ rowSolutions 8783193 32 80).length=456
  rw [List.length_append, n8783193_c32_prefix80, n8783193_c32_row80]

theorem n8783193_c32_row81 : (rowSolutions 8783193 32 81).length=0 := by decide +kernel
theorem n8783193_c32_prefix82 : (solutionPrefix 8783193 32 82).length=456 := by
  change (solutionPrefix 8783193 32 81 ++ rowSolutions 8783193 32 81).length=456
  rw [List.length_append, n8783193_c32_prefix81, n8783193_c32_row81]

theorem n8783193_c32_row82 : (rowSolutions 8783193 32 82).length=16 := by decide +kernel
theorem n8783193_c32_prefix83 : (solutionPrefix 8783193 32 83).length=472 := by
  change (solutionPrefix 8783193 32 82 ++ rowSolutions 8783193 32 82).length=472
  rw [List.length_append, n8783193_c32_prefix82, n8783193_c32_row82]

theorem n8783193_c32_row83 : (rowSolutions 8783193 32 83).length=0 := by decide +kernel
theorem n8783193_c32_prefix84 : (solutionPrefix 8783193 32 84).length=472 := by
  change (solutionPrefix 8783193 32 83 ++ rowSolutions 8783193 32 83).length=472
  rw [List.length_append, n8783193_c32_prefix83, n8783193_c32_row83]

theorem n8783193_c32_row84 : (rowSolutions 8783193 32 84).length=16 := by decide +kernel
theorem n8783193_c32_prefix85 : (solutionPrefix 8783193 32 85).length=488 := by
  change (solutionPrefix 8783193 32 84 ++ rowSolutions 8783193 32 84).length=488
  rw [List.length_append, n8783193_c32_prefix84, n8783193_c32_row84]

theorem n8783193_c32_row85 : (rowSolutions 8783193 32 85).length=8 := by decide +kernel
theorem n8783193_c32_prefix86 : (solutionPrefix 8783193 32 86).length=496 := by
  change (solutionPrefix 8783193 32 85 ++ rowSolutions 8783193 32 85).length=496
  rw [List.length_append, n8783193_c32_prefix85, n8783193_c32_row85]

theorem n8783193_c32_row86 : (rowSolutions 8783193 32 86).length=8 := by decide +kernel
theorem n8783193_c32_prefix87 : (solutionPrefix 8783193 32 87).length=504 := by
  change (solutionPrefix 8783193 32 86 ++ rowSolutions 8783193 32 86).length=504
  rw [List.length_append, n8783193_c32_prefix86, n8783193_c32_row86]

theorem n8783193_c32_row87 : (rowSolutions 8783193 32 87).length=0 := by decide +kernel
theorem n8783193_c32_prefix88 : (solutionPrefix 8783193 32 88).length=504 := by
  change (solutionPrefix 8783193 32 87 ++ rowSolutions 8783193 32 87).length=504
  rw [List.length_append, n8783193_c32_prefix87, n8783193_c32_row87]

theorem n8783193_c32_row88 : (rowSolutions 8783193 32 88).length=0 := by decide +kernel
theorem n8783193_c32_prefix89 : (solutionPrefix 8783193 32 89).length=504 := by
  change (solutionPrefix 8783193 32 88 ++ rowSolutions 8783193 32 88).length=504
  rw [List.length_append, n8783193_c32_prefix88, n8783193_c32_row88]

theorem n8783193_c32_row89 : (rowSolutions 8783193 32 89).length=0 := by decide +kernel
theorem n8783193_c32_prefix90 : (solutionPrefix 8783193 32 90).length=504 := by
  change (solutionPrefix 8783193 32 89 ++ rowSolutions 8783193 32 89).length=504
  rw [List.length_append, n8783193_c32_prefix89, n8783193_c32_row89]

theorem n8783193_c32_row90 : (rowSolutions 8783193 32 90).length=0 := by decide +kernel
theorem n8783193_c32_prefix91 : (solutionPrefix 8783193 32 91).length=504 := by
  change (solutionPrefix 8783193 32 90 ++ rowSolutions 8783193 32 90).length=504
  rw [List.length_append, n8783193_c32_prefix90, n8783193_c32_row90]

theorem n8783193_c32_row91 : (rowSolutions 8783193 32 91).length=0 := by decide +kernel
theorem n8783193_c32_prefix92 : (solutionPrefix 8783193 32 92).length=504 := by
  change (solutionPrefix 8783193 32 91 ++ rowSolutions 8783193 32 91).length=504
  rw [List.length_append, n8783193_c32_prefix91, n8783193_c32_row91]

theorem n8783193_c32_row92 : (rowSolutions 8783193 32 92).length=0 := by decide +kernel
theorem n8783193_c32_prefix93 : (solutionPrefix 8783193 32 93).length=504 := by
  change (solutionPrefix 8783193 32 92 ++ rowSolutions 8783193 32 92).length=504
  rw [List.length_append, n8783193_c32_prefix92, n8783193_c32_row92]

theorem n8783193_c32_row93 : (rowSolutions 8783193 32 93).length=0 := by decide +kernel
theorem n8783193_c32_prefix94 : (solutionPrefix 8783193 32 94).length=504 := by
  change (solutionPrefix 8783193 32 93 ++ rowSolutions 8783193 32 93).length=504
  rw [List.length_append, n8783193_c32_prefix93, n8783193_c32_row93]

theorem n8783193_c32_row94 : (rowSolutions 8783193 32 94).length=16 := by decide +kernel
theorem n8783193_c32_prefix95 : (solutionPrefix 8783193 32 95).length=520 := by
  change (solutionPrefix 8783193 32 94 ++ rowSolutions 8783193 32 94).length=520
  rw [List.length_append, n8783193_c32_prefix94, n8783193_c32_row94]

theorem n8783193_c32_row95 : (rowSolutions 8783193 32 95).length=0 := by decide +kernel
theorem n8783193_c32_prefix96 : (solutionPrefix 8783193 32 96).length=520 := by
  change (solutionPrefix 8783193 32 95 ++ rowSolutions 8783193 32 95).length=520
  rw [List.length_append, n8783193_c32_prefix95, n8783193_c32_row95]

theorem n8783193_c32_row96 : (rowSolutions 8783193 32 96).length=0 := by decide +kernel
theorem n8783193_c32_prefix97 : (solutionPrefix 8783193 32 97).length=520 := by
  change (solutionPrefix 8783193 32 96 ++ rowSolutions 8783193 32 96).length=520
  rw [List.length_append, n8783193_c32_prefix96, n8783193_c32_row96]

theorem n8783193_c32_row97 : (rowSolutions 8783193 32 97).length=0 := by decide +kernel
theorem n8783193_c32_prefix98 : (solutionPrefix 8783193 32 98).length=520 := by
  change (solutionPrefix 8783193 32 97 ++ rowSolutions 8783193 32 97).length=520
  rw [List.length_append, n8783193_c32_prefix97, n8783193_c32_row97]

theorem n8783193_c32_row98 : (rowSolutions 8783193 32 98).length=0 := by decide +kernel
theorem n8783193_c32_prefix99 : (solutionPrefix 8783193 32 99).length=520 := by
  change (solutionPrefix 8783193 32 98 ++ rowSolutions 8783193 32 98).length=520
  rw [List.length_append, n8783193_c32_prefix98, n8783193_c32_row98]

theorem n8783193_c32_row99 : (rowSolutions 8783193 32 99).length=0 := by decide +kernel
theorem n8783193_c32_prefix100 : (solutionPrefix 8783193 32 100).length=520 := by
  change (solutionPrefix 8783193 32 99 ++ rowSolutions 8783193 32 99).length=520
  rw [List.length_append, n8783193_c32_prefix99, n8783193_c32_row99]

theorem n8783193_c32_row100 : (rowSolutions 8783193 32 100).length=8 := by decide +kernel
theorem n8783193_c32_prefix101 : (solutionPrefix 8783193 32 101).length=528 := by
  change (solutionPrefix 8783193 32 100 ++ rowSolutions 8783193 32 100).length=528
  rw [List.length_append, n8783193_c32_prefix100, n8783193_c32_row100]

theorem n8783193_c32_row101 : (rowSolutions 8783193 32 101).length=8 := by decide +kernel
theorem n8783193_c32_prefix102 : (solutionPrefix 8783193 32 102).length=536 := by
  change (solutionPrefix 8783193 32 101 ++ rowSolutions 8783193 32 101).length=536
  rw [List.length_append, n8783193_c32_prefix101, n8783193_c32_row101]

theorem n8783193_c32_row102 : (rowSolutions 8783193 32 102).length=0 := by decide +kernel
theorem n8783193_c32_prefix103 : (solutionPrefix 8783193 32 103).length=536 := by
  change (solutionPrefix 8783193 32 102 ++ rowSolutions 8783193 32 102).length=536
  rw [List.length_append, n8783193_c32_prefix102, n8783193_c32_row102]

theorem n8783193_c32_row103 : (rowSolutions 8783193 32 103).length=0 := by decide +kernel
theorem n8783193_c32_prefix104 : (solutionPrefix 8783193 32 104).length=536 := by
  change (solutionPrefix 8783193 32 103 ++ rowSolutions 8783193 32 103).length=536
  rw [List.length_append, n8783193_c32_prefix103, n8783193_c32_row103]

theorem n8783193_c32_row104 : (rowSolutions 8783193 32 104).length=8 := by decide +kernel
theorem n8783193_c32_prefix105 : (solutionPrefix 8783193 32 105).length=544 := by
  change (solutionPrefix 8783193 32 104 ++ rowSolutions 8783193 32 104).length=544
  rw [List.length_append, n8783193_c32_prefix104, n8783193_c32_row104]

theorem n8783193_c32_row105 : (rowSolutions 8783193 32 105).length=32 := by decide +kernel
theorem n8783193_c32_prefix106 : (solutionPrefix 8783193 32 106).length=576 := by
  change (solutionPrefix 8783193 32 105 ++ rowSolutions 8783193 32 105).length=576
  rw [List.length_append, n8783193_c32_prefix105, n8783193_c32_row105]

theorem n8783193_c32_row106 : (rowSolutions 8783193 32 106).length=0 := by decide +kernel
theorem n8783193_c32_prefix107 : (solutionPrefix 8783193 32 107).length=576 := by
  change (solutionPrefix 8783193 32 106 ++ rowSolutions 8783193 32 106).length=576
  rw [List.length_append, n8783193_c32_prefix106, n8783193_c32_row106]

theorem n8783193_c32_row107 : (rowSolutions 8783193 32 107).length=0 := by decide +kernel
theorem n8783193_c32_prefix108 : (solutionPrefix 8783193 32 108).length=576 := by
  change (solutionPrefix 8783193 32 107 ++ rowSolutions 8783193 32 107).length=576
  rw [List.length_append, n8783193_c32_prefix107, n8783193_c32_row107]

theorem n8783193_c32_row108 : (rowSolutions 8783193 32 108).length=0 := by decide +kernel
theorem n8783193_c32_prefix109 : (solutionPrefix 8783193 32 109).length=576 := by
  change (solutionPrefix 8783193 32 108 ++ rowSolutions 8783193 32 108).length=576
  rw [List.length_append, n8783193_c32_prefix108, n8783193_c32_row108]

theorem n8783193_c32_row109 : (rowSolutions 8783193 32 109).length=0 := by decide +kernel
theorem n8783193_c32_prefix110 : (solutionPrefix 8783193 32 110).length=576 := by
  change (solutionPrefix 8783193 32 109 ++ rowSolutions 8783193 32 109).length=576
  rw [List.length_append, n8783193_c32_prefix109, n8783193_c32_row109]

theorem n8783193_c32_row110 : (rowSolutions 8783193 32 110).length=0 := by decide +kernel
theorem n8783193_c32_prefix111 : (solutionPrefix 8783193 32 111).length=576 := by
  change (solutionPrefix 8783193 32 110 ++ rowSolutions 8783193 32 110).length=576
  rw [List.length_append, n8783193_c32_prefix110, n8783193_c32_row110]

theorem n8783193_c32_row111 : (rowSolutions 8783193 32 111).length=32 := by decide +kernel
theorem n8783193_c32_prefix112 : (solutionPrefix 8783193 32 112).length=608 := by
  change (solutionPrefix 8783193 32 111 ++ rowSolutions 8783193 32 111).length=608
  rw [List.length_append, n8783193_c32_prefix111, n8783193_c32_row111]

theorem n8783193_c32_row112 : (rowSolutions 8783193 32 112).length=0 := by decide +kernel
theorem n8783193_c32_prefix113 : (solutionPrefix 8783193 32 113).length=608 := by
  change (solutionPrefix 8783193 32 112 ++ rowSolutions 8783193 32 112).length=608
  rw [List.length_append, n8783193_c32_prefix112, n8783193_c32_row112]

theorem n8783193_c32_row113 : (rowSolutions 8783193 32 113).length=0 := by decide +kernel
theorem n8783193_c32_prefix114 : (solutionPrefix 8783193 32 114).length=608 := by
  change (solutionPrefix 8783193 32 113 ++ rowSolutions 8783193 32 113).length=608
  rw [List.length_append, n8783193_c32_prefix113, n8783193_c32_row113]

theorem n8783193_c32_row114 : (rowSolutions 8783193 32 114).length=64 := by decide +kernel
theorem n8783193_c32_prefix115 : (solutionPrefix 8783193 32 115).length=672 := by
  change (solutionPrefix 8783193 32 114 ++ rowSolutions 8783193 32 114).length=672
  rw [List.length_append, n8783193_c32_prefix114, n8783193_c32_row114]

theorem n8783193_c32_row115 : (rowSolutions 8783193 32 115).length=8 := by decide +kernel
theorem n8783193_c32_prefix116 : (solutionPrefix 8783193 32 116).length=680 := by
  change (solutionPrefix 8783193 32 115 ++ rowSolutions 8783193 32 115).length=680
  rw [List.length_append, n8783193_c32_prefix115, n8783193_c32_row115]

theorem n8783193_c32_row116 : (rowSolutions 8783193 32 116).length=8 := by decide +kernel
theorem n8783193_c32_prefix117 : (solutionPrefix 8783193 32 117).length=688 := by
  change (solutionPrefix 8783193 32 116 ++ rowSolutions 8783193 32 116).length=688
  rw [List.length_append, n8783193_c32_prefix116, n8783193_c32_row116]

theorem n8783193_c32_row117 : (rowSolutions 8783193 32 117).length=0 := by decide +kernel
theorem n8783193_c32_prefix118 : (solutionPrefix 8783193 32 118).length=688 := by
  change (solutionPrefix 8783193 32 117 ++ rowSolutions 8783193 32 117).length=688
  rw [List.length_append, n8783193_c32_prefix117, n8783193_c32_row117]

theorem n8783193_c32_row118 : (rowSolutions 8783193 32 118).length=0 := by decide +kernel
theorem n8783193_c32_prefix119 : (solutionPrefix 8783193 32 119).length=688 := by
  change (solutionPrefix 8783193 32 118 ++ rowSolutions 8783193 32 118).length=688
  rw [List.length_append, n8783193_c32_prefix118, n8783193_c32_row118]

theorem n8783193_c32_row119 : (rowSolutions 8783193 32 119).length=0 := by decide +kernel
theorem n8783193_c32_prefix120 : (solutionPrefix 8783193 32 120).length=688 := by
  change (solutionPrefix 8783193 32 119 ++ rowSolutions 8783193 32 119).length=688
  rw [List.length_append, n8783193_c32_prefix119, n8783193_c32_row119]

theorem n8783193_c32_row120 : (rowSolutions 8783193 32 120).length=0 := by decide +kernel
theorem n8783193_c32_prefix121 : (solutionPrefix 8783193 32 121).length=688 := by
  change (solutionPrefix 8783193 32 120 ++ rowSolutions 8783193 32 120).length=688
  rw [List.length_append, n8783193_c32_prefix120, n8783193_c32_row120]

theorem n8783193_c32_row121 : (rowSolutions 8783193 32 121).length=8 := by decide +kernel
theorem n8783193_c32_prefix122 : (solutionPrefix 8783193 32 122).length=696 := by
  change (solutionPrefix 8783193 32 121 ++ rowSolutions 8783193 32 121).length=696
  rw [List.length_append, n8783193_c32_prefix121, n8783193_c32_row121]

theorem n8783193_c32_row122 : (rowSolutions 8783193 32 122).length=0 := by decide +kernel
theorem n8783193_c32_prefix123 : (solutionPrefix 8783193 32 123).length=696 := by
  change (solutionPrefix 8783193 32 122 ++ rowSolutions 8783193 32 122).length=696
  rw [List.length_append, n8783193_c32_prefix122, n8783193_c32_row122]

theorem n8783193_c32_row123 : (rowSolutions 8783193 32 123).length=0 := by decide +kernel
theorem n8783193_c32_prefix124 : (solutionPrefix 8783193 32 124).length=696 := by
  change (solutionPrefix 8783193 32 123 ++ rowSolutions 8783193 32 123).length=696
  rw [List.length_append, n8783193_c32_prefix123, n8783193_c32_row123]

theorem n8783193_c32_row124 : (rowSolutions 8783193 32 124).length=0 := by decide +kernel
theorem n8783193_c32_prefix125 : (solutionPrefix 8783193 32 125).length=696 := by
  change (solutionPrefix 8783193 32 124 ++ rowSolutions 8783193 32 124).length=696
  rw [List.length_append, n8783193_c32_prefix124, n8783193_c32_row124]

theorem n8783193_c32_row125 : (rowSolutions 8783193 32 125).length=8 := by decide +kernel
theorem n8783193_c32_prefix126 : (solutionPrefix 8783193 32 126).length=704 := by
  change (solutionPrefix 8783193 32 125 ++ rowSolutions 8783193 32 125).length=704
  rw [List.length_append, n8783193_c32_prefix125, n8783193_c32_row125]

theorem n8783193_c32_row126 : (rowSolutions 8783193 32 126).length=0 := by decide +kernel
theorem n8783193_c32_prefix127 : (solutionPrefix 8783193 32 127).length=704 := by
  change (solutionPrefix 8783193 32 126 ++ rowSolutions 8783193 32 126).length=704
  rw [List.length_append, n8783193_c32_prefix126, n8783193_c32_row126]

theorem n8783193_c32_row127 : (rowSolutions 8783193 32 127).length=0 := by decide +kernel
theorem n8783193_c32_prefix128 : (solutionPrefix 8783193 32 128).length=704 := by
  change (solutionPrefix 8783193 32 127 ++ rowSolutions 8783193 32 127).length=704
  rw [List.length_append, n8783193_c32_prefix127, n8783193_c32_row127]

theorem n8783193_c32_row128 : (rowSolutions 8783193 32 128).length=0 := by decide +kernel
theorem n8783193_c32_prefix129 : (solutionPrefix 8783193 32 129).length=704 := by
  change (solutionPrefix 8783193 32 128 ++ rowSolutions 8783193 32 128).length=704
  rw [List.length_append, n8783193_c32_prefix128, n8783193_c32_row128]

theorem n8783193_c32_row129 : (rowSolutions 8783193 32 129).length=0 := by decide +kernel
theorem n8783193_c32_prefix130 : (solutionPrefix 8783193 32 130).length=704 := by
  change (solutionPrefix 8783193 32 129 ++ rowSolutions 8783193 32 129).length=704
  rw [List.length_append, n8783193_c32_prefix129, n8783193_c32_row129]

theorem n8783193_c32_row130 : (rowSolutions 8783193 32 130).length=0 := by decide +kernel
theorem n8783193_c32_prefix131 : (solutionPrefix 8783193 32 131).length=704 := by
  change (solutionPrefix 8783193 32 130 ++ rowSolutions 8783193 32 130).length=704
  rw [List.length_append, n8783193_c32_prefix130, n8783193_c32_row130]

theorem n8783193_c32_row131 : (rowSolutions 8783193 32 131).length=16 := by decide +kernel
theorem n8783193_c32_prefix132 : (solutionPrefix 8783193 32 132).length=720 := by
  change (solutionPrefix 8783193 32 131 ++ rowSolutions 8783193 32 131).length=720
  rw [List.length_append, n8783193_c32_prefix131, n8783193_c32_row131]

theorem n8783193_c32_row132 : (rowSolutions 8783193 32 132).length=32 := by decide +kernel
theorem n8783193_c32_prefix133 : (solutionPrefix 8783193 32 133).length=752 := by
  change (solutionPrefix 8783193 32 132 ++ rowSolutions 8783193 32 132).length=752
  rw [List.length_append, n8783193_c32_prefix132, n8783193_c32_row132]

theorem n8783193_c32_row133 : (rowSolutions 8783193 32 133).length=0 := by decide +kernel
theorem n8783193_c32_prefix134 : (solutionPrefix 8783193 32 134).length=752 := by
  change (solutionPrefix 8783193 32 133 ++ rowSolutions 8783193 32 133).length=752
  rw [List.length_append, n8783193_c32_prefix133, n8783193_c32_row133]

theorem n8783193_c32_row134 : (rowSolutions 8783193 32 134).length=8 := by decide +kernel
theorem n8783193_c32_prefix135 : (solutionPrefix 8783193 32 135).length=760 := by
  change (solutionPrefix 8783193 32 134 ++ rowSolutions 8783193 32 134).length=760
  rw [List.length_append, n8783193_c32_prefix134, n8783193_c32_row134]

theorem n8783193_c32_row135 : (rowSolutions 8783193 32 135).length=16 := by decide +kernel
theorem n8783193_c32_prefix136 : (solutionPrefix 8783193 32 136).length=776 := by
  change (solutionPrefix 8783193 32 135 ++ rowSolutions 8783193 32 135).length=776
  rw [List.length_append, n8783193_c32_prefix135, n8783193_c32_row135]

theorem n8783193_c32_row136 : (rowSolutions 8783193 32 136).length=8 := by decide +kernel
theorem n8783193_c32_prefix137 : (solutionPrefix 8783193 32 137).length=784 := by
  change (solutionPrefix 8783193 32 136 ++ rowSolutions 8783193 32 136).length=784
  rw [List.length_append, n8783193_c32_prefix136, n8783193_c32_row136]

theorem n8783193_c32_row137 : (rowSolutions 8783193 32 137).length=0 := by decide +kernel
theorem n8783193_c32_prefix138 : (solutionPrefix 8783193 32 138).length=784 := by
  change (solutionPrefix 8783193 32 137 ++ rowSolutions 8783193 32 137).length=784
  rw [List.length_append, n8783193_c32_prefix137, n8783193_c32_row137]

theorem n8783193_c32_row138 : (rowSolutions 8783193 32 138).length=0 := by decide +kernel
theorem n8783193_c32_prefix139 : (solutionPrefix 8783193 32 139).length=784 := by
  change (solutionPrefix 8783193 32 138 ++ rowSolutions 8783193 32 138).length=784
  rw [List.length_append, n8783193_c32_prefix138, n8783193_c32_row138]

theorem n8783193_c32_row139 : (rowSolutions 8783193 32 139).length=0 := by decide +kernel
theorem n8783193_c32_prefix140 : (solutionPrefix 8783193 32 140).length=784 := by
  change (solutionPrefix 8783193 32 139 ++ rowSolutions 8783193 32 139).length=784
  rw [List.length_append, n8783193_c32_prefix139, n8783193_c32_row139]

theorem n8783193_c32_row140 : (rowSolutions 8783193 32 140).length=0 := by decide +kernel
theorem n8783193_c32_prefix141 : (solutionPrefix 8783193 32 141).length=784 := by
  change (solutionPrefix 8783193 32 140 ++ rowSolutions 8783193 32 140).length=784
  rw [List.length_append, n8783193_c32_prefix140, n8783193_c32_row140]

theorem n8783193_c32_row141 : (rowSolutions 8783193 32 141).length=0 := by decide +kernel
theorem n8783193_c32_prefix142 : (solutionPrefix 8783193 32 142).length=784 := by
  change (solutionPrefix 8783193 32 141 ++ rowSolutions 8783193 32 141).length=784
  rw [List.length_append, n8783193_c32_prefix141, n8783193_c32_row141]

theorem n8783193_c32_row142 : (rowSolutions 8783193 32 142).length=0 := by decide +kernel
theorem n8783193_c32_prefix143 : (solutionPrefix 8783193 32 143).length=784 := by
  change (solutionPrefix 8783193 32 142 ++ rowSolutions 8783193 32 142).length=784
  rw [List.length_append, n8783193_c32_prefix142, n8783193_c32_row142]

theorem n8783193_c32_row143 : (rowSolutions 8783193 32 143).length=8 := by decide +kernel
theorem n8783193_c32_prefix144 : (solutionPrefix 8783193 32 144).length=792 := by
  change (solutionPrefix 8783193 32 143 ++ rowSolutions 8783193 32 143).length=792
  rw [List.length_append, n8783193_c32_prefix143, n8783193_c32_row143]

theorem n8783193_c32_row144 : (rowSolutions 8783193 32 144).length=32 := by decide +kernel
theorem n8783193_c32_prefix145 : (solutionPrefix 8783193 32 145).length=824 := by
  change (solutionPrefix 8783193 32 144 ++ rowSolutions 8783193 32 144).length=824
  rw [List.length_append, n8783193_c32_prefix144, n8783193_c32_row144]

theorem n8783193_c32_row145 : (rowSolutions 8783193 32 145).length=8 := by decide +kernel
theorem n8783193_c32_prefix146 : (solutionPrefix 8783193 32 146).length=832 := by
  change (solutionPrefix 8783193 32 145 ++ rowSolutions 8783193 32 145).length=832
  rw [List.length_append, n8783193_c32_prefix145, n8783193_c32_row145]

theorem n8783193_c32_row146 : (rowSolutions 8783193 32 146).length=8 := by decide +kernel
theorem n8783193_c32_prefix147 : (solutionPrefix 8783193 32 147).length=840 := by
  change (solutionPrefix 8783193 32 146 ++ rowSolutions 8783193 32 146).length=840
  rw [List.length_append, n8783193_c32_prefix146, n8783193_c32_row146]

theorem n8783193_c32_row147 : (rowSolutions 8783193 32 147).length=0 := by decide +kernel
theorem n8783193_c32_prefix148 : (solutionPrefix 8783193 32 148).length=840 := by
  change (solutionPrefix 8783193 32 147 ++ rowSolutions 8783193 32 147).length=840
  rw [List.length_append, n8783193_c32_prefix147, n8783193_c32_row147]

theorem n8783193_c32_row148 : (rowSolutions 8783193 32 148).length=0 := by decide +kernel
theorem n8783193_c32_prefix149 : (solutionPrefix 8783193 32 149).length=840 := by
  change (solutionPrefix 8783193 32 148 ++ rowSolutions 8783193 32 148).length=840
  rw [List.length_append, n8783193_c32_prefix148, n8783193_c32_row148]

theorem n8783193_c32_row149 : (rowSolutions 8783193 32 149).length=8 := by decide +kernel
theorem n8783193_c32_prefix150 : (solutionPrefix 8783193 32 150).length=848 := by
  change (solutionPrefix 8783193 32 149 ++ rowSolutions 8783193 32 149).length=848
  rw [List.length_append, n8783193_c32_prefix149, n8783193_c32_row149]

theorem n8783193_c32_row150 : (rowSolutions 8783193 32 150).length=0 := by decide +kernel
theorem n8783193_c32_prefix151 : (solutionPrefix 8783193 32 151).length=848 := by
  change (solutionPrefix 8783193 32 150 ++ rowSolutions 8783193 32 150).length=848
  rw [List.length_append, n8783193_c32_prefix150, n8783193_c32_row150]

theorem n8783193_c32_row151 : (rowSolutions 8783193 32 151).length=0 := by decide +kernel
theorem n8783193_c32_prefix152 : (solutionPrefix 8783193 32 152).length=848 := by
  change (solutionPrefix 8783193 32 151 ++ rowSolutions 8783193 32 151).length=848
  rw [List.length_append, n8783193_c32_prefix151, n8783193_c32_row151]

theorem n8783193_c32_row152 : (rowSolutions 8783193 32 152).length=0 := by decide +kernel
theorem n8783193_c32_prefix153 : (solutionPrefix 8783193 32 153).length=848 := by
  change (solutionPrefix 8783193 32 152 ++ rowSolutions 8783193 32 152).length=848
  rw [List.length_append, n8783193_c32_prefix152, n8783193_c32_row152]

theorem n8783193_c32_row153 : (rowSolutions 8783193 32 153).length=0 := by decide +kernel
theorem n8783193_c32_prefix154 : (solutionPrefix 8783193 32 154).length=848 := by
  change (solutionPrefix 8783193 32 153 ++ rowSolutions 8783193 32 153).length=848
  rw [List.length_append, n8783193_c32_prefix153, n8783193_c32_row153]

theorem n8783193_c32_row154 : (rowSolutions 8783193 32 154).length=8 := by decide +kernel
theorem n8783193_c32_prefix155 : (solutionPrefix 8783193 32 155).length=856 := by
  change (solutionPrefix 8783193 32 154 ++ rowSolutions 8783193 32 154).length=856
  rw [List.length_append, n8783193_c32_prefix154, n8783193_c32_row154]

theorem n8783193_c32_row155 : (rowSolutions 8783193 32 155).length=0 := by decide +kernel
theorem n8783193_c32_prefix156 : (solutionPrefix 8783193 32 156).length=856 := by
  change (solutionPrefix 8783193 32 155 ++ rowSolutions 8783193 32 155).length=856
  rw [List.length_append, n8783193_c32_prefix155, n8783193_c32_row155]

theorem n8783193_c32_row156 : (rowSolutions 8783193 32 156).length=32 := by decide +kernel
theorem n8783193_c32_prefix157 : (solutionPrefix 8783193 32 157).length=888 := by
  change (solutionPrefix 8783193 32 156 ++ rowSolutions 8783193 32 156).length=888
  rw [List.length_append, n8783193_c32_prefix156, n8783193_c32_row156]

theorem n8783193_c32_row157 : (rowSolutions 8783193 32 157).length=16 := by decide +kernel
theorem n8783193_c32_prefix158 : (solutionPrefix 8783193 32 158).length=904 := by
  change (solutionPrefix 8783193 32 157 ++ rowSolutions 8783193 32 157).length=904
  rw [List.length_append, n8783193_c32_prefix157, n8783193_c32_row157]

theorem n8783193_c32_row158 : (rowSolutions 8783193 32 158).length=0 := by decide +kernel
theorem n8783193_c32_prefix159 : (solutionPrefix 8783193 32 159).length=904 := by
  change (solutionPrefix 8783193 32 158 ++ rowSolutions 8783193 32 158).length=904
  rw [List.length_append, n8783193_c32_prefix158, n8783193_c32_row158]

theorem n8783193_c32_row159 : (rowSolutions 8783193 32 159).length=16 := by decide +kernel
theorem n8783193_c32_prefix160 : (solutionPrefix 8783193 32 160).length=920 := by
  change (solutionPrefix 8783193 32 159 ++ rowSolutions 8783193 32 159).length=920
  rw [List.length_append, n8783193_c32_prefix159, n8783193_c32_row159]

theorem n8783193_c32_row160 : (rowSolutions 8783193 32 160).length=0 := by decide +kernel
theorem n8783193_c32_prefix161 : (solutionPrefix 8783193 32 161).length=920 := by
  change (solutionPrefix 8783193 32 160 ++ rowSolutions 8783193 32 160).length=920
  rw [List.length_append, n8783193_c32_prefix160, n8783193_c32_row160]

theorem n8783193_c32_row161 : (rowSolutions 8783193 32 161).length=8 := by decide +kernel
theorem n8783193_c32_prefix162 : (solutionPrefix 8783193 32 162).length=928 := by
  change (solutionPrefix 8783193 32 161 ++ rowSolutions 8783193 32 161).length=928
  rw [List.length_append, n8783193_c32_prefix161, n8783193_c32_row161]

theorem n8783193_c32_row162 : (rowSolutions 8783193 32 162).length=0 := by decide +kernel
theorem n8783193_c32_prefix163 : (solutionPrefix 8783193 32 163).length=928 := by
  change (solutionPrefix 8783193 32 162 ++ rowSolutions 8783193 32 162).length=928
  rw [List.length_append, n8783193_c32_prefix162, n8783193_c32_row162]

theorem n8783193_c32_row163 : (rowSolutions 8783193 32 163).length=0 := by decide +kernel
theorem n8783193_c32_prefix164 : (solutionPrefix 8783193 32 164).length=928 := by
  change (solutionPrefix 8783193 32 163 ++ rowSolutions 8783193 32 163).length=928
  rw [List.length_append, n8783193_c32_prefix163, n8783193_c32_row163]

theorem n8783193_c32_row164 : (rowSolutions 8783193 32 164).length=0 := by decide +kernel
theorem n8783193_c32_prefix165 : (solutionPrefix 8783193 32 165).length=928 := by
  change (solutionPrefix 8783193 32 164 ++ rowSolutions 8783193 32 164).length=928
  rw [List.length_append, n8783193_c32_prefix164, n8783193_c32_row164]

theorem n8783193_c32_row165 : (rowSolutions 8783193 32 165).length=16 := by decide +kernel
theorem n8783193_c32_prefix166 : (solutionPrefix 8783193 32 166).length=944 := by
  change (solutionPrefix 8783193 32 165 ++ rowSolutions 8783193 32 165).length=944
  rw [List.length_append, n8783193_c32_prefix165, n8783193_c32_row165]

theorem n8783193_c32_row166 : (rowSolutions 8783193 32 166).length=8 := by decide +kernel
theorem n8783193_c32_prefix167 : (solutionPrefix 8783193 32 167).length=952 := by
  change (solutionPrefix 8783193 32 166 ++ rowSolutions 8783193 32 166).length=952
  rw [List.length_append, n8783193_c32_prefix166, n8783193_c32_row166]

theorem n8783193_c32_row167 : (rowSolutions 8783193 32 167).length=0 := by decide +kernel
theorem n8783193_c32_prefix168 : (solutionPrefix 8783193 32 168).length=952 := by
  change (solutionPrefix 8783193 32 167 ++ rowSolutions 8783193 32 167).length=952
  rw [List.length_append, n8783193_c32_prefix167, n8783193_c32_row167]

theorem n8783193_c32_row168 : (rowSolutions 8783193 32 168).length=0 := by decide +kernel
theorem n8783193_c32_prefix169 : (solutionPrefix 8783193 32 169).length=952 := by
  change (solutionPrefix 8783193 32 168 ++ rowSolutions 8783193 32 168).length=952
  rw [List.length_append, n8783193_c32_prefix168, n8783193_c32_row168]

theorem n8783193_c32_row169 : (rowSolutions 8783193 32 169).length=8 := by decide +kernel
theorem n8783193_c32_prefix170 : (solutionPrefix 8783193 32 170).length=960 := by
  change (solutionPrefix 8783193 32 169 ++ rowSolutions 8783193 32 169).length=960
  rw [List.length_append, n8783193_c32_prefix169, n8783193_c32_row169]

theorem n8783193_c32_row170 : (rowSolutions 8783193 32 170).length=0 := by decide +kernel
theorem n8783193_c32_prefix171 : (solutionPrefix 8783193 32 171).length=960 := by
  change (solutionPrefix 8783193 32 170 ++ rowSolutions 8783193 32 170).length=960
  rw [List.length_append, n8783193_c32_prefix170, n8783193_c32_row170]

theorem n8783193_c32_row171 : (rowSolutions 8783193 32 171).length=16 := by decide +kernel
theorem n8783193_c32_prefix172 : (solutionPrefix 8783193 32 172).length=976 := by
  change (solutionPrefix 8783193 32 171 ++ rowSolutions 8783193 32 171).length=976
  rw [List.length_append, n8783193_c32_prefix171, n8783193_c32_row171]

theorem n8783193_c32_row172 : (rowSolutions 8783193 32 172).length=0 := by decide +kernel
theorem n8783193_c32_prefix173 : (solutionPrefix 8783193 32 173).length=976 := by
  change (solutionPrefix 8783193 32 172 ++ rowSolutions 8783193 32 172).length=976
  rw [List.length_append, n8783193_c32_prefix172, n8783193_c32_row172]

theorem n8783193_c32_row173 : (rowSolutions 8783193 32 173).length=0 := by decide +kernel
theorem n8783193_c32_prefix174 : (solutionPrefix 8783193 32 174).length=976 := by
  change (solutionPrefix 8783193 32 173 ++ rowSolutions 8783193 32 173).length=976
  rw [List.length_append, n8783193_c32_prefix173, n8783193_c32_row173]

theorem n8783193_c32_row174 : (rowSolutions 8783193 32 174).length=0 := by decide +kernel
theorem n8783193_c32_prefix175 : (solutionPrefix 8783193 32 175).length=976 := by
  change (solutionPrefix 8783193 32 174 ++ rowSolutions 8783193 32 174).length=976
  rw [List.length_append, n8783193_c32_prefix174, n8783193_c32_row174]

theorem n8783193_c32_row175 : (rowSolutions 8783193 32 175).length=8 := by decide +kernel
theorem n8783193_c32_prefix176 : (solutionPrefix 8783193 32 176).length=984 := by
  change (solutionPrefix 8783193 32 175 ++ rowSolutions 8783193 32 175).length=984
  rw [List.length_append, n8783193_c32_prefix175, n8783193_c32_row175]

theorem n8783193_c32_row176 : (rowSolutions 8783193 32 176).length=8 := by decide +kernel
theorem n8783193_c32_prefix177 : (solutionPrefix 8783193 32 177).length=992 := by
  change (solutionPrefix 8783193 32 176 ++ rowSolutions 8783193 32 176).length=992
  rw [List.length_append, n8783193_c32_prefix176, n8783193_c32_row176]

theorem n8783193_c32_row177 : (rowSolutions 8783193 32 177).length=0 := by decide +kernel
theorem n8783193_c32_prefix178 : (solutionPrefix 8783193 32 178).length=992 := by
  change (solutionPrefix 8783193 32 177 ++ rowSolutions 8783193 32 177).length=992
  rw [List.length_append, n8783193_c32_prefix177, n8783193_c32_row177]

theorem n8783193_c32_row178 : (rowSolutions 8783193 32 178).length=0 := by decide +kernel
theorem n8783193_c32_prefix179 : (solutionPrefix 8783193 32 179).length=992 := by
  change (solutionPrefix 8783193 32 178 ++ rowSolutions 8783193 32 178).length=992
  rw [List.length_append, n8783193_c32_prefix178, n8783193_c32_row178]

theorem n8783193_c32_row179 : (rowSolutions 8783193 32 179).length=16 := by decide +kernel
theorem n8783193_c32_prefix180 : (solutionPrefix 8783193 32 180).length=1008 := by
  change (solutionPrefix 8783193 32 179 ++ rowSolutions 8783193 32 179).length=1008
  rw [List.length_append, n8783193_c32_prefix179, n8783193_c32_row179]

theorem n8783193_c32_row180 : (rowSolutions 8783193 32 180).length=0 := by decide +kernel
theorem n8783193_c32_prefix181 : (solutionPrefix 8783193 32 181).length=1008 := by
  change (solutionPrefix 8783193 32 180 ++ rowSolutions 8783193 32 180).length=1008
  rw [List.length_append, n8783193_c32_prefix180, n8783193_c32_row180]

theorem n8783193_c32_row181 : (rowSolutions 8783193 32 181).length=0 := by decide +kernel
theorem n8783193_c32_prefix182 : (solutionPrefix 8783193 32 182).length=1008 := by
  change (solutionPrefix 8783193 32 181 ++ rowSolutions 8783193 32 181).length=1008
  rw [List.length_append, n8783193_c32_prefix181, n8783193_c32_row181]

theorem n8783193_c32_row182 : (rowSolutions 8783193 32 182).length=8 := by decide +kernel
theorem n8783193_c32_prefix183 : (solutionPrefix 8783193 32 183).length=1016 := by
  change (solutionPrefix 8783193 32 182 ++ rowSolutions 8783193 32 182).length=1016
  rw [List.length_append, n8783193_c32_prefix182, n8783193_c32_row182]

theorem n8783193_c32_row183 : (rowSolutions 8783193 32 183).length=0 := by decide +kernel
theorem n8783193_c32_prefix184 : (solutionPrefix 8783193 32 184).length=1016 := by
  change (solutionPrefix 8783193 32 183 ++ rowSolutions 8783193 32 183).length=1016
  rw [List.length_append, n8783193_c32_prefix183, n8783193_c32_row183]

theorem n8783193_c32_row184 : (rowSolutions 8783193 32 184).length=8 := by decide +kernel
theorem n8783193_c32_prefix185 : (solutionPrefix 8783193 32 185).length=1024 := by
  change (solutionPrefix 8783193 32 184 ++ rowSolutions 8783193 32 184).length=1024
  rw [List.length_append, n8783193_c32_prefix184, n8783193_c32_row184]

theorem n8783193_c32_row185 : (rowSolutions 8783193 32 185).length=8 := by decide +kernel
theorem n8783193_c32_prefix186 : (solutionPrefix 8783193 32 186).length=1032 := by
  change (solutionPrefix 8783193 32 185 ++ rowSolutions 8783193 32 185).length=1032
  rw [List.length_append, n8783193_c32_prefix185, n8783193_c32_row185]

theorem n8783193_c32_row186 : (rowSolutions 8783193 32 186).length=0 := by decide +kernel
theorem n8783193_c32_prefix187 : (solutionPrefix 8783193 32 187).length=1032 := by
  change (solutionPrefix 8783193 32 186 ++ rowSolutions 8783193 32 186).length=1032
  rw [List.length_append, n8783193_c32_prefix186, n8783193_c32_row186]

theorem n8783193_c32_row187 : (rowSolutions 8783193 32 187).length=0 := by decide +kernel
theorem n8783193_c32_prefix188 : (solutionPrefix 8783193 32 188).length=1032 := by
  change (solutionPrefix 8783193 32 187 ++ rowSolutions 8783193 32 187).length=1032
  rw [List.length_append, n8783193_c32_prefix187, n8783193_c32_row187]

theorem n8783193_c32_row188 : (rowSolutions 8783193 32 188).length=0 := by decide +kernel
theorem n8783193_c32_prefix189 : (solutionPrefix 8783193 32 189).length=1032 := by
  change (solutionPrefix 8783193 32 188 ++ rowSolutions 8783193 32 188).length=1032
  rw [List.length_append, n8783193_c32_prefix188, n8783193_c32_row188]

theorem n8783193_c32_row189 : (rowSolutions 8783193 32 189).length=32 := by decide +kernel
theorem n8783193_c32_prefix190 : (solutionPrefix 8783193 32 190).length=1064 := by
  change (solutionPrefix 8783193 32 189 ++ rowSolutions 8783193 32 189).length=1064
  rw [List.length_append, n8783193_c32_prefix189, n8783193_c32_row189]

theorem n8783193_c32_row190 : (rowSolutions 8783193 32 190).length=0 := by decide +kernel
theorem n8783193_c32_prefix191 : (solutionPrefix 8783193 32 191).length=1064 := by
  change (solutionPrefix 8783193 32 190 ++ rowSolutions 8783193 32 190).length=1064
  rw [List.length_append, n8783193_c32_prefix190, n8783193_c32_row190]

theorem n8783193_c32_row191 : (rowSolutions 8783193 32 191).length=0 := by decide +kernel
theorem n8783193_c32_prefix192 : (solutionPrefix 8783193 32 192).length=1064 := by
  change (solutionPrefix 8783193 32 191 ++ rowSolutions 8783193 32 191).length=1064
  rw [List.length_append, n8783193_c32_prefix191, n8783193_c32_row191]

theorem n8783193_c32_row192 : (rowSolutions 8783193 32 192).length=0 := by decide +kernel
theorem n8783193_c32_prefix193 : (solutionPrefix 8783193 32 193).length=1064 := by
  change (solutionPrefix 8783193 32 192 ++ rowSolutions 8783193 32 192).length=1064
  rw [List.length_append, n8783193_c32_prefix192, n8783193_c32_row192]

theorem n8783193_c32_row193 : (rowSolutions 8783193 32 193).length=8 := by decide +kernel
theorem n8783193_c32_prefix194 : (solutionPrefix 8783193 32 194).length=1072 := by
  change (solutionPrefix 8783193 32 193 ++ rowSolutions 8783193 32 193).length=1072
  rw [List.length_append, n8783193_c32_prefix193, n8783193_c32_row193]

theorem n8783193_c32_row194 : (rowSolutions 8783193 32 194).length=0 := by decide +kernel
theorem n8783193_c32_prefix195 : (solutionPrefix 8783193 32 195).length=1072 := by
  change (solutionPrefix 8783193 32 194 ++ rowSolutions 8783193 32 194).length=1072
  rw [List.length_append, n8783193_c32_prefix194, n8783193_c32_row194]

theorem n8783193_c32_row195 : (rowSolutions 8783193 32 195).length=0 := by decide +kernel
theorem n8783193_c32_prefix196 : (solutionPrefix 8783193 32 196).length=1072 := by
  change (solutionPrefix 8783193 32 195 ++ rowSolutions 8783193 32 195).length=1072
  rw [List.length_append, n8783193_c32_prefix195, n8783193_c32_row195]

theorem n8783193_c32_row196 : (rowSolutions 8783193 32 196).length=16 := by decide +kernel
theorem n8783193_c32_prefix197 : (solutionPrefix 8783193 32 197).length=1088 := by
  change (solutionPrefix 8783193 32 196 ++ rowSolutions 8783193 32 196).length=1088
  rw [List.length_append, n8783193_c32_prefix196, n8783193_c32_row196]

theorem n8783193_c32_row197 : (rowSolutions 8783193 32 197).length=0 := by decide +kernel
theorem n8783193_c32_prefix198 : (solutionPrefix 8783193 32 198).length=1088 := by
  change (solutionPrefix 8783193 32 197 ++ rowSolutions 8783193 32 197).length=1088
  rw [List.length_append, n8783193_c32_prefix197, n8783193_c32_row197]

theorem n8783193_c32_row198 : (rowSolutions 8783193 32 198).length=0 := by decide +kernel
theorem n8783193_c32_prefix199 : (solutionPrefix 8783193 32 199).length=1088 := by
  change (solutionPrefix 8783193 32 198 ++ rowSolutions 8783193 32 198).length=1088
  rw [List.length_append, n8783193_c32_prefix198, n8783193_c32_row198]

theorem n8783193_c32_row199 : (rowSolutions 8783193 32 199).length=16 := by decide +kernel
theorem n8783193_c32_prefix200 : (solutionPrefix 8783193 32 200).length=1104 := by
  change (solutionPrefix 8783193 32 199 ++ rowSolutions 8783193 32 199).length=1104
  rw [List.length_append, n8783193_c32_prefix199, n8783193_c32_row199]

theorem n8783193_c32_row200 : (rowSolutions 8783193 32 200).length=0 := by decide +kernel
theorem n8783193_c32_prefix201 : (solutionPrefix 8783193 32 201).length=1104 := by
  change (solutionPrefix 8783193 32 200 ++ rowSolutions 8783193 32 200).length=1104
  rw [List.length_append, n8783193_c32_prefix200, n8783193_c32_row200]

theorem n8783193_c32_row201 : (rowSolutions 8783193 32 201).length=0 := by decide +kernel
theorem n8783193_c32_prefix202 : (solutionPrefix 8783193 32 202).length=1104 := by
  change (solutionPrefix 8783193 32 201 ++ rowSolutions 8783193 32 201).length=1104
  rw [List.length_append, n8783193_c32_prefix201, n8783193_c32_row201]

theorem n8783193_c32_row202 : (rowSolutions 8783193 32 202).length=0 := by decide +kernel
theorem n8783193_c32_prefix203 : (solutionPrefix 8783193 32 203).length=1104 := by
  change (solutionPrefix 8783193 32 202 ++ rowSolutions 8783193 32 202).length=1104
  rw [List.length_append, n8783193_c32_prefix202, n8783193_c32_row202]

theorem n8783193_c32_row203 : (rowSolutions 8783193 32 203).length=0 := by decide +kernel
theorem n8783193_c32_prefix204 : (solutionPrefix 8783193 32 204).length=1104 := by
  change (solutionPrefix 8783193 32 203 ++ rowSolutions 8783193 32 203).length=1104
  rw [List.length_append, n8783193_c32_prefix203, n8783193_c32_row203]

theorem n8783193_c32_row204 : (rowSolutions 8783193 32 204).length=16 := by decide +kernel
theorem n8783193_c32_prefix205 : (solutionPrefix 8783193 32 205).length=1120 := by
  change (solutionPrefix 8783193 32 204 ++ rowSolutions 8783193 32 204).length=1120
  rw [List.length_append, n8783193_c32_prefix204, n8783193_c32_row204]

theorem n8783193_c32_row205 : (rowSolutions 8783193 32 205).length=16 := by decide +kernel
theorem n8783193_c32_prefix206 : (solutionPrefix 8783193 32 206).length=1136 := by
  change (solutionPrefix 8783193 32 205 ++ rowSolutions 8783193 32 205).length=1136
  rw [List.length_append, n8783193_c32_prefix205, n8783193_c32_row205]

theorem n8783193_c32_row206 : (rowSolutions 8783193 32 206).length=16 := by decide +kernel
theorem n8783193_c32_prefix207 : (solutionPrefix 8783193 32 207).length=1152 := by
  change (solutionPrefix 8783193 32 206 ++ rowSolutions 8783193 32 206).length=1152
  rw [List.length_append, n8783193_c32_prefix206, n8783193_c32_row206]

theorem n8783193_c32_row207 : (rowSolutions 8783193 32 207).length=0 := by decide +kernel
theorem n8783193_c32_prefix208 : (solutionPrefix 8783193 32 208).length=1152 := by
  change (solutionPrefix 8783193 32 207 ++ rowSolutions 8783193 32 207).length=1152
  rw [List.length_append, n8783193_c32_prefix207, n8783193_c32_row207]

theorem n8783193_c32_row208 : (rowSolutions 8783193 32 208).length=0 := by decide +kernel
theorem n8783193_c32_prefix209 : (solutionPrefix 8783193 32 209).length=1152 := by
  change (solutionPrefix 8783193 32 208 ++ rowSolutions 8783193 32 208).length=1152
  rw [List.length_append, n8783193_c32_prefix208, n8783193_c32_row208]

theorem n8783193_c32_row209 : (rowSolutions 8783193 32 209).length=0 := by decide +kernel
theorem n8783193_c32_prefix210 : (solutionPrefix 8783193 32 210).length=1152 := by
  change (solutionPrefix 8783193 32 209 ++ rowSolutions 8783193 32 209).length=1152
  rw [List.length_append, n8783193_c32_prefix209, n8783193_c32_row209]

theorem n8783193_c32_row210 : (rowSolutions 8783193 32 210).length=32 := by decide +kernel
theorem n8783193_c32_prefix211 : (solutionPrefix 8783193 32 211).length=1184 := by
  change (solutionPrefix 8783193 32 210 ++ rowSolutions 8783193 32 210).length=1184
  rw [List.length_append, n8783193_c32_prefix210, n8783193_c32_row210]

theorem n8783193_c32_row211 : (rowSolutions 8783193 32 211).length=0 := by decide +kernel
theorem n8783193_c32_prefix212 : (solutionPrefix 8783193 32 212).length=1184 := by
  change (solutionPrefix 8783193 32 211 ++ rowSolutions 8783193 32 211).length=1184
  rw [List.length_append, n8783193_c32_prefix211, n8783193_c32_row211]

theorem n8783193_c32_row212 : (rowSolutions 8783193 32 212).length=0 := by decide +kernel
theorem n8783193_c32_prefix213 : (solutionPrefix 8783193 32 213).length=1184 := by
  change (solutionPrefix 8783193 32 212 ++ rowSolutions 8783193 32 212).length=1184
  rw [List.length_append, n8783193_c32_prefix212, n8783193_c32_row212]

theorem n8783193_c32_row213 : (rowSolutions 8783193 32 213).length=0 := by decide +kernel
theorem n8783193_c32_prefix214 : (solutionPrefix 8783193 32 214).length=1184 := by
  change (solutionPrefix 8783193 32 213 ++ rowSolutions 8783193 32 213).length=1184
  rw [List.length_append, n8783193_c32_prefix213, n8783193_c32_row213]

theorem n8783193_c32_row214 : (rowSolutions 8783193 32 214).length=16 := by decide +kernel
theorem n8783193_c32_prefix215 : (solutionPrefix 8783193 32 215).length=1200 := by
  change (solutionPrefix 8783193 32 214 ++ rowSolutions 8783193 32 214).length=1200
  rw [List.length_append, n8783193_c32_prefix214, n8783193_c32_row214]

theorem n8783193_c32_row215 : (rowSolutions 8783193 32 215).length=8 := by decide +kernel
theorem n8783193_c32_prefix216 : (solutionPrefix 8783193 32 216).length=1208 := by
  change (solutionPrefix 8783193 32 215 ++ rowSolutions 8783193 32 215).length=1208
  rw [List.length_append, n8783193_c32_prefix215, n8783193_c32_row215]

theorem n8783193_c32_row216 : (rowSolutions 8783193 32 216).length=0 := by decide +kernel
theorem n8783193_c32_prefix217 : (solutionPrefix 8783193 32 217).length=1208 := by
  change (solutionPrefix 8783193 32 216 ++ rowSolutions 8783193 32 216).length=1208
  rw [List.length_append, n8783193_c32_prefix216, n8783193_c32_row216]

theorem n8783193_c32_row217 : (rowSolutions 8783193 32 217).length=0 := by decide +kernel
theorem n8783193_c32_prefix218 : (solutionPrefix 8783193 32 218).length=1208 := by
  change (solutionPrefix 8783193 32 217 ++ rowSolutions 8783193 32 217).length=1208
  rw [List.length_append, n8783193_c32_prefix217, n8783193_c32_row217]

theorem n8783193_c32_row218 : (rowSolutions 8783193 32 218).length=8 := by decide +kernel
theorem n8783193_c32_prefix219 : (solutionPrefix 8783193 32 219).length=1216 := by
  change (solutionPrefix 8783193 32 218 ++ rowSolutions 8783193 32 218).length=1216
  rw [List.length_append, n8783193_c32_prefix218, n8783193_c32_row218]

theorem n8783193_c32_row219 : (rowSolutions 8783193 32 219).length=16 := by decide +kernel
theorem n8783193_c32_prefix220 : (solutionPrefix 8783193 32 220).length=1232 := by
  change (solutionPrefix 8783193 32 219 ++ rowSolutions 8783193 32 219).length=1232
  rw [List.length_append, n8783193_c32_prefix219, n8783193_c32_row219]

theorem n8783193_c32_row220 : (rowSolutions 8783193 32 220).length=16 := by decide +kernel
theorem n8783193_c32_prefix221 : (solutionPrefix 8783193 32 221).length=1248 := by
  change (solutionPrefix 8783193 32 220 ++ rowSolutions 8783193 32 220).length=1248
  rw [List.length_append, n8783193_c32_prefix220, n8783193_c32_row220]

theorem n8783193_c32_row221 : (rowSolutions 8783193 32 221).length=0 := by decide +kernel
theorem n8783193_c32_prefix222 : (solutionPrefix 8783193 32 222).length=1248 := by
  change (solutionPrefix 8783193 32 221 ++ rowSolutions 8783193 32 221).length=1248
  rw [List.length_append, n8783193_c32_prefix221, n8783193_c32_row221]

theorem n8783193_c32_row222 : (rowSolutions 8783193 32 222).length=0 := by decide +kernel
theorem n8783193_c32_prefix223 : (solutionPrefix 8783193 32 223).length=1248 := by
  change (solutionPrefix 8783193 32 222 ++ rowSolutions 8783193 32 222).length=1248
  rw [List.length_append, n8783193_c32_prefix222, n8783193_c32_row222]

theorem n8783193_c32_row223 : (rowSolutions 8783193 32 223).length=0 := by decide +kernel
theorem n8783193_c32_prefix224 : (solutionPrefix 8783193 32 224).length=1248 := by
  change (solutionPrefix 8783193 32 223 ++ rowSolutions 8783193 32 223).length=1248
  rw [List.length_append, n8783193_c32_prefix223, n8783193_c32_row223]

theorem n8783193_c32_row224 : (rowSolutions 8783193 32 224).length=16 := by decide +kernel
theorem n8783193_c32_prefix225 : (solutionPrefix 8783193 32 225).length=1264 := by
  change (solutionPrefix 8783193 32 224 ++ rowSolutions 8783193 32 224).length=1264
  rw [List.length_append, n8783193_c32_prefix224, n8783193_c32_row224]

theorem n8783193_c32_row225 : (rowSolutions 8783193 32 225).length=0 := by decide +kernel
theorem n8783193_c32_prefix226 : (solutionPrefix 8783193 32 226).length=1264 := by
  change (solutionPrefix 8783193 32 225 ++ rowSolutions 8783193 32 225).length=1264
  rw [List.length_append, n8783193_c32_prefix225, n8783193_c32_row225]

theorem n8783193_c32_row226 : (rowSolutions 8783193 32 226).length=0 := by decide +kernel
theorem n8783193_c32_prefix227 : (solutionPrefix 8783193 32 227).length=1264 := by
  change (solutionPrefix 8783193 32 226 ++ rowSolutions 8783193 32 226).length=1264
  rw [List.length_append, n8783193_c32_prefix226, n8783193_c32_row226]

theorem n8783193_c32_row227 : (rowSolutions 8783193 32 227).length=0 := by decide +kernel
theorem n8783193_c32_prefix228 : (solutionPrefix 8783193 32 228).length=1264 := by
  change (solutionPrefix 8783193 32 227 ++ rowSolutions 8783193 32 227).length=1264
  rw [List.length_append, n8783193_c32_prefix227, n8783193_c32_row227]

theorem n8783193_c32_row228 : (rowSolutions 8783193 32 228).length=0 := by decide +kernel
theorem n8783193_c32_prefix229 : (solutionPrefix 8783193 32 229).length=1264 := by
  change (solutionPrefix 8783193 32 228 ++ rowSolutions 8783193 32 228).length=1264
  rw [List.length_append, n8783193_c32_prefix228, n8783193_c32_row228]

theorem n8783193_c32_row229 : (rowSolutions 8783193 32 229).length=8 := by decide +kernel
theorem n8783193_c32_prefix230 : (solutionPrefix 8783193 32 230).length=1272 := by
  change (solutionPrefix 8783193 32 229 ++ rowSolutions 8783193 32 229).length=1272
  rw [List.length_append, n8783193_c32_prefix229, n8783193_c32_row229]

theorem n8783193_c32_row230 : (rowSolutions 8783193 32 230).length=0 := by decide +kernel
theorem n8783193_c32_prefix231 : (solutionPrefix 8783193 32 231).length=1272 := by
  change (solutionPrefix 8783193 32 230 ++ rowSolutions 8783193 32 230).length=1272
  rw [List.length_append, n8783193_c32_prefix230, n8783193_c32_row230]

theorem n8783193_c32_row231 : (rowSolutions 8783193 32 231).length=16 := by decide +kernel
theorem n8783193_c32_prefix232 : (solutionPrefix 8783193 32 232).length=1288 := by
  change (solutionPrefix 8783193 32 231 ++ rowSolutions 8783193 32 231).length=1288
  rw [List.length_append, n8783193_c32_prefix231, n8783193_c32_row231]

theorem n8783193_c32_row232 : (rowSolutions 8783193 32 232).length=16 := by decide +kernel
theorem n8783193_c32_prefix233 : (solutionPrefix 8783193 32 233).length=1304 := by
  change (solutionPrefix 8783193 32 232 ++ rowSolutions 8783193 32 232).length=1304
  rw [List.length_append, n8783193_c32_prefix232, n8783193_c32_row232]

theorem n8783193_c32_row233 : (rowSolutions 8783193 32 233).length=0 := by decide +kernel
theorem n8783193_c32_prefix234 : (solutionPrefix 8783193 32 234).length=1304 := by
  change (solutionPrefix 8783193 32 233 ++ rowSolutions 8783193 32 233).length=1304
  rw [List.length_append, n8783193_c32_prefix233, n8783193_c32_row233]

theorem n8783193_c32_row234 : (rowSolutions 8783193 32 234).length=16 := by decide +kernel
theorem n8783193_c32_prefix235 : (solutionPrefix 8783193 32 235).length=1320 := by
  change (solutionPrefix 8783193 32 234 ++ rowSolutions 8783193 32 234).length=1320
  rw [List.length_append, n8783193_c32_prefix234, n8783193_c32_row234]

theorem n8783193_c32_row235 : (rowSolutions 8783193 32 235).length=16 := by decide +kernel
theorem n8783193_c32_prefix236 : (solutionPrefix 8783193 32 236).length=1336 := by
  change (solutionPrefix 8783193 32 235 ++ rowSolutions 8783193 32 235).length=1336
  rw [List.length_append, n8783193_c32_prefix235, n8783193_c32_row235]

theorem n8783193_c32_row236 : (rowSolutions 8783193 32 236).length=0 := by decide +kernel
theorem n8783193_c32_prefix237 : (solutionPrefix 8783193 32 237).length=1336 := by
  change (solutionPrefix 8783193 32 236 ++ rowSolutions 8783193 32 236).length=1336
  rw [List.length_append, n8783193_c32_prefix236, n8783193_c32_row236]

theorem n8783193_c32_row237 : (rowSolutions 8783193 32 237).length=0 := by decide +kernel
theorem n8783193_c32_prefix238 : (solutionPrefix 8783193 32 238).length=1336 := by
  change (solutionPrefix 8783193 32 237 ++ rowSolutions 8783193 32 237).length=1336
  rw [List.length_append, n8783193_c32_prefix237, n8783193_c32_row237]

theorem n8783193_c32_row238 : (rowSolutions 8783193 32 238).length=0 := by decide +kernel
theorem n8783193_c32_prefix239 : (solutionPrefix 8783193 32 239).length=1336 := by
  change (solutionPrefix 8783193 32 238 ++ rowSolutions 8783193 32 238).length=1336
  rw [List.length_append, n8783193_c32_prefix238, n8783193_c32_row238]

theorem n8783193_c32_row239 : (rowSolutions 8783193 32 239).length=16 := by decide +kernel
theorem n8783193_c32_prefix240 : (solutionPrefix 8783193 32 240).length=1352 := by
  change (solutionPrefix 8783193 32 239 ++ rowSolutions 8783193 32 239).length=1352
  rw [List.length_append, n8783193_c32_prefix239, n8783193_c32_row239]

theorem n8783193_c32_row240 : (rowSolutions 8783193 32 240).length=32 := by decide +kernel
theorem n8783193_c32_prefix241 : (solutionPrefix 8783193 32 241).length=1384 := by
  change (solutionPrefix 8783193 32 240 ++ rowSolutions 8783193 32 240).length=1384
  rw [List.length_append, n8783193_c32_prefix240, n8783193_c32_row240]

theorem n8783193_c32_row241 : (rowSolutions 8783193 32 241).length=16 := by decide +kernel
theorem n8783193_c32_prefix242 : (solutionPrefix 8783193 32 242).length=1400 := by
  change (solutionPrefix 8783193 32 241 ++ rowSolutions 8783193 32 241).length=1400
  rw [List.length_append, n8783193_c32_prefix241, n8783193_c32_row241]

theorem n8783193_c32_row242 : (rowSolutions 8783193 32 242).length=0 := by decide +kernel
theorem n8783193_c32_prefix243 : (solutionPrefix 8783193 32 243).length=1400 := by
  change (solutionPrefix 8783193 32 242 ++ rowSolutions 8783193 32 242).length=1400
  rw [List.length_append, n8783193_c32_prefix242, n8783193_c32_row242]

theorem n8783193_c32_row243 : (rowSolutions 8783193 32 243).length=0 := by decide +kernel
theorem n8783193_c32_prefix244 : (solutionPrefix 8783193 32 244).length=1400 := by
  change (solutionPrefix 8783193 32 243 ++ rowSolutions 8783193 32 243).length=1400
  rw [List.length_append, n8783193_c32_prefix243, n8783193_c32_row243]

theorem n8783193_c32_row244 : (rowSolutions 8783193 32 244).length=0 := by decide +kernel
theorem n8783193_c32_prefix245 : (solutionPrefix 8783193 32 245).length=1400 := by
  change (solutionPrefix 8783193 32 244 ++ rowSolutions 8783193 32 244).length=1400
  rw [List.length_append, n8783193_c32_prefix244, n8783193_c32_row244]

theorem n8783193_c32_row245 : (rowSolutions 8783193 32 245).length=8 := by decide +kernel
theorem n8783193_c32_prefix246 : (solutionPrefix 8783193 32 246).length=1408 := by
  change (solutionPrefix 8783193 32 245 ++ rowSolutions 8783193 32 245).length=1408
  rw [List.length_append, n8783193_c32_prefix245, n8783193_c32_row245]

theorem n8783193_c32_row246 : (rowSolutions 8783193 32 246).length=32 := by decide +kernel
theorem n8783193_c32_prefix247 : (solutionPrefix 8783193 32 247).length=1440 := by
  change (solutionPrefix 8783193 32 246 ++ rowSolutions 8783193 32 246).length=1440
  rw [List.length_append, n8783193_c32_prefix246, n8783193_c32_row246]

theorem n8783193_c32_row247 : (rowSolutions 8783193 32 247).length=0 := by decide +kernel
theorem n8783193_c32_prefix248 : (solutionPrefix 8783193 32 248).length=1440 := by
  change (solutionPrefix 8783193 32 247 ++ rowSolutions 8783193 32 247).length=1440
  rw [List.length_append, n8783193_c32_prefix247, n8783193_c32_row247]

theorem n8783193_c32_row248 : (rowSolutions 8783193 32 248).length=0 := by decide +kernel
theorem n8783193_c32_prefix249 : (solutionPrefix 8783193 32 249).length=1440 := by
  change (solutionPrefix 8783193 32 248 ++ rowSolutions 8783193 32 248).length=1440
  rw [List.length_append, n8783193_c32_prefix248, n8783193_c32_row248]

theorem n8783193_c32_row249 : (rowSolutions 8783193 32 249).length=0 := by decide +kernel
theorem n8783193_c32_prefix250 : (solutionPrefix 8783193 32 250).length=1440 := by
  change (solutionPrefix 8783193 32 249 ++ rowSolutions 8783193 32 249).length=1440
  rw [List.length_append, n8783193_c32_prefix249, n8783193_c32_row249]

theorem n8783193_c32_row250 : (rowSolutions 8783193 32 250).length=8 := by decide +kernel
theorem n8783193_c32_prefix251 : (solutionPrefix 8783193 32 251).length=1448 := by
  change (solutionPrefix 8783193 32 250 ++ rowSolutions 8783193 32 250).length=1448
  rw [List.length_append, n8783193_c32_prefix250, n8783193_c32_row250]

theorem n8783193_c32_row251 : (rowSolutions 8783193 32 251).length=8 := by decide +kernel
theorem n8783193_c32_prefix252 : (solutionPrefix 8783193 32 252).length=1456 := by
  change (solutionPrefix 8783193 32 251 ++ rowSolutions 8783193 32 251).length=1456
  rw [List.length_append, n8783193_c32_prefix251, n8783193_c32_row251]

theorem n8783193_c32_row252 : (rowSolutions 8783193 32 252).length=0 := by decide +kernel
theorem n8783193_c32_prefix253 : (solutionPrefix 8783193 32 253).length=1456 := by
  change (solutionPrefix 8783193 32 252 ++ rowSolutions 8783193 32 252).length=1456
  rw [List.length_append, n8783193_c32_prefix252, n8783193_c32_row252]

theorem n8783193_c32_row253 : (rowSolutions 8783193 32 253).length=0 := by decide +kernel
theorem n8783193_c32_prefix254 : (solutionPrefix 8783193 32 254).length=1456 := by
  change (solutionPrefix 8783193 32 253 ++ rowSolutions 8783193 32 253).length=1456
  rw [List.length_append, n8783193_c32_prefix253, n8783193_c32_row253]

theorem n8783193_c32_row254 : (rowSolutions 8783193 32 254).length=0 := by decide +kernel
theorem n8783193_c32_prefix255 : (solutionPrefix 8783193 32 255).length=1456 := by
  change (solutionPrefix 8783193 32 254 ++ rowSolutions 8783193 32 254).length=1456
  rw [List.length_append, n8783193_c32_prefix254, n8783193_c32_row254]

theorem n8783193_c32_row255 : (rowSolutions 8783193 32 255).length=0 := by decide +kernel
theorem n8783193_c32_prefix256 : (solutionPrefix 8783193 32 256).length=1456 := by
  change (solutionPrefix 8783193 32 255 ++ rowSolutions 8783193 32 255).length=1456
  rw [List.length_append, n8783193_c32_prefix255, n8783193_c32_row255]

theorem n8783193_c32_row256 : (rowSolutions 8783193 32 256).length=8 := by decide +kernel
theorem n8783193_c32_prefix257 : (solutionPrefix 8783193 32 257).length=1464 := by
  change (solutionPrefix 8783193 32 256 ++ rowSolutions 8783193 32 256).length=1464
  rw [List.length_append, n8783193_c32_prefix256, n8783193_c32_row256]

theorem n8783193_c32_row257 : (rowSolutions 8783193 32 257).length=0 := by decide +kernel
theorem n8783193_c32_prefix258 : (solutionPrefix 8783193 32 258).length=1464 := by
  change (solutionPrefix 8783193 32 257 ++ rowSolutions 8783193 32 257).length=1464
  rw [List.length_append, n8783193_c32_prefix257, n8783193_c32_row257]

theorem n8783193_c32_row258 : (rowSolutions 8783193 32 258).length=0 := by decide +kernel
theorem n8783193_c32_prefix259 : (solutionPrefix 8783193 32 259).length=1464 := by
  change (solutionPrefix 8783193 32 258 ++ rowSolutions 8783193 32 258).length=1464
  rw [List.length_append, n8783193_c32_prefix258, n8783193_c32_row258]

theorem n8783193_c32_row259 : (rowSolutions 8783193 32 259).length=0 := by decide +kernel
theorem n8783193_c32_prefix260 : (solutionPrefix 8783193 32 260).length=1464 := by
  change (solutionPrefix 8783193 32 259 ++ rowSolutions 8783193 32 259).length=1464
  rw [List.length_append, n8783193_c32_prefix259, n8783193_c32_row259]

theorem n8783193_c32_row260 : (rowSolutions 8783193 32 260).length=16 := by decide +kernel
theorem n8783193_c32_prefix261 : (solutionPrefix 8783193 32 261).length=1480 := by
  change (solutionPrefix 8783193 32 260 ++ rowSolutions 8783193 32 260).length=1480
  rw [List.length_append, n8783193_c32_prefix260, n8783193_c32_row260]

theorem n8783193_c32_row261 : (rowSolutions 8783193 32 261).length=16 := by decide +kernel
theorem n8783193_c32_prefix262 : (solutionPrefix 8783193 32 262).length=1496 := by
  change (solutionPrefix 8783193 32 261 ++ rowSolutions 8783193 32 261).length=1496
  rw [List.length_append, n8783193_c32_prefix261, n8783193_c32_row261]

theorem n8783193_c32_row262 : (rowSolutions 8783193 32 262).length=0 := by decide +kernel
theorem n8783193_c32_prefix263 : (solutionPrefix 8783193 32 263).length=1496 := by
  change (solutionPrefix 8783193 32 262 ++ rowSolutions 8783193 32 262).length=1496
  rw [List.length_append, n8783193_c32_prefix262, n8783193_c32_row262]

theorem n8783193_c32_row263 : (rowSolutions 8783193 32 263).length=0 := by decide +kernel
theorem n8783193_c32_prefix264 : (solutionPrefix 8783193 32 264).length=1496 := by
  change (solutionPrefix 8783193 32 263 ++ rowSolutions 8783193 32 263).length=1496
  rw [List.length_append, n8783193_c32_prefix263, n8783193_c32_row263]

theorem n8783193_c32_row264 : (rowSolutions 8783193 32 264).length=16 := by decide +kernel
theorem n8783193_c32_prefix265 : (solutionPrefix 8783193 32 265).length=1512 := by
  change (solutionPrefix 8783193 32 264 ++ rowSolutions 8783193 32 264).length=1512
  rw [List.length_append, n8783193_c32_prefix264, n8783193_c32_row264]

theorem n8783193_c32_row265 : (rowSolutions 8783193 32 265).length=8 := by decide +kernel
theorem n8783193_c32_prefix266 : (solutionPrefix 8783193 32 266).length=1520 := by
  change (solutionPrefix 8783193 32 265 ++ rowSolutions 8783193 32 265).length=1520
  rw [List.length_append, n8783193_c32_prefix265, n8783193_c32_row265]

theorem n8783193_c32_row266 : (rowSolutions 8783193 32 266).length=0 := by decide +kernel
theorem n8783193_c32_prefix267 : (solutionPrefix 8783193 32 267).length=1520 := by
  change (solutionPrefix 8783193 32 266 ++ rowSolutions 8783193 32 266).length=1520
  rw [List.length_append, n8783193_c32_prefix266, n8783193_c32_row266]

theorem n8783193_c32_row267 : (rowSolutions 8783193 32 267).length=0 := by decide +kernel
theorem n8783193_c32_prefix268 : (solutionPrefix 8783193 32 268).length=1520 := by
  change (solutionPrefix 8783193 32 267 ++ rowSolutions 8783193 32 267).length=1520
  rw [List.length_append, n8783193_c32_prefix267, n8783193_c32_row267]

theorem n8783193_c32_row268 : (rowSolutions 8783193 32 268).length=0 := by decide +kernel
theorem n8783193_c32_prefix269 : (solutionPrefix 8783193 32 269).length=1520 := by
  change (solutionPrefix 8783193 32 268 ++ rowSolutions 8783193 32 268).length=1520
  rw [List.length_append, n8783193_c32_prefix268, n8783193_c32_row268]

theorem n8783193_c32_row269 : (rowSolutions 8783193 32 269).length=0 := by decide +kernel
theorem n8783193_c32_prefix270 : (solutionPrefix 8783193 32 270).length=1520 := by
  change (solutionPrefix 8783193 32 269 ++ rowSolutions 8783193 32 269).length=1520
  rw [List.length_append, n8783193_c32_prefix269, n8783193_c32_row269]

theorem n8783193_c32_row270 : (rowSolutions 8783193 32 270).length=16 := by decide +kernel
theorem n8783193_c32_prefix271 : (solutionPrefix 8783193 32 271).length=1536 := by
  change (solutionPrefix 8783193 32 270 ++ rowSolutions 8783193 32 270).length=1536
  rw [List.length_append, n8783193_c32_prefix270, n8783193_c32_row270]

theorem n8783193_c32_row271 : (rowSolutions 8783193 32 271).length=32 := by decide +kernel
theorem n8783193_c32_prefix272 : (solutionPrefix 8783193 32 272).length=1568 := by
  change (solutionPrefix 8783193 32 271 ++ rowSolutions 8783193 32 271).length=1568
  rw [List.length_append, n8783193_c32_prefix271, n8783193_c32_row271]

theorem n8783193_c32_row272 : (rowSolutions 8783193 32 272).length=0 := by decide +kernel
theorem n8783193_c32_prefix273 : (solutionPrefix 8783193 32 273).length=1568 := by
  change (solutionPrefix 8783193 32 272 ++ rowSolutions 8783193 32 272).length=1568
  rw [List.length_append, n8783193_c32_prefix272, n8783193_c32_row272]

theorem n8783193_c32_row273 : (rowSolutions 8783193 32 273).length=0 := by decide +kernel
theorem n8783193_c32_prefix274 : (solutionPrefix 8783193 32 274).length=1568 := by
  change (solutionPrefix 8783193 32 273 ++ rowSolutions 8783193 32 273).length=1568
  rw [List.length_append, n8783193_c32_prefix273, n8783193_c32_row273]

theorem n8783193_c32_row274 : (rowSolutions 8783193 32 274).length=0 := by decide +kernel
theorem n8783193_c32_prefix275 : (solutionPrefix 8783193 32 275).length=1568 := by
  change (solutionPrefix 8783193 32 274 ++ rowSolutions 8783193 32 274).length=1568
  rw [List.length_append, n8783193_c32_prefix274, n8783193_c32_row274]

theorem n8783193_c32_row275 : (rowSolutions 8783193 32 275).length=8 := by decide +kernel
theorem n8783193_c32_prefix276 : (solutionPrefix 8783193 32 276).length=1576 := by
  change (solutionPrefix 8783193 32 275 ++ rowSolutions 8783193 32 275).length=1576
  rw [List.length_append, n8783193_c32_prefix275, n8783193_c32_row275]

theorem n8783193_c32_row276 : (rowSolutions 8783193 32 276).length=16 := by decide +kernel
theorem n8783193_c32_prefix277 : (solutionPrefix 8783193 32 277).length=1592 := by
  change (solutionPrefix 8783193 32 276 ++ rowSolutions 8783193 32 276).length=1592
  rw [List.length_append, n8783193_c32_prefix276, n8783193_c32_row276]

theorem n8783193_c32_row277 : (rowSolutions 8783193 32 277).length=0 := by decide +kernel
theorem n8783193_c32_prefix278 : (solutionPrefix 8783193 32 278).length=1592 := by
  change (solutionPrefix 8783193 32 277 ++ rowSolutions 8783193 32 277).length=1592
  rw [List.length_append, n8783193_c32_prefix277, n8783193_c32_row277]

theorem n8783193_c32_row278 : (rowSolutions 8783193 32 278).length=0 := by decide +kernel
theorem n8783193_c32_prefix279 : (solutionPrefix 8783193 32 279).length=1592 := by
  change (solutionPrefix 8783193 32 278 ++ rowSolutions 8783193 32 278).length=1592
  rw [List.length_append, n8783193_c32_prefix278, n8783193_c32_row278]

theorem n8783193_c32_row279 : (rowSolutions 8783193 32 279).length=16 := by decide +kernel
theorem n8783193_c32_prefix280 : (solutionPrefix 8783193 32 280).length=1608 := by
  change (solutionPrefix 8783193 32 279 ++ rowSolutions 8783193 32 279).length=1608
  rw [List.length_append, n8783193_c32_prefix279, n8783193_c32_row279]

theorem n8783193_c32_row280 : (rowSolutions 8783193 32 280).length=16 := by decide +kernel
theorem n8783193_c32_prefix281 : (solutionPrefix 8783193 32 281).length=1624 := by
  change (solutionPrefix 8783193 32 280 ++ rowSolutions 8783193 32 280).length=1624
  rw [List.length_append, n8783193_c32_prefix280, n8783193_c32_row280]

theorem n8783193_c32_row281 : (rowSolutions 8783193 32 281).length=0 := by decide +kernel
theorem n8783193_c32_prefix282 : (solutionPrefix 8783193 32 282).length=1624 := by
  change (solutionPrefix 8783193 32 281 ++ rowSolutions 8783193 32 281).length=1624
  rw [List.length_append, n8783193_c32_prefix281, n8783193_c32_row281]

theorem n8783193_c32_row282 : (rowSolutions 8783193 32 282).length=0 := by decide +kernel
theorem n8783193_c32_prefix283 : (solutionPrefix 8783193 32 283).length=1624 := by
  change (solutionPrefix 8783193 32 282 ++ rowSolutions 8783193 32 282).length=1624
  rw [List.length_append, n8783193_c32_prefix282, n8783193_c32_row282]

theorem n8783193_c32_row283 : (rowSolutions 8783193 32 283).length=0 := by decide +kernel
theorem n8783193_c32_prefix284 : (solutionPrefix 8783193 32 284).length=1624 := by
  change (solutionPrefix 8783193 32 283 ++ rowSolutions 8783193 32 283).length=1624
  rw [List.length_append, n8783193_c32_prefix283, n8783193_c32_row283]

theorem n8783193_c32_row284 : (rowSolutions 8783193 32 284).length=0 := by decide +kernel
theorem n8783193_c32_prefix285 : (solutionPrefix 8783193 32 285).length=1624 := by
  change (solutionPrefix 8783193 32 284 ++ rowSolutions 8783193 32 284).length=1624
  rw [List.length_append, n8783193_c32_prefix284, n8783193_c32_row284]

theorem n8783193_c32_row285 : (rowSolutions 8783193 32 285).length=16 := by decide +kernel
theorem n8783193_c32_prefix286 : (solutionPrefix 8783193 32 286).length=1640 := by
  change (solutionPrefix 8783193 32 285 ++ rowSolutions 8783193 32 285).length=1640
  rw [List.length_append, n8783193_c32_prefix285, n8783193_c32_row285]

theorem n8783193_c32_row286 : (rowSolutions 8783193 32 286).length=16 := by decide +kernel
theorem n8783193_c32_prefix287 : (solutionPrefix 8783193 32 287).length=1656 := by
  change (solutionPrefix 8783193 32 286 ++ rowSolutions 8783193 32 286).length=1656
  rw [List.length_append, n8783193_c32_prefix286, n8783193_c32_row286]

theorem n8783193_c32_row287 : (rowSolutions 8783193 32 287).length=0 := by decide +kernel
theorem n8783193_c32_prefix288 : (solutionPrefix 8783193 32 288).length=1656 := by
  change (solutionPrefix 8783193 32 287 ++ rowSolutions 8783193 32 287).length=1656
  rw [List.length_append, n8783193_c32_prefix287, n8783193_c32_row287]

theorem n8783193_c32_row288 : (rowSolutions 8783193 32 288).length=0 := by decide +kernel
theorem n8783193_c32_prefix289 : (solutionPrefix 8783193 32 289).length=1656 := by
  change (solutionPrefix 8783193 32 288 ++ rowSolutions 8783193 32 288).length=1656
  rw [List.length_append, n8783193_c32_prefix288, n8783193_c32_row288]

theorem n8783193_c32_row289 : (rowSolutions 8783193 32 289).length=8 := by decide +kernel
theorem n8783193_c32_prefix290 : (solutionPrefix 8783193 32 290).length=1664 := by
  change (solutionPrefix 8783193 32 289 ++ rowSolutions 8783193 32 289).length=1664
  rw [List.length_append, n8783193_c32_prefix289, n8783193_c32_row289]

theorem n8783193_c32_row290 : (rowSolutions 8783193 32 290).length=0 := by decide +kernel
theorem n8783193_c32_prefix291 : (solutionPrefix 8783193 32 291).length=1664 := by
  change (solutionPrefix 8783193 32 290 ++ rowSolutions 8783193 32 290).length=1664
  rw [List.length_append, n8783193_c32_prefix290, n8783193_c32_row290]

theorem n8783193_c32_row291 : (rowSolutions 8783193 32 291).length=32 := by decide +kernel
theorem n8783193_c32_prefix292 : (solutionPrefix 8783193 32 292).length=1696 := by
  change (solutionPrefix 8783193 32 291 ++ rowSolutions 8783193 32 291).length=1696
  rw [List.length_append, n8783193_c32_prefix291, n8783193_c32_row291]

theorem n8783193_c32_row292 : (rowSolutions 8783193 32 292).length=0 := by decide +kernel
theorem n8783193_c32_prefix293 : (solutionPrefix 8783193 32 293).length=1696 := by
  change (solutionPrefix 8783193 32 292 ++ rowSolutions 8783193 32 292).length=1696
  rw [List.length_append, n8783193_c32_prefix292, n8783193_c32_row292]

theorem n8783193_c32_row293 : (rowSolutions 8783193 32 293).length=8 := by decide +kernel
theorem n8783193_c32_prefix294 : (solutionPrefix 8783193 32 294).length=1704 := by
  change (solutionPrefix 8783193 32 293 ++ rowSolutions 8783193 32 293).length=1704
  rw [List.length_append, n8783193_c32_prefix293, n8783193_c32_row293]

theorem n8783193_c32_row294 : (rowSolutions 8783193 32 294).length=16 := by decide +kernel
theorem n8783193_c32_prefix295 : (solutionPrefix 8783193 32 295).length=1720 := by
  change (solutionPrefix 8783193 32 294 ++ rowSolutions 8783193 32 294).length=1720
  rw [List.length_append, n8783193_c32_prefix294, n8783193_c32_row294]

theorem n8783193_c32_row295 : (rowSolutions 8783193 32 295).length=8 := by decide +kernel
theorem n8783193_c32_prefix296 : (solutionPrefix 8783193 32 296).length=1728 := by
  change (solutionPrefix 8783193 32 295 ++ rowSolutions 8783193 32 295).length=1728
  rw [List.length_append, n8783193_c32_prefix295, n8783193_c32_row295]

theorem n8783193_c32_row296 : (rowSolutions 8783193 32 296).length=0 := by decide +kernel
theorem n8783193_c32_prefix297 : (solutionPrefix 8783193 32 297).length=1728 := by
  change (solutionPrefix 8783193 32 296 ++ rowSolutions 8783193 32 296).length=1728
  rw [List.length_append, n8783193_c32_prefix296, n8783193_c32_row296]

theorem n8783193_c32_row297 : (rowSolutions 8783193 32 297).length=0 := by decide +kernel
theorem n8783193_c32_prefix298 : (solutionPrefix 8783193 32 298).length=1728 := by
  change (solutionPrefix 8783193 32 297 ++ rowSolutions 8783193 32 297).length=1728
  rw [List.length_append, n8783193_c32_prefix297, n8783193_c32_row297]

theorem n8783193_c32_row298 : (rowSolutions 8783193 32 298).length=0 := by decide +kernel
theorem n8783193_c32_prefix299 : (solutionPrefix 8783193 32 299).length=1728 := by
  change (solutionPrefix 8783193 32 298 ++ rowSolutions 8783193 32 298).length=1728
  rw [List.length_append, n8783193_c32_prefix298, n8783193_c32_row298]

theorem n8783193_c32_row299 : (rowSolutions 8783193 32 299).length=16 := by decide +kernel
theorem n8783193_c32_prefix300 : (solutionPrefix 8783193 32 300).length=1744 := by
  change (solutionPrefix 8783193 32 299 ++ rowSolutions 8783193 32 299).length=1744
  rw [List.length_append, n8783193_c32_prefix299, n8783193_c32_row299]

theorem n8783193_c32_row300 : (rowSolutions 8783193 32 300).length=0 := by decide +kernel
theorem n8783193_c32_prefix301 : (solutionPrefix 8783193 32 301).length=1744 := by
  change (solutionPrefix 8783193 32 300 ++ rowSolutions 8783193 32 300).length=1744
  rw [List.length_append, n8783193_c32_prefix300, n8783193_c32_row300]

theorem n8783193_c32_row301 : (rowSolutions 8783193 32 301).length=8 := by decide +kernel
theorem n8783193_c32_prefix302 : (solutionPrefix 8783193 32 302).length=1752 := by
  change (solutionPrefix 8783193 32 301 ++ rowSolutions 8783193 32 301).length=1752
  rw [List.length_append, n8783193_c32_prefix301, n8783193_c32_row301]

theorem n8783193_c32_row302 : (rowSolutions 8783193 32 302).length=0 := by decide +kernel
theorem n8783193_c32_prefix303 : (solutionPrefix 8783193 32 303).length=1752 := by
  change (solutionPrefix 8783193 32 302 ++ rowSolutions 8783193 32 302).length=1752
  rw [List.length_append, n8783193_c32_prefix302, n8783193_c32_row302]

theorem n8783193_c32_row303 : (rowSolutions 8783193 32 303).length=0 := by decide +kernel
theorem n8783193_c32_prefix304 : (solutionPrefix 8783193 32 304).length=1752 := by
  change (solutionPrefix 8783193 32 303 ++ rowSolutions 8783193 32 303).length=1752
  rw [List.length_append, n8783193_c32_prefix303, n8783193_c32_row303]

theorem n8783193_c32_row304 : (rowSolutions 8783193 32 304).length=0 := by decide +kernel
theorem n8783193_c32_prefix305 : (solutionPrefix 8783193 32 305).length=1752 := by
  change (solutionPrefix 8783193 32 304 ++ rowSolutions 8783193 32 304).length=1752
  rw [List.length_append, n8783193_c32_prefix304, n8783193_c32_row304]

theorem n8783193_c32_row305 : (rowSolutions 8783193 32 305).length=0 := by decide +kernel
theorem n8783193_c32_prefix306 : (solutionPrefix 8783193 32 306).length=1752 := by
  change (solutionPrefix 8783193 32 305 ++ rowSolutions 8783193 32 305).length=1752
  rw [List.length_append, n8783193_c32_prefix305, n8783193_c32_row305]

theorem n8783193_c32_row306 : (rowSolutions 8783193 32 306).length=16 := by decide +kernel
theorem n8783193_c32_prefix307 : (solutionPrefix 8783193 32 307).length=1768 := by
  change (solutionPrefix 8783193 32 306 ++ rowSolutions 8783193 32 306).length=1768
  rw [List.length_append, n8783193_c32_prefix306, n8783193_c32_row306]

theorem n8783193_c32_row307 : (rowSolutions 8783193 32 307).length=0 := by decide +kernel
theorem n8783193_c32_prefix308 : (solutionPrefix 8783193 32 308).length=1768 := by
  change (solutionPrefix 8783193 32 307 ++ rowSolutions 8783193 32 307).length=1768
  rw [List.length_append, n8783193_c32_prefix307, n8783193_c32_row307]

theorem n8783193_c32_row308 : (rowSolutions 8783193 32 308).length=0 := by decide +kernel
theorem n8783193_c32_prefix309 : (solutionPrefix 8783193 32 309).length=1768 := by
  change (solutionPrefix 8783193 32 308 ++ rowSolutions 8783193 32 308).length=1768
  rw [List.length_append, n8783193_c32_prefix308, n8783193_c32_row308]

theorem n8783193_c32_row309 : (rowSolutions 8783193 32 309).length=16 := by decide +kernel
theorem n8783193_c32_prefix310 : (solutionPrefix 8783193 32 310).length=1784 := by
  change (solutionPrefix 8783193 32 309 ++ rowSolutions 8783193 32 309).length=1784
  rw [List.length_append, n8783193_c32_prefix309, n8783193_c32_row309]

theorem n8783193_c32_row310 : (rowSolutions 8783193 32 310).length=16 := by decide +kernel
theorem n8783193_c32_prefix311 : (solutionPrefix 8783193 32 311).length=1800 := by
  change (solutionPrefix 8783193 32 310 ++ rowSolutions 8783193 32 310).length=1800
  rw [List.length_append, n8783193_c32_prefix310, n8783193_c32_row310]

theorem n8783193_c32_row311 : (rowSolutions 8783193 32 311).length=0 := by decide +kernel
theorem n8783193_c32_prefix312 : (solutionPrefix 8783193 32 312).length=1800 := by
  change (solutionPrefix 8783193 32 311 ++ rowSolutions 8783193 32 311).length=1800
  rw [List.length_append, n8783193_c32_prefix311, n8783193_c32_row311]

theorem n8783193_c32_row312 : (rowSolutions 8783193 32 312).length=0 := by decide +kernel
theorem n8783193_c32_prefix313 : (solutionPrefix 8783193 32 313).length=1800 := by
  change (solutionPrefix 8783193 32 312 ++ rowSolutions 8783193 32 312).length=1800
  rw [List.length_append, n8783193_c32_prefix312, n8783193_c32_row312]

theorem n8783193_c32_row313 : (rowSolutions 8783193 32 313).length=0 := by decide +kernel
theorem n8783193_c32_prefix314 : (solutionPrefix 8783193 32 314).length=1800 := by
  change (solutionPrefix 8783193 32 313 ++ rowSolutions 8783193 32 313).length=1800
  rw [List.length_append, n8783193_c32_prefix313, n8783193_c32_row313]

theorem n8783193_c32_row314 : (rowSolutions 8783193 32 314).length=0 := by decide +kernel
theorem n8783193_c32_prefix315 : (solutionPrefix 8783193 32 315).length=1800 := by
  change (solutionPrefix 8783193 32 314 ++ rowSolutions 8783193 32 314).length=1800
  rw [List.length_append, n8783193_c32_prefix314, n8783193_c32_row314]

theorem n8783193_c32_row315 : (rowSolutions 8783193 32 315).length=0 := by decide +kernel
theorem n8783193_c32_prefix316 : (solutionPrefix 8783193 32 316).length=1800 := by
  change (solutionPrefix 8783193 32 315 ++ rowSolutions 8783193 32 315).length=1800
  rw [List.length_append, n8783193_c32_prefix315, n8783193_c32_row315]

theorem n8783193_c32_row316 : (rowSolutions 8783193 32 316).length=16 := by decide +kernel
theorem n8783193_c32_prefix317 : (solutionPrefix 8783193 32 317).length=1816 := by
  change (solutionPrefix 8783193 32 316 ++ rowSolutions 8783193 32 316).length=1816
  rw [List.length_append, n8783193_c32_prefix316, n8783193_c32_row316]

theorem n8783193_c32_row317 : (rowSolutions 8783193 32 317).length=0 := by decide +kernel
theorem n8783193_c32_prefix318 : (solutionPrefix 8783193 32 318).length=1816 := by
  change (solutionPrefix 8783193 32 317 ++ rowSolutions 8783193 32 317).length=1816
  rw [List.length_append, n8783193_c32_prefix317, n8783193_c32_row317]

theorem n8783193_c32_row318 : (rowSolutions 8783193 32 318).length=0 := by decide +kernel
theorem n8783193_c32_prefix319 : (solutionPrefix 8783193 32 319).length=1816 := by
  change (solutionPrefix 8783193 32 318 ++ rowSolutions 8783193 32 318).length=1816
  rw [List.length_append, n8783193_c32_prefix318, n8783193_c32_row318]

theorem n8783193_c32_row319 : (rowSolutions 8783193 32 319).length=32 := by decide +kernel
theorem n8783193_c32_prefix320 : (solutionPrefix 8783193 32 320).length=1848 := by
  change (solutionPrefix 8783193 32 319 ++ rowSolutions 8783193 32 319).length=1848
  rw [List.length_append, n8783193_c32_prefix319, n8783193_c32_row319]

theorem n8783193_c32_row320 : (rowSolutions 8783193 32 320).length=16 := by decide +kernel
theorem n8783193_c32_prefix321 : (solutionPrefix 8783193 32 321).length=1864 := by
  change (solutionPrefix 8783193 32 320 ++ rowSolutions 8783193 32 320).length=1864
  rw [List.length_append, n8783193_c32_prefix320, n8783193_c32_row320]

theorem n8783193_c32_row321 : (rowSolutions 8783193 32 321).length=16 := by decide +kernel
theorem n8783193_c32_prefix322 : (solutionPrefix 8783193 32 322).length=1880 := by
  change (solutionPrefix 8783193 32 321 ++ rowSolutions 8783193 32 321).length=1880
  rw [List.length_append, n8783193_c32_prefix321, n8783193_c32_row321]

theorem n8783193_c32_row322 : (rowSolutions 8783193 32 322).length=0 := by decide +kernel
theorem n8783193_c32_prefix323 : (solutionPrefix 8783193 32 323).length=1880 := by
  change (solutionPrefix 8783193 32 322 ++ rowSolutions 8783193 32 322).length=1880
  rw [List.length_append, n8783193_c32_prefix322, n8783193_c32_row322]

theorem n8783193_c32_row323 : (rowSolutions 8783193 32 323).length=0 := by decide +kernel
theorem n8783193_c32_prefix324 : (solutionPrefix 8783193 32 324).length=1880 := by
  change (solutionPrefix 8783193 32 323 ++ rowSolutions 8783193 32 323).length=1880
  rw [List.length_append, n8783193_c32_prefix323, n8783193_c32_row323]

theorem n8783193_c32_row324 : (rowSolutions 8783193 32 324).length=16 := by decide +kernel
theorem n8783193_c32_prefix325 : (solutionPrefix 8783193 32 325).length=1896 := by
  change (solutionPrefix 8783193 32 324 ++ rowSolutions 8783193 32 324).length=1896
  rw [List.length_append, n8783193_c32_prefix324, n8783193_c32_row324]

theorem n8783193_c32_row325 : (rowSolutions 8783193 32 325).length=0 := by decide +kernel
theorem n8783193_c32_prefix326 : (solutionPrefix 8783193 32 326).length=1896 := by
  change (solutionPrefix 8783193 32 325 ++ rowSolutions 8783193 32 325).length=1896
  rw [List.length_append, n8783193_c32_prefix325, n8783193_c32_row325]

theorem n8783193_c32_row326 : (rowSolutions 8783193 32 326).length=8 := by decide +kernel
theorem n8783193_c32_prefix327 : (solutionPrefix 8783193 32 327).length=1904 := by
  change (solutionPrefix 8783193 32 326 ++ rowSolutions 8783193 32 326).length=1904
  rw [List.length_append, n8783193_c32_prefix326, n8783193_c32_row326]

theorem n8783193_c32_row327 : (rowSolutions 8783193 32 327).length=0 := by decide +kernel
theorem n8783193_c32_prefix328 : (solutionPrefix 8783193 32 328).length=1904 := by
  change (solutionPrefix 8783193 32 327 ++ rowSolutions 8783193 32 327).length=1904
  rw [List.length_append, n8783193_c32_prefix327, n8783193_c32_row327]

theorem n8783193_c32_row328 : (rowSolutions 8783193 32 328).length=0 := by decide +kernel
theorem n8783193_c32_prefix329 : (solutionPrefix 8783193 32 329).length=1904 := by
  change (solutionPrefix 8783193 32 328 ++ rowSolutions 8783193 32 328).length=1904
  rw [List.length_append, n8783193_c32_prefix328, n8783193_c32_row328]

theorem n8783193_c32_row329 : (rowSolutions 8783193 32 329).length=8 := by decide +kernel
theorem n8783193_c32_prefix330 : (solutionPrefix 8783193 32 330).length=1912 := by
  change (solutionPrefix 8783193 32 329 ++ rowSolutions 8783193 32 329).length=1912
  rw [List.length_append, n8783193_c32_prefix329, n8783193_c32_row329]

theorem n8783193_c32_row330 : (rowSolutions 8783193 32 330).length=32 := by decide +kernel
theorem n8783193_c32_prefix331 : (solutionPrefix 8783193 32 331).length=1944 := by
  change (solutionPrefix 8783193 32 330 ++ rowSolutions 8783193 32 330).length=1944
  rw [List.length_append, n8783193_c32_prefix330, n8783193_c32_row330]

theorem n8783193_c32_row331 : (rowSolutions 8783193 32 331).length=0 := by decide +kernel
theorem n8783193_c32_prefix332 : (solutionPrefix 8783193 32 332).length=1944 := by
  change (solutionPrefix 8783193 32 331 ++ rowSolutions 8783193 32 331).length=1944
  rw [List.length_append, n8783193_c32_prefix331, n8783193_c32_row331]

theorem n8783193_c32_row332 : (rowSolutions 8783193 32 332).length=8 := by decide +kernel
theorem n8783193_c32_prefix333 : (solutionPrefix 8783193 32 333).length=1952 := by
  change (solutionPrefix 8783193 32 332 ++ rowSolutions 8783193 32 332).length=1952
  rw [List.length_append, n8783193_c32_prefix332, n8783193_c32_row332]

theorem n8783193_c32_row333 : (rowSolutions 8783193 32 333).length=0 := by decide +kernel
theorem n8783193_c32_prefix334 : (solutionPrefix 8783193 32 334).length=1952 := by
  change (solutionPrefix 8783193 32 333 ++ rowSolutions 8783193 32 333).length=1952
  rw [List.length_append, n8783193_c32_prefix333, n8783193_c32_row333]

theorem n8783193_c32_row334 : (rowSolutions 8783193 32 334).length=16 := by decide +kernel
theorem n8783193_c32_prefix335 : (solutionPrefix 8783193 32 335).length=1968 := by
  change (solutionPrefix 8783193 32 334 ++ rowSolutions 8783193 32 334).length=1968
  rw [List.length_append, n8783193_c32_prefix334, n8783193_c32_row334]

theorem n8783193_c32_row335 : (rowSolutions 8783193 32 335).length=16 := by decide +kernel
theorem n8783193_c32_prefix336 : (solutionPrefix 8783193 32 336).length=1984 := by
  change (solutionPrefix 8783193 32 335 ++ rowSolutions 8783193 32 335).length=1984
  rw [List.length_append, n8783193_c32_prefix335, n8783193_c32_row335]

theorem n8783193_c32_row336 : (rowSolutions 8783193 32 336).length=0 := by decide +kernel
theorem n8783193_c32_prefix337 : (solutionPrefix 8783193 32 337).length=1984 := by
  change (solutionPrefix 8783193 32 336 ++ rowSolutions 8783193 32 336).length=1984
  rw [List.length_append, n8783193_c32_prefix336, n8783193_c32_row336]

theorem n8783193_c32_row337 : (rowSolutions 8783193 32 337).length=0 := by decide +kernel
theorem n8783193_c32_prefix338 : (solutionPrefix 8783193 32 338).length=1984 := by
  change (solutionPrefix 8783193 32 337 ++ rowSolutions 8783193 32 337).length=1984
  rw [List.length_append, n8783193_c32_prefix337, n8783193_c32_row337]

theorem n8783193_c32_row338 : (rowSolutions 8783193 32 338).length=0 := by decide +kernel
theorem n8783193_c32_prefix339 : (solutionPrefix 8783193 32 339).length=1984 := by
  change (solutionPrefix 8783193 32 338 ++ rowSolutions 8783193 32 338).length=1984
  rw [List.length_append, n8783193_c32_prefix338, n8783193_c32_row338]

theorem n8783193_c32_row339 : (rowSolutions 8783193 32 339).length=0 := by decide +kernel
theorem n8783193_c32_prefix340 : (solutionPrefix 8783193 32 340).length=1984 := by
  change (solutionPrefix 8783193 32 339 ++ rowSolutions 8783193 32 339).length=1984
  rw [List.length_append, n8783193_c32_prefix339, n8783193_c32_row339]

theorem n8783193_c32_row340 : (rowSolutions 8783193 32 340).length=8 := by decide +kernel
theorem n8783193_c32_prefix341 : (solutionPrefix 8783193 32 341).length=1992 := by
  change (solutionPrefix 8783193 32 340 ++ rowSolutions 8783193 32 340).length=1992
  rw [List.length_append, n8783193_c32_prefix340, n8783193_c32_row340]

theorem n8783193_c32_row341 : (rowSolutions 8783193 32 341).length=8 := by decide +kernel
theorem n8783193_c32_prefix342 : (solutionPrefix 8783193 32 342).length=2000 := by
  change (solutionPrefix 8783193 32 341 ++ rowSolutions 8783193 32 341).length=2000
  rw [List.length_append, n8783193_c32_prefix341, n8783193_c32_row341]

theorem n8783193_c32_row342 : (rowSolutions 8783193 32 342).length=0 := by decide +kernel
theorem n8783193_c32_prefix343 : (solutionPrefix 8783193 32 343).length=2000 := by
  change (solutionPrefix 8783193 32 342 ++ rowSolutions 8783193 32 342).length=2000
  rw [List.length_append, n8783193_c32_prefix342, n8783193_c32_row342]

theorem n8783193_c32_row343 : (rowSolutions 8783193 32 343).length=0 := by decide +kernel
theorem n8783193_c32_prefix344 : (solutionPrefix 8783193 32 344).length=2000 := by
  change (solutionPrefix 8783193 32 343 ++ rowSolutions 8783193 32 343).length=2000
  rw [List.length_append, n8783193_c32_prefix343, n8783193_c32_row343]

theorem n8783193_c32_row344 : (rowSolutions 8783193 32 344).length=8 := by decide +kernel
theorem n8783193_c32_prefix345 : (solutionPrefix 8783193 32 345).length=2008 := by
  change (solutionPrefix 8783193 32 344 ++ rowSolutions 8783193 32 344).length=2008
  rw [List.length_append, n8783193_c32_prefix344, n8783193_c32_row344]

theorem n8783193_c32_row345 : (rowSolutions 8783193 32 345).length=0 := by decide +kernel
theorem n8783193_c32_prefix346 : (solutionPrefix 8783193 32 346).length=2008 := by
  change (solutionPrefix 8783193 32 345 ++ rowSolutions 8783193 32 345).length=2008
  rw [List.length_append, n8783193_c32_prefix345, n8783193_c32_row345]

theorem n8783193_c32_row346 : (rowSolutions 8783193 32 346).length=0 := by decide +kernel
theorem n8783193_c32_prefix347 : (solutionPrefix 8783193 32 347).length=2008 := by
  change (solutionPrefix 8783193 32 346 ++ rowSolutions 8783193 32 346).length=2008
  rw [List.length_append, n8783193_c32_prefix346, n8783193_c32_row346]

theorem n8783193_c32_row347 : (rowSolutions 8783193 32 347).length=0 := by decide +kernel
theorem n8783193_c32_prefix348 : (solutionPrefix 8783193 32 348).length=2008 := by
  change (solutionPrefix 8783193 32 347 ++ rowSolutions 8783193 32 347).length=2008
  rw [List.length_append, n8783193_c32_prefix347, n8783193_c32_row347]

theorem n8783193_c32_row348 : (rowSolutions 8783193 32 348).length=0 := by decide +kernel
theorem n8783193_c32_prefix349 : (solutionPrefix 8783193 32 349).length=2008 := by
  change (solutionPrefix 8783193 32 348 ++ rowSolutions 8783193 32 348).length=2008
  rw [List.length_append, n8783193_c32_prefix348, n8783193_c32_row348]

theorem n8783193_c32_row349 : (rowSolutions 8783193 32 349).length=0 := by decide +kernel
theorem n8783193_c32_prefix350 : (solutionPrefix 8783193 32 350).length=2008 := by
  change (solutionPrefix 8783193 32 349 ++ rowSolutions 8783193 32 349).length=2008
  rw [List.length_append, n8783193_c32_prefix349, n8783193_c32_row349]

theorem n8783193_c32_row350 : (rowSolutions 8783193 32 350).length=32 := by decide +kernel
theorem n8783193_c32_prefix351 : (solutionPrefix 8783193 32 351).length=2040 := by
  change (solutionPrefix 8783193 32 350 ++ rowSolutions 8783193 32 350).length=2040
  rw [List.length_append, n8783193_c32_prefix350, n8783193_c32_row350]

theorem n8783193_c32_row351 : (rowSolutions 8783193 32 351).length=16 := by decide +kernel
theorem n8783193_c32_prefix352 : (solutionPrefix 8783193 32 352).length=2056 := by
  change (solutionPrefix 8783193 32 351 ++ rowSolutions 8783193 32 351).length=2056
  rw [List.length_append, n8783193_c32_prefix351, n8783193_c32_row351]

theorem n8783193_c32_row352 : (rowSolutions 8783193 32 352).length=0 := by decide +kernel
theorem n8783193_c32_prefix353 : (solutionPrefix 8783193 32 353).length=2056 := by
  change (solutionPrefix 8783193 32 352 ++ rowSolutions 8783193 32 352).length=2056
  rw [List.length_append, n8783193_c32_prefix352, n8783193_c32_row352]

theorem n8783193_c32_row353 : (rowSolutions 8783193 32 353).length=0 := by decide +kernel
theorem n8783193_c32_prefix354 : (solutionPrefix 8783193 32 354).length=2056 := by
  change (solutionPrefix 8783193 32 353 ++ rowSolutions 8783193 32 353).length=2056
  rw [List.length_append, n8783193_c32_prefix353, n8783193_c32_row353]

theorem n8783193_c32_row354 : (rowSolutions 8783193 32 354).length=0 := by decide +kernel
theorem n8783193_c32_prefix355 : (solutionPrefix 8783193 32 355).length=2056 := by
  change (solutionPrefix 8783193 32 354 ++ rowSolutions 8783193 32 354).length=2056
  rw [List.length_append, n8783193_c32_prefix354, n8783193_c32_row354]

theorem n8783193_c32_row355 : (rowSolutions 8783193 32 355).length=0 := by decide +kernel
theorem n8783193_c32_prefix356 : (solutionPrefix 8783193 32 356).length=2056 := by
  change (solutionPrefix 8783193 32 355 ++ rowSolutions 8783193 32 355).length=2056
  rw [List.length_append, n8783193_c32_prefix355, n8783193_c32_row355]

theorem n8783193_c32_row356 : (rowSolutions 8783193 32 356).length=8 := by decide +kernel
theorem n8783193_c32_prefix357 : (solutionPrefix 8783193 32 357).length=2064 := by
  change (solutionPrefix 8783193 32 356 ++ rowSolutions 8783193 32 356).length=2064
  rw [List.length_append, n8783193_c32_prefix356, n8783193_c32_row356]

theorem n8783193_c32_row357 : (rowSolutions 8783193 32 357).length=16 := by decide +kernel
theorem n8783193_c32_prefix358 : (solutionPrefix 8783193 32 358).length=2080 := by
  change (solutionPrefix 8783193 32 357 ++ rowSolutions 8783193 32 357).length=2080
  rw [List.length_append, n8783193_c32_prefix357, n8783193_c32_row357]

theorem n8783193_c32_row358 : (rowSolutions 8783193 32 358).length=0 := by decide +kernel
theorem n8783193_c32_prefix359 : (solutionPrefix 8783193 32 359).length=2080 := by
  change (solutionPrefix 8783193 32 358 ++ rowSolutions 8783193 32 358).length=2080
  rw [List.length_append, n8783193_c32_prefix358, n8783193_c32_row358]

theorem n8783193_c32_row359 : (rowSolutions 8783193 32 359).length=0 := by decide +kernel
theorem n8783193_c32_prefix360 : (solutionPrefix 8783193 32 360).length=2080 := by
  change (solutionPrefix 8783193 32 359 ++ rowSolutions 8783193 32 359).length=2080
  rw [List.length_append, n8783193_c32_prefix359, n8783193_c32_row359]

theorem n8783193_c32_row360 : (rowSolutions 8783193 32 360).length=32 := by decide +kernel
theorem n8783193_c32_prefix361 : (solutionPrefix 8783193 32 361).length=2112 := by
  change (solutionPrefix 8783193 32 360 ++ rowSolutions 8783193 32 360).length=2112
  rw [List.length_append, n8783193_c32_prefix360, n8783193_c32_row360]

theorem n8783193_c32_row361 : (rowSolutions 8783193 32 361).length=8 := by decide +kernel
theorem n8783193_c32_prefix362 : (solutionPrefix 8783193 32 362).length=2120 := by
  change (solutionPrefix 8783193 32 361 ++ rowSolutions 8783193 32 361).length=2120
  rw [List.length_append, n8783193_c32_prefix361, n8783193_c32_row361]

theorem n8783193_c32_row362 : (rowSolutions 8783193 32 362).length=0 := by decide +kernel
theorem n8783193_c32_prefix363 : (solutionPrefix 8783193 32 363).length=2120 := by
  change (solutionPrefix 8783193 32 362 ++ rowSolutions 8783193 32 362).length=2120
  rw [List.length_append, n8783193_c32_prefix362, n8783193_c32_row362]

theorem n8783193_c32_row363 : (rowSolutions 8783193 32 363).length=0 := by decide +kernel
theorem n8783193_c32_prefix364 : (solutionPrefix 8783193 32 364).length=2120 := by
  change (solutionPrefix 8783193 32 363 ++ rowSolutions 8783193 32 363).length=2120
  rw [List.length_append, n8783193_c32_prefix363, n8783193_c32_row363]

theorem n8783193_c32_row364 : (rowSolutions 8783193 32 364).length=8 := by decide +kernel
theorem n8783193_c32_prefix365 : (solutionPrefix 8783193 32 365).length=2128 := by
  change (solutionPrefix 8783193 32 364 ++ rowSolutions 8783193 32 364).length=2128
  rw [List.length_append, n8783193_c32_prefix364, n8783193_c32_row364]

theorem n8783193_c32_row365 : (rowSolutions 8783193 32 365).length=8 := by decide +kernel
theorem n8783193_c32_prefix366 : (solutionPrefix 8783193 32 366).length=2136 := by
  change (solutionPrefix 8783193 32 365 ++ rowSolutions 8783193 32 365).length=2136
  rw [List.length_append, n8783193_c32_prefix365, n8783193_c32_row365]

theorem n8783193_c32_row366 : (rowSolutions 8783193 32 366).length=0 := by decide +kernel
theorem n8783193_c32_prefix367 : (solutionPrefix 8783193 32 367).length=2136 := by
  change (solutionPrefix 8783193 32 366 ++ rowSolutions 8783193 32 366).length=2136
  rw [List.length_append, n8783193_c32_prefix366, n8783193_c32_row366]

theorem n8783193_c32_row367 : (rowSolutions 8783193 32 367).length=0 := by decide +kernel
theorem n8783193_c32_prefix368 : (solutionPrefix 8783193 32 368).length=2136 := by
  change (solutionPrefix 8783193 32 367 ++ rowSolutions 8783193 32 367).length=2136
  rw [List.length_append, n8783193_c32_prefix367, n8783193_c32_row367]

theorem n8783193_c32_row368 : (rowSolutions 8783193 32 368).length=0 := by decide +kernel
theorem n8783193_c32_prefix369 : (solutionPrefix 8783193 32 369).length=2136 := by
  change (solutionPrefix 8783193 32 368 ++ rowSolutions 8783193 32 368).length=2136
  rw [List.length_append, n8783193_c32_prefix368, n8783193_c32_row368]

theorem n8783193_c32_row369 : (rowSolutions 8783193 32 369).length=0 := by decide +kernel
theorem n8783193_c32_prefix370 : (solutionPrefix 8783193 32 370).length=2136 := by
  change (solutionPrefix 8783193 32 369 ++ rowSolutions 8783193 32 369).length=2136
  rw [List.length_append, n8783193_c32_prefix369, n8783193_c32_row369]

theorem n8783193_c32_row370 : (rowSolutions 8783193 32 370).length=8 := by decide +kernel
theorem n8783193_c32_prefix371 : (solutionPrefix 8783193 32 371).length=2144 := by
  change (solutionPrefix 8783193 32 370 ++ rowSolutions 8783193 32 370).length=2144
  rw [List.length_append, n8783193_c32_prefix370, n8783193_c32_row370]

theorem n8783193_c32_row371 : (rowSolutions 8783193 32 371).length=0 := by decide +kernel
theorem n8783193_c32_prefix372 : (solutionPrefix 8783193 32 372).length=2144 := by
  change (solutionPrefix 8783193 32 371 ++ rowSolutions 8783193 32 371).length=2144
  rw [List.length_append, n8783193_c32_prefix371, n8783193_c32_row371]

theorem n8783193_c32_row372 : (rowSolutions 8783193 32 372).length=0 := by decide +kernel
theorem n8783193_c32_prefix373 : (solutionPrefix 8783193 32 373).length=2144 := by
  change (solutionPrefix 8783193 32 372 ++ rowSolutions 8783193 32 372).length=2144
  rw [List.length_append, n8783193_c32_prefix372, n8783193_c32_row372]

theorem n8783193_c32_row373 : (rowSolutions 8783193 32 373).length=0 := by decide +kernel
theorem n8783193_c32_prefix374 : (solutionPrefix 8783193 32 374).length=2144 := by
  change (solutionPrefix 8783193 32 373 ++ rowSolutions 8783193 32 373).length=2144
  rw [List.length_append, n8783193_c32_prefix373, n8783193_c32_row373]

theorem n8783193_c32_row374 : (rowSolutions 8783193 32 374).length=8 := by decide +kernel
theorem n8783193_c32_prefix375 : (solutionPrefix 8783193 32 375).length=2152 := by
  change (solutionPrefix 8783193 32 374 ++ rowSolutions 8783193 32 374).length=2152
  rw [List.length_append, n8783193_c32_prefix374, n8783193_c32_row374]

theorem n8783193_c32_row375 : (rowSolutions 8783193 32 375).length=0 := by decide +kernel
theorem n8783193_c32_prefix376 : (solutionPrefix 8783193 32 376).length=2152 := by
  change (solutionPrefix 8783193 32 375 ++ rowSolutions 8783193 32 375).length=2152
  rw [List.length_append, n8783193_c32_prefix375, n8783193_c32_row375]

theorem n8783193_c32_row376 : (rowSolutions 8783193 32 376).length=0 := by decide +kernel
theorem n8783193_c32_prefix377 : (solutionPrefix 8783193 32 377).length=2152 := by
  change (solutionPrefix 8783193 32 376 ++ rowSolutions 8783193 32 376).length=2152
  rw [List.length_append, n8783193_c32_prefix376, n8783193_c32_row376]

theorem n8783193_c32_row377 : (rowSolutions 8783193 32 377).length=0 := by decide +kernel
theorem n8783193_c32_prefix378 : (solutionPrefix 8783193 32 378).length=2152 := by
  change (solutionPrefix 8783193 32 377 ++ rowSolutions 8783193 32 377).length=2152
  rw [List.length_append, n8783193_c32_prefix377, n8783193_c32_row377]

theorem n8783193_c32_row378 : (rowSolutions 8783193 32 378).length=0 := by decide +kernel
theorem n8783193_c32_prefix379 : (solutionPrefix 8783193 32 379).length=2152 := by
  change (solutionPrefix 8783193 32 378 ++ rowSolutions 8783193 32 378).length=2152
  rw [List.length_append, n8783193_c32_prefix378, n8783193_c32_row378]

theorem n8783193_c32_row379 : (rowSolutions 8783193 32 379).length=8 := by decide +kernel
theorem n8783193_c32_prefix380 : (solutionPrefix 8783193 32 380).length=2160 := by
  change (solutionPrefix 8783193 32 379 ++ rowSolutions 8783193 32 379).length=2160
  rw [List.length_append, n8783193_c32_prefix379, n8783193_c32_row379]

theorem n8783193_c32_row380 : (rowSolutions 8783193 32 380).length=16 := by decide +kernel
theorem n8783193_c32_prefix381 : (solutionPrefix 8783193 32 381).length=2176 := by
  change (solutionPrefix 8783193 32 380 ++ rowSolutions 8783193 32 380).length=2176
  rw [List.length_append, n8783193_c32_prefix380, n8783193_c32_row380]

theorem n8783193_c32_row381 : (rowSolutions 8783193 32 381).length=0 := by decide +kernel
theorem n8783193_c32_prefix382 : (solutionPrefix 8783193 32 382).length=2176 := by
  change (solutionPrefix 8783193 32 381 ++ rowSolutions 8783193 32 381).length=2176
  rw [List.length_append, n8783193_c32_prefix381, n8783193_c32_row381]

theorem n8783193_c32_row382 : (rowSolutions 8783193 32 382).length=0 := by decide +kernel
theorem n8783193_c32_prefix383 : (solutionPrefix 8783193 32 383).length=2176 := by
  change (solutionPrefix 8783193 32 382 ++ rowSolutions 8783193 32 382).length=2176
  rw [List.length_append, n8783193_c32_prefix382, n8783193_c32_row382]

theorem n8783193_c32_row383 : (rowSolutions 8783193 32 383).length=0 := by decide +kernel
theorem n8783193_c32_prefix384 : (solutionPrefix 8783193 32 384).length=2176 := by
  change (solutionPrefix 8783193 32 383 ++ rowSolutions 8783193 32 383).length=2176
  rw [List.length_append, n8783193_c32_prefix383, n8783193_c32_row383]

theorem n8783193_c32_row384 : (rowSolutions 8783193 32 384).length=0 := by decide +kernel
theorem n8783193_c32_prefix385 : (solutionPrefix 8783193 32 385).length=2176 := by
  change (solutionPrefix 8783193 32 384 ++ rowSolutions 8783193 32 384).length=2176
  rw [List.length_append, n8783193_c32_prefix384, n8783193_c32_row384]

theorem n8783193_c32_row385 : (rowSolutions 8783193 32 385).length=0 := by decide +kernel
theorem n8783193_c32_prefix386 : (solutionPrefix 8783193 32 386).length=2176 := by
  change (solutionPrefix 8783193 32 385 ++ rowSolutions 8783193 32 385).length=2176
  rw [List.length_append, n8783193_c32_prefix385, n8783193_c32_row385]

theorem n8783193_c32_row386 : (rowSolutions 8783193 32 386).length=0 := by decide +kernel
theorem n8783193_c32_prefix387 : (solutionPrefix 8783193 32 387).length=2176 := by
  change (solutionPrefix 8783193 32 386 ++ rowSolutions 8783193 32 386).length=2176
  rw [List.length_append, n8783193_c32_prefix386, n8783193_c32_row386]

theorem n8783193_c32_row387 : (rowSolutions 8783193 32 387).length=0 := by decide +kernel
theorem n8783193_c32_prefix388 : (solutionPrefix 8783193 32 388).length=2176 := by
  change (solutionPrefix 8783193 32 387 ++ rowSolutions 8783193 32 387).length=2176
  rw [List.length_append, n8783193_c32_prefix387, n8783193_c32_row387]

theorem n8783193_c32_row388 : (rowSolutions 8783193 32 388).length=0 := by decide +kernel
theorem n8783193_c32_prefix389 : (solutionPrefix 8783193 32 389).length=2176 := by
  change (solutionPrefix 8783193 32 388 ++ rowSolutions 8783193 32 388).length=2176
  rw [List.length_append, n8783193_c32_prefix388, n8783193_c32_row388]

theorem n8783193_c32_row389 : (rowSolutions 8783193 32 389).length=0 := by decide +kernel
theorem n8783193_c32_prefix390 : (solutionPrefix 8783193 32 390).length=2176 := by
  change (solutionPrefix 8783193 32 389 ++ rowSolutions 8783193 32 389).length=2176
  rw [List.length_append, n8783193_c32_prefix389, n8783193_c32_row389]

theorem n8783193_c32_row390 : (rowSolutions 8783193 32 390).length=0 := by decide +kernel
theorem n8783193_c32_prefix391 : (solutionPrefix 8783193 32 391).length=2176 := by
  change (solutionPrefix 8783193 32 390 ++ rowSolutions 8783193 32 390).length=2176
  rw [List.length_append, n8783193_c32_prefix390, n8783193_c32_row390]

theorem n8783193_c32_row391 : (rowSolutions 8783193 32 391).length=0 := by decide +kernel
theorem n8783193_c32_prefix392 : (solutionPrefix 8783193 32 392).length=2176 := by
  change (solutionPrefix 8783193 32 391 ++ rowSolutions 8783193 32 391).length=2176
  rw [List.length_append, n8783193_c32_prefix391, n8783193_c32_row391]

theorem n8783193_c32_row392 : (rowSolutions 8783193 32 392).length=0 := by decide +kernel
theorem n8783193_c32_prefix393 : (solutionPrefix 8783193 32 393).length=2176 := by
  change (solutionPrefix 8783193 32 392 ++ rowSolutions 8783193 32 392).length=2176
  rw [List.length_append, n8783193_c32_prefix392, n8783193_c32_row392]

theorem n8783193_c32_row393 : (rowSolutions 8783193 32 393).length=32 := by decide +kernel
theorem n8783193_c32_prefix394 : (solutionPrefix 8783193 32 394).length=2208 := by
  change (solutionPrefix 8783193 32 393 ++ rowSolutions 8783193 32 393).length=2208
  rw [List.length_append, n8783193_c32_prefix393, n8783193_c32_row393]

theorem n8783193_c32_row394 : (rowSolutions 8783193 32 394).length=8 := by decide +kernel
theorem n8783193_c32_prefix395 : (solutionPrefix 8783193 32 395).length=2216 := by
  change (solutionPrefix 8783193 32 394 ++ rowSolutions 8783193 32 394).length=2216
  rw [List.length_append, n8783193_c32_prefix394, n8783193_c32_row394]

theorem n8783193_c32_row395 : (rowSolutions 8783193 32 395).length=8 := by decide +kernel
theorem n8783193_c32_prefix396 : (solutionPrefix 8783193 32 396).length=2224 := by
  change (solutionPrefix 8783193 32 395 ++ rowSolutions 8783193 32 395).length=2224
  rw [List.length_append, n8783193_c32_prefix395, n8783193_c32_row395]

theorem n8783193_c32_row396 : (rowSolutions 8783193 32 396).length=0 := by decide +kernel
theorem n8783193_c32_prefix397 : (solutionPrefix 8783193 32 397).length=2224 := by
  change (solutionPrefix 8783193 32 396 ++ rowSolutions 8783193 32 396).length=2224
  rw [List.length_append, n8783193_c32_prefix396, n8783193_c32_row396]

theorem n8783193_c32_row397 : (rowSolutions 8783193 32 397).length=0 := by decide +kernel
theorem n8783193_c32_prefix398 : (solutionPrefix 8783193 32 398).length=2224 := by
  change (solutionPrefix 8783193 32 397 ++ rowSolutions 8783193 32 397).length=2224
  rw [List.length_append, n8783193_c32_prefix397, n8783193_c32_row397]

theorem n8783193_c32_row398 : (rowSolutions 8783193 32 398).length=0 := by decide +kernel
theorem n8783193_c32_prefix399 : (solutionPrefix 8783193 32 399).length=2224 := by
  change (solutionPrefix 8783193 32 398 ++ rowSolutions 8783193 32 398).length=2224
  rw [List.length_append, n8783193_c32_prefix398, n8783193_c32_row398]

theorem n8783193_c32_row399 : (rowSolutions 8783193 32 399).length=32 := by decide +kernel
theorem n8783193_c32_prefix400 : (solutionPrefix 8783193 32 400).length=2256 := by
  change (solutionPrefix 8783193 32 399 ++ rowSolutions 8783193 32 399).length=2256
  rw [List.length_append, n8783193_c32_prefix399, n8783193_c32_row399]

theorem n8783193_c32_row400 : (rowSolutions 8783193 32 400).length=0 := by decide +kernel
theorem n8783193_c32_prefix401 : (solutionPrefix 8783193 32 401).length=2256 := by
  change (solutionPrefix 8783193 32 400 ++ rowSolutions 8783193 32 400).length=2256
  rw [List.length_append, n8783193_c32_prefix400, n8783193_c32_row400]

theorem n8783193_c32_row401 : (rowSolutions 8783193 32 401).length=16 := by decide +kernel
theorem n8783193_c32_prefix402 : (solutionPrefix 8783193 32 402).length=2272 := by
  change (solutionPrefix 8783193 32 401 ++ rowSolutions 8783193 32 401).length=2272
  rw [List.length_append, n8783193_c32_prefix401, n8783193_c32_row401]

theorem n8783193_c32_row402 : (rowSolutions 8783193 32 402).length=0 := by decide +kernel
theorem n8783193_c32_prefix403 : (solutionPrefix 8783193 32 403).length=2272 := by
  change (solutionPrefix 8783193 32 402 ++ rowSolutions 8783193 32 402).length=2272
  rw [List.length_append, n8783193_c32_prefix402, n8783193_c32_row402]

theorem n8783193_c32_row403 : (rowSolutions 8783193 32 403).length=0 := by decide +kernel
theorem n8783193_c32_prefix404 : (solutionPrefix 8783193 32 404).length=2272 := by
  change (solutionPrefix 8783193 32 403 ++ rowSolutions 8783193 32 403).length=2272
  rw [List.length_append, n8783193_c32_prefix403, n8783193_c32_row403]

theorem n8783193_c32_row404 : (rowSolutions 8783193 32 404).length=0 := by decide +kernel
theorem n8783193_c32_prefix405 : (solutionPrefix 8783193 32 405).length=2272 := by
  change (solutionPrefix 8783193 32 404 ++ rowSolutions 8783193 32 404).length=2272
  rw [List.length_append, n8783193_c32_prefix404, n8783193_c32_row404]

theorem n8783193_c32_row405 : (rowSolutions 8783193 32 405).length=16 := by decide +kernel
theorem n8783193_c32_prefix406 : (solutionPrefix 8783193 32 406).length=2288 := by
  change (solutionPrefix 8783193 32 405 ++ rowSolutions 8783193 32 405).length=2288
  rw [List.length_append, n8783193_c32_prefix405, n8783193_c32_row405]

theorem n8783193_c32_row406 : (rowSolutions 8783193 32 406).length=8 := by decide +kernel
theorem n8783193_c32_prefix407 : (solutionPrefix 8783193 32 407).length=2296 := by
  change (solutionPrefix 8783193 32 406 ++ rowSolutions 8783193 32 406).length=2296
  rw [List.length_append, n8783193_c32_prefix406, n8783193_c32_row406]

theorem n8783193_c32_row407 : (rowSolutions 8783193 32 407).length=8 := by decide +kernel
theorem n8783193_c32_prefix408 : (solutionPrefix 8783193 32 408).length=2304 := by
  change (solutionPrefix 8783193 32 407 ++ rowSolutions 8783193 32 407).length=2304
  rw [List.length_append, n8783193_c32_prefix407, n8783193_c32_row407]

theorem n8783193_c32_row408 : (rowSolutions 8783193 32 408).length=0 := by decide +kernel
theorem n8783193_c32_prefix409 : (solutionPrefix 8783193 32 409).length=2304 := by
  change (solutionPrefix 8783193 32 408 ++ rowSolutions 8783193 32 408).length=2304
  rw [List.length_append, n8783193_c32_prefix408, n8783193_c32_row408]

theorem n8783193_c32_row409 : (rowSolutions 8783193 32 409).length=0 := by decide +kernel
theorem n8783193_c32_prefix410 : (solutionPrefix 8783193 32 410).length=2304 := by
  change (solutionPrefix 8783193 32 409 ++ rowSolutions 8783193 32 409).length=2304
  rw [List.length_append, n8783193_c32_prefix409, n8783193_c32_row409]

theorem n8783193_c32_row410 : (rowSolutions 8783193 32 410).length=0 := by decide +kernel
theorem n8783193_c32_prefix411 : (solutionPrefix 8783193 32 411).length=2304 := by
  change (solutionPrefix 8783193 32 410 ++ rowSolutions 8783193 32 410).length=2304
  rw [List.length_append, n8783193_c32_prefix410, n8783193_c32_row410]

theorem n8783193_c32_row411 : (rowSolutions 8783193 32 411).length=16 := by decide +kernel
theorem n8783193_c32_prefix412 : (solutionPrefix 8783193 32 412).length=2320 := by
  change (solutionPrefix 8783193 32 411 ++ rowSolutions 8783193 32 411).length=2320
  rw [List.length_append, n8783193_c32_prefix411, n8783193_c32_row411]

theorem n8783193_c32_row412 : (rowSolutions 8783193 32 412).length=0 := by decide +kernel
theorem n8783193_c32_prefix413 : (solutionPrefix 8783193 32 413).length=2320 := by
  change (solutionPrefix 8783193 32 412 ++ rowSolutions 8783193 32 412).length=2320
  rw [List.length_append, n8783193_c32_prefix412, n8783193_c32_row412]

theorem n8783193_c32_row413 : (rowSolutions 8783193 32 413).length=0 := by decide +kernel
theorem n8783193_c32_prefix414 : (solutionPrefix 8783193 32 414).length=2320 := by
  change (solutionPrefix 8783193 32 413 ++ rowSolutions 8783193 32 413).length=2320
  rw [List.length_append, n8783193_c32_prefix413, n8783193_c32_row413]

theorem n8783193_c32_row414 : (rowSolutions 8783193 32 414).length=16 := by decide +kernel
theorem n8783193_c32_prefix415 : (solutionPrefix 8783193 32 415).length=2336 := by
  change (solutionPrefix 8783193 32 414 ++ rowSolutions 8783193 32 414).length=2336
  rw [List.length_append, n8783193_c32_prefix414, n8783193_c32_row414]

theorem n8783193_c32_row415 : (rowSolutions 8783193 32 415).length=8 := by decide +kernel
theorem n8783193_c32_prefix416 : (solutionPrefix 8783193 32 416).length=2344 := by
  change (solutionPrefix 8783193 32 415 ++ rowSolutions 8783193 32 415).length=2344
  rw [List.length_append, n8783193_c32_prefix415, n8783193_c32_row415]

theorem n8783193_c32_row416 : (rowSolutions 8783193 32 416).length=8 := by decide +kernel
theorem n8783193_c32_prefix417 : (solutionPrefix 8783193 32 417).length=2352 := by
  change (solutionPrefix 8783193 32 416 ++ rowSolutions 8783193 32 416).length=2352
  rw [List.length_append, n8783193_c32_prefix416, n8783193_c32_row416]

theorem n8783193_c32_row417 : (rowSolutions 8783193 32 417).length=0 := by decide +kernel
theorem n8783193_c32_prefix418 : (solutionPrefix 8783193 32 418).length=2352 := by
  change (solutionPrefix 8783193 32 417 ++ rowSolutions 8783193 32 417).length=2352
  rw [List.length_append, n8783193_c32_prefix417, n8783193_c32_row417]

theorem n8783193_c32_row418 : (rowSolutions 8783193 32 418).length=8 := by decide +kernel
theorem n8783193_c32_prefix419 : (solutionPrefix 8783193 32 419).length=2360 := by
  change (solutionPrefix 8783193 32 418 ++ rowSolutions 8783193 32 418).length=2360
  rw [List.length_append, n8783193_c32_prefix418, n8783193_c32_row418]

theorem n8783193_c32_row419 : (rowSolutions 8783193 32 419).length=16 := by decide +kernel
theorem n8783193_c32_prefix420 : (solutionPrefix 8783193 32 420).length=2376 := by
  change (solutionPrefix 8783193 32 419 ++ rowSolutions 8783193 32 419).length=2376
  rw [List.length_append, n8783193_c32_prefix419, n8783193_c32_row419]

theorem n8783193_c32_row420 : (rowSolutions 8783193 32 420).length=0 := by decide +kernel
theorem n8783193_c32_prefix421 : (solutionPrefix 8783193 32 421).length=2376 := by
  change (solutionPrefix 8783193 32 420 ++ rowSolutions 8783193 32 420).length=2376
  rw [List.length_append, n8783193_c32_prefix420, n8783193_c32_row420]

theorem n8783193_c32_row421 : (rowSolutions 8783193 32 421).length=8 := by decide +kernel
theorem n8783193_c32_prefix422 : (solutionPrefix 8783193 32 422).length=2384 := by
  change (solutionPrefix 8783193 32 421 ++ rowSolutions 8783193 32 421).length=2384
  rw [List.length_append, n8783193_c32_prefix421, n8783193_c32_row421]

theorem n8783193_c32_row422 : (rowSolutions 8783193 32 422).length=0 := by decide +kernel
theorem n8783193_c32_prefix423 : (solutionPrefix 8783193 32 423).length=2384 := by
  change (solutionPrefix 8783193 32 422 ++ rowSolutions 8783193 32 422).length=2384
  rw [List.length_append, n8783193_c32_prefix422, n8783193_c32_row422]

theorem n8783193_c32_row423 : (rowSolutions 8783193 32 423).length=0 := by decide +kernel
theorem n8783193_c32_prefix424 : (solutionPrefix 8783193 32 424).length=2384 := by
  change (solutionPrefix 8783193 32 423 ++ rowSolutions 8783193 32 423).length=2384
  rw [List.length_append, n8783193_c32_prefix423, n8783193_c32_row423]

theorem n8783193_c32_row424 : (rowSolutions 8783193 32 424).length=0 := by decide +kernel
theorem n8783193_c32_prefix425 : (solutionPrefix 8783193 32 425).length=2384 := by
  change (solutionPrefix 8783193 32 424 ++ rowSolutions 8783193 32 424).length=2384
  rw [List.length_append, n8783193_c32_prefix424, n8783193_c32_row424]

theorem n8783193_c32_row425 : (rowSolutions 8783193 32 425).length=0 := by decide +kernel
theorem n8783193_c32_prefix426 : (solutionPrefix 8783193 32 426).length=2384 := by
  change (solutionPrefix 8783193 32 425 ++ rowSolutions 8783193 32 425).length=2384
  rw [List.length_append, n8783193_c32_prefix425, n8783193_c32_row425]

theorem n8783193_c32_row426 : (rowSolutions 8783193 32 426).length=16 := by decide +kernel
theorem n8783193_c32_prefix427 : (solutionPrefix 8783193 32 427).length=2400 := by
  change (solutionPrefix 8783193 32 426 ++ rowSolutions 8783193 32 426).length=2400
  rw [List.length_append, n8783193_c32_prefix426, n8783193_c32_row426]

theorem n8783193_c32_row427 : (rowSolutions 8783193 32 427).length=0 := by decide +kernel
theorem n8783193_c32_prefix428 : (solutionPrefix 8783193 32 428).length=2400 := by
  change (solutionPrefix 8783193 32 427 ++ rowSolutions 8783193 32 427).length=2400
  rw [List.length_append, n8783193_c32_prefix427, n8783193_c32_row427]

theorem n8783193_c32_row428 : (rowSolutions 8783193 32 428).length=0 := by decide +kernel
theorem n8783193_c32_prefix429 : (solutionPrefix 8783193 32 429).length=2400 := by
  change (solutionPrefix 8783193 32 428 ++ rowSolutions 8783193 32 428).length=2400
  rw [List.length_append, n8783193_c32_prefix428, n8783193_c32_row428]

theorem n8783193_c32_row429 : (rowSolutions 8783193 32 429).length=0 := by decide +kernel
theorem n8783193_c32_prefix430 : (solutionPrefix 8783193 32 430).length=2400 := by
  change (solutionPrefix 8783193 32 429 ++ rowSolutions 8783193 32 429).length=2400
  rw [List.length_append, n8783193_c32_prefix429, n8783193_c32_row429]

theorem n8783193_c32_row430 : (rowSolutions 8783193 32 430).length=0 := by decide +kernel
theorem n8783193_c32_prefix431 : (solutionPrefix 8783193 32 431).length=2400 := by
  change (solutionPrefix 8783193 32 430 ++ rowSolutions 8783193 32 430).length=2400
  rw [List.length_append, n8783193_c32_prefix430, n8783193_c32_row430]

theorem n8783193_c32_row431 : (rowSolutions 8783193 32 431).length=8 := by decide +kernel
theorem n8783193_c32_prefix432 : (solutionPrefix 8783193 32 432).length=2408 := by
  change (solutionPrefix 8783193 32 431 ++ rowSolutions 8783193 32 431).length=2408
  rw [List.length_append, n8783193_c32_prefix431, n8783193_c32_row431]

theorem n8783193_c32_row432 : (rowSolutions 8783193 32 432).length=16 := by decide +kernel
theorem n8783193_c32_prefix433 : (solutionPrefix 8783193 32 433).length=2424 := by
  change (solutionPrefix 8783193 32 432 ++ rowSolutions 8783193 32 432).length=2424
  rw [List.length_append, n8783193_c32_prefix432, n8783193_c32_row432]

theorem n8783193_c32_row433 : (rowSolutions 8783193 32 433).length=0 := by decide +kernel
theorem n8783193_c32_prefix434 : (solutionPrefix 8783193 32 434).length=2424 := by
  change (solutionPrefix 8783193 32 433 ++ rowSolutions 8783193 32 433).length=2424
  rw [List.length_append, n8783193_c32_prefix433, n8783193_c32_row433]

theorem n8783193_c32_row434 : (rowSolutions 8783193 32 434).length=8 := by decide +kernel
theorem n8783193_c32_prefix435 : (solutionPrefix 8783193 32 435).length=2432 := by
  change (solutionPrefix 8783193 32 434 ++ rowSolutions 8783193 32 434).length=2432
  rw [List.length_append, n8783193_c32_prefix434, n8783193_c32_row434]

theorem n8783193_c32_row435 : (rowSolutions 8783193 32 435).length=16 := by decide +kernel
theorem n8783193_c32_prefix436 : (solutionPrefix 8783193 32 436).length=2448 := by
  change (solutionPrefix 8783193 32 435 ++ rowSolutions 8783193 32 435).length=2448
  rw [List.length_append, n8783193_c32_prefix435, n8783193_c32_row435]

theorem n8783193_c32_row436 : (rowSolutions 8783193 32 436).length=8 := by decide +kernel
theorem n8783193_c32_prefix437 : (solutionPrefix 8783193 32 437).length=2456 := by
  change (solutionPrefix 8783193 32 436 ++ rowSolutions 8783193 32 436).length=2456
  rw [List.length_append, n8783193_c32_prefix436, n8783193_c32_row436]

theorem n8783193_c32_row437 : (rowSolutions 8783193 32 437).length=0 := by decide +kernel
theorem n8783193_c32_prefix438 : (solutionPrefix 8783193 32 438).length=2456 := by
  change (solutionPrefix 8783193 32 437 ++ rowSolutions 8783193 32 437).length=2456
  rw [List.length_append, n8783193_c32_prefix437, n8783193_c32_row437]

theorem n8783193_c32_row438 : (rowSolutions 8783193 32 438).length=0 := by decide +kernel
theorem n8783193_c32_prefix439 : (solutionPrefix 8783193 32 439).length=2456 := by
  change (solutionPrefix 8783193 32 438 ++ rowSolutions 8783193 32 438).length=2456
  rw [List.length_append, n8783193_c32_prefix438, n8783193_c32_row438]

theorem n8783193_c32_row439 : (rowSolutions 8783193 32 439).length=0 := by decide +kernel
theorem n8783193_c32_prefix440 : (solutionPrefix 8783193 32 440).length=2456 := by
  change (solutionPrefix 8783193 32 439 ++ rowSolutions 8783193 32 439).length=2456
  rw [List.length_append, n8783193_c32_prefix439, n8783193_c32_row439]

theorem n8783193_c32_row440 : (rowSolutions 8783193 32 440).length=8 := by decide +kernel
theorem n8783193_c32_prefix441 : (solutionPrefix 8783193 32 441).length=2464 := by
  change (solutionPrefix 8783193 32 440 ++ rowSolutions 8783193 32 440).length=2464
  rw [List.length_append, n8783193_c32_prefix440, n8783193_c32_row440]

theorem n8783193_c32_row441 : (rowSolutions 8783193 32 441).length=0 := by decide +kernel
theorem n8783193_c32_prefix442 : (solutionPrefix 8783193 32 442).length=2464 := by
  change (solutionPrefix 8783193 32 441 ++ rowSolutions 8783193 32 441).length=2464
  rw [List.length_append, n8783193_c32_prefix441, n8783193_c32_row441]

theorem n8783193_c32_row442 : (rowSolutions 8783193 32 442).length=0 := by decide +kernel
theorem n8783193_c32_prefix443 : (solutionPrefix 8783193 32 443).length=2464 := by
  change (solutionPrefix 8783193 32 442 ++ rowSolutions 8783193 32 442).length=2464
  rw [List.length_append, n8783193_c32_prefix442, n8783193_c32_row442]

theorem n8783193_c32_row443 : (rowSolutions 8783193 32 443).length=8 := by decide +kernel
theorem n8783193_c32_prefix444 : (solutionPrefix 8783193 32 444).length=2472 := by
  change (solutionPrefix 8783193 32 443 ++ rowSolutions 8783193 32 443).length=2472
  rw [List.length_append, n8783193_c32_prefix443, n8783193_c32_row443]

theorem n8783193_c32_row444 : (rowSolutions 8783193 32 444).length=16 := by decide +kernel
theorem n8783193_c32_prefix445 : (solutionPrefix 8783193 32 445).length=2488 := by
  change (solutionPrefix 8783193 32 444 ++ rowSolutions 8783193 32 444).length=2488
  rw [List.length_append, n8783193_c32_prefix444, n8783193_c32_row444]

theorem n8783193_c32_row445 : (rowSolutions 8783193 32 445).length=0 := by decide +kernel
theorem n8783193_c32_prefix446 : (solutionPrefix 8783193 32 446).length=2488 := by
  change (solutionPrefix 8783193 32 445 ++ rowSolutions 8783193 32 445).length=2488
  rw [List.length_append, n8783193_c32_prefix445, n8783193_c32_row445]

theorem n8783193_c32_row446 : (rowSolutions 8783193 32 446).length=0 := by decide +kernel
theorem n8783193_c32_prefix447 : (solutionPrefix 8783193 32 447).length=2488 := by
  change (solutionPrefix 8783193 32 446 ++ rowSolutions 8783193 32 446).length=2488
  rw [List.length_append, n8783193_c32_prefix446, n8783193_c32_row446]

theorem n8783193_c32_row447 : (rowSolutions 8783193 32 447).length=0 := by decide +kernel
theorem n8783193_c32_prefix448 : (solutionPrefix 8783193 32 448).length=2488 := by
  change (solutionPrefix 8783193 32 447 ++ rowSolutions 8783193 32 447).length=2488
  rw [List.length_append, n8783193_c32_prefix447, n8783193_c32_row447]

theorem n8783193_c32_row448 : (rowSolutions 8783193 32 448).length=0 := by decide +kernel
theorem n8783193_c32_prefix449 : (solutionPrefix 8783193 32 449).length=2488 := by
  change (solutionPrefix 8783193 32 448 ++ rowSolutions 8783193 32 448).length=2488
  rw [List.length_append, n8783193_c32_prefix448, n8783193_c32_row448]

theorem n8783193_c32_row449 : (rowSolutions 8783193 32 449).length=0 := by decide +kernel
theorem n8783193_c32_prefix450 : (solutionPrefix 8783193 32 450).length=2488 := by
  change (solutionPrefix 8783193 32 449 ++ rowSolutions 8783193 32 449).length=2488
  rw [List.length_append, n8783193_c32_prefix449, n8783193_c32_row449]

theorem n8783193_c32_row450 : (rowSolutions 8783193 32 450).length=32 := by decide +kernel
theorem n8783193_c32_prefix451 : (solutionPrefix 8783193 32 451).length=2520 := by
  change (solutionPrefix 8783193 32 450 ++ rowSolutions 8783193 32 450).length=2520
  rw [List.length_append, n8783193_c32_prefix450, n8783193_c32_row450]

theorem n8783193_c32_row451 : (rowSolutions 8783193 32 451).length=8 := by decide +kernel
theorem n8783193_c32_prefix452 : (solutionPrefix 8783193 32 452).length=2528 := by
  change (solutionPrefix 8783193 32 451 ++ rowSolutions 8783193 32 451).length=2528
  rw [List.length_append, n8783193_c32_prefix451, n8783193_c32_row451]

theorem n8783193_c32_row452 : (rowSolutions 8783193 32 452).length=0 := by decide +kernel
theorem n8783193_c32_prefix453 : (solutionPrefix 8783193 32 453).length=2528 := by
  change (solutionPrefix 8783193 32 452 ++ rowSolutions 8783193 32 452).length=2528
  rw [List.length_append, n8783193_c32_prefix452, n8783193_c32_row452]

theorem n8783193_c32_row453 : (rowSolutions 8783193 32 453).length=0 := by decide +kernel
theorem n8783193_c32_prefix454 : (solutionPrefix 8783193 32 454).length=2528 := by
  change (solutionPrefix 8783193 32 453 ++ rowSolutions 8783193 32 453).length=2528
  rw [List.length_append, n8783193_c32_prefix453, n8783193_c32_row453]

theorem n8783193_c32_row454 : (rowSolutions 8783193 32 454).length=0 := by decide +kernel
theorem n8783193_c32_prefix455 : (solutionPrefix 8783193 32 455).length=2528 := by
  change (solutionPrefix 8783193 32 454 ++ rowSolutions 8783193 32 454).length=2528
  rw [List.length_append, n8783193_c32_prefix454, n8783193_c32_row454]

theorem n8783193_c32_row455 : (rowSolutions 8783193 32 455).length=8 := by decide +kernel
theorem n8783193_c32_prefix456 : (solutionPrefix 8783193 32 456).length=2536 := by
  change (solutionPrefix 8783193 32 455 ++ rowSolutions 8783193 32 455).length=2536
  rw [List.length_append, n8783193_c32_prefix455, n8783193_c32_row455]

theorem n8783193_c32_row456 : (rowSolutions 8783193 32 456).length=0 := by decide +kernel
theorem n8783193_c32_prefix457 : (solutionPrefix 8783193 32 457).length=2536 := by
  change (solutionPrefix 8783193 32 456 ++ rowSolutions 8783193 32 456).length=2536
  rw [List.length_append, n8783193_c32_prefix456, n8783193_c32_row456]

theorem n8783193_c32_row457 : (rowSolutions 8783193 32 457).length=0 := by decide +kernel
theorem n8783193_c32_prefix458 : (solutionPrefix 8783193 32 458).length=2536 := by
  change (solutionPrefix 8783193 32 457 ++ rowSolutions 8783193 32 457).length=2536
  rw [List.length_append, n8783193_c32_prefix457, n8783193_c32_row457]

theorem n8783193_c32_row458 : (rowSolutions 8783193 32 458).length=0 := by decide +kernel
theorem n8783193_c32_prefix459 : (solutionPrefix 8783193 32 459).length=2536 := by
  change (solutionPrefix 8783193 32 458 ++ rowSolutions 8783193 32 458).length=2536
  rw [List.length_append, n8783193_c32_prefix458, n8783193_c32_row458]

theorem n8783193_c32_row459 : (rowSolutions 8783193 32 459).length=0 := by decide +kernel
theorem n8783193_c32_prefix460 : (solutionPrefix 8783193 32 460).length=2536 := by
  change (solutionPrefix 8783193 32 459 ++ rowSolutions 8783193 32 459).length=2536
  rw [List.length_append, n8783193_c32_prefix459, n8783193_c32_row459]

theorem n8783193_c32_row460 : (rowSolutions 8783193 32 460).length=0 := by decide +kernel
theorem n8783193_c32_prefix461 : (solutionPrefix 8783193 32 461).length=2536 := by
  change (solutionPrefix 8783193 32 460 ++ rowSolutions 8783193 32 460).length=2536
  rw [List.length_append, n8783193_c32_prefix460, n8783193_c32_row460]

theorem n8783193_c32_row461 : (rowSolutions 8783193 32 461).length=8 := by decide +kernel
theorem n8783193_c32_prefix462 : (solutionPrefix 8783193 32 462).length=2544 := by
  change (solutionPrefix 8783193 32 461 ++ rowSolutions 8783193 32 461).length=2544
  rw [List.length_append, n8783193_c32_prefix461, n8783193_c32_row461]

theorem n8783193_c32_row462 : (rowSolutions 8783193 32 462).length=0 := by decide +kernel
theorem n8783193_c32_prefix463 : (solutionPrefix 8783193 32 463).length=2544 := by
  change (solutionPrefix 8783193 32 462 ++ rowSolutions 8783193 32 462).length=2544
  rw [List.length_append, n8783193_c32_prefix462, n8783193_c32_row462]

theorem n8783193_c32_row463 : (rowSolutions 8783193 32 463).length=0 := by decide +kernel
theorem n8783193_c32_prefix464 : (solutionPrefix 8783193 32 464).length=2544 := by
  change (solutionPrefix 8783193 32 463 ++ rowSolutions 8783193 32 463).length=2544
  rw [List.length_append, n8783193_c32_prefix463, n8783193_c32_row463]

theorem n8783193_c32_row464 : (rowSolutions 8783193 32 464).length=0 := by decide +kernel
theorem n8783193_c32_prefix465 : (solutionPrefix 8783193 32 465).length=2544 := by
  change (solutionPrefix 8783193 32 464 ++ rowSolutions 8783193 32 464).length=2544
  rw [List.length_append, n8783193_c32_prefix464, n8783193_c32_row464]

theorem n8783193_c32_row465 : (rowSolutions 8783193 32 465).length=0 := by decide +kernel
theorem n8783193_c32_prefix466 : (solutionPrefix 8783193 32 466).length=2544 := by
  change (solutionPrefix 8783193 32 465 ++ rowSolutions 8783193 32 465).length=2544
  rw [List.length_append, n8783193_c32_prefix465, n8783193_c32_row465]

theorem n8783193_c32_row466 : (rowSolutions 8783193 32 466).length=0 := by decide +kernel
theorem n8783193_c32_prefix467 : (solutionPrefix 8783193 32 467).length=2544 := by
  change (solutionPrefix 8783193 32 466 ++ rowSolutions 8783193 32 466).length=2544
  rw [List.length_append, n8783193_c32_prefix466, n8783193_c32_row466]

theorem n8783193_c32_row467 : (rowSolutions 8783193 32 467).length=0 := by decide +kernel
theorem n8783193_c32_prefix468 : (solutionPrefix 8783193 32 468).length=2544 := by
  change (solutionPrefix 8783193 32 467 ++ rowSolutions 8783193 32 467).length=2544
  rw [List.length_append, n8783193_c32_prefix467, n8783193_c32_row467]

theorem n8783193_c32_row468 : (rowSolutions 8783193 32 468).length=32 := by decide +kernel
theorem n8783193_c32_prefix469 : (solutionPrefix 8783193 32 469).length=2576 := by
  change (solutionPrefix 8783193 32 468 ++ rowSolutions 8783193 32 468).length=2576
  rw [List.length_append, n8783193_c32_prefix468, n8783193_c32_row468]

theorem n8783193_c32_row469 : (rowSolutions 8783193 32 469).length=8 := by decide +kernel
theorem n8783193_c32_prefix470 : (solutionPrefix 8783193 32 470).length=2584 := by
  change (solutionPrefix 8783193 32 469 ++ rowSolutions 8783193 32 469).length=2584
  rw [List.length_append, n8783193_c32_prefix469, n8783193_c32_row469]

theorem n8783193_c32_row470 : (rowSolutions 8783193 32 470).length=0 := by decide +kernel
theorem n8783193_c32_prefix471 : (solutionPrefix 8783193 32 471).length=2584 := by
  change (solutionPrefix 8783193 32 470 ++ rowSolutions 8783193 32 470).length=2584
  rw [List.length_append, n8783193_c32_prefix470, n8783193_c32_row470]

theorem n8783193_c32_row471 : (rowSolutions 8783193 32 471).length=0 := by decide +kernel
theorem n8783193_c32_prefix472 : (solutionPrefix 8783193 32 472).length=2584 := by
  change (solutionPrefix 8783193 32 471 ++ rowSolutions 8783193 32 471).length=2584
  rw [List.length_append, n8783193_c32_prefix471, n8783193_c32_row471]

theorem n8783193_c32_row472 : (rowSolutions 8783193 32 472).length=0 := by decide +kernel
theorem n8783193_c32_prefix473 : (solutionPrefix 8783193 32 473).length=2584 := by
  change (solutionPrefix 8783193 32 472 ++ rowSolutions 8783193 32 472).length=2584
  rw [List.length_append, n8783193_c32_prefix472, n8783193_c32_row472]

theorem n8783193_c32_row473 : (rowSolutions 8783193 32 473).length=0 := by decide +kernel
theorem n8783193_c32_prefix474 : (solutionPrefix 8783193 32 474).length=2584 := by
  change (solutionPrefix 8783193 32 473 ++ rowSolutions 8783193 32 473).length=2584
  rw [List.length_append, n8783193_c32_prefix473, n8783193_c32_row473]

theorem n8783193_c32_row474 : (rowSolutions 8783193 32 474).length=0 := by decide +kernel
theorem n8783193_c32_prefix475 : (solutionPrefix 8783193 32 475).length=2584 := by
  change (solutionPrefix 8783193 32 474 ++ rowSolutions 8783193 32 474).length=2584
  rw [List.length_append, n8783193_c32_prefix474, n8783193_c32_row474]

theorem n8783193_c32_row475 : (rowSolutions 8783193 32 475).length=0 := by decide +kernel
theorem n8783193_c32_prefix476 : (solutionPrefix 8783193 32 476).length=2584 := by
  change (solutionPrefix 8783193 32 475 ++ rowSolutions 8783193 32 475).length=2584
  rw [List.length_append, n8783193_c32_prefix475, n8783193_c32_row475]

theorem n8783193_c32_row476 : (rowSolutions 8783193 32 476).length=32 := by decide +kernel
theorem n8783193_c32_prefix477 : (solutionPrefix 8783193 32 477).length=2616 := by
  change (solutionPrefix 8783193 32 476 ++ rowSolutions 8783193 32 476).length=2616
  rw [List.length_append, n8783193_c32_prefix476, n8783193_c32_row476]

theorem n8783193_c32_row477 : (rowSolutions 8783193 32 477).length=0 := by decide +kernel
theorem n8783193_c32_prefix478 : (solutionPrefix 8783193 32 478).length=2616 := by
  change (solutionPrefix 8783193 32 477 ++ rowSolutions 8783193 32 477).length=2616
  rw [List.length_append, n8783193_c32_prefix477, n8783193_c32_row477]

theorem n8783193_c32_row478 : (rowSolutions 8783193 32 478).length=0 := by decide +kernel
theorem n8783193_c32_prefix479 : (solutionPrefix 8783193 32 479).length=2616 := by
  change (solutionPrefix 8783193 32 478 ++ rowSolutions 8783193 32 478).length=2616
  rw [List.length_append, n8783193_c32_prefix478, n8783193_c32_row478]

theorem n8783193_c32_row479 : (rowSolutions 8783193 32 479).length=8 := by decide +kernel
theorem n8783193_c32_prefix480 : (solutionPrefix 8783193 32 480).length=2624 := by
  change (solutionPrefix 8783193 32 479 ++ rowSolutions 8783193 32 479).length=2624
  rw [List.length_append, n8783193_c32_prefix479, n8783193_c32_row479]

theorem n8783193_c32_row480 : (rowSolutions 8783193 32 480).length=16 := by decide +kernel
theorem n8783193_c32_prefix481 : (solutionPrefix 8783193 32 481).length=2640 := by
  change (solutionPrefix 8783193 32 480 ++ rowSolutions 8783193 32 480).length=2640
  rw [List.length_append, n8783193_c32_prefix480, n8783193_c32_row480]

theorem n8783193_c32_row481 : (rowSolutions 8783193 32 481).length=8 := by decide +kernel
theorem n8783193_c32_prefix482 : (solutionPrefix 8783193 32 482).length=2648 := by
  change (solutionPrefix 8783193 32 481 ++ rowSolutions 8783193 32 481).length=2648
  rw [List.length_append, n8783193_c32_prefix481, n8783193_c32_row481]

theorem n8783193_c32_row482 : (rowSolutions 8783193 32 482).length=16 := by decide +kernel
theorem n8783193_c32_prefix483 : (solutionPrefix 8783193 32 483).length=2664 := by
  change (solutionPrefix 8783193 32 482 ++ rowSolutions 8783193 32 482).length=2664
  rw [List.length_append, n8783193_c32_prefix482, n8783193_c32_row482]

theorem n8783193_c32_row483 : (rowSolutions 8783193 32 483).length=0 := by decide +kernel
theorem n8783193_c32_prefix484 : (solutionPrefix 8783193 32 484).length=2664 := by
  change (solutionPrefix 8783193 32 483 ++ rowSolutions 8783193 32 483).length=2664
  rw [List.length_append, n8783193_c32_prefix483, n8783193_c32_row483]

theorem n8783193_c32_row484 : (rowSolutions 8783193 32 484).length=0 := by decide +kernel
theorem n8783193_c32_prefix485 : (solutionPrefix 8783193 32 485).length=2664 := by
  change (solutionPrefix 8783193 32 484 ++ rowSolutions 8783193 32 484).length=2664
  rw [List.length_append, n8783193_c32_prefix484, n8783193_c32_row484]

theorem n8783193_c32_row485 : (rowSolutions 8783193 32 485).length=8 := by decide +kernel
theorem n8783193_c32_prefix486 : (solutionPrefix 8783193 32 486).length=2672 := by
  change (solutionPrefix 8783193 32 485 ++ rowSolutions 8783193 32 485).length=2672
  rw [List.length_append, n8783193_c32_prefix485, n8783193_c32_row485]

theorem n8783193_c32_row486 : (rowSolutions 8783193 32 486).length=0 := by decide +kernel
theorem n8783193_c32_prefix487 : (solutionPrefix 8783193 32 487).length=2672 := by
  change (solutionPrefix 8783193 32 486 ++ rowSolutions 8783193 32 486).length=2672
  rw [List.length_append, n8783193_c32_prefix486, n8783193_c32_row486]

theorem n8783193_c32_row487 : (rowSolutions 8783193 32 487).length=0 := by decide +kernel
theorem n8783193_c32_prefix488 : (solutionPrefix 8783193 32 488).length=2672 := by
  change (solutionPrefix 8783193 32 487 ++ rowSolutions 8783193 32 487).length=2672
  rw [List.length_append, n8783193_c32_prefix487, n8783193_c32_row487]

theorem n8783193_c32_row488 : (rowSolutions 8783193 32 488).length=0 := by decide +kernel
theorem n8783193_c32_prefix489 : (solutionPrefix 8783193 32 489).length=2672 := by
  change (solutionPrefix 8783193 32 488 ++ rowSolutions 8783193 32 488).length=2672
  rw [List.length_append, n8783193_c32_prefix488, n8783193_c32_row488]

theorem n8783193_c32_row489 : (rowSolutions 8783193 32 489).length=32 := by decide +kernel
theorem n8783193_c32_prefix490 : (solutionPrefix 8783193 32 490).length=2704 := by
  change (solutionPrefix 8783193 32 489 ++ rowSolutions 8783193 32 489).length=2704
  rw [List.length_append, n8783193_c32_prefix489, n8783193_c32_row489]

theorem n8783193_c32_row490 : (rowSolutions 8783193 32 490).length=16 := by decide +kernel
theorem n8783193_c32_prefix491 : (solutionPrefix 8783193 32 491).length=2720 := by
  change (solutionPrefix 8783193 32 490 ++ rowSolutions 8783193 32 490).length=2720
  rw [List.length_append, n8783193_c32_prefix490, n8783193_c32_row490]

theorem n8783193_c32_row491 : (rowSolutions 8783193 32 491).length=0 := by decide +kernel
theorem n8783193_c32_prefix492 : (solutionPrefix 8783193 32 492).length=2720 := by
  change (solutionPrefix 8783193 32 491 ++ rowSolutions 8783193 32 491).length=2720
  rw [List.length_append, n8783193_c32_prefix491, n8783193_c32_row491]

theorem n8783193_c32_row492 : (rowSolutions 8783193 32 492).length=0 := by decide +kernel
theorem n8783193_c32_prefix493 : (solutionPrefix 8783193 32 493).length=2720 := by
  change (solutionPrefix 8783193 32 492 ++ rowSolutions 8783193 32 492).length=2720
  rw [List.length_append, n8783193_c32_prefix492, n8783193_c32_row492]

theorem n8783193_c32_row493 : (rowSolutions 8783193 32 493).length=8 := by decide +kernel
theorem n8783193_c32_prefix494 : (solutionPrefix 8783193 32 494).length=2728 := by
  change (solutionPrefix 8783193 32 493 ++ rowSolutions 8783193 32 493).length=2728
  rw [List.length_append, n8783193_c32_prefix493, n8783193_c32_row493]

theorem n8783193_c32_row494 : (rowSolutions 8783193 32 494).length=8 := by decide +kernel
theorem n8783193_c32_prefix495 : (solutionPrefix 8783193 32 495).length=2736 := by
  change (solutionPrefix 8783193 32 494 ++ rowSolutions 8783193 32 494).length=2736
  rw [List.length_append, n8783193_c32_prefix494, n8783193_c32_row494]

theorem n8783193_c32_row495 : (rowSolutions 8783193 32 495).length=0 := by decide +kernel
theorem n8783193_c32_prefix496 : (solutionPrefix 8783193 32 496).length=2736 := by
  change (solutionPrefix 8783193 32 495 ++ rowSolutions 8783193 32 495).length=2736
  rw [List.length_append, n8783193_c32_prefix495, n8783193_c32_row495]

theorem n8783193_c32_row496 : (rowSolutions 8783193 32 496).length=0 := by decide +kernel
theorem n8783193_c32_prefix497 : (solutionPrefix 8783193 32 497).length=2736 := by
  change (solutionPrefix 8783193 32 496 ++ rowSolutions 8783193 32 496).length=2736
  rw [List.length_append, n8783193_c32_prefix496, n8783193_c32_row496]

theorem n8783193_c32_row497 : (rowSolutions 8783193 32 497).length=0 := by decide +kernel
theorem n8783193_c32_prefix498 : (solutionPrefix 8783193 32 498).length=2736 := by
  change (solutionPrefix 8783193 32 497 ++ rowSolutions 8783193 32 497).length=2736
  rw [List.length_append, n8783193_c32_prefix497, n8783193_c32_row497]

theorem n8783193_c32_row498 : (rowSolutions 8783193 32 498).length=0 := by decide +kernel
theorem n8783193_c32_prefix499 : (solutionPrefix 8783193 32 499).length=2736 := by
  change (solutionPrefix 8783193 32 498 ++ rowSolutions 8783193 32 498).length=2736
  rw [List.length_append, n8783193_c32_prefix498, n8783193_c32_row498]

theorem n8783193_c32_row499 : (rowSolutions 8783193 32 499).length=0 := by decide +kernel
theorem n8783193_c32_prefix500 : (solutionPrefix 8783193 32 500).length=2736 := by
  change (solutionPrefix 8783193 32 499 ++ rowSolutions 8783193 32 499).length=2736
  rw [List.length_append, n8783193_c32_prefix499, n8783193_c32_row499]

theorem n8783193_c32_row500 : (rowSolutions 8783193 32 500).length=8 := by decide +kernel
theorem n8783193_c32_prefix501 : (solutionPrefix 8783193 32 501).length=2744 := by
  change (solutionPrefix 8783193 32 500 ++ rowSolutions 8783193 32 500).length=2744
  rw [List.length_append, n8783193_c32_prefix500, n8783193_c32_row500]

theorem n8783193_c32_row501 : (rowSolutions 8783193 32 501).length=0 := by decide +kernel
theorem n8783193_c32_prefix502 : (solutionPrefix 8783193 32 502).length=2744 := by
  change (solutionPrefix 8783193 32 501 ++ rowSolutions 8783193 32 501).length=2744
  rw [List.length_append, n8783193_c32_prefix501, n8783193_c32_row501]

theorem n8783193_c32_row502 : (rowSolutions 8783193 32 502).length=0 := by decide +kernel
theorem n8783193_c32_prefix503 : (solutionPrefix 8783193 32 503).length=2744 := by
  change (solutionPrefix 8783193 32 502 ++ rowSolutions 8783193 32 502).length=2744
  rw [List.length_append, n8783193_c32_prefix502, n8783193_c32_row502]

theorem n8783193_c32_row503 : (rowSolutions 8783193 32 503).length=0 := by decide +kernel
theorem n8783193_c32_prefix504 : (solutionPrefix 8783193 32 504).length=2744 := by
  change (solutionPrefix 8783193 32 503 ++ rowSolutions 8783193 32 503).length=2744
  rw [List.length_append, n8783193_c32_prefix503, n8783193_c32_row503]

theorem n8783193_c32_row504 : (rowSolutions 8783193 32 504).length=16 := by decide +kernel
theorem n8783193_c32_prefix505 : (solutionPrefix 8783193 32 505).length=2760 := by
  change (solutionPrefix 8783193 32 504 ++ rowSolutions 8783193 32 504).length=2760
  rw [List.length_append, n8783193_c32_prefix504, n8783193_c32_row504]

theorem n8783193_c32_row505 : (rowSolutions 8783193 32 505).length=0 := by decide +kernel
theorem n8783193_c32_prefix506 : (solutionPrefix 8783193 32 506).length=2760 := by
  change (solutionPrefix 8783193 32 505 ++ rowSolutions 8783193 32 505).length=2760
  rw [List.length_append, n8783193_c32_prefix505, n8783193_c32_row505]

theorem n8783193_c32_row506 : (rowSolutions 8783193 32 506).length=8 := by decide +kernel
theorem n8783193_c32_prefix507 : (solutionPrefix 8783193 32 507).length=2768 := by
  change (solutionPrefix 8783193 32 506 ++ rowSolutions 8783193 32 506).length=2768
  rw [List.length_append, n8783193_c32_prefix506, n8783193_c32_row506]

theorem n8783193_c32_row507 : (rowSolutions 8783193 32 507).length=0 := by decide +kernel
theorem n8783193_c32_prefix508 : (solutionPrefix 8783193 32 508).length=2768 := by
  change (solutionPrefix 8783193 32 507 ++ rowSolutions 8783193 32 507).length=2768
  rw [List.length_append, n8783193_c32_prefix507, n8783193_c32_row507]

theorem n8783193_c32_row508 : (rowSolutions 8783193 32 508).length=0 := by decide +kernel
theorem n8783193_c32_prefix509 : (solutionPrefix 8783193 32 509).length=2768 := by
  change (solutionPrefix 8783193 32 508 ++ rowSolutions 8783193 32 508).length=2768
  rw [List.length_append, n8783193_c32_prefix508, n8783193_c32_row508]

theorem n8783193_c32_row509 : (rowSolutions 8783193 32 509).length=8 := by decide +kernel
theorem n8783193_c32_prefix510 : (solutionPrefix 8783193 32 510).length=2776 := by
  change (solutionPrefix 8783193 32 509 ++ rowSolutions 8783193 32 509).length=2776
  rw [List.length_append, n8783193_c32_prefix509, n8783193_c32_row509]

theorem n8783193_c32_row510 : (rowSolutions 8783193 32 510).length=32 := by decide +kernel
theorem n8783193_c32_prefix511 : (solutionPrefix 8783193 32 511).length=2808 := by
  change (solutionPrefix 8783193 32 510 ++ rowSolutions 8783193 32 510).length=2808
  rw [List.length_append, n8783193_c32_prefix510, n8783193_c32_row510]

theorem n8783193_c32_row511 : (rowSolutions 8783193 32 511).length=16 := by decide +kernel
theorem n8783193_c32_prefix512 : (solutionPrefix 8783193 32 512).length=2824 := by
  change (solutionPrefix 8783193 32 511 ++ rowSolutions 8783193 32 511).length=2824
  rw [List.length_append, n8783193_c32_prefix511, n8783193_c32_row511]

theorem n8783193_c32_row512 : (rowSolutions 8783193 32 512).length=0 := by decide +kernel
theorem n8783193_c32_prefix513 : (solutionPrefix 8783193 32 513).length=2824 := by
  change (solutionPrefix 8783193 32 512 ++ rowSolutions 8783193 32 512).length=2824
  rw [List.length_append, n8783193_c32_prefix512, n8783193_c32_row512]

theorem n8783193_c32_row513 : (rowSolutions 8783193 32 513).length=0 := by decide +kernel
theorem n8783193_c32_prefix514 : (solutionPrefix 8783193 32 514).length=2824 := by
  change (solutionPrefix 8783193 32 513 ++ rowSolutions 8783193 32 513).length=2824
  rw [List.length_append, n8783193_c32_prefix513, n8783193_c32_row513]

theorem n8783193_c32_row514 : (rowSolutions 8783193 32 514).length=8 := by decide +kernel
theorem n8783193_c32_prefix515 : (solutionPrefix 8783193 32 515).length=2832 := by
  change (solutionPrefix 8783193 32 514 ++ rowSolutions 8783193 32 514).length=2832
  rw [List.length_append, n8783193_c32_prefix514, n8783193_c32_row514]

theorem n8783193_c32_row515 : (rowSolutions 8783193 32 515).length=8 := by decide +kernel
theorem n8783193_c32_prefix516 : (solutionPrefix 8783193 32 516).length=2840 := by
  change (solutionPrefix 8783193 32 515 ++ rowSolutions 8783193 32 515).length=2840
  rw [List.length_append, n8783193_c32_prefix515, n8783193_c32_row515]

theorem n8783193_c32_row516 : (rowSolutions 8783193 32 516).length=0 := by decide +kernel
theorem n8783193_c32_prefix517 : (solutionPrefix 8783193 32 517).length=2840 := by
  change (solutionPrefix 8783193 32 516 ++ rowSolutions 8783193 32 516).length=2840
  rw [List.length_append, n8783193_c32_prefix516, n8783193_c32_row516]

theorem n8783193_c32_row517 : (rowSolutions 8783193 32 517).length=0 := by decide +kernel
theorem n8783193_c32_prefix518 : (solutionPrefix 8783193 32 518).length=2840 := by
  change (solutionPrefix 8783193 32 517 ++ rowSolutions 8783193 32 517).length=2840
  rw [List.length_append, n8783193_c32_prefix517, n8783193_c32_row517]

theorem n8783193_c32_row518 : (rowSolutions 8783193 32 518).length=8 := by decide +kernel
theorem n8783193_c32_prefix519 : (solutionPrefix 8783193 32 519).length=2848 := by
  change (solutionPrefix 8783193 32 518 ++ rowSolutions 8783193 32 518).length=2848
  rw [List.length_append, n8783193_c32_prefix518, n8783193_c32_row518]

theorem n8783193_c32_row519 : (rowSolutions 8783193 32 519).length=16 := by decide +kernel
theorem n8783193_c32_prefix520 : (solutionPrefix 8783193 32 520).length=2864 := by
  change (solutionPrefix 8783193 32 519 ++ rowSolutions 8783193 32 519).length=2864
  rw [List.length_append, n8783193_c32_prefix519, n8783193_c32_row519]

theorem n8783193_c32_row520 : (rowSolutions 8783193 32 520).length=16 := by decide +kernel
theorem n8783193_c32_prefix521 : (solutionPrefix 8783193 32 521).length=2880 := by
  change (solutionPrefix 8783193 32 520 ++ rowSolutions 8783193 32 520).length=2880
  rw [List.length_append, n8783193_c32_prefix520, n8783193_c32_row520]

theorem n8783193_c32_row521 : (rowSolutions 8783193 32 521).length=8 := by decide +kernel
theorem n8783193_c32_prefix522 : (solutionPrefix 8783193 32 522).length=2888 := by
  change (solutionPrefix 8783193 32 521 ++ rowSolutions 8783193 32 521).length=2888
  rw [List.length_append, n8783193_c32_prefix521, n8783193_c32_row521]

theorem n8783193_c32_row522 : (rowSolutions 8783193 32 522).length=0 := by decide +kernel
theorem n8783193_c32_prefix523 : (solutionPrefix 8783193 32 523).length=2888 := by
  change (solutionPrefix 8783193 32 522 ++ rowSolutions 8783193 32 522).length=2888
  rw [List.length_append, n8783193_c32_prefix522, n8783193_c32_row522]

theorem n8783193_c32_row523 : (rowSolutions 8783193 32 523).length=0 := by decide +kernel
theorem n8783193_c32_prefix524 : (solutionPrefix 8783193 32 524).length=2888 := by
  change (solutionPrefix 8783193 32 523 ++ rowSolutions 8783193 32 523).length=2888
  rw [List.length_append, n8783193_c32_prefix523, n8783193_c32_row523]

theorem count8783193_32 : (solutionList 8783193 32).length=2888 := by
  change (solutionPrefix 8783193 32 524).length=2888
  exact n8783193_c32_prefix524

#print axioms count8783193_32

end CongruentTunnell135
