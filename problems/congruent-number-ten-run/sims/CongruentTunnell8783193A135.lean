import CongruentTunnellDefinitions135

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace CongruentTunnell135

theorem n8783193_c8_prefix0 : (solutionPrefix 8783193 8 0).length=0 := rfl

theorem n8783193_c8_row0 : (rowSolutions 8783193 8 0).length=0 := by decide +kernel
theorem n8783193_c8_prefix1 : (solutionPrefix 8783193 8 1).length=0 := by
  change (solutionPrefix 8783193 8 0 ++ rowSolutions 8783193 8 0).length=0
  rw [List.length_append, n8783193_c8_prefix0, n8783193_c8_row0]

theorem n8783193_c8_row1 : (rowSolutions 8783193 8 1).length=0 := by decide +kernel
theorem n8783193_c8_prefix2 : (solutionPrefix 8783193 8 2).length=0 := by
  change (solutionPrefix 8783193 8 1 ++ rowSolutions 8783193 8 1).length=0
  rw [List.length_append, n8783193_c8_prefix1, n8783193_c8_row1]

theorem n8783193_c8_row2 : (rowSolutions 8783193 8 2).length=8 := by decide +kernel
theorem n8783193_c8_prefix3 : (solutionPrefix 8783193 8 3).length=8 := by
  change (solutionPrefix 8783193 8 2 ++ rowSolutions 8783193 8 2).length=8
  rw [List.length_append, n8783193_c8_prefix2, n8783193_c8_row2]

theorem n8783193_c8_row3 : (rowSolutions 8783193 8 3).length=16 := by decide +kernel
theorem n8783193_c8_prefix4 : (solutionPrefix 8783193 8 4).length=24 := by
  change (solutionPrefix 8783193 8 3 ++ rowSolutions 8783193 8 3).length=24
  rw [List.length_append, n8783193_c8_prefix3, n8783193_c8_row3]

theorem n8783193_c8_row4 : (rowSolutions 8783193 8 4).length=0 := by decide +kernel
theorem n8783193_c8_prefix5 : (solutionPrefix 8783193 8 5).length=24 := by
  change (solutionPrefix 8783193 8 4 ++ rowSolutions 8783193 8 4).length=24
  rw [List.length_append, n8783193_c8_prefix4, n8783193_c8_row4]

theorem n8783193_c8_row5 : (rowSolutions 8783193 8 5).length=32 := by decide +kernel
theorem n8783193_c8_prefix6 : (solutionPrefix 8783193 8 6).length=56 := by
  change (solutionPrefix 8783193 8 5 ++ rowSolutions 8783193 8 5).length=56
  rw [List.length_append, n8783193_c8_prefix5, n8783193_c8_row5]

theorem n8783193_c8_row6 : (rowSolutions 8783193 8 6).length=0 := by decide +kernel
theorem n8783193_c8_prefix7 : (solutionPrefix 8783193 8 7).length=56 := by
  change (solutionPrefix 8783193 8 6 ++ rowSolutions 8783193 8 6).length=56
  rw [List.length_append, n8783193_c8_prefix6, n8783193_c8_row6]

theorem n8783193_c8_row7 : (rowSolutions 8783193 8 7).length=0 := by decide +kernel
theorem n8783193_c8_prefix8 : (solutionPrefix 8783193 8 8).length=56 := by
  change (solutionPrefix 8783193 8 7 ++ rowSolutions 8783193 8 7).length=56
  rw [List.length_append, n8783193_c8_prefix7, n8783193_c8_row7]

theorem n8783193_c8_row8 : (rowSolutions 8783193 8 8).length=16 := by decide +kernel
theorem n8783193_c8_prefix9 : (solutionPrefix 8783193 8 9).length=72 := by
  change (solutionPrefix 8783193 8 8 ++ rowSolutions 8783193 8 8).length=72
  rw [List.length_append, n8783193_c8_prefix8, n8783193_c8_row8]

theorem n8783193_c8_row9 : (rowSolutions 8783193 8 9).length=0 := by decide +kernel
theorem n8783193_c8_prefix10 : (solutionPrefix 8783193 8 10).length=72 := by
  change (solutionPrefix 8783193 8 9 ++ rowSolutions 8783193 8 9).length=72
  rw [List.length_append, n8783193_c8_prefix9, n8783193_c8_row9]

theorem n8783193_c8_row10 : (rowSolutions 8783193 8 10).length=0 := by decide +kernel
theorem n8783193_c8_prefix11 : (solutionPrefix 8783193 8 11).length=72 := by
  change (solutionPrefix 8783193 8 10 ++ rowSolutions 8783193 8 10).length=72
  rw [List.length_append, n8783193_c8_prefix10, n8783193_c8_row10]

theorem n8783193_c8_row11 : (rowSolutions 8783193 8 11).length=8 := by decide +kernel
theorem n8783193_c8_prefix12 : (solutionPrefix 8783193 8 12).length=80 := by
  change (solutionPrefix 8783193 8 11 ++ rowSolutions 8783193 8 11).length=80
  rw [List.length_append, n8783193_c8_prefix11, n8783193_c8_row11]

theorem n8783193_c8_row12 : (rowSolutions 8783193 8 12).length=0 := by decide +kernel
theorem n8783193_c8_prefix13 : (solutionPrefix 8783193 8 13).length=80 := by
  change (solutionPrefix 8783193 8 12 ++ rowSolutions 8783193 8 12).length=80
  rw [List.length_append, n8783193_c8_prefix12, n8783193_c8_row12]

theorem n8783193_c8_row13 : (rowSolutions 8783193 8 13).length=16 := by decide +kernel
theorem n8783193_c8_prefix14 : (solutionPrefix 8783193 8 14).length=96 := by
  change (solutionPrefix 8783193 8 13 ++ rowSolutions 8783193 8 13).length=96
  rw [List.length_append, n8783193_c8_prefix13, n8783193_c8_row13]

theorem n8783193_c8_row14 : (rowSolutions 8783193 8 14).length=0 := by decide +kernel
theorem n8783193_c8_prefix15 : (solutionPrefix 8783193 8 15).length=96 := by
  change (solutionPrefix 8783193 8 14 ++ rowSolutions 8783193 8 14).length=96
  rw [List.length_append, n8783193_c8_prefix14, n8783193_c8_row14]

theorem n8783193_c8_row15 : (rowSolutions 8783193 8 15).length=16 := by decide +kernel
theorem n8783193_c8_prefix16 : (solutionPrefix 8783193 8 16).length=112 := by
  change (solutionPrefix 8783193 8 15 ++ rowSolutions 8783193 8 15).length=112
  rw [List.length_append, n8783193_c8_prefix15, n8783193_c8_row15]

theorem n8783193_c8_row16 : (rowSolutions 8783193 8 16).length=0 := by decide +kernel
theorem n8783193_c8_prefix17 : (solutionPrefix 8783193 8 17).length=112 := by
  change (solutionPrefix 8783193 8 16 ++ rowSolutions 8783193 8 16).length=112
  rw [List.length_append, n8783193_c8_prefix16, n8783193_c8_row16]

theorem n8783193_c8_row17 : (rowSolutions 8783193 8 17).length=0 := by decide +kernel
theorem n8783193_c8_prefix18 : (solutionPrefix 8783193 8 18).length=112 := by
  change (solutionPrefix 8783193 8 17 ++ rowSolutions 8783193 8 17).length=112
  rw [List.length_append, n8783193_c8_prefix17, n8783193_c8_row17]

theorem n8783193_c8_row18 : (rowSolutions 8783193 8 18).length=32 := by decide +kernel
theorem n8783193_c8_prefix19 : (solutionPrefix 8783193 8 19).length=144 := by
  change (solutionPrefix 8783193 8 18 ++ rowSolutions 8783193 8 18).length=144
  rw [List.length_append, n8783193_c8_prefix18, n8783193_c8_row18]

theorem n8783193_c8_row19 : (rowSolutions 8783193 8 19).length=0 := by decide +kernel
theorem n8783193_c8_prefix20 : (solutionPrefix 8783193 8 20).length=144 := by
  change (solutionPrefix 8783193 8 19 ++ rowSolutions 8783193 8 19).length=144
  rw [List.length_append, n8783193_c8_prefix19, n8783193_c8_row19]

theorem n8783193_c8_row20 : (rowSolutions 8783193 8 20).length=8 := by decide +kernel
theorem n8783193_c8_prefix21 : (solutionPrefix 8783193 8 21).length=152 := by
  change (solutionPrefix 8783193 8 20 ++ rowSolutions 8783193 8 20).length=152
  rw [List.length_append, n8783193_c8_prefix20, n8783193_c8_row20]

theorem n8783193_c8_row21 : (rowSolutions 8783193 8 21).length=0 := by decide +kernel
theorem n8783193_c8_prefix22 : (solutionPrefix 8783193 8 22).length=152 := by
  change (solutionPrefix 8783193 8 21 ++ rowSolutions 8783193 8 21).length=152
  rw [List.length_append, n8783193_c8_prefix21, n8783193_c8_row21]

theorem n8783193_c8_row22 : (rowSolutions 8783193 8 22).length=8 := by decide +kernel
theorem n8783193_c8_prefix23 : (solutionPrefix 8783193 8 23).length=160 := by
  change (solutionPrefix 8783193 8 22 ++ rowSolutions 8783193 8 22).length=160
  rw [List.length_append, n8783193_c8_prefix22, n8783193_c8_row22]

theorem n8783193_c8_row23 : (rowSolutions 8783193 8 23).length=0 := by decide +kernel
theorem n8783193_c8_prefix24 : (solutionPrefix 8783193 8 24).length=160 := by
  change (solutionPrefix 8783193 8 23 ++ rowSolutions 8783193 8 23).length=160
  rw [List.length_append, n8783193_c8_prefix23, n8783193_c8_row23]

theorem n8783193_c8_row24 : (rowSolutions 8783193 8 24).length=0 := by decide +kernel
theorem n8783193_c8_prefix25 : (solutionPrefix 8783193 8 25).length=160 := by
  change (solutionPrefix 8783193 8 24 ++ rowSolutions 8783193 8 24).length=160
  rw [List.length_append, n8783193_c8_prefix24, n8783193_c8_row24]

theorem n8783193_c8_row25 : (rowSolutions 8783193 8 25).length=0 := by decide +kernel
theorem n8783193_c8_prefix26 : (solutionPrefix 8783193 8 26).length=160 := by
  change (solutionPrefix 8783193 8 25 ++ rowSolutions 8783193 8 25).length=160
  rw [List.length_append, n8783193_c8_prefix25, n8783193_c8_row25]

theorem n8783193_c8_row26 : (rowSolutions 8783193 8 26).length=0 := by decide +kernel
theorem n8783193_c8_prefix27 : (solutionPrefix 8783193 8 27).length=160 := by
  change (solutionPrefix 8783193 8 26 ++ rowSolutions 8783193 8 26).length=160
  rw [List.length_append, n8783193_c8_prefix26, n8783193_c8_row26]

theorem n8783193_c8_row27 : (rowSolutions 8783193 8 27).length=0 := by decide +kernel
theorem n8783193_c8_prefix28 : (solutionPrefix 8783193 8 28).length=160 := by
  change (solutionPrefix 8783193 8 27 ++ rowSolutions 8783193 8 27).length=160
  rw [List.length_append, n8783193_c8_prefix27, n8783193_c8_row27]

theorem n8783193_c8_row28 : (rowSolutions 8783193 8 28).length=0 := by decide +kernel
theorem n8783193_c8_prefix29 : (solutionPrefix 8783193 8 29).length=160 := by
  change (solutionPrefix 8783193 8 28 ++ rowSolutions 8783193 8 28).length=160
  rw [List.length_append, n8783193_c8_prefix28, n8783193_c8_row28]

theorem n8783193_c8_row29 : (rowSolutions 8783193 8 29).length=0 := by decide +kernel
theorem n8783193_c8_prefix30 : (solutionPrefix 8783193 8 30).length=160 := by
  change (solutionPrefix 8783193 8 29 ++ rowSolutions 8783193 8 29).length=160
  rw [List.length_append, n8783193_c8_prefix29, n8783193_c8_row29]

theorem n8783193_c8_row30 : (rowSolutions 8783193 8 30).length=0 := by decide +kernel
theorem n8783193_c8_prefix31 : (solutionPrefix 8783193 8 31).length=160 := by
  change (solutionPrefix 8783193 8 30 ++ rowSolutions 8783193 8 30).length=160
  rw [List.length_append, n8783193_c8_prefix30, n8783193_c8_row30]

theorem n8783193_c8_row31 : (rowSolutions 8783193 8 31).length=0 := by decide +kernel
theorem n8783193_c8_prefix32 : (solutionPrefix 8783193 8 32).length=160 := by
  change (solutionPrefix 8783193 8 31 ++ rowSolutions 8783193 8 31).length=160
  rw [List.length_append, n8783193_c8_prefix31, n8783193_c8_row31]

theorem n8783193_c8_row32 : (rowSolutions 8783193 8 32).length=8 := by decide +kernel
theorem n8783193_c8_prefix33 : (solutionPrefix 8783193 8 33).length=168 := by
  change (solutionPrefix 8783193 8 32 ++ rowSolutions 8783193 8 32).length=168
  rw [List.length_append, n8783193_c8_prefix32, n8783193_c8_row32]

theorem n8783193_c8_row33 : (rowSolutions 8783193 8 33).length=16 := by decide +kernel
theorem n8783193_c8_prefix34 : (solutionPrefix 8783193 8 34).length=184 := by
  change (solutionPrefix 8783193 8 33 ++ rowSolutions 8783193 8 33).length=184
  rw [List.length_append, n8783193_c8_prefix33, n8783193_c8_row33]

theorem n8783193_c8_row34 : (rowSolutions 8783193 8 34).length=0 := by decide +kernel
theorem n8783193_c8_prefix35 : (solutionPrefix 8783193 8 35).length=184 := by
  change (solutionPrefix 8783193 8 34 ++ rowSolutions 8783193 8 34).length=184
  rw [List.length_append, n8783193_c8_prefix34, n8783193_c8_row34]

theorem n8783193_c8_row35 : (rowSolutions 8783193 8 35).length=8 := by decide +kernel
theorem n8783193_c8_prefix36 : (solutionPrefix 8783193 8 36).length=192 := by
  change (solutionPrefix 8783193 8 35 ++ rowSolutions 8783193 8 35).length=192
  rw [List.length_append, n8783193_c8_prefix35, n8783193_c8_row35]

theorem n8783193_c8_row36 : (rowSolutions 8783193 8 36).length=0 := by decide +kernel
theorem n8783193_c8_prefix37 : (solutionPrefix 8783193 8 37).length=192 := by
  change (solutionPrefix 8783193 8 36 ++ rowSolutions 8783193 8 36).length=192
  rw [List.length_append, n8783193_c8_prefix36, n8783193_c8_row36]

theorem n8783193_c8_row37 : (rowSolutions 8783193 8 37).length=8 := by decide +kernel
theorem n8783193_c8_prefix38 : (solutionPrefix 8783193 8 38).length=200 := by
  change (solutionPrefix 8783193 8 37 ++ rowSolutions 8783193 8 37).length=200
  rw [List.length_append, n8783193_c8_prefix37, n8783193_c8_row37]

theorem n8783193_c8_row38 : (rowSolutions 8783193 8 38).length=8 := by decide +kernel
theorem n8783193_c8_prefix39 : (solutionPrefix 8783193 8 39).length=208 := by
  change (solutionPrefix 8783193 8 38 ++ rowSolutions 8783193 8 38).length=208
  rw [List.length_append, n8783193_c8_prefix38, n8783193_c8_row38]

theorem n8783193_c8_row39 : (rowSolutions 8783193 8 39).length=32 := by decide +kernel
theorem n8783193_c8_prefix40 : (solutionPrefix 8783193 8 40).length=240 := by
  change (solutionPrefix 8783193 8 39 ++ rowSolutions 8783193 8 39).length=240
  rw [List.length_append, n8783193_c8_prefix39, n8783193_c8_row39]

theorem n8783193_c8_row40 : (rowSolutions 8783193 8 40).length=16 := by decide +kernel
theorem n8783193_c8_prefix41 : (solutionPrefix 8783193 8 41).length=256 := by
  change (solutionPrefix 8783193 8 40 ++ rowSolutions 8783193 8 40).length=256
  rw [List.length_append, n8783193_c8_prefix40, n8783193_c8_row40]

theorem n8783193_c8_row41 : (rowSolutions 8783193 8 41).length=0 := by decide +kernel
theorem n8783193_c8_prefix42 : (solutionPrefix 8783193 8 42).length=256 := by
  change (solutionPrefix 8783193 8 41 ++ rowSolutions 8783193 8 41).length=256
  rw [List.length_append, n8783193_c8_prefix41, n8783193_c8_row41]

theorem n8783193_c8_row42 : (rowSolutions 8783193 8 42).length=32 := by decide +kernel
theorem n8783193_c8_prefix43 : (solutionPrefix 8783193 8 43).length=288 := by
  change (solutionPrefix 8783193 8 42 ++ rowSolutions 8783193 8 42).length=288
  rw [List.length_append, n8783193_c8_prefix42, n8783193_c8_row42]

theorem n8783193_c8_row43 : (rowSolutions 8783193 8 43).length=8 := by decide +kernel
theorem n8783193_c8_prefix44 : (solutionPrefix 8783193 8 44).length=296 := by
  change (solutionPrefix 8783193 8 43 ++ rowSolutions 8783193 8 43).length=296
  rw [List.length_append, n8783193_c8_prefix43, n8783193_c8_row43]

theorem n8783193_c8_row44 : (rowSolutions 8783193 8 44).length=0 := by decide +kernel
theorem n8783193_c8_prefix45 : (solutionPrefix 8783193 8 45).length=296 := by
  change (solutionPrefix 8783193 8 44 ++ rowSolutions 8783193 8 44).length=296
  rw [List.length_append, n8783193_c8_prefix44, n8783193_c8_row44]

theorem n8783193_c8_row45 : (rowSolutions 8783193 8 45).length=16 := by decide +kernel
theorem n8783193_c8_prefix46 : (solutionPrefix 8783193 8 46).length=312 := by
  change (solutionPrefix 8783193 8 45 ++ rowSolutions 8783193 8 45).length=312
  rw [List.length_append, n8783193_c8_prefix45, n8783193_c8_row45]

theorem n8783193_c8_row46 : (rowSolutions 8783193 8 46).length=0 := by decide +kernel
theorem n8783193_c8_prefix47 : (solutionPrefix 8783193 8 47).length=312 := by
  change (solutionPrefix 8783193 8 46 ++ rowSolutions 8783193 8 46).length=312
  rw [List.length_append, n8783193_c8_prefix46, n8783193_c8_row46]

theorem n8783193_c8_row47 : (rowSolutions 8783193 8 47).length=0 := by decide +kernel
theorem n8783193_c8_prefix48 : (solutionPrefix 8783193 8 48).length=312 := by
  change (solutionPrefix 8783193 8 47 ++ rowSolutions 8783193 8 47).length=312
  rw [List.length_append, n8783193_c8_prefix47, n8783193_c8_row47]

theorem n8783193_c8_row48 : (rowSolutions 8783193 8 48).length=32 := by decide +kernel
theorem n8783193_c8_prefix49 : (solutionPrefix 8783193 8 49).length=344 := by
  change (solutionPrefix 8783193 8 48 ++ rowSolutions 8783193 8 48).length=344
  rw [List.length_append, n8783193_c8_prefix48, n8783193_c8_row48]

theorem n8783193_c8_row49 : (rowSolutions 8783193 8 49).length=0 := by decide +kernel
theorem n8783193_c8_prefix50 : (solutionPrefix 8783193 8 50).length=344 := by
  change (solutionPrefix 8783193 8 49 ++ rowSolutions 8783193 8 49).length=344
  rw [List.length_append, n8783193_c8_prefix49, n8783193_c8_row49]

theorem n8783193_c8_row50 : (rowSolutions 8783193 8 50).length=16 := by decide +kernel
theorem n8783193_c8_prefix51 : (solutionPrefix 8783193 8 51).length=360 := by
  change (solutionPrefix 8783193 8 50 ++ rowSolutions 8783193 8 50).length=360
  rw [List.length_append, n8783193_c8_prefix50, n8783193_c8_row50]

theorem n8783193_c8_row51 : (rowSolutions 8783193 8 51).length=0 := by decide +kernel
theorem n8783193_c8_prefix52 : (solutionPrefix 8783193 8 52).length=360 := by
  change (solutionPrefix 8783193 8 51 ++ rowSolutions 8783193 8 51).length=360
  rw [List.length_append, n8783193_c8_prefix51, n8783193_c8_row51]

theorem n8783193_c8_row52 : (rowSolutions 8783193 8 52).length=0 := by decide +kernel
theorem n8783193_c8_prefix53 : (solutionPrefix 8783193 8 53).length=360 := by
  change (solutionPrefix 8783193 8 52 ++ rowSolutions 8783193 8 52).length=360
  rw [List.length_append, n8783193_c8_prefix52, n8783193_c8_row52]

theorem n8783193_c8_row53 : (rowSolutions 8783193 8 53).length=8 := by decide +kernel
theorem n8783193_c8_prefix54 : (solutionPrefix 8783193 8 54).length=368 := by
  change (solutionPrefix 8783193 8 53 ++ rowSolutions 8783193 8 53).length=368
  rw [List.length_append, n8783193_c8_prefix53, n8783193_c8_row53]

theorem n8783193_c8_row54 : (rowSolutions 8783193 8 54).length=0 := by decide +kernel
theorem n8783193_c8_prefix55 : (solutionPrefix 8783193 8 55).length=368 := by
  change (solutionPrefix 8783193 8 54 ++ rowSolutions 8783193 8 54).length=368
  rw [List.length_append, n8783193_c8_prefix54, n8783193_c8_row54]

theorem n8783193_c8_row55 : (rowSolutions 8783193 8 55).length=8 := by decide +kernel
theorem n8783193_c8_prefix56 : (solutionPrefix 8783193 8 56).length=376 := by
  change (solutionPrefix 8783193 8 55 ++ rowSolutions 8783193 8 55).length=376
  rw [List.length_append, n8783193_c8_prefix55, n8783193_c8_row55]

theorem n8783193_c8_row56 : (rowSolutions 8783193 8 56).length=0 := by decide +kernel
theorem n8783193_c8_prefix57 : (solutionPrefix 8783193 8 57).length=376 := by
  change (solutionPrefix 8783193 8 56 ++ rowSolutions 8783193 8 56).length=376
  rw [List.length_append, n8783193_c8_prefix56, n8783193_c8_row56]

theorem n8783193_c8_row57 : (rowSolutions 8783193 8 57).length=32 := by decide +kernel
theorem n8783193_c8_prefix58 : (solutionPrefix 8783193 8 58).length=408 := by
  change (solutionPrefix 8783193 8 57 ++ rowSolutions 8783193 8 57).length=408
  rw [List.length_append, n8783193_c8_prefix57, n8783193_c8_row57]

theorem n8783193_c8_row58 : (rowSolutions 8783193 8 58).length=0 := by decide +kernel
theorem n8783193_c8_prefix59 : (solutionPrefix 8783193 8 59).length=408 := by
  change (solutionPrefix 8783193 8 58 ++ rowSolutions 8783193 8 58).length=408
  rw [List.length_append, n8783193_c8_prefix58, n8783193_c8_row58]

theorem n8783193_c8_row59 : (rowSolutions 8783193 8 59).length=0 := by decide +kernel
theorem n8783193_c8_prefix60 : (solutionPrefix 8783193 8 60).length=408 := by
  change (solutionPrefix 8783193 8 59 ++ rowSolutions 8783193 8 59).length=408
  rw [List.length_append, n8783193_c8_prefix59, n8783193_c8_row59]

theorem n8783193_c8_row60 : (rowSolutions 8783193 8 60).length=16 := by decide +kernel
theorem n8783193_c8_prefix61 : (solutionPrefix 8783193 8 61).length=424 := by
  change (solutionPrefix 8783193 8 60 ++ rowSolutions 8783193 8 60).length=424
  rw [List.length_append, n8783193_c8_prefix60, n8783193_c8_row60]

theorem n8783193_c8_row61 : (rowSolutions 8783193 8 61).length=8 := by decide +kernel
theorem n8783193_c8_prefix62 : (solutionPrefix 8783193 8 62).length=432 := by
  change (solutionPrefix 8783193 8 61 ++ rowSolutions 8783193 8 61).length=432
  rw [List.length_append, n8783193_c8_prefix61, n8783193_c8_row61]

theorem n8783193_c8_row62 : (rowSolutions 8783193 8 62).length=8 := by decide +kernel
theorem n8783193_c8_prefix63 : (solutionPrefix 8783193 8 63).length=440 := by
  change (solutionPrefix 8783193 8 62 ++ rowSolutions 8783193 8 62).length=440
  rw [List.length_append, n8783193_c8_prefix62, n8783193_c8_row62]

theorem n8783193_c8_row63 : (rowSolutions 8783193 8 63).length=16 := by decide +kernel
theorem n8783193_c8_prefix64 : (solutionPrefix 8783193 8 64).length=456 := by
  change (solutionPrefix 8783193 8 63 ++ rowSolutions 8783193 8 63).length=456
  rw [List.length_append, n8783193_c8_prefix63, n8783193_c8_row63]

theorem n8783193_c8_row64 : (rowSolutions 8783193 8 64).length=16 := by decide +kernel
theorem n8783193_c8_prefix65 : (solutionPrefix 8783193 8 65).length=472 := by
  change (solutionPrefix 8783193 8 64 ++ rowSolutions 8783193 8 64).length=472
  rw [List.length_append, n8783193_c8_prefix64, n8783193_c8_row64]

theorem n8783193_c8_row65 : (rowSolutions 8783193 8 65).length=0 := by decide +kernel
theorem n8783193_c8_prefix66 : (solutionPrefix 8783193 8 66).length=472 := by
  change (solutionPrefix 8783193 8 65 ++ rowSolutions 8783193 8 65).length=472
  rw [List.length_append, n8783193_c8_prefix65, n8783193_c8_row65]

theorem n8783193_c8_row66 : (rowSolutions 8783193 8 66).length=0 := by decide +kernel
theorem n8783193_c8_prefix67 : (solutionPrefix 8783193 8 67).length=472 := by
  change (solutionPrefix 8783193 8 66 ++ rowSolutions 8783193 8 66).length=472
  rw [List.length_append, n8783193_c8_prefix66, n8783193_c8_row66]

theorem n8783193_c8_row67 : (rowSolutions 8783193 8 67).length=0 := by decide +kernel
theorem n8783193_c8_prefix68 : (solutionPrefix 8783193 8 68).length=472 := by
  change (solutionPrefix 8783193 8 67 ++ rowSolutions 8783193 8 67).length=472
  rw [List.length_append, n8783193_c8_prefix67, n8783193_c8_row67]

theorem n8783193_c8_row68 : (rowSolutions 8783193 8 68).length=16 := by decide +kernel
theorem n8783193_c8_prefix69 : (solutionPrefix 8783193 8 69).length=488 := by
  change (solutionPrefix 8783193 8 68 ++ rowSolutions 8783193 8 68).length=488
  rw [List.length_append, n8783193_c8_prefix68, n8783193_c8_row68]

theorem n8783193_c8_row69 : (rowSolutions 8783193 8 69).length=0 := by decide +kernel
theorem n8783193_c8_prefix70 : (solutionPrefix 8783193 8 70).length=488 := by
  change (solutionPrefix 8783193 8 69 ++ rowSolutions 8783193 8 69).length=488
  rw [List.length_append, n8783193_c8_prefix69, n8783193_c8_row69]

theorem n8783193_c8_row70 : (rowSolutions 8783193 8 70).length=0 := by decide +kernel
theorem n8783193_c8_prefix71 : (solutionPrefix 8783193 8 71).length=488 := by
  change (solutionPrefix 8783193 8 70 ++ rowSolutions 8783193 8 70).length=488
  rw [List.length_append, n8783193_c8_prefix70, n8783193_c8_row70]

theorem n8783193_c8_row71 : (rowSolutions 8783193 8 71).length=0 := by decide +kernel
theorem n8783193_c8_prefix72 : (solutionPrefix 8783193 8 72).length=488 := by
  change (solutionPrefix 8783193 8 71 ++ rowSolutions 8783193 8 71).length=488
  rw [List.length_append, n8783193_c8_prefix71, n8783193_c8_row71]

theorem n8783193_c8_row72 : (rowSolutions 8783193 8 72).length=0 := by decide +kernel
theorem n8783193_c8_prefix73 : (solutionPrefix 8783193 8 73).length=488 := by
  change (solutionPrefix 8783193 8 72 ++ rowSolutions 8783193 8 72).length=488
  rw [List.length_append, n8783193_c8_prefix72, n8783193_c8_row72]

theorem n8783193_c8_row73 : (rowSolutions 8783193 8 73).length=8 := by decide +kernel
theorem n8783193_c8_prefix74 : (solutionPrefix 8783193 8 74).length=496 := by
  change (solutionPrefix 8783193 8 73 ++ rowSolutions 8783193 8 73).length=496
  rw [List.length_append, n8783193_c8_prefix73, n8783193_c8_row73]

theorem n8783193_c8_row74 : (rowSolutions 8783193 8 74).length=0 := by decide +kernel
theorem n8783193_c8_prefix75 : (solutionPrefix 8783193 8 75).length=496 := by
  change (solutionPrefix 8783193 8 74 ++ rowSolutions 8783193 8 74).length=496
  rw [List.length_append, n8783193_c8_prefix74, n8783193_c8_row74]

theorem n8783193_c8_row75 : (rowSolutions 8783193 8 75).length=0 := by decide +kernel
theorem n8783193_c8_prefix76 : (solutionPrefix 8783193 8 76).length=496 := by
  change (solutionPrefix 8783193 8 75 ++ rowSolutions 8783193 8 75).length=496
  rw [List.length_append, n8783193_c8_prefix75, n8783193_c8_row75]

theorem n8783193_c8_row76 : (rowSolutions 8783193 8 76).length=0 := by decide +kernel
theorem n8783193_c8_prefix77 : (solutionPrefix 8783193 8 77).length=496 := by
  change (solutionPrefix 8783193 8 76 ++ rowSolutions 8783193 8 76).length=496
  rw [List.length_append, n8783193_c8_prefix76, n8783193_c8_row76]

theorem n8783193_c8_row77 : (rowSolutions 8783193 8 77).length=8 := by decide +kernel
theorem n8783193_c8_prefix78 : (solutionPrefix 8783193 8 78).length=504 := by
  change (solutionPrefix 8783193 8 77 ++ rowSolutions 8783193 8 77).length=504
  rw [List.length_append, n8783193_c8_prefix77, n8783193_c8_row77]

theorem n8783193_c8_row78 : (rowSolutions 8783193 8 78).length=16 := by decide +kernel
theorem n8783193_c8_prefix79 : (solutionPrefix 8783193 8 79).length=520 := by
  change (solutionPrefix 8783193 8 78 ++ rowSolutions 8783193 8 78).length=520
  rw [List.length_append, n8783193_c8_prefix78, n8783193_c8_row78]

theorem n8783193_c8_row79 : (rowSolutions 8783193 8 79).length=0 := by decide +kernel
theorem n8783193_c8_prefix80 : (solutionPrefix 8783193 8 80).length=520 := by
  change (solutionPrefix 8783193 8 79 ++ rowSolutions 8783193 8 79).length=520
  rw [List.length_append, n8783193_c8_prefix79, n8783193_c8_row79]

theorem n8783193_c8_row80 : (rowSolutions 8783193 8 80).length=8 := by decide +kernel
theorem n8783193_c8_prefix81 : (solutionPrefix 8783193 8 81).length=528 := by
  change (solutionPrefix 8783193 8 80 ++ rowSolutions 8783193 8 80).length=528
  rw [List.length_append, n8783193_c8_prefix80, n8783193_c8_row80]

theorem n8783193_c8_row81 : (rowSolutions 8783193 8 81).length=0 := by decide +kernel
theorem n8783193_c8_prefix82 : (solutionPrefix 8783193 8 82).length=528 := by
  change (solutionPrefix 8783193 8 81 ++ rowSolutions 8783193 8 81).length=528
  rw [List.length_append, n8783193_c8_prefix81, n8783193_c8_row81]

theorem n8783193_c8_row82 : (rowSolutions 8783193 8 82).length=8 := by decide +kernel
theorem n8783193_c8_prefix83 : (solutionPrefix 8783193 8 83).length=536 := by
  change (solutionPrefix 8783193 8 82 ++ rowSolutions 8783193 8 82).length=536
  rw [List.length_append, n8783193_c8_prefix82, n8783193_c8_row82]

theorem n8783193_c8_row83 : (rowSolutions 8783193 8 83).length=0 := by decide +kernel
theorem n8783193_c8_prefix84 : (solutionPrefix 8783193 8 84).length=536 := by
  change (solutionPrefix 8783193 8 83 ++ rowSolutions 8783193 8 83).length=536
  rw [List.length_append, n8783193_c8_prefix83, n8783193_c8_row83]

theorem n8783193_c8_row84 : (rowSolutions 8783193 8 84).length=0 := by decide +kernel
theorem n8783193_c8_prefix85 : (solutionPrefix 8783193 8 85).length=536 := by
  change (solutionPrefix 8783193 8 84 ++ rowSolutions 8783193 8 84).length=536
  rw [List.length_append, n8783193_c8_prefix84, n8783193_c8_row84]

theorem n8783193_c8_row85 : (rowSolutions 8783193 8 85).length=16 := by decide +kernel
theorem n8783193_c8_prefix86 : (solutionPrefix 8783193 8 86).length=552 := by
  change (solutionPrefix 8783193 8 85 ++ rowSolutions 8783193 8 85).length=552
  rw [List.length_append, n8783193_c8_prefix85, n8783193_c8_row85]

theorem n8783193_c8_row86 : (rowSolutions 8783193 8 86).length=0 := by decide +kernel
theorem n8783193_c8_prefix87 : (solutionPrefix 8783193 8 87).length=552 := by
  change (solutionPrefix 8783193 8 86 ++ rowSolutions 8783193 8 86).length=552
  rw [List.length_append, n8783193_c8_prefix86, n8783193_c8_row86]

theorem n8783193_c8_row87 : (rowSolutions 8783193 8 87).length=16 := by decide +kernel
theorem n8783193_c8_prefix88 : (solutionPrefix 8783193 8 88).length=568 := by
  change (solutionPrefix 8783193 8 87 ++ rowSolutions 8783193 8 87).length=568
  rw [List.length_append, n8783193_c8_prefix87, n8783193_c8_row87]

theorem n8783193_c8_row88 : (rowSolutions 8783193 8 88).length=0 := by decide +kernel
theorem n8783193_c8_prefix89 : (solutionPrefix 8783193 8 89).length=568 := by
  change (solutionPrefix 8783193 8 88 ++ rowSolutions 8783193 8 88).length=568
  rw [List.length_append, n8783193_c8_prefix88, n8783193_c8_row88]

theorem n8783193_c8_row89 : (rowSolutions 8783193 8 89).length=0 := by decide +kernel
theorem n8783193_c8_prefix90 : (solutionPrefix 8783193 8 90).length=568 := by
  change (solutionPrefix 8783193 8 89 ++ rowSolutions 8783193 8 89).length=568
  rw [List.length_append, n8783193_c8_prefix89, n8783193_c8_row89]

theorem n8783193_c8_row90 : (rowSolutions 8783193 8 90).length=16 := by decide +kernel
theorem n8783193_c8_prefix91 : (solutionPrefix 8783193 8 91).length=584 := by
  change (solutionPrefix 8783193 8 90 ++ rowSolutions 8783193 8 90).length=584
  rw [List.length_append, n8783193_c8_prefix90, n8783193_c8_row90]

theorem n8783193_c8_row91 : (rowSolutions 8783193 8 91).length=0 := by decide +kernel
theorem n8783193_c8_prefix92 : (solutionPrefix 8783193 8 92).length=584 := by
  change (solutionPrefix 8783193 8 91 ++ rowSolutions 8783193 8 91).length=584
  rw [List.length_append, n8783193_c8_prefix91, n8783193_c8_row91]

theorem n8783193_c8_row92 : (rowSolutions 8783193 8 92).length=0 := by decide +kernel
theorem n8783193_c8_prefix93 : (solutionPrefix 8783193 8 93).length=584 := by
  change (solutionPrefix 8783193 8 92 ++ rowSolutions 8783193 8 92).length=584
  rw [List.length_append, n8783193_c8_prefix92, n8783193_c8_row92]

theorem n8783193_c8_row93 : (rowSolutions 8783193 8 93).length=16 := by decide +kernel
theorem n8783193_c8_prefix94 : (solutionPrefix 8783193 8 94).length=600 := by
  change (solutionPrefix 8783193 8 93 ++ rowSolutions 8783193 8 93).length=600
  rw [List.length_append, n8783193_c8_prefix93, n8783193_c8_row93]

theorem n8783193_c8_row94 : (rowSolutions 8783193 8 94).length=0 := by decide +kernel
theorem n8783193_c8_prefix95 : (solutionPrefix 8783193 8 95).length=600 := by
  change (solutionPrefix 8783193 8 94 ++ rowSolutions 8783193 8 94).length=600
  rw [List.length_append, n8783193_c8_prefix94, n8783193_c8_row94]

theorem n8783193_c8_row95 : (rowSolutions 8783193 8 95).length=16 := by decide +kernel
theorem n8783193_c8_prefix96 : (solutionPrefix 8783193 8 96).length=616 := by
  change (solutionPrefix 8783193 8 95 ++ rowSolutions 8783193 8 95).length=616
  rw [List.length_append, n8783193_c8_prefix95, n8783193_c8_row95]

theorem n8783193_c8_row96 : (rowSolutions 8783193 8 96).length=0 := by decide +kernel
theorem n8783193_c8_prefix97 : (solutionPrefix 8783193 8 97).length=616 := by
  change (solutionPrefix 8783193 8 96 ++ rowSolutions 8783193 8 96).length=616
  rw [List.length_append, n8783193_c8_prefix96, n8783193_c8_row96]

theorem n8783193_c8_row97 : (rowSolutions 8783193 8 97).length=16 := by decide +kernel
theorem n8783193_c8_prefix98 : (solutionPrefix 8783193 8 98).length=632 := by
  change (solutionPrefix 8783193 8 97 ++ rowSolutions 8783193 8 97).length=632
  rw [List.length_append, n8783193_c8_prefix97, n8783193_c8_row97]

theorem n8783193_c8_row98 : (rowSolutions 8783193 8 98).length=8 := by decide +kernel
theorem n8783193_c8_prefix99 : (solutionPrefix 8783193 8 99).length=640 := by
  change (solutionPrefix 8783193 8 98 ++ rowSolutions 8783193 8 98).length=640
  rw [List.length_append, n8783193_c8_prefix98, n8783193_c8_row98]

theorem n8783193_c8_row99 : (rowSolutions 8783193 8 99).length=0 := by decide +kernel
theorem n8783193_c8_prefix100 : (solutionPrefix 8783193 8 100).length=640 := by
  change (solutionPrefix 8783193 8 99 ++ rowSolutions 8783193 8 99).length=640
  rw [List.length_append, n8783193_c8_prefix99, n8783193_c8_row99]

theorem n8783193_c8_row100 : (rowSolutions 8783193 8 100).length=0 := by decide +kernel
theorem n8783193_c8_prefix101 : (solutionPrefix 8783193 8 101).length=640 := by
  change (solutionPrefix 8783193 8 100 ++ rowSolutions 8783193 8 100).length=640
  rw [List.length_append, n8783193_c8_prefix100, n8783193_c8_row100]

theorem n8783193_c8_row101 : (rowSolutions 8783193 8 101).length=0 := by decide +kernel
theorem n8783193_c8_prefix102 : (solutionPrefix 8783193 8 102).length=640 := by
  change (solutionPrefix 8783193 8 101 ++ rowSolutions 8783193 8 101).length=640
  rw [List.length_append, n8783193_c8_prefix101, n8783193_c8_row101]

theorem n8783193_c8_row102 : (rowSolutions 8783193 8 102).length=0 := by decide +kernel
theorem n8783193_c8_prefix103 : (solutionPrefix 8783193 8 103).length=640 := by
  change (solutionPrefix 8783193 8 102 ++ rowSolutions 8783193 8 102).length=640
  rw [List.length_append, n8783193_c8_prefix102, n8783193_c8_row102]

theorem n8783193_c8_row103 : (rowSolutions 8783193 8 103).length=0 := by decide +kernel
theorem n8783193_c8_prefix104 : (solutionPrefix 8783193 8 104).length=640 := by
  change (solutionPrefix 8783193 8 103 ++ rowSolutions 8783193 8 103).length=640
  rw [List.length_append, n8783193_c8_prefix103, n8783193_c8_row103]

theorem n8783193_c8_row104 : (rowSolutions 8783193 8 104).length=0 := by decide +kernel
theorem n8783193_c8_prefix105 : (solutionPrefix 8783193 8 105).length=640 := by
  change (solutionPrefix 8783193 8 104 ++ rowSolutions 8783193 8 104).length=640
  rw [List.length_append, n8783193_c8_prefix104, n8783193_c8_row104]

theorem n8783193_c8_row105 : (rowSolutions 8783193 8 105).length=0 := by decide +kernel
theorem n8783193_c8_prefix106 : (solutionPrefix 8783193 8 106).length=640 := by
  change (solutionPrefix 8783193 8 105 ++ rowSolutions 8783193 8 105).length=640
  rw [List.length_append, n8783193_c8_prefix105, n8783193_c8_row105]

theorem n8783193_c8_row106 : (rowSolutions 8783193 8 106).length=0 := by decide +kernel
theorem n8783193_c8_prefix107 : (solutionPrefix 8783193 8 107).length=640 := by
  change (solutionPrefix 8783193 8 106 ++ rowSolutions 8783193 8 106).length=640
  rw [List.length_append, n8783193_c8_prefix106, n8783193_c8_row106]

theorem n8783193_c8_row107 : (rowSolutions 8783193 8 107).length=16 := by decide +kernel
theorem n8783193_c8_prefix108 : (solutionPrefix 8783193 8 108).length=656 := by
  change (solutionPrefix 8783193 8 107 ++ rowSolutions 8783193 8 107).length=656
  rw [List.length_append, n8783193_c8_prefix107, n8783193_c8_row107]

theorem n8783193_c8_row108 : (rowSolutions 8783193 8 108).length=16 := by decide +kernel
theorem n8783193_c8_prefix109 : (solutionPrefix 8783193 8 109).length=672 := by
  change (solutionPrefix 8783193 8 108 ++ rowSolutions 8783193 8 108).length=672
  rw [List.length_append, n8783193_c8_prefix108, n8783193_c8_row108]

theorem n8783193_c8_row109 : (rowSolutions 8783193 8 109).length=0 := by decide +kernel
theorem n8783193_c8_prefix110 : (solutionPrefix 8783193 8 110).length=672 := by
  change (solutionPrefix 8783193 8 109 ++ rowSolutions 8783193 8 109).length=672
  rw [List.length_append, n8783193_c8_prefix109, n8783193_c8_row109]

theorem n8783193_c8_row110 : (rowSolutions 8783193 8 110).length=16 := by decide +kernel
theorem n8783193_c8_prefix111 : (solutionPrefix 8783193 8 111).length=688 := by
  change (solutionPrefix 8783193 8 110 ++ rowSolutions 8783193 8 110).length=688
  rw [List.length_append, n8783193_c8_prefix110, n8783193_c8_row110]

theorem n8783193_c8_row111 : (rowSolutions 8783193 8 111).length=0 := by decide +kernel
theorem n8783193_c8_prefix112 : (solutionPrefix 8783193 8 112).length=688 := by
  change (solutionPrefix 8783193 8 111 ++ rowSolutions 8783193 8 111).length=688
  rw [List.length_append, n8783193_c8_prefix111, n8783193_c8_row111]

theorem n8783193_c8_row112 : (rowSolutions 8783193 8 112).length=8 := by decide +kernel
theorem n8783193_c8_prefix113 : (solutionPrefix 8783193 8 113).length=696 := by
  change (solutionPrefix 8783193 8 112 ++ rowSolutions 8783193 8 112).length=696
  rw [List.length_append, n8783193_c8_prefix112, n8783193_c8_row112]

theorem n8783193_c8_row113 : (rowSolutions 8783193 8 113).length=0 := by decide +kernel
theorem n8783193_c8_prefix114 : (solutionPrefix 8783193 8 114).length=696 := by
  change (solutionPrefix 8783193 8 113 ++ rowSolutions 8783193 8 113).length=696
  rw [List.length_append, n8783193_c8_prefix113, n8783193_c8_row113]

theorem n8783193_c8_row114 : (rowSolutions 8783193 8 114).length=0 := by decide +kernel
theorem n8783193_c8_prefix115 : (solutionPrefix 8783193 8 115).length=696 := by
  change (solutionPrefix 8783193 8 114 ++ rowSolutions 8783193 8 114).length=696
  rw [List.length_append, n8783193_c8_prefix114, n8783193_c8_row114]

theorem n8783193_c8_row115 : (rowSolutions 8783193 8 115).length=8 := by decide +kernel
theorem n8783193_c8_prefix116 : (solutionPrefix 8783193 8 116).length=704 := by
  change (solutionPrefix 8783193 8 115 ++ rowSolutions 8783193 8 115).length=704
  rw [List.length_append, n8783193_c8_prefix115, n8783193_c8_row115]

theorem n8783193_c8_row116 : (rowSolutions 8783193 8 116).length=0 := by decide +kernel
theorem n8783193_c8_prefix117 : (solutionPrefix 8783193 8 117).length=704 := by
  change (solutionPrefix 8783193 8 116 ++ rowSolutions 8783193 8 116).length=704
  rw [List.length_append, n8783193_c8_prefix116, n8783193_c8_row116]

theorem n8783193_c8_row117 : (rowSolutions 8783193 8 117).length=32 := by decide +kernel
theorem n8783193_c8_prefix118 : (solutionPrefix 8783193 8 118).length=736 := by
  change (solutionPrefix 8783193 8 117 ++ rowSolutions 8783193 8 117).length=736
  rw [List.length_append, n8783193_c8_prefix117, n8783193_c8_row117]

theorem n8783193_c8_row118 : (rowSolutions 8783193 8 118).length=0 := by decide +kernel
theorem n8783193_c8_prefix119 : (solutionPrefix 8783193 8 119).length=736 := by
  change (solutionPrefix 8783193 8 118 ++ rowSolutions 8783193 8 118).length=736
  rw [List.length_append, n8783193_c8_prefix118, n8783193_c8_row118]

theorem n8783193_c8_row119 : (rowSolutions 8783193 8 119).length=0 := by decide +kernel
theorem n8783193_c8_prefix120 : (solutionPrefix 8783193 8 120).length=736 := by
  change (solutionPrefix 8783193 8 119 ++ rowSolutions 8783193 8 119).length=736
  rw [List.length_append, n8783193_c8_prefix119, n8783193_c8_row119]

theorem n8783193_c8_row120 : (rowSolutions 8783193 8 120).length=16 := by decide +kernel
theorem n8783193_c8_prefix121 : (solutionPrefix 8783193 8 121).length=752 := by
  change (solutionPrefix 8783193 8 120 ++ rowSolutions 8783193 8 120).length=752
  rw [List.length_append, n8783193_c8_prefix120, n8783193_c8_row120]

theorem n8783193_c8_row121 : (rowSolutions 8783193 8 121).length=0 := by decide +kernel
theorem n8783193_c8_prefix122 : (solutionPrefix 8783193 8 122).length=752 := by
  change (solutionPrefix 8783193 8 121 ++ rowSolutions 8783193 8 121).length=752
  rw [List.length_append, n8783193_c8_prefix121, n8783193_c8_row121]

theorem n8783193_c8_row122 : (rowSolutions 8783193 8 122).length=0 := by decide +kernel
theorem n8783193_c8_prefix123 : (solutionPrefix 8783193 8 123).length=752 := by
  change (solutionPrefix 8783193 8 122 ++ rowSolutions 8783193 8 122).length=752
  rw [List.length_append, n8783193_c8_prefix122, n8783193_c8_row122]

theorem n8783193_c8_row123 : (rowSolutions 8783193 8 123).length=0 := by decide +kernel
theorem n8783193_c8_prefix124 : (solutionPrefix 8783193 8 124).length=752 := by
  change (solutionPrefix 8783193 8 123 ++ rowSolutions 8783193 8 123).length=752
  rw [List.length_append, n8783193_c8_prefix123, n8783193_c8_row123]

theorem n8783193_c8_row124 : (rowSolutions 8783193 8 124).length=0 := by decide +kernel
theorem n8783193_c8_prefix125 : (solutionPrefix 8783193 8 125).length=752 := by
  change (solutionPrefix 8783193 8 124 ++ rowSolutions 8783193 8 124).length=752
  rw [List.length_append, n8783193_c8_prefix124, n8783193_c8_row124]

theorem n8783193_c8_row125 : (rowSolutions 8783193 8 125).length=8 := by decide +kernel
theorem n8783193_c8_prefix126 : (solutionPrefix 8783193 8 126).length=760 := by
  change (solutionPrefix 8783193 8 125 ++ rowSolutions 8783193 8 125).length=760
  rw [List.length_append, n8783193_c8_prefix125, n8783193_c8_row125]

theorem n8783193_c8_row126 : (rowSolutions 8783193 8 126).length=0 := by decide +kernel
theorem n8783193_c8_prefix127 : (solutionPrefix 8783193 8 127).length=760 := by
  change (solutionPrefix 8783193 8 126 ++ rowSolutions 8783193 8 126).length=760
  rw [List.length_append, n8783193_c8_prefix126, n8783193_c8_row126]

theorem n8783193_c8_row127 : (rowSolutions 8783193 8 127).length=0 := by decide +kernel
theorem n8783193_c8_prefix128 : (solutionPrefix 8783193 8 128).length=760 := by
  change (solutionPrefix 8783193 8 127 ++ rowSolutions 8783193 8 127).length=760
  rw [List.length_append, n8783193_c8_prefix127, n8783193_c8_row127]

theorem n8783193_c8_row128 : (rowSolutions 8783193 8 128).length=0 := by decide +kernel
theorem n8783193_c8_prefix129 : (solutionPrefix 8783193 8 129).length=760 := by
  change (solutionPrefix 8783193 8 128 ++ rowSolutions 8783193 8 128).length=760
  rw [List.length_append, n8783193_c8_prefix128, n8783193_c8_row128]

theorem n8783193_c8_row129 : (rowSolutions 8783193 8 129).length=0 := by decide +kernel
theorem n8783193_c8_prefix130 : (solutionPrefix 8783193 8 130).length=760 := by
  change (solutionPrefix 8783193 8 129 ++ rowSolutions 8783193 8 129).length=760
  rw [List.length_append, n8783193_c8_prefix129, n8783193_c8_row129]

theorem n8783193_c8_row130 : (rowSolutions 8783193 8 130).length=8 := by decide +kernel
theorem n8783193_c8_prefix131 : (solutionPrefix 8783193 8 131).length=768 := by
  change (solutionPrefix 8783193 8 130 ++ rowSolutions 8783193 8 130).length=768
  rw [List.length_append, n8783193_c8_prefix130, n8783193_c8_row130]

theorem n8783193_c8_row131 : (rowSolutions 8783193 8 131).length=0 := by decide +kernel
theorem n8783193_c8_prefix132 : (solutionPrefix 8783193 8 132).length=768 := by
  change (solutionPrefix 8783193 8 131 ++ rowSolutions 8783193 8 131).length=768
  rw [List.length_append, n8783193_c8_prefix131, n8783193_c8_row131]

theorem n8783193_c8_row132 : (rowSolutions 8783193 8 132).length=16 := by decide +kernel
theorem n8783193_c8_prefix133 : (solutionPrefix 8783193 8 133).length=784 := by
  change (solutionPrefix 8783193 8 132 ++ rowSolutions 8783193 8 132).length=784
  rw [List.length_append, n8783193_c8_prefix132, n8783193_c8_row132]

theorem n8783193_c8_row133 : (rowSolutions 8783193 8 133).length=0 := by decide +kernel
theorem n8783193_c8_prefix134 : (solutionPrefix 8783193 8 134).length=784 := by
  change (solutionPrefix 8783193 8 133 ++ rowSolutions 8783193 8 133).length=784
  rw [List.length_append, n8783193_c8_prefix133, n8783193_c8_row133]

theorem n8783193_c8_row134 : (rowSolutions 8783193 8 134).length=0 := by decide +kernel
theorem n8783193_c8_prefix135 : (solutionPrefix 8783193 8 135).length=784 := by
  change (solutionPrefix 8783193 8 134 ++ rowSolutions 8783193 8 134).length=784
  rw [List.length_append, n8783193_c8_prefix134, n8783193_c8_row134]

theorem n8783193_c8_row135 : (rowSolutions 8783193 8 135).length=16 := by decide +kernel
theorem n8783193_c8_prefix136 : (solutionPrefix 8783193 8 136).length=800 := by
  change (solutionPrefix 8783193 8 135 ++ rowSolutions 8783193 8 135).length=800
  rw [List.length_append, n8783193_c8_prefix135, n8783193_c8_row135]

theorem n8783193_c8_row136 : (rowSolutions 8783193 8 136).length=16 := by decide +kernel
theorem n8783193_c8_prefix137 : (solutionPrefix 8783193 8 137).length=816 := by
  change (solutionPrefix 8783193 8 136 ++ rowSolutions 8783193 8 136).length=816
  rw [List.length_append, n8783193_c8_prefix136, n8783193_c8_row136]

theorem n8783193_c8_row137 : (rowSolutions 8783193 8 137).length=0 := by decide +kernel
theorem n8783193_c8_prefix138 : (solutionPrefix 8783193 8 138).length=816 := by
  change (solutionPrefix 8783193 8 137 ++ rowSolutions 8783193 8 137).length=816
  rw [List.length_append, n8783193_c8_prefix137, n8783193_c8_row137]

theorem n8783193_c8_row138 : (rowSolutions 8783193 8 138).length=32 := by decide +kernel
theorem n8783193_c8_prefix139 : (solutionPrefix 8783193 8 139).length=848 := by
  change (solutionPrefix 8783193 8 138 ++ rowSolutions 8783193 8 138).length=848
  rw [List.length_append, n8783193_c8_prefix138, n8783193_c8_row138]

theorem n8783193_c8_row139 : (rowSolutions 8783193 8 139).length=0 := by decide +kernel
theorem n8783193_c8_prefix140 : (solutionPrefix 8783193 8 140).length=848 := by
  change (solutionPrefix 8783193 8 139 ++ rowSolutions 8783193 8 139).length=848
  rw [List.length_append, n8783193_c8_prefix139, n8783193_c8_row139]

theorem n8783193_c8_row140 : (rowSolutions 8783193 8 140).length=16 := by decide +kernel
theorem n8783193_c8_prefix141 : (solutionPrefix 8783193 8 141).length=864 := by
  change (solutionPrefix 8783193 8 140 ++ rowSolutions 8783193 8 140).length=864
  rw [List.length_append, n8783193_c8_prefix140, n8783193_c8_row140]

theorem n8783193_c8_row141 : (rowSolutions 8783193 8 141).length=0 := by decide +kernel
theorem n8783193_c8_prefix142 : (solutionPrefix 8783193 8 142).length=864 := by
  change (solutionPrefix 8783193 8 141 ++ rowSolutions 8783193 8 141).length=864
  rw [List.length_append, n8783193_c8_prefix141, n8783193_c8_row141]

theorem n8783193_c8_row142 : (rowSolutions 8783193 8 142).length=0 := by decide +kernel
theorem n8783193_c8_prefix143 : (solutionPrefix 8783193 8 143).length=864 := by
  change (solutionPrefix 8783193 8 142 ++ rowSolutions 8783193 8 142).length=864
  rw [List.length_append, n8783193_c8_prefix142, n8783193_c8_row142]

theorem n8783193_c8_row143 : (rowSolutions 8783193 8 143).length=8 := by decide +kernel
theorem n8783193_c8_prefix144 : (solutionPrefix 8783193 8 144).length=872 := by
  change (solutionPrefix 8783193 8 143 ++ rowSolutions 8783193 8 143).length=872
  rw [List.length_append, n8783193_c8_prefix143, n8783193_c8_row143]

theorem n8783193_c8_row144 : (rowSolutions 8783193 8 144).length=0 := by decide +kernel
theorem n8783193_c8_prefix145 : (solutionPrefix 8783193 8 145).length=872 := by
  change (solutionPrefix 8783193 8 144 ++ rowSolutions 8783193 8 144).length=872
  rw [List.length_append, n8783193_c8_prefix144, n8783193_c8_row144]

theorem n8783193_c8_row145 : (rowSolutions 8783193 8 145).length=0 := by decide +kernel
theorem n8783193_c8_prefix146 : (solutionPrefix 8783193 8 146).length=872 := by
  change (solutionPrefix 8783193 8 145 ++ rowSolutions 8783193 8 145).length=872
  rw [List.length_append, n8783193_c8_prefix145, n8783193_c8_row145]

theorem n8783193_c8_row146 : (rowSolutions 8783193 8 146).length=0 := by decide +kernel
theorem n8783193_c8_prefix147 : (solutionPrefix 8783193 8 147).length=872 := by
  change (solutionPrefix 8783193 8 146 ++ rowSolutions 8783193 8 146).length=872
  rw [List.length_append, n8783193_c8_prefix146, n8783193_c8_row146]

theorem n8783193_c8_row147 : (rowSolutions 8783193 8 147).length=16 := by decide +kernel
theorem n8783193_c8_prefix148 : (solutionPrefix 8783193 8 148).length=888 := by
  change (solutionPrefix 8783193 8 147 ++ rowSolutions 8783193 8 147).length=888
  rw [List.length_append, n8783193_c8_prefix147, n8783193_c8_row147]

theorem n8783193_c8_row148 : (rowSolutions 8783193 8 148).length=0 := by decide +kernel
theorem n8783193_c8_prefix149 : (solutionPrefix 8783193 8 149).length=888 := by
  change (solutionPrefix 8783193 8 148 ++ rowSolutions 8783193 8 148).length=888
  rw [List.length_append, n8783193_c8_prefix148, n8783193_c8_row148]

theorem n8783193_c8_row149 : (rowSolutions 8783193 8 149).length=0 := by decide +kernel
theorem n8783193_c8_prefix150 : (solutionPrefix 8783193 8 150).length=888 := by
  change (solutionPrefix 8783193 8 149 ++ rowSolutions 8783193 8 149).length=888
  rw [List.length_append, n8783193_c8_prefix149, n8783193_c8_row149]

theorem n8783193_c8_row150 : (rowSolutions 8783193 8 150).length=0 := by decide +kernel
theorem n8783193_c8_prefix151 : (solutionPrefix 8783193 8 151).length=888 := by
  change (solutionPrefix 8783193 8 150 ++ rowSolutions 8783193 8 150).length=888
  rw [List.length_append, n8783193_c8_prefix150, n8783193_c8_row150]

theorem n8783193_c8_row151 : (rowSolutions 8783193 8 151).length=0 := by decide +kernel
theorem n8783193_c8_prefix152 : (solutionPrefix 8783193 8 152).length=888 := by
  change (solutionPrefix 8783193 8 151 ++ rowSolutions 8783193 8 151).length=888
  rw [List.length_append, n8783193_c8_prefix151, n8783193_c8_row151]

theorem n8783193_c8_row152 : (rowSolutions 8783193 8 152).length=8 := by decide +kernel
theorem n8783193_c8_prefix153 : (solutionPrefix 8783193 8 153).length=896 := by
  change (solutionPrefix 8783193 8 152 ++ rowSolutions 8783193 8 152).length=896
  rw [List.length_append, n8783193_c8_prefix152, n8783193_c8_row152]

theorem n8783193_c8_row153 : (rowSolutions 8783193 8 153).length=16 := by decide +kernel
theorem n8783193_c8_prefix154 : (solutionPrefix 8783193 8 154).length=912 := by
  change (solutionPrefix 8783193 8 153 ++ rowSolutions 8783193 8 153).length=912
  rw [List.length_append, n8783193_c8_prefix153, n8783193_c8_row153]

theorem n8783193_c8_row154 : (rowSolutions 8783193 8 154).length=0 := by decide +kernel
theorem n8783193_c8_prefix155 : (solutionPrefix 8783193 8 155).length=912 := by
  change (solutionPrefix 8783193 8 154 ++ rowSolutions 8783193 8 154).length=912
  rw [List.length_append, n8783193_c8_prefix154, n8783193_c8_row154]

theorem n8783193_c8_row155 : (rowSolutions 8783193 8 155).length=0 := by decide +kernel
theorem n8783193_c8_prefix156 : (solutionPrefix 8783193 8 156).length=912 := by
  change (solutionPrefix 8783193 8 155 ++ rowSolutions 8783193 8 155).length=912
  rw [List.length_append, n8783193_c8_prefix155, n8783193_c8_row155]

theorem n8783193_c8_row156 : (rowSolutions 8783193 8 156).length=0 := by decide +kernel
theorem n8783193_c8_prefix157 : (solutionPrefix 8783193 8 157).length=912 := by
  change (solutionPrefix 8783193 8 156 ++ rowSolutions 8783193 8 156).length=912
  rw [List.length_append, n8783193_c8_prefix156, n8783193_c8_row156]

theorem n8783193_c8_row157 : (rowSolutions 8783193 8 157).length=0 := by decide +kernel
theorem n8783193_c8_prefix158 : (solutionPrefix 8783193 8 158).length=912 := by
  change (solutionPrefix 8783193 8 157 ++ rowSolutions 8783193 8 157).length=912
  rw [List.length_append, n8783193_c8_prefix157, n8783193_c8_row157]

theorem n8783193_c8_row158 : (rowSolutions 8783193 8 158).length=8 := by decide +kernel
theorem n8783193_c8_prefix159 : (solutionPrefix 8783193 8 159).length=920 := by
  change (solutionPrefix 8783193 8 158 ++ rowSolutions 8783193 8 158).length=920
  rw [List.length_append, n8783193_c8_prefix158, n8783193_c8_row158]

theorem n8783193_c8_row159 : (rowSolutions 8783193 8 159).length=0 := by decide +kernel
theorem n8783193_c8_prefix160 : (solutionPrefix 8783193 8 160).length=920 := by
  change (solutionPrefix 8783193 8 159 ++ rowSolutions 8783193 8 159).length=920
  rw [List.length_append, n8783193_c8_prefix159, n8783193_c8_row159]

theorem n8783193_c8_row160 : (rowSolutions 8783193 8 160).length=0 := by decide +kernel
theorem n8783193_c8_prefix161 : (solutionPrefix 8783193 8 161).length=920 := by
  change (solutionPrefix 8783193 8 160 ++ rowSolutions 8783193 8 160).length=920
  rw [List.length_append, n8783193_c8_prefix160, n8783193_c8_row160]

theorem n8783193_c8_row161 : (rowSolutions 8783193 8 161).length=0 := by decide +kernel
theorem n8783193_c8_prefix162 : (solutionPrefix 8783193 8 162).length=920 := by
  change (solutionPrefix 8783193 8 161 ++ rowSolutions 8783193 8 161).length=920
  rw [List.length_append, n8783193_c8_prefix161, n8783193_c8_row161]

theorem n8783193_c8_row162 : (rowSolutions 8783193 8 162).length=0 := by decide +kernel
theorem n8783193_c8_prefix163 : (solutionPrefix 8783193 8 163).length=920 := by
  change (solutionPrefix 8783193 8 162 ++ rowSolutions 8783193 8 162).length=920
  rw [List.length_append, n8783193_c8_prefix162, n8783193_c8_row162]

theorem n8783193_c8_row163 : (rowSolutions 8783193 8 163).length=8 := by decide +kernel
theorem n8783193_c8_prefix164 : (solutionPrefix 8783193 8 164).length=928 := by
  change (solutionPrefix 8783193 8 163 ++ rowSolutions 8783193 8 163).length=928
  rw [List.length_append, n8783193_c8_prefix163, n8783193_c8_row163]

theorem n8783193_c8_row164 : (rowSolutions 8783193 8 164).length=16 := by decide +kernel
theorem n8783193_c8_prefix165 : (solutionPrefix 8783193 8 165).length=944 := by
  change (solutionPrefix 8783193 8 164 ++ rowSolutions 8783193 8 164).length=944
  rw [List.length_append, n8783193_c8_prefix164, n8783193_c8_row164]

theorem n8783193_c8_row165 : (rowSolutions 8783193 8 165).length=16 := by decide +kernel
theorem n8783193_c8_prefix166 : (solutionPrefix 8783193 8 166).length=960 := by
  change (solutionPrefix 8783193 8 165 ++ rowSolutions 8783193 8 165).length=960
  rw [List.length_append, n8783193_c8_prefix165, n8783193_c8_row165]

theorem n8783193_c8_row166 : (rowSolutions 8783193 8 166).length=0 := by decide +kernel
theorem n8783193_c8_prefix167 : (solutionPrefix 8783193 8 167).length=960 := by
  change (solutionPrefix 8783193 8 166 ++ rowSolutions 8783193 8 166).length=960
  rw [List.length_append, n8783193_c8_prefix166, n8783193_c8_row166]

theorem n8783193_c8_row167 : (rowSolutions 8783193 8 167).length=16 := by decide +kernel
theorem n8783193_c8_prefix168 : (solutionPrefix 8783193 8 168).length=976 := by
  change (solutionPrefix 8783193 8 167 ++ rowSolutions 8783193 8 167).length=976
  rw [List.length_append, n8783193_c8_prefix167, n8783193_c8_row167]

theorem n8783193_c8_row168 : (rowSolutions 8783193 8 168).length=16 := by decide +kernel
theorem n8783193_c8_prefix169 : (solutionPrefix 8783193 8 169).length=992 := by
  change (solutionPrefix 8783193 8 168 ++ rowSolutions 8783193 8 168).length=992
  rw [List.length_append, n8783193_c8_prefix168, n8783193_c8_row168]

theorem n8783193_c8_row169 : (rowSolutions 8783193 8 169).length=0 := by decide +kernel
theorem n8783193_c8_prefix170 : (solutionPrefix 8783193 8 170).length=992 := by
  change (solutionPrefix 8783193 8 169 ++ rowSolutions 8783193 8 169).length=992
  rw [List.length_append, n8783193_c8_prefix169, n8783193_c8_row169]

theorem n8783193_c8_row170 : (rowSolutions 8783193 8 170).length=8 := by decide +kernel
theorem n8783193_c8_prefix171 : (solutionPrefix 8783193 8 171).length=1000 := by
  change (solutionPrefix 8783193 8 170 ++ rowSolutions 8783193 8 170).length=1000
  rw [List.length_append, n8783193_c8_prefix170, n8783193_c8_row170]

theorem n8783193_c8_row171 : (rowSolutions 8783193 8 171).length=0 := by decide +kernel
theorem n8783193_c8_prefix172 : (solutionPrefix 8783193 8 172).length=1000 := by
  change (solutionPrefix 8783193 8 171 ++ rowSolutions 8783193 8 171).length=1000
  rw [List.length_append, n8783193_c8_prefix171, n8783193_c8_row171]

theorem n8783193_c8_row172 : (rowSolutions 8783193 8 172).length=8 := by decide +kernel
theorem n8783193_c8_prefix173 : (solutionPrefix 8783193 8 173).length=1008 := by
  change (solutionPrefix 8783193 8 172 ++ rowSolutions 8783193 8 172).length=1008
  rw [List.length_append, n8783193_c8_prefix172, n8783193_c8_row172]

theorem n8783193_c8_row173 : (rowSolutions 8783193 8 173).length=0 := by decide +kernel
theorem n8783193_c8_prefix174 : (solutionPrefix 8783193 8 174).length=1008 := by
  change (solutionPrefix 8783193 8 173 ++ rowSolutions 8783193 8 173).length=1008
  rw [List.length_append, n8783193_c8_prefix173, n8783193_c8_row173]

theorem n8783193_c8_row174 : (rowSolutions 8783193 8 174).length=0 := by decide +kernel
theorem n8783193_c8_prefix175 : (solutionPrefix 8783193 8 175).length=1008 := by
  change (solutionPrefix 8783193 8 174 ++ rowSolutions 8783193 8 174).length=1008
  rw [List.length_append, n8783193_c8_prefix174, n8783193_c8_row174]

theorem n8783193_c8_row175 : (rowSolutions 8783193 8 175).length=8 := by decide +kernel
theorem n8783193_c8_prefix176 : (solutionPrefix 8783193 8 176).length=1016 := by
  change (solutionPrefix 8783193 8 175 ++ rowSolutions 8783193 8 175).length=1016
  rw [List.length_append, n8783193_c8_prefix175, n8783193_c8_row175]

theorem n8783193_c8_row176 : (rowSolutions 8783193 8 176).length=0 := by decide +kernel
theorem n8783193_c8_prefix177 : (solutionPrefix 8783193 8 177).length=1016 := by
  change (solutionPrefix 8783193 8 176 ++ rowSolutions 8783193 8 176).length=1016
  rw [List.length_append, n8783193_c8_prefix176, n8783193_c8_row176]

theorem n8783193_c8_row177 : (rowSolutions 8783193 8 177).length=32 := by decide +kernel
theorem n8783193_c8_prefix178 : (solutionPrefix 8783193 8 178).length=1048 := by
  change (solutionPrefix 8783193 8 177 ++ rowSolutions 8783193 8 177).length=1048
  rw [List.length_append, n8783193_c8_prefix177, n8783193_c8_row177]

theorem n8783193_c8_row178 : (rowSolutions 8783193 8 178).length=0 := by decide +kernel
theorem n8783193_c8_prefix179 : (solutionPrefix 8783193 8 179).length=1048 := by
  change (solutionPrefix 8783193 8 178 ++ rowSolutions 8783193 8 178).length=1048
  rw [List.length_append, n8783193_c8_prefix178, n8783193_c8_row178]

theorem n8783193_c8_row179 : (rowSolutions 8783193 8 179).length=0 := by decide +kernel
theorem n8783193_c8_prefix180 : (solutionPrefix 8783193 8 180).length=1048 := by
  change (solutionPrefix 8783193 8 179 ++ rowSolutions 8783193 8 179).length=1048
  rw [List.length_append, n8783193_c8_prefix179, n8783193_c8_row179]

theorem n8783193_c8_row180 : (rowSolutions 8783193 8 180).length=0 := by decide +kernel
theorem n8783193_c8_prefix181 : (solutionPrefix 8783193 8 181).length=1048 := by
  change (solutionPrefix 8783193 8 180 ++ rowSolutions 8783193 8 180).length=1048
  rw [List.length_append, n8783193_c8_prefix180, n8783193_c8_row180]

theorem n8783193_c8_row181 : (rowSolutions 8783193 8 181).length=0 := by decide +kernel
theorem n8783193_c8_prefix182 : (solutionPrefix 8783193 8 182).length=1048 := by
  change (solutionPrefix 8783193 8 181 ++ rowSolutions 8783193 8 181).length=1048
  rw [List.length_append, n8783193_c8_prefix181, n8783193_c8_row181]

theorem n8783193_c8_row182 : (rowSolutions 8783193 8 182).length=0 := by decide +kernel
theorem n8783193_c8_prefix183 : (solutionPrefix 8783193 8 183).length=1048 := by
  change (solutionPrefix 8783193 8 182 ++ rowSolutions 8783193 8 182).length=1048
  rw [List.length_append, n8783193_c8_prefix182, n8783193_c8_row182]

theorem n8783193_c8_row183 : (rowSolutions 8783193 8 183).length=32 := by decide +kernel
theorem n8783193_c8_prefix184 : (solutionPrefix 8783193 8 184).length=1080 := by
  change (solutionPrefix 8783193 8 183 ++ rowSolutions 8783193 8 183).length=1080
  rw [List.length_append, n8783193_c8_prefix183, n8783193_c8_row183]

theorem n8783193_c8_row184 : (rowSolutions 8783193 8 184).length=0 := by decide +kernel
theorem n8783193_c8_prefix185 : (solutionPrefix 8783193 8 185).length=1080 := by
  change (solutionPrefix 8783193 8 184 ++ rowSolutions 8783193 8 184).length=1080
  rw [List.length_append, n8783193_c8_prefix184, n8783193_c8_row184]

theorem n8783193_c8_row185 : (rowSolutions 8783193 8 185).length=32 := by decide +kernel
theorem n8783193_c8_prefix186 : (solutionPrefix 8783193 8 186).length=1112 := by
  change (solutionPrefix 8783193 8 185 ++ rowSolutions 8783193 8 185).length=1112
  rw [List.length_append, n8783193_c8_prefix185, n8783193_c8_row185]

theorem n8783193_c8_row186 : (rowSolutions 8783193 8 186).length=0 := by decide +kernel
theorem n8783193_c8_prefix187 : (solutionPrefix 8783193 8 187).length=1112 := by
  change (solutionPrefix 8783193 8 186 ++ rowSolutions 8783193 8 186).length=1112
  rw [List.length_append, n8783193_c8_prefix186, n8783193_c8_row186]

theorem n8783193_c8_row187 : (rowSolutions 8783193 8 187).length=16 := by decide +kernel
theorem n8783193_c8_prefix188 : (solutionPrefix 8783193 8 188).length=1128 := by
  change (solutionPrefix 8783193 8 187 ++ rowSolutions 8783193 8 187).length=1128
  rw [List.length_append, n8783193_c8_prefix187, n8783193_c8_row187]

theorem n8783193_c8_row188 : (rowSolutions 8783193 8 188).length=16 := by decide +kernel
theorem n8783193_c8_prefix189 : (solutionPrefix 8783193 8 189).length=1144 := by
  change (solutionPrefix 8783193 8 188 ++ rowSolutions 8783193 8 188).length=1144
  rw [List.length_append, n8783193_c8_prefix188, n8783193_c8_row188]

theorem n8783193_c8_row189 : (rowSolutions 8783193 8 189).length=32 := by decide +kernel
theorem n8783193_c8_prefix190 : (solutionPrefix 8783193 8 190).length=1176 := by
  change (solutionPrefix 8783193 8 189 ++ rowSolutions 8783193 8 189).length=1176
  rw [List.length_append, n8783193_c8_prefix189, n8783193_c8_row189]

theorem n8783193_c8_row190 : (rowSolutions 8783193 8 190).length=0 := by decide +kernel
theorem n8783193_c8_prefix191 : (solutionPrefix 8783193 8 191).length=1176 := by
  change (solutionPrefix 8783193 8 190 ++ rowSolutions 8783193 8 190).length=1176
  rw [List.length_append, n8783193_c8_prefix190, n8783193_c8_row190]

theorem n8783193_c8_row191 : (rowSolutions 8783193 8 191).length=0 := by decide +kernel
theorem n8783193_c8_prefix192 : (solutionPrefix 8783193 8 192).length=1176 := by
  change (solutionPrefix 8783193 8 191 ++ rowSolutions 8783193 8 191).length=1176
  rw [List.length_append, n8783193_c8_prefix191, n8783193_c8_row191]

theorem n8783193_c8_row192 : (rowSolutions 8783193 8 192).length=0 := by decide +kernel
theorem n8783193_c8_prefix193 : (solutionPrefix 8783193 8 193).length=1176 := by
  change (solutionPrefix 8783193 8 192 ++ rowSolutions 8783193 8 192).length=1176
  rw [List.length_append, n8783193_c8_prefix192, n8783193_c8_row192]

theorem n8783193_c8_row193 : (rowSolutions 8783193 8 193).length=8 := by decide +kernel
theorem n8783193_c8_prefix194 : (solutionPrefix 8783193 8 194).length=1184 := by
  change (solutionPrefix 8783193 8 193 ++ rowSolutions 8783193 8 193).length=1184
  rw [List.length_append, n8783193_c8_prefix193, n8783193_c8_row193]

theorem n8783193_c8_row194 : (rowSolutions 8783193 8 194).length=0 := by decide +kernel
theorem n8783193_c8_prefix195 : (solutionPrefix 8783193 8 195).length=1184 := by
  change (solutionPrefix 8783193 8 194 ++ rowSolutions 8783193 8 194).length=1184
  rw [List.length_append, n8783193_c8_prefix194, n8783193_c8_row194]

theorem n8783193_c8_row195 : (rowSolutions 8783193 8 195).length=0 := by decide +kernel
theorem n8783193_c8_prefix196 : (solutionPrefix 8783193 8 196).length=1184 := by
  change (solutionPrefix 8783193 8 195 ++ rowSolutions 8783193 8 195).length=1184
  rw [List.length_append, n8783193_c8_prefix195, n8783193_c8_row195]

theorem n8783193_c8_row196 : (rowSolutions 8783193 8 196).length=0 := by decide +kernel
theorem n8783193_c8_prefix197 : (solutionPrefix 8783193 8 197).length=1184 := by
  change (solutionPrefix 8783193 8 196 ++ rowSolutions 8783193 8 196).length=1184
  rw [List.length_append, n8783193_c8_prefix196, n8783193_c8_row196]

theorem n8783193_c8_row197 : (rowSolutions 8783193 8 197).length=8 := by decide +kernel
theorem n8783193_c8_prefix198 : (solutionPrefix 8783193 8 198).length=1192 := by
  change (solutionPrefix 8783193 8 197 ++ rowSolutions 8783193 8 197).length=1192
  rw [List.length_append, n8783193_c8_prefix197, n8783193_c8_row197]

theorem n8783193_c8_row198 : (rowSolutions 8783193 8 198).length=0 := by decide +kernel
theorem n8783193_c8_prefix199 : (solutionPrefix 8783193 8 199).length=1192 := by
  change (solutionPrefix 8783193 8 198 ++ rowSolutions 8783193 8 198).length=1192
  rw [List.length_append, n8783193_c8_prefix198, n8783193_c8_row198]

theorem n8783193_c8_row199 : (rowSolutions 8783193 8 199).length=0 := by decide +kernel
theorem n8783193_c8_prefix200 : (solutionPrefix 8783193 8 200).length=1192 := by
  change (solutionPrefix 8783193 8 199 ++ rowSolutions 8783193 8 199).length=1192
  rw [List.length_append, n8783193_c8_prefix199, n8783193_c8_row199]

theorem n8783193_c8_row200 : (rowSolutions 8783193 8 200).length=8 := by decide +kernel
theorem n8783193_c8_prefix201 : (solutionPrefix 8783193 8 201).length=1200 := by
  change (solutionPrefix 8783193 8 200 ++ rowSolutions 8783193 8 200).length=1200
  rw [List.length_append, n8783193_c8_prefix200, n8783193_c8_row200]

theorem n8783193_c8_row201 : (rowSolutions 8783193 8 201).length=0 := by decide +kernel
theorem n8783193_c8_prefix202 : (solutionPrefix 8783193 8 202).length=1200 := by
  change (solutionPrefix 8783193 8 201 ++ rowSolutions 8783193 8 201).length=1200
  rw [List.length_append, n8783193_c8_prefix201, n8783193_c8_row201]

theorem n8783193_c8_row202 : (rowSolutions 8783193 8 202).length=8 := by decide +kernel
theorem n8783193_c8_prefix203 : (solutionPrefix 8783193 8 203).length=1208 := by
  change (solutionPrefix 8783193 8 202 ++ rowSolutions 8783193 8 202).length=1208
  rw [List.length_append, n8783193_c8_prefix202, n8783193_c8_row202]

theorem n8783193_c8_row203 : (rowSolutions 8783193 8 203).length=16 := by decide +kernel
theorem n8783193_c8_prefix204 : (solutionPrefix 8783193 8 204).length=1224 := by
  change (solutionPrefix 8783193 8 203 ++ rowSolutions 8783193 8 203).length=1224
  rw [List.length_append, n8783193_c8_prefix203, n8783193_c8_row203]

theorem n8783193_c8_row204 : (rowSolutions 8783193 8 204).length=0 := by decide +kernel
theorem n8783193_c8_prefix205 : (solutionPrefix 8783193 8 205).length=1224 := by
  change (solutionPrefix 8783193 8 204 ++ rowSolutions 8783193 8 204).length=1224
  rw [List.length_append, n8783193_c8_prefix204, n8783193_c8_row204]

theorem n8783193_c8_row205 : (rowSolutions 8783193 8 205).length=16 := by decide +kernel
theorem n8783193_c8_prefix206 : (solutionPrefix 8783193 8 206).length=1240 := by
  change (solutionPrefix 8783193 8 205 ++ rowSolutions 8783193 8 205).length=1240
  rw [List.length_append, n8783193_c8_prefix205, n8783193_c8_row205]

theorem n8783193_c8_row206 : (rowSolutions 8783193 8 206).length=0 := by decide +kernel
theorem n8783193_c8_prefix207 : (solutionPrefix 8783193 8 207).length=1240 := by
  change (solutionPrefix 8783193 8 206 ++ rowSolutions 8783193 8 206).length=1240
  rw [List.length_append, n8783193_c8_prefix206, n8783193_c8_row206]

theorem n8783193_c8_row207 : (rowSolutions 8783193 8 207).length=0 := by decide +kernel
theorem n8783193_c8_prefix208 : (solutionPrefix 8783193 8 208).length=1240 := by
  change (solutionPrefix 8783193 8 207 ++ rowSolutions 8783193 8 207).length=1240
  rw [List.length_append, n8783193_c8_prefix207, n8783193_c8_row207]

theorem n8783193_c8_row208 : (rowSolutions 8783193 8 208).length=8 := by decide +kernel
theorem n8783193_c8_prefix209 : (solutionPrefix 8783193 8 209).length=1248 := by
  change (solutionPrefix 8783193 8 208 ++ rowSolutions 8783193 8 208).length=1248
  rw [List.length_append, n8783193_c8_prefix208, n8783193_c8_row208]

theorem n8783193_c8_row209 : (rowSolutions 8783193 8 209).length=0 := by decide +kernel
theorem n8783193_c8_prefix210 : (solutionPrefix 8783193 8 210).length=1248 := by
  change (solutionPrefix 8783193 8 209 ++ rowSolutions 8783193 8 209).length=1248
  rw [List.length_append, n8783193_c8_prefix209, n8783193_c8_row209]

theorem n8783193_c8_row210 : (rowSolutions 8783193 8 210).length=32 := by decide +kernel
theorem n8783193_c8_prefix211 : (solutionPrefix 8783193 8 211).length=1280 := by
  change (solutionPrefix 8783193 8 210 ++ rowSolutions 8783193 8 210).length=1280
  rw [List.length_append, n8783193_c8_prefix210, n8783193_c8_row210]

theorem n8783193_c8_row211 : (rowSolutions 8783193 8 211).length=8 := by decide +kernel
theorem n8783193_c8_prefix212 : (solutionPrefix 8783193 8 212).length=1288 := by
  change (solutionPrefix 8783193 8 211 ++ rowSolutions 8783193 8 211).length=1288
  rw [List.length_append, n8783193_c8_prefix211, n8783193_c8_row211]

theorem n8783193_c8_row212 : (rowSolutions 8783193 8 212).length=0 := by decide +kernel
theorem n8783193_c8_prefix213 : (solutionPrefix 8783193 8 213).length=1288 := by
  change (solutionPrefix 8783193 8 212 ++ rowSolutions 8783193 8 212).length=1288
  rw [List.length_append, n8783193_c8_prefix212, n8783193_c8_row212]

theorem n8783193_c8_row213 : (rowSolutions 8783193 8 213).length=0 := by decide +kernel
theorem n8783193_c8_prefix214 : (solutionPrefix 8783193 8 214).length=1288 := by
  change (solutionPrefix 8783193 8 213 ++ rowSolutions 8783193 8 213).length=1288
  rw [List.length_append, n8783193_c8_prefix213, n8783193_c8_row213]

theorem n8783193_c8_row214 : (rowSolutions 8783193 8 214).length=0 := by decide +kernel
theorem n8783193_c8_prefix215 : (solutionPrefix 8783193 8 215).length=1288 := by
  change (solutionPrefix 8783193 8 214 ++ rowSolutions 8783193 8 214).length=1288
  rw [List.length_append, n8783193_c8_prefix214, n8783193_c8_row214]

theorem n8783193_c8_row215 : (rowSolutions 8783193 8 215).length=0 := by decide +kernel
theorem n8783193_c8_prefix216 : (solutionPrefix 8783193 8 216).length=1288 := by
  change (solutionPrefix 8783193 8 215 ++ rowSolutions 8783193 8 215).length=1288
  rw [List.length_append, n8783193_c8_prefix215, n8783193_c8_row215]

theorem n8783193_c8_row216 : (rowSolutions 8783193 8 216).length=0 := by decide +kernel
theorem n8783193_c8_prefix217 : (solutionPrefix 8783193 8 217).length=1288 := by
  change (solutionPrefix 8783193 8 216 ++ rowSolutions 8783193 8 216).length=1288
  rw [List.length_append, n8783193_c8_prefix216, n8783193_c8_row216]

theorem n8783193_c8_row217 : (rowSolutions 8783193 8 217).length=8 := by decide +kernel
theorem n8783193_c8_prefix218 : (solutionPrefix 8783193 8 218).length=1296 := by
  change (solutionPrefix 8783193 8 217 ++ rowSolutions 8783193 8 217).length=1296
  rw [List.length_append, n8783193_c8_prefix217, n8783193_c8_row217]

theorem n8783193_c8_row218 : (rowSolutions 8783193 8 218).length=0 := by decide +kernel
theorem n8783193_c8_prefix219 : (solutionPrefix 8783193 8 219).length=1296 := by
  change (solutionPrefix 8783193 8 218 ++ rowSolutions 8783193 8 218).length=1296
  rw [List.length_append, n8783193_c8_prefix218, n8783193_c8_row218]

theorem n8783193_c8_row219 : (rowSolutions 8783193 8 219).length=0 := by decide +kernel
theorem n8783193_c8_prefix220 : (solutionPrefix 8783193 8 220).length=1296 := by
  change (solutionPrefix 8783193 8 219 ++ rowSolutions 8783193 8 219).length=1296
  rw [List.length_append, n8783193_c8_prefix219, n8783193_c8_row219]

theorem n8783193_c8_row220 : (rowSolutions 8783193 8 220).length=0 := by decide +kernel
theorem n8783193_c8_prefix221 : (solutionPrefix 8783193 8 221).length=1296 := by
  change (solutionPrefix 8783193 8 220 ++ rowSolutions 8783193 8 220).length=1296
  rw [List.length_append, n8783193_c8_prefix220, n8783193_c8_row220]

theorem n8783193_c8_row221 : (rowSolutions 8783193 8 221).length=0 := by decide +kernel
theorem n8783193_c8_prefix222 : (solutionPrefix 8783193 8 222).length=1296 := by
  change (solutionPrefix 8783193 8 221 ++ rowSolutions 8783193 8 221).length=1296
  rw [List.length_append, n8783193_c8_prefix221, n8783193_c8_row221]

theorem n8783193_c8_row222 : (rowSolutions 8783193 8 222).length=32 := by decide +kernel
theorem n8783193_c8_prefix223 : (solutionPrefix 8783193 8 223).length=1328 := by
  change (solutionPrefix 8783193 8 222 ++ rowSolutions 8783193 8 222).length=1328
  rw [List.length_append, n8783193_c8_prefix222, n8783193_c8_row222]

theorem n8783193_c8_row223 : (rowSolutions 8783193 8 223).length=16 := by decide +kernel
theorem n8783193_c8_prefix224 : (solutionPrefix 8783193 8 224).length=1344 := by
  change (solutionPrefix 8783193 8 223 ++ rowSolutions 8783193 8 223).length=1344
  rw [List.length_append, n8783193_c8_prefix223, n8783193_c8_row223]

theorem n8783193_c8_row224 : (rowSolutions 8783193 8 224).length=0 := by decide +kernel
theorem n8783193_c8_prefix225 : (solutionPrefix 8783193 8 225).length=1344 := by
  change (solutionPrefix 8783193 8 224 ++ rowSolutions 8783193 8 224).length=1344
  rw [List.length_append, n8783193_c8_prefix224, n8783193_c8_row224]

theorem n8783193_c8_row225 : (rowSolutions 8783193 8 225).length=32 := by decide +kernel
theorem n8783193_c8_prefix226 : (solutionPrefix 8783193 8 226).length=1376 := by
  change (solutionPrefix 8783193 8 225 ++ rowSolutions 8783193 8 225).length=1376
  rw [List.length_append, n8783193_c8_prefix225, n8783193_c8_row225]

theorem n8783193_c8_row226 : (rowSolutions 8783193 8 226).length=0 := by decide +kernel
theorem n8783193_c8_prefix227 : (solutionPrefix 8783193 8 227).length=1376 := by
  change (solutionPrefix 8783193 8 226 ++ rowSolutions 8783193 8 226).length=1376
  rw [List.length_append, n8783193_c8_prefix226, n8783193_c8_row226]

theorem n8783193_c8_row227 : (rowSolutions 8783193 8 227).length=0 := by decide +kernel
theorem n8783193_c8_prefix228 : (solutionPrefix 8783193 8 228).length=1376 := by
  change (solutionPrefix 8783193 8 227 ++ rowSolutions 8783193 8 227).length=1376
  rw [List.length_append, n8783193_c8_prefix227, n8783193_c8_row227]

theorem n8783193_c8_row228 : (rowSolutions 8783193 8 228).length=64 := by decide +kernel
theorem n8783193_c8_prefix229 : (solutionPrefix 8783193 8 229).length=1440 := by
  change (solutionPrefix 8783193 8 228 ++ rowSolutions 8783193 8 228).length=1440
  rw [List.length_append, n8783193_c8_prefix228, n8783193_c8_row228]

theorem n8783193_c8_row229 : (rowSolutions 8783193 8 229).length=0 := by decide +kernel
theorem n8783193_c8_prefix230 : (solutionPrefix 8783193 8 230).length=1440 := by
  change (solutionPrefix 8783193 8 229 ++ rowSolutions 8783193 8 229).length=1440
  rw [List.length_append, n8783193_c8_prefix229, n8783193_c8_row229]

theorem n8783193_c8_row230 : (rowSolutions 8783193 8 230).length=8 := by decide +kernel
theorem n8783193_c8_prefix231 : (solutionPrefix 8783193 8 231).length=1448 := by
  change (solutionPrefix 8783193 8 230 ++ rowSolutions 8783193 8 230).length=1448
  rw [List.length_append, n8783193_c8_prefix230, n8783193_c8_row230]

theorem n8783193_c8_row231 : (rowSolutions 8783193 8 231).length=0 := by decide +kernel
theorem n8783193_c8_prefix232 : (solutionPrefix 8783193 8 232).length=1448 := by
  change (solutionPrefix 8783193 8 231 ++ rowSolutions 8783193 8 231).length=1448
  rw [List.length_append, n8783193_c8_prefix231, n8783193_c8_row231]

theorem n8783193_c8_row232 : (rowSolutions 8783193 8 232).length=8 := by decide +kernel
theorem n8783193_c8_prefix233 : (solutionPrefix 8783193 8 233).length=1456 := by
  change (solutionPrefix 8783193 8 232 ++ rowSolutions 8783193 8 232).length=1456
  rw [List.length_append, n8783193_c8_prefix232, n8783193_c8_row232]

theorem n8783193_c8_row233 : (rowSolutions 8783193 8 233).length=8 := by decide +kernel
theorem n8783193_c8_prefix234 : (solutionPrefix 8783193 8 234).length=1464 := by
  change (solutionPrefix 8783193 8 233 ++ rowSolutions 8783193 8 233).length=1464
  rw [List.length_append, n8783193_c8_prefix233, n8783193_c8_row233]

theorem n8783193_c8_row234 : (rowSolutions 8783193 8 234).length=0 := by decide +kernel
theorem n8783193_c8_prefix235 : (solutionPrefix 8783193 8 235).length=1464 := by
  change (solutionPrefix 8783193 8 234 ++ rowSolutions 8783193 8 234).length=1464
  rw [List.length_append, n8783193_c8_prefix234, n8783193_c8_row234]

theorem n8783193_c8_row235 : (rowSolutions 8783193 8 235).length=8 := by decide +kernel
theorem n8783193_c8_prefix236 : (solutionPrefix 8783193 8 236).length=1472 := by
  change (solutionPrefix 8783193 8 235 ++ rowSolutions 8783193 8 235).length=1472
  rw [List.length_append, n8783193_c8_prefix235, n8783193_c8_row235]

theorem n8783193_c8_row236 : (rowSolutions 8783193 8 236).length=0 := by decide +kernel
theorem n8783193_c8_prefix237 : (solutionPrefix 8783193 8 237).length=1472 := by
  change (solutionPrefix 8783193 8 236 ++ rowSolutions 8783193 8 236).length=1472
  rw [List.length_append, n8783193_c8_prefix236, n8783193_c8_row236]

theorem n8783193_c8_row237 : (rowSolutions 8783193 8 237).length=0 := by decide +kernel
theorem n8783193_c8_prefix238 : (solutionPrefix 8783193 8 238).length=1472 := by
  change (solutionPrefix 8783193 8 237 ++ rowSolutions 8783193 8 237).length=1472
  rw [List.length_append, n8783193_c8_prefix237, n8783193_c8_row237]

theorem n8783193_c8_row238 : (rowSolutions 8783193 8 238).length=0 := by decide +kernel
theorem n8783193_c8_prefix239 : (solutionPrefix 8783193 8 239).length=1472 := by
  change (solutionPrefix 8783193 8 238 ++ rowSolutions 8783193 8 238).length=1472
  rw [List.length_append, n8783193_c8_prefix238, n8783193_c8_row238]

theorem n8783193_c8_row239 : (rowSolutions 8783193 8 239).length=8 := by decide +kernel
theorem n8783193_c8_prefix240 : (solutionPrefix 8783193 8 240).length=1480 := by
  change (solutionPrefix 8783193 8 239 ++ rowSolutions 8783193 8 239).length=1480
  rw [List.length_append, n8783193_c8_prefix239, n8783193_c8_row239]

theorem n8783193_c8_row240 : (rowSolutions 8783193 8 240).length=0 := by decide +kernel
theorem n8783193_c8_prefix241 : (solutionPrefix 8783193 8 241).length=1480 := by
  change (solutionPrefix 8783193 8 240 ++ rowSolutions 8783193 8 240).length=1480
  rw [List.length_append, n8783193_c8_prefix240, n8783193_c8_row240]

theorem n8783193_c8_row241 : (rowSolutions 8783193 8 241).length=0 := by decide +kernel
theorem n8783193_c8_prefix242 : (solutionPrefix 8783193 8 242).length=1480 := by
  change (solutionPrefix 8783193 8 241 ++ rowSolutions 8783193 8 241).length=1480
  rw [List.length_append, n8783193_c8_prefix241, n8783193_c8_row241]

theorem n8783193_c8_row242 : (rowSolutions 8783193 8 242).length=8 := by decide +kernel
theorem n8783193_c8_prefix243 : (solutionPrefix 8783193 8 243).length=1488 := by
  change (solutionPrefix 8783193 8 242 ++ rowSolutions 8783193 8 242).length=1488
  rw [List.length_append, n8783193_c8_prefix242, n8783193_c8_row242]

theorem n8783193_c8_row243 : (rowSolutions 8783193 8 243).length=16 := by decide +kernel
theorem n8783193_c8_prefix244 : (solutionPrefix 8783193 8 244).length=1504 := by
  change (solutionPrefix 8783193 8 243 ++ rowSolutions 8783193 8 243).length=1504
  rw [List.length_append, n8783193_c8_prefix243, n8783193_c8_row243]

theorem n8783193_c8_row244 : (rowSolutions 8783193 8 244).length=0 := by decide +kernel
theorem n8783193_c8_prefix245 : (solutionPrefix 8783193 8 245).length=1504 := by
  change (solutionPrefix 8783193 8 244 ++ rowSolutions 8783193 8 244).length=1504
  rw [List.length_append, n8783193_c8_prefix244, n8783193_c8_row244]

theorem n8783193_c8_row245 : (rowSolutions 8783193 8 245).length=8 := by decide +kernel
theorem n8783193_c8_prefix246 : (solutionPrefix 8783193 8 246).length=1512 := by
  change (solutionPrefix 8783193 8 245 ++ rowSolutions 8783193 8 245).length=1512
  rw [List.length_append, n8783193_c8_prefix245, n8783193_c8_row245]

theorem n8783193_c8_row246 : (rowSolutions 8783193 8 246).length=0 := by decide +kernel
theorem n8783193_c8_prefix247 : (solutionPrefix 8783193 8 247).length=1512 := by
  change (solutionPrefix 8783193 8 246 ++ rowSolutions 8783193 8 246).length=1512
  rw [List.length_append, n8783193_c8_prefix246, n8783193_c8_row246]

theorem n8783193_c8_row247 : (rowSolutions 8783193 8 247).length=8 := by decide +kernel
theorem n8783193_c8_prefix248 : (solutionPrefix 8783193 8 248).length=1520 := by
  change (solutionPrefix 8783193 8 247 ++ rowSolutions 8783193 8 247).length=1520
  rw [List.length_append, n8783193_c8_prefix247, n8783193_c8_row247]

theorem n8783193_c8_row248 : (rowSolutions 8783193 8 248).length=0 := by decide +kernel
theorem n8783193_c8_prefix249 : (solutionPrefix 8783193 8 249).length=1520 := by
  change (solutionPrefix 8783193 8 248 ++ rowSolutions 8783193 8 248).length=1520
  rw [List.length_append, n8783193_c8_prefix248, n8783193_c8_row248]

theorem n8783193_c8_row249 : (rowSolutions 8783193 8 249).length=0 := by decide +kernel
theorem n8783193_c8_prefix250 : (solutionPrefix 8783193 8 250).length=1520 := by
  change (solutionPrefix 8783193 8 249 ++ rowSolutions 8783193 8 249).length=1520
  rw [List.length_append, n8783193_c8_prefix249, n8783193_c8_row249]

theorem n8783193_c8_row250 : (rowSolutions 8783193 8 250).length=8 := by decide +kernel
theorem n8783193_c8_prefix251 : (solutionPrefix 8783193 8 251).length=1528 := by
  change (solutionPrefix 8783193 8 250 ++ rowSolutions 8783193 8 250).length=1528
  rw [List.length_append, n8783193_c8_prefix250, n8783193_c8_row250]

theorem n8783193_c8_row251 : (rowSolutions 8783193 8 251).length=0 := by decide +kernel
theorem n8783193_c8_prefix252 : (solutionPrefix 8783193 8 252).length=1528 := by
  change (solutionPrefix 8783193 8 251 ++ rowSolutions 8783193 8 251).length=1528
  rw [List.length_append, n8783193_c8_prefix251, n8783193_c8_row251]

theorem n8783193_c8_row252 : (rowSolutions 8783193 8 252).length=0 := by decide +kernel
theorem n8783193_c8_prefix253 : (solutionPrefix 8783193 8 253).length=1528 := by
  change (solutionPrefix 8783193 8 252 ++ rowSolutions 8783193 8 252).length=1528
  rw [List.length_append, n8783193_c8_prefix252, n8783193_c8_row252]

theorem n8783193_c8_row253 : (rowSolutions 8783193 8 253).length=0 := by decide +kernel
theorem n8783193_c8_prefix254 : (solutionPrefix 8783193 8 254).length=1528 := by
  change (solutionPrefix 8783193 8 253 ++ rowSolutions 8783193 8 253).length=1528
  rw [List.length_append, n8783193_c8_prefix253, n8783193_c8_row253]

theorem n8783193_c8_row254 : (rowSolutions 8783193 8 254).length=0 := by decide +kernel
theorem n8783193_c8_prefix255 : (solutionPrefix 8783193 8 255).length=1528 := by
  change (solutionPrefix 8783193 8 254 ++ rowSolutions 8783193 8 254).length=1528
  rw [List.length_append, n8783193_c8_prefix254, n8783193_c8_row254]

theorem n8783193_c8_row255 : (rowSolutions 8783193 8 255).length=0 := by decide +kernel
theorem n8783193_c8_prefix256 : (solutionPrefix 8783193 8 256).length=1528 := by
  change (solutionPrefix 8783193 8 255 ++ rowSolutions 8783193 8 255).length=1528
  rw [List.length_append, n8783193_c8_prefix255, n8783193_c8_row255]

theorem n8783193_c8_row256 : (rowSolutions 8783193 8 256).length=0 := by decide +kernel
theorem n8783193_c8_prefix257 : (solutionPrefix 8783193 8 257).length=1528 := by
  change (solutionPrefix 8783193 8 256 ++ rowSolutions 8783193 8 256).length=1528
  rw [List.length_append, n8783193_c8_prefix256, n8783193_c8_row256]

theorem n8783193_c8_row257 : (rowSolutions 8783193 8 257).length=8 := by decide +kernel
theorem n8783193_c8_prefix258 : (solutionPrefix 8783193 8 258).length=1536 := by
  change (solutionPrefix 8783193 8 257 ++ rowSolutions 8783193 8 257).length=1536
  rw [List.length_append, n8783193_c8_prefix257, n8783193_c8_row257]

theorem n8783193_c8_row258 : (rowSolutions 8783193 8 258).length=0 := by decide +kernel
theorem n8783193_c8_prefix259 : (solutionPrefix 8783193 8 259).length=1536 := by
  change (solutionPrefix 8783193 8 258 ++ rowSolutions 8783193 8 258).length=1536
  rw [List.length_append, n8783193_c8_prefix258, n8783193_c8_row258]

theorem n8783193_c8_row259 : (rowSolutions 8783193 8 259).length=0 := by decide +kernel
theorem n8783193_c8_prefix260 : (solutionPrefix 8783193 8 260).length=1536 := by
  change (solutionPrefix 8783193 8 259 ++ rowSolutions 8783193 8 259).length=1536
  rw [List.length_append, n8783193_c8_prefix259, n8783193_c8_row259]

theorem n8783193_c8_row260 : (rowSolutions 8783193 8 260).length=0 := by decide +kernel
theorem n8783193_c8_prefix261 : (solutionPrefix 8783193 8 261).length=1536 := by
  change (solutionPrefix 8783193 8 260 ++ rowSolutions 8783193 8 260).length=1536
  rw [List.length_append, n8783193_c8_prefix260, n8783193_c8_row260]

theorem n8783193_c8_row261 : (rowSolutions 8783193 8 261).length=16 := by decide +kernel
theorem n8783193_c8_prefix262 : (solutionPrefix 8783193 8 262).length=1552 := by
  change (solutionPrefix 8783193 8 261 ++ rowSolutions 8783193 8 261).length=1552
  rw [List.length_append, n8783193_c8_prefix261, n8783193_c8_row261]

theorem n8783193_c8_row262 : (rowSolutions 8783193 8 262).length=16 := by decide +kernel
theorem n8783193_c8_prefix263 : (solutionPrefix 8783193 8 263).length=1568 := by
  change (solutionPrefix 8783193 8 262 ++ rowSolutions 8783193 8 262).length=1568
  rw [List.length_append, n8783193_c8_prefix262, n8783193_c8_row262]

theorem n8783193_c8_row263 : (rowSolutions 8783193 8 263).length=0 := by decide +kernel
theorem n8783193_c8_prefix264 : (solutionPrefix 8783193 8 264).length=1568 := by
  change (solutionPrefix 8783193 8 263 ++ rowSolutions 8783193 8 263).length=1568
  rw [List.length_append, n8783193_c8_prefix263, n8783193_c8_row263]

theorem n8783193_c8_row264 : (rowSolutions 8783193 8 264).length=32 := by decide +kernel
theorem n8783193_c8_prefix265 : (solutionPrefix 8783193 8 265).length=1600 := by
  change (solutionPrefix 8783193 8 264 ++ rowSolutions 8783193 8 264).length=1600
  rw [List.length_append, n8783193_c8_prefix264, n8783193_c8_row264]

theorem n8783193_c8_row265 : (rowSolutions 8783193 8 265).length=0 := by decide +kernel
theorem n8783193_c8_prefix266 : (solutionPrefix 8783193 8 266).length=1600 := by
  change (solutionPrefix 8783193 8 265 ++ rowSolutions 8783193 8 265).length=1600
  rw [List.length_append, n8783193_c8_prefix265, n8783193_c8_row265]

theorem n8783193_c8_row266 : (rowSolutions 8783193 8 266).length=0 := by decide +kernel
theorem n8783193_c8_prefix267 : (solutionPrefix 8783193 8 267).length=1600 := by
  change (solutionPrefix 8783193 8 266 ++ rowSolutions 8783193 8 266).length=1600
  rw [List.length_append, n8783193_c8_prefix266, n8783193_c8_row266]

theorem n8783193_c8_row267 : (rowSolutions 8783193 8 267).length=32 := by decide +kernel
theorem n8783193_c8_prefix268 : (solutionPrefix 8783193 8 268).length=1632 := by
  change (solutionPrefix 8783193 8 267 ++ rowSolutions 8783193 8 267).length=1632
  rw [List.length_append, n8783193_c8_prefix267, n8783193_c8_row267]

theorem n8783193_c8_row268 : (rowSolutions 8783193 8 268).length=8 := by decide +kernel
theorem n8783193_c8_prefix269 : (solutionPrefix 8783193 8 269).length=1640 := by
  change (solutionPrefix 8783193 8 268 ++ rowSolutions 8783193 8 268).length=1640
  rw [List.length_append, n8783193_c8_prefix268, n8783193_c8_row268]

theorem n8783193_c8_row269 : (rowSolutions 8783193 8 269).length=0 := by decide +kernel
theorem n8783193_c8_prefix270 : (solutionPrefix 8783193 8 270).length=1640 := by
  change (solutionPrefix 8783193 8 269 ++ rowSolutions 8783193 8 269).length=1640
  rw [List.length_append, n8783193_c8_prefix269, n8783193_c8_row269]

theorem n8783193_c8_row270 : (rowSolutions 8783193 8 270).length=16 := by decide +kernel
theorem n8783193_c8_prefix271 : (solutionPrefix 8783193 8 271).length=1656 := by
  change (solutionPrefix 8783193 8 270 ++ rowSolutions 8783193 8 270).length=1656
  rw [List.length_append, n8783193_c8_prefix270, n8783193_c8_row270]

theorem n8783193_c8_row271 : (rowSolutions 8783193 8 271).length=0 := by decide +kernel
theorem n8783193_c8_prefix272 : (solutionPrefix 8783193 8 272).length=1656 := by
  change (solutionPrefix 8783193 8 271 ++ rowSolutions 8783193 8 271).length=1656
  rw [List.length_append, n8783193_c8_prefix271, n8783193_c8_row271]

theorem n8783193_c8_row272 : (rowSolutions 8783193 8 272).length=8 := by decide +kernel
theorem n8783193_c8_prefix273 : (solutionPrefix 8783193 8 273).length=1664 := by
  change (solutionPrefix 8783193 8 272 ++ rowSolutions 8783193 8 272).length=1664
  rw [List.length_append, n8783193_c8_prefix272, n8783193_c8_row272]

theorem n8783193_c8_row273 : (rowSolutions 8783193 8 273).length=0 := by decide +kernel
theorem n8783193_c8_prefix274 : (solutionPrefix 8783193 8 274).length=1664 := by
  change (solutionPrefix 8783193 8 273 ++ rowSolutions 8783193 8 273).length=1664
  rw [List.length_append, n8783193_c8_prefix273, n8783193_c8_row273]

theorem n8783193_c8_row274 : (rowSolutions 8783193 8 274).length=0 := by decide +kernel
theorem n8783193_c8_prefix275 : (solutionPrefix 8783193 8 275).length=1664 := by
  change (solutionPrefix 8783193 8 274 ++ rowSolutions 8783193 8 274).length=1664
  rw [List.length_append, n8783193_c8_prefix274, n8783193_c8_row274]

theorem n8783193_c8_row275 : (rowSolutions 8783193 8 275).length=8 := by decide +kernel
theorem n8783193_c8_prefix276 : (solutionPrefix 8783193 8 276).length=1672 := by
  change (solutionPrefix 8783193 8 275 ++ rowSolutions 8783193 8 275).length=1672
  rw [List.length_append, n8783193_c8_prefix275, n8783193_c8_row275]

theorem n8783193_c8_row276 : (rowSolutions 8783193 8 276).length=0 := by decide +kernel
theorem n8783193_c8_prefix277 : (solutionPrefix 8783193 8 277).length=1672 := by
  change (solutionPrefix 8783193 8 276 ++ rowSolutions 8783193 8 276).length=1672
  rw [List.length_append, n8783193_c8_prefix276, n8783193_c8_row276]

theorem n8783193_c8_row277 : (rowSolutions 8783193 8 277).length=16 := by decide +kernel
theorem n8783193_c8_prefix278 : (solutionPrefix 8783193 8 278).length=1688 := by
  change (solutionPrefix 8783193 8 277 ++ rowSolutions 8783193 8 277).length=1688
  rw [List.length_append, n8783193_c8_prefix277, n8783193_c8_row277]

theorem n8783193_c8_row278 : (rowSolutions 8783193 8 278).length=0 := by decide +kernel
theorem n8783193_c8_prefix279 : (solutionPrefix 8783193 8 279).length=1688 := by
  change (solutionPrefix 8783193 8 278 ++ rowSolutions 8783193 8 278).length=1688
  rw [List.length_append, n8783193_c8_prefix278, n8783193_c8_row278]

theorem n8783193_c8_row279 : (rowSolutions 8783193 8 279).length=0 := by decide +kernel
theorem n8783193_c8_prefix280 : (solutionPrefix 8783193 8 280).length=1688 := by
  change (solutionPrefix 8783193 8 279 ++ rowSolutions 8783193 8 279).length=1688
  rw [List.length_append, n8783193_c8_prefix279, n8783193_c8_row279]

theorem n8783193_c8_row280 : (rowSolutions 8783193 8 280).length=0 := by decide +kernel
theorem n8783193_c8_prefix281 : (solutionPrefix 8783193 8 281).length=1688 := by
  change (solutionPrefix 8783193 8 280 ++ rowSolutions 8783193 8 280).length=1688
  rw [List.length_append, n8783193_c8_prefix280, n8783193_c8_row280]

theorem n8783193_c8_row281 : (rowSolutions 8783193 8 281).length=0 := by decide +kernel
theorem n8783193_c8_prefix282 : (solutionPrefix 8783193 8 282).length=1688 := by
  change (solutionPrefix 8783193 8 281 ++ rowSolutions 8783193 8 281).length=1688
  rw [List.length_append, n8783193_c8_prefix281, n8783193_c8_row281]

theorem n8783193_c8_row282 : (rowSolutions 8783193 8 282).length=0 := by decide +kernel
theorem n8783193_c8_prefix283 : (solutionPrefix 8783193 8 283).length=1688 := by
  change (solutionPrefix 8783193 8 282 ++ rowSolutions 8783193 8 282).length=1688
  rw [List.length_append, n8783193_c8_prefix282, n8783193_c8_row282]

theorem n8783193_c8_row283 : (rowSolutions 8783193 8 283).length=16 := by decide +kernel
theorem n8783193_c8_prefix284 : (solutionPrefix 8783193 8 284).length=1704 := by
  change (solutionPrefix 8783193 8 283 ++ rowSolutions 8783193 8 283).length=1704
  rw [List.length_append, n8783193_c8_prefix283, n8783193_c8_row283]

theorem n8783193_c8_row284 : (rowSolutions 8783193 8 284).length=0 := by decide +kernel
theorem n8783193_c8_prefix285 : (solutionPrefix 8783193 8 285).length=1704 := by
  change (solutionPrefix 8783193 8 284 ++ rowSolutions 8783193 8 284).length=1704
  rw [List.length_append, n8783193_c8_prefix284, n8783193_c8_row284]

theorem n8783193_c8_row285 : (rowSolutions 8783193 8 285).length=0 := by decide +kernel
theorem n8783193_c8_prefix286 : (solutionPrefix 8783193 8 286).length=1704 := by
  change (solutionPrefix 8783193 8 285 ++ rowSolutions 8783193 8 285).length=1704
  rw [List.length_append, n8783193_c8_prefix285, n8783193_c8_row285]

theorem n8783193_c8_row286 : (rowSolutions 8783193 8 286).length=8 := by decide +kernel
theorem n8783193_c8_prefix287 : (solutionPrefix 8783193 8 287).length=1712 := by
  change (solutionPrefix 8783193 8 286 ++ rowSolutions 8783193 8 286).length=1712
  rw [List.length_append, n8783193_c8_prefix286, n8783193_c8_row286]

theorem n8783193_c8_row287 : (rowSolutions 8783193 8 287).length=16 := by decide +kernel
theorem n8783193_c8_prefix288 : (solutionPrefix 8783193 8 288).length=1728 := by
  change (solutionPrefix 8783193 8 287 ++ rowSolutions 8783193 8 287).length=1728
  rw [List.length_append, n8783193_c8_prefix287, n8783193_c8_row287]

theorem n8783193_c8_row288 : (rowSolutions 8783193 8 288).length=32 := by decide +kernel
theorem n8783193_c8_prefix289 : (solutionPrefix 8783193 8 289).length=1760 := by
  change (solutionPrefix 8783193 8 288 ++ rowSolutions 8783193 8 288).length=1760
  rw [List.length_append, n8783193_c8_prefix288, n8783193_c8_row288]

theorem n8783193_c8_row289 : (rowSolutions 8783193 8 289).length=0 := by decide +kernel
theorem n8783193_c8_prefix290 : (solutionPrefix 8783193 8 290).length=1760 := by
  change (solutionPrefix 8783193 8 289 ++ rowSolutions 8783193 8 289).length=1760
  rw [List.length_append, n8783193_c8_prefix289, n8783193_c8_row289]

theorem n8783193_c8_row290 : (rowSolutions 8783193 8 290).length=8 := by decide +kernel
theorem n8783193_c8_prefix291 : (solutionPrefix 8783193 8 291).length=1768 := by
  change (solutionPrefix 8783193 8 290 ++ rowSolutions 8783193 8 290).length=1768
  rw [List.length_append, n8783193_c8_prefix290, n8783193_c8_row290]

theorem n8783193_c8_row291 : (rowSolutions 8783193 8 291).length=0 := by decide +kernel
theorem n8783193_c8_prefix292 : (solutionPrefix 8783193 8 292).length=1768 := by
  change (solutionPrefix 8783193 8 291 ++ rowSolutions 8783193 8 291).length=1768
  rw [List.length_append, n8783193_c8_prefix291, n8783193_c8_row291]

theorem n8783193_c8_row292 : (rowSolutions 8783193 8 292).length=8 := by decide +kernel
theorem n8783193_c8_prefix293 : (solutionPrefix 8783193 8 293).length=1776 := by
  change (solutionPrefix 8783193 8 292 ++ rowSolutions 8783193 8 292).length=1776
  rw [List.length_append, n8783193_c8_prefix292, n8783193_c8_row292]

theorem n8783193_c8_row293 : (rowSolutions 8783193 8 293).length=16 := by decide +kernel
theorem n8783193_c8_prefix294 : (solutionPrefix 8783193 8 294).length=1792 := by
  change (solutionPrefix 8783193 8 293 ++ rowSolutions 8783193 8 293).length=1792
  rw [List.length_append, n8783193_c8_prefix293, n8783193_c8_row293]

theorem n8783193_c8_row294 : (rowSolutions 8783193 8 294).length=0 := by decide +kernel
theorem n8783193_c8_prefix295 : (solutionPrefix 8783193 8 295).length=1792 := by
  change (solutionPrefix 8783193 8 294 ++ rowSolutions 8783193 8 294).length=1792
  rw [List.length_append, n8783193_c8_prefix294, n8783193_c8_row294]

theorem n8783193_c8_row295 : (rowSolutions 8783193 8 295).length=0 := by decide +kernel
theorem n8783193_c8_prefix296 : (solutionPrefix 8783193 8 296).length=1792 := by
  change (solutionPrefix 8783193 8 295 ++ rowSolutions 8783193 8 295).length=1792
  rw [List.length_append, n8783193_c8_prefix295, n8783193_c8_row295]

theorem n8783193_c8_row296 : (rowSolutions 8783193 8 296).length=0 := by decide +kernel
theorem n8783193_c8_prefix297 : (solutionPrefix 8783193 8 297).length=1792 := by
  change (solutionPrefix 8783193 8 296 ++ rowSolutions 8783193 8 296).length=1792
  rw [List.length_append, n8783193_c8_prefix296, n8783193_c8_row296]

theorem n8783193_c8_row297 : (rowSolutions 8783193 8 297).length=16 := by decide +kernel
theorem n8783193_c8_prefix298 : (solutionPrefix 8783193 8 298).length=1808 := by
  change (solutionPrefix 8783193 8 297 ++ rowSolutions 8783193 8 297).length=1808
  rw [List.length_append, n8783193_c8_prefix297, n8783193_c8_row297]

theorem n8783193_c8_row298 : (rowSolutions 8783193 8 298).length=8 := by decide +kernel
theorem n8783193_c8_prefix299 : (solutionPrefix 8783193 8 299).length=1816 := by
  change (solutionPrefix 8783193 8 298 ++ rowSolutions 8783193 8 298).length=1816
  rw [List.length_append, n8783193_c8_prefix298, n8783193_c8_row298]

theorem n8783193_c8_row299 : (rowSolutions 8783193 8 299).length=0 := by decide +kernel
theorem n8783193_c8_prefix300 : (solutionPrefix 8783193 8 300).length=1816 := by
  change (solutionPrefix 8783193 8 299 ++ rowSolutions 8783193 8 299).length=1816
  rw [List.length_append, n8783193_c8_prefix299, n8783193_c8_row299]

theorem n8783193_c8_row300 : (rowSolutions 8783193 8 300).length=0 := by decide +kernel
theorem n8783193_c8_prefix301 : (solutionPrefix 8783193 8 301).length=1816 := by
  change (solutionPrefix 8783193 8 300 ++ rowSolutions 8783193 8 300).length=1816
  rw [List.length_append, n8783193_c8_prefix300, n8783193_c8_row300]

theorem n8783193_c8_row301 : (rowSolutions 8783193 8 301).length=0 := by decide +kernel
theorem n8783193_c8_prefix302 : (solutionPrefix 8783193 8 302).length=1816 := by
  change (solutionPrefix 8783193 8 301 ++ rowSolutions 8783193 8 301).length=1816
  rw [List.length_append, n8783193_c8_prefix301, n8783193_c8_row301]

theorem n8783193_c8_row302 : (rowSolutions 8783193 8 302).length=0 := by decide +kernel
theorem n8783193_c8_prefix303 : (solutionPrefix 8783193 8 303).length=1816 := by
  change (solutionPrefix 8783193 8 302 ++ rowSolutions 8783193 8 302).length=1816
  rw [List.length_append, n8783193_c8_prefix302, n8783193_c8_row302]

theorem n8783193_c8_row303 : (rowSolutions 8783193 8 303).length=0 := by decide +kernel
theorem n8783193_c8_prefix304 : (solutionPrefix 8783193 8 304).length=1816 := by
  change (solutionPrefix 8783193 8 303 ++ rowSolutions 8783193 8 303).length=1816
  rw [List.length_append, n8783193_c8_prefix303, n8783193_c8_row303]

theorem n8783193_c8_row304 : (rowSolutions 8783193 8 304).length=0 := by decide +kernel
theorem n8783193_c8_prefix305 : (solutionPrefix 8783193 8 305).length=1816 := by
  change (solutionPrefix 8783193 8 304 ++ rowSolutions 8783193 8 304).length=1816
  rw [List.length_append, n8783193_c8_prefix304, n8783193_c8_row304]

theorem n8783193_c8_row305 : (rowSolutions 8783193 8 305).length=16 := by decide +kernel
theorem n8783193_c8_prefix306 : (solutionPrefix 8783193 8 306).length=1832 := by
  change (solutionPrefix 8783193 8 305 ++ rowSolutions 8783193 8 305).length=1832
  rw [List.length_append, n8783193_c8_prefix305, n8783193_c8_row305]

theorem n8783193_c8_row306 : (rowSolutions 8783193 8 306).length=0 := by decide +kernel
theorem n8783193_c8_prefix307 : (solutionPrefix 8783193 8 307).length=1832 := by
  change (solutionPrefix 8783193 8 306 ++ rowSolutions 8783193 8 306).length=1832
  rw [List.length_append, n8783193_c8_prefix306, n8783193_c8_row306]

theorem n8783193_c8_row307 : (rowSolutions 8783193 8 307).length=0 := by decide +kernel
theorem n8783193_c8_prefix308 : (solutionPrefix 8783193 8 308).length=1832 := by
  change (solutionPrefix 8783193 8 307 ++ rowSolutions 8783193 8 307).length=1832
  rw [List.length_append, n8783193_c8_prefix307, n8783193_c8_row307]

theorem n8783193_c8_row308 : (rowSolutions 8783193 8 308).length=8 := by decide +kernel
theorem n8783193_c8_prefix309 : (solutionPrefix 8783193 8 309).length=1840 := by
  change (solutionPrefix 8783193 8 308 ++ rowSolutions 8783193 8 308).length=1840
  rw [List.length_append, n8783193_c8_prefix308, n8783193_c8_row308]

theorem n8783193_c8_row309 : (rowSolutions 8783193 8 309).length=0 := by decide +kernel
theorem n8783193_c8_prefix310 : (solutionPrefix 8783193 8 310).length=1840 := by
  change (solutionPrefix 8783193 8 309 ++ rowSolutions 8783193 8 309).length=1840
  rw [List.length_append, n8783193_c8_prefix309, n8783193_c8_row309]

theorem n8783193_c8_row310 : (rowSolutions 8783193 8 310).length=0 := by decide +kernel
theorem n8783193_c8_prefix311 : (solutionPrefix 8783193 8 311).length=1840 := by
  change (solutionPrefix 8783193 8 310 ++ rowSolutions 8783193 8 310).length=1840
  rw [List.length_append, n8783193_c8_prefix310, n8783193_c8_row310]

theorem n8783193_c8_row311 : (rowSolutions 8783193 8 311).length=8 := by decide +kernel
theorem n8783193_c8_prefix312 : (solutionPrefix 8783193 8 312).length=1848 := by
  change (solutionPrefix 8783193 8 311 ++ rowSolutions 8783193 8 311).length=1848
  rw [List.length_append, n8783193_c8_prefix311, n8783193_c8_row311]

theorem n8783193_c8_row312 : (rowSolutions 8783193 8 312).length=32 := by decide +kernel
theorem n8783193_c8_prefix313 : (solutionPrefix 8783193 8 313).length=1880 := by
  change (solutionPrefix 8783193 8 312 ++ rowSolutions 8783193 8 312).length=1880
  rw [List.length_append, n8783193_c8_prefix312, n8783193_c8_row312]

theorem n8783193_c8_row313 : (rowSolutions 8783193 8 313).length=0 := by decide +kernel
theorem n8783193_c8_prefix314 : (solutionPrefix 8783193 8 314).length=1880 := by
  change (solutionPrefix 8783193 8 313 ++ rowSolutions 8783193 8 313).length=1880
  rw [List.length_append, n8783193_c8_prefix313, n8783193_c8_row313]

theorem n8783193_c8_row314 : (rowSolutions 8783193 8 314).length=16 := by decide +kernel
theorem n8783193_c8_prefix315 : (solutionPrefix 8783193 8 315).length=1896 := by
  change (solutionPrefix 8783193 8 314 ++ rowSolutions 8783193 8 314).length=1896
  rw [List.length_append, n8783193_c8_prefix314, n8783193_c8_row314]

theorem n8783193_c8_row315 : (rowSolutions 8783193 8 315).length=32 := by decide +kernel
theorem n8783193_c8_prefix316 : (solutionPrefix 8783193 8 316).length=1928 := by
  change (solutionPrefix 8783193 8 315 ++ rowSolutions 8783193 8 315).length=1928
  rw [List.length_append, n8783193_c8_prefix315, n8783193_c8_row315]

theorem n8783193_c8_row316 : (rowSolutions 8783193 8 316).length=0 := by decide +kernel
theorem n8783193_c8_prefix317 : (solutionPrefix 8783193 8 317).length=1928 := by
  change (solutionPrefix 8783193 8 316 ++ rowSolutions 8783193 8 316).length=1928
  rw [List.length_append, n8783193_c8_prefix316, n8783193_c8_row316]

theorem n8783193_c8_row317 : (rowSolutions 8783193 8 317).length=8 := by decide +kernel
theorem n8783193_c8_prefix318 : (solutionPrefix 8783193 8 318).length=1936 := by
  change (solutionPrefix 8783193 8 317 ++ rowSolutions 8783193 8 317).length=1936
  rw [List.length_append, n8783193_c8_prefix317, n8783193_c8_row317]

theorem n8783193_c8_row318 : (rowSolutions 8783193 8 318).length=16 := by decide +kernel
theorem n8783193_c8_prefix319 : (solutionPrefix 8783193 8 319).length=1952 := by
  change (solutionPrefix 8783193 8 318 ++ rowSolutions 8783193 8 318).length=1952
  rw [List.length_append, n8783193_c8_prefix318, n8783193_c8_row318]

theorem n8783193_c8_row319 : (rowSolutions 8783193 8 319).length=0 := by decide +kernel
theorem n8783193_c8_prefix320 : (solutionPrefix 8783193 8 320).length=1952 := by
  change (solutionPrefix 8783193 8 319 ++ rowSolutions 8783193 8 319).length=1952
  rw [List.length_append, n8783193_c8_prefix319, n8783193_c8_row319]

theorem n8783193_c8_row320 : (rowSolutions 8783193 8 320).length=0 := by decide +kernel
theorem n8783193_c8_prefix321 : (solutionPrefix 8783193 8 321).length=1952 := by
  change (solutionPrefix 8783193 8 320 ++ rowSolutions 8783193 8 320).length=1952
  rw [List.length_append, n8783193_c8_prefix320, n8783193_c8_row320]

theorem n8783193_c8_row321 : (rowSolutions 8783193 8 321).length=0 := by decide +kernel
theorem n8783193_c8_prefix322 : (solutionPrefix 8783193 8 322).length=1952 := by
  change (solutionPrefix 8783193 8 321 ++ rowSolutions 8783193 8 321).length=1952
  rw [List.length_append, n8783193_c8_prefix321, n8783193_c8_row321]

theorem n8783193_c8_row322 : (rowSolutions 8783193 8 322).length=8 := by decide +kernel
theorem n8783193_c8_prefix323 : (solutionPrefix 8783193 8 323).length=1960 := by
  change (solutionPrefix 8783193 8 322 ++ rowSolutions 8783193 8 322).length=1960
  rw [List.length_append, n8783193_c8_prefix322, n8783193_c8_row322]

theorem n8783193_c8_row323 : (rowSolutions 8783193 8 323).length=8 := by decide +kernel
theorem n8783193_c8_prefix324 : (solutionPrefix 8783193 8 324).length=1968 := by
  change (solutionPrefix 8783193 8 323 ++ rowSolutions 8783193 8 323).length=1968
  rw [List.length_append, n8783193_c8_prefix323, n8783193_c8_row323]

theorem n8783193_c8_row324 : (rowSolutions 8783193 8 324).length=0 := by decide +kernel
theorem n8783193_c8_prefix325 : (solutionPrefix 8783193 8 325).length=1968 := by
  change (solutionPrefix 8783193 8 324 ++ rowSolutions 8783193 8 324).length=1968
  rw [List.length_append, n8783193_c8_prefix324, n8783193_c8_row324]

theorem n8783193_c8_row325 : (rowSolutions 8783193 8 325).length=8 := by decide +kernel
theorem n8783193_c8_prefix326 : (solutionPrefix 8783193 8 326).length=1976 := by
  change (solutionPrefix 8783193 8 325 ++ rowSolutions 8783193 8 325).length=1976
  rw [List.length_append, n8783193_c8_prefix325, n8783193_c8_row325]

theorem n8783193_c8_row326 : (rowSolutions 8783193 8 326).length=0 := by decide +kernel
theorem n8783193_c8_prefix327 : (solutionPrefix 8783193 8 327).length=1976 := by
  change (solutionPrefix 8783193 8 326 ++ rowSolutions 8783193 8 326).length=1976
  rw [List.length_append, n8783193_c8_prefix326, n8783193_c8_row326]

theorem n8783193_c8_row327 : (rowSolutions 8783193 8 327).length=16 := by decide +kernel
theorem n8783193_c8_prefix328 : (solutionPrefix 8783193 8 328).length=1992 := by
  change (solutionPrefix 8783193 8 327 ++ rowSolutions 8783193 8 327).length=1992
  rw [List.length_append, n8783193_c8_prefix327, n8783193_c8_row327]

theorem n8783193_c8_row328 : (rowSolutions 8783193 8 328).length=0 := by decide +kernel
theorem n8783193_c8_prefix329 : (solutionPrefix 8783193 8 329).length=1992 := by
  change (solutionPrefix 8783193 8 328 ++ rowSolutions 8783193 8 328).length=1992
  rw [List.length_append, n8783193_c8_prefix328, n8783193_c8_row328]

theorem n8783193_c8_row329 : (rowSolutions 8783193 8 329).length=0 := by decide +kernel
theorem n8783193_c8_prefix330 : (solutionPrefix 8783193 8 330).length=1992 := by
  change (solutionPrefix 8783193 8 329 ++ rowSolutions 8783193 8 329).length=1992
  rw [List.length_append, n8783193_c8_prefix329, n8783193_c8_row329]

theorem n8783193_c8_row330 : (rowSolutions 8783193 8 330).length=16 := by decide +kernel
theorem n8783193_c8_prefix331 : (solutionPrefix 8783193 8 331).length=2008 := by
  change (solutionPrefix 8783193 8 330 ++ rowSolutions 8783193 8 330).length=2008
  rw [List.length_append, n8783193_c8_prefix330, n8783193_c8_row330]

theorem n8783193_c8_row331 : (rowSolutions 8783193 8 331).length=0 := by decide +kernel
theorem n8783193_c8_prefix332 : (solutionPrefix 8783193 8 332).length=2008 := by
  change (solutionPrefix 8783193 8 331 ++ rowSolutions 8783193 8 331).length=2008
  rw [List.length_append, n8783193_c8_prefix331, n8783193_c8_row331]

theorem n8783193_c8_row332 : (rowSolutions 8783193 8 332).length=8 := by decide +kernel
theorem n8783193_c8_prefix333 : (solutionPrefix 8783193 8 333).length=2016 := by
  change (solutionPrefix 8783193 8 332 ++ rowSolutions 8783193 8 332).length=2016
  rw [List.length_append, n8783193_c8_prefix332, n8783193_c8_row332]

theorem n8783193_c8_row333 : (rowSolutions 8783193 8 333).length=16 := by decide +kernel
theorem n8783193_c8_prefix334 : (solutionPrefix 8783193 8 334).length=2032 := by
  change (solutionPrefix 8783193 8 333 ++ rowSolutions 8783193 8 333).length=2032
  rw [List.length_append, n8783193_c8_prefix333, n8783193_c8_row333]

theorem n8783193_c8_row334 : (rowSolutions 8783193 8 334).length=0 := by decide +kernel
theorem n8783193_c8_prefix335 : (solutionPrefix 8783193 8 335).length=2032 := by
  change (solutionPrefix 8783193 8 334 ++ rowSolutions 8783193 8 334).length=2032
  rw [List.length_append, n8783193_c8_prefix334, n8783193_c8_row334]

theorem n8783193_c8_row335 : (rowSolutions 8783193 8 335).length=0 := by decide +kernel
theorem n8783193_c8_prefix336 : (solutionPrefix 8783193 8 336).length=2032 := by
  change (solutionPrefix 8783193 8 335 ++ rowSolutions 8783193 8 335).length=2032
  rw [List.length_append, n8783193_c8_prefix335, n8783193_c8_row335]

theorem n8783193_c8_row336 : (rowSolutions 8783193 8 336).length=0 := by decide +kernel
theorem n8783193_c8_prefix337 : (solutionPrefix 8783193 8 337).length=2032 := by
  change (solutionPrefix 8783193 8 336 ++ rowSolutions 8783193 8 336).length=2032
  rw [List.length_append, n8783193_c8_prefix336, n8783193_c8_row336]

theorem n8783193_c8_row337 : (rowSolutions 8783193 8 337).length=0 := by decide +kernel
theorem n8783193_c8_prefix338 : (solutionPrefix 8783193 8 338).length=2032 := by
  change (solutionPrefix 8783193 8 337 ++ rowSolutions 8783193 8 337).length=2032
  rw [List.length_append, n8783193_c8_prefix337, n8783193_c8_row337]

theorem n8783193_c8_row338 : (rowSolutions 8783193 8 338).length=8 := by decide +kernel
theorem n8783193_c8_prefix339 : (solutionPrefix 8783193 8 339).length=2040 := by
  change (solutionPrefix 8783193 8 338 ++ rowSolutions 8783193 8 338).length=2040
  rw [List.length_append, n8783193_c8_prefix338, n8783193_c8_row338]

theorem n8783193_c8_row339 : (rowSolutions 8783193 8 339).length=16 := by decide +kernel
theorem n8783193_c8_prefix340 : (solutionPrefix 8783193 8 340).length=2056 := by
  change (solutionPrefix 8783193 8 339 ++ rowSolutions 8783193 8 339).length=2056
  rw [List.length_append, n8783193_c8_prefix339, n8783193_c8_row339]

theorem n8783193_c8_row340 : (rowSolutions 8783193 8 340).length=0 := by decide +kernel
theorem n8783193_c8_prefix341 : (solutionPrefix 8783193 8 341).length=2056 := by
  change (solutionPrefix 8783193 8 340 ++ rowSolutions 8783193 8 340).length=2056
  rw [List.length_append, n8783193_c8_prefix340, n8783193_c8_row340]

theorem n8783193_c8_row341 : (rowSolutions 8783193 8 341).length=0 := by decide +kernel
theorem n8783193_c8_prefix342 : (solutionPrefix 8783193 8 342).length=2056 := by
  change (solutionPrefix 8783193 8 341 ++ rowSolutions 8783193 8 341).length=2056
  rw [List.length_append, n8783193_c8_prefix341, n8783193_c8_row341]

theorem n8783193_c8_row342 : (rowSolutions 8783193 8 342).length=16 := by decide +kernel
theorem n8783193_c8_prefix343 : (solutionPrefix 8783193 8 343).length=2072 := by
  change (solutionPrefix 8783193 8 342 ++ rowSolutions 8783193 8 342).length=2072
  rw [List.length_append, n8783193_c8_prefix342, n8783193_c8_row342]

theorem n8783193_c8_row343 : (rowSolutions 8783193 8 343).length=0 := by decide +kernel
theorem n8783193_c8_prefix344 : (solutionPrefix 8783193 8 344).length=2072 := by
  change (solutionPrefix 8783193 8 343 ++ rowSolutions 8783193 8 343).length=2072
  rw [List.length_append, n8783193_c8_prefix343, n8783193_c8_row343]

theorem n8783193_c8_row344 : (rowSolutions 8783193 8 344).length=0 := by decide +kernel
theorem n8783193_c8_prefix345 : (solutionPrefix 8783193 8 345).length=2072 := by
  change (solutionPrefix 8783193 8 344 ++ rowSolutions 8783193 8 344).length=2072
  rw [List.length_append, n8783193_c8_prefix344, n8783193_c8_row344]

theorem n8783193_c8_row345 : (rowSolutions 8783193 8 345).length=0 := by decide +kernel
theorem n8783193_c8_prefix346 : (solutionPrefix 8783193 8 346).length=2072 := by
  change (solutionPrefix 8783193 8 345 ++ rowSolutions 8783193 8 345).length=2072
  rw [List.length_append, n8783193_c8_prefix345, n8783193_c8_row345]

theorem n8783193_c8_row346 : (rowSolutions 8783193 8 346).length=0 := by decide +kernel
theorem n8783193_c8_prefix347 : (solutionPrefix 8783193 8 347).length=2072 := by
  change (solutionPrefix 8783193 8 346 ++ rowSolutions 8783193 8 346).length=2072
  rw [List.length_append, n8783193_c8_prefix346, n8783193_c8_row346]

theorem n8783193_c8_row347 : (rowSolutions 8783193 8 347).length=8 := by decide +kernel
theorem n8783193_c8_prefix348 : (solutionPrefix 8783193 8 348).length=2080 := by
  change (solutionPrefix 8783193 8 347 ++ rowSolutions 8783193 8 347).length=2080
  rw [List.length_append, n8783193_c8_prefix347, n8783193_c8_row347]

theorem n8783193_c8_row348 : (rowSolutions 8783193 8 348).length=0 := by decide +kernel
theorem n8783193_c8_prefix349 : (solutionPrefix 8783193 8 349).length=2080 := by
  change (solutionPrefix 8783193 8 348 ++ rowSolutions 8783193 8 348).length=2080
  rw [List.length_append, n8783193_c8_prefix348, n8783193_c8_row348]

theorem n8783193_c8_row349 : (rowSolutions 8783193 8 349).length=0 := by decide +kernel
theorem n8783193_c8_prefix350 : (solutionPrefix 8783193 8 350).length=2080 := by
  change (solutionPrefix 8783193 8 349 ++ rowSolutions 8783193 8 349).length=2080
  rw [List.length_append, n8783193_c8_prefix349, n8783193_c8_row349]

theorem n8783193_c8_row350 : (rowSolutions 8783193 8 350).length=8 := by decide +kernel
theorem n8783193_c8_prefix351 : (solutionPrefix 8783193 8 351).length=2088 := by
  change (solutionPrefix 8783193 8 350 ++ rowSolutions 8783193 8 350).length=2088
  rw [List.length_append, n8783193_c8_prefix350, n8783193_c8_row350]

theorem n8783193_c8_row351 : (rowSolutions 8783193 8 351).length=0 := by decide +kernel
theorem n8783193_c8_prefix352 : (solutionPrefix 8783193 8 352).length=2088 := by
  change (solutionPrefix 8783193 8 351 ++ rowSolutions 8783193 8 351).length=2088
  rw [List.length_append, n8783193_c8_prefix351, n8783193_c8_row351]

theorem n8783193_c8_row352 : (rowSolutions 8783193 8 352).length=8 := by decide +kernel
theorem n8783193_c8_prefix353 : (solutionPrefix 8783193 8 353).length=2096 := by
  change (solutionPrefix 8783193 8 352 ++ rowSolutions 8783193 8 352).length=2096
  rw [List.length_append, n8783193_c8_prefix352, n8783193_c8_row352]

theorem n8783193_c8_row353 : (rowSolutions 8783193 8 353).length=16 := by decide +kernel
theorem n8783193_c8_prefix354 : (solutionPrefix 8783193 8 354).length=2112 := by
  change (solutionPrefix 8783193 8 353 ++ rowSolutions 8783193 8 353).length=2112
  rw [List.length_append, n8783193_c8_prefix353, n8783193_c8_row353]

theorem n8783193_c8_row354 : (rowSolutions 8783193 8 354).length=0 := by decide +kernel
theorem n8783193_c8_prefix355 : (solutionPrefix 8783193 8 355).length=2112 := by
  change (solutionPrefix 8783193 8 354 ++ rowSolutions 8783193 8 354).length=2112
  rw [List.length_append, n8783193_c8_prefix354, n8783193_c8_row354]

theorem n8783193_c8_row355 : (rowSolutions 8783193 8 355).length=8 := by decide +kernel
theorem n8783193_c8_prefix356 : (solutionPrefix 8783193 8 356).length=2120 := by
  change (solutionPrefix 8783193 8 355 ++ rowSolutions 8783193 8 355).length=2120
  rw [List.length_append, n8783193_c8_prefix355, n8783193_c8_row355]

theorem n8783193_c8_row356 : (rowSolutions 8783193 8 356).length=0 := by decide +kernel
theorem n8783193_c8_prefix357 : (solutionPrefix 8783193 8 357).length=2120 := by
  change (solutionPrefix 8783193 8 356 ++ rowSolutions 8783193 8 356).length=2120
  rw [List.length_append, n8783193_c8_prefix356, n8783193_c8_row356]

theorem n8783193_c8_row357 : (rowSolutions 8783193 8 357).length=0 := by decide +kernel
theorem n8783193_c8_prefix358 : (solutionPrefix 8783193 8 358).length=2120 := by
  change (solutionPrefix 8783193 8 357 ++ rowSolutions 8783193 8 357).length=2120
  rw [List.length_append, n8783193_c8_prefix357, n8783193_c8_row357]

theorem n8783193_c8_row358 : (rowSolutions 8783193 8 358).length=16 := by decide +kernel
theorem n8783193_c8_prefix359 : (solutionPrefix 8783193 8 359).length=2136 := by
  change (solutionPrefix 8783193 8 358 ++ rowSolutions 8783193 8 358).length=2136
  rw [List.length_append, n8783193_c8_prefix358, n8783193_c8_row358]

theorem n8783193_c8_row359 : (rowSolutions 8783193 8 359).length=0 := by decide +kernel
theorem n8783193_c8_prefix360 : (solutionPrefix 8783193 8 360).length=2136 := by
  change (solutionPrefix 8783193 8 359 ++ rowSolutions 8783193 8 359).length=2136
  rw [List.length_append, n8783193_c8_prefix359, n8783193_c8_row359]

theorem n8783193_c8_row360 : (rowSolutions 8783193 8 360).length=0 := by decide +kernel
theorem n8783193_c8_prefix361 : (solutionPrefix 8783193 8 361).length=2136 := by
  change (solutionPrefix 8783193 8 360 ++ rowSolutions 8783193 8 360).length=2136
  rw [List.length_append, n8783193_c8_prefix360, n8783193_c8_row360]

theorem n8783193_c8_row361 : (rowSolutions 8783193 8 361).length=0 := by decide +kernel
theorem n8783193_c8_prefix362 : (solutionPrefix 8783193 8 362).length=2136 := by
  change (solutionPrefix 8783193 8 361 ++ rowSolutions 8783193 8 361).length=2136
  rw [List.length_append, n8783193_c8_prefix361, n8783193_c8_row361]

theorem n8783193_c8_row362 : (rowSolutions 8783193 8 362).length=0 := by decide +kernel
theorem n8783193_c8_prefix363 : (solutionPrefix 8783193 8 363).length=2136 := by
  change (solutionPrefix 8783193 8 362 ++ rowSolutions 8783193 8 362).length=2136
  rw [List.length_append, n8783193_c8_prefix362, n8783193_c8_row362]

theorem n8783193_c8_row363 : (rowSolutions 8783193 8 363).length=0 := by decide +kernel
theorem n8783193_c8_prefix364 : (solutionPrefix 8783193 8 364).length=2136 := by
  change (solutionPrefix 8783193 8 363 ++ rowSolutions 8783193 8 363).length=2136
  rw [List.length_append, n8783193_c8_prefix363, n8783193_c8_row363]

theorem n8783193_c8_row364 : (rowSolutions 8783193 8 364).length=8 := by decide +kernel
theorem n8783193_c8_prefix365 : (solutionPrefix 8783193 8 365).length=2144 := by
  change (solutionPrefix 8783193 8 364 ++ rowSolutions 8783193 8 364).length=2144
  rw [List.length_append, n8783193_c8_prefix364, n8783193_c8_row364]

theorem n8783193_c8_row365 : (rowSolutions 8783193 8 365).length=0 := by decide +kernel
theorem n8783193_c8_prefix366 : (solutionPrefix 8783193 8 366).length=2144 := by
  change (solutionPrefix 8783193 8 365 ++ rowSolutions 8783193 8 365).length=2144
  rw [List.length_append, n8783193_c8_prefix365, n8783193_c8_row365]

theorem n8783193_c8_row366 : (rowSolutions 8783193 8 366).length=0 := by decide +kernel
theorem n8783193_c8_prefix367 : (solutionPrefix 8783193 8 367).length=2144 := by
  change (solutionPrefix 8783193 8 366 ++ rowSolutions 8783193 8 366).length=2144
  rw [List.length_append, n8783193_c8_prefix366, n8783193_c8_row366]

theorem n8783193_c8_row367 : (rowSolutions 8783193 8 367).length=0 := by decide +kernel
theorem n8783193_c8_prefix368 : (solutionPrefix 8783193 8 368).length=2144 := by
  change (solutionPrefix 8783193 8 367 ++ rowSolutions 8783193 8 367).length=2144
  rw [List.length_append, n8783193_c8_prefix367, n8783193_c8_row367]

theorem n8783193_c8_row368 : (rowSolutions 8783193 8 368).length=8 := by decide +kernel
theorem n8783193_c8_prefix369 : (solutionPrefix 8783193 8 369).length=2152 := by
  change (solutionPrefix 8783193 8 368 ++ rowSolutions 8783193 8 368).length=2152
  rw [List.length_append, n8783193_c8_prefix368, n8783193_c8_row368]

theorem n8783193_c8_row369 : (rowSolutions 8783193 8 369).length=0 := by decide +kernel
theorem n8783193_c8_prefix370 : (solutionPrefix 8783193 8 370).length=2152 := by
  change (solutionPrefix 8783193 8 369 ++ rowSolutions 8783193 8 369).length=2152
  rw [List.length_append, n8783193_c8_prefix369, n8783193_c8_row369]

theorem n8783193_c8_row370 : (rowSolutions 8783193 8 370).length=8 := by decide +kernel
theorem n8783193_c8_prefix371 : (solutionPrefix 8783193 8 371).length=2160 := by
  change (solutionPrefix 8783193 8 370 ++ rowSolutions 8783193 8 370).length=2160
  rw [List.length_append, n8783193_c8_prefix370, n8783193_c8_row370]

theorem n8783193_c8_row371 : (rowSolutions 8783193 8 371).length=0 := by decide +kernel
theorem n8783193_c8_prefix372 : (solutionPrefix 8783193 8 372).length=2160 := by
  change (solutionPrefix 8783193 8 371 ++ rowSolutions 8783193 8 371).length=2160
  rw [List.length_append, n8783193_c8_prefix371, n8783193_c8_row371]

theorem n8783193_c8_row372 : (rowSolutions 8783193 8 372).length=0 := by decide +kernel
theorem n8783193_c8_prefix373 : (solutionPrefix 8783193 8 373).length=2160 := by
  change (solutionPrefix 8783193 8 372 ++ rowSolutions 8783193 8 372).length=2160
  rw [List.length_append, n8783193_c8_prefix372, n8783193_c8_row372]

theorem n8783193_c8_row373 : (rowSolutions 8783193 8 373).length=8 := by decide +kernel
theorem n8783193_c8_prefix374 : (solutionPrefix 8783193 8 374).length=2168 := by
  change (solutionPrefix 8783193 8 373 ++ rowSolutions 8783193 8 373).length=2168
  rw [List.length_append, n8783193_c8_prefix373, n8783193_c8_row373]

theorem n8783193_c8_row374 : (rowSolutions 8783193 8 374).length=0 := by decide +kernel
theorem n8783193_c8_prefix375 : (solutionPrefix 8783193 8 375).length=2168 := by
  change (solutionPrefix 8783193 8 374 ++ rowSolutions 8783193 8 374).length=2168
  rw [List.length_append, n8783193_c8_prefix374, n8783193_c8_row374]

theorem n8783193_c8_row375 : (rowSolutions 8783193 8 375).length=0 := by decide +kernel
theorem n8783193_c8_prefix376 : (solutionPrefix 8783193 8 376).length=2168 := by
  change (solutionPrefix 8783193 8 375 ++ rowSolutions 8783193 8 375).length=2168
  rw [List.length_append, n8783193_c8_prefix375, n8783193_c8_row375]

theorem n8783193_c8_row376 : (rowSolutions 8783193 8 376).length=0 := by decide +kernel
theorem n8783193_c8_prefix377 : (solutionPrefix 8783193 8 377).length=2168 := by
  change (solutionPrefix 8783193 8 376 ++ rowSolutions 8783193 8 376).length=2168
  rw [List.length_append, n8783193_c8_prefix376, n8783193_c8_row376]

theorem n8783193_c8_row377 : (rowSolutions 8783193 8 377).length=0 := by decide +kernel
theorem n8783193_c8_prefix378 : (solutionPrefix 8783193 8 378).length=2168 := by
  change (solutionPrefix 8783193 8 377 ++ rowSolutions 8783193 8 377).length=2168
  rw [List.length_append, n8783193_c8_prefix377, n8783193_c8_row377]

theorem n8783193_c8_row378 : (rowSolutions 8783193 8 378).length=32 := by decide +kernel
theorem n8783193_c8_prefix379 : (solutionPrefix 8783193 8 379).length=2200 := by
  change (solutionPrefix 8783193 8 378 ++ rowSolutions 8783193 8 378).length=2200
  rw [List.length_append, n8783193_c8_prefix378, n8783193_c8_row378]

theorem n8783193_c8_row379 : (rowSolutions 8783193 8 379).length=0 := by decide +kernel
theorem n8783193_c8_prefix380 : (solutionPrefix 8783193 8 380).length=2200 := by
  change (solutionPrefix 8783193 8 379 ++ rowSolutions 8783193 8 379).length=2200
  rw [List.length_append, n8783193_c8_prefix379, n8783193_c8_row379]

theorem n8783193_c8_row380 : (rowSolutions 8783193 8 380).length=0 := by decide +kernel
theorem n8783193_c8_prefix381 : (solutionPrefix 8783193 8 381).length=2200 := by
  change (solutionPrefix 8783193 8 380 ++ rowSolutions 8783193 8 380).length=2200
  rw [List.length_append, n8783193_c8_prefix380, n8783193_c8_row380]

theorem n8783193_c8_row381 : (rowSolutions 8783193 8 381).length=0 := by decide +kernel
theorem n8783193_c8_prefix382 : (solutionPrefix 8783193 8 382).length=2200 := by
  change (solutionPrefix 8783193 8 381 ++ rowSolutions 8783193 8 381).length=2200
  rw [List.length_append, n8783193_c8_prefix381, n8783193_c8_row381]

theorem n8783193_c8_row382 : (rowSolutions 8783193 8 382).length=0 := by decide +kernel
theorem n8783193_c8_prefix383 : (solutionPrefix 8783193 8 383).length=2200 := by
  change (solutionPrefix 8783193 8 382 ++ rowSolutions 8783193 8 382).length=2200
  rw [List.length_append, n8783193_c8_prefix382, n8783193_c8_row382]

theorem n8783193_c8_row383 : (rowSolutions 8783193 8 383).length=8 := by decide +kernel
theorem n8783193_c8_prefix384 : (solutionPrefix 8783193 8 384).length=2208 := by
  change (solutionPrefix 8783193 8 383 ++ rowSolutions 8783193 8 383).length=2208
  rw [List.length_append, n8783193_c8_prefix383, n8783193_c8_row383]

theorem n8783193_c8_row384 : (rowSolutions 8783193 8 384).length=0 := by decide +kernel
theorem n8783193_c8_prefix385 : (solutionPrefix 8783193 8 385).length=2208 := by
  change (solutionPrefix 8783193 8 384 ++ rowSolutions 8783193 8 384).length=2208
  rw [List.length_append, n8783193_c8_prefix384, n8783193_c8_row384]

theorem n8783193_c8_row385 : (rowSolutions 8783193 8 385).length=8 := by decide +kernel
theorem n8783193_c8_prefix386 : (solutionPrefix 8783193 8 386).length=2216 := by
  change (solutionPrefix 8783193 8 385 ++ rowSolutions 8783193 8 385).length=2216
  rw [List.length_append, n8783193_c8_prefix385, n8783193_c8_row385]

theorem n8783193_c8_row386 : (rowSolutions 8783193 8 386).length=8 := by decide +kernel
theorem n8783193_c8_prefix387 : (solutionPrefix 8783193 8 387).length=2224 := by
  change (solutionPrefix 8783193 8 386 ++ rowSolutions 8783193 8 386).length=2224
  rw [List.length_append, n8783193_c8_prefix386, n8783193_c8_row386]

theorem n8783193_c8_row387 : (rowSolutions 8783193 8 387).length=32 := by decide +kernel
theorem n8783193_c8_prefix388 : (solutionPrefix 8783193 8 388).length=2256 := by
  change (solutionPrefix 8783193 8 387 ++ rowSolutions 8783193 8 387).length=2256
  rw [List.length_append, n8783193_c8_prefix387, n8783193_c8_row387]

theorem n8783193_c8_row388 : (rowSolutions 8783193 8 388).length=0 := by decide +kernel
theorem n8783193_c8_prefix389 : (solutionPrefix 8783193 8 389).length=2256 := by
  change (solutionPrefix 8783193 8 388 ++ rowSolutions 8783193 8 388).length=2256
  rw [List.length_append, n8783193_c8_prefix388, n8783193_c8_row388]

theorem n8783193_c8_row389 : (rowSolutions 8783193 8 389).length=0 := by decide +kernel
theorem n8783193_c8_prefix390 : (solutionPrefix 8783193 8 390).length=2256 := by
  change (solutionPrefix 8783193 8 389 ++ rowSolutions 8783193 8 389).length=2256
  rw [List.length_append, n8783193_c8_prefix389, n8783193_c8_row389]

theorem n8783193_c8_row390 : (rowSolutions 8783193 8 390).length=0 := by decide +kernel
theorem n8783193_c8_prefix391 : (solutionPrefix 8783193 8 391).length=2256 := by
  change (solutionPrefix 8783193 8 390 ++ rowSolutions 8783193 8 390).length=2256
  rw [List.length_append, n8783193_c8_prefix390, n8783193_c8_row390]

theorem n8783193_c8_row391 : (rowSolutions 8783193 8 391).length=0 := by decide +kernel
theorem n8783193_c8_prefix392 : (solutionPrefix 8783193 8 392).length=2256 := by
  change (solutionPrefix 8783193 8 391 ++ rowSolutions 8783193 8 391).length=2256
  rw [List.length_append, n8783193_c8_prefix391, n8783193_c8_row391]

theorem n8783193_c8_row392 : (rowSolutions 8783193 8 392).length=16 := by decide +kernel
theorem n8783193_c8_prefix393 : (solutionPrefix 8783193 8 393).length=2272 := by
  change (solutionPrefix 8783193 8 392 ++ rowSolutions 8783193 8 392).length=2272
  rw [List.length_append, n8783193_c8_prefix392, n8783193_c8_row392]

theorem n8783193_c8_row393 : (rowSolutions 8783193 8 393).length=0 := by decide +kernel
theorem n8783193_c8_prefix394 : (solutionPrefix 8783193 8 394).length=2272 := by
  change (solutionPrefix 8783193 8 393 ++ rowSolutions 8783193 8 393).length=2272
  rw [List.length_append, n8783193_c8_prefix393, n8783193_c8_row393]

theorem n8783193_c8_row394 : (rowSolutions 8783193 8 394).length=0 := by decide +kernel
theorem n8783193_c8_prefix395 : (solutionPrefix 8783193 8 395).length=2272 := by
  change (solutionPrefix 8783193 8 394 ++ rowSolutions 8783193 8 394).length=2272
  rw [List.length_append, n8783193_c8_prefix394, n8783193_c8_row394]

theorem n8783193_c8_row395 : (rowSolutions 8783193 8 395).length=0 := by decide +kernel
theorem n8783193_c8_prefix396 : (solutionPrefix 8783193 8 396).length=2272 := by
  change (solutionPrefix 8783193 8 395 ++ rowSolutions 8783193 8 395).length=2272
  rw [List.length_append, n8783193_c8_prefix395, n8783193_c8_row395]

theorem n8783193_c8_row396 : (rowSolutions 8783193 8 396).length=0 := by decide +kernel
theorem n8783193_c8_prefix397 : (solutionPrefix 8783193 8 397).length=2272 := by
  change (solutionPrefix 8783193 8 396 ++ rowSolutions 8783193 8 396).length=2272
  rw [List.length_append, n8783193_c8_prefix396, n8783193_c8_row396]

theorem n8783193_c8_row397 : (rowSolutions 8783193 8 397).length=8 := by decide +kernel
theorem n8783193_c8_prefix398 : (solutionPrefix 8783193 8 398).length=2280 := by
  change (solutionPrefix 8783193 8 397 ++ rowSolutions 8783193 8 397).length=2280
  rw [List.length_append, n8783193_c8_prefix397, n8783193_c8_row397]

theorem n8783193_c8_row398 : (rowSolutions 8783193 8 398).length=16 := by decide +kernel
theorem n8783193_c8_prefix399 : (solutionPrefix 8783193 8 399).length=2296 := by
  change (solutionPrefix 8783193 8 398 ++ rowSolutions 8783193 8 398).length=2296
  rw [List.length_append, n8783193_c8_prefix398, n8783193_c8_row398]

theorem n8783193_c8_row399 : (rowSolutions 8783193 8 399).length=0 := by decide +kernel
theorem n8783193_c8_prefix400 : (solutionPrefix 8783193 8 400).length=2296 := by
  change (solutionPrefix 8783193 8 399 ++ rowSolutions 8783193 8 399).length=2296
  rw [List.length_append, n8783193_c8_prefix399, n8783193_c8_row399]

theorem n8783193_c8_row400 : (rowSolutions 8783193 8 400).length=0 := by decide +kernel
theorem n8783193_c8_prefix401 : (solutionPrefix 8783193 8 401).length=2296 := by
  change (solutionPrefix 8783193 8 400 ++ rowSolutions 8783193 8 400).length=2296
  rw [List.length_append, n8783193_c8_prefix400, n8783193_c8_row400]

theorem n8783193_c8_row401 : (rowSolutions 8783193 8 401).length=0 := by decide +kernel
theorem n8783193_c8_prefix402 : (solutionPrefix 8783193 8 402).length=2296 := by
  change (solutionPrefix 8783193 8 401 ++ rowSolutions 8783193 8 401).length=2296
  rw [List.length_append, n8783193_c8_prefix401, n8783193_c8_row401]

theorem n8783193_c8_row402 : (rowSolutions 8783193 8 402).length=0 := by decide +kernel
theorem n8783193_c8_prefix403 : (solutionPrefix 8783193 8 403).length=2296 := by
  change (solutionPrefix 8783193 8 402 ++ rowSolutions 8783193 8 402).length=2296
  rw [List.length_append, n8783193_c8_prefix402, n8783193_c8_row402]

theorem n8783193_c8_row403 : (rowSolutions 8783193 8 403).length=16 := by decide +kernel
theorem n8783193_c8_prefix404 : (solutionPrefix 8783193 8 404).length=2312 := by
  change (solutionPrefix 8783193 8 403 ++ rowSolutions 8783193 8 403).length=2312
  rw [List.length_append, n8783193_c8_prefix403, n8783193_c8_row403]

theorem n8783193_c8_row404 : (rowSolutions 8783193 8 404).length=0 := by decide +kernel
theorem n8783193_c8_prefix405 : (solutionPrefix 8783193 8 405).length=2312 := by
  change (solutionPrefix 8783193 8 404 ++ rowSolutions 8783193 8 404).length=2312
  rw [List.length_append, n8783193_c8_prefix404, n8783193_c8_row404]

theorem n8783193_c8_row405 : (rowSolutions 8783193 8 405).length=32 := by decide +kernel
theorem n8783193_c8_prefix406 : (solutionPrefix 8783193 8 406).length=2344 := by
  change (solutionPrefix 8783193 8 405 ++ rowSolutions 8783193 8 405).length=2344
  rw [List.length_append, n8783193_c8_prefix405, n8783193_c8_row405]

theorem n8783193_c8_row406 : (rowSolutions 8783193 8 406).length=0 := by decide +kernel
theorem n8783193_c8_prefix407 : (solutionPrefix 8783193 8 407).length=2344 := by
  change (solutionPrefix 8783193 8 406 ++ rowSolutions 8783193 8 406).length=2344
  rw [List.length_append, n8783193_c8_prefix406, n8783193_c8_row406]

theorem n8783193_c8_row407 : (rowSolutions 8783193 8 407).length=0 := by decide +kernel
theorem n8783193_c8_prefix408 : (solutionPrefix 8783193 8 408).length=2344 := by
  change (solutionPrefix 8783193 8 407 ++ rowSolutions 8783193 8 407).length=2344
  rw [List.length_append, n8783193_c8_prefix407, n8783193_c8_row407]

theorem n8783193_c8_row408 : (rowSolutions 8783193 8 408).length=16 := by decide +kernel
theorem n8783193_c8_prefix409 : (solutionPrefix 8783193 8 409).length=2360 := by
  change (solutionPrefix 8783193 8 408 ++ rowSolutions 8783193 8 408).length=2360
  rw [List.length_append, n8783193_c8_prefix408, n8783193_c8_row408]

theorem n8783193_c8_row409 : (rowSolutions 8783193 8 409).length=0 := by decide +kernel
theorem n8783193_c8_prefix410 : (solutionPrefix 8783193 8 410).length=2360 := by
  change (solutionPrefix 8783193 8 409 ++ rowSolutions 8783193 8 409).length=2360
  rw [List.length_append, n8783193_c8_prefix409, n8783193_c8_row409]

theorem n8783193_c8_row410 : (rowSolutions 8783193 8 410).length=16 := by decide +kernel
theorem n8783193_c8_prefix411 : (solutionPrefix 8783193 8 411).length=2376 := by
  change (solutionPrefix 8783193 8 410 ++ rowSolutions 8783193 8 410).length=2376
  rw [List.length_append, n8783193_c8_prefix410, n8783193_c8_row410]

theorem n8783193_c8_row411 : (rowSolutions 8783193 8 411).length=0 := by decide +kernel
theorem n8783193_c8_prefix412 : (solutionPrefix 8783193 8 412).length=2376 := by
  change (solutionPrefix 8783193 8 411 ++ rowSolutions 8783193 8 411).length=2376
  rw [List.length_append, n8783193_c8_prefix411, n8783193_c8_row411]

theorem n8783193_c8_row412 : (rowSolutions 8783193 8 412).length=16 := by decide +kernel
theorem n8783193_c8_prefix413 : (solutionPrefix 8783193 8 413).length=2392 := by
  change (solutionPrefix 8783193 8 412 ++ rowSolutions 8783193 8 412).length=2392
  rw [List.length_append, n8783193_c8_prefix412, n8783193_c8_row412]

theorem n8783193_c8_row413 : (rowSolutions 8783193 8 413).length=0 := by decide +kernel
theorem n8783193_c8_prefix414 : (solutionPrefix 8783193 8 414).length=2392 := by
  change (solutionPrefix 8783193 8 413 ++ rowSolutions 8783193 8 413).length=2392
  rw [List.length_append, n8783193_c8_prefix413, n8783193_c8_row413]

theorem n8783193_c8_row414 : (rowSolutions 8783193 8 414).length=0 := by decide +kernel
theorem n8783193_c8_prefix415 : (solutionPrefix 8783193 8 415).length=2392 := by
  change (solutionPrefix 8783193 8 414 ++ rowSolutions 8783193 8 414).length=2392
  rw [List.length_append, n8783193_c8_prefix414, n8783193_c8_row414]

theorem n8783193_c8_row415 : (rowSolutions 8783193 8 415).length=0 := by decide +kernel
theorem n8783193_c8_prefix416 : (solutionPrefix 8783193 8 416).length=2392 := by
  change (solutionPrefix 8783193 8 415 ++ rowSolutions 8783193 8 415).length=2392
  rw [List.length_append, n8783193_c8_prefix415, n8783193_c8_row415]

theorem n8783193_c8_row416 : (rowSolutions 8783193 8 416).length=0 := by decide +kernel
theorem n8783193_c8_prefix417 : (solutionPrefix 8783193 8 417).length=2392 := by
  change (solutionPrefix 8783193 8 416 ++ rowSolutions 8783193 8 416).length=2392
  rw [List.length_append, n8783193_c8_prefix416, n8783193_c8_row416]

theorem n8783193_c8_row417 : (rowSolutions 8783193 8 417).length=0 := by decide +kernel
theorem n8783193_c8_prefix418 : (solutionPrefix 8783193 8 418).length=2392 := by
  change (solutionPrefix 8783193 8 417 ++ rowSolutions 8783193 8 417).length=2392
  rw [List.length_append, n8783193_c8_prefix417, n8783193_c8_row417]

theorem n8783193_c8_row418 : (rowSolutions 8783193 8 418).length=0 := by decide +kernel
theorem n8783193_c8_prefix419 : (solutionPrefix 8783193 8 419).length=2392 := by
  change (solutionPrefix 8783193 8 418 ++ rowSolutions 8783193 8 418).length=2392
  rw [List.length_append, n8783193_c8_prefix418, n8783193_c8_row418]

theorem n8783193_c8_row419 : (rowSolutions 8783193 8 419).length=0 := by decide +kernel
theorem n8783193_c8_prefix420 : (solutionPrefix 8783193 8 420).length=2392 := by
  change (solutionPrefix 8783193 8 419 ++ rowSolutions 8783193 8 419).length=2392
  rw [List.length_append, n8783193_c8_prefix419, n8783193_c8_row419]

theorem n8783193_c8_row420 : (rowSolutions 8783193 8 420).length=32 := by decide +kernel
theorem n8783193_c8_prefix421 : (solutionPrefix 8783193 8 421).length=2424 := by
  change (solutionPrefix 8783193 8 420 ++ rowSolutions 8783193 8 420).length=2424
  rw [List.length_append, n8783193_c8_prefix420, n8783193_c8_row420]

theorem n8783193_c8_row421 : (rowSolutions 8783193 8 421).length=0 := by decide +kernel
theorem n8783193_c8_prefix422 : (solutionPrefix 8783193 8 422).length=2424 := by
  change (solutionPrefix 8783193 8 421 ++ rowSolutions 8783193 8 421).length=2424
  rw [List.length_append, n8783193_c8_prefix421, n8783193_c8_row421]

theorem n8783193_c8_row422 : (rowSolutions 8783193 8 422).length=0 := by decide +kernel
theorem n8783193_c8_prefix423 : (solutionPrefix 8783193 8 423).length=2424 := by
  change (solutionPrefix 8783193 8 422 ++ rowSolutions 8783193 8 422).length=2424
  rw [List.length_append, n8783193_c8_prefix422, n8783193_c8_row422]

theorem n8783193_c8_row423 : (rowSolutions 8783193 8 423).length=0 := by decide +kernel
theorem n8783193_c8_prefix424 : (solutionPrefix 8783193 8 424).length=2424 := by
  change (solutionPrefix 8783193 8 423 ++ rowSolutions 8783193 8 423).length=2424
  rw [List.length_append, n8783193_c8_prefix423, n8783193_c8_row423]

theorem n8783193_c8_row424 : (rowSolutions 8783193 8 424).length=0 := by decide +kernel
theorem n8783193_c8_prefix425 : (solutionPrefix 8783193 8 425).length=2424 := by
  change (solutionPrefix 8783193 8 424 ++ rowSolutions 8783193 8 424).length=2424
  rw [List.length_append, n8783193_c8_prefix424, n8783193_c8_row424]

theorem n8783193_c8_row425 : (rowSolutions 8783193 8 425).length=16 := by decide +kernel
theorem n8783193_c8_prefix426 : (solutionPrefix 8783193 8 426).length=2440 := by
  change (solutionPrefix 8783193 8 425 ++ rowSolutions 8783193 8 425).length=2440
  rw [List.length_append, n8783193_c8_prefix425, n8783193_c8_row425]

theorem n8783193_c8_row426 : (rowSolutions 8783193 8 426).length=0 := by decide +kernel
theorem n8783193_c8_prefix427 : (solutionPrefix 8783193 8 427).length=2440 := by
  change (solutionPrefix 8783193 8 426 ++ rowSolutions 8783193 8 426).length=2440
  rw [List.length_append, n8783193_c8_prefix426, n8783193_c8_row426]

theorem n8783193_c8_row427 : (rowSolutions 8783193 8 427).length=8 := by decide +kernel
theorem n8783193_c8_prefix428 : (solutionPrefix 8783193 8 428).length=2448 := by
  change (solutionPrefix 8783193 8 427 ++ rowSolutions 8783193 8 427).length=2448
  rw [List.length_append, n8783193_c8_prefix427, n8783193_c8_row427]

theorem n8783193_c8_row428 : (rowSolutions 8783193 8 428).length=16 := by decide +kernel
theorem n8783193_c8_prefix429 : (solutionPrefix 8783193 8 429).length=2464 := by
  change (solutionPrefix 8783193 8 428 ++ rowSolutions 8783193 8 428).length=2464
  rw [List.length_append, n8783193_c8_prefix428, n8783193_c8_row428]

theorem n8783193_c8_row429 : (rowSolutions 8783193 8 429).length=0 := by decide +kernel
theorem n8783193_c8_prefix430 : (solutionPrefix 8783193 8 430).length=2464 := by
  change (solutionPrefix 8783193 8 429 ++ rowSolutions 8783193 8 429).length=2464
  rw [List.length_append, n8783193_c8_prefix429, n8783193_c8_row429]

theorem n8783193_c8_row430 : (rowSolutions 8783193 8 430).length=8 := by decide +kernel
theorem n8783193_c8_prefix431 : (solutionPrefix 8783193 8 431).length=2472 := by
  change (solutionPrefix 8783193 8 430 ++ rowSolutions 8783193 8 430).length=2472
  rw [List.length_append, n8783193_c8_prefix430, n8783193_c8_row430]

theorem n8783193_c8_row431 : (rowSolutions 8783193 8 431).length=0 := by decide +kernel
theorem n8783193_c8_prefix432 : (solutionPrefix 8783193 8 432).length=2472 := by
  change (solutionPrefix 8783193 8 431 ++ rowSolutions 8783193 8 431).length=2472
  rw [List.length_append, n8783193_c8_prefix431, n8783193_c8_row431]

theorem n8783193_c8_row432 : (rowSolutions 8783193 8 432).length=0 := by decide +kernel
theorem n8783193_c8_prefix433 : (solutionPrefix 8783193 8 433).length=2472 := by
  change (solutionPrefix 8783193 8 432 ++ rowSolutions 8783193 8 432).length=2472
  rw [List.length_append, n8783193_c8_prefix432, n8783193_c8_row432]

theorem n8783193_c8_row433 : (rowSolutions 8783193 8 433).length=0 := by decide +kernel
theorem n8783193_c8_prefix434 : (solutionPrefix 8783193 8 434).length=2472 := by
  change (solutionPrefix 8783193 8 433 ++ rowSolutions 8783193 8 433).length=2472
  rw [List.length_append, n8783193_c8_prefix433, n8783193_c8_row433]

theorem n8783193_c8_row434 : (rowSolutions 8783193 8 434).length=0 := by decide +kernel
theorem n8783193_c8_prefix435 : (solutionPrefix 8783193 8 435).length=2472 := by
  change (solutionPrefix 8783193 8 434 ++ rowSolutions 8783193 8 434).length=2472
  rw [List.length_append, n8783193_c8_prefix434, n8783193_c8_row434]

theorem n8783193_c8_row435 : (rowSolutions 8783193 8 435).length=16 := by decide +kernel
theorem n8783193_c8_prefix436 : (solutionPrefix 8783193 8 436).length=2488 := by
  change (solutionPrefix 8783193 8 435 ++ rowSolutions 8783193 8 435).length=2488
  rw [List.length_append, n8783193_c8_prefix435, n8783193_c8_row435]

theorem n8783193_c8_row436 : (rowSolutions 8783193 8 436).length=8 := by decide +kernel
theorem n8783193_c8_prefix437 : (solutionPrefix 8783193 8 437).length=2496 := by
  change (solutionPrefix 8783193 8 436 ++ rowSolutions 8783193 8 436).length=2496
  rw [List.length_append, n8783193_c8_prefix436, n8783193_c8_row436]

theorem n8783193_c8_row437 : (rowSolutions 8783193 8 437).length=0 := by decide +kernel
theorem n8783193_c8_prefix438 : (solutionPrefix 8783193 8 438).length=2496 := by
  change (solutionPrefix 8783193 8 437 ++ rowSolutions 8783193 8 437).length=2496
  rw [List.length_append, n8783193_c8_prefix437, n8783193_c8_row437]

theorem n8783193_c8_row438 : (rowSolutions 8783193 8 438).length=16 := by decide +kernel
theorem n8783193_c8_prefix439 : (solutionPrefix 8783193 8 439).length=2512 := by
  change (solutionPrefix 8783193 8 438 ++ rowSolutions 8783193 8 438).length=2512
  rw [List.length_append, n8783193_c8_prefix438, n8783193_c8_row438]

theorem n8783193_c8_row439 : (rowSolutions 8783193 8 439).length=8 := by decide +kernel
theorem n8783193_c8_prefix440 : (solutionPrefix 8783193 8 440).length=2520 := by
  change (solutionPrefix 8783193 8 439 ++ rowSolutions 8783193 8 439).length=2520
  rw [List.length_append, n8783193_c8_prefix439, n8783193_c8_row439]

theorem n8783193_c8_row440 : (rowSolutions 8783193 8 440).length=16 := by decide +kernel
theorem n8783193_c8_prefix441 : (solutionPrefix 8783193 8 441).length=2536 := by
  change (solutionPrefix 8783193 8 440 ++ rowSolutions 8783193 8 440).length=2536
  rw [List.length_append, n8783193_c8_prefix440, n8783193_c8_row440]

theorem n8783193_c8_row441 : (rowSolutions 8783193 8 441).length=0 := by decide +kernel
theorem n8783193_c8_prefix442 : (solutionPrefix 8783193 8 442).length=2536 := by
  change (solutionPrefix 8783193 8 441 ++ rowSolutions 8783193 8 441).length=2536
  rw [List.length_append, n8783193_c8_prefix441, n8783193_c8_row441]

theorem n8783193_c8_row442 : (rowSolutions 8783193 8 442).length=0 := by decide +kernel
theorem n8783193_c8_prefix443 : (solutionPrefix 8783193 8 443).length=2536 := by
  change (solutionPrefix 8783193 8 442 ++ rowSolutions 8783193 8 442).length=2536
  rw [List.length_append, n8783193_c8_prefix442, n8783193_c8_row442]

theorem n8783193_c8_row443 : (rowSolutions 8783193 8 443).length=8 := by decide +kernel
theorem n8783193_c8_prefix444 : (solutionPrefix 8783193 8 444).length=2544 := by
  change (solutionPrefix 8783193 8 443 ++ rowSolutions 8783193 8 443).length=2544
  rw [List.length_append, n8783193_c8_prefix443, n8783193_c8_row443]

theorem n8783193_c8_row444 : (rowSolutions 8783193 8 444).length=0 := by decide +kernel
theorem n8783193_c8_prefix445 : (solutionPrefix 8783193 8 445).length=2544 := by
  change (solutionPrefix 8783193 8 444 ++ rowSolutions 8783193 8 444).length=2544
  rw [List.length_append, n8783193_c8_prefix444, n8783193_c8_row444]

theorem n8783193_c8_row445 : (rowSolutions 8783193 8 445).length=0 := by decide +kernel
theorem n8783193_c8_prefix446 : (solutionPrefix 8783193 8 446).length=2544 := by
  change (solutionPrefix 8783193 8 445 ++ rowSolutions 8783193 8 445).length=2544
  rw [List.length_append, n8783193_c8_prefix445, n8783193_c8_row445]

theorem n8783193_c8_row446 : (rowSolutions 8783193 8 446).length=0 := by decide +kernel
theorem n8783193_c8_prefix447 : (solutionPrefix 8783193 8 447).length=2544 := by
  change (solutionPrefix 8783193 8 446 ++ rowSolutions 8783193 8 446).length=2544
  rw [List.length_append, n8783193_c8_prefix446, n8783193_c8_row446]

theorem n8783193_c8_row447 : (rowSolutions 8783193 8 447).length=0 := by decide +kernel
theorem n8783193_c8_prefix448 : (solutionPrefix 8783193 8 448).length=2544 := by
  change (solutionPrefix 8783193 8 447 ++ rowSolutions 8783193 8 447).length=2544
  rw [List.length_append, n8783193_c8_prefix447, n8783193_c8_row447]

theorem n8783193_c8_row448 : (rowSolutions 8783193 8 448).length=16 := by decide +kernel
theorem n8783193_c8_prefix449 : (solutionPrefix 8783193 8 449).length=2560 := by
  change (solutionPrefix 8783193 8 448 ++ rowSolutions 8783193 8 448).length=2560
  rw [List.length_append, n8783193_c8_prefix448, n8783193_c8_row448]

theorem n8783193_c8_row449 : (rowSolutions 8783193 8 449).length=0 := by decide +kernel
theorem n8783193_c8_prefix450 : (solutionPrefix 8783193 8 450).length=2560 := by
  change (solutionPrefix 8783193 8 449 ++ rowSolutions 8783193 8 449).length=2560
  rw [List.length_append, n8783193_c8_prefix449, n8783193_c8_row449]

theorem n8783193_c8_row450 : (rowSolutions 8783193 8 450).length=0 := by decide +kernel
theorem n8783193_c8_prefix451 : (solutionPrefix 8783193 8 451).length=2560 := by
  change (solutionPrefix 8783193 8 450 ++ rowSolutions 8783193 8 450).length=2560
  rw [List.length_append, n8783193_c8_prefix450, n8783193_c8_row450]

theorem n8783193_c8_row451 : (rowSolutions 8783193 8 451).length=0 := by decide +kernel
theorem n8783193_c8_prefix452 : (solutionPrefix 8783193 8 452).length=2560 := by
  change (solutionPrefix 8783193 8 451 ++ rowSolutions 8783193 8 451).length=2560
  rw [List.length_append, n8783193_c8_prefix451, n8783193_c8_row451]

theorem n8783193_c8_row452 : (rowSolutions 8783193 8 452).length=0 := by decide +kernel
theorem n8783193_c8_prefix453 : (solutionPrefix 8783193 8 453).length=2560 := by
  change (solutionPrefix 8783193 8 452 ++ rowSolutions 8783193 8 452).length=2560
  rw [List.length_append, n8783193_c8_prefix452, n8783193_c8_row452]

theorem n8783193_c8_row453 : (rowSolutions 8783193 8 453).length=0 := by decide +kernel
theorem n8783193_c8_prefix454 : (solutionPrefix 8783193 8 454).length=2560 := by
  change (solutionPrefix 8783193 8 453 ++ rowSolutions 8783193 8 453).length=2560
  rw [List.length_append, n8783193_c8_prefix453, n8783193_c8_row453]

theorem n8783193_c8_row454 : (rowSolutions 8783193 8 454).length=0 := by decide +kernel
theorem n8783193_c8_prefix455 : (solutionPrefix 8783193 8 455).length=2560 := by
  change (solutionPrefix 8783193 8 454 ++ rowSolutions 8783193 8 454).length=2560
  rw [List.length_append, n8783193_c8_prefix454, n8783193_c8_row454]

theorem n8783193_c8_row455 : (rowSolutions 8783193 8 455).length=0 := by decide +kernel
theorem n8783193_c8_prefix456 : (solutionPrefix 8783193 8 456).length=2560 := by
  change (solutionPrefix 8783193 8 455 ++ rowSolutions 8783193 8 455).length=2560
  rw [List.length_append, n8783193_c8_prefix455, n8783193_c8_row455]

theorem n8783193_c8_row456 : (rowSolutions 8783193 8 456).length=0 := by decide +kernel
theorem n8783193_c8_prefix457 : (solutionPrefix 8783193 8 457).length=2560 := by
  change (solutionPrefix 8783193 8 456 ++ rowSolutions 8783193 8 456).length=2560
  rw [List.length_append, n8783193_c8_prefix456, n8783193_c8_row456]

theorem n8783193_c8_row457 : (rowSolutions 8783193 8 457).length=0 := by decide +kernel
theorem n8783193_c8_prefix458 : (solutionPrefix 8783193 8 458).length=2560 := by
  change (solutionPrefix 8783193 8 457 ++ rowSolutions 8783193 8 457).length=2560
  rw [List.length_append, n8783193_c8_prefix457, n8783193_c8_row457]

theorem n8783193_c8_row458 : (rowSolutions 8783193 8 458).length=8 := by decide +kernel
theorem n8783193_c8_prefix459 : (solutionPrefix 8783193 8 459).length=2568 := by
  change (solutionPrefix 8783193 8 458 ++ rowSolutions 8783193 8 458).length=2568
  rw [List.length_append, n8783193_c8_prefix458, n8783193_c8_row458]

theorem n8783193_c8_row459 : (rowSolutions 8783193 8 459).length=0 := by decide +kernel
theorem n8783193_c8_prefix460 : (solutionPrefix 8783193 8 460).length=2568 := by
  change (solutionPrefix 8783193 8 459 ++ rowSolutions 8783193 8 459).length=2568
  rw [List.length_append, n8783193_c8_prefix459, n8783193_c8_row459]

theorem n8783193_c8_row460 : (rowSolutions 8783193 8 460).length=0 := by decide +kernel
theorem n8783193_c8_prefix461 : (solutionPrefix 8783193 8 461).length=2568 := by
  change (solutionPrefix 8783193 8 460 ++ rowSolutions 8783193 8 460).length=2568
  rw [List.length_append, n8783193_c8_prefix460, n8783193_c8_row460]

theorem n8783193_c8_row461 : (rowSolutions 8783193 8 461).length=0 := by decide +kernel
theorem n8783193_c8_prefix462 : (solutionPrefix 8783193 8 462).length=2568 := by
  change (solutionPrefix 8783193 8 461 ++ rowSolutions 8783193 8 461).length=2568
  rw [List.length_append, n8783193_c8_prefix461, n8783193_c8_row461]

theorem n8783193_c8_row462 : (rowSolutions 8783193 8 462).length=16 := by decide +kernel
theorem n8783193_c8_prefix463 : (solutionPrefix 8783193 8 463).length=2584 := by
  change (solutionPrefix 8783193 8 462 ++ rowSolutions 8783193 8 462).length=2584
  rw [List.length_append, n8783193_c8_prefix462, n8783193_c8_row462]

theorem n8783193_c8_row463 : (rowSolutions 8783193 8 463).length=16 := by decide +kernel
theorem n8783193_c8_prefix464 : (solutionPrefix 8783193 8 464).length=2600 := by
  change (solutionPrefix 8783193 8 463 ++ rowSolutions 8783193 8 463).length=2600
  rw [List.length_append, n8783193_c8_prefix463, n8783193_c8_row463]

theorem n8783193_c8_row464 : (rowSolutions 8783193 8 464).length=16 := by decide +kernel
theorem n8783193_c8_prefix465 : (solutionPrefix 8783193 8 465).length=2616 := by
  change (solutionPrefix 8783193 8 464 ++ rowSolutions 8783193 8 464).length=2616
  rw [List.length_append, n8783193_c8_prefix464, n8783193_c8_row464]

theorem n8783193_c8_row465 : (rowSolutions 8783193 8 465).length=32 := by decide +kernel
theorem n8783193_c8_prefix466 : (solutionPrefix 8783193 8 466).length=2648 := by
  change (solutionPrefix 8783193 8 465 ++ rowSolutions 8783193 8 465).length=2648
  rw [List.length_append, n8783193_c8_prefix465, n8783193_c8_row465]

theorem n8783193_c8_row466 : (rowSolutions 8783193 8 466).length=0 := by decide +kernel
theorem n8783193_c8_prefix467 : (solutionPrefix 8783193 8 467).length=2648 := by
  change (solutionPrefix 8783193 8 466 ++ rowSolutions 8783193 8 466).length=2648
  rw [List.length_append, n8783193_c8_prefix466, n8783193_c8_row466]

theorem n8783193_c8_row467 : (rowSolutions 8783193 8 467).length=16 := by decide +kernel
theorem n8783193_c8_prefix468 : (solutionPrefix 8783193 8 468).length=2664 := by
  change (solutionPrefix 8783193 8 467 ++ rowSolutions 8783193 8 467).length=2664
  rw [List.length_append, n8783193_c8_prefix467, n8783193_c8_row467]

theorem n8783193_c8_row468 : (rowSolutions 8783193 8 468).length=16 := by decide +kernel
theorem n8783193_c8_prefix469 : (solutionPrefix 8783193 8 469).length=2680 := by
  change (solutionPrefix 8783193 8 468 ++ rowSolutions 8783193 8 468).length=2680
  rw [List.length_append, n8783193_c8_prefix468, n8783193_c8_row468]

theorem n8783193_c8_row469 : (rowSolutions 8783193 8 469).length=0 := by decide +kernel
theorem n8783193_c8_prefix470 : (solutionPrefix 8783193 8 470).length=2680 := by
  change (solutionPrefix 8783193 8 469 ++ rowSolutions 8783193 8 469).length=2680
  rw [List.length_append, n8783193_c8_prefix469, n8783193_c8_row469]

theorem n8783193_c8_row470 : (rowSolutions 8783193 8 470).length=16 := by decide +kernel
theorem n8783193_c8_prefix471 : (solutionPrefix 8783193 8 471).length=2696 := by
  change (solutionPrefix 8783193 8 470 ++ rowSolutions 8783193 8 470).length=2696
  rw [List.length_append, n8783193_c8_prefix470, n8783193_c8_row470]

theorem n8783193_c8_row471 : (rowSolutions 8783193 8 471).length=0 := by decide +kernel
theorem n8783193_c8_prefix472 : (solutionPrefix 8783193 8 472).length=2696 := by
  change (solutionPrefix 8783193 8 471 ++ rowSolutions 8783193 8 471).length=2696
  rw [List.length_append, n8783193_c8_prefix471, n8783193_c8_row471]

theorem n8783193_c8_row472 : (rowSolutions 8783193 8 472).length=0 := by decide +kernel
theorem n8783193_c8_prefix473 : (solutionPrefix 8783193 8 473).length=2696 := by
  change (solutionPrefix 8783193 8 472 ++ rowSolutions 8783193 8 472).length=2696
  rw [List.length_append, n8783193_c8_prefix472, n8783193_c8_row472]

theorem n8783193_c8_row473 : (rowSolutions 8783193 8 473).length=0 := by decide +kernel
theorem n8783193_c8_prefix474 : (solutionPrefix 8783193 8 474).length=2696 := by
  change (solutionPrefix 8783193 8 473 ++ rowSolutions 8783193 8 473).length=2696
  rw [List.length_append, n8783193_c8_prefix473, n8783193_c8_row473]

theorem n8783193_c8_row474 : (rowSolutions 8783193 8 474).length=0 := by decide +kernel
theorem n8783193_c8_prefix475 : (solutionPrefix 8783193 8 475).length=2696 := by
  change (solutionPrefix 8783193 8 474 ++ rowSolutions 8783193 8 474).length=2696
  rw [List.length_append, n8783193_c8_prefix474, n8783193_c8_row474]

theorem n8783193_c8_row475 : (rowSolutions 8783193 8 475).length=0 := by decide +kernel
theorem n8783193_c8_prefix476 : (solutionPrefix 8783193 8 476).length=2696 := by
  change (solutionPrefix 8783193 8 475 ++ rowSolutions 8783193 8 475).length=2696
  rw [List.length_append, n8783193_c8_prefix475, n8783193_c8_row475]

theorem n8783193_c8_row476 : (rowSolutions 8783193 8 476).length=0 := by decide +kernel
theorem n8783193_c8_prefix477 : (solutionPrefix 8783193 8 477).length=2696 := by
  change (solutionPrefix 8783193 8 476 ++ rowSolutions 8783193 8 476).length=2696
  rw [List.length_append, n8783193_c8_prefix476, n8783193_c8_row476]

theorem n8783193_c8_row477 : (rowSolutions 8783193 8 477).length=16 := by decide +kernel
theorem n8783193_c8_prefix478 : (solutionPrefix 8783193 8 478).length=2712 := by
  change (solutionPrefix 8783193 8 477 ++ rowSolutions 8783193 8 477).length=2712
  rw [List.length_append, n8783193_c8_prefix477, n8783193_c8_row477]

theorem n8783193_c8_row478 : (rowSolutions 8783193 8 478).length=16 := by decide +kernel
theorem n8783193_c8_prefix479 : (solutionPrefix 8783193 8 479).length=2728 := by
  change (solutionPrefix 8783193 8 478 ++ rowSolutions 8783193 8 478).length=2728
  rw [List.length_append, n8783193_c8_prefix478, n8783193_c8_row478]

theorem n8783193_c8_row479 : (rowSolutions 8783193 8 479).length=0 := by decide +kernel
theorem n8783193_c8_prefix480 : (solutionPrefix 8783193 8 480).length=2728 := by
  change (solutionPrefix 8783193 8 479 ++ rowSolutions 8783193 8 479).length=2728
  rw [List.length_append, n8783193_c8_prefix479, n8783193_c8_row479]

theorem n8783193_c8_row480 : (rowSolutions 8783193 8 480).length=32 := by decide +kernel
theorem n8783193_c8_prefix481 : (solutionPrefix 8783193 8 481).length=2760 := by
  change (solutionPrefix 8783193 8 480 ++ rowSolutions 8783193 8 480).length=2760
  rw [List.length_append, n8783193_c8_prefix480, n8783193_c8_row480]

theorem n8783193_c8_row481 : (rowSolutions 8783193 8 481).length=0 := by decide +kernel
theorem n8783193_c8_prefix482 : (solutionPrefix 8783193 8 482).length=2760 := by
  change (solutionPrefix 8783193 8 481 ++ rowSolutions 8783193 8 481).length=2760
  rw [List.length_append, n8783193_c8_prefix481, n8783193_c8_row481]

theorem n8783193_c8_row482 : (rowSolutions 8783193 8 482).length=16 := by decide +kernel
theorem n8783193_c8_prefix483 : (solutionPrefix 8783193 8 483).length=2776 := by
  change (solutionPrefix 8783193 8 482 ++ rowSolutions 8783193 8 482).length=2776
  rw [List.length_append, n8783193_c8_prefix482, n8783193_c8_row482]

theorem n8783193_c8_row483 : (rowSolutions 8783193 8 483).length=16 := by decide +kernel
theorem n8783193_c8_prefix484 : (solutionPrefix 8783193 8 484).length=2792 := by
  change (solutionPrefix 8783193 8 483 ++ rowSolutions 8783193 8 483).length=2792
  rw [List.length_append, n8783193_c8_prefix483, n8783193_c8_row483]

theorem n8783193_c8_row484 : (rowSolutions 8783193 8 484).length=0 := by decide +kernel
theorem n8783193_c8_prefix485 : (solutionPrefix 8783193 8 485).length=2792 := by
  change (solutionPrefix 8783193 8 484 ++ rowSolutions 8783193 8 484).length=2792
  rw [List.length_append, n8783193_c8_prefix484, n8783193_c8_row484]

theorem n8783193_c8_row485 : (rowSolutions 8783193 8 485).length=16 := by decide +kernel
theorem n8783193_c8_prefix486 : (solutionPrefix 8783193 8 486).length=2808 := by
  change (solutionPrefix 8783193 8 485 ++ rowSolutions 8783193 8 485).length=2808
  rw [List.length_append, n8783193_c8_prefix485, n8783193_c8_row485]

theorem n8783193_c8_row486 : (rowSolutions 8783193 8 486).length=0 := by decide +kernel
theorem n8783193_c8_prefix487 : (solutionPrefix 8783193 8 487).length=2808 := by
  change (solutionPrefix 8783193 8 486 ++ rowSolutions 8783193 8 486).length=2808
  rw [List.length_append, n8783193_c8_prefix486, n8783193_c8_row486]

theorem n8783193_c8_row487 : (rowSolutions 8783193 8 487).length=16 := by decide +kernel
theorem n8783193_c8_prefix488 : (solutionPrefix 8783193 8 488).length=2824 := by
  change (solutionPrefix 8783193 8 487 ++ rowSolutions 8783193 8 487).length=2824
  rw [List.length_append, n8783193_c8_prefix487, n8783193_c8_row487]

theorem n8783193_c8_row488 : (rowSolutions 8783193 8 488).length=0 := by decide +kernel
theorem n8783193_c8_prefix489 : (solutionPrefix 8783193 8 489).length=2824 := by
  change (solutionPrefix 8783193 8 488 ++ rowSolutions 8783193 8 488).length=2824
  rw [List.length_append, n8783193_c8_prefix488, n8783193_c8_row488]

theorem n8783193_c8_row489 : (rowSolutions 8783193 8 489).length=0 := by decide +kernel
theorem n8783193_c8_prefix490 : (solutionPrefix 8783193 8 490).length=2824 := by
  change (solutionPrefix 8783193 8 489 ++ rowSolutions 8783193 8 489).length=2824
  rw [List.length_append, n8783193_c8_prefix489, n8783193_c8_row489]

theorem n8783193_c8_row490 : (rowSolutions 8783193 8 490).length=8 := by decide +kernel
theorem n8783193_c8_prefix491 : (solutionPrefix 8783193 8 491).length=2832 := by
  change (solutionPrefix 8783193 8 490 ++ rowSolutions 8783193 8 490).length=2832
  rw [List.length_append, n8783193_c8_prefix490, n8783193_c8_row490]

theorem n8783193_c8_row491 : (rowSolutions 8783193 8 491).length=0 := by decide +kernel
theorem n8783193_c8_prefix492 : (solutionPrefix 8783193 8 492).length=2832 := by
  change (solutionPrefix 8783193 8 491 ++ rowSolutions 8783193 8 491).length=2832
  rw [List.length_append, n8783193_c8_prefix491, n8783193_c8_row491]

theorem n8783193_c8_row492 : (rowSolutions 8783193 8 492).length=32 := by decide +kernel
theorem n8783193_c8_prefix493 : (solutionPrefix 8783193 8 493).length=2864 := by
  change (solutionPrefix 8783193 8 492 ++ rowSolutions 8783193 8 492).length=2864
  rw [List.length_append, n8783193_c8_prefix492, n8783193_c8_row492]

theorem n8783193_c8_row493 : (rowSolutions 8783193 8 493).length=8 := by decide +kernel
theorem n8783193_c8_prefix494 : (solutionPrefix 8783193 8 494).length=2872 := by
  change (solutionPrefix 8783193 8 493 ++ rowSolutions 8783193 8 493).length=2872
  rw [List.length_append, n8783193_c8_prefix493, n8783193_c8_row493]

theorem n8783193_c8_row494 : (rowSolutions 8783193 8 494).length=0 := by decide +kernel
theorem n8783193_c8_prefix495 : (solutionPrefix 8783193 8 495).length=2872 := by
  change (solutionPrefix 8783193 8 494 ++ rowSolutions 8783193 8 494).length=2872
  rw [List.length_append, n8783193_c8_prefix494, n8783193_c8_row494]

theorem n8783193_c8_row495 : (rowSolutions 8783193 8 495).length=0 := by decide +kernel
theorem n8783193_c8_prefix496 : (solutionPrefix 8783193 8 496).length=2872 := by
  change (solutionPrefix 8783193 8 495 ++ rowSolutions 8783193 8 495).length=2872
  rw [List.length_append, n8783193_c8_prefix495, n8783193_c8_row495]

theorem n8783193_c8_row496 : (rowSolutions 8783193 8 496).length=0 := by decide +kernel
theorem n8783193_c8_prefix497 : (solutionPrefix 8783193 8 497).length=2872 := by
  change (solutionPrefix 8783193 8 496 ++ rowSolutions 8783193 8 496).length=2872
  rw [List.length_append, n8783193_c8_prefix496, n8783193_c8_row496]

theorem n8783193_c8_row497 : (rowSolutions 8783193 8 497).length=8 := by decide +kernel
theorem n8783193_c8_prefix498 : (solutionPrefix 8783193 8 498).length=2880 := by
  change (solutionPrefix 8783193 8 497 ++ rowSolutions 8783193 8 497).length=2880
  rw [List.length_append, n8783193_c8_prefix497, n8783193_c8_row497]

theorem n8783193_c8_row498 : (rowSolutions 8783193 8 498).length=0 := by decide +kernel
theorem n8783193_c8_prefix499 : (solutionPrefix 8783193 8 499).length=2880 := by
  change (solutionPrefix 8783193 8 498 ++ rowSolutions 8783193 8 498).length=2880
  rw [List.length_append, n8783193_c8_prefix498, n8783193_c8_row498]

theorem n8783193_c8_row499 : (rowSolutions 8783193 8 499).length=0 := by decide +kernel
theorem n8783193_c8_prefix500 : (solutionPrefix 8783193 8 500).length=2880 := by
  change (solutionPrefix 8783193 8 499 ++ rowSolutions 8783193 8 499).length=2880
  rw [List.length_append, n8783193_c8_prefix499, n8783193_c8_row499]

theorem n8783193_c8_row500 : (rowSolutions 8783193 8 500).length=8 := by decide +kernel
theorem n8783193_c8_prefix501 : (solutionPrefix 8783193 8 501).length=2888 := by
  change (solutionPrefix 8783193 8 500 ++ rowSolutions 8783193 8 500).length=2888
  rw [List.length_append, n8783193_c8_prefix500, n8783193_c8_row500]

theorem n8783193_c8_row501 : (rowSolutions 8783193 8 501).length=0 := by decide +kernel
theorem n8783193_c8_prefix502 : (solutionPrefix 8783193 8 502).length=2888 := by
  change (solutionPrefix 8783193 8 501 ++ rowSolutions 8783193 8 501).length=2888
  rw [List.length_append, n8783193_c8_prefix501, n8783193_c8_row501]

theorem n8783193_c8_row502 : (rowSolutions 8783193 8 502).length=8 := by decide +kernel
theorem n8783193_c8_prefix503 : (solutionPrefix 8783193 8 503).length=2896 := by
  change (solutionPrefix 8783193 8 502 ++ rowSolutions 8783193 8 502).length=2896
  rw [List.length_append, n8783193_c8_prefix502, n8783193_c8_row502]

theorem n8783193_c8_row503 : (rowSolutions 8783193 8 503).length=16 := by decide +kernel
theorem n8783193_c8_prefix504 : (solutionPrefix 8783193 8 504).length=2912 := by
  change (solutionPrefix 8783193 8 503 ++ rowSolutions 8783193 8 503).length=2912
  rw [List.length_append, n8783193_c8_prefix503, n8783193_c8_row503]

theorem n8783193_c8_row504 : (rowSolutions 8783193 8 504).length=0 := by decide +kernel
theorem n8783193_c8_prefix505 : (solutionPrefix 8783193 8 505).length=2912 := by
  change (solutionPrefix 8783193 8 504 ++ rowSolutions 8783193 8 504).length=2912
  rw [List.length_append, n8783193_c8_prefix504, n8783193_c8_row504]

theorem n8783193_c8_row505 : (rowSolutions 8783193 8 505).length=0 := by decide +kernel
theorem n8783193_c8_prefix506 : (solutionPrefix 8783193 8 506).length=2912 := by
  change (solutionPrefix 8783193 8 505 ++ rowSolutions 8783193 8 505).length=2912
  rw [List.length_append, n8783193_c8_prefix505, n8783193_c8_row505]

theorem n8783193_c8_row506 : (rowSolutions 8783193 8 506).length=0 := by decide +kernel
theorem n8783193_c8_prefix507 : (solutionPrefix 8783193 8 507).length=2912 := by
  change (solutionPrefix 8783193 8 506 ++ rowSolutions 8783193 8 506).length=2912
  rw [List.length_append, n8783193_c8_prefix506, n8783193_c8_row506]

theorem n8783193_c8_row507 : (rowSolutions 8783193 8 507).length=32 := by decide +kernel
theorem n8783193_c8_prefix508 : (solutionPrefix 8783193 8 508).length=2944 := by
  change (solutionPrefix 8783193 8 507 ++ rowSolutions 8783193 8 507).length=2944
  rw [List.length_append, n8783193_c8_prefix507, n8783193_c8_row507]

theorem n8783193_c8_row508 : (rowSolutions 8783193 8 508).length=0 := by decide +kernel
theorem n8783193_c8_prefix509 : (solutionPrefix 8783193 8 509).length=2944 := by
  change (solutionPrefix 8783193 8 508 ++ rowSolutions 8783193 8 508).length=2944
  rw [List.length_append, n8783193_c8_prefix508, n8783193_c8_row508]

theorem n8783193_c8_row509 : (rowSolutions 8783193 8 509).length=0 := by decide +kernel
theorem n8783193_c8_prefix510 : (solutionPrefix 8783193 8 510).length=2944 := by
  change (solutionPrefix 8783193 8 509 ++ rowSolutions 8783193 8 509).length=2944
  rw [List.length_append, n8783193_c8_prefix509, n8783193_c8_row509]

theorem n8783193_c8_row510 : (rowSolutions 8783193 8 510).length=0 := by decide +kernel
theorem n8783193_c8_prefix511 : (solutionPrefix 8783193 8 511).length=2944 := by
  change (solutionPrefix 8783193 8 510 ++ rowSolutions 8783193 8 510).length=2944
  rw [List.length_append, n8783193_c8_prefix510, n8783193_c8_row510]

theorem n8783193_c8_row511 : (rowSolutions 8783193 8 511).length=0 := by decide +kernel
theorem n8783193_c8_prefix512 : (solutionPrefix 8783193 8 512).length=2944 := by
  change (solutionPrefix 8783193 8 511 ++ rowSolutions 8783193 8 511).length=2944
  rw [List.length_append, n8783193_c8_prefix511, n8783193_c8_row511]

theorem n8783193_c8_row512 : (rowSolutions 8783193 8 512).length=8 := by decide +kernel
theorem n8783193_c8_prefix513 : (solutionPrefix 8783193 8 513).length=2952 := by
  change (solutionPrefix 8783193 8 512 ++ rowSolutions 8783193 8 512).length=2952
  rw [List.length_append, n8783193_c8_prefix512, n8783193_c8_row512]

theorem n8783193_c8_row513 : (rowSolutions 8783193 8 513).length=0 := by decide +kernel
theorem n8783193_c8_prefix514 : (solutionPrefix 8783193 8 514).length=2952 := by
  change (solutionPrefix 8783193 8 513 ++ rowSolutions 8783193 8 513).length=2952
  rw [List.length_append, n8783193_c8_prefix513, n8783193_c8_row513]

theorem n8783193_c8_row514 : (rowSolutions 8783193 8 514).length=0 := by decide +kernel
theorem n8783193_c8_prefix515 : (solutionPrefix 8783193 8 515).length=2952 := by
  change (solutionPrefix 8783193 8 514 ++ rowSolutions 8783193 8 514).length=2952
  rw [List.length_append, n8783193_c8_prefix514, n8783193_c8_row514]

theorem n8783193_c8_row515 : (rowSolutions 8783193 8 515).length=16 := by decide +kernel
theorem n8783193_c8_prefix516 : (solutionPrefix 8783193 8 516).length=2968 := by
  change (solutionPrefix 8783193 8 515 ++ rowSolutions 8783193 8 515).length=2968
  rw [List.length_append, n8783193_c8_prefix515, n8783193_c8_row515]

theorem n8783193_c8_row516 : (rowSolutions 8783193 8 516).length=0 := by decide +kernel
theorem n8783193_c8_prefix517 : (solutionPrefix 8783193 8 517).length=2968 := by
  change (solutionPrefix 8783193 8 516 ++ rowSolutions 8783193 8 516).length=2968
  rw [List.length_append, n8783193_c8_prefix516, n8783193_c8_row516]

theorem n8783193_c8_row517 : (rowSolutions 8783193 8 517).length=0 := by decide +kernel
theorem n8783193_c8_prefix518 : (solutionPrefix 8783193 8 518).length=2968 := by
  change (solutionPrefix 8783193 8 517 ++ rowSolutions 8783193 8 517).length=2968
  rw [List.length_append, n8783193_c8_prefix517, n8783193_c8_row517]

theorem n8783193_c8_row518 : (rowSolutions 8783193 8 518).length=0 := by decide +kernel
theorem n8783193_c8_prefix519 : (solutionPrefix 8783193 8 519).length=2968 := by
  change (solutionPrefix 8783193 8 518 ++ rowSolutions 8783193 8 518).length=2968
  rw [List.length_append, n8783193_c8_prefix518, n8783193_c8_row518]

theorem n8783193_c8_row519 : (rowSolutions 8783193 8 519).length=0 := by decide +kernel
theorem n8783193_c8_prefix520 : (solutionPrefix 8783193 8 520).length=2968 := by
  change (solutionPrefix 8783193 8 519 ++ rowSolutions 8783193 8 519).length=2968
  rw [List.length_append, n8783193_c8_prefix519, n8783193_c8_row519]

theorem n8783193_c8_row520 : (rowSolutions 8783193 8 520).length=16 := by decide +kernel
theorem n8783193_c8_prefix521 : (solutionPrefix 8783193 8 521).length=2984 := by
  change (solutionPrefix 8783193 8 520 ++ rowSolutions 8783193 8 520).length=2984
  rw [List.length_append, n8783193_c8_prefix520, n8783193_c8_row520]

theorem n8783193_c8_row521 : (rowSolutions 8783193 8 521).length=0 := by decide +kernel
theorem n8783193_c8_prefix522 : (solutionPrefix 8783193 8 522).length=2984 := by
  change (solutionPrefix 8783193 8 521 ++ rowSolutions 8783193 8 521).length=2984
  rw [List.length_append, n8783193_c8_prefix521, n8783193_c8_row521]

theorem n8783193_c8_row522 : (rowSolutions 8783193 8 522).length=16 := by decide +kernel
theorem n8783193_c8_prefix523 : (solutionPrefix 8783193 8 523).length=3000 := by
  change (solutionPrefix 8783193 8 522 ++ rowSolutions 8783193 8 522).length=3000
  rw [List.length_append, n8783193_c8_prefix522, n8783193_c8_row522]

theorem n8783193_c8_row523 : (rowSolutions 8783193 8 523).length=16 := by decide +kernel
theorem n8783193_c8_prefix524 : (solutionPrefix 8783193 8 524).length=3016 := by
  change (solutionPrefix 8783193 8 523 ++ rowSolutions 8783193 8 523).length=3016
  rw [List.length_append, n8783193_c8_prefix523, n8783193_c8_row523]

theorem n8783193_c8_row524 : (rowSolutions 8783193 8 524).length=0 := by decide +kernel
theorem n8783193_c8_prefix525 : (solutionPrefix 8783193 8 525).length=3016 := by
  change (solutionPrefix 8783193 8 524 ++ rowSolutions 8783193 8 524).length=3016
  rw [List.length_append, n8783193_c8_prefix524, n8783193_c8_row524]

theorem n8783193_c8_row525 : (rowSolutions 8783193 8 525).length=0 := by decide +kernel
theorem n8783193_c8_prefix526 : (solutionPrefix 8783193 8 526).length=3016 := by
  change (solutionPrefix 8783193 8 525 ++ rowSolutions 8783193 8 525).length=3016
  rw [List.length_append, n8783193_c8_prefix525, n8783193_c8_row525]

theorem n8783193_c8_row526 : (rowSolutions 8783193 8 526).length=0 := by decide +kernel
theorem n8783193_c8_prefix527 : (solutionPrefix 8783193 8 527).length=3016 := by
  change (solutionPrefix 8783193 8 526 ++ rowSolutions 8783193 8 526).length=3016
  rw [List.length_append, n8783193_c8_prefix526, n8783193_c8_row526]

theorem n8783193_c8_row527 : (rowSolutions 8783193 8 527).length=16 := by decide +kernel
theorem n8783193_c8_prefix528 : (solutionPrefix 8783193 8 528).length=3032 := by
  change (solutionPrefix 8783193 8 527 ++ rowSolutions 8783193 8 527).length=3032
  rw [List.length_append, n8783193_c8_prefix527, n8783193_c8_row527]

theorem n8783193_c8_row528 : (rowSolutions 8783193 8 528).length=16 := by decide +kernel
theorem n8783193_c8_prefix529 : (solutionPrefix 8783193 8 529).length=3048 := by
  change (solutionPrefix 8783193 8 528 ++ rowSolutions 8783193 8 528).length=3048
  rw [List.length_append, n8783193_c8_prefix528, n8783193_c8_row528]

theorem n8783193_c8_row529 : (rowSolutions 8783193 8 529).length=0 := by decide +kernel
theorem n8783193_c8_prefix530 : (solutionPrefix 8783193 8 530).length=3048 := by
  change (solutionPrefix 8783193 8 529 ++ rowSolutions 8783193 8 529).length=3048
  rw [List.length_append, n8783193_c8_prefix529, n8783193_c8_row529]

theorem n8783193_c8_row530 : (rowSolutions 8783193 8 530).length=8 := by decide +kernel
theorem n8783193_c8_prefix531 : (solutionPrefix 8783193 8 531).length=3056 := by
  change (solutionPrefix 8783193 8 530 ++ rowSolutions 8783193 8 530).length=3056
  rw [List.length_append, n8783193_c8_prefix530, n8783193_c8_row530]

theorem n8783193_c8_row531 : (rowSolutions 8783193 8 531).length=0 := by decide +kernel
theorem n8783193_c8_prefix532 : (solutionPrefix 8783193 8 532).length=3056 := by
  change (solutionPrefix 8783193 8 531 ++ rowSolutions 8783193 8 531).length=3056
  rw [List.length_append, n8783193_c8_prefix531, n8783193_c8_row531]

theorem n8783193_c8_row532 : (rowSolutions 8783193 8 532).length=0 := by decide +kernel
theorem n8783193_c8_prefix533 : (solutionPrefix 8783193 8 533).length=3056 := by
  change (solutionPrefix 8783193 8 532 ++ rowSolutions 8783193 8 532).length=3056
  rw [List.length_append, n8783193_c8_prefix532, n8783193_c8_row532]

theorem n8783193_c8_row533 : (rowSolutions 8783193 8 533).length=8 := by decide +kernel
theorem n8783193_c8_prefix534 : (solutionPrefix 8783193 8 534).length=3064 := by
  change (solutionPrefix 8783193 8 533 ++ rowSolutions 8783193 8 533).length=3064
  rw [List.length_append, n8783193_c8_prefix533, n8783193_c8_row533]

theorem n8783193_c8_row534 : (rowSolutions 8783193 8 534).length=0 := by decide +kernel
theorem n8783193_c8_prefix535 : (solutionPrefix 8783193 8 535).length=3064 := by
  change (solutionPrefix 8783193 8 534 ++ rowSolutions 8783193 8 534).length=3064
  rw [List.length_append, n8783193_c8_prefix534, n8783193_c8_row534]

theorem n8783193_c8_row535 : (rowSolutions 8783193 8 535).length=16 := by decide +kernel
theorem n8783193_c8_prefix536 : (solutionPrefix 8783193 8 536).length=3080 := by
  change (solutionPrefix 8783193 8 535 ++ rowSolutions 8783193 8 535).length=3080
  rw [List.length_append, n8783193_c8_prefix535, n8783193_c8_row535]

theorem n8783193_c8_row536 : (rowSolutions 8783193 8 536).length=0 := by decide +kernel
theorem n8783193_c8_prefix537 : (solutionPrefix 8783193 8 537).length=3080 := by
  change (solutionPrefix 8783193 8 536 ++ rowSolutions 8783193 8 536).length=3080
  rw [List.length_append, n8783193_c8_prefix536, n8783193_c8_row536]

theorem n8783193_c8_row537 : (rowSolutions 8783193 8 537).length=0 := by decide +kernel
theorem n8783193_c8_prefix538 : (solutionPrefix 8783193 8 538).length=3080 := by
  change (solutionPrefix 8783193 8 537 ++ rowSolutions 8783193 8 537).length=3080
  rw [List.length_append, n8783193_c8_prefix537, n8783193_c8_row537]

theorem n8783193_c8_row538 : (rowSolutions 8783193 8 538).length=0 := by decide +kernel
theorem n8783193_c8_prefix539 : (solutionPrefix 8783193 8 539).length=3080 := by
  change (solutionPrefix 8783193 8 538 ++ rowSolutions 8783193 8 538).length=3080
  rw [List.length_append, n8783193_c8_prefix538, n8783193_c8_row538]

theorem n8783193_c8_row539 : (rowSolutions 8783193 8 539).length=0 := by decide +kernel
theorem n8783193_c8_prefix540 : (solutionPrefix 8783193 8 540).length=3080 := by
  change (solutionPrefix 8783193 8 539 ++ rowSolutions 8783193 8 539).length=3080
  rw [List.length_append, n8783193_c8_prefix539, n8783193_c8_row539]

theorem n8783193_c8_row540 : (rowSolutions 8783193 8 540).length=16 := by decide +kernel
theorem n8783193_c8_prefix541 : (solutionPrefix 8783193 8 541).length=3096 := by
  change (solutionPrefix 8783193 8 540 ++ rowSolutions 8783193 8 540).length=3096
  rw [List.length_append, n8783193_c8_prefix540, n8783193_c8_row540]

theorem n8783193_c8_row541 : (rowSolutions 8783193 8 541).length=0 := by decide +kernel
theorem n8783193_c8_prefix542 : (solutionPrefix 8783193 8 542).length=3096 := by
  change (solutionPrefix 8783193 8 541 ++ rowSolutions 8783193 8 541).length=3096
  rw [List.length_append, n8783193_c8_prefix541, n8783193_c8_row541]

theorem n8783193_c8_row542 : (rowSolutions 8783193 8 542).length=32 := by decide +kernel
theorem n8783193_c8_prefix543 : (solutionPrefix 8783193 8 543).length=3128 := by
  change (solutionPrefix 8783193 8 542 ++ rowSolutions 8783193 8 542).length=3128
  rw [List.length_append, n8783193_c8_prefix542, n8783193_c8_row542]

theorem n8783193_c8_row543 : (rowSolutions 8783193 8 543).length=16 := by decide +kernel
theorem n8783193_c8_prefix544 : (solutionPrefix 8783193 8 544).length=3144 := by
  change (solutionPrefix 8783193 8 543 ++ rowSolutions 8783193 8 543).length=3144
  rw [List.length_append, n8783193_c8_prefix543, n8783193_c8_row543]

theorem n8783193_c8_row544 : (rowSolutions 8783193 8 544).length=0 := by decide +kernel
theorem n8783193_c8_prefix545 : (solutionPrefix 8783193 8 545).length=3144 := by
  change (solutionPrefix 8783193 8 544 ++ rowSolutions 8783193 8 544).length=3144
  rw [List.length_append, n8783193_c8_prefix544, n8783193_c8_row544]

theorem n8783193_c8_row545 : (rowSolutions 8783193 8 545).length=0 := by decide +kernel
theorem n8783193_c8_prefix546 : (solutionPrefix 8783193 8 546).length=3144 := by
  change (solutionPrefix 8783193 8 545 ++ rowSolutions 8783193 8 545).length=3144
  rw [List.length_append, n8783193_c8_prefix545, n8783193_c8_row545]

theorem n8783193_c8_row546 : (rowSolutions 8783193 8 546).length=0 := by decide +kernel
theorem n8783193_c8_prefix547 : (solutionPrefix 8783193 8 547).length=3144 := by
  change (solutionPrefix 8783193 8 546 ++ rowSolutions 8783193 8 546).length=3144
  rw [List.length_append, n8783193_c8_prefix546, n8783193_c8_row546]

theorem n8783193_c8_row547 : (rowSolutions 8783193 8 547).length=0 := by decide +kernel
theorem n8783193_c8_prefix548 : (solutionPrefix 8783193 8 548).length=3144 := by
  change (solutionPrefix 8783193 8 547 ++ rowSolutions 8783193 8 547).length=3144
  rw [List.length_append, n8783193_c8_prefix547, n8783193_c8_row547]

theorem n8783193_c8_row548 : (rowSolutions 8783193 8 548).length=0 := by decide +kernel
theorem n8783193_c8_prefix549 : (solutionPrefix 8783193 8 549).length=3144 := by
  change (solutionPrefix 8783193 8 548 ++ rowSolutions 8783193 8 548).length=3144
  rw [List.length_append, n8783193_c8_prefix548, n8783193_c8_row548]

theorem n8783193_c8_row549 : (rowSolutions 8783193 8 549).length=0 := by decide +kernel
theorem n8783193_c8_prefix550 : (solutionPrefix 8783193 8 550).length=3144 := by
  change (solutionPrefix 8783193 8 549 ++ rowSolutions 8783193 8 549).length=3144
  rw [List.length_append, n8783193_c8_prefix549, n8783193_c8_row549]

theorem n8783193_c8_row550 : (rowSolutions 8783193 8 550).length=8 := by decide +kernel
theorem n8783193_c8_prefix551 : (solutionPrefix 8783193 8 551).length=3152 := by
  change (solutionPrefix 8783193 8 550 ++ rowSolutions 8783193 8 550).length=3152
  rw [List.length_append, n8783193_c8_prefix550, n8783193_c8_row550]

theorem n8783193_c8_row551 : (rowSolutions 8783193 8 551).length=0 := by decide +kernel
theorem n8783193_c8_prefix552 : (solutionPrefix 8783193 8 552).length=3152 := by
  change (solutionPrefix 8783193 8 551 ++ rowSolutions 8783193 8 551).length=3152
  rw [List.length_append, n8783193_c8_prefix551, n8783193_c8_row551]

theorem n8783193_c8_row552 : (rowSolutions 8783193 8 552).length=16 := by decide +kernel
theorem n8783193_c8_prefix553 : (solutionPrefix 8783193 8 553).length=3168 := by
  change (solutionPrefix 8783193 8 552 ++ rowSolutions 8783193 8 552).length=3168
  rw [List.length_append, n8783193_c8_prefix552, n8783193_c8_row552]

theorem n8783193_c8_row553 : (rowSolutions 8783193 8 553).length=8 := by decide +kernel
theorem n8783193_c8_prefix554 : (solutionPrefix 8783193 8 554).length=3176 := by
  change (solutionPrefix 8783193 8 553 ++ rowSolutions 8783193 8 553).length=3176
  rw [List.length_append, n8783193_c8_prefix553, n8783193_c8_row553]

theorem n8783193_c8_row554 : (rowSolutions 8783193 8 554).length=0 := by decide +kernel
theorem n8783193_c8_prefix555 : (solutionPrefix 8783193 8 555).length=3176 := by
  change (solutionPrefix 8783193 8 554 ++ rowSolutions 8783193 8 554).length=3176
  rw [List.length_append, n8783193_c8_prefix554, n8783193_c8_row554]

theorem n8783193_c8_row555 : (rowSolutions 8783193 8 555).length=0 := by decide +kernel
theorem n8783193_c8_prefix556 : (solutionPrefix 8783193 8 556).length=3176 := by
  change (solutionPrefix 8783193 8 555 ++ rowSolutions 8783193 8 555).length=3176
  rw [List.length_append, n8783193_c8_prefix555, n8783193_c8_row555]

theorem n8783193_c8_row556 : (rowSolutions 8783193 8 556).length=0 := by decide +kernel
theorem n8783193_c8_prefix557 : (solutionPrefix 8783193 8 557).length=3176 := by
  change (solutionPrefix 8783193 8 556 ++ rowSolutions 8783193 8 556).length=3176
  rw [List.length_append, n8783193_c8_prefix556, n8783193_c8_row556]

theorem n8783193_c8_row557 : (rowSolutions 8783193 8 557).length=8 := by decide +kernel
theorem n8783193_c8_prefix558 : (solutionPrefix 8783193 8 558).length=3184 := by
  change (solutionPrefix 8783193 8 557 ++ rowSolutions 8783193 8 557).length=3184
  rw [List.length_append, n8783193_c8_prefix557, n8783193_c8_row557]

theorem n8783193_c8_row558 : (rowSolutions 8783193 8 558).length=16 := by decide +kernel
theorem n8783193_c8_prefix559 : (solutionPrefix 8783193 8 559).length=3200 := by
  change (solutionPrefix 8783193 8 558 ++ rowSolutions 8783193 8 558).length=3200
  rw [List.length_append, n8783193_c8_prefix558, n8783193_c8_row558]

theorem n8783193_c8_row559 : (rowSolutions 8783193 8 559).length=0 := by decide +kernel
theorem n8783193_c8_prefix560 : (solutionPrefix 8783193 8 560).length=3200 := by
  change (solutionPrefix 8783193 8 559 ++ rowSolutions 8783193 8 559).length=3200
  rw [List.length_append, n8783193_c8_prefix559, n8783193_c8_row559]

theorem n8783193_c8_row560 : (rowSolutions 8783193 8 560).length=16 := by decide +kernel
theorem n8783193_c8_prefix561 : (solutionPrefix 8783193 8 561).length=3216 := by
  change (solutionPrefix 8783193 8 560 ++ rowSolutions 8783193 8 560).length=3216
  rw [List.length_append, n8783193_c8_prefix560, n8783193_c8_row560]

theorem n8783193_c8_row561 : (rowSolutions 8783193 8 561).length=32 := by decide +kernel
theorem n8783193_c8_prefix562 : (solutionPrefix 8783193 8 562).length=3248 := by
  change (solutionPrefix 8783193 8 561 ++ rowSolutions 8783193 8 561).length=3248
  rw [List.length_append, n8783193_c8_prefix561, n8783193_c8_row561]

theorem n8783193_c8_row562 : (rowSolutions 8783193 8 562).length=0 := by decide +kernel
theorem n8783193_c8_prefix563 : (solutionPrefix 8783193 8 563).length=3248 := by
  change (solutionPrefix 8783193 8 562 ++ rowSolutions 8783193 8 562).length=3248
  rw [List.length_append, n8783193_c8_prefix562, n8783193_c8_row562]

theorem n8783193_c8_row563 : (rowSolutions 8783193 8 563).length=0 := by decide +kernel
theorem n8783193_c8_prefix564 : (solutionPrefix 8783193 8 564).length=3248 := by
  change (solutionPrefix 8783193 8 563 ++ rowSolutions 8783193 8 563).length=3248
  rw [List.length_append, n8783193_c8_prefix563, n8783193_c8_row563]

theorem n8783193_c8_row564 : (rowSolutions 8783193 8 564).length=0 := by decide +kernel
theorem n8783193_c8_prefix565 : (solutionPrefix 8783193 8 565).length=3248 := by
  change (solutionPrefix 8783193 8 564 ++ rowSolutions 8783193 8 564).length=3248
  rw [List.length_append, n8783193_c8_prefix564, n8783193_c8_row564]

theorem n8783193_c8_row565 : (rowSolutions 8783193 8 565).length=8 := by decide +kernel
theorem n8783193_c8_prefix566 : (solutionPrefix 8783193 8 566).length=3256 := by
  change (solutionPrefix 8783193 8 565 ++ rowSolutions 8783193 8 565).length=3256
  rw [List.length_append, n8783193_c8_prefix565, n8783193_c8_row565]

theorem n8783193_c8_row566 : (rowSolutions 8783193 8 566).length=0 := by decide +kernel
theorem n8783193_c8_prefix567 : (solutionPrefix 8783193 8 567).length=3256 := by
  change (solutionPrefix 8783193 8 566 ++ rowSolutions 8783193 8 566).length=3256
  rw [List.length_append, n8783193_c8_prefix566, n8783193_c8_row566]

theorem n8783193_c8_row567 : (rowSolutions 8783193 8 567).length=16 := by decide +kernel
theorem n8783193_c8_prefix568 : (solutionPrefix 8783193 8 568).length=3272 := by
  change (solutionPrefix 8783193 8 567 ++ rowSolutions 8783193 8 567).length=3272
  rw [List.length_append, n8783193_c8_prefix567, n8783193_c8_row567]

theorem n8783193_c8_row568 : (rowSolutions 8783193 8 568).length=0 := by decide +kernel
theorem n8783193_c8_prefix569 : (solutionPrefix 8783193 8 569).length=3272 := by
  change (solutionPrefix 8783193 8 568 ++ rowSolutions 8783193 8 568).length=3272
  rw [List.length_append, n8783193_c8_prefix568, n8783193_c8_row568]

theorem n8783193_c8_row569 : (rowSolutions 8783193 8 569).length=0 := by decide +kernel
theorem n8783193_c8_prefix570 : (solutionPrefix 8783193 8 570).length=3272 := by
  change (solutionPrefix 8783193 8 569 ++ rowSolutions 8783193 8 569).length=3272
  rw [List.length_append, n8783193_c8_prefix569, n8783193_c8_row569]

theorem n8783193_c8_row570 : (rowSolutions 8783193 8 570).length=16 := by decide +kernel
theorem n8783193_c8_prefix571 : (solutionPrefix 8783193 8 571).length=3288 := by
  change (solutionPrefix 8783193 8 570 ++ rowSolutions 8783193 8 570).length=3288
  rw [List.length_append, n8783193_c8_prefix570, n8783193_c8_row570]

theorem n8783193_c8_row571 : (rowSolutions 8783193 8 571).length=0 := by decide +kernel
theorem n8783193_c8_prefix572 : (solutionPrefix 8783193 8 572).length=3288 := by
  change (solutionPrefix 8783193 8 571 ++ rowSolutions 8783193 8 571).length=3288
  rw [List.length_append, n8783193_c8_prefix571, n8783193_c8_row571]

theorem n8783193_c8_row572 : (rowSolutions 8783193 8 572).length=16 := by decide +kernel
theorem n8783193_c8_prefix573 : (solutionPrefix 8783193 8 573).length=3304 := by
  change (solutionPrefix 8783193 8 572 ++ rowSolutions 8783193 8 572).length=3304
  rw [List.length_append, n8783193_c8_prefix572, n8783193_c8_row572]

theorem n8783193_c8_row573 : (rowSolutions 8783193 8 573).length=16 := by decide +kernel
theorem n8783193_c8_prefix574 : (solutionPrefix 8783193 8 574).length=3320 := by
  change (solutionPrefix 8783193 8 573 ++ rowSolutions 8783193 8 573).length=3320
  rw [List.length_append, n8783193_c8_prefix573, n8783193_c8_row573]

theorem n8783193_c8_row574 : (rowSolutions 8783193 8 574).length=0 := by decide +kernel
theorem n8783193_c8_prefix575 : (solutionPrefix 8783193 8 575).length=3320 := by
  change (solutionPrefix 8783193 8 574 ++ rowSolutions 8783193 8 574).length=3320
  rw [List.length_append, n8783193_c8_prefix574, n8783193_c8_row574]

theorem n8783193_c8_row575 : (rowSolutions 8783193 8 575).length=8 := by decide +kernel
theorem n8783193_c8_prefix576 : (solutionPrefix 8783193 8 576).length=3328 := by
  change (solutionPrefix 8783193 8 575 ++ rowSolutions 8783193 8 575).length=3328
  rw [List.length_append, n8783193_c8_prefix575, n8783193_c8_row575]

theorem n8783193_c8_row576 : (rowSolutions 8783193 8 576).length=0 := by decide +kernel
theorem n8783193_c8_prefix577 : (solutionPrefix 8783193 8 577).length=3328 := by
  change (solutionPrefix 8783193 8 576 ++ rowSolutions 8783193 8 576).length=3328
  rw [List.length_append, n8783193_c8_prefix576, n8783193_c8_row576]

theorem n8783193_c8_row577 : (rowSolutions 8783193 8 577).length=0 := by decide +kernel
theorem n8783193_c8_prefix578 : (solutionPrefix 8783193 8 578).length=3328 := by
  change (solutionPrefix 8783193 8 577 ++ rowSolutions 8783193 8 577).length=3328
  rw [List.length_append, n8783193_c8_prefix577, n8783193_c8_row577]

theorem n8783193_c8_row578 : (rowSolutions 8783193 8 578).length=8 := by decide +kernel
theorem n8783193_c8_prefix579 : (solutionPrefix 8783193 8 579).length=3336 := by
  change (solutionPrefix 8783193 8 578 ++ rowSolutions 8783193 8 578).length=3336
  rw [List.length_append, n8783193_c8_prefix578, n8783193_c8_row578]

theorem n8783193_c8_row579 : (rowSolutions 8783193 8 579).length=0 := by decide +kernel
theorem n8783193_c8_prefix580 : (solutionPrefix 8783193 8 580).length=3336 := by
  change (solutionPrefix 8783193 8 579 ++ rowSolutions 8783193 8 579).length=3336
  rw [List.length_append, n8783193_c8_prefix579, n8783193_c8_row579]

theorem n8783193_c8_row580 : (rowSolutions 8783193 8 580).length=0 := by decide +kernel
theorem n8783193_c8_prefix581 : (solutionPrefix 8783193 8 581).length=3336 := by
  change (solutionPrefix 8783193 8 580 ++ rowSolutions 8783193 8 580).length=3336
  rw [List.length_append, n8783193_c8_prefix580, n8783193_c8_row580]

theorem n8783193_c8_row581 : (rowSolutions 8783193 8 581).length=0 := by decide +kernel
theorem n8783193_c8_prefix582 : (solutionPrefix 8783193 8 582).length=3336 := by
  change (solutionPrefix 8783193 8 581 ++ rowSolutions 8783193 8 581).length=3336
  rw [List.length_append, n8783193_c8_prefix581, n8783193_c8_row581]

theorem n8783193_c8_row582 : (rowSolutions 8783193 8 582).length=32 := by decide +kernel
theorem n8783193_c8_prefix583 : (solutionPrefix 8783193 8 583).length=3368 := by
  change (solutionPrefix 8783193 8 582 ++ rowSolutions 8783193 8 582).length=3368
  rw [List.length_append, n8783193_c8_prefix582, n8783193_c8_row582]

theorem n8783193_c8_row583 : (rowSolutions 8783193 8 583).length=0 := by decide +kernel
theorem n8783193_c8_prefix584 : (solutionPrefix 8783193 8 584).length=3368 := by
  change (solutionPrefix 8783193 8 583 ++ rowSolutions 8783193 8 583).length=3368
  rw [List.length_append, n8783193_c8_prefix583, n8783193_c8_row583]

theorem n8783193_c8_row584 : (rowSolutions 8783193 8 584).length=0 := by decide +kernel
theorem n8783193_c8_prefix585 : (solutionPrefix 8783193 8 585).length=3368 := by
  change (solutionPrefix 8783193 8 584 ++ rowSolutions 8783193 8 584).length=3368
  rw [List.length_append, n8783193_c8_prefix584, n8783193_c8_row584]

theorem n8783193_c8_row585 : (rowSolutions 8783193 8 585).length=0 := by decide +kernel
theorem n8783193_c8_prefix586 : (solutionPrefix 8783193 8 586).length=3368 := by
  change (solutionPrefix 8783193 8 585 ++ rowSolutions 8783193 8 585).length=3368
  rw [List.length_append, n8783193_c8_prefix585, n8783193_c8_row585]

theorem n8783193_c8_row586 : (rowSolutions 8783193 8 586).length=8 := by decide +kernel
theorem n8783193_c8_prefix587 : (solutionPrefix 8783193 8 587).length=3376 := by
  change (solutionPrefix 8783193 8 586 ++ rowSolutions 8783193 8 586).length=3376
  rw [List.length_append, n8783193_c8_prefix586, n8783193_c8_row586]

theorem n8783193_c8_row587 : (rowSolutions 8783193 8 587).length=8 := by decide +kernel
theorem n8783193_c8_prefix588 : (solutionPrefix 8783193 8 588).length=3384 := by
  change (solutionPrefix 8783193 8 587 ++ rowSolutions 8783193 8 587).length=3384
  rw [List.length_append, n8783193_c8_prefix587, n8783193_c8_row587]

theorem n8783193_c8_row588 : (rowSolutions 8783193 8 588).length=16 := by decide +kernel
theorem n8783193_c8_prefix589 : (solutionPrefix 8783193 8 589).length=3400 := by
  change (solutionPrefix 8783193 8 588 ++ rowSolutions 8783193 8 588).length=3400
  rw [List.length_append, n8783193_c8_prefix588, n8783193_c8_row588]

theorem n8783193_c8_row589 : (rowSolutions 8783193 8 589).length=0 := by decide +kernel
theorem n8783193_c8_prefix590 : (solutionPrefix 8783193 8 590).length=3400 := by
  change (solutionPrefix 8783193 8 589 ++ rowSolutions 8783193 8 589).length=3400
  rw [List.length_append, n8783193_c8_prefix589, n8783193_c8_row589]

theorem n8783193_c8_row590 : (rowSolutions 8783193 8 590).length=8 := by decide +kernel
theorem n8783193_c8_prefix591 : (solutionPrefix 8783193 8 591).length=3408 := by
  change (solutionPrefix 8783193 8 590 ++ rowSolutions 8783193 8 590).length=3408
  rw [List.length_append, n8783193_c8_prefix590, n8783193_c8_row590]

theorem n8783193_c8_row591 : (rowSolutions 8783193 8 591).length=0 := by decide +kernel
theorem n8783193_c8_prefix592 : (solutionPrefix 8783193 8 592).length=3408 := by
  change (solutionPrefix 8783193 8 591 ++ rowSolutions 8783193 8 591).length=3408
  rw [List.length_append, n8783193_c8_prefix591, n8783193_c8_row591]

theorem n8783193_c8_row592 : (rowSolutions 8783193 8 592).length=0 := by decide +kernel
theorem n8783193_c8_prefix593 : (solutionPrefix 8783193 8 593).length=3408 := by
  change (solutionPrefix 8783193 8 592 ++ rowSolutions 8783193 8 592).length=3408
  rw [List.length_append, n8783193_c8_prefix592, n8783193_c8_row592]

theorem n8783193_c8_row593 : (rowSolutions 8783193 8 593).length=8 := by decide +kernel
theorem n8783193_c8_prefix594 : (solutionPrefix 8783193 8 594).length=3416 := by
  change (solutionPrefix 8783193 8 593 ++ rowSolutions 8783193 8 593).length=3416
  rw [List.length_append, n8783193_c8_prefix593, n8783193_c8_row593]

theorem n8783193_c8_row594 : (rowSolutions 8783193 8 594).length=0 := by decide +kernel
theorem n8783193_c8_prefix595 : (solutionPrefix 8783193 8 595).length=3416 := by
  change (solutionPrefix 8783193 8 594 ++ rowSolutions 8783193 8 594).length=3416
  rw [List.length_append, n8783193_c8_prefix594, n8783193_c8_row594]

theorem n8783193_c8_row595 : (rowSolutions 8783193 8 595).length=0 := by decide +kernel
theorem n8783193_c8_prefix596 : (solutionPrefix 8783193 8 596).length=3416 := by
  change (solutionPrefix 8783193 8 595 ++ rowSolutions 8783193 8 595).length=3416
  rw [List.length_append, n8783193_c8_prefix595, n8783193_c8_row595]

theorem n8783193_c8_row596 : (rowSolutions 8783193 8 596).length=0 := by decide +kernel
theorem n8783193_c8_prefix597 : (solutionPrefix 8783193 8 597).length=3416 := by
  change (solutionPrefix 8783193 8 596 ++ rowSolutions 8783193 8 596).length=3416
  rw [List.length_append, n8783193_c8_prefix596, n8783193_c8_row596]

theorem n8783193_c8_row597 : (rowSolutions 8783193 8 597).length=0 := by decide +kernel
theorem n8783193_c8_prefix598 : (solutionPrefix 8783193 8 598).length=3416 := by
  change (solutionPrefix 8783193 8 597 ++ rowSolutions 8783193 8 597).length=3416
  rw [List.length_append, n8783193_c8_prefix597, n8783193_c8_row597]

theorem n8783193_c8_row598 : (rowSolutions 8783193 8 598).length=16 := by decide +kernel
theorem n8783193_c8_prefix599 : (solutionPrefix 8783193 8 599).length=3432 := by
  change (solutionPrefix 8783193 8 598 ++ rowSolutions 8783193 8 598).length=3432
  rw [List.length_append, n8783193_c8_prefix598, n8783193_c8_row598]

theorem n8783193_c8_row599 : (rowSolutions 8783193 8 599).length=0 := by decide +kernel
theorem n8783193_c8_prefix600 : (solutionPrefix 8783193 8 600).length=3432 := by
  change (solutionPrefix 8783193 8 599 ++ rowSolutions 8783193 8 599).length=3432
  rw [List.length_append, n8783193_c8_prefix599, n8783193_c8_row599]

theorem n8783193_c8_row600 : (rowSolutions 8783193 8 600).length=0 := by decide +kernel
theorem n8783193_c8_prefix601 : (solutionPrefix 8783193 8 601).length=3432 := by
  change (solutionPrefix 8783193 8 600 ++ rowSolutions 8783193 8 600).length=3432
  rw [List.length_append, n8783193_c8_prefix600, n8783193_c8_row600]

theorem n8783193_c8_row601 : (rowSolutions 8783193 8 601).length=0 := by decide +kernel
theorem n8783193_c8_prefix602 : (solutionPrefix 8783193 8 602).length=3432 := by
  change (solutionPrefix 8783193 8 601 ++ rowSolutions 8783193 8 601).length=3432
  rw [List.length_append, n8783193_c8_prefix601, n8783193_c8_row601]

theorem n8783193_c8_row602 : (rowSolutions 8783193 8 602).length=8 := by decide +kernel
theorem n8783193_c8_prefix603 : (solutionPrefix 8783193 8 603).length=3440 := by
  change (solutionPrefix 8783193 8 602 ++ rowSolutions 8783193 8 602).length=3440
  rw [List.length_append, n8783193_c8_prefix602, n8783193_c8_row602]

theorem n8783193_c8_row603 : (rowSolutions 8783193 8 603).length=16 := by decide +kernel
theorem n8783193_c8_prefix604 : (solutionPrefix 8783193 8 604).length=3456 := by
  change (solutionPrefix 8783193 8 603 ++ rowSolutions 8783193 8 603).length=3456
  rw [List.length_append, n8783193_c8_prefix603, n8783193_c8_row603]

theorem n8783193_c8_row604 : (rowSolutions 8783193 8 604).length=0 := by decide +kernel
theorem n8783193_c8_prefix605 : (solutionPrefix 8783193 8 605).length=3456 := by
  change (solutionPrefix 8783193 8 604 ++ rowSolutions 8783193 8 604).length=3456
  rw [List.length_append, n8783193_c8_prefix604, n8783193_c8_row604]

theorem n8783193_c8_row605 : (rowSolutions 8783193 8 605).length=8 := by decide +kernel
theorem n8783193_c8_prefix606 : (solutionPrefix 8783193 8 606).length=3464 := by
  change (solutionPrefix 8783193 8 605 ++ rowSolutions 8783193 8 605).length=3464
  rw [List.length_append, n8783193_c8_prefix605, n8783193_c8_row605]

theorem n8783193_c8_row606 : (rowSolutions 8783193 8 606).length=0 := by decide +kernel
theorem n8783193_c8_prefix607 : (solutionPrefix 8783193 8 607).length=3464 := by
  change (solutionPrefix 8783193 8 606 ++ rowSolutions 8783193 8 606).length=3464
  rw [List.length_append, n8783193_c8_prefix606, n8783193_c8_row606]

theorem n8783193_c8_row607 : (rowSolutions 8783193 8 607).length=8 := by decide +kernel
theorem n8783193_c8_prefix608 : (solutionPrefix 8783193 8 608).length=3472 := by
  change (solutionPrefix 8783193 8 607 ++ rowSolutions 8783193 8 607).length=3472
  rw [List.length_append, n8783193_c8_prefix607, n8783193_c8_row607]

theorem n8783193_c8_row608 : (rowSolutions 8783193 8 608).length=0 := by decide +kernel
theorem n8783193_c8_prefix609 : (solutionPrefix 8783193 8 609).length=3472 := by
  change (solutionPrefix 8783193 8 608 ++ rowSolutions 8783193 8 608).length=3472
  rw [List.length_append, n8783193_c8_prefix608, n8783193_c8_row608]

theorem n8783193_c8_row609 : (rowSolutions 8783193 8 609).length=0 := by decide +kernel
theorem n8783193_c8_prefix610 : (solutionPrefix 8783193 8 610).length=3472 := by
  change (solutionPrefix 8783193 8 609 ++ rowSolutions 8783193 8 609).length=3472
  rw [List.length_append, n8783193_c8_prefix609, n8783193_c8_row609]

theorem n8783193_c8_row610 : (rowSolutions 8783193 8 610).length=0 := by decide +kernel
theorem n8783193_c8_prefix611 : (solutionPrefix 8783193 8 611).length=3472 := by
  change (solutionPrefix 8783193 8 610 ++ rowSolutions 8783193 8 610).length=3472
  rw [List.length_append, n8783193_c8_prefix610, n8783193_c8_row610]

theorem n8783193_c8_row611 : (rowSolutions 8783193 8 611).length=0 := by decide +kernel
theorem n8783193_c8_prefix612 : (solutionPrefix 8783193 8 612).length=3472 := by
  change (solutionPrefix 8783193 8 611 ++ rowSolutions 8783193 8 611).length=3472
  rw [List.length_append, n8783193_c8_prefix611, n8783193_c8_row611]

theorem n8783193_c8_row612 : (rowSolutions 8783193 8 612).length=16 := by decide +kernel
theorem n8783193_c8_prefix613 : (solutionPrefix 8783193 8 613).length=3488 := by
  change (solutionPrefix 8783193 8 612 ++ rowSolutions 8783193 8 612).length=3488
  rw [List.length_append, n8783193_c8_prefix612, n8783193_c8_row612]

theorem n8783193_c8_row613 : (rowSolutions 8783193 8 613).length=16 := by decide +kernel
theorem n8783193_c8_prefix614 : (solutionPrefix 8783193 8 614).length=3504 := by
  change (solutionPrefix 8783193 8 613 ++ rowSolutions 8783193 8 613).length=3504
  rw [List.length_append, n8783193_c8_prefix613, n8783193_c8_row613]

theorem n8783193_c8_row614 : (rowSolutions 8783193 8 614).length=0 := by decide +kernel
theorem n8783193_c8_prefix615 : (solutionPrefix 8783193 8 615).length=3504 := by
  change (solutionPrefix 8783193 8 614 ++ rowSolutions 8783193 8 614).length=3504
  rw [List.length_append, n8783193_c8_prefix614, n8783193_c8_row614]

theorem n8783193_c8_row615 : (rowSolutions 8783193 8 615).length=32 := by decide +kernel
theorem n8783193_c8_prefix616 : (solutionPrefix 8783193 8 616).length=3536 := by
  change (solutionPrefix 8783193 8 615 ++ rowSolutions 8783193 8 615).length=3536
  rw [List.length_append, n8783193_c8_prefix615, n8783193_c8_row615]

theorem n8783193_c8_row616 : (rowSolutions 8783193 8 616).length=0 := by decide +kernel
theorem n8783193_c8_prefix617 : (solutionPrefix 8783193 8 617).length=3536 := by
  change (solutionPrefix 8783193 8 616 ++ rowSolutions 8783193 8 616).length=3536
  rw [List.length_append, n8783193_c8_prefix616, n8783193_c8_row616]

theorem n8783193_c8_row617 : (rowSolutions 8783193 8 617).length=16 := by decide +kernel
theorem n8783193_c8_prefix618 : (solutionPrefix 8783193 8 618).length=3552 := by
  change (solutionPrefix 8783193 8 617 ++ rowSolutions 8783193 8 617).length=3552
  rw [List.length_append, n8783193_c8_prefix617, n8783193_c8_row617]

theorem n8783193_c8_row618 : (rowSolutions 8783193 8 618).length=16 := by decide +kernel
theorem n8783193_c8_prefix619 : (solutionPrefix 8783193 8 619).length=3568 := by
  change (solutionPrefix 8783193 8 618 ++ rowSolutions 8783193 8 618).length=3568
  rw [List.length_append, n8783193_c8_prefix618, n8783193_c8_row618]

theorem n8783193_c8_row619 : (rowSolutions 8783193 8 619).length=0 := by decide +kernel
theorem n8783193_c8_prefix620 : (solutionPrefix 8783193 8 620).length=3568 := by
  change (solutionPrefix 8783193 8 619 ++ rowSolutions 8783193 8 619).length=3568
  rw [List.length_append, n8783193_c8_prefix619, n8783193_c8_row619]

theorem n8783193_c8_row620 : (rowSolutions 8783193 8 620).length=16 := by decide +kernel
theorem n8783193_c8_prefix621 : (solutionPrefix 8783193 8 621).length=3584 := by
  change (solutionPrefix 8783193 8 620 ++ rowSolutions 8783193 8 620).length=3584
  rw [List.length_append, n8783193_c8_prefix620, n8783193_c8_row620]

theorem n8783193_c8_row621 : (rowSolutions 8783193 8 621).length=0 := by decide +kernel
theorem n8783193_c8_prefix622 : (solutionPrefix 8783193 8 622).length=3584 := by
  change (solutionPrefix 8783193 8 621 ++ rowSolutions 8783193 8 621).length=3584
  rw [List.length_append, n8783193_c8_prefix621, n8783193_c8_row621]

theorem n8783193_c8_row622 : (rowSolutions 8783193 8 622).length=0 := by decide +kernel
theorem n8783193_c8_prefix623 : (solutionPrefix 8783193 8 623).length=3584 := by
  change (solutionPrefix 8783193 8 622 ++ rowSolutions 8783193 8 622).length=3584
  rw [List.length_append, n8783193_c8_prefix622, n8783193_c8_row622]

theorem n8783193_c8_row623 : (rowSolutions 8783193 8 623).length=16 := by decide +kernel
theorem n8783193_c8_prefix624 : (solutionPrefix 8783193 8 624).length=3600 := by
  change (solutionPrefix 8783193 8 623 ++ rowSolutions 8783193 8 623).length=3600
  rw [List.length_append, n8783193_c8_prefix623, n8783193_c8_row623]

theorem n8783193_c8_row624 : (rowSolutions 8783193 8 624).length=0 := by decide +kernel
theorem n8783193_c8_prefix625 : (solutionPrefix 8783193 8 625).length=3600 := by
  change (solutionPrefix 8783193 8 624 ++ rowSolutions 8783193 8 624).length=3600
  rw [List.length_append, n8783193_c8_prefix624, n8783193_c8_row624]

theorem n8783193_c8_row625 : (rowSolutions 8783193 8 625).length=16 := by decide +kernel
theorem n8783193_c8_prefix626 : (solutionPrefix 8783193 8 626).length=3616 := by
  change (solutionPrefix 8783193 8 625 ++ rowSolutions 8783193 8 625).length=3616
  rw [List.length_append, n8783193_c8_prefix625, n8783193_c8_row625]

theorem n8783193_c8_row626 : (rowSolutions 8783193 8 626).length=0 := by decide +kernel
theorem n8783193_c8_prefix627 : (solutionPrefix 8783193 8 627).length=3616 := by
  change (solutionPrefix 8783193 8 626 ++ rowSolutions 8783193 8 626).length=3616
  rw [List.length_append, n8783193_c8_prefix626, n8783193_c8_row626]

theorem n8783193_c8_row627 : (rowSolutions 8783193 8 627).length=16 := by decide +kernel
theorem n8783193_c8_prefix628 : (solutionPrefix 8783193 8 628).length=3632 := by
  change (solutionPrefix 8783193 8 627 ++ rowSolutions 8783193 8 627).length=3632
  rw [List.length_append, n8783193_c8_prefix627, n8783193_c8_row627]

theorem n8783193_c8_row628 : (rowSolutions 8783193 8 628).length=0 := by decide +kernel
theorem n8783193_c8_prefix629 : (solutionPrefix 8783193 8 629).length=3632 := by
  change (solutionPrefix 8783193 8 628 ++ rowSolutions 8783193 8 628).length=3632
  rw [List.length_append, n8783193_c8_prefix628, n8783193_c8_row628]

theorem n8783193_c8_row629 : (rowSolutions 8783193 8 629).length=0 := by decide +kernel
theorem n8783193_c8_prefix630 : (solutionPrefix 8783193 8 630).length=3632 := by
  change (solutionPrefix 8783193 8 629 ++ rowSolutions 8783193 8 629).length=3632
  rw [List.length_append, n8783193_c8_prefix629, n8783193_c8_row629]

theorem n8783193_c8_row630 : (rowSolutions 8783193 8 630).length=0 := by decide +kernel
theorem n8783193_c8_prefix631 : (solutionPrefix 8783193 8 631).length=3632 := by
  change (solutionPrefix 8783193 8 630 ++ rowSolutions 8783193 8 630).length=3632
  rw [List.length_append, n8783193_c8_prefix630, n8783193_c8_row630]

theorem n8783193_c8_row631 : (rowSolutions 8783193 8 631).length=0 := by decide +kernel
theorem n8783193_c8_prefix632 : (solutionPrefix 8783193 8 632).length=3632 := by
  change (solutionPrefix 8783193 8 631 ++ rowSolutions 8783193 8 631).length=3632
  rw [List.length_append, n8783193_c8_prefix631, n8783193_c8_row631]

theorem n8783193_c8_row632 : (rowSolutions 8783193 8 632).length=16 := by decide +kernel
theorem n8783193_c8_prefix633 : (solutionPrefix 8783193 8 633).length=3648 := by
  change (solutionPrefix 8783193 8 632 ++ rowSolutions 8783193 8 632).length=3648
  rw [List.length_append, n8783193_c8_prefix632, n8783193_c8_row632]

theorem n8783193_c8_row633 : (rowSolutions 8783193 8 633).length=64 := by decide +kernel
theorem n8783193_c8_prefix634 : (solutionPrefix 8783193 8 634).length=3712 := by
  change (solutionPrefix 8783193 8 633 ++ rowSolutions 8783193 8 633).length=3712
  rw [List.length_append, n8783193_c8_prefix633, n8783193_c8_row633]

theorem n8783193_c8_row634 : (rowSolutions 8783193 8 634).length=0 := by decide +kernel
theorem n8783193_c8_prefix635 : (solutionPrefix 8783193 8 635).length=3712 := by
  change (solutionPrefix 8783193 8 634 ++ rowSolutions 8783193 8 634).length=3712
  rw [List.length_append, n8783193_c8_prefix634, n8783193_c8_row634]

theorem n8783193_c8_row635 : (rowSolutions 8783193 8 635).length=0 := by decide +kernel
theorem n8783193_c8_prefix636 : (solutionPrefix 8783193 8 636).length=3712 := by
  change (solutionPrefix 8783193 8 635 ++ rowSolutions 8783193 8 635).length=3712
  rw [List.length_append, n8783193_c8_prefix635, n8783193_c8_row635]

theorem n8783193_c8_row636 : (rowSolutions 8783193 8 636).length=0 := by decide +kernel
theorem n8783193_c8_prefix637 : (solutionPrefix 8783193 8 637).length=3712 := by
  change (solutionPrefix 8783193 8 636 ++ rowSolutions 8783193 8 636).length=3712
  rw [List.length_append, n8783193_c8_prefix636, n8783193_c8_row636]

theorem n8783193_c8_row637 : (rowSolutions 8783193 8 637).length=16 := by decide +kernel
theorem n8783193_c8_prefix638 : (solutionPrefix 8783193 8 638).length=3728 := by
  change (solutionPrefix 8783193 8 637 ++ rowSolutions 8783193 8 637).length=3728
  rw [List.length_append, n8783193_c8_prefix637, n8783193_c8_row637]

theorem n8783193_c8_row638 : (rowSolutions 8783193 8 638).length=32 := by decide +kernel
theorem n8783193_c8_prefix639 : (solutionPrefix 8783193 8 639).length=3760 := by
  change (solutionPrefix 8783193 8 638 ++ rowSolutions 8783193 8 638).length=3760
  rw [List.length_append, n8783193_c8_prefix638, n8783193_c8_row638]

theorem n8783193_c8_row639 : (rowSolutions 8783193 8 639).length=0 := by decide +kernel
theorem n8783193_c8_prefix640 : (solutionPrefix 8783193 8 640).length=3760 := by
  change (solutionPrefix 8783193 8 639 ++ rowSolutions 8783193 8 639).length=3760
  rw [List.length_append, n8783193_c8_prefix639, n8783193_c8_row639]

theorem n8783193_c8_row640 : (rowSolutions 8783193 8 640).length=16 := by decide +kernel
theorem n8783193_c8_prefix641 : (solutionPrefix 8783193 8 641).length=3776 := by
  change (solutionPrefix 8783193 8 640 ++ rowSolutions 8783193 8 640).length=3776
  rw [List.length_append, n8783193_c8_prefix640, n8783193_c8_row640]

theorem n8783193_c8_row641 : (rowSolutions 8783193 8 641).length=0 := by decide +kernel
theorem n8783193_c8_prefix642 : (solutionPrefix 8783193 8 642).length=3776 := by
  change (solutionPrefix 8783193 8 641 ++ rowSolutions 8783193 8 641).length=3776
  rw [List.length_append, n8783193_c8_prefix641, n8783193_c8_row641]

theorem n8783193_c8_row642 : (rowSolutions 8783193 8 642).length=16 := by decide +kernel
theorem n8783193_c8_prefix643 : (solutionPrefix 8783193 8 643).length=3792 := by
  change (solutionPrefix 8783193 8 642 ++ rowSolutions 8783193 8 642).length=3792
  rw [List.length_append, n8783193_c8_prefix642, n8783193_c8_row642]

theorem n8783193_c8_row643 : (rowSolutions 8783193 8 643).length=0 := by decide +kernel
theorem n8783193_c8_prefix644 : (solutionPrefix 8783193 8 644).length=3792 := by
  change (solutionPrefix 8783193 8 643 ++ rowSolutions 8783193 8 643).length=3792
  rw [List.length_append, n8783193_c8_prefix643, n8783193_c8_row643]

theorem n8783193_c8_row644 : (rowSolutions 8783193 8 644).length=0 := by decide +kernel
theorem n8783193_c8_prefix645 : (solutionPrefix 8783193 8 645).length=3792 := by
  change (solutionPrefix 8783193 8 644 ++ rowSolutions 8783193 8 644).length=3792
  rw [List.length_append, n8783193_c8_prefix644, n8783193_c8_row644]

theorem n8783193_c8_row645 : (rowSolutions 8783193 8 645).length=16 := by decide +kernel
theorem n8783193_c8_prefix646 : (solutionPrefix 8783193 8 646).length=3808 := by
  change (solutionPrefix 8783193 8 645 ++ rowSolutions 8783193 8 645).length=3808
  rw [List.length_append, n8783193_c8_prefix645, n8783193_c8_row645]

theorem n8783193_c8_row646 : (rowSolutions 8783193 8 646).length=0 := by decide +kernel
theorem n8783193_c8_prefix647 : (solutionPrefix 8783193 8 647).length=3808 := by
  change (solutionPrefix 8783193 8 646 ++ rowSolutions 8783193 8 646).length=3808
  rw [List.length_append, n8783193_c8_prefix646, n8783193_c8_row646]

theorem n8783193_c8_row647 : (rowSolutions 8783193 8 647).length=8 := by decide +kernel
theorem n8783193_c8_prefix648 : (solutionPrefix 8783193 8 648).length=3816 := by
  change (solutionPrefix 8783193 8 647 ++ rowSolutions 8783193 8 647).length=3816
  rw [List.length_append, n8783193_c8_prefix647, n8783193_c8_row647]

theorem n8783193_c8_row648 : (rowSolutions 8783193 8 648).length=16 := by decide +kernel
theorem n8783193_c8_prefix649 : (solutionPrefix 8783193 8 649).length=3832 := by
  change (solutionPrefix 8783193 8 648 ++ rowSolutions 8783193 8 648).length=3832
  rw [List.length_append, n8783193_c8_prefix648, n8783193_c8_row648]

theorem n8783193_c8_row649 : (rowSolutions 8783193 8 649).length=0 := by decide +kernel
theorem n8783193_c8_prefix650 : (solutionPrefix 8783193 8 650).length=3832 := by
  change (solutionPrefix 8783193 8 649 ++ rowSolutions 8783193 8 649).length=3832
  rw [List.length_append, n8783193_c8_prefix649, n8783193_c8_row649]

theorem n8783193_c8_row650 : (rowSolutions 8783193 8 650).length=0 := by decide +kernel
theorem n8783193_c8_prefix651 : (solutionPrefix 8783193 8 651).length=3832 := by
  change (solutionPrefix 8783193 8 650 ++ rowSolutions 8783193 8 650).length=3832
  rw [List.length_append, n8783193_c8_prefix650, n8783193_c8_row650]

theorem n8783193_c8_row651 : (rowSolutions 8783193 8 651).length=0 := by decide +kernel
theorem n8783193_c8_prefix652 : (solutionPrefix 8783193 8 652).length=3832 := by
  change (solutionPrefix 8783193 8 651 ++ rowSolutions 8783193 8 651).length=3832
  rw [List.length_append, n8783193_c8_prefix651, n8783193_c8_row651]

theorem n8783193_c8_row652 : (rowSolutions 8783193 8 652).length=8 := by decide +kernel
theorem n8783193_c8_prefix653 : (solutionPrefix 8783193 8 653).length=3840 := by
  change (solutionPrefix 8783193 8 652 ++ rowSolutions 8783193 8 652).length=3840
  rw [List.length_append, n8783193_c8_prefix652, n8783193_c8_row652]

theorem n8783193_c8_row653 : (rowSolutions 8783193 8 653).length=0 := by decide +kernel
theorem n8783193_c8_prefix654 : (solutionPrefix 8783193 8 654).length=3840 := by
  change (solutionPrefix 8783193 8 653 ++ rowSolutions 8783193 8 653).length=3840
  rw [List.length_append, n8783193_c8_prefix653, n8783193_c8_row653]

theorem n8783193_c8_row654 : (rowSolutions 8783193 8 654).length=0 := by decide +kernel
theorem n8783193_c8_prefix655 : (solutionPrefix 8783193 8 655).length=3840 := by
  change (solutionPrefix 8783193 8 654 ++ rowSolutions 8783193 8 654).length=3840
  rw [List.length_append, n8783193_c8_prefix654, n8783193_c8_row654]

theorem n8783193_c8_row655 : (rowSolutions 8783193 8 655).length=0 := by decide +kernel
theorem n8783193_c8_prefix656 : (solutionPrefix 8783193 8 656).length=3840 := by
  change (solutionPrefix 8783193 8 655 ++ rowSolutions 8783193 8 655).length=3840
  rw [List.length_append, n8783193_c8_prefix655, n8783193_c8_row655]

theorem n8783193_c8_row656 : (rowSolutions 8783193 8 656).length=0 := by decide +kernel
theorem n8783193_c8_prefix657 : (solutionPrefix 8783193 8 657).length=3840 := by
  change (solutionPrefix 8783193 8 656 ++ rowSolutions 8783193 8 656).length=3840
  rw [List.length_append, n8783193_c8_prefix656, n8783193_c8_row656]

theorem n8783193_c8_row657 : (rowSolutions 8783193 8 657).length=32 := by decide +kernel
theorem n8783193_c8_prefix658 : (solutionPrefix 8783193 8 658).length=3872 := by
  change (solutionPrefix 8783193 8 657 ++ rowSolutions 8783193 8 657).length=3872
  rw [List.length_append, n8783193_c8_prefix657, n8783193_c8_row657]

theorem n8783193_c8_row658 : (rowSolutions 8783193 8 658).length=8 := by decide +kernel
theorem n8783193_c8_prefix659 : (solutionPrefix 8783193 8 659).length=3880 := by
  change (solutionPrefix 8783193 8 658 ++ rowSolutions 8783193 8 658).length=3880
  rw [List.length_append, n8783193_c8_prefix658, n8783193_c8_row658]

theorem n8783193_c8_row659 : (rowSolutions 8783193 8 659).length=0 := by decide +kernel
theorem n8783193_c8_prefix660 : (solutionPrefix 8783193 8 660).length=3880 := by
  change (solutionPrefix 8783193 8 659 ++ rowSolutions 8783193 8 659).length=3880
  rw [List.length_append, n8783193_c8_prefix659, n8783193_c8_row659]

theorem n8783193_c8_row660 : (rowSolutions 8783193 8 660).length=32 := by decide +kernel
theorem n8783193_c8_prefix661 : (solutionPrefix 8783193 8 661).length=3912 := by
  change (solutionPrefix 8783193 8 660 ++ rowSolutions 8783193 8 660).length=3912
  rw [List.length_append, n8783193_c8_prefix660, n8783193_c8_row660]

theorem n8783193_c8_row661 : (rowSolutions 8783193 8 661).length=0 := by decide +kernel
theorem n8783193_c8_prefix662 : (solutionPrefix 8783193 8 662).length=3912 := by
  change (solutionPrefix 8783193 8 661 ++ rowSolutions 8783193 8 661).length=3912
  rw [List.length_append, n8783193_c8_prefix661, n8783193_c8_row661]

theorem n8783193_c8_row662 : (rowSolutions 8783193 8 662).length=0 := by decide +kernel
theorem n8783193_c8_prefix663 : (solutionPrefix 8783193 8 663).length=3912 := by
  change (solutionPrefix 8783193 8 662 ++ rowSolutions 8783193 8 662).length=3912
  rw [List.length_append, n8783193_c8_prefix662, n8783193_c8_row662]

theorem n8783193_c8_row663 : (rowSolutions 8783193 8 663).length=0 := by decide +kernel
theorem n8783193_c8_prefix664 : (solutionPrefix 8783193 8 664).length=3912 := by
  change (solutionPrefix 8783193 8 663 ++ rowSolutions 8783193 8 663).length=3912
  rw [List.length_append, n8783193_c8_prefix663, n8783193_c8_row663]

theorem n8783193_c8_row664 : (rowSolutions 8783193 8 664).length=8 := by decide +kernel
theorem n8783193_c8_prefix665 : (solutionPrefix 8783193 8 665).length=3920 := by
  change (solutionPrefix 8783193 8 664 ++ rowSolutions 8783193 8 664).length=3920
  rw [List.length_append, n8783193_c8_prefix664, n8783193_c8_row664]

theorem n8783193_c8_row665 : (rowSolutions 8783193 8 665).length=16 := by decide +kernel
theorem n8783193_c8_prefix666 : (solutionPrefix 8783193 8 666).length=3936 := by
  change (solutionPrefix 8783193 8 665 ++ rowSolutions 8783193 8 665).length=3936
  rw [List.length_append, n8783193_c8_prefix665, n8783193_c8_row665]

theorem n8783193_c8_row666 : (rowSolutions 8783193 8 666).length=0 := by decide +kernel
theorem n8783193_c8_prefix667 : (solutionPrefix 8783193 8 667).length=3936 := by
  change (solutionPrefix 8783193 8 666 ++ rowSolutions 8783193 8 666).length=3936
  rw [List.length_append, n8783193_c8_prefix666, n8783193_c8_row666]

theorem n8783193_c8_row667 : (rowSolutions 8783193 8 667).length=0 := by decide +kernel
theorem n8783193_c8_prefix668 : (solutionPrefix 8783193 8 668).length=3936 := by
  change (solutionPrefix 8783193 8 667 ++ rowSolutions 8783193 8 667).length=3936
  rw [List.length_append, n8783193_c8_prefix667, n8783193_c8_row667]

theorem n8783193_c8_row668 : (rowSolutions 8783193 8 668).length=16 := by decide +kernel
theorem n8783193_c8_prefix669 : (solutionPrefix 8783193 8 669).length=3952 := by
  change (solutionPrefix 8783193 8 668 ++ rowSolutions 8783193 8 668).length=3952
  rw [List.length_append, n8783193_c8_prefix668, n8783193_c8_row668]

theorem n8783193_c8_row669 : (rowSolutions 8783193 8 669).length=0 := by decide +kernel
theorem n8783193_c8_prefix670 : (solutionPrefix 8783193 8 670).length=3952 := by
  change (solutionPrefix 8783193 8 669 ++ rowSolutions 8783193 8 669).length=3952
  rw [List.length_append, n8783193_c8_prefix669, n8783193_c8_row669]

theorem n8783193_c8_row670 : (rowSolutions 8783193 8 670).length=16 := by decide +kernel
theorem n8783193_c8_prefix671 : (solutionPrefix 8783193 8 671).length=3968 := by
  change (solutionPrefix 8783193 8 670 ++ rowSolutions 8783193 8 670).length=3968
  rw [List.length_append, n8783193_c8_prefix670, n8783193_c8_row670]

theorem n8783193_c8_row671 : (rowSolutions 8783193 8 671).length=0 := by decide +kernel
theorem n8783193_c8_prefix672 : (solutionPrefix 8783193 8 672).length=3968 := by
  change (solutionPrefix 8783193 8 671 ++ rowSolutions 8783193 8 671).length=3968
  rw [List.length_append, n8783193_c8_prefix671, n8783193_c8_row671]

theorem n8783193_c8_row672 : (rowSolutions 8783193 8 672).length=0 := by decide +kernel
theorem n8783193_c8_prefix673 : (solutionPrefix 8783193 8 673).length=3968 := by
  change (solutionPrefix 8783193 8 672 ++ rowSolutions 8783193 8 672).length=3968
  rw [List.length_append, n8783193_c8_prefix672, n8783193_c8_row672]

theorem n8783193_c8_row673 : (rowSolutions 8783193 8 673).length=8 := by decide +kernel
theorem n8783193_c8_prefix674 : (solutionPrefix 8783193 8 674).length=3976 := by
  change (solutionPrefix 8783193 8 673 ++ rowSolutions 8783193 8 673).length=3976
  rw [List.length_append, n8783193_c8_prefix673, n8783193_c8_row673]

theorem n8783193_c8_row674 : (rowSolutions 8783193 8 674).length=0 := by decide +kernel
theorem n8783193_c8_prefix675 : (solutionPrefix 8783193 8 675).length=3976 := by
  change (solutionPrefix 8783193 8 674 ++ rowSolutions 8783193 8 674).length=3976
  rw [List.length_append, n8783193_c8_prefix674, n8783193_c8_row674]

theorem n8783193_c8_row675 : (rowSolutions 8783193 8 675).length=0 := by decide +kernel
theorem n8783193_c8_prefix676 : (solutionPrefix 8783193 8 676).length=3976 := by
  change (solutionPrefix 8783193 8 675 ++ rowSolutions 8783193 8 675).length=3976
  rw [List.length_append, n8783193_c8_prefix675, n8783193_c8_row675]

theorem n8783193_c8_row676 : (rowSolutions 8783193 8 676).length=0 := by decide +kernel
theorem n8783193_c8_prefix677 : (solutionPrefix 8783193 8 677).length=3976 := by
  change (solutionPrefix 8783193 8 676 ++ rowSolutions 8783193 8 676).length=3976
  rw [List.length_append, n8783193_c8_prefix676, n8783193_c8_row676]

theorem n8783193_c8_row677 : (rowSolutions 8783193 8 677).length=0 := by decide +kernel
theorem n8783193_c8_prefix678 : (solutionPrefix 8783193 8 678).length=3976 := by
  change (solutionPrefix 8783193 8 677 ++ rowSolutions 8783193 8 677).length=3976
  rw [List.length_append, n8783193_c8_prefix677, n8783193_c8_row677]

theorem n8783193_c8_row678 : (rowSolutions 8783193 8 678).length=0 := by decide +kernel
theorem n8783193_c8_prefix679 : (solutionPrefix 8783193 8 679).length=3976 := by
  change (solutionPrefix 8783193 8 678 ++ rowSolutions 8783193 8 678).length=3976
  rw [List.length_append, n8783193_c8_prefix678, n8783193_c8_row678]

theorem n8783193_c8_row679 : (rowSolutions 8783193 8 679).length=0 := by decide +kernel
theorem n8783193_c8_prefix680 : (solutionPrefix 8783193 8 680).length=3976 := by
  change (solutionPrefix 8783193 8 679 ++ rowSolutions 8783193 8 679).length=3976
  rw [List.length_append, n8783193_c8_prefix679, n8783193_c8_row679]

theorem n8783193_c8_row680 : (rowSolutions 8783193 8 680).length=8 := by decide +kernel
theorem n8783193_c8_prefix681 : (solutionPrefix 8783193 8 681).length=3984 := by
  change (solutionPrefix 8783193 8 680 ++ rowSolutions 8783193 8 680).length=3984
  rw [List.length_append, n8783193_c8_prefix680, n8783193_c8_row680]

theorem n8783193_c8_row681 : (rowSolutions 8783193 8 681).length=0 := by decide +kernel
theorem n8783193_c8_prefix682 : (solutionPrefix 8783193 8 682).length=3984 := by
  change (solutionPrefix 8783193 8 681 ++ rowSolutions 8783193 8 681).length=3984
  rw [List.length_append, n8783193_c8_prefix681, n8783193_c8_row681]

theorem n8783193_c8_row682 : (rowSolutions 8783193 8 682).length=8 := by decide +kernel
theorem n8783193_c8_prefix683 : (solutionPrefix 8783193 8 683).length=3992 := by
  change (solutionPrefix 8783193 8 682 ++ rowSolutions 8783193 8 682).length=3992
  rw [List.length_append, n8783193_c8_prefix682, n8783193_c8_row682]

theorem n8783193_c8_row683 : (rowSolutions 8783193 8 683).length=8 := by decide +kernel
theorem n8783193_c8_prefix684 : (solutionPrefix 8783193 8 684).length=4000 := by
  change (solutionPrefix 8783193 8 683 ++ rowSolutions 8783193 8 683).length=4000
  rw [List.length_append, n8783193_c8_prefix683, n8783193_c8_row683]

theorem n8783193_c8_row684 : (rowSolutions 8783193 8 684).length=0 := by decide +kernel
theorem n8783193_c8_prefix685 : (solutionPrefix 8783193 8 685).length=4000 := by
  change (solutionPrefix 8783193 8 684 ++ rowSolutions 8783193 8 684).length=4000
  rw [List.length_append, n8783193_c8_prefix684, n8783193_c8_row684]

theorem n8783193_c8_row685 : (rowSolutions 8783193 8 685).length=8 := by decide +kernel
theorem n8783193_c8_prefix686 : (solutionPrefix 8783193 8 686).length=4008 := by
  change (solutionPrefix 8783193 8 685 ++ rowSolutions 8783193 8 685).length=4008
  rw [List.length_append, n8783193_c8_prefix685, n8783193_c8_row685]

theorem n8783193_c8_row686 : (rowSolutions 8783193 8 686).length=0 := by decide +kernel
theorem n8783193_c8_prefix687 : (solutionPrefix 8783193 8 687).length=4008 := by
  change (solutionPrefix 8783193 8 686 ++ rowSolutions 8783193 8 686).length=4008
  rw [List.length_append, n8783193_c8_prefix686, n8783193_c8_row686]

theorem n8783193_c8_row687 : (rowSolutions 8783193 8 687).length=16 := by decide +kernel
theorem n8783193_c8_prefix688 : (solutionPrefix 8783193 8 688).length=4024 := by
  change (solutionPrefix 8783193 8 687 ++ rowSolutions 8783193 8 687).length=4024
  rw [List.length_append, n8783193_c8_prefix687, n8783193_c8_row687]

theorem n8783193_c8_row688 : (rowSolutions 8783193 8 688).length=8 := by decide +kernel
theorem n8783193_c8_prefix689 : (solutionPrefix 8783193 8 689).length=4032 := by
  change (solutionPrefix 8783193 8 688 ++ rowSolutions 8783193 8 688).length=4032
  rw [List.length_append, n8783193_c8_prefix688, n8783193_c8_row688]

theorem n8783193_c8_row689 : (rowSolutions 8783193 8 689).length=8 := by decide +kernel
theorem n8783193_c8_prefix690 : (solutionPrefix 8783193 8 690).length=4040 := by
  change (solutionPrefix 8783193 8 689 ++ rowSolutions 8783193 8 689).length=4040
  rw [List.length_append, n8783193_c8_prefix689, n8783193_c8_row689]

theorem n8783193_c8_row690 : (rowSolutions 8783193 8 690).length=0 := by decide +kernel
theorem n8783193_c8_prefix691 : (solutionPrefix 8783193 8 691).length=4040 := by
  change (solutionPrefix 8783193 8 690 ++ rowSolutions 8783193 8 690).length=4040
  rw [List.length_append, n8783193_c8_prefix690, n8783193_c8_row690]

theorem n8783193_c8_row691 : (rowSolutions 8783193 8 691).length=0 := by decide +kernel
theorem n8783193_c8_prefix692 : (solutionPrefix 8783193 8 692).length=4040 := by
  change (solutionPrefix 8783193 8 691 ++ rowSolutions 8783193 8 691).length=4040
  rw [List.length_append, n8783193_c8_prefix691, n8783193_c8_row691]

theorem n8783193_c8_row692 : (rowSolutions 8783193 8 692).length=0 := by decide +kernel
theorem n8783193_c8_prefix693 : (solutionPrefix 8783193 8 693).length=4040 := by
  change (solutionPrefix 8783193 8 692 ++ rowSolutions 8783193 8 692).length=4040
  rw [List.length_append, n8783193_c8_prefix692, n8783193_c8_row692]

theorem n8783193_c8_row693 : (rowSolutions 8783193 8 693).length=16 := by decide +kernel
theorem n8783193_c8_prefix694 : (solutionPrefix 8783193 8 694).length=4056 := by
  change (solutionPrefix 8783193 8 693 ++ rowSolutions 8783193 8 693).length=4056
  rw [List.length_append, n8783193_c8_prefix693, n8783193_c8_row693]

theorem n8783193_c8_row694 : (rowSolutions 8783193 8 694).length=0 := by decide +kernel
theorem n8783193_c8_prefix695 : (solutionPrefix 8783193 8 695).length=4056 := by
  change (solutionPrefix 8783193 8 694 ++ rowSolutions 8783193 8 694).length=4056
  rw [List.length_append, n8783193_c8_prefix694, n8783193_c8_row694]

theorem n8783193_c8_row695 : (rowSolutions 8783193 8 695).length=8 := by decide +kernel
theorem n8783193_c8_prefix696 : (solutionPrefix 8783193 8 696).length=4064 := by
  change (solutionPrefix 8783193 8 695 ++ rowSolutions 8783193 8 695).length=4064
  rw [List.length_append, n8783193_c8_prefix695, n8783193_c8_row695]

theorem n8783193_c8_row696 : (rowSolutions 8783193 8 696).length=0 := by decide +kernel
theorem n8783193_c8_prefix697 : (solutionPrefix 8783193 8 697).length=4064 := by
  change (solutionPrefix 8783193 8 696 ++ rowSolutions 8783193 8 696).length=4064
  rw [List.length_append, n8783193_c8_prefix696, n8783193_c8_row696]

theorem n8783193_c8_row697 : (rowSolutions 8783193 8 697).length=8 := by decide +kernel
theorem n8783193_c8_prefix698 : (solutionPrefix 8783193 8 698).length=4072 := by
  change (solutionPrefix 8783193 8 697 ++ rowSolutions 8783193 8 697).length=4072
  rw [List.length_append, n8783193_c8_prefix697, n8783193_c8_row697]

theorem n8783193_c8_row698 : (rowSolutions 8783193 8 698).length=0 := by decide +kernel
theorem n8783193_c8_prefix699 : (solutionPrefix 8783193 8 699).length=4072 := by
  change (solutionPrefix 8783193 8 698 ++ rowSolutions 8783193 8 698).length=4072
  rw [List.length_append, n8783193_c8_prefix698, n8783193_c8_row698]

theorem n8783193_c8_row699 : (rowSolutions 8783193 8 699).length=0 := by decide +kernel
theorem n8783193_c8_prefix700 : (solutionPrefix 8783193 8 700).length=4072 := by
  change (solutionPrefix 8783193 8 699 ++ rowSolutions 8783193 8 699).length=4072
  rw [List.length_append, n8783193_c8_prefix699, n8783193_c8_row699]

theorem n8783193_c8_row700 : (rowSolutions 8783193 8 700).length=32 := by decide +kernel
theorem n8783193_c8_prefix701 : (solutionPrefix 8783193 8 701).length=4104 := by
  change (solutionPrefix 8783193 8 700 ++ rowSolutions 8783193 8 700).length=4104
  rw [List.length_append, n8783193_c8_prefix700, n8783193_c8_row700]

theorem n8783193_c8_row701 : (rowSolutions 8783193 8 701).length=0 := by decide +kernel
theorem n8783193_c8_prefix702 : (solutionPrefix 8783193 8 702).length=4104 := by
  change (solutionPrefix 8783193 8 701 ++ rowSolutions 8783193 8 701).length=4104
  rw [List.length_append, n8783193_c8_prefix701, n8783193_c8_row701]

theorem n8783193_c8_row702 : (rowSolutions 8783193 8 702).length=16 := by decide +kernel
theorem n8783193_c8_prefix703 : (solutionPrefix 8783193 8 703).length=4120 := by
  change (solutionPrefix 8783193 8 702 ++ rowSolutions 8783193 8 702).length=4120
  rw [List.length_append, n8783193_c8_prefix702, n8783193_c8_row702]

theorem n8783193_c8_row703 : (rowSolutions 8783193 8 703).length=0 := by decide +kernel
theorem n8783193_c8_prefix704 : (solutionPrefix 8783193 8 704).length=4120 := by
  change (solutionPrefix 8783193 8 703 ++ rowSolutions 8783193 8 703).length=4120
  rw [List.length_append, n8783193_c8_prefix703, n8783193_c8_row703]

theorem n8783193_c8_row704 : (rowSolutions 8783193 8 704).length=0 := by decide +kernel
theorem n8783193_c8_prefix705 : (solutionPrefix 8783193 8 705).length=4120 := by
  change (solutionPrefix 8783193 8 704 ++ rowSolutions 8783193 8 704).length=4120
  rw [List.length_append, n8783193_c8_prefix704, n8783193_c8_row704]

theorem n8783193_c8_row705 : (rowSolutions 8783193 8 705).length=32 := by decide +kernel
theorem n8783193_c8_prefix706 : (solutionPrefix 8783193 8 706).length=4152 := by
  change (solutionPrefix 8783193 8 705 ++ rowSolutions 8783193 8 705).length=4152
  rw [List.length_append, n8783193_c8_prefix705, n8783193_c8_row705]

theorem n8783193_c8_row706 : (rowSolutions 8783193 8 706).length=0 := by decide +kernel
theorem n8783193_c8_prefix707 : (solutionPrefix 8783193 8 707).length=4152 := by
  change (solutionPrefix 8783193 8 706 ++ rowSolutions 8783193 8 706).length=4152
  rw [List.length_append, n8783193_c8_prefix706, n8783193_c8_row706]

theorem n8783193_c8_row707 : (rowSolutions 8783193 8 707).length=8 := by decide +kernel
theorem n8783193_c8_prefix708 : (solutionPrefix 8783193 8 708).length=4160 := by
  change (solutionPrefix 8783193 8 707 ++ rowSolutions 8783193 8 707).length=4160
  rw [List.length_append, n8783193_c8_prefix707, n8783193_c8_row707]

theorem n8783193_c8_row708 : (rowSolutions 8783193 8 708).length=0 := by decide +kernel
theorem n8783193_c8_prefix709 : (solutionPrefix 8783193 8 709).length=4160 := by
  change (solutionPrefix 8783193 8 708 ++ rowSolutions 8783193 8 708).length=4160
  rw [List.length_append, n8783193_c8_prefix708, n8783193_c8_row708]

theorem n8783193_c8_row709 : (rowSolutions 8783193 8 709).length=0 := by decide +kernel
theorem n8783193_c8_prefix710 : (solutionPrefix 8783193 8 710).length=4160 := by
  change (solutionPrefix 8783193 8 709 ++ rowSolutions 8783193 8 709).length=4160
  rw [List.length_append, n8783193_c8_prefix709, n8783193_c8_row709]

theorem n8783193_c8_row710 : (rowSolutions 8783193 8 710).length=0 := by decide +kernel
theorem n8783193_c8_prefix711 : (solutionPrefix 8783193 8 711).length=4160 := by
  change (solutionPrefix 8783193 8 710 ++ rowSolutions 8783193 8 710).length=4160
  rw [List.length_append, n8783193_c8_prefix710, n8783193_c8_row710]

theorem n8783193_c8_row711 : (rowSolutions 8783193 8 711).length=32 := by decide +kernel
theorem n8783193_c8_prefix712 : (solutionPrefix 8783193 8 712).length=4192 := by
  change (solutionPrefix 8783193 8 711 ++ rowSolutions 8783193 8 711).length=4192
  rw [List.length_append, n8783193_c8_prefix711, n8783193_c8_row711]

theorem n8783193_c8_row712 : (rowSolutions 8783193 8 712).length=8 := by decide +kernel
theorem n8783193_c8_prefix713 : (solutionPrefix 8783193 8 713).length=4200 := by
  change (solutionPrefix 8783193 8 712 ++ rowSolutions 8783193 8 712).length=4200
  rw [List.length_append, n8783193_c8_prefix712, n8783193_c8_row712]

theorem n8783193_c8_row713 : (rowSolutions 8783193 8 713).length=0 := by decide +kernel
theorem n8783193_c8_prefix714 : (solutionPrefix 8783193 8 714).length=4200 := by
  change (solutionPrefix 8783193 8 713 ++ rowSolutions 8783193 8 713).length=4200
  rw [List.length_append, n8783193_c8_prefix713, n8783193_c8_row713]

theorem n8783193_c8_row714 : (rowSolutions 8783193 8 714).length=16 := by decide +kernel
theorem n8783193_c8_prefix715 : (solutionPrefix 8783193 8 715).length=4216 := by
  change (solutionPrefix 8783193 8 714 ++ rowSolutions 8783193 8 714).length=4216
  rw [List.length_append, n8783193_c8_prefix714, n8783193_c8_row714]

theorem n8783193_c8_row715 : (rowSolutions 8783193 8 715).length=16 := by decide +kernel
theorem n8783193_c8_prefix716 : (solutionPrefix 8783193 8 716).length=4232 := by
  change (solutionPrefix 8783193 8 715 ++ rowSolutions 8783193 8 715).length=4232
  rw [List.length_append, n8783193_c8_prefix715, n8783193_c8_row715]

theorem n8783193_c8_row716 : (rowSolutions 8783193 8 716).length=0 := by decide +kernel
theorem n8783193_c8_prefix717 : (solutionPrefix 8783193 8 717).length=4232 := by
  change (solutionPrefix 8783193 8 716 ++ rowSolutions 8783193 8 716).length=4232
  rw [List.length_append, n8783193_c8_prefix716, n8783193_c8_row716]

theorem n8783193_c8_row717 : (rowSolutions 8783193 8 717).length=0 := by decide +kernel
theorem n8783193_c8_prefix718 : (solutionPrefix 8783193 8 718).length=4232 := by
  change (solutionPrefix 8783193 8 717 ++ rowSolutions 8783193 8 717).length=4232
  rw [List.length_append, n8783193_c8_prefix717, n8783193_c8_row717]

theorem n8783193_c8_row718 : (rowSolutions 8783193 8 718).length=0 := by decide +kernel
theorem n8783193_c8_prefix719 : (solutionPrefix 8783193 8 719).length=4232 := by
  change (solutionPrefix 8783193 8 718 ++ rowSolutions 8783193 8 718).length=4232
  rw [List.length_append, n8783193_c8_prefix718, n8783193_c8_row718]

theorem n8783193_c8_row719 : (rowSolutions 8783193 8 719).length=0 := by decide +kernel
theorem n8783193_c8_prefix720 : (solutionPrefix 8783193 8 720).length=4232 := by
  change (solutionPrefix 8783193 8 719 ++ rowSolutions 8783193 8 719).length=4232
  rw [List.length_append, n8783193_c8_prefix719, n8783193_c8_row719]

theorem n8783193_c8_row720 : (rowSolutions 8783193 8 720).length=32 := by decide +kernel
theorem n8783193_c8_prefix721 : (solutionPrefix 8783193 8 721).length=4264 := by
  change (solutionPrefix 8783193 8 720 ++ rowSolutions 8783193 8 720).length=4264
  rw [List.length_append, n8783193_c8_prefix720, n8783193_c8_row720]

theorem n8783193_c8_row721 : (rowSolutions 8783193 8 721).length=0 := by decide +kernel
theorem n8783193_c8_prefix722 : (solutionPrefix 8783193 8 722).length=4264 := by
  change (solutionPrefix 8783193 8 721 ++ rowSolutions 8783193 8 721).length=4264
  rw [List.length_append, n8783193_c8_prefix721, n8783193_c8_row721]

theorem n8783193_c8_row722 : (rowSolutions 8783193 8 722).length=8 := by decide +kernel
theorem n8783193_c8_prefix723 : (solutionPrefix 8783193 8 723).length=4272 := by
  change (solutionPrefix 8783193 8 722 ++ rowSolutions 8783193 8 722).length=4272
  rw [List.length_append, n8783193_c8_prefix722, n8783193_c8_row722]

theorem n8783193_c8_row723 : (rowSolutions 8783193 8 723).length=0 := by decide +kernel
theorem n8783193_c8_prefix724 : (solutionPrefix 8783193 8 724).length=4272 := by
  change (solutionPrefix 8783193 8 723 ++ rowSolutions 8783193 8 723).length=4272
  rw [List.length_append, n8783193_c8_prefix723, n8783193_c8_row723]

theorem n8783193_c8_row724 : (rowSolutions 8783193 8 724).length=0 := by decide +kernel
theorem n8783193_c8_prefix725 : (solutionPrefix 8783193 8 725).length=4272 := by
  change (solutionPrefix 8783193 8 724 ++ rowSolutions 8783193 8 724).length=4272
  rw [List.length_append, n8783193_c8_prefix724, n8783193_c8_row724]

theorem n8783193_c8_row725 : (rowSolutions 8783193 8 725).length=0 := by decide +kernel
theorem n8783193_c8_prefix726 : (solutionPrefix 8783193 8 726).length=4272 := by
  change (solutionPrefix 8783193 8 725 ++ rowSolutions 8783193 8 725).length=4272
  rw [List.length_append, n8783193_c8_prefix725, n8783193_c8_row725]

theorem n8783193_c8_row726 : (rowSolutions 8783193 8 726).length=0 := by decide +kernel
theorem n8783193_c8_prefix727 : (solutionPrefix 8783193 8 727).length=4272 := by
  change (solutionPrefix 8783193 8 726 ++ rowSolutions 8783193 8 726).length=4272
  rw [List.length_append, n8783193_c8_prefix726, n8783193_c8_row726]

theorem n8783193_c8_row727 : (rowSolutions 8783193 8 727).length=16 := by decide +kernel
theorem n8783193_c8_prefix728 : (solutionPrefix 8783193 8 728).length=4288 := by
  change (solutionPrefix 8783193 8 727 ++ rowSolutions 8783193 8 727).length=4288
  rw [List.length_append, n8783193_c8_prefix727, n8783193_c8_row727]

theorem n8783193_c8_row728 : (rowSolutions 8783193 8 728).length=8 := by decide +kernel
theorem n8783193_c8_prefix729 : (solutionPrefix 8783193 8 729).length=4296 := by
  change (solutionPrefix 8783193 8 728 ++ rowSolutions 8783193 8 728).length=4296
  rw [List.length_append, n8783193_c8_prefix728, n8783193_c8_row728]

theorem n8783193_c8_row729 : (rowSolutions 8783193 8 729).length=0 := by decide +kernel
theorem n8783193_c8_prefix730 : (solutionPrefix 8783193 8 730).length=4296 := by
  change (solutionPrefix 8783193 8 729 ++ rowSolutions 8783193 8 729).length=4296
  rw [List.length_append, n8783193_c8_prefix729, n8783193_c8_row729]

theorem n8783193_c8_row730 : (rowSolutions 8783193 8 730).length=8 := by decide +kernel
theorem n8783193_c8_prefix731 : (solutionPrefix 8783193 8 731).length=4304 := by
  change (solutionPrefix 8783193 8 730 ++ rowSolutions 8783193 8 730).length=4304
  rw [List.length_append, n8783193_c8_prefix730, n8783193_c8_row730]

theorem n8783193_c8_row731 : (rowSolutions 8783193 8 731).length=0 := by decide +kernel
theorem n8783193_c8_prefix732 : (solutionPrefix 8783193 8 732).length=4304 := by
  change (solutionPrefix 8783193 8 731 ++ rowSolutions 8783193 8 731).length=4304
  rw [List.length_append, n8783193_c8_prefix731, n8783193_c8_row731]

theorem n8783193_c8_row732 : (rowSolutions 8783193 8 732).length=0 := by decide +kernel
theorem n8783193_c8_prefix733 : (solutionPrefix 8783193 8 733).length=4304 := by
  change (solutionPrefix 8783193 8 732 ++ rowSolutions 8783193 8 732).length=4304
  rw [List.length_append, n8783193_c8_prefix732, n8783193_c8_row732]

theorem n8783193_c8_row733 : (rowSolutions 8783193 8 733).length=0 := by decide +kernel
theorem n8783193_c8_prefix734 : (solutionPrefix 8783193 8 734).length=4304 := by
  change (solutionPrefix 8783193 8 733 ++ rowSolutions 8783193 8 733).length=4304
  rw [List.length_append, n8783193_c8_prefix733, n8783193_c8_row733]

theorem n8783193_c8_row734 : (rowSolutions 8783193 8 734).length=0 := by decide +kernel
theorem n8783193_c8_prefix735 : (solutionPrefix 8783193 8 735).length=4304 := by
  change (solutionPrefix 8783193 8 734 ++ rowSolutions 8783193 8 734).length=4304
  rw [List.length_append, n8783193_c8_prefix734, n8783193_c8_row734]

theorem n8783193_c8_row735 : (rowSolutions 8783193 8 735).length=16 := by decide +kernel
theorem n8783193_c8_prefix736 : (solutionPrefix 8783193 8 736).length=4320 := by
  change (solutionPrefix 8783193 8 735 ++ rowSolutions 8783193 8 735).length=4320
  rw [List.length_append, n8783193_c8_prefix735, n8783193_c8_row735]

theorem n8783193_c8_row736 : (rowSolutions 8783193 8 736).length=0 := by decide +kernel
theorem n8783193_c8_prefix737 : (solutionPrefix 8783193 8 737).length=4320 := by
  change (solutionPrefix 8783193 8 736 ++ rowSolutions 8783193 8 736).length=4320
  rw [List.length_append, n8783193_c8_prefix736, n8783193_c8_row736]

theorem n8783193_c8_row737 : (rowSolutions 8783193 8 737).length=0 := by decide +kernel
theorem n8783193_c8_prefix738 : (solutionPrefix 8783193 8 738).length=4320 := by
  change (solutionPrefix 8783193 8 737 ++ rowSolutions 8783193 8 737).length=4320
  rw [List.length_append, n8783193_c8_prefix737, n8783193_c8_row737]

theorem n8783193_c8_row738 : (rowSolutions 8783193 8 738).length=0 := by decide +kernel
theorem n8783193_c8_prefix739 : (solutionPrefix 8783193 8 739).length=4320 := by
  change (solutionPrefix 8783193 8 738 ++ rowSolutions 8783193 8 738).length=4320
  rw [List.length_append, n8783193_c8_prefix738, n8783193_c8_row738]

theorem n8783193_c8_row739 : (rowSolutions 8783193 8 739).length=0 := by decide +kernel
theorem n8783193_c8_prefix740 : (solutionPrefix 8783193 8 740).length=4320 := by
  change (solutionPrefix 8783193 8 739 ++ rowSolutions 8783193 8 739).length=4320
  rw [List.length_append, n8783193_c8_prefix739, n8783193_c8_row739]

theorem n8783193_c8_row740 : (rowSolutions 8783193 8 740).length=8 := by decide +kernel
theorem n8783193_c8_prefix741 : (solutionPrefix 8783193 8 741).length=4328 := by
  change (solutionPrefix 8783193 8 740 ++ rowSolutions 8783193 8 740).length=4328
  rw [List.length_append, n8783193_c8_prefix740, n8783193_c8_row740]

theorem n8783193_c8_row741 : (rowSolutions 8783193 8 741).length=0 := by decide +kernel
theorem n8783193_c8_prefix742 : (solutionPrefix 8783193 8 742).length=4328 := by
  change (solutionPrefix 8783193 8 741 ++ rowSolutions 8783193 8 741).length=4328
  rw [List.length_append, n8783193_c8_prefix741, n8783193_c8_row741]

theorem n8783193_c8_row742 : (rowSolutions 8783193 8 742).length=0 := by decide +kernel
theorem n8783193_c8_prefix743 : (solutionPrefix 8783193 8 743).length=4328 := by
  change (solutionPrefix 8783193 8 742 ++ rowSolutions 8783193 8 742).length=4328
  rw [List.length_append, n8783193_c8_prefix742, n8783193_c8_row742]

theorem n8783193_c8_row743 : (rowSolutions 8783193 8 743).length=0 := by decide +kernel
theorem n8783193_c8_prefix744 : (solutionPrefix 8783193 8 744).length=4328 := by
  change (solutionPrefix 8783193 8 743 ++ rowSolutions 8783193 8 743).length=4328
  rw [List.length_append, n8783193_c8_prefix743, n8783193_c8_row743]

theorem n8783193_c8_row744 : (rowSolutions 8783193 8 744).length=0 := by decide +kernel
theorem n8783193_c8_prefix745 : (solutionPrefix 8783193 8 745).length=4328 := by
  change (solutionPrefix 8783193 8 744 ++ rowSolutions 8783193 8 744).length=4328
  rw [List.length_append, n8783193_c8_prefix744, n8783193_c8_row744]

theorem n8783193_c8_row745 : (rowSolutions 8783193 8 745).length=8 := by decide +kernel
theorem n8783193_c8_prefix746 : (solutionPrefix 8783193 8 746).length=4336 := by
  change (solutionPrefix 8783193 8 745 ++ rowSolutions 8783193 8 745).length=4336
  rw [List.length_append, n8783193_c8_prefix745, n8783193_c8_row745]

theorem n8783193_c8_row746 : (rowSolutions 8783193 8 746).length=0 := by decide +kernel
theorem n8783193_c8_prefix747 : (solutionPrefix 8783193 8 747).length=4336 := by
  change (solutionPrefix 8783193 8 746 ++ rowSolutions 8783193 8 746).length=4336
  rw [List.length_append, n8783193_c8_prefix746, n8783193_c8_row746]

theorem n8783193_c8_row747 : (rowSolutions 8783193 8 747).length=0 := by decide +kernel
theorem n8783193_c8_prefix748 : (solutionPrefix 8783193 8 748).length=4336 := by
  change (solutionPrefix 8783193 8 747 ++ rowSolutions 8783193 8 747).length=4336
  rw [List.length_append, n8783193_c8_prefix747, n8783193_c8_row747]

theorem n8783193_c8_row748 : (rowSolutions 8783193 8 748).length=8 := by decide +kernel
theorem n8783193_c8_prefix749 : (solutionPrefix 8783193 8 749).length=4344 := by
  change (solutionPrefix 8783193 8 748 ++ rowSolutions 8783193 8 748).length=4344
  rw [List.length_append, n8783193_c8_prefix748, n8783193_c8_row748]

theorem n8783193_c8_row749 : (rowSolutions 8783193 8 749).length=0 := by decide +kernel
theorem n8783193_c8_prefix750 : (solutionPrefix 8783193 8 750).length=4344 := by
  change (solutionPrefix 8783193 8 749 ++ rowSolutions 8783193 8 749).length=4344
  rw [List.length_append, n8783193_c8_prefix749, n8783193_c8_row749]

theorem n8783193_c8_row750 : (rowSolutions 8783193 8 750).length=0 := by decide +kernel
theorem n8783193_c8_prefix751 : (solutionPrefix 8783193 8 751).length=4344 := by
  change (solutionPrefix 8783193 8 750 ++ rowSolutions 8783193 8 750).length=4344
  rw [List.length_append, n8783193_c8_prefix750, n8783193_c8_row750]

theorem n8783193_c8_row751 : (rowSolutions 8783193 8 751).length=0 := by decide +kernel
theorem n8783193_c8_prefix752 : (solutionPrefix 8783193 8 752).length=4344 := by
  change (solutionPrefix 8783193 8 751 ++ rowSolutions 8783193 8 751).length=4344
  rw [List.length_append, n8783193_c8_prefix751, n8783193_c8_row751]

theorem n8783193_c8_row752 : (rowSolutions 8783193 8 752).length=0 := by decide +kernel
theorem n8783193_c8_prefix753 : (solutionPrefix 8783193 8 753).length=4344 := by
  change (solutionPrefix 8783193 8 752 ++ rowSolutions 8783193 8 752).length=4344
  rw [List.length_append, n8783193_c8_prefix752, n8783193_c8_row752]

theorem n8783193_c8_row753 : (rowSolutions 8783193 8 753).length=16 := by decide +kernel
theorem n8783193_c8_prefix754 : (solutionPrefix 8783193 8 754).length=4360 := by
  change (solutionPrefix 8783193 8 753 ++ rowSolutions 8783193 8 753).length=4360
  rw [List.length_append, n8783193_c8_prefix753, n8783193_c8_row753]

theorem n8783193_c8_row754 : (rowSolutions 8783193 8 754).length=0 := by decide +kernel
theorem n8783193_c8_prefix755 : (solutionPrefix 8783193 8 755).length=4360 := by
  change (solutionPrefix 8783193 8 754 ++ rowSolutions 8783193 8 754).length=4360
  rw [List.length_append, n8783193_c8_prefix754, n8783193_c8_row754]

theorem n8783193_c8_row755 : (rowSolutions 8783193 8 755).length=0 := by decide +kernel
theorem n8783193_c8_prefix756 : (solutionPrefix 8783193 8 756).length=4360 := by
  change (solutionPrefix 8783193 8 755 ++ rowSolutions 8783193 8 755).length=4360
  rw [List.length_append, n8783193_c8_prefix755, n8783193_c8_row755]

theorem n8783193_c8_row756 : (rowSolutions 8783193 8 756).length=0 := by decide +kernel
theorem n8783193_c8_prefix757 : (solutionPrefix 8783193 8 757).length=4360 := by
  change (solutionPrefix 8783193 8 756 ++ rowSolutions 8783193 8 756).length=4360
  rw [List.length_append, n8783193_c8_prefix756, n8783193_c8_row756]

theorem n8783193_c8_row757 : (rowSolutions 8783193 8 757).length=16 := by decide +kernel
theorem n8783193_c8_prefix758 : (solutionPrefix 8783193 8 758).length=4376 := by
  change (solutionPrefix 8783193 8 757 ++ rowSolutions 8783193 8 757).length=4376
  rw [List.length_append, n8783193_c8_prefix757, n8783193_c8_row757]

theorem n8783193_c8_row758 : (rowSolutions 8783193 8 758).length=8 := by decide +kernel
theorem n8783193_c8_prefix759 : (solutionPrefix 8783193 8 759).length=4384 := by
  change (solutionPrefix 8783193 8 758 ++ rowSolutions 8783193 8 758).length=4384
  rw [List.length_append, n8783193_c8_prefix758, n8783193_c8_row758]

theorem n8783193_c8_row759 : (rowSolutions 8783193 8 759).length=0 := by decide +kernel
theorem n8783193_c8_prefix760 : (solutionPrefix 8783193 8 760).length=4384 := by
  change (solutionPrefix 8783193 8 759 ++ rowSolutions 8783193 8 759).length=4384
  rw [List.length_append, n8783193_c8_prefix759, n8783193_c8_row759]

theorem n8783193_c8_row760 : (rowSolutions 8783193 8 760).length=16 := by decide +kernel
theorem n8783193_c8_prefix761 : (solutionPrefix 8783193 8 761).length=4400 := by
  change (solutionPrefix 8783193 8 760 ++ rowSolutions 8783193 8 760).length=4400
  rw [List.length_append, n8783193_c8_prefix760, n8783193_c8_row760]

theorem n8783193_c8_row761 : (rowSolutions 8783193 8 761).length=16 := by decide +kernel
theorem n8783193_c8_prefix762 : (solutionPrefix 8783193 8 762).length=4416 := by
  change (solutionPrefix 8783193 8 761 ++ rowSolutions 8783193 8 761).length=4416
  rw [List.length_append, n8783193_c8_prefix761, n8783193_c8_row761]

theorem n8783193_c8_row762 : (rowSolutions 8783193 8 762).length=0 := by decide +kernel
theorem n8783193_c8_prefix763 : (solutionPrefix 8783193 8 763).length=4416 := by
  change (solutionPrefix 8783193 8 762 ++ rowSolutions 8783193 8 762).length=4416
  rw [List.length_append, n8783193_c8_prefix762, n8783193_c8_row762]

theorem n8783193_c8_row763 : (rowSolutions 8783193 8 763).length=0 := by decide +kernel
theorem n8783193_c8_prefix764 : (solutionPrefix 8783193 8 764).length=4416 := by
  change (solutionPrefix 8783193 8 763 ++ rowSolutions 8783193 8 763).length=4416
  rw [List.length_append, n8783193_c8_prefix763, n8783193_c8_row763]

theorem n8783193_c8_row764 : (rowSolutions 8783193 8 764).length=0 := by decide +kernel
theorem n8783193_c8_prefix765 : (solutionPrefix 8783193 8 765).length=4416 := by
  change (solutionPrefix 8783193 8 764 ++ rowSolutions 8783193 8 764).length=4416
  rw [List.length_append, n8783193_c8_prefix764, n8783193_c8_row764]

theorem n8783193_c8_row765 : (rowSolutions 8783193 8 765).length=0 := by decide +kernel
theorem n8783193_c8_prefix766 : (solutionPrefix 8783193 8 766).length=4416 := by
  change (solutionPrefix 8783193 8 765 ++ rowSolutions 8783193 8 765).length=4416
  rw [List.length_append, n8783193_c8_prefix765, n8783193_c8_row765]

theorem n8783193_c8_row766 : (rowSolutions 8783193 8 766).length=0 := by decide +kernel
theorem n8783193_c8_prefix767 : (solutionPrefix 8783193 8 767).length=4416 := by
  change (solutionPrefix 8783193 8 766 ++ rowSolutions 8783193 8 766).length=4416
  rw [List.length_append, n8783193_c8_prefix766, n8783193_c8_row766]

theorem n8783193_c8_row767 : (rowSolutions 8783193 8 767).length=8 := by decide +kernel
theorem n8783193_c8_prefix768 : (solutionPrefix 8783193 8 768).length=4424 := by
  change (solutionPrefix 8783193 8 767 ++ rowSolutions 8783193 8 767).length=4424
  rw [List.length_append, n8783193_c8_prefix767, n8783193_c8_row767]

theorem n8783193_c8_row768 : (rowSolutions 8783193 8 768).length=0 := by decide +kernel
theorem n8783193_c8_prefix769 : (solutionPrefix 8783193 8 769).length=4424 := by
  change (solutionPrefix 8783193 8 768 ++ rowSolutions 8783193 8 768).length=4424
  rw [List.length_append, n8783193_c8_prefix768, n8783193_c8_row768]

theorem n8783193_c8_row769 : (rowSolutions 8783193 8 769).length=0 := by decide +kernel
theorem n8783193_c8_prefix770 : (solutionPrefix 8783193 8 770).length=4424 := by
  change (solutionPrefix 8783193 8 769 ++ rowSolutions 8783193 8 769).length=4424
  rw [List.length_append, n8783193_c8_prefix769, n8783193_c8_row769]

theorem n8783193_c8_row770 : (rowSolutions 8783193 8 770).length=0 := by decide +kernel
theorem n8783193_c8_prefix771 : (solutionPrefix 8783193 8 771).length=4424 := by
  change (solutionPrefix 8783193 8 770 ++ rowSolutions 8783193 8 770).length=4424
  rw [List.length_append, n8783193_c8_prefix770, n8783193_c8_row770]

theorem n8783193_c8_row771 : (rowSolutions 8783193 8 771).length=0 := by decide +kernel
theorem n8783193_c8_prefix772 : (solutionPrefix 8783193 8 772).length=4424 := by
  change (solutionPrefix 8783193 8 771 ++ rowSolutions 8783193 8 771).length=4424
  rw [List.length_append, n8783193_c8_prefix771, n8783193_c8_row771]

theorem n8783193_c8_row772 : (rowSolutions 8783193 8 772).length=0 := by decide +kernel
theorem n8783193_c8_prefix773 : (solutionPrefix 8783193 8 773).length=4424 := by
  change (solutionPrefix 8783193 8 772 ++ rowSolutions 8783193 8 772).length=4424
  rw [List.length_append, n8783193_c8_prefix772, n8783193_c8_row772]

theorem n8783193_c8_row773 : (rowSolutions 8783193 8 773).length=8 := by decide +kernel
theorem n8783193_c8_prefix774 : (solutionPrefix 8783193 8 774).length=4432 := by
  change (solutionPrefix 8783193 8 773 ++ rowSolutions 8783193 8 773).length=4432
  rw [List.length_append, n8783193_c8_prefix773, n8783193_c8_row773]

theorem n8783193_c8_row774 : (rowSolutions 8783193 8 774).length=0 := by decide +kernel
theorem n8783193_c8_prefix775 : (solutionPrefix 8783193 8 775).length=4432 := by
  change (solutionPrefix 8783193 8 774 ++ rowSolutions 8783193 8 774).length=4432
  rw [List.length_append, n8783193_c8_prefix774, n8783193_c8_row774]

theorem n8783193_c8_row775 : (rowSolutions 8783193 8 775).length=16 := by decide +kernel
theorem n8783193_c8_prefix776 : (solutionPrefix 8783193 8 776).length=4448 := by
  change (solutionPrefix 8783193 8 775 ++ rowSolutions 8783193 8 775).length=4448
  rw [List.length_append, n8783193_c8_prefix775, n8783193_c8_row775]

theorem n8783193_c8_row776 : (rowSolutions 8783193 8 776).length=0 := by decide +kernel
theorem n8783193_c8_prefix777 : (solutionPrefix 8783193 8 777).length=4448 := by
  change (solutionPrefix 8783193 8 776 ++ rowSolutions 8783193 8 776).length=4448
  rw [List.length_append, n8783193_c8_prefix776, n8783193_c8_row776]

theorem n8783193_c8_row777 : (rowSolutions 8783193 8 777).length=16 := by decide +kernel
theorem n8783193_c8_prefix778 : (solutionPrefix 8783193 8 778).length=4464 := by
  change (solutionPrefix 8783193 8 777 ++ rowSolutions 8783193 8 777).length=4464
  rw [List.length_append, n8783193_c8_prefix777, n8783193_c8_row777]

theorem n8783193_c8_row778 : (rowSolutions 8783193 8 778).length=0 := by decide +kernel
theorem n8783193_c8_prefix779 : (solutionPrefix 8783193 8 779).length=4464 := by
  change (solutionPrefix 8783193 8 778 ++ rowSolutions 8783193 8 778).length=4464
  rw [List.length_append, n8783193_c8_prefix778, n8783193_c8_row778]

theorem n8783193_c8_row779 : (rowSolutions 8783193 8 779).length=0 := by decide +kernel
theorem n8783193_c8_prefix780 : (solutionPrefix 8783193 8 780).length=4464 := by
  change (solutionPrefix 8783193 8 779 ++ rowSolutions 8783193 8 779).length=4464
  rw [List.length_append, n8783193_c8_prefix779, n8783193_c8_row779]

theorem n8783193_c8_row780 : (rowSolutions 8783193 8 780).length=0 := by decide +kernel
theorem n8783193_c8_prefix781 : (solutionPrefix 8783193 8 781).length=4464 := by
  change (solutionPrefix 8783193 8 780 ++ rowSolutions 8783193 8 780).length=4464
  rw [List.length_append, n8783193_c8_prefix780, n8783193_c8_row780]

theorem n8783193_c8_row781 : (rowSolutions 8783193 8 781).length=0 := by decide +kernel
theorem n8783193_c8_prefix782 : (solutionPrefix 8783193 8 782).length=4464 := by
  change (solutionPrefix 8783193 8 781 ++ rowSolutions 8783193 8 781).length=4464
  rw [List.length_append, n8783193_c8_prefix781, n8783193_c8_row781]

theorem n8783193_c8_row782 : (rowSolutions 8783193 8 782).length=0 := by decide +kernel
theorem n8783193_c8_prefix783 : (solutionPrefix 8783193 8 783).length=4464 := by
  change (solutionPrefix 8783193 8 782 ++ rowSolutions 8783193 8 782).length=4464
  rw [List.length_append, n8783193_c8_prefix782, n8783193_c8_row782]

theorem n8783193_c8_row783 : (rowSolutions 8783193 8 783).length=0 := by decide +kernel
theorem n8783193_c8_prefix784 : (solutionPrefix 8783193 8 784).length=4464 := by
  change (solutionPrefix 8783193 8 783 ++ rowSolutions 8783193 8 783).length=4464
  rw [List.length_append, n8783193_c8_prefix783, n8783193_c8_row783]

theorem n8783193_c8_row784 : (rowSolutions 8783193 8 784).length=0 := by decide +kernel
theorem n8783193_c8_prefix785 : (solutionPrefix 8783193 8 785).length=4464 := by
  change (solutionPrefix 8783193 8 784 ++ rowSolutions 8783193 8 784).length=4464
  rw [List.length_append, n8783193_c8_prefix784, n8783193_c8_row784]

theorem n8783193_c8_row785 : (rowSolutions 8783193 8 785).length=0 := by decide +kernel
theorem n8783193_c8_prefix786 : (solutionPrefix 8783193 8 786).length=4464 := by
  change (solutionPrefix 8783193 8 785 ++ rowSolutions 8783193 8 785).length=4464
  rw [List.length_append, n8783193_c8_prefix785, n8783193_c8_row785]

theorem n8783193_c8_row786 : (rowSolutions 8783193 8 786).length=32 := by decide +kernel
theorem n8783193_c8_prefix787 : (solutionPrefix 8783193 8 787).length=4496 := by
  change (solutionPrefix 8783193 8 786 ++ rowSolutions 8783193 8 786).length=4496
  rw [List.length_append, n8783193_c8_prefix786, n8783193_c8_row786]

theorem n8783193_c8_row787 : (rowSolutions 8783193 8 787).length=0 := by decide +kernel
theorem n8783193_c8_prefix788 : (solutionPrefix 8783193 8 788).length=4496 := by
  change (solutionPrefix 8783193 8 787 ++ rowSolutions 8783193 8 787).length=4496
  rw [List.length_append, n8783193_c8_prefix787, n8783193_c8_row787]

theorem n8783193_c8_row788 : (rowSolutions 8783193 8 788).length=8 := by decide +kernel
theorem n8783193_c8_prefix789 : (solutionPrefix 8783193 8 789).length=4504 := by
  change (solutionPrefix 8783193 8 788 ++ rowSolutions 8783193 8 788).length=4504
  rw [List.length_append, n8783193_c8_prefix788, n8783193_c8_row788]

theorem n8783193_c8_row789 : (rowSolutions 8783193 8 789).length=16 := by decide +kernel
theorem n8783193_c8_prefix790 : (solutionPrefix 8783193 8 790).length=4520 := by
  change (solutionPrefix 8783193 8 789 ++ rowSolutions 8783193 8 789).length=4520
  rw [List.length_append, n8783193_c8_prefix789, n8783193_c8_row789]

theorem n8783193_c8_row790 : (rowSolutions 8783193 8 790).length=8 := by decide +kernel
theorem n8783193_c8_prefix791 : (solutionPrefix 8783193 8 791).length=4528 := by
  change (solutionPrefix 8783193 8 790 ++ rowSolutions 8783193 8 790).length=4528
  rw [List.length_append, n8783193_c8_prefix790, n8783193_c8_row790]

theorem n8783193_c8_row791 : (rowSolutions 8783193 8 791).length=0 := by decide +kernel
theorem n8783193_c8_prefix792 : (solutionPrefix 8783193 8 792).length=4528 := by
  change (solutionPrefix 8783193 8 791 ++ rowSolutions 8783193 8 791).length=4528
  rw [List.length_append, n8783193_c8_prefix791, n8783193_c8_row791]

theorem n8783193_c8_row792 : (rowSolutions 8783193 8 792).length=0 := by decide +kernel
theorem n8783193_c8_prefix793 : (solutionPrefix 8783193 8 793).length=4528 := by
  change (solutionPrefix 8783193 8 792 ++ rowSolutions 8783193 8 792).length=4528
  rw [List.length_append, n8783193_c8_prefix792, n8783193_c8_row792]

theorem n8783193_c8_row793 : (rowSolutions 8783193 8 793).length=8 := by decide +kernel
theorem n8783193_c8_prefix794 : (solutionPrefix 8783193 8 794).length=4536 := by
  change (solutionPrefix 8783193 8 793 ++ rowSolutions 8783193 8 793).length=4536
  rw [List.length_append, n8783193_c8_prefix793, n8783193_c8_row793]

theorem n8783193_c8_row794 : (rowSolutions 8783193 8 794).length=0 := by decide +kernel
theorem n8783193_c8_prefix795 : (solutionPrefix 8783193 8 795).length=4536 := by
  change (solutionPrefix 8783193 8 794 ++ rowSolutions 8783193 8 794).length=4536
  rw [List.length_append, n8783193_c8_prefix794, n8783193_c8_row794]

theorem n8783193_c8_row795 : (rowSolutions 8783193 8 795).length=0 := by decide +kernel
theorem n8783193_c8_prefix796 : (solutionPrefix 8783193 8 796).length=4536 := by
  change (solutionPrefix 8783193 8 795 ++ rowSolutions 8783193 8 795).length=4536
  rw [List.length_append, n8783193_c8_prefix795, n8783193_c8_row795]

theorem n8783193_c8_row796 : (rowSolutions 8783193 8 796).length=0 := by decide +kernel
theorem n8783193_c8_prefix797 : (solutionPrefix 8783193 8 797).length=4536 := by
  change (solutionPrefix 8783193 8 796 ++ rowSolutions 8783193 8 796).length=4536
  rw [List.length_append, n8783193_c8_prefix796, n8783193_c8_row796]

theorem n8783193_c8_row797 : (rowSolutions 8783193 8 797).length=16 := by decide +kernel
theorem n8783193_c8_prefix798 : (solutionPrefix 8783193 8 798).length=4552 := by
  change (solutionPrefix 8783193 8 797 ++ rowSolutions 8783193 8 797).length=4552
  rw [List.length_append, n8783193_c8_prefix797, n8783193_c8_row797]

theorem n8783193_c8_row798 : (rowSolutions 8783193 8 798).length=32 := by decide +kernel
theorem n8783193_c8_prefix799 : (solutionPrefix 8783193 8 799).length=4584 := by
  change (solutionPrefix 8783193 8 798 ++ rowSolutions 8783193 8 798).length=4584
  rw [List.length_append, n8783193_c8_prefix798, n8783193_c8_row798]

theorem n8783193_c8_row799 : (rowSolutions 8783193 8 799).length=0 := by decide +kernel
theorem n8783193_c8_prefix800 : (solutionPrefix 8783193 8 800).length=4584 := by
  change (solutionPrefix 8783193 8 799 ++ rowSolutions 8783193 8 799).length=4584
  rw [List.length_append, n8783193_c8_prefix799, n8783193_c8_row799]

theorem n8783193_c8_row800 : (rowSolutions 8783193 8 800).length=0 := by decide +kernel
theorem n8783193_c8_prefix801 : (solutionPrefix 8783193 8 801).length=4584 := by
  change (solutionPrefix 8783193 8 800 ++ rowSolutions 8783193 8 800).length=4584
  rw [List.length_append, n8783193_c8_prefix800, n8783193_c8_row800]

theorem n8783193_c8_row801 : (rowSolutions 8783193 8 801).length=0 := by decide +kernel
theorem n8783193_c8_prefix802 : (solutionPrefix 8783193 8 802).length=4584 := by
  change (solutionPrefix 8783193 8 801 ++ rowSolutions 8783193 8 801).length=4584
  rw [List.length_append, n8783193_c8_prefix801, n8783193_c8_row801]

theorem n8783193_c8_row802 : (rowSolutions 8783193 8 802).length=16 := by decide +kernel
theorem n8783193_c8_prefix803 : (solutionPrefix 8783193 8 803).length=4600 := by
  change (solutionPrefix 8783193 8 802 ++ rowSolutions 8783193 8 802).length=4600
  rw [List.length_append, n8783193_c8_prefix802, n8783193_c8_row802]

theorem n8783193_c8_row803 : (rowSolutions 8783193 8 803).length=8 := by decide +kernel
theorem n8783193_c8_prefix804 : (solutionPrefix 8783193 8 804).length=4608 := by
  change (solutionPrefix 8783193 8 803 ++ rowSolutions 8783193 8 803).length=4608
  rw [List.length_append, n8783193_c8_prefix803, n8783193_c8_row803]

theorem n8783193_c8_row804 : (rowSolutions 8783193 8 804).length=0 := by decide +kernel
theorem n8783193_c8_prefix805 : (solutionPrefix 8783193 8 805).length=4608 := by
  change (solutionPrefix 8783193 8 804 ++ rowSolutions 8783193 8 804).length=4608
  rw [List.length_append, n8783193_c8_prefix804, n8783193_c8_row804]

theorem n8783193_c8_row805 : (rowSolutions 8783193 8 805).length=0 := by decide +kernel
theorem n8783193_c8_prefix806 : (solutionPrefix 8783193 8 806).length=4608 := by
  change (solutionPrefix 8783193 8 805 ++ rowSolutions 8783193 8 805).length=4608
  rw [List.length_append, n8783193_c8_prefix805, n8783193_c8_row805]

theorem n8783193_c8_row806 : (rowSolutions 8783193 8 806).length=0 := by decide +kernel
theorem n8783193_c8_prefix807 : (solutionPrefix 8783193 8 807).length=4608 := by
  change (solutionPrefix 8783193 8 806 ++ rowSolutions 8783193 8 806).length=4608
  rw [List.length_append, n8783193_c8_prefix806, n8783193_c8_row806]

theorem n8783193_c8_row807 : (rowSolutions 8783193 8 807).length=0 := by decide +kernel
theorem n8783193_c8_prefix808 : (solutionPrefix 8783193 8 808).length=4608 := by
  change (solutionPrefix 8783193 8 807 ++ rowSolutions 8783193 8 807).length=4608
  rw [List.length_append, n8783193_c8_prefix807, n8783193_c8_row807]

theorem n8783193_c8_row808 : (rowSolutions 8783193 8 808).length=0 := by decide +kernel
theorem n8783193_c8_prefix809 : (solutionPrefix 8783193 8 809).length=4608 := by
  change (solutionPrefix 8783193 8 808 ++ rowSolutions 8783193 8 808).length=4608
  rw [List.length_append, n8783193_c8_prefix808, n8783193_c8_row808]

theorem n8783193_c8_row809 : (rowSolutions 8783193 8 809).length=0 := by decide +kernel
theorem n8783193_c8_prefix810 : (solutionPrefix 8783193 8 810).length=4608 := by
  change (solutionPrefix 8783193 8 809 ++ rowSolutions 8783193 8 809).length=4608
  rw [List.length_append, n8783193_c8_prefix809, n8783193_c8_row809]

theorem n8783193_c8_row810 : (rowSolutions 8783193 8 810).length=16 := by decide +kernel
theorem n8783193_c8_prefix811 : (solutionPrefix 8783193 8 811).length=4624 := by
  change (solutionPrefix 8783193 8 810 ++ rowSolutions 8783193 8 810).length=4624
  rw [List.length_append, n8783193_c8_prefix810, n8783193_c8_row810]

theorem n8783193_c8_row811 : (rowSolutions 8783193 8 811).length=0 := by decide +kernel
theorem n8783193_c8_prefix812 : (solutionPrefix 8783193 8 812).length=4624 := by
  change (solutionPrefix 8783193 8 811 ++ rowSolutions 8783193 8 811).length=4624
  rw [List.length_append, n8783193_c8_prefix811, n8783193_c8_row811]

theorem n8783193_c8_row812 : (rowSolutions 8783193 8 812).length=8 := by decide +kernel
theorem n8783193_c8_prefix813 : (solutionPrefix 8783193 8 813).length=4632 := by
  change (solutionPrefix 8783193 8 812 ++ rowSolutions 8783193 8 812).length=4632
  rw [List.length_append, n8783193_c8_prefix812, n8783193_c8_row812]

theorem n8783193_c8_row813 : (rowSolutions 8783193 8 813).length=16 := by decide +kernel
theorem n8783193_c8_prefix814 : (solutionPrefix 8783193 8 814).length=4648 := by
  change (solutionPrefix 8783193 8 813 ++ rowSolutions 8783193 8 813).length=4648
  rw [List.length_append, n8783193_c8_prefix813, n8783193_c8_row813]

theorem n8783193_c8_row814 : (rowSolutions 8783193 8 814).length=8 := by decide +kernel
theorem n8783193_c8_prefix815 : (solutionPrefix 8783193 8 815).length=4656 := by
  change (solutionPrefix 8783193 8 814 ++ rowSolutions 8783193 8 814).length=4656
  rw [List.length_append, n8783193_c8_prefix814, n8783193_c8_row814]

theorem n8783193_c8_row815 : (rowSolutions 8783193 8 815).length=8 := by decide +kernel
theorem n8783193_c8_prefix816 : (solutionPrefix 8783193 8 816).length=4664 := by
  change (solutionPrefix 8783193 8 815 ++ rowSolutions 8783193 8 815).length=4664
  rw [List.length_append, n8783193_c8_prefix815, n8783193_c8_row815]

theorem n8783193_c8_row816 : (rowSolutions 8783193 8 816).length=0 := by decide +kernel
theorem n8783193_c8_prefix817 : (solutionPrefix 8783193 8 817).length=4664 := by
  change (solutionPrefix 8783193 8 816 ++ rowSolutions 8783193 8 816).length=4664
  rw [List.length_append, n8783193_c8_prefix816, n8783193_c8_row816]

theorem n8783193_c8_row817 : (rowSolutions 8783193 8 817).length=16 := by decide +kernel
theorem n8783193_c8_prefix818 : (solutionPrefix 8783193 8 818).length=4680 := by
  change (solutionPrefix 8783193 8 817 ++ rowSolutions 8783193 8 817).length=4680
  rw [List.length_append, n8783193_c8_prefix817, n8783193_c8_row817]

theorem n8783193_c8_row818 : (rowSolutions 8783193 8 818).length=0 := by decide +kernel
theorem n8783193_c8_prefix819 : (solutionPrefix 8783193 8 819).length=4680 := by
  change (solutionPrefix 8783193 8 818 ++ rowSolutions 8783193 8 818).length=4680
  rw [List.length_append, n8783193_c8_prefix818, n8783193_c8_row818]

theorem n8783193_c8_row819 : (rowSolutions 8783193 8 819).length=0 := by decide +kernel
theorem n8783193_c8_prefix820 : (solutionPrefix 8783193 8 820).length=4680 := by
  change (solutionPrefix 8783193 8 819 ++ rowSolutions 8783193 8 819).length=4680
  rw [List.length_append, n8783193_c8_prefix819, n8783193_c8_row819]

theorem n8783193_c8_row820 : (rowSolutions 8783193 8 820).length=0 := by decide +kernel
theorem n8783193_c8_prefix821 : (solutionPrefix 8783193 8 821).length=4680 := by
  change (solutionPrefix 8783193 8 820 ++ rowSolutions 8783193 8 820).length=4680
  rw [List.length_append, n8783193_c8_prefix820, n8783193_c8_row820]

theorem n8783193_c8_row821 : (rowSolutions 8783193 8 821).length=0 := by decide +kernel
theorem n8783193_c8_prefix822 : (solutionPrefix 8783193 8 822).length=4680 := by
  change (solutionPrefix 8783193 8 821 ++ rowSolutions 8783193 8 821).length=4680
  rw [List.length_append, n8783193_c8_prefix821, n8783193_c8_row821]

theorem n8783193_c8_row822 : (rowSolutions 8783193 8 822).length=16 := by decide +kernel
theorem n8783193_c8_prefix823 : (solutionPrefix 8783193 8 823).length=4696 := by
  change (solutionPrefix 8783193 8 822 ++ rowSolutions 8783193 8 822).length=4696
  rw [List.length_append, n8783193_c8_prefix822, n8783193_c8_row822]

theorem n8783193_c8_row823 : (rowSolutions 8783193 8 823).length=8 := by decide +kernel
theorem n8783193_c8_prefix824 : (solutionPrefix 8783193 8 824).length=4704 := by
  change (solutionPrefix 8783193 8 823 ++ rowSolutions 8783193 8 823).length=4704
  rw [List.length_append, n8783193_c8_prefix823, n8783193_c8_row823]

theorem n8783193_c8_row824 : (rowSolutions 8783193 8 824).length=0 := by decide +kernel
theorem n8783193_c8_prefix825 : (solutionPrefix 8783193 8 825).length=4704 := by
  change (solutionPrefix 8783193 8 824 ++ rowSolutions 8783193 8 824).length=4704
  rw [List.length_append, n8783193_c8_prefix824, n8783193_c8_row824]

theorem n8783193_c8_row825 : (rowSolutions 8783193 8 825).length=16 := by decide +kernel
theorem n8783193_c8_prefix826 : (solutionPrefix 8783193 8 826).length=4720 := by
  change (solutionPrefix 8783193 8 825 ++ rowSolutions 8783193 8 825).length=4720
  rw [List.length_append, n8783193_c8_prefix825, n8783193_c8_row825]

theorem n8783193_c8_row826 : (rowSolutions 8783193 8 826).length=0 := by decide +kernel
theorem n8783193_c8_prefix827 : (solutionPrefix 8783193 8 827).length=4720 := by
  change (solutionPrefix 8783193 8 826 ++ rowSolutions 8783193 8 826).length=4720
  rw [List.length_append, n8783193_c8_prefix826, n8783193_c8_row826]

theorem n8783193_c8_row827 : (rowSolutions 8783193 8 827).length=0 := by decide +kernel
theorem n8783193_c8_prefix828 : (solutionPrefix 8783193 8 828).length=4720 := by
  change (solutionPrefix 8783193 8 827 ++ rowSolutions 8783193 8 827).length=4720
  rw [List.length_append, n8783193_c8_prefix827, n8783193_c8_row827]

theorem n8783193_c8_row828 : (rowSolutions 8783193 8 828).length=16 := by decide +kernel
theorem n8783193_c8_prefix829 : (solutionPrefix 8783193 8 829).length=4736 := by
  change (solutionPrefix 8783193 8 828 ++ rowSolutions 8783193 8 828).length=4736
  rw [List.length_append, n8783193_c8_prefix828, n8783193_c8_row828]

theorem n8783193_c8_row829 : (rowSolutions 8783193 8 829).length=0 := by decide +kernel
theorem n8783193_c8_prefix830 : (solutionPrefix 8783193 8 830).length=4736 := by
  change (solutionPrefix 8783193 8 829 ++ rowSolutions 8783193 8 829).length=4736
  rw [List.length_append, n8783193_c8_prefix829, n8783193_c8_row829]

theorem n8783193_c8_row830 : (rowSolutions 8783193 8 830).length=8 := by decide +kernel
theorem n8783193_c8_prefix831 : (solutionPrefix 8783193 8 831).length=4744 := by
  change (solutionPrefix 8783193 8 830 ++ rowSolutions 8783193 8 830).length=4744
  rw [List.length_append, n8783193_c8_prefix830, n8783193_c8_row830]

theorem n8783193_c8_row831 : (rowSolutions 8783193 8 831).length=0 := by decide +kernel
theorem n8783193_c8_prefix832 : (solutionPrefix 8783193 8 832).length=4744 := by
  change (solutionPrefix 8783193 8 831 ++ rowSolutions 8783193 8 831).length=4744
  rw [List.length_append, n8783193_c8_prefix831, n8783193_c8_row831]

theorem n8783193_c8_row832 : (rowSolutions 8783193 8 832).length=8 := by decide +kernel
theorem n8783193_c8_prefix833 : (solutionPrefix 8783193 8 833).length=4752 := by
  change (solutionPrefix 8783193 8 832 ++ rowSolutions 8783193 8 832).length=4752
  rw [List.length_append, n8783193_c8_prefix832, n8783193_c8_row832]

theorem n8783193_c8_row833 : (rowSolutions 8783193 8 833).length=8 := by decide +kernel
theorem n8783193_c8_prefix834 : (solutionPrefix 8783193 8 834).length=4760 := by
  change (solutionPrefix 8783193 8 833 ++ rowSolutions 8783193 8 833).length=4760
  rw [List.length_append, n8783193_c8_prefix833, n8783193_c8_row833]

theorem n8783193_c8_row834 : (rowSolutions 8783193 8 834).length=0 := by decide +kernel
theorem n8783193_c8_prefix835 : (solutionPrefix 8783193 8 835).length=4760 := by
  change (solutionPrefix 8783193 8 834 ++ rowSolutions 8783193 8 834).length=4760
  rw [List.length_append, n8783193_c8_prefix834, n8783193_c8_row834]

theorem n8783193_c8_row835 : (rowSolutions 8783193 8 835).length=8 := by decide +kernel
theorem n8783193_c8_prefix836 : (solutionPrefix 8783193 8 836).length=4768 := by
  change (solutionPrefix 8783193 8 835 ++ rowSolutions 8783193 8 835).length=4768
  rw [List.length_append, n8783193_c8_prefix835, n8783193_c8_row835]

theorem n8783193_c8_row836 : (rowSolutions 8783193 8 836).length=8 := by decide +kernel
theorem n8783193_c8_prefix837 : (solutionPrefix 8783193 8 837).length=4776 := by
  change (solutionPrefix 8783193 8 836 ++ rowSolutions 8783193 8 836).length=4776
  rw [List.length_append, n8783193_c8_prefix836, n8783193_c8_row836]

theorem n8783193_c8_row837 : (rowSolutions 8783193 8 837).length=16 := by decide +kernel
theorem n8783193_c8_prefix838 : (solutionPrefix 8783193 8 838).length=4792 := by
  change (solutionPrefix 8783193 8 837 ++ rowSolutions 8783193 8 837).length=4792
  rw [List.length_append, n8783193_c8_prefix837, n8783193_c8_row837]

theorem n8783193_c8_row838 : (rowSolutions 8783193 8 838).length=16 := by decide +kernel
theorem n8783193_c8_prefix839 : (solutionPrefix 8783193 8 839).length=4808 := by
  change (solutionPrefix 8783193 8 838 ++ rowSolutions 8783193 8 838).length=4808
  rw [List.length_append, n8783193_c8_prefix838, n8783193_c8_row838]

theorem n8783193_c8_row839 : (rowSolutions 8783193 8 839).length=16 := by decide +kernel
theorem n8783193_c8_prefix840 : (solutionPrefix 8783193 8 840).length=4824 := by
  change (solutionPrefix 8783193 8 839 ++ rowSolutions 8783193 8 839).length=4824
  rw [List.length_append, n8783193_c8_prefix839, n8783193_c8_row839]

theorem n8783193_c8_row840 : (rowSolutions 8783193 8 840).length=0 := by decide +kernel
theorem n8783193_c8_prefix841 : (solutionPrefix 8783193 8 841).length=4824 := by
  change (solutionPrefix 8783193 8 840 ++ rowSolutions 8783193 8 840).length=4824
  rw [List.length_append, n8783193_c8_prefix840, n8783193_c8_row840]

theorem n8783193_c8_row841 : (rowSolutions 8783193 8 841).length=0 := by decide +kernel
theorem n8783193_c8_prefix842 : (solutionPrefix 8783193 8 842).length=4824 := by
  change (solutionPrefix 8783193 8 841 ++ rowSolutions 8783193 8 841).length=4824
  rw [List.length_append, n8783193_c8_prefix841, n8783193_c8_row841]

theorem n8783193_c8_row842 : (rowSolutions 8783193 8 842).length=8 := by decide +kernel
theorem n8783193_c8_prefix843 : (solutionPrefix 8783193 8 843).length=4832 := by
  change (solutionPrefix 8783193 8 842 ++ rowSolutions 8783193 8 842).length=4832
  rw [List.length_append, n8783193_c8_prefix842, n8783193_c8_row842]

theorem n8783193_c8_row843 : (rowSolutions 8783193 8 843).length=64 := by decide +kernel
theorem n8783193_c8_prefix844 : (solutionPrefix 8783193 8 844).length=4896 := by
  change (solutionPrefix 8783193 8 843 ++ rowSolutions 8783193 8 843).length=4896
  rw [List.length_append, n8783193_c8_prefix843, n8783193_c8_row843]

theorem n8783193_c8_row844 : (rowSolutions 8783193 8 844).length=0 := by decide +kernel
theorem n8783193_c8_prefix845 : (solutionPrefix 8783193 8 845).length=4896 := by
  change (solutionPrefix 8783193 8 844 ++ rowSolutions 8783193 8 844).length=4896
  rw [List.length_append, n8783193_c8_prefix844, n8783193_c8_row844]

theorem n8783193_c8_row845 : (rowSolutions 8783193 8 845).length=8 := by decide +kernel
theorem n8783193_c8_prefix846 : (solutionPrefix 8783193 8 846).length=4904 := by
  change (solutionPrefix 8783193 8 845 ++ rowSolutions 8783193 8 845).length=4904
  rw [List.length_append, n8783193_c8_prefix845, n8783193_c8_row845]

theorem n8783193_c8_row846 : (rowSolutions 8783193 8 846).length=0 := by decide +kernel
theorem n8783193_c8_prefix847 : (solutionPrefix 8783193 8 847).length=4904 := by
  change (solutionPrefix 8783193 8 846 ++ rowSolutions 8783193 8 846).length=4904
  rw [List.length_append, n8783193_c8_prefix846, n8783193_c8_row846]

theorem n8783193_c8_row847 : (rowSolutions 8783193 8 847).length=0 := by decide +kernel
theorem n8783193_c8_prefix848 : (solutionPrefix 8783193 8 848).length=4904 := by
  change (solutionPrefix 8783193 8 847 ++ rowSolutions 8783193 8 847).length=4904
  rw [List.length_append, n8783193_c8_prefix847, n8783193_c8_row847]

theorem n8783193_c8_row848 : (rowSolutions 8783193 8 848).length=0 := by decide +kernel
theorem n8783193_c8_prefix849 : (solutionPrefix 8783193 8 849).length=4904 := by
  change (solutionPrefix 8783193 8 848 ++ rowSolutions 8783193 8 848).length=4904
  rw [List.length_append, n8783193_c8_prefix848, n8783193_c8_row848]

theorem n8783193_c8_row849 : (rowSolutions 8783193 8 849).length=0 := by decide +kernel
theorem n8783193_c8_prefix850 : (solutionPrefix 8783193 8 850).length=4904 := by
  change (solutionPrefix 8783193 8 849 ++ rowSolutions 8783193 8 849).length=4904
  rw [List.length_append, n8783193_c8_prefix849, n8783193_c8_row849]

theorem n8783193_c8_row850 : (rowSolutions 8783193 8 850).length=0 := by decide +kernel
theorem n8783193_c8_prefix851 : (solutionPrefix 8783193 8 851).length=4904 := by
  change (solutionPrefix 8783193 8 850 ++ rowSolutions 8783193 8 850).length=4904
  rw [List.length_append, n8783193_c8_prefix850, n8783193_c8_row850]

theorem n8783193_c8_row851 : (rowSolutions 8783193 8 851).length=0 := by decide +kernel
theorem n8783193_c8_prefix852 : (solutionPrefix 8783193 8 852).length=4904 := by
  change (solutionPrefix 8783193 8 851 ++ rowSolutions 8783193 8 851).length=4904
  rw [List.length_append, n8783193_c8_prefix851, n8783193_c8_row851]

theorem n8783193_c8_row852 : (rowSolutions 8783193 8 852).length=16 := by decide +kernel
theorem n8783193_c8_prefix853 : (solutionPrefix 8783193 8 853).length=4920 := by
  change (solutionPrefix 8783193 8 852 ++ rowSolutions 8783193 8 852).length=4920
  rw [List.length_append, n8783193_c8_prefix852, n8783193_c8_row852]

theorem n8783193_c8_row853 : (rowSolutions 8783193 8 853).length=0 := by decide +kernel
theorem n8783193_c8_prefix854 : (solutionPrefix 8783193 8 854).length=4920 := by
  change (solutionPrefix 8783193 8 853 ++ rowSolutions 8783193 8 853).length=4920
  rw [List.length_append, n8783193_c8_prefix853, n8783193_c8_row853]

theorem n8783193_c8_row854 : (rowSolutions 8783193 8 854).length=0 := by decide +kernel
theorem n8783193_c8_prefix855 : (solutionPrefix 8783193 8 855).length=4920 := by
  change (solutionPrefix 8783193 8 854 ++ rowSolutions 8783193 8 854).length=4920
  rw [List.length_append, n8783193_c8_prefix854, n8783193_c8_row854]

theorem n8783193_c8_row855 : (rowSolutions 8783193 8 855).length=32 := by decide +kernel
theorem n8783193_c8_prefix856 : (solutionPrefix 8783193 8 856).length=4952 := by
  change (solutionPrefix 8783193 8 855 ++ rowSolutions 8783193 8 855).length=4952
  rw [List.length_append, n8783193_c8_prefix855, n8783193_c8_row855]

theorem n8783193_c8_row856 : (rowSolutions 8783193 8 856).length=0 := by decide +kernel
theorem n8783193_c8_prefix857 : (solutionPrefix 8783193 8 857).length=4952 := by
  change (solutionPrefix 8783193 8 856 ++ rowSolutions 8783193 8 856).length=4952
  rw [List.length_append, n8783193_c8_prefix856, n8783193_c8_row856]

theorem n8783193_c8_row857 : (rowSolutions 8783193 8 857).length=8 := by decide +kernel
theorem n8783193_c8_prefix858 : (solutionPrefix 8783193 8 858).length=4960 := by
  change (solutionPrefix 8783193 8 857 ++ rowSolutions 8783193 8 857).length=4960
  rw [List.length_append, n8783193_c8_prefix857, n8783193_c8_row857]

theorem n8783193_c8_row858 : (rowSolutions 8783193 8 858).length=0 := by decide +kernel
theorem n8783193_c8_prefix859 : (solutionPrefix 8783193 8 859).length=4960 := by
  change (solutionPrefix 8783193 8 858 ++ rowSolutions 8783193 8 858).length=4960
  rw [List.length_append, n8783193_c8_prefix858, n8783193_c8_row858]

theorem n8783193_c8_row859 : (rowSolutions 8783193 8 859).length=0 := by decide +kernel
theorem n8783193_c8_prefix860 : (solutionPrefix 8783193 8 860).length=4960 := by
  change (solutionPrefix 8783193 8 859 ++ rowSolutions 8783193 8 859).length=4960
  rw [List.length_append, n8783193_c8_prefix859, n8783193_c8_row859]

theorem n8783193_c8_row860 : (rowSolutions 8783193 8 860).length=0 := by decide +kernel
theorem n8783193_c8_prefix861 : (solutionPrefix 8783193 8 861).length=4960 := by
  change (solutionPrefix 8783193 8 860 ++ rowSolutions 8783193 8 860).length=4960
  rw [List.length_append, n8783193_c8_prefix860, n8783193_c8_row860]

theorem n8783193_c8_row861 : (rowSolutions 8783193 8 861).length=0 := by decide +kernel
theorem n8783193_c8_prefix862 : (solutionPrefix 8783193 8 862).length=4960 := by
  change (solutionPrefix 8783193 8 861 ++ rowSolutions 8783193 8 861).length=4960
  rw [List.length_append, n8783193_c8_prefix861, n8783193_c8_row861]

theorem n8783193_c8_row862 : (rowSolutions 8783193 8 862).length=8 := by decide +kernel
theorem n8783193_c8_prefix863 : (solutionPrefix 8783193 8 863).length=4968 := by
  change (solutionPrefix 8783193 8 862 ++ rowSolutions 8783193 8 862).length=4968
  rw [List.length_append, n8783193_c8_prefix862, n8783193_c8_row862]

theorem n8783193_c8_row863 : (rowSolutions 8783193 8 863).length=0 := by decide +kernel
theorem n8783193_c8_prefix864 : (solutionPrefix 8783193 8 864).length=4968 := by
  change (solutionPrefix 8783193 8 863 ++ rowSolutions 8783193 8 863).length=4968
  rw [List.length_append, n8783193_c8_prefix863, n8783193_c8_row863]

theorem n8783193_c8_row864 : (rowSolutions 8783193 8 864).length=16 := by decide +kernel
theorem n8783193_c8_prefix865 : (solutionPrefix 8783193 8 865).length=4984 := by
  change (solutionPrefix 8783193 8 864 ++ rowSolutions 8783193 8 864).length=4984
  rw [List.length_append, n8783193_c8_prefix864, n8783193_c8_row864]

theorem n8783193_c8_row865 : (rowSolutions 8783193 8 865).length=0 := by decide +kernel
theorem n8783193_c8_prefix866 : (solutionPrefix 8783193 8 866).length=4984 := by
  change (solutionPrefix 8783193 8 865 ++ rowSolutions 8783193 8 865).length=4984
  rw [List.length_append, n8783193_c8_prefix865, n8783193_c8_row865]

theorem n8783193_c8_row866 : (rowSolutions 8783193 8 866).length=0 := by decide +kernel
theorem n8783193_c8_prefix867 : (solutionPrefix 8783193 8 867).length=4984 := by
  change (solutionPrefix 8783193 8 866 ++ rowSolutions 8783193 8 866).length=4984
  rw [List.length_append, n8783193_c8_prefix866, n8783193_c8_row866]

theorem n8783193_c8_row867 : (rowSolutions 8783193 8 867).length=16 := by decide +kernel
theorem n8783193_c8_prefix868 : (solutionPrefix 8783193 8 868).length=5000 := by
  change (solutionPrefix 8783193 8 867 ++ rowSolutions 8783193 8 867).length=5000
  rw [List.length_append, n8783193_c8_prefix867, n8783193_c8_row867]

theorem n8783193_c8_row868 : (rowSolutions 8783193 8 868).length=8 := by decide +kernel
theorem n8783193_c8_prefix869 : (solutionPrefix 8783193 8 869).length=5008 := by
  change (solutionPrefix 8783193 8 868 ++ rowSolutions 8783193 8 868).length=5008
  rw [List.length_append, n8783193_c8_prefix868, n8783193_c8_row868]

theorem n8783193_c8_row869 : (rowSolutions 8783193 8 869).length=0 := by decide +kernel
theorem n8783193_c8_prefix870 : (solutionPrefix 8783193 8 870).length=5008 := by
  change (solutionPrefix 8783193 8 869 ++ rowSolutions 8783193 8 869).length=5008
  rw [List.length_append, n8783193_c8_prefix869, n8783193_c8_row869]

theorem n8783193_c8_row870 : (rowSolutions 8783193 8 870).length=16 := by decide +kernel
theorem n8783193_c8_prefix871 : (solutionPrefix 8783193 8 871).length=5024 := by
  change (solutionPrefix 8783193 8 870 ++ rowSolutions 8783193 8 870).length=5024
  rw [List.length_append, n8783193_c8_prefix870, n8783193_c8_row870]

theorem n8783193_c8_row871 : (rowSolutions 8783193 8 871).length=0 := by decide +kernel
theorem n8783193_c8_prefix872 : (solutionPrefix 8783193 8 872).length=5024 := by
  change (solutionPrefix 8783193 8 871 ++ rowSolutions 8783193 8 871).length=5024
  rw [List.length_append, n8783193_c8_prefix871, n8783193_c8_row871]

theorem n8783193_c8_row872 : (rowSolutions 8783193 8 872).length=8 := by decide +kernel
theorem n8783193_c8_prefix873 : (solutionPrefix 8783193 8 873).length=5032 := by
  change (solutionPrefix 8783193 8 872 ++ rowSolutions 8783193 8 872).length=5032
  rw [List.length_append, n8783193_c8_prefix872, n8783193_c8_row872]

theorem n8783193_c8_row873 : (rowSolutions 8783193 8 873).length=16 := by decide +kernel
theorem n8783193_c8_prefix874 : (solutionPrefix 8783193 8 874).length=5048 := by
  change (solutionPrefix 8783193 8 873 ++ rowSolutions 8783193 8 873).length=5048
  rw [List.length_append, n8783193_c8_prefix873, n8783193_c8_row873]

theorem n8783193_c8_row874 : (rowSolutions 8783193 8 874).length=0 := by decide +kernel
theorem n8783193_c8_prefix875 : (solutionPrefix 8783193 8 875).length=5048 := by
  change (solutionPrefix 8783193 8 874 ++ rowSolutions 8783193 8 874).length=5048
  rw [List.length_append, n8783193_c8_prefix874, n8783193_c8_row874]

theorem n8783193_c8_row875 : (rowSolutions 8783193 8 875).length=8 := by decide +kernel
theorem n8783193_c8_prefix876 : (solutionPrefix 8783193 8 876).length=5056 := by
  change (solutionPrefix 8783193 8 875 ++ rowSolutions 8783193 8 875).length=5056
  rw [List.length_append, n8783193_c8_prefix875, n8783193_c8_row875]

theorem n8783193_c8_row876 : (rowSolutions 8783193 8 876).length=0 := by decide +kernel
theorem n8783193_c8_prefix877 : (solutionPrefix 8783193 8 877).length=5056 := by
  change (solutionPrefix 8783193 8 876 ++ rowSolutions 8783193 8 876).length=5056
  rw [List.length_append, n8783193_c8_prefix876, n8783193_c8_row876]

theorem n8783193_c8_row877 : (rowSolutions 8783193 8 877).length=16 := by decide +kernel
theorem n8783193_c8_prefix878 : (solutionPrefix 8783193 8 878).length=5072 := by
  change (solutionPrefix 8783193 8 877 ++ rowSolutions 8783193 8 877).length=5072
  rw [List.length_append, n8783193_c8_prefix877, n8783193_c8_row877]

theorem n8783193_c8_row878 : (rowSolutions 8783193 8 878).length=0 := by decide +kernel
theorem n8783193_c8_prefix879 : (solutionPrefix 8783193 8 879).length=5072 := by
  change (solutionPrefix 8783193 8 878 ++ rowSolutions 8783193 8 878).length=5072
  rw [List.length_append, n8783193_c8_prefix878, n8783193_c8_row878]

theorem n8783193_c8_row879 : (rowSolutions 8783193 8 879).length=0 := by decide +kernel
theorem n8783193_c8_prefix880 : (solutionPrefix 8783193 8 880).length=5072 := by
  change (solutionPrefix 8783193 8 879 ++ rowSolutions 8783193 8 879).length=5072
  rw [List.length_append, n8783193_c8_prefix879, n8783193_c8_row879]

theorem n8783193_c8_row880 : (rowSolutions 8783193 8 880).length=8 := by decide +kernel
theorem n8783193_c8_prefix881 : (solutionPrefix 8783193 8 881).length=5080 := by
  change (solutionPrefix 8783193 8 880 ++ rowSolutions 8783193 8 880).length=5080
  rw [List.length_append, n8783193_c8_prefix880, n8783193_c8_row880]

theorem n8783193_c8_row881 : (rowSolutions 8783193 8 881).length=0 := by decide +kernel
theorem n8783193_c8_prefix882 : (solutionPrefix 8783193 8 882).length=5080 := by
  change (solutionPrefix 8783193 8 881 ++ rowSolutions 8783193 8 881).length=5080
  rw [List.length_append, n8783193_c8_prefix881, n8783193_c8_row881]

theorem n8783193_c8_row882 : (rowSolutions 8783193 8 882).length=0 := by decide +kernel
theorem n8783193_c8_prefix883 : (solutionPrefix 8783193 8 883).length=5080 := by
  change (solutionPrefix 8783193 8 882 ++ rowSolutions 8783193 8 882).length=5080
  rw [List.length_append, n8783193_c8_prefix882, n8783193_c8_row882]

theorem n8783193_c8_row883 : (rowSolutions 8783193 8 883).length=8 := by decide +kernel
theorem n8783193_c8_prefix884 : (solutionPrefix 8783193 8 884).length=5088 := by
  change (solutionPrefix 8783193 8 883 ++ rowSolutions 8783193 8 883).length=5088
  rw [List.length_append, n8783193_c8_prefix883, n8783193_c8_row883]

theorem n8783193_c8_row884 : (rowSolutions 8783193 8 884).length=0 := by decide +kernel
theorem n8783193_c8_prefix885 : (solutionPrefix 8783193 8 885).length=5088 := by
  change (solutionPrefix 8783193 8 884 ++ rowSolutions 8783193 8 884).length=5088
  rw [List.length_append, n8783193_c8_prefix884, n8783193_c8_row884]

theorem n8783193_c8_row885 : (rowSolutions 8783193 8 885).length=16 := by decide +kernel
theorem n8783193_c8_prefix886 : (solutionPrefix 8783193 8 886).length=5104 := by
  change (solutionPrefix 8783193 8 885 ++ rowSolutions 8783193 8 885).length=5104
  rw [List.length_append, n8783193_c8_prefix885, n8783193_c8_row885]

theorem n8783193_c8_row886 : (rowSolutions 8783193 8 886).length=8 := by decide +kernel
theorem n8783193_c8_prefix887 : (solutionPrefix 8783193 8 887).length=5112 := by
  change (solutionPrefix 8783193 8 886 ++ rowSolutions 8783193 8 886).length=5112
  rw [List.length_append, n8783193_c8_prefix886, n8783193_c8_row886]

theorem n8783193_c8_row887 : (rowSolutions 8783193 8 887).length=0 := by decide +kernel
theorem n8783193_c8_prefix888 : (solutionPrefix 8783193 8 888).length=5112 := by
  change (solutionPrefix 8783193 8 887 ++ rowSolutions 8783193 8 887).length=5112
  rw [List.length_append, n8783193_c8_prefix887, n8783193_c8_row887]

theorem n8783193_c8_row888 : (rowSolutions 8783193 8 888).length=16 := by decide +kernel
theorem n8783193_c8_prefix889 : (solutionPrefix 8783193 8 889).length=5128 := by
  change (solutionPrefix 8783193 8 888 ++ rowSolutions 8783193 8 888).length=5128
  rw [List.length_append, n8783193_c8_prefix888, n8783193_c8_row888]

theorem n8783193_c8_row889 : (rowSolutions 8783193 8 889).length=0 := by decide +kernel
theorem n8783193_c8_prefix890 : (solutionPrefix 8783193 8 890).length=5128 := by
  change (solutionPrefix 8783193 8 889 ++ rowSolutions 8783193 8 889).length=5128
  rw [List.length_append, n8783193_c8_prefix889, n8783193_c8_row889]

theorem n8783193_c8_row890 : (rowSolutions 8783193 8 890).length=0 := by decide +kernel
theorem n8783193_c8_prefix891 : (solutionPrefix 8783193 8 891).length=5128 := by
  change (solutionPrefix 8783193 8 890 ++ rowSolutions 8783193 8 890).length=5128
  rw [List.length_append, n8783193_c8_prefix890, n8783193_c8_row890]

theorem n8783193_c8_row891 : (rowSolutions 8783193 8 891).length=0 := by decide +kernel
theorem n8783193_c8_prefix892 : (solutionPrefix 8783193 8 892).length=5128 := by
  change (solutionPrefix 8783193 8 891 ++ rowSolutions 8783193 8 891).length=5128
  rw [List.length_append, n8783193_c8_prefix891, n8783193_c8_row891]

theorem n8783193_c8_row892 : (rowSolutions 8783193 8 892).length=0 := by decide +kernel
theorem n8783193_c8_prefix893 : (solutionPrefix 8783193 8 893).length=5128 := by
  change (solutionPrefix 8783193 8 892 ++ rowSolutions 8783193 8 892).length=5128
  rw [List.length_append, n8783193_c8_prefix892, n8783193_c8_row892]

theorem n8783193_c8_row893 : (rowSolutions 8783193 8 893).length=16 := by decide +kernel
theorem n8783193_c8_prefix894 : (solutionPrefix 8783193 8 894).length=5144 := by
  change (solutionPrefix 8783193 8 893 ++ rowSolutions 8783193 8 893).length=5144
  rw [List.length_append, n8783193_c8_prefix893, n8783193_c8_row893]

theorem n8783193_c8_row894 : (rowSolutions 8783193 8 894).length=0 := by decide +kernel
theorem n8783193_c8_prefix895 : (solutionPrefix 8783193 8 895).length=5144 := by
  change (solutionPrefix 8783193 8 894 ++ rowSolutions 8783193 8 894).length=5144
  rw [List.length_append, n8783193_c8_prefix894, n8783193_c8_row894]

theorem n8783193_c8_row895 : (rowSolutions 8783193 8 895).length=0 := by decide +kernel
theorem n8783193_c8_prefix896 : (solutionPrefix 8783193 8 896).length=5144 := by
  change (solutionPrefix 8783193 8 895 ++ rowSolutions 8783193 8 895).length=5144
  rw [List.length_append, n8783193_c8_prefix895, n8783193_c8_row895]

theorem n8783193_c8_row896 : (rowSolutions 8783193 8 896).length=0 := by decide +kernel
theorem n8783193_c8_prefix897 : (solutionPrefix 8783193 8 897).length=5144 := by
  change (solutionPrefix 8783193 8 896 ++ rowSolutions 8783193 8 896).length=5144
  rw [List.length_append, n8783193_c8_prefix896, n8783193_c8_row896]

theorem n8783193_c8_row897 : (rowSolutions 8783193 8 897).length=16 := by decide +kernel
theorem n8783193_c8_prefix898 : (solutionPrefix 8783193 8 898).length=5160 := by
  change (solutionPrefix 8783193 8 897 ++ rowSolutions 8783193 8 897).length=5160
  rw [List.length_append, n8783193_c8_prefix897, n8783193_c8_row897]

theorem n8783193_c8_row898 : (rowSolutions 8783193 8 898).length=0 := by decide +kernel
theorem n8783193_c8_prefix899 : (solutionPrefix 8783193 8 899).length=5160 := by
  change (solutionPrefix 8783193 8 898 ++ rowSolutions 8783193 8 898).length=5160
  rw [List.length_append, n8783193_c8_prefix898, n8783193_c8_row898]

theorem n8783193_c8_row899 : (rowSolutions 8783193 8 899).length=0 := by decide +kernel
theorem n8783193_c8_prefix900 : (solutionPrefix 8783193 8 900).length=5160 := by
  change (solutionPrefix 8783193 8 899 ++ rowSolutions 8783193 8 899).length=5160
  rw [List.length_append, n8783193_c8_prefix899, n8783193_c8_row899]

theorem n8783193_c8_row900 : (rowSolutions 8783193 8 900).length=32 := by decide +kernel
theorem n8783193_c8_prefix901 : (solutionPrefix 8783193 8 901).length=5192 := by
  change (solutionPrefix 8783193 8 900 ++ rowSolutions 8783193 8 900).length=5192
  rw [List.length_append, n8783193_c8_prefix900, n8783193_c8_row900]

theorem n8783193_c8_row901 : (rowSolutions 8783193 8 901).length=0 := by decide +kernel
theorem n8783193_c8_prefix902 : (solutionPrefix 8783193 8 902).length=5192 := by
  change (solutionPrefix 8783193 8 901 ++ rowSolutions 8783193 8 901).length=5192
  rw [List.length_append, n8783193_c8_prefix901, n8783193_c8_row901]

theorem n8783193_c8_row902 : (rowSolutions 8783193 8 902).length=8 := by decide +kernel
theorem n8783193_c8_prefix903 : (solutionPrefix 8783193 8 903).length=5200 := by
  change (solutionPrefix 8783193 8 902 ++ rowSolutions 8783193 8 902).length=5200
  rw [List.length_append, n8783193_c8_prefix902, n8783193_c8_row902]

theorem n8783193_c8_row903 : (rowSolutions 8783193 8 903).length=16 := by decide +kernel
theorem n8783193_c8_prefix904 : (solutionPrefix 8783193 8 904).length=5216 := by
  change (solutionPrefix 8783193 8 903 ++ rowSolutions 8783193 8 903).length=5216
  rw [List.length_append, n8783193_c8_prefix903, n8783193_c8_row903]

theorem n8783193_c8_row904 : (rowSolutions 8783193 8 904).length=0 := by decide +kernel
theorem n8783193_c8_prefix905 : (solutionPrefix 8783193 8 905).length=5216 := by
  change (solutionPrefix 8783193 8 904 ++ rowSolutions 8783193 8 904).length=5216
  rw [List.length_append, n8783193_c8_prefix904, n8783193_c8_row904]

theorem n8783193_c8_row905 : (rowSolutions 8783193 8 905).length=0 := by decide +kernel
theorem n8783193_c8_prefix906 : (solutionPrefix 8783193 8 906).length=5216 := by
  change (solutionPrefix 8783193 8 905 ++ rowSolutions 8783193 8 905).length=5216
  rw [List.length_append, n8783193_c8_prefix905, n8783193_c8_row905]

theorem n8783193_c8_row906 : (rowSolutions 8783193 8 906).length=0 := by decide +kernel
theorem n8783193_c8_prefix907 : (solutionPrefix 8783193 8 907).length=5216 := by
  change (solutionPrefix 8783193 8 906 ++ rowSolutions 8783193 8 906).length=5216
  rw [List.length_append, n8783193_c8_prefix906, n8783193_c8_row906]

theorem n8783193_c8_row907 : (rowSolutions 8783193 8 907).length=16 := by decide +kernel
theorem n8783193_c8_prefix908 : (solutionPrefix 8783193 8 908).length=5232 := by
  change (solutionPrefix 8783193 8 907 ++ rowSolutions 8783193 8 907).length=5232
  rw [List.length_append, n8783193_c8_prefix907, n8783193_c8_row907]

theorem n8783193_c8_row908 : (rowSolutions 8783193 8 908).length=0 := by decide +kernel
theorem n8783193_c8_prefix909 : (solutionPrefix 8783193 8 909).length=5232 := by
  change (solutionPrefix 8783193 8 908 ++ rowSolutions 8783193 8 908).length=5232
  rw [List.length_append, n8783193_c8_prefix908, n8783193_c8_row908]

theorem n8783193_c8_row909 : (rowSolutions 8783193 8 909).length=0 := by decide +kernel
theorem n8783193_c8_prefix910 : (solutionPrefix 8783193 8 910).length=5232 := by
  change (solutionPrefix 8783193 8 909 ++ rowSolutions 8783193 8 909).length=5232
  rw [List.length_append, n8783193_c8_prefix909, n8783193_c8_row909]

theorem n8783193_c8_row910 : (rowSolutions 8783193 8 910).length=8 := by decide +kernel
theorem n8783193_c8_prefix911 : (solutionPrefix 8783193 8 911).length=5240 := by
  change (solutionPrefix 8783193 8 910 ++ rowSolutions 8783193 8 910).length=5240
  rw [List.length_append, n8783193_c8_prefix910, n8783193_c8_row910]

theorem n8783193_c8_row911 : (rowSolutions 8783193 8 911).length=0 := by decide +kernel
theorem n8783193_c8_prefix912 : (solutionPrefix 8783193 8 912).length=5240 := by
  change (solutionPrefix 8783193 8 911 ++ rowSolutions 8783193 8 911).length=5240
  rw [List.length_append, n8783193_c8_prefix911, n8783193_c8_row911]

theorem n8783193_c8_row912 : (rowSolutions 8783193 8 912).length=0 := by decide +kernel
theorem n8783193_c8_prefix913 : (solutionPrefix 8783193 8 913).length=5240 := by
  change (solutionPrefix 8783193 8 912 ++ rowSolutions 8783193 8 912).length=5240
  rw [List.length_append, n8783193_c8_prefix912, n8783193_c8_row912]

theorem n8783193_c8_row913 : (rowSolutions 8783193 8 913).length=16 := by decide +kernel
theorem n8783193_c8_prefix914 : (solutionPrefix 8783193 8 914).length=5256 := by
  change (solutionPrefix 8783193 8 913 ++ rowSolutions 8783193 8 913).length=5256
  rw [List.length_append, n8783193_c8_prefix913, n8783193_c8_row913]

theorem n8783193_c8_row914 : (rowSolutions 8783193 8 914).length=0 := by decide +kernel
theorem n8783193_c8_prefix915 : (solutionPrefix 8783193 8 915).length=5256 := by
  change (solutionPrefix 8783193 8 914 ++ rowSolutions 8783193 8 914).length=5256
  rw [List.length_append, n8783193_c8_prefix914, n8783193_c8_row914]

theorem n8783193_c8_row915 : (rowSolutions 8783193 8 915).length=16 := by decide +kernel
theorem n8783193_c8_prefix916 : (solutionPrefix 8783193 8 916).length=5272 := by
  change (solutionPrefix 8783193 8 915 ++ rowSolutions 8783193 8 915).length=5272
  rw [List.length_append, n8783193_c8_prefix915, n8783193_c8_row915]

theorem n8783193_c8_row916 : (rowSolutions 8783193 8 916).length=0 := by decide +kernel
theorem n8783193_c8_prefix917 : (solutionPrefix 8783193 8 917).length=5272 := by
  change (solutionPrefix 8783193 8 916 ++ rowSolutions 8783193 8 916).length=5272
  rw [List.length_append, n8783193_c8_prefix916, n8783193_c8_row916]

theorem n8783193_c8_row917 : (rowSolutions 8783193 8 917).length=8 := by decide +kernel
theorem n8783193_c8_prefix918 : (solutionPrefix 8783193 8 918).length=5280 := by
  change (solutionPrefix 8783193 8 917 ++ rowSolutions 8783193 8 917).length=5280
  rw [List.length_append, n8783193_c8_prefix917, n8783193_c8_row917]

theorem n8783193_c8_row918 : (rowSolutions 8783193 8 918).length=0 := by decide +kernel
theorem n8783193_c8_prefix919 : (solutionPrefix 8783193 8 919).length=5280 := by
  change (solutionPrefix 8783193 8 918 ++ rowSolutions 8783193 8 918).length=5280
  rw [List.length_append, n8783193_c8_prefix918, n8783193_c8_row918]

theorem n8783193_c8_row919 : (rowSolutions 8783193 8 919).length=0 := by decide +kernel
theorem n8783193_c8_prefix920 : (solutionPrefix 8783193 8 920).length=5280 := by
  change (solutionPrefix 8783193 8 919 ++ rowSolutions 8783193 8 919).length=5280
  rw [List.length_append, n8783193_c8_prefix919, n8783193_c8_row919]

theorem n8783193_c8_row920 : (rowSolutions 8783193 8 920).length=0 := by decide +kernel
theorem n8783193_c8_prefix921 : (solutionPrefix 8783193 8 921).length=5280 := by
  change (solutionPrefix 8783193 8 920 ++ rowSolutions 8783193 8 920).length=5280
  rw [List.length_append, n8783193_c8_prefix920, n8783193_c8_row920]

theorem n8783193_c8_row921 : (rowSolutions 8783193 8 921).length=0 := by decide +kernel
theorem n8783193_c8_prefix922 : (solutionPrefix 8783193 8 922).length=5280 := by
  change (solutionPrefix 8783193 8 921 ++ rowSolutions 8783193 8 921).length=5280
  rw [List.length_append, n8783193_c8_prefix921, n8783193_c8_row921]

theorem n8783193_c8_row922 : (rowSolutions 8783193 8 922).length=8 := by decide +kernel
theorem n8783193_c8_prefix923 : (solutionPrefix 8783193 8 923).length=5288 := by
  change (solutionPrefix 8783193 8 922 ++ rowSolutions 8783193 8 922).length=5288
  rw [List.length_append, n8783193_c8_prefix922, n8783193_c8_row922]

theorem n8783193_c8_row923 : (rowSolutions 8783193 8 923).length=0 := by decide +kernel
theorem n8783193_c8_prefix924 : (solutionPrefix 8783193 8 924).length=5288 := by
  change (solutionPrefix 8783193 8 923 ++ rowSolutions 8783193 8 923).length=5288
  rw [List.length_append, n8783193_c8_prefix923, n8783193_c8_row923]

theorem n8783193_c8_row924 : (rowSolutions 8783193 8 924).length=0 := by decide +kernel
theorem n8783193_c8_prefix925 : (solutionPrefix 8783193 8 925).length=5288 := by
  change (solutionPrefix 8783193 8 924 ++ rowSolutions 8783193 8 924).length=5288
  rw [List.length_append, n8783193_c8_prefix924, n8783193_c8_row924]

theorem n8783193_c8_row925 : (rowSolutions 8783193 8 925).length=24 := by decide +kernel
theorem n8783193_c8_prefix926 : (solutionPrefix 8783193 8 926).length=5312 := by
  change (solutionPrefix 8783193 8 925 ++ rowSolutions 8783193 8 925).length=5312
  rw [List.length_append, n8783193_c8_prefix925, n8783193_c8_row925]

theorem n8783193_c8_row926 : (rowSolutions 8783193 8 926).length=0 := by decide +kernel
theorem n8783193_c8_prefix927 : (solutionPrefix 8783193 8 927).length=5312 := by
  change (solutionPrefix 8783193 8 926 ++ rowSolutions 8783193 8 926).length=5312
  rw [List.length_append, n8783193_c8_prefix926, n8783193_c8_row926]

theorem n8783193_c8_row927 : (rowSolutions 8783193 8 927).length=0 := by decide +kernel
theorem n8783193_c8_prefix928 : (solutionPrefix 8783193 8 928).length=5312 := by
  change (solutionPrefix 8783193 8 927 ++ rowSolutions 8783193 8 927).length=5312
  rw [List.length_append, n8783193_c8_prefix927, n8783193_c8_row927]

theorem n8783193_c8_row928 : (rowSolutions 8783193 8 928).length=0 := by decide +kernel
theorem n8783193_c8_prefix929 : (solutionPrefix 8783193 8 929).length=5312 := by
  change (solutionPrefix 8783193 8 928 ++ rowSolutions 8783193 8 928).length=5312
  rw [List.length_append, n8783193_c8_prefix928, n8783193_c8_row928]

theorem n8783193_c8_row929 : (rowSolutions 8783193 8 929).length=0 := by decide +kernel
theorem n8783193_c8_prefix930 : (solutionPrefix 8783193 8 930).length=5312 := by
  change (solutionPrefix 8783193 8 929 ++ rowSolutions 8783193 8 929).length=5312
  rw [List.length_append, n8783193_c8_prefix929, n8783193_c8_row929]

theorem n8783193_c8_row930 : (rowSolutions 8783193 8 930).length=0 := by decide +kernel
theorem n8783193_c8_prefix931 : (solutionPrefix 8783193 8 931).length=5312 := by
  change (solutionPrefix 8783193 8 930 ++ rowSolutions 8783193 8 930).length=5312
  rw [List.length_append, n8783193_c8_prefix930, n8783193_c8_row930]

theorem n8783193_c8_row931 : (rowSolutions 8783193 8 931).length=0 := by decide +kernel
theorem n8783193_c8_prefix932 : (solutionPrefix 8783193 8 932).length=5312 := by
  change (solutionPrefix 8783193 8 931 ++ rowSolutions 8783193 8 931).length=5312
  rw [List.length_append, n8783193_c8_prefix931, n8783193_c8_row931]

theorem n8783193_c8_row932 : (rowSolutions 8783193 8 932).length=0 := by decide +kernel
theorem n8783193_c8_prefix933 : (solutionPrefix 8783193 8 933).length=5312 := by
  change (solutionPrefix 8783193 8 932 ++ rowSolutions 8783193 8 932).length=5312
  rw [List.length_append, n8783193_c8_prefix932, n8783193_c8_row932]

theorem n8783193_c8_row933 : (rowSolutions 8783193 8 933).length=32 := by decide +kernel
theorem n8783193_c8_prefix934 : (solutionPrefix 8783193 8 934).length=5344 := by
  change (solutionPrefix 8783193 8 933 ++ rowSolutions 8783193 8 933).length=5344
  rw [List.length_append, n8783193_c8_prefix933, n8783193_c8_row933]

theorem n8783193_c8_row934 : (rowSolutions 8783193 8 934).length=0 := by decide +kernel
theorem n8783193_c8_prefix935 : (solutionPrefix 8783193 8 935).length=5344 := by
  change (solutionPrefix 8783193 8 934 ++ rowSolutions 8783193 8 934).length=5344
  rw [List.length_append, n8783193_c8_prefix934, n8783193_c8_row934]

theorem n8783193_c8_row935 : (rowSolutions 8783193 8 935).length=0 := by decide +kernel
theorem n8783193_c8_prefix936 : (solutionPrefix 8783193 8 936).length=5344 := by
  change (solutionPrefix 8783193 8 935 ++ rowSolutions 8783193 8 935).length=5344
  rw [List.length_append, n8783193_c8_prefix935, n8783193_c8_row935]

theorem n8783193_c8_row936 : (rowSolutions 8783193 8 936).length=32 := by decide +kernel
theorem n8783193_c8_prefix937 : (solutionPrefix 8783193 8 937).length=5376 := by
  change (solutionPrefix 8783193 8 936 ++ rowSolutions 8783193 8 936).length=5376
  rw [List.length_append, n8783193_c8_prefix936, n8783193_c8_row936]

theorem n8783193_c8_row937 : (rowSolutions 8783193 8 937).length=0 := by decide +kernel
theorem n8783193_c8_prefix938 : (solutionPrefix 8783193 8 938).length=5376 := by
  change (solutionPrefix 8783193 8 937 ++ rowSolutions 8783193 8 937).length=5376
  rw [List.length_append, n8783193_c8_prefix937, n8783193_c8_row937]

theorem n8783193_c8_row938 : (rowSolutions 8783193 8 938).length=8 := by decide +kernel
theorem n8783193_c8_prefix939 : (solutionPrefix 8783193 8 939).length=5384 := by
  change (solutionPrefix 8783193 8 938 ++ rowSolutions 8783193 8 938).length=5384
  rw [List.length_append, n8783193_c8_prefix938, n8783193_c8_row938]

theorem n8783193_c8_row939 : (rowSolutions 8783193 8 939).length=16 := by decide +kernel
theorem n8783193_c8_prefix940 : (solutionPrefix 8783193 8 940).length=5400 := by
  change (solutionPrefix 8783193 8 939 ++ rowSolutions 8783193 8 939).length=5400
  rw [List.length_append, n8783193_c8_prefix939, n8783193_c8_row939]

theorem n8783193_c8_row940 : (rowSolutions 8783193 8 940).length=0 := by decide +kernel
theorem n8783193_c8_prefix941 : (solutionPrefix 8783193 8 941).length=5400 := by
  change (solutionPrefix 8783193 8 940 ++ rowSolutions 8783193 8 940).length=5400
  rw [List.length_append, n8783193_c8_prefix940, n8783193_c8_row940]

theorem n8783193_c8_row941 : (rowSolutions 8783193 8 941).length=0 := by decide +kernel
theorem n8783193_c8_prefix942 : (solutionPrefix 8783193 8 942).length=5400 := by
  change (solutionPrefix 8783193 8 941 ++ rowSolutions 8783193 8 941).length=5400
  rw [List.length_append, n8783193_c8_prefix941, n8783193_c8_row941]

theorem n8783193_c8_row942 : (rowSolutions 8783193 8 942).length=0 := by decide +kernel
theorem n8783193_c8_prefix943 : (solutionPrefix 8783193 8 943).length=5400 := by
  change (solutionPrefix 8783193 8 942 ++ rowSolutions 8783193 8 942).length=5400
  rw [List.length_append, n8783193_c8_prefix942, n8783193_c8_row942]

theorem n8783193_c8_row943 : (rowSolutions 8783193 8 943).length=8 := by decide +kernel
theorem n8783193_c8_prefix944 : (solutionPrefix 8783193 8 944).length=5408 := by
  change (solutionPrefix 8783193 8 943 ++ rowSolutions 8783193 8 943).length=5408
  rw [List.length_append, n8783193_c8_prefix943, n8783193_c8_row943]

theorem n8783193_c8_row944 : (rowSolutions 8783193 8 944).length=0 := by decide +kernel
theorem n8783193_c8_prefix945 : (solutionPrefix 8783193 8 945).length=5408 := by
  change (solutionPrefix 8783193 8 944 ++ rowSolutions 8783193 8 944).length=5408
  rw [List.length_append, n8783193_c8_prefix944, n8783193_c8_row944]

theorem n8783193_c8_row945 : (rowSolutions 8783193 8 945).length=0 := by decide +kernel
theorem n8783193_c8_prefix946 : (solutionPrefix 8783193 8 946).length=5408 := by
  change (solutionPrefix 8783193 8 945 ++ rowSolutions 8783193 8 945).length=5408
  rw [List.length_append, n8783193_c8_prefix945, n8783193_c8_row945]

theorem n8783193_c8_row946 : (rowSolutions 8783193 8 946).length=0 := by decide +kernel
theorem n8783193_c8_prefix947 : (solutionPrefix 8783193 8 947).length=5408 := by
  change (solutionPrefix 8783193 8 946 ++ rowSolutions 8783193 8 946).length=5408
  rw [List.length_append, n8783193_c8_prefix946, n8783193_c8_row946]

theorem n8783193_c8_row947 : (rowSolutions 8783193 8 947).length=0 := by decide +kernel
theorem n8783193_c8_prefix948 : (solutionPrefix 8783193 8 948).length=5408 := by
  change (solutionPrefix 8783193 8 947 ++ rowSolutions 8783193 8 947).length=5408
  rw [List.length_append, n8783193_c8_prefix947, n8783193_c8_row947]

theorem n8783193_c8_row948 : (rowSolutions 8783193 8 948).length=0 := by decide +kernel
theorem n8783193_c8_prefix949 : (solutionPrefix 8783193 8 949).length=5408 := by
  change (solutionPrefix 8783193 8 948 ++ rowSolutions 8783193 8 948).length=5408
  rw [List.length_append, n8783193_c8_prefix948, n8783193_c8_row948]

theorem n8783193_c8_row949 : (rowSolutions 8783193 8 949).length=0 := by decide +kernel
theorem n8783193_c8_prefix950 : (solutionPrefix 8783193 8 950).length=5408 := by
  change (solutionPrefix 8783193 8 949 ++ rowSolutions 8783193 8 949).length=5408
  rw [List.length_append, n8783193_c8_prefix949, n8783193_c8_row949]

theorem n8783193_c8_row950 : (rowSolutions 8783193 8 950).length=0 := by decide +kernel
theorem n8783193_c8_prefix951 : (solutionPrefix 8783193 8 951).length=5408 := by
  change (solutionPrefix 8783193 8 950 ++ rowSolutions 8783193 8 950).length=5408
  rw [List.length_append, n8783193_c8_prefix950, n8783193_c8_row950]

theorem n8783193_c8_row951 : (rowSolutions 8783193 8 951).length=0 := by decide +kernel
theorem n8783193_c8_prefix952 : (solutionPrefix 8783193 8 952).length=5408 := by
  change (solutionPrefix 8783193 8 951 ++ rowSolutions 8783193 8 951).length=5408
  rw [List.length_append, n8783193_c8_prefix951, n8783193_c8_row951]

theorem n8783193_c8_row952 : (rowSolutions 8783193 8 952).length=32 := by decide +kernel
theorem n8783193_c8_prefix953 : (solutionPrefix 8783193 8 953).length=5440 := by
  change (solutionPrefix 8783193 8 952 ++ rowSolutions 8783193 8 952).length=5440
  rw [List.length_append, n8783193_c8_prefix952, n8783193_c8_row952]

theorem n8783193_c8_row953 : (rowSolutions 8783193 8 953).length=8 := by decide +kernel
theorem n8783193_c8_prefix954 : (solutionPrefix 8783193 8 954).length=5448 := by
  change (solutionPrefix 8783193 8 953 ++ rowSolutions 8783193 8 953).length=5448
  rw [List.length_append, n8783193_c8_prefix953, n8783193_c8_row953]

theorem n8783193_c8_row954 : (rowSolutions 8783193 8 954).length=0 := by decide +kernel
theorem n8783193_c8_prefix955 : (solutionPrefix 8783193 8 955).length=5448 := by
  change (solutionPrefix 8783193 8 954 ++ rowSolutions 8783193 8 954).length=5448
  rw [List.length_append, n8783193_c8_prefix954, n8783193_c8_row954]

theorem n8783193_c8_row955 : (rowSolutions 8783193 8 955).length=0 := by decide +kernel
theorem n8783193_c8_prefix956 : (solutionPrefix 8783193 8 956).length=5448 := by
  change (solutionPrefix 8783193 8 955 ++ rowSolutions 8783193 8 955).length=5448
  rw [List.length_append, n8783193_c8_prefix955, n8783193_c8_row955]

theorem n8783193_c8_row956 : (rowSolutions 8783193 8 956).length=0 := by decide +kernel
theorem n8783193_c8_prefix957 : (solutionPrefix 8783193 8 957).length=5448 := by
  change (solutionPrefix 8783193 8 956 ++ rowSolutions 8783193 8 956).length=5448
  rw [List.length_append, n8783193_c8_prefix956, n8783193_c8_row956]

theorem n8783193_c8_row957 : (rowSolutions 8783193 8 957).length=32 := by decide +kernel
theorem n8783193_c8_prefix958 : (solutionPrefix 8783193 8 958).length=5480 := by
  change (solutionPrefix 8783193 8 957 ++ rowSolutions 8783193 8 957).length=5480
  rw [List.length_append, n8783193_c8_prefix957, n8783193_c8_row957]

theorem n8783193_c8_row958 : (rowSolutions 8783193 8 958).length=8 := by decide +kernel
theorem n8783193_c8_prefix959 : (solutionPrefix 8783193 8 959).length=5488 := by
  change (solutionPrefix 8783193 8 958 ++ rowSolutions 8783193 8 958).length=5488
  rw [List.length_append, n8783193_c8_prefix958, n8783193_c8_row958]

theorem n8783193_c8_row959 : (rowSolutions 8783193 8 959).length=0 := by decide +kernel
theorem n8783193_c8_prefix960 : (solutionPrefix 8783193 8 960).length=5488 := by
  change (solutionPrefix 8783193 8 959 ++ rowSolutions 8783193 8 959).length=5488
  rw [List.length_append, n8783193_c8_prefix959, n8783193_c8_row959]

theorem n8783193_c8_row960 : (rowSolutions 8783193 8 960).length=16 := by decide +kernel
theorem n8783193_c8_prefix961 : (solutionPrefix 8783193 8 961).length=5504 := by
  change (solutionPrefix 8783193 8 960 ++ rowSolutions 8783193 8 960).length=5504
  rw [List.length_append, n8783193_c8_prefix960, n8783193_c8_row960]

theorem n8783193_c8_row961 : (rowSolutions 8783193 8 961).length=16 := by decide +kernel
theorem n8783193_c8_prefix962 : (solutionPrefix 8783193 8 962).length=5520 := by
  change (solutionPrefix 8783193 8 961 ++ rowSolutions 8783193 8 961).length=5520
  rw [List.length_append, n8783193_c8_prefix961, n8783193_c8_row961]

theorem n8783193_c8_row962 : (rowSolutions 8783193 8 962).length=8 := by decide +kernel
theorem n8783193_c8_prefix963 : (solutionPrefix 8783193 8 963).length=5528 := by
  change (solutionPrefix 8783193 8 962 ++ rowSolutions 8783193 8 962).length=5528
  rw [List.length_append, n8783193_c8_prefix962, n8783193_c8_row962]

theorem n8783193_c8_row963 : (rowSolutions 8783193 8 963).length=0 := by decide +kernel
theorem n8783193_c8_prefix964 : (solutionPrefix 8783193 8 964).length=5528 := by
  change (solutionPrefix 8783193 8 963 ++ rowSolutions 8783193 8 963).length=5528
  rw [List.length_append, n8783193_c8_prefix963, n8783193_c8_row963]

theorem n8783193_c8_row964 : (rowSolutions 8783193 8 964).length=16 := by decide +kernel
theorem n8783193_c8_prefix965 : (solutionPrefix 8783193 8 965).length=5544 := by
  change (solutionPrefix 8783193 8 964 ++ rowSolutions 8783193 8 964).length=5544
  rw [List.length_append, n8783193_c8_prefix964, n8783193_c8_row964]

theorem n8783193_c8_row965 : (rowSolutions 8783193 8 965).length=8 := by decide +kernel
theorem n8783193_c8_prefix966 : (solutionPrefix 8783193 8 966).length=5552 := by
  change (solutionPrefix 8783193 8 965 ++ rowSolutions 8783193 8 965).length=5552
  rw [List.length_append, n8783193_c8_prefix965, n8783193_c8_row965]

theorem n8783193_c8_row966 : (rowSolutions 8783193 8 966).length=0 := by decide +kernel
theorem n8783193_c8_prefix967 : (solutionPrefix 8783193 8 967).length=5552 := by
  change (solutionPrefix 8783193 8 966 ++ rowSolutions 8783193 8 966).length=5552
  rw [List.length_append, n8783193_c8_prefix966, n8783193_c8_row966]

theorem n8783193_c8_row967 : (rowSolutions 8783193 8 967).length=16 := by decide +kernel
theorem n8783193_c8_prefix968 : (solutionPrefix 8783193 8 968).length=5568 := by
  change (solutionPrefix 8783193 8 967 ++ rowSolutions 8783193 8 967).length=5568
  rw [List.length_append, n8783193_c8_prefix967, n8783193_c8_row967]

theorem n8783193_c8_row968 : (rowSolutions 8783193 8 968).length=0 := by decide +kernel
theorem n8783193_c8_prefix969 : (solutionPrefix 8783193 8 969).length=5568 := by
  change (solutionPrefix 8783193 8 968 ++ rowSolutions 8783193 8 968).length=5568
  rw [List.length_append, n8783193_c8_prefix968, n8783193_c8_row968]

theorem n8783193_c8_row969 : (rowSolutions 8783193 8 969).length=0 := by decide +kernel
theorem n8783193_c8_prefix970 : (solutionPrefix 8783193 8 970).length=5568 := by
  change (solutionPrefix 8783193 8 969 ++ rowSolutions 8783193 8 969).length=5568
  rw [List.length_append, n8783193_c8_prefix969, n8783193_c8_row969]

theorem n8783193_c8_row970 : (rowSolutions 8783193 8 970).length=8 := by decide +kernel
theorem n8783193_c8_prefix971 : (solutionPrefix 8783193 8 971).length=5576 := by
  change (solutionPrefix 8783193 8 970 ++ rowSolutions 8783193 8 970).length=5576
  rw [List.length_append, n8783193_c8_prefix970, n8783193_c8_row970]

theorem n8783193_c8_row971 : (rowSolutions 8783193 8 971).length=0 := by decide +kernel
theorem n8783193_c8_prefix972 : (solutionPrefix 8783193 8 972).length=5576 := by
  change (solutionPrefix 8783193 8 971 ++ rowSolutions 8783193 8 971).length=5576
  rw [List.length_append, n8783193_c8_prefix971, n8783193_c8_row971]

theorem n8783193_c8_row972 : (rowSolutions 8783193 8 972).length=0 := by decide +kernel
theorem n8783193_c8_prefix973 : (solutionPrefix 8783193 8 973).length=5576 := by
  change (solutionPrefix 8783193 8 972 ++ rowSolutions 8783193 8 972).length=5576
  rw [List.length_append, n8783193_c8_prefix972, n8783193_c8_row972]

theorem n8783193_c8_row973 : (rowSolutions 8783193 8 973).length=0 := by decide +kernel
theorem n8783193_c8_prefix974 : (solutionPrefix 8783193 8 974).length=5576 := by
  change (solutionPrefix 8783193 8 973 ++ rowSolutions 8783193 8 973).length=5576
  rw [List.length_append, n8783193_c8_prefix973, n8783193_c8_row973]

theorem n8783193_c8_row974 : (rowSolutions 8783193 8 974).length=0 := by decide +kernel
theorem n8783193_c8_prefix975 : (solutionPrefix 8783193 8 975).length=5576 := by
  change (solutionPrefix 8783193 8 974 ++ rowSolutions 8783193 8 974).length=5576
  rw [List.length_append, n8783193_c8_prefix974, n8783193_c8_row974]

theorem n8783193_c8_row975 : (rowSolutions 8783193 8 975).length=32 := by decide +kernel
theorem n8783193_c8_prefix976 : (solutionPrefix 8783193 8 976).length=5608 := by
  change (solutionPrefix 8783193 8 975 ++ rowSolutions 8783193 8 975).length=5608
  rw [List.length_append, n8783193_c8_prefix975, n8783193_c8_row975]

theorem n8783193_c8_row976 : (rowSolutions 8783193 8 976).length=0 := by decide +kernel
theorem n8783193_c8_prefix977 : (solutionPrefix 8783193 8 977).length=5608 := by
  change (solutionPrefix 8783193 8 976 ++ rowSolutions 8783193 8 976).length=5608
  rw [List.length_append, n8783193_c8_prefix976, n8783193_c8_row976]

theorem n8783193_c8_row977 : (rowSolutions 8783193 8 977).length=0 := by decide +kernel
theorem n8783193_c8_prefix978 : (solutionPrefix 8783193 8 978).length=5608 := by
  change (solutionPrefix 8783193 8 977 ++ rowSolutions 8783193 8 977).length=5608
  rw [List.length_append, n8783193_c8_prefix977, n8783193_c8_row977]

theorem n8783193_c8_row978 : (rowSolutions 8783193 8 978).length=32 := by decide +kernel
theorem n8783193_c8_prefix979 : (solutionPrefix 8783193 8 979).length=5640 := by
  change (solutionPrefix 8783193 8 978 ++ rowSolutions 8783193 8 978).length=5640
  rw [List.length_append, n8783193_c8_prefix978, n8783193_c8_row978]

theorem n8783193_c8_row979 : (rowSolutions 8783193 8 979).length=0 := by decide +kernel
theorem n8783193_c8_prefix980 : (solutionPrefix 8783193 8 980).length=5640 := by
  change (solutionPrefix 8783193 8 979 ++ rowSolutions 8783193 8 979).length=5640
  rw [List.length_append, n8783193_c8_prefix979, n8783193_c8_row979]

theorem n8783193_c8_row980 : (rowSolutions 8783193 8 980).length=16 := by decide +kernel
theorem n8783193_c8_prefix981 : (solutionPrefix 8783193 8 981).length=5656 := by
  change (solutionPrefix 8783193 8 980 ++ rowSolutions 8783193 8 980).length=5656
  rw [List.length_append, n8783193_c8_prefix980, n8783193_c8_row980]

theorem n8783193_c8_row981 : (rowSolutions 8783193 8 981).length=0 := by decide +kernel
theorem n8783193_c8_prefix982 : (solutionPrefix 8783193 8 982).length=5656 := by
  change (solutionPrefix 8783193 8 981 ++ rowSolutions 8783193 8 981).length=5656
  rw [List.length_append, n8783193_c8_prefix981, n8783193_c8_row981]

theorem n8783193_c8_row982 : (rowSolutions 8783193 8 982).length=0 := by decide +kernel
theorem n8783193_c8_prefix983 : (solutionPrefix 8783193 8 983).length=5656 := by
  change (solutionPrefix 8783193 8 982 ++ rowSolutions 8783193 8 982).length=5656
  rw [List.length_append, n8783193_c8_prefix982, n8783193_c8_row982]

theorem n8783193_c8_row983 : (rowSolutions 8783193 8 983).length=8 := by decide +kernel
theorem n8783193_c8_prefix984 : (solutionPrefix 8783193 8 984).length=5664 := by
  change (solutionPrefix 8783193 8 983 ++ rowSolutions 8783193 8 983).length=5664
  rw [List.length_append, n8783193_c8_prefix983, n8783193_c8_row983]

theorem n8783193_c8_row984 : (rowSolutions 8783193 8 984).length=0 := by decide +kernel
theorem n8783193_c8_prefix985 : (solutionPrefix 8783193 8 985).length=5664 := by
  change (solutionPrefix 8783193 8 984 ++ rowSolutions 8783193 8 984).length=5664
  rw [List.length_append, n8783193_c8_prefix984, n8783193_c8_row984]

theorem n8783193_c8_row985 : (rowSolutions 8783193 8 985).length=0 := by decide +kernel
theorem n8783193_c8_prefix986 : (solutionPrefix 8783193 8 986).length=5664 := by
  change (solutionPrefix 8783193 8 985 ++ rowSolutions 8783193 8 985).length=5664
  rw [List.length_append, n8783193_c8_prefix985, n8783193_c8_row985]

theorem n8783193_c8_row986 : (rowSolutions 8783193 8 986).length=8 := by decide +kernel
theorem n8783193_c8_prefix987 : (solutionPrefix 8783193 8 987).length=5672 := by
  change (solutionPrefix 8783193 8 986 ++ rowSolutions 8783193 8 986).length=5672
  rw [List.length_append, n8783193_c8_prefix986, n8783193_c8_row986]

theorem n8783193_c8_row987 : (rowSolutions 8783193 8 987).length=16 := by decide +kernel
theorem n8783193_c8_prefix988 : (solutionPrefix 8783193 8 988).length=5688 := by
  change (solutionPrefix 8783193 8 987 ++ rowSolutions 8783193 8 987).length=5688
  rw [List.length_append, n8783193_c8_prefix987, n8783193_c8_row987]

theorem n8783193_c8_row988 : (rowSolutions 8783193 8 988).length=8 := by decide +kernel
theorem n8783193_c8_prefix989 : (solutionPrefix 8783193 8 989).length=5696 := by
  change (solutionPrefix 8783193 8 988 ++ rowSolutions 8783193 8 988).length=5696
  rw [List.length_append, n8783193_c8_prefix988, n8783193_c8_row988]

theorem n8783193_c8_row989 : (rowSolutions 8783193 8 989).length=8 := by decide +kernel
theorem n8783193_c8_prefix990 : (solutionPrefix 8783193 8 990).length=5704 := by
  change (solutionPrefix 8783193 8 989 ++ rowSolutions 8783193 8 989).length=5704
  rw [List.length_append, n8783193_c8_prefix989, n8783193_c8_row989]

theorem n8783193_c8_row990 : (rowSolutions 8783193 8 990).length=0 := by decide +kernel
theorem n8783193_c8_prefix991 : (solutionPrefix 8783193 8 991).length=5704 := by
  change (solutionPrefix 8783193 8 990 ++ rowSolutions 8783193 8 990).length=5704
  rw [List.length_append, n8783193_c8_prefix990, n8783193_c8_row990]

theorem n8783193_c8_row991 : (rowSolutions 8783193 8 991).length=0 := by decide +kernel
theorem n8783193_c8_prefix992 : (solutionPrefix 8783193 8 992).length=5704 := by
  change (solutionPrefix 8783193 8 991 ++ rowSolutions 8783193 8 991).length=5704
  rw [List.length_append, n8783193_c8_prefix991, n8783193_c8_row991]

theorem n8783193_c8_row992 : (rowSolutions 8783193 8 992).length=0 := by decide +kernel
theorem n8783193_c8_prefix993 : (solutionPrefix 8783193 8 993).length=5704 := by
  change (solutionPrefix 8783193 8 992 ++ rowSolutions 8783193 8 992).length=5704
  rw [List.length_append, n8783193_c8_prefix992, n8783193_c8_row992]

theorem n8783193_c8_row993 : (rowSolutions 8783193 8 993).length=0 := by decide +kernel
theorem n8783193_c8_prefix994 : (solutionPrefix 8783193 8 994).length=5704 := by
  change (solutionPrefix 8783193 8 993 ++ rowSolutions 8783193 8 993).length=5704
  rw [List.length_append, n8783193_c8_prefix993, n8783193_c8_row993]

theorem n8783193_c8_row994 : (rowSolutions 8783193 8 994).length=0 := by decide +kernel
theorem n8783193_c8_prefix995 : (solutionPrefix 8783193 8 995).length=5704 := by
  change (solutionPrefix 8783193 8 994 ++ rowSolutions 8783193 8 994).length=5704
  rw [List.length_append, n8783193_c8_prefix994, n8783193_c8_row994]

theorem n8783193_c8_row995 : (rowSolutions 8783193 8 995).length=16 := by decide +kernel
theorem n8783193_c8_prefix996 : (solutionPrefix 8783193 8 996).length=5720 := by
  change (solutionPrefix 8783193 8 995 ++ rowSolutions 8783193 8 995).length=5720
  rw [List.length_append, n8783193_c8_prefix995, n8783193_c8_row995]

theorem n8783193_c8_row996 : (rowSolutions 8783193 8 996).length=0 := by decide +kernel
theorem n8783193_c8_prefix997 : (solutionPrefix 8783193 8 997).length=5720 := by
  change (solutionPrefix 8783193 8 996 ++ rowSolutions 8783193 8 996).length=5720
  rw [List.length_append, n8783193_c8_prefix996, n8783193_c8_row996]

theorem n8783193_c8_row997 : (rowSolutions 8783193 8 997).length=0 := by decide +kernel
theorem n8783193_c8_prefix998 : (solutionPrefix 8783193 8 998).length=5720 := by
  change (solutionPrefix 8783193 8 997 ++ rowSolutions 8783193 8 997).length=5720
  rw [List.length_append, n8783193_c8_prefix997, n8783193_c8_row997]

theorem n8783193_c8_row998 : (rowSolutions 8783193 8 998).length=0 := by decide +kernel
theorem n8783193_c8_prefix999 : (solutionPrefix 8783193 8 999).length=5720 := by
  change (solutionPrefix 8783193 8 998 ++ rowSolutions 8783193 8 998).length=5720
  rw [List.length_append, n8783193_c8_prefix998, n8783193_c8_row998]

theorem n8783193_c8_row999 : (rowSolutions 8783193 8 999).length=0 := by decide +kernel
theorem n8783193_c8_prefix1000 : (solutionPrefix 8783193 8 1000).length=5720 := by
  change (solutionPrefix 8783193 8 999 ++ rowSolutions 8783193 8 999).length=5720
  rw [List.length_append, n8783193_c8_prefix999, n8783193_c8_row999]

theorem n8783193_c8_row1000 : (rowSolutions 8783193 8 1000).length=8 := by decide +kernel
theorem n8783193_c8_prefix1001 : (solutionPrefix 8783193 8 1001).length=5728 := by
  change (solutionPrefix 8783193 8 1000 ++ rowSolutions 8783193 8 1000).length=5728
  rw [List.length_append, n8783193_c8_prefix1000, n8783193_c8_row1000]

theorem n8783193_c8_row1001 : (rowSolutions 8783193 8 1001).length=0 := by decide +kernel
theorem n8783193_c8_prefix1002 : (solutionPrefix 8783193 8 1002).length=5728 := by
  change (solutionPrefix 8783193 8 1001 ++ rowSolutions 8783193 8 1001).length=5728
  rw [List.length_append, n8783193_c8_prefix1001, n8783193_c8_row1001]

theorem n8783193_c8_row1002 : (rowSolutions 8783193 8 1002).length=0 := by decide +kernel
theorem n8783193_c8_prefix1003 : (solutionPrefix 8783193 8 1003).length=5728 := by
  change (solutionPrefix 8783193 8 1002 ++ rowSolutions 8783193 8 1002).length=5728
  rw [List.length_append, n8783193_c8_prefix1002, n8783193_c8_row1002]

theorem n8783193_c8_row1003 : (rowSolutions 8783193 8 1003).length=0 := by decide +kernel
theorem n8783193_c8_prefix1004 : (solutionPrefix 8783193 8 1004).length=5728 := by
  change (solutionPrefix 8783193 8 1003 ++ rowSolutions 8783193 8 1003).length=5728
  rw [List.length_append, n8783193_c8_prefix1003, n8783193_c8_row1003]

theorem n8783193_c8_row1004 : (rowSolutions 8783193 8 1004).length=0 := by decide +kernel
theorem n8783193_c8_prefix1005 : (solutionPrefix 8783193 8 1005).length=5728 := by
  change (solutionPrefix 8783193 8 1004 ++ rowSolutions 8783193 8 1004).length=5728
  rw [List.length_append, n8783193_c8_prefix1004, n8783193_c8_row1004]

theorem n8783193_c8_row1005 : (rowSolutions 8783193 8 1005).length=16 := by decide +kernel
theorem n8783193_c8_prefix1006 : (solutionPrefix 8783193 8 1006).length=5744 := by
  change (solutionPrefix 8783193 8 1005 ++ rowSolutions 8783193 8 1005).length=5744
  rw [List.length_append, n8783193_c8_prefix1005, n8783193_c8_row1005]

theorem n8783193_c8_row1006 : (rowSolutions 8783193 8 1006).length=0 := by decide +kernel
theorem n8783193_c8_prefix1007 : (solutionPrefix 8783193 8 1007).length=5744 := by
  change (solutionPrefix 8783193 8 1006 ++ rowSolutions 8783193 8 1006).length=5744
  rw [List.length_append, n8783193_c8_prefix1006, n8783193_c8_row1006]

theorem n8783193_c8_row1007 : (rowSolutions 8783193 8 1007).length=16 := by decide +kernel
theorem n8783193_c8_prefix1008 : (solutionPrefix 8783193 8 1008).length=5760 := by
  change (solutionPrefix 8783193 8 1007 ++ rowSolutions 8783193 8 1007).length=5760
  rw [List.length_append, n8783193_c8_prefix1007, n8783193_c8_row1007]

theorem n8783193_c8_row1008 : (rowSolutions 8783193 8 1008).length=16 := by decide +kernel
theorem n8783193_c8_prefix1009 : (solutionPrefix 8783193 8 1009).length=5776 := by
  change (solutionPrefix 8783193 8 1008 ++ rowSolutions 8783193 8 1008).length=5776
  rw [List.length_append, n8783193_c8_prefix1008, n8783193_c8_row1008]

theorem n8783193_c8_row1009 : (rowSolutions 8783193 8 1009).length=0 := by decide +kernel
theorem n8783193_c8_prefix1010 : (solutionPrefix 8783193 8 1010).length=5776 := by
  change (solutionPrefix 8783193 8 1009 ++ rowSolutions 8783193 8 1009).length=5776
  rw [List.length_append, n8783193_c8_prefix1009, n8783193_c8_row1009]

theorem n8783193_c8_row1010 : (rowSolutions 8783193 8 1010).length=0 := by decide +kernel
theorem n8783193_c8_prefix1011 : (solutionPrefix 8783193 8 1011).length=5776 := by
  change (solutionPrefix 8783193 8 1010 ++ rowSolutions 8783193 8 1010).length=5776
  rw [List.length_append, n8783193_c8_prefix1010, n8783193_c8_row1010]

theorem n8783193_c8_row1011 : (rowSolutions 8783193 8 1011).length=32 := by decide +kernel
theorem n8783193_c8_prefix1012 : (solutionPrefix 8783193 8 1012).length=5808 := by
  change (solutionPrefix 8783193 8 1011 ++ rowSolutions 8783193 8 1011).length=5808
  rw [List.length_append, n8783193_c8_prefix1011, n8783193_c8_row1011]

theorem n8783193_c8_row1012 : (rowSolutions 8783193 8 1012).length=8 := by decide +kernel
theorem n8783193_c8_prefix1013 : (solutionPrefix 8783193 8 1013).length=5816 := by
  change (solutionPrefix 8783193 8 1012 ++ rowSolutions 8783193 8 1012).length=5816
  rw [List.length_append, n8783193_c8_prefix1012, n8783193_c8_row1012]

theorem n8783193_c8_row1013 : (rowSolutions 8783193 8 1013).length=0 := by decide +kernel
theorem n8783193_c8_prefix1014 : (solutionPrefix 8783193 8 1014).length=5816 := by
  change (solutionPrefix 8783193 8 1013 ++ rowSolutions 8783193 8 1013).length=5816
  rw [List.length_append, n8783193_c8_prefix1013, n8783193_c8_row1013]

theorem n8783193_c8_row1014 : (rowSolutions 8783193 8 1014).length=0 := by decide +kernel
theorem n8783193_c8_prefix1015 : (solutionPrefix 8783193 8 1015).length=5816 := by
  change (solutionPrefix 8783193 8 1014 ++ rowSolutions 8783193 8 1014).length=5816
  rw [List.length_append, n8783193_c8_prefix1014, n8783193_c8_row1014]

theorem n8783193_c8_row1015 : (rowSolutions 8783193 8 1015).length=0 := by decide +kernel
theorem n8783193_c8_prefix1016 : (solutionPrefix 8783193 8 1016).length=5816 := by
  change (solutionPrefix 8783193 8 1015 ++ rowSolutions 8783193 8 1015).length=5816
  rw [List.length_append, n8783193_c8_prefix1015, n8783193_c8_row1015]

theorem n8783193_c8_row1016 : (rowSolutions 8783193 8 1016).length=0 := by decide +kernel
theorem n8783193_c8_prefix1017 : (solutionPrefix 8783193 8 1017).length=5816 := by
  change (solutionPrefix 8783193 8 1016 ++ rowSolutions 8783193 8 1016).length=5816
  rw [List.length_append, n8783193_c8_prefix1016, n8783193_c8_row1016]

theorem n8783193_c8_row1017 : (rowSolutions 8783193 8 1017).length=16 := by decide +kernel
theorem n8783193_c8_prefix1018 : (solutionPrefix 8783193 8 1018).length=5832 := by
  change (solutionPrefix 8783193 8 1017 ++ rowSolutions 8783193 8 1017).length=5832
  rw [List.length_append, n8783193_c8_prefix1017, n8783193_c8_row1017]

theorem n8783193_c8_row1018 : (rowSolutions 8783193 8 1018).length=8 := by decide +kernel
theorem n8783193_c8_prefix1019 : (solutionPrefix 8783193 8 1019).length=5840 := by
  change (solutionPrefix 8783193 8 1018 ++ rowSolutions 8783193 8 1018).length=5840
  rw [List.length_append, n8783193_c8_prefix1018, n8783193_c8_row1018]

theorem n8783193_c8_row1019 : (rowSolutions 8783193 8 1019).length=0 := by decide +kernel
theorem n8783193_c8_prefix1020 : (solutionPrefix 8783193 8 1020).length=5840 := by
  change (solutionPrefix 8783193 8 1019 ++ rowSolutions 8783193 8 1019).length=5840
  rw [List.length_append, n8783193_c8_prefix1019, n8783193_c8_row1019]

theorem n8783193_c8_row1020 : (rowSolutions 8783193 8 1020).length=32 := by decide +kernel
theorem n8783193_c8_prefix1021 : (solutionPrefix 8783193 8 1021).length=5872 := by
  change (solutionPrefix 8783193 8 1020 ++ rowSolutions 8783193 8 1020).length=5872
  rw [List.length_append, n8783193_c8_prefix1020, n8783193_c8_row1020]

theorem n8783193_c8_row1021 : (rowSolutions 8783193 8 1021).length=0 := by decide +kernel
theorem n8783193_c8_prefix1022 : (solutionPrefix 8783193 8 1022).length=5872 := by
  change (solutionPrefix 8783193 8 1021 ++ rowSolutions 8783193 8 1021).length=5872
  rw [List.length_append, n8783193_c8_prefix1021, n8783193_c8_row1021]

theorem n8783193_c8_row1022 : (rowSolutions 8783193 8 1022).length=16 := by decide +kernel
theorem n8783193_c8_prefix1023 : (solutionPrefix 8783193 8 1023).length=5888 := by
  change (solutionPrefix 8783193 8 1022 ++ rowSolutions 8783193 8 1022).length=5888
  rw [List.length_append, n8783193_c8_prefix1022, n8783193_c8_row1022]

theorem n8783193_c8_row1023 : (rowSolutions 8783193 8 1023).length=16 := by decide +kernel
theorem n8783193_c8_prefix1024 : (solutionPrefix 8783193 8 1024).length=5904 := by
  change (solutionPrefix 8783193 8 1023 ++ rowSolutions 8783193 8 1023).length=5904
  rw [List.length_append, n8783193_c8_prefix1023, n8783193_c8_row1023]

theorem n8783193_c8_row1024 : (rowSolutions 8783193 8 1024).length=0 := by decide +kernel
theorem n8783193_c8_prefix1025 : (solutionPrefix 8783193 8 1025).length=5904 := by
  change (solutionPrefix 8783193 8 1024 ++ rowSolutions 8783193 8 1024).length=5904
  rw [List.length_append, n8783193_c8_prefix1024, n8783193_c8_row1024]

theorem n8783193_c8_row1025 : (rowSolutions 8783193 8 1025).length=8 := by decide +kernel
theorem n8783193_c8_prefix1026 : (solutionPrefix 8783193 8 1026).length=5912 := by
  change (solutionPrefix 8783193 8 1025 ++ rowSolutions 8783193 8 1025).length=5912
  rw [List.length_append, n8783193_c8_prefix1025, n8783193_c8_row1025]

theorem n8783193_c8_row1026 : (rowSolutions 8783193 8 1026).length=0 := by decide +kernel
theorem n8783193_c8_prefix1027 : (solutionPrefix 8783193 8 1027).length=5912 := by
  change (solutionPrefix 8783193 8 1026 ++ rowSolutions 8783193 8 1026).length=5912
  rw [List.length_append, n8783193_c8_prefix1026, n8783193_c8_row1026]

theorem n8783193_c8_row1027 : (rowSolutions 8783193 8 1027).length=0 := by decide +kernel
theorem n8783193_c8_prefix1028 : (solutionPrefix 8783193 8 1028).length=5912 := by
  change (solutionPrefix 8783193 8 1027 ++ rowSolutions 8783193 8 1027).length=5912
  rw [List.length_append, n8783193_c8_prefix1027, n8783193_c8_row1027]

theorem n8783193_c8_row1028 : (rowSolutions 8783193 8 1028).length=8 := by decide +kernel
theorem n8783193_c8_prefix1029 : (solutionPrefix 8783193 8 1029).length=5920 := by
  change (solutionPrefix 8783193 8 1028 ++ rowSolutions 8783193 8 1028).length=5920
  rw [List.length_append, n8783193_c8_prefix1028, n8783193_c8_row1028]

theorem n8783193_c8_row1029 : (rowSolutions 8783193 8 1029).length=0 := by decide +kernel
theorem n8783193_c8_prefix1030 : (solutionPrefix 8783193 8 1030).length=5920 := by
  change (solutionPrefix 8783193 8 1029 ++ rowSolutions 8783193 8 1029).length=5920
  rw [List.length_append, n8783193_c8_prefix1029, n8783193_c8_row1029]

theorem n8783193_c8_row1030 : (rowSolutions 8783193 8 1030).length=8 := by decide +kernel
theorem n8783193_c8_prefix1031 : (solutionPrefix 8783193 8 1031).length=5928 := by
  change (solutionPrefix 8783193 8 1030 ++ rowSolutions 8783193 8 1030).length=5928
  rw [List.length_append, n8783193_c8_prefix1030, n8783193_c8_row1030]

theorem n8783193_c8_row1031 : (rowSolutions 8783193 8 1031).length=0 := by decide +kernel
theorem n8783193_c8_prefix1032 : (solutionPrefix 8783193 8 1032).length=5928 := by
  change (solutionPrefix 8783193 8 1031 ++ rowSolutions 8783193 8 1031).length=5928
  rw [List.length_append, n8783193_c8_prefix1031, n8783193_c8_row1031]

theorem n8783193_c8_row1032 : (rowSolutions 8783193 8 1032).length=0 := by decide +kernel
theorem n8783193_c8_prefix1033 : (solutionPrefix 8783193 8 1033).length=5928 := by
  change (solutionPrefix 8783193 8 1032 ++ rowSolutions 8783193 8 1032).length=5928
  rw [List.length_append, n8783193_c8_prefix1032, n8783193_c8_row1032]

theorem n8783193_c8_row1033 : (rowSolutions 8783193 8 1033).length=0 := by decide +kernel
theorem n8783193_c8_prefix1034 : (solutionPrefix 8783193 8 1034).length=5928 := by
  change (solutionPrefix 8783193 8 1033 ++ rowSolutions 8783193 8 1033).length=5928
  rw [List.length_append, n8783193_c8_prefix1033, n8783193_c8_row1033]

theorem n8783193_c8_row1034 : (rowSolutions 8783193 8 1034).length=0 := by decide +kernel
theorem n8783193_c8_prefix1035 : (solutionPrefix 8783193 8 1035).length=5928 := by
  change (solutionPrefix 8783193 8 1034 ++ rowSolutions 8783193 8 1034).length=5928
  rw [List.length_append, n8783193_c8_prefix1034, n8783193_c8_row1034]

theorem n8783193_c8_row1035 : (rowSolutions 8783193 8 1035).length=32 := by decide +kernel
theorem n8783193_c8_prefix1036 : (solutionPrefix 8783193 8 1036).length=5960 := by
  change (solutionPrefix 8783193 8 1035 ++ rowSolutions 8783193 8 1035).length=5960
  rw [List.length_append, n8783193_c8_prefix1035, n8783193_c8_row1035]

theorem n8783193_c8_row1036 : (rowSolutions 8783193 8 1036).length=8 := by decide +kernel
theorem n8783193_c8_prefix1037 : (solutionPrefix 8783193 8 1037).length=5968 := by
  change (solutionPrefix 8783193 8 1036 ++ rowSolutions 8783193 8 1036).length=5968
  rw [List.length_append, n8783193_c8_prefix1036, n8783193_c8_row1036]

theorem n8783193_c8_row1037 : (rowSolutions 8783193 8 1037).length=8 := by decide +kernel
theorem n8783193_c8_prefix1038 : (solutionPrefix 8783193 8 1038).length=5976 := by
  change (solutionPrefix 8783193 8 1037 ++ rowSolutions 8783193 8 1037).length=5976
  rw [List.length_append, n8783193_c8_prefix1037, n8783193_c8_row1037]

theorem n8783193_c8_row1038 : (rowSolutions 8783193 8 1038).length=16 := by decide +kernel
theorem n8783193_c8_prefix1039 : (solutionPrefix 8783193 8 1039).length=5992 := by
  change (solutionPrefix 8783193 8 1038 ++ rowSolutions 8783193 8 1038).length=5992
  rw [List.length_append, n8783193_c8_prefix1038, n8783193_c8_row1038]

theorem n8783193_c8_row1039 : (rowSolutions 8783193 8 1039).length=8 := by decide +kernel
theorem n8783193_c8_prefix1040 : (solutionPrefix 8783193 8 1040).length=6000 := by
  change (solutionPrefix 8783193 8 1039 ++ rowSolutions 8783193 8 1039).length=6000
  rw [List.length_append, n8783193_c8_prefix1039, n8783193_c8_row1039]

theorem n8783193_c8_row1040 : (rowSolutions 8783193 8 1040).length=16 := by decide +kernel
theorem n8783193_c8_prefix1041 : (solutionPrefix 8783193 8 1041).length=6016 := by
  change (solutionPrefix 8783193 8 1040 ++ rowSolutions 8783193 8 1040).length=6016
  rw [List.length_append, n8783193_c8_prefix1040, n8783193_c8_row1040]

theorem n8783193_c8_row1041 : (rowSolutions 8783193 8 1041).length=0 := by decide +kernel
theorem n8783193_c8_prefix1042 : (solutionPrefix 8783193 8 1042).length=6016 := by
  change (solutionPrefix 8783193 8 1041 ++ rowSolutions 8783193 8 1041).length=6016
  rw [List.length_append, n8783193_c8_prefix1041, n8783193_c8_row1041]

theorem n8783193_c8_row1042 : (rowSolutions 8783193 8 1042).length=8 := by decide +kernel
theorem n8783193_c8_prefix1043 : (solutionPrefix 8783193 8 1043).length=6024 := by
  change (solutionPrefix 8783193 8 1042 ++ rowSolutions 8783193 8 1042).length=6024
  rw [List.length_append, n8783193_c8_prefix1042, n8783193_c8_row1042]

theorem n8783193_c8_row1043 : (rowSolutions 8783193 8 1043).length=0 := by decide +kernel
theorem n8783193_c8_prefix1044 : (solutionPrefix 8783193 8 1044).length=6024 := by
  change (solutionPrefix 8783193 8 1043 ++ rowSolutions 8783193 8 1043).length=6024
  rw [List.length_append, n8783193_c8_prefix1043, n8783193_c8_row1043]

theorem n8783193_c8_row1044 : (rowSolutions 8783193 8 1044).length=0 := by decide +kernel
theorem n8783193_c8_prefix1045 : (solutionPrefix 8783193 8 1045).length=6024 := by
  change (solutionPrefix 8783193 8 1044 ++ rowSolutions 8783193 8 1044).length=6024
  rw [List.length_append, n8783193_c8_prefix1044, n8783193_c8_row1044]

theorem n8783193_c8_row1045 : (rowSolutions 8783193 8 1045).length=8 := by decide +kernel
theorem n8783193_c8_prefix1046 : (solutionPrefix 8783193 8 1046).length=6032 := by
  change (solutionPrefix 8783193 8 1045 ++ rowSolutions 8783193 8 1045).length=6032
  rw [List.length_append, n8783193_c8_prefix1045, n8783193_c8_row1045]

theorem n8783193_c8_row1046 : (rowSolutions 8783193 8 1046).length=0 := by decide +kernel
theorem n8783193_c8_prefix1047 : (solutionPrefix 8783193 8 1047).length=6032 := by
  change (solutionPrefix 8783193 8 1046 ++ rowSolutions 8783193 8 1046).length=6032
  rw [List.length_append, n8783193_c8_prefix1046, n8783193_c8_row1046]

theorem n8783193_c8_row1047 : (rowSolutions 8783193 8 1047).length=16 := by decide +kernel
theorem n8783193_c8_prefix1048 : (solutionPrefix 8783193 8 1048).length=6048 := by
  change (solutionPrefix 8783193 8 1047 ++ rowSolutions 8783193 8 1047).length=6048
  rw [List.length_append, n8783193_c8_prefix1047, n8783193_c8_row1047]

theorem count8783193_8 : (solutionList 8783193 8).length=6048 := by
  change (solutionPrefix 8783193 8 1048).length=6048
  exact n8783193_c8_prefix1048

#print axioms count8783193_8

end CongruentTunnell135
