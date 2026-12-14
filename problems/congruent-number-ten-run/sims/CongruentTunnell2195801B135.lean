import CongruentTunnellDefinitions135

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace CongruentTunnell135

theorem n2195801_c32_prefix0 : (solutionPrefix 2195801 32 0).length=0 := rfl

theorem n2195801_c32_row0 : (rowSolutions 2195801 32 0).length=4 := by decide +kernel
theorem n2195801_c32_prefix1 : (solutionPrefix 2195801 32 1).length=4 :=
  prefix_length_next 2195801 32 0 0 4 n2195801_c32_prefix0 n2195801_c32_row0

#print axioms n2195801_c32_prefix1

theorem n2195801_c32_row1 : (rowSolutions 2195801 32 1).length=16 := by decide +kernel
theorem n2195801_c32_prefix2 : (solutionPrefix 2195801 32 2).length=20 :=
  prefix_length_next 2195801 32 1 4 16 n2195801_c32_prefix1 n2195801_c32_row1

theorem n2195801_c32_row2 : (rowSolutions 2195801 32 2).length=32 := by decide +kernel
theorem n2195801_c32_prefix3 : (solutionPrefix 2195801 32 3).length=52 :=
  prefix_length_next 2195801 32 2 20 32 n2195801_c32_prefix2 n2195801_c32_row2

theorem n2195801_c32_row3 : (rowSolutions 2195801 32 3).length=0 := by decide +kernel
theorem n2195801_c32_prefix4 : (solutionPrefix 2195801 32 4).length=52 :=
  prefix_length_next 2195801 32 3 52 0 n2195801_c32_prefix3 n2195801_c32_row3

theorem n2195801_c32_row4 : (rowSolutions 2195801 32 4).length=32 := by decide +kernel
theorem n2195801_c32_prefix5 : (solutionPrefix 2195801 32 5).length=84 :=
  prefix_length_next 2195801 32 4 52 32 n2195801_c32_prefix4 n2195801_c32_row4

theorem n2195801_c32_row5 : (rowSolutions 2195801 32 5).length=24 := by decide +kernel
theorem n2195801_c32_prefix6 : (solutionPrefix 2195801 32 6).length=108 :=
  prefix_length_next 2195801 32 5 84 24 n2195801_c32_prefix5 n2195801_c32_row5

theorem n2195801_c32_row6 : (rowSolutions 2195801 32 6).length=16 := by decide +kernel
theorem n2195801_c32_prefix7 : (solutionPrefix 2195801 32 7).length=124 :=
  prefix_length_next 2195801 32 6 108 16 n2195801_c32_prefix6 n2195801_c32_row6

theorem n2195801_c32_row7 : (rowSolutions 2195801 32 7).length=0 := by decide +kernel
theorem n2195801_c32_prefix8 : (solutionPrefix 2195801 32 8).length=124 :=
  prefix_length_next 2195801 32 7 124 0 n2195801_c32_prefix7 n2195801_c32_row7

theorem n2195801_c32_row8 : (rowSolutions 2195801 32 8).length=16 := by decide +kernel
theorem n2195801_c32_prefix9 : (solutionPrefix 2195801 32 9).length=140 :=
  prefix_length_next 2195801 32 8 124 16 n2195801_c32_prefix8 n2195801_c32_row8

theorem n2195801_c32_row9 : (rowSolutions 2195801 32 9).length=8 := by decide +kernel
theorem n2195801_c32_prefix10 : (solutionPrefix 2195801 32 10).length=148 :=
  prefix_length_next 2195801 32 9 140 8 n2195801_c32_prefix9 n2195801_c32_row9

theorem n2195801_c32_row10 : (rowSolutions 2195801 32 10).length=16 := by decide +kernel
theorem n2195801_c32_prefix11 : (solutionPrefix 2195801 32 11).length=164 :=
  prefix_length_next 2195801 32 10 148 16 n2195801_c32_prefix10 n2195801_c32_row10

theorem n2195801_c32_row11 : (rowSolutions 2195801 32 11).length=32 := by decide +kernel
theorem n2195801_c32_prefix12 : (solutionPrefix 2195801 32 12).length=196 :=
  prefix_length_next 2195801 32 11 164 32 n2195801_c32_prefix11 n2195801_c32_row11

theorem n2195801_c32_row12 : (rowSolutions 2195801 32 12).length=8 := by decide +kernel
theorem n2195801_c32_prefix13 : (solutionPrefix 2195801 32 13).length=204 :=
  prefix_length_next 2195801 32 12 196 8 n2195801_c32_prefix12 n2195801_c32_row12

theorem n2195801_c32_row13 : (rowSolutions 2195801 32 13).length=0 := by decide +kernel
theorem n2195801_c32_prefix14 : (solutionPrefix 2195801 32 14).length=204 :=
  prefix_length_next 2195801 32 13 204 0 n2195801_c32_prefix13 n2195801_c32_row13

theorem n2195801_c32_row14 : (rowSolutions 2195801 32 14).length=0 := by decide +kernel
theorem n2195801_c32_prefix15 : (solutionPrefix 2195801 32 15).length=204 :=
  prefix_length_next 2195801 32 14 204 0 n2195801_c32_prefix14 n2195801_c32_row14

theorem n2195801_c32_row15 : (rowSolutions 2195801 32 15).length=0 := by decide +kernel
theorem n2195801_c32_prefix16 : (solutionPrefix 2195801 32 16).length=204 :=
  prefix_length_next 2195801 32 15 204 0 n2195801_c32_prefix15 n2195801_c32_row15

#print axioms n2195801_c32_prefix16

theorem n2195801_c32_row16 : (rowSolutions 2195801 32 16).length=16 := by decide +kernel
theorem n2195801_c32_prefix17 : (solutionPrefix 2195801 32 17).length=220 :=
  prefix_length_next 2195801 32 16 204 16 n2195801_c32_prefix16 n2195801_c32_row16

theorem n2195801_c32_row17 : (rowSolutions 2195801 32 17).length=16 := by decide +kernel
theorem n2195801_c32_prefix18 : (solutionPrefix 2195801 32 18).length=236 :=
  prefix_length_next 2195801 32 17 220 16 n2195801_c32_prefix17 n2195801_c32_row17

theorem n2195801_c32_row18 : (rowSolutions 2195801 32 18).length=8 := by decide +kernel
theorem n2195801_c32_prefix19 : (solutionPrefix 2195801 32 19).length=244 :=
  prefix_length_next 2195801 32 18 236 8 n2195801_c32_prefix18 n2195801_c32_row18

theorem n2195801_c32_row19 : (rowSolutions 2195801 32 19).length=0 := by decide +kernel
theorem n2195801_c32_prefix20 : (solutionPrefix 2195801 32 20).length=244 :=
  prefix_length_next 2195801 32 19 244 0 n2195801_c32_prefix19 n2195801_c32_row19

theorem n2195801_c32_row20 : (rowSolutions 2195801 32 20).length=16 := by decide +kernel
theorem n2195801_c32_prefix21 : (solutionPrefix 2195801 32 21).length=260 :=
  prefix_length_next 2195801 32 20 244 16 n2195801_c32_prefix20 n2195801_c32_row20

theorem n2195801_c32_row21 : (rowSolutions 2195801 32 21).length=8 := by decide +kernel
theorem n2195801_c32_prefix22 : (solutionPrefix 2195801 32 22).length=268 :=
  prefix_length_next 2195801 32 21 260 8 n2195801_c32_prefix21 n2195801_c32_row21

theorem n2195801_c32_row22 : (rowSolutions 2195801 32 22).length=24 := by decide +kernel
theorem n2195801_c32_prefix23 : (solutionPrefix 2195801 32 23).length=292 :=
  prefix_length_next 2195801 32 22 268 24 n2195801_c32_prefix22 n2195801_c32_row22

theorem n2195801_c32_row23 : (rowSolutions 2195801 32 23).length=0 := by decide +kernel
theorem n2195801_c32_prefix24 : (solutionPrefix 2195801 32 24).length=292 :=
  prefix_length_next 2195801 32 23 292 0 n2195801_c32_prefix23 n2195801_c32_row23

theorem n2195801_c32_row24 : (rowSolutions 2195801 32 24).length=0 := by decide +kernel
theorem n2195801_c32_prefix25 : (solutionPrefix 2195801 32 25).length=292 :=
  prefix_length_next 2195801 32 24 292 0 n2195801_c32_prefix24 n2195801_c32_row24

theorem n2195801_c32_row25 : (rowSolutions 2195801 32 25).length=0 := by decide +kernel
theorem n2195801_c32_prefix26 : (solutionPrefix 2195801 32 26).length=292 :=
  prefix_length_next 2195801 32 25 292 0 n2195801_c32_prefix25 n2195801_c32_row25

theorem n2195801_c32_row26 : (rowSolutions 2195801 32 26).length=16 := by decide +kernel
theorem n2195801_c32_prefix27 : (solutionPrefix 2195801 32 27).length=308 :=
  prefix_length_next 2195801 32 26 292 16 n2195801_c32_prefix26 n2195801_c32_row26

theorem n2195801_c32_row27 : (rowSolutions 2195801 32 27).length=8 := by decide +kernel
theorem n2195801_c32_prefix28 : (solutionPrefix 2195801 32 28).length=316 :=
  prefix_length_next 2195801 32 27 308 8 n2195801_c32_prefix27 n2195801_c32_row27

theorem n2195801_c32_row28 : (rowSolutions 2195801 32 28).length=0 := by decide +kernel
theorem n2195801_c32_prefix29 : (solutionPrefix 2195801 32 29).length=316 :=
  prefix_length_next 2195801 32 28 316 0 n2195801_c32_prefix28 n2195801_c32_row28

theorem n2195801_c32_row29 : (rowSolutions 2195801 32 29).length=16 := by decide +kernel
theorem n2195801_c32_prefix30 : (solutionPrefix 2195801 32 30).length=332 :=
  prefix_length_next 2195801 32 29 316 16 n2195801_c32_prefix29 n2195801_c32_row29

theorem n2195801_c32_row30 : (rowSolutions 2195801 32 30).length=0 := by decide +kernel
theorem n2195801_c32_prefix31 : (solutionPrefix 2195801 32 31).length=332 :=
  prefix_length_next 2195801 32 30 332 0 n2195801_c32_prefix30 n2195801_c32_row30

theorem n2195801_c32_row31 : (rowSolutions 2195801 32 31).length=40 := by decide +kernel
theorem n2195801_c32_prefix32 : (solutionPrefix 2195801 32 32).length=372 :=
  prefix_length_next 2195801 32 31 332 40 n2195801_c32_prefix31 n2195801_c32_row31

#print axioms n2195801_c32_prefix32

theorem n2195801_c32_row32 : (rowSolutions 2195801 32 32).length=0 := by decide +kernel
theorem n2195801_c32_prefix33 : (solutionPrefix 2195801 32 33).length=372 :=
  prefix_length_next 2195801 32 32 372 0 n2195801_c32_prefix32 n2195801_c32_row32

theorem n2195801_c32_row33 : (rowSolutions 2195801 32 33).length=8 := by decide +kernel
theorem n2195801_c32_prefix34 : (solutionPrefix 2195801 32 34).length=380 :=
  prefix_length_next 2195801 32 33 372 8 n2195801_c32_prefix33 n2195801_c32_row33

theorem n2195801_c32_row34 : (rowSolutions 2195801 32 34).length=0 := by decide +kernel
theorem n2195801_c32_prefix35 : (solutionPrefix 2195801 32 35).length=380 :=
  prefix_length_next 2195801 32 34 380 0 n2195801_c32_prefix34 n2195801_c32_row34

theorem n2195801_c32_row35 : (rowSolutions 2195801 32 35).length=32 := by decide +kernel
theorem n2195801_c32_prefix36 : (solutionPrefix 2195801 32 36).length=412 :=
  prefix_length_next 2195801 32 35 380 32 n2195801_c32_prefix35 n2195801_c32_row35

theorem n2195801_c32_row36 : (rowSolutions 2195801 32 36).length=8 := by decide +kernel
theorem n2195801_c32_prefix37 : (solutionPrefix 2195801 32 37).length=420 :=
  prefix_length_next 2195801 32 36 412 8 n2195801_c32_prefix36 n2195801_c32_row36

theorem n2195801_c32_row37 : (rowSolutions 2195801 32 37).length=16 := by decide +kernel
theorem n2195801_c32_prefix38 : (solutionPrefix 2195801 32 38).length=436 :=
  prefix_length_next 2195801 32 37 420 16 n2195801_c32_prefix37 n2195801_c32_row37

theorem n2195801_c32_row38 : (rowSolutions 2195801 32 38).length=16 := by decide +kernel
theorem n2195801_c32_prefix39 : (solutionPrefix 2195801 32 39).length=452 :=
  prefix_length_next 2195801 32 38 436 16 n2195801_c32_prefix38 n2195801_c32_row38

theorem n2195801_c32_row39 : (rowSolutions 2195801 32 39).length=16 := by decide +kernel
theorem n2195801_c32_prefix40 : (solutionPrefix 2195801 32 40).length=468 :=
  prefix_length_next 2195801 32 39 452 16 n2195801_c32_prefix39 n2195801_c32_row39

theorem n2195801_c32_row40 : (rowSolutions 2195801 32 40).length=96 := by decide +kernel
theorem n2195801_c32_prefix41 : (solutionPrefix 2195801 32 41).length=564 :=
  prefix_length_next 2195801 32 40 468 96 n2195801_c32_prefix40 n2195801_c32_row40

theorem n2195801_c32_row41 : (rowSolutions 2195801 32 41).length=24 := by decide +kernel
theorem n2195801_c32_prefix42 : (solutionPrefix 2195801 32 42).length=588 :=
  prefix_length_next 2195801 32 41 564 24 n2195801_c32_prefix41 n2195801_c32_row41

theorem n2195801_c32_row42 : (rowSolutions 2195801 32 42).length=8 := by decide +kernel
theorem n2195801_c32_prefix43 : (solutionPrefix 2195801 32 43).length=596 :=
  prefix_length_next 2195801 32 42 588 8 n2195801_c32_prefix42 n2195801_c32_row42

theorem n2195801_c32_row43 : (rowSolutions 2195801 32 43).length=0 := by decide +kernel
theorem n2195801_c32_prefix44 : (solutionPrefix 2195801 32 44).length=596 :=
  prefix_length_next 2195801 32 43 596 0 n2195801_c32_prefix43 n2195801_c32_row43

theorem n2195801_c32_row44 : (rowSolutions 2195801 32 44).length=0 := by decide +kernel
theorem n2195801_c32_prefix45 : (solutionPrefix 2195801 32 45).length=596 :=
  prefix_length_next 2195801 32 44 596 0 n2195801_c32_prefix44 n2195801_c32_row44

theorem n2195801_c32_row45 : (rowSolutions 2195801 32 45).length=16 := by decide +kernel
theorem n2195801_c32_prefix46 : (solutionPrefix 2195801 32 46).length=612 :=
  prefix_length_next 2195801 32 45 596 16 n2195801_c32_prefix45 n2195801_c32_row45

theorem n2195801_c32_row46 : (rowSolutions 2195801 32 46).length=0 := by decide +kernel
theorem n2195801_c32_prefix47 : (solutionPrefix 2195801 32 47).length=612 :=
  prefix_length_next 2195801 32 46 612 0 n2195801_c32_prefix46 n2195801_c32_row46

theorem n2195801_c32_row47 : (rowSolutions 2195801 32 47).length=16 := by decide +kernel
theorem n2195801_c32_prefix48 : (solutionPrefix 2195801 32 48).length=628 :=
  prefix_length_next 2195801 32 47 612 16 n2195801_c32_prefix47 n2195801_c32_row47

theorem n2195801_c32_row48 : (rowSolutions 2195801 32 48).length=8 := by decide +kernel
theorem n2195801_c32_prefix49 : (solutionPrefix 2195801 32 49).length=636 :=
  prefix_length_next 2195801 32 48 628 8 n2195801_c32_prefix48 n2195801_c32_row48

theorem n2195801_c32_row49 : (rowSolutions 2195801 32 49).length=24 := by decide +kernel
theorem n2195801_c32_prefix50 : (solutionPrefix 2195801 32 50).length=660 :=
  prefix_length_next 2195801 32 49 636 24 n2195801_c32_prefix49 n2195801_c32_row49

theorem n2195801_c32_row50 : (rowSolutions 2195801 32 50).length=48 := by decide +kernel
theorem n2195801_c32_prefix51 : (solutionPrefix 2195801 32 51).length=708 :=
  prefix_length_next 2195801 32 50 660 48 n2195801_c32_prefix50 n2195801_c32_row50

theorem n2195801_c32_row51 : (rowSolutions 2195801 32 51).length=8 := by decide +kernel
theorem n2195801_c32_prefix52 : (solutionPrefix 2195801 32 52).length=716 :=
  prefix_length_next 2195801 32 51 708 8 n2195801_c32_prefix51 n2195801_c32_row51

theorem n2195801_c32_row52 : (rowSolutions 2195801 32 52).length=32 := by decide +kernel
theorem n2195801_c32_prefix53 : (solutionPrefix 2195801 32 53).length=748 :=
  prefix_length_next 2195801 32 52 716 32 n2195801_c32_prefix52 n2195801_c32_row52

theorem n2195801_c32_row53 : (rowSolutions 2195801 32 53).length=32 := by decide +kernel
theorem n2195801_c32_prefix54 : (solutionPrefix 2195801 32 54).length=780 :=
  prefix_length_next 2195801 32 53 748 32 n2195801_c32_prefix53 n2195801_c32_row53

theorem n2195801_c32_row54 : (rowSolutions 2195801 32 54).length=8 := by decide +kernel
theorem n2195801_c32_prefix55 : (solutionPrefix 2195801 32 55).length=788 :=
  prefix_length_next 2195801 32 54 780 8 n2195801_c32_prefix54 n2195801_c32_row54

theorem n2195801_c32_row55 : (rowSolutions 2195801 32 55).length=32 := by decide +kernel
theorem n2195801_c32_prefix56 : (solutionPrefix 2195801 32 56).length=820 :=
  prefix_length_next 2195801 32 55 788 32 n2195801_c32_prefix55 n2195801_c32_row55

theorem n2195801_c32_row56 : (rowSolutions 2195801 32 56).length=16 := by decide +kernel
theorem n2195801_c32_prefix57 : (solutionPrefix 2195801 32 57).length=836 :=
  prefix_length_next 2195801 32 56 820 16 n2195801_c32_prefix56 n2195801_c32_row56

theorem n2195801_c32_row57 : (rowSolutions 2195801 32 57).length=16 := by decide +kernel
theorem n2195801_c32_prefix58 : (solutionPrefix 2195801 32 58).length=852 :=
  prefix_length_next 2195801 32 57 836 16 n2195801_c32_prefix57 n2195801_c32_row57

theorem n2195801_c32_row58 : (rowSolutions 2195801 32 58).length=32 := by decide +kernel
theorem n2195801_c32_prefix59 : (solutionPrefix 2195801 32 59).length=884 :=
  prefix_length_next 2195801 32 58 852 32 n2195801_c32_prefix58 n2195801_c32_row58

theorem n2195801_c32_row59 : (rowSolutions 2195801 32 59).length=24 := by decide +kernel
theorem n2195801_c32_prefix60 : (solutionPrefix 2195801 32 60).length=908 :=
  prefix_length_next 2195801 32 59 884 24 n2195801_c32_prefix59 n2195801_c32_row59

theorem n2195801_c32_row60 : (rowSolutions 2195801 32 60).length=16 := by decide +kernel
theorem n2195801_c32_prefix61 : (solutionPrefix 2195801 32 61).length=924 :=
  prefix_length_next 2195801 32 60 908 16 n2195801_c32_prefix60 n2195801_c32_row60

theorem n2195801_c32_row61 : (rowSolutions 2195801 32 61).length=32 := by decide +kernel
theorem n2195801_c32_prefix62 : (solutionPrefix 2195801 32 62).length=956 :=
  prefix_length_next 2195801 32 61 924 32 n2195801_c32_prefix61 n2195801_c32_row61

theorem n2195801_c32_row62 : (rowSolutions 2195801 32 62).length=64 := by decide +kernel
theorem n2195801_c32_prefix63 : (solutionPrefix 2195801 32 63).length=1020 :=
  prefix_length_next 2195801 32 62 956 64 n2195801_c32_prefix62 n2195801_c32_row62

theorem n2195801_c32_row63 : (rowSolutions 2195801 32 63).length=0 := by decide +kernel
theorem n2195801_c32_prefix64 : (solutionPrefix 2195801 32 64).length=1020 :=
  prefix_length_next 2195801 32 63 1020 0 n2195801_c32_prefix63 n2195801_c32_row63

#print axioms n2195801_c32_prefix64

theorem n2195801_c32_row64 : (rowSolutions 2195801 32 64).length=0 := by decide +kernel
theorem n2195801_c32_prefix65 : (solutionPrefix 2195801 32 65).length=1020 :=
  prefix_length_next 2195801 32 64 1020 0 n2195801_c32_prefix64 n2195801_c32_row64

theorem n2195801_c32_row65 : (rowSolutions 2195801 32 65).length=0 := by decide +kernel
theorem n2195801_c32_prefix66 : (solutionPrefix 2195801 32 66).length=1020 :=
  prefix_length_next 2195801 32 65 1020 0 n2195801_c32_prefix65 n2195801_c32_row65

theorem n2195801_c32_row66 : (rowSolutions 2195801 32 66).length=8 := by decide +kernel
theorem n2195801_c32_prefix67 : (solutionPrefix 2195801 32 67).length=1028 :=
  prefix_length_next 2195801 32 66 1020 8 n2195801_c32_prefix66 n2195801_c32_row66

theorem n2195801_c32_row67 : (rowSolutions 2195801 32 67).length=48 := by decide +kernel
theorem n2195801_c32_prefix68 : (solutionPrefix 2195801 32 68).length=1076 :=
  prefix_length_next 2195801 32 67 1028 48 n2195801_c32_prefix67 n2195801_c32_row67

theorem n2195801_c32_row68 : (rowSolutions 2195801 32 68).length=24 := by decide +kernel
theorem n2195801_c32_prefix69 : (solutionPrefix 2195801 32 69).length=1100 :=
  prefix_length_next 2195801 32 68 1076 24 n2195801_c32_prefix68 n2195801_c32_row68

theorem n2195801_c32_row69 : (rowSolutions 2195801 32 69).length=8 := by decide +kernel
theorem n2195801_c32_prefix70 : (solutionPrefix 2195801 32 70).length=1108 :=
  prefix_length_next 2195801 32 69 1100 8 n2195801_c32_prefix69 n2195801_c32_row69

theorem n2195801_c32_row70 : (rowSolutions 2195801 32 70).length=0 := by decide +kernel
theorem n2195801_c32_prefix71 : (solutionPrefix 2195801 32 71).length=1108 :=
  prefix_length_next 2195801 32 70 1108 0 n2195801_c32_prefix70 n2195801_c32_row70

theorem n2195801_c32_row71 : (rowSolutions 2195801 32 71).length=16 := by decide +kernel
theorem n2195801_c32_prefix72 : (solutionPrefix 2195801 32 72).length=1124 :=
  prefix_length_next 2195801 32 71 1108 16 n2195801_c32_prefix71 n2195801_c32_row71

theorem n2195801_c32_row72 : (rowSolutions 2195801 32 72).length=0 := by decide +kernel
theorem n2195801_c32_prefix73 : (solutionPrefix 2195801 32 73).length=1124 :=
  prefix_length_next 2195801 32 72 1124 0 n2195801_c32_prefix72 n2195801_c32_row72

theorem n2195801_c32_row73 : (rowSolutions 2195801 32 73).length=0 := by decide +kernel
theorem n2195801_c32_prefix74 : (solutionPrefix 2195801 32 74).length=1124 :=
  prefix_length_next 2195801 32 73 1124 0 n2195801_c32_prefix73 n2195801_c32_row73

theorem n2195801_c32_row74 : (rowSolutions 2195801 32 74).length=32 := by decide +kernel
theorem n2195801_c32_prefix75 : (solutionPrefix 2195801 32 75).length=1156 :=
  prefix_length_next 2195801 32 74 1124 32 n2195801_c32_prefix74 n2195801_c32_row74

theorem n2195801_c32_row75 : (rowSolutions 2195801 32 75).length=8 := by decide +kernel
theorem n2195801_c32_prefix76 : (solutionPrefix 2195801 32 76).length=1164 :=
  prefix_length_next 2195801 32 75 1156 8 n2195801_c32_prefix75 n2195801_c32_row75

theorem n2195801_c32_row76 : (rowSolutions 2195801 32 76).length=24 := by decide +kernel
theorem n2195801_c32_prefix77 : (solutionPrefix 2195801 32 77).length=1188 :=
  prefix_length_next 2195801 32 76 1164 24 n2195801_c32_prefix76 n2195801_c32_row76

theorem n2195801_c32_row77 : (rowSolutions 2195801 32 77).length=0 := by decide +kernel
theorem n2195801_c32_prefix78 : (solutionPrefix 2195801 32 78).length=1188 :=
  prefix_length_next 2195801 32 77 1188 0 n2195801_c32_prefix77 n2195801_c32_row77

theorem n2195801_c32_row78 : (rowSolutions 2195801 32 78).length=0 := by decide +kernel
theorem n2195801_c32_prefix79 : (solutionPrefix 2195801 32 79).length=1188 :=
  prefix_length_next 2195801 32 78 1188 0 n2195801_c32_prefix78 n2195801_c32_row78

theorem n2195801_c32_row79 : (rowSolutions 2195801 32 79).length=32 := by decide +kernel
theorem n2195801_c32_prefix80 : (solutionPrefix 2195801 32 80).length=1220 :=
  prefix_length_next 2195801 32 79 1188 32 n2195801_c32_prefix79 n2195801_c32_row79

theorem n2195801_c32_row80 : (rowSolutions 2195801 32 80).length=32 := by decide +kernel
theorem n2195801_c32_prefix81 : (solutionPrefix 2195801 32 81).length=1252 :=
  prefix_length_next 2195801 32 80 1220 32 n2195801_c32_prefix80 n2195801_c32_row80

theorem n2195801_c32_row81 : (rowSolutions 2195801 32 81).length=8 := by decide +kernel
theorem n2195801_c32_prefix82 : (solutionPrefix 2195801 32 82).length=1260 :=
  prefix_length_next 2195801 32 81 1252 8 n2195801_c32_prefix81 n2195801_c32_row81

theorem n2195801_c32_row82 : (rowSolutions 2195801 32 82).length=0 := by decide +kernel
theorem n2195801_c32_prefix83 : (solutionPrefix 2195801 32 83).length=1260 :=
  prefix_length_next 2195801 32 82 1260 0 n2195801_c32_prefix82 n2195801_c32_row82

theorem n2195801_c32_row83 : (rowSolutions 2195801 32 83).length=32 := by decide +kernel
theorem n2195801_c32_prefix84 : (solutionPrefix 2195801 32 84).length=1292 :=
  prefix_length_next 2195801 32 83 1260 32 n2195801_c32_prefix83 n2195801_c32_row83

theorem n2195801_c32_row84 : (rowSolutions 2195801 32 84).length=16 := by decide +kernel
theorem n2195801_c32_prefix85 : (solutionPrefix 2195801 32 85).length=1308 :=
  prefix_length_next 2195801 32 84 1292 16 n2195801_c32_prefix84 n2195801_c32_row84

theorem n2195801_c32_row85 : (rowSolutions 2195801 32 85).length=32 := by decide +kernel
theorem n2195801_c32_prefix86 : (solutionPrefix 2195801 32 86).length=1340 :=
  prefix_length_next 2195801 32 85 1308 32 n2195801_c32_prefix85 n2195801_c32_row85

theorem n2195801_c32_row86 : (rowSolutions 2195801 32 86).length=24 := by decide +kernel
theorem n2195801_c32_prefix87 : (solutionPrefix 2195801 32 87).length=1364 :=
  prefix_length_next 2195801 32 86 1340 24 n2195801_c32_prefix86 n2195801_c32_row86

theorem n2195801_c32_row87 : (rowSolutions 2195801 32 87).length=8 := by decide +kernel
theorem n2195801_c32_prefix88 : (solutionPrefix 2195801 32 88).length=1372 :=
  prefix_length_next 2195801 32 87 1364 8 n2195801_c32_prefix87 n2195801_c32_row87

theorem n2195801_c32_row88 : (rowSolutions 2195801 32 88).length=32 := by decide +kernel
theorem n2195801_c32_prefix89 : (solutionPrefix 2195801 32 89).length=1404 :=
  prefix_length_next 2195801 32 88 1372 32 n2195801_c32_prefix88 n2195801_c32_row88

theorem n2195801_c32_row89 : (rowSolutions 2195801 32 89).length=32 := by decide +kernel
theorem n2195801_c32_prefix90 : (solutionPrefix 2195801 32 90).length=1436 :=
  prefix_length_next 2195801 32 89 1404 32 n2195801_c32_prefix89 n2195801_c32_row89

theorem n2195801_c32_row90 : (rowSolutions 2195801 32 90).length=0 := by decide +kernel
theorem n2195801_c32_prefix91 : (solutionPrefix 2195801 32 91).length=1436 :=
  prefix_length_next 2195801 32 90 1436 0 n2195801_c32_prefix90 n2195801_c32_row90

theorem n2195801_c32_row91 : (rowSolutions 2195801 32 91).length=64 := by decide +kernel
theorem n2195801_c32_prefix92 : (solutionPrefix 2195801 32 92).length=1500 :=
  prefix_length_next 2195801 32 91 1436 64 n2195801_c32_prefix91 n2195801_c32_row91

theorem n2195801_c32_row92 : (rowSolutions 2195801 32 92).length=32 := by decide +kernel
theorem n2195801_c32_prefix93 : (solutionPrefix 2195801 32 93).length=1532 :=
  prefix_length_next 2195801 32 92 1500 32 n2195801_c32_prefix92 n2195801_c32_row92

theorem n2195801_c32_row93 : (rowSolutions 2195801 32 93).length=0 := by decide +kernel
theorem n2195801_c32_prefix94 : (solutionPrefix 2195801 32 94).length=1532 :=
  prefix_length_next 2195801 32 93 1532 0 n2195801_c32_prefix93 n2195801_c32_row93

theorem n2195801_c32_row94 : (rowSolutions 2195801 32 94).length=24 := by decide +kernel
theorem n2195801_c32_prefix95 : (solutionPrefix 2195801 32 95).length=1556 :=
  prefix_length_next 2195801 32 94 1532 24 n2195801_c32_prefix94 n2195801_c32_row94

theorem n2195801_c32_row95 : (rowSolutions 2195801 32 95).length=24 := by decide +kernel
theorem n2195801_c32_prefix96 : (solutionPrefix 2195801 32 96).length=1580 :=
  prefix_length_next 2195801 32 95 1556 24 n2195801_c32_prefix95 n2195801_c32_row95

theorem n2195801_c32_row96 : (rowSolutions 2195801 32 96).length=0 := by decide +kernel
theorem n2195801_c32_prefix97 : (solutionPrefix 2195801 32 97).length=1580 :=
  prefix_length_next 2195801 32 96 1580 0 n2195801_c32_prefix96 n2195801_c32_row96

theorem n2195801_c32_row97 : (rowSolutions 2195801 32 97).length=0 := by decide +kernel
theorem n2195801_c32_prefix98 : (solutionPrefix 2195801 32 98).length=1580 :=
  prefix_length_next 2195801 32 97 1580 0 n2195801_c32_prefix97 n2195801_c32_row97

theorem n2195801_c32_row98 : (rowSolutions 2195801 32 98).length=16 := by decide +kernel
theorem n2195801_c32_prefix99 : (solutionPrefix 2195801 32 99).length=1596 :=
  prefix_length_next 2195801 32 98 1580 16 n2195801_c32_prefix98 n2195801_c32_row98

theorem n2195801_c32_row99 : (rowSolutions 2195801 32 99).length=8 := by decide +kernel
theorem n2195801_c32_prefix100 : (solutionPrefix 2195801 32 100).length=1604 :=
  prefix_length_next 2195801 32 99 1596 8 n2195801_c32_prefix99 n2195801_c32_row99

theorem n2195801_c32_row100 : (rowSolutions 2195801 32 100).length=16 := by decide +kernel
theorem n2195801_c32_prefix101 : (solutionPrefix 2195801 32 101).length=1620 :=
  prefix_length_next 2195801 32 100 1604 16 n2195801_c32_prefix100 n2195801_c32_row100

theorem n2195801_c32_row101 : (rowSolutions 2195801 32 101).length=0 := by decide +kernel
theorem n2195801_c32_prefix102 : (solutionPrefix 2195801 32 102).length=1620 :=
  prefix_length_next 2195801 32 101 1620 0 n2195801_c32_prefix101 n2195801_c32_row101

theorem n2195801_c32_row102 : (rowSolutions 2195801 32 102).length=0 := by decide +kernel
theorem n2195801_c32_prefix103 : (solutionPrefix 2195801 32 103).length=1620 :=
  prefix_length_next 2195801 32 102 1620 0 n2195801_c32_prefix102 n2195801_c32_row102

theorem n2195801_c32_row103 : (rowSolutions 2195801 32 103).length=0 := by decide +kernel
theorem n2195801_c32_prefix104 : (solutionPrefix 2195801 32 104).length=1620 :=
  prefix_length_next 2195801 32 103 1620 0 n2195801_c32_prefix103 n2195801_c32_row103

theorem n2195801_c32_row104 : (rowSolutions 2195801 32 104).length=32 := by decide +kernel
theorem n2195801_c32_prefix105 : (solutionPrefix 2195801 32 105).length=1652 :=
  prefix_length_next 2195801 32 104 1620 32 n2195801_c32_prefix104 n2195801_c32_row104

theorem n2195801_c32_row105 : (rowSolutions 2195801 32 105).length=16 := by decide +kernel
theorem n2195801_c32_prefix106 : (solutionPrefix 2195801 32 106).length=1668 :=
  prefix_length_next 2195801 32 105 1652 16 n2195801_c32_prefix105 n2195801_c32_row105

theorem n2195801_c32_row106 : (rowSolutions 2195801 32 106).length=16 := by decide +kernel
theorem n2195801_c32_prefix107 : (solutionPrefix 2195801 32 107).length=1684 :=
  prefix_length_next 2195801 32 106 1668 16 n2195801_c32_prefix106 n2195801_c32_row106

theorem n2195801_c32_row107 : (rowSolutions 2195801 32 107).length=32 := by decide +kernel
theorem n2195801_c32_prefix108 : (solutionPrefix 2195801 32 108).length=1716 :=
  prefix_length_next 2195801 32 107 1684 32 n2195801_c32_prefix107 n2195801_c32_row107

theorem n2195801_c32_row108 : (rowSolutions 2195801 32 108).length=16 := by decide +kernel
theorem n2195801_c32_prefix109 : (solutionPrefix 2195801 32 109).length=1732 :=
  prefix_length_next 2195801 32 108 1716 16 n2195801_c32_prefix108 n2195801_c32_row108

theorem n2195801_c32_row109 : (rowSolutions 2195801 32 109).length=32 := by decide +kernel
theorem n2195801_c32_prefix110 : (solutionPrefix 2195801 32 110).length=1764 :=
  prefix_length_next 2195801 32 109 1732 32 n2195801_c32_prefix109 n2195801_c32_row109

theorem n2195801_c32_row110 : (rowSolutions 2195801 32 110).length=16 := by decide +kernel
theorem n2195801_c32_prefix111 : (solutionPrefix 2195801 32 111).length=1780 :=
  prefix_length_next 2195801 32 110 1764 16 n2195801_c32_prefix110 n2195801_c32_row110

theorem n2195801_c32_row111 : (rowSolutions 2195801 32 111).length=8 := by decide +kernel
theorem n2195801_c32_prefix112 : (solutionPrefix 2195801 32 112).length=1788 :=
  prefix_length_next 2195801 32 111 1780 8 n2195801_c32_prefix111 n2195801_c32_row111

theorem n2195801_c32_row112 : (rowSolutions 2195801 32 112).length=40 := by decide +kernel
theorem n2195801_c32_prefix113 : (solutionPrefix 2195801 32 113).length=1828 :=
  prefix_length_next 2195801 32 112 1788 40 n2195801_c32_prefix112 n2195801_c32_row112

theorem n2195801_c32_row113 : (rowSolutions 2195801 32 113).length=48 := by decide +kernel
theorem n2195801_c32_prefix114 : (solutionPrefix 2195801 32 114).length=1876 :=
  prefix_length_next 2195801 32 113 1828 48 n2195801_c32_prefix113 n2195801_c32_row113

theorem n2195801_c32_row114 : (rowSolutions 2195801 32 114).length=0 := by decide +kernel
theorem n2195801_c32_prefix115 : (solutionPrefix 2195801 32 115).length=1876 :=
  prefix_length_next 2195801 32 114 1876 0 n2195801_c32_prefix114 n2195801_c32_row114

theorem n2195801_c32_row115 : (rowSolutions 2195801 32 115).length=16 := by decide +kernel
theorem n2195801_c32_prefix116 : (solutionPrefix 2195801 32 116).length=1892 :=
  prefix_length_next 2195801 32 115 1876 16 n2195801_c32_prefix115 n2195801_c32_row115

theorem n2195801_c32_row116 : (rowSolutions 2195801 32 116).length=16 := by decide +kernel
theorem n2195801_c32_prefix117 : (solutionPrefix 2195801 32 117).length=1908 :=
  prefix_length_next 2195801 32 116 1892 16 n2195801_c32_prefix116 n2195801_c32_row116

theorem n2195801_c32_row117 : (rowSolutions 2195801 32 117).length=0 := by decide +kernel
theorem n2195801_c32_prefix118 : (solutionPrefix 2195801 32 118).length=1908 :=
  prefix_length_next 2195801 32 117 1908 0 n2195801_c32_prefix117 n2195801_c32_row117

theorem n2195801_c32_row118 : (rowSolutions 2195801 32 118).length=0 := by decide +kernel
theorem n2195801_c32_prefix119 : (solutionPrefix 2195801 32 119).length=1908 :=
  prefix_length_next 2195801 32 118 1908 0 n2195801_c32_prefix118 n2195801_c32_row118

theorem n2195801_c32_row119 : (rowSolutions 2195801 32 119).length=32 := by decide +kernel
theorem n2195801_c32_prefix120 : (solutionPrefix 2195801 32 120).length=1940 :=
  prefix_length_next 2195801 32 119 1908 32 n2195801_c32_prefix119 n2195801_c32_row119

theorem n2195801_c32_row120 : (rowSolutions 2195801 32 120).length=8 := by decide +kernel
theorem n2195801_c32_prefix121 : (solutionPrefix 2195801 32 121).length=1948 :=
  prefix_length_next 2195801 32 120 1940 8 n2195801_c32_prefix120 n2195801_c32_row120

theorem n2195801_c32_row121 : (rowSolutions 2195801 32 121).length=0 := by decide +kernel
theorem n2195801_c32_prefix122 : (solutionPrefix 2195801 32 122).length=1948 :=
  prefix_length_next 2195801 32 121 1948 0 n2195801_c32_prefix121 n2195801_c32_row121

theorem n2195801_c32_row122 : (rowSolutions 2195801 32 122).length=24 := by decide +kernel
theorem n2195801_c32_prefix123 : (solutionPrefix 2195801 32 123).length=1972 :=
  prefix_length_next 2195801 32 122 1948 24 n2195801_c32_prefix122 n2195801_c32_row122

theorem n2195801_c32_row123 : (rowSolutions 2195801 32 123).length=8 := by decide +kernel
theorem n2195801_c32_prefix124 : (solutionPrefix 2195801 32 124).length=1980 :=
  prefix_length_next 2195801 32 123 1972 8 n2195801_c32_prefix123 n2195801_c32_row123

theorem n2195801_c32_row124 : (rowSolutions 2195801 32 124).length=0 := by decide +kernel
theorem n2195801_c32_prefix125 : (solutionPrefix 2195801 32 125).length=1980 :=
  prefix_length_next 2195801 32 124 1980 0 n2195801_c32_prefix124 n2195801_c32_row124

theorem n2195801_c32_row125 : (rowSolutions 2195801 32 125).length=64 := by decide +kernel
theorem n2195801_c32_prefix126 : (solutionPrefix 2195801 32 126).length=2044 :=
  prefix_length_next 2195801 32 125 1980 64 n2195801_c32_prefix125 n2195801_c32_row125

theorem n2195801_c32_row126 : (rowSolutions 2195801 32 126).length=16 := by decide +kernel
theorem n2195801_c32_prefix127 : (solutionPrefix 2195801 32 127).length=2060 :=
  prefix_length_next 2195801 32 126 2044 16 n2195801_c32_prefix126 n2195801_c32_row126

theorem n2195801_c32_row127 : (rowSolutions 2195801 32 127).length=0 := by decide +kernel
theorem n2195801_c32_prefix128 : (solutionPrefix 2195801 32 128).length=2060 :=
  prefix_length_next 2195801 32 127 2060 0 n2195801_c32_prefix127 n2195801_c32_row127

#print axioms n2195801_c32_prefix128

theorem n2195801_c32_row128 : (rowSolutions 2195801 32 128).length=0 := by decide +kernel
theorem n2195801_c32_prefix129 : (solutionPrefix 2195801 32 129).length=2060 :=
  prefix_length_next 2195801 32 128 2060 0 n2195801_c32_prefix128 n2195801_c32_row128

theorem n2195801_c32_row129 : (rowSolutions 2195801 32 129).length=8 := by decide +kernel
theorem n2195801_c32_prefix130 : (solutionPrefix 2195801 32 130).length=2068 :=
  prefix_length_next 2195801 32 129 2060 8 n2195801_c32_prefix129 n2195801_c32_row129

theorem n2195801_c32_row130 : (rowSolutions 2195801 32 130).length=0 := by decide +kernel
theorem n2195801_c32_prefix131 : (solutionPrefix 2195801 32 131).length=2068 :=
  prefix_length_next 2195801 32 130 2068 0 n2195801_c32_prefix130 n2195801_c32_row130

theorem n2195801_c32_row131 : (rowSolutions 2195801 32 131).length=0 := by decide +kernel
theorem n2195801_c32_prefix132 : (solutionPrefix 2195801 32 132).length=2068 :=
  prefix_length_next 2195801 32 131 2068 0 n2195801_c32_prefix131 n2195801_c32_row131

theorem n2195801_c32_row132 : (rowSolutions 2195801 32 132).length=16 := by decide +kernel
theorem n2195801_c32_prefix133 : (solutionPrefix 2195801 32 133).length=2084 :=
  prefix_length_next 2195801 32 132 2068 16 n2195801_c32_prefix132 n2195801_c32_row132

theorem n2195801_c32_row133 : (rowSolutions 2195801 32 133).length=0 := by decide +kernel
theorem n2195801_c32_prefix134 : (solutionPrefix 2195801 32 134).length=2084 :=
  prefix_length_next 2195801 32 133 2084 0 n2195801_c32_prefix133 n2195801_c32_row133

theorem n2195801_c32_row134 : (rowSolutions 2195801 32 134).length=32 := by decide +kernel
theorem n2195801_c32_prefix135 : (solutionPrefix 2195801 32 135).length=2116 :=
  prefix_length_next 2195801 32 134 2084 32 n2195801_c32_prefix134 n2195801_c32_row134

theorem n2195801_c32_row135 : (rowSolutions 2195801 32 135).length=8 := by decide +kernel
theorem n2195801_c32_prefix136 : (solutionPrefix 2195801 32 136).length=2124 :=
  prefix_length_next 2195801 32 135 2116 8 n2195801_c32_prefix135 n2195801_c32_row135

theorem n2195801_c32_row136 : (rowSolutions 2195801 32 136).length=0 := by decide +kernel
theorem n2195801_c32_prefix137 : (solutionPrefix 2195801 32 137).length=2124 :=
  prefix_length_next 2195801 32 136 2124 0 n2195801_c32_prefix136 n2195801_c32_row136

theorem n2195801_c32_row137 : (rowSolutions 2195801 32 137).length=16 := by decide +kernel
theorem n2195801_c32_prefix138 : (solutionPrefix 2195801 32 138).length=2140 :=
  prefix_length_next 2195801 32 137 2124 16 n2195801_c32_prefix137 n2195801_c32_row137

theorem n2195801_c32_row138 : (rowSolutions 2195801 32 138).length=8 := by decide +kernel
theorem n2195801_c32_prefix139 : (solutionPrefix 2195801 32 139).length=2148 :=
  prefix_length_next 2195801 32 138 2140 8 n2195801_c32_prefix138 n2195801_c32_row138

theorem n2195801_c32_row139 : (rowSolutions 2195801 32 139).length=32 := by decide +kernel
theorem n2195801_c32_prefix140 : (solutionPrefix 2195801 32 140).length=2180 :=
  prefix_length_next 2195801 32 139 2148 32 n2195801_c32_prefix139 n2195801_c32_row139

theorem n2195801_c32_row140 : (rowSolutions 2195801 32 140).length=24 := by decide +kernel
theorem n2195801_c32_prefix141 : (solutionPrefix 2195801 32 141).length=2204 :=
  prefix_length_next 2195801 32 140 2180 24 n2195801_c32_prefix140 n2195801_c32_row140

theorem n2195801_c32_row141 : (rowSolutions 2195801 32 141).length=8 := by decide +kernel
theorem n2195801_c32_prefix142 : (solutionPrefix 2195801 32 142).length=2212 :=
  prefix_length_next 2195801 32 141 2204 8 n2195801_c32_prefix141 n2195801_c32_row141

theorem n2195801_c32_row142 : (rowSolutions 2195801 32 142).length=32 := by decide +kernel
theorem n2195801_c32_prefix143 : (solutionPrefix 2195801 32 143).length=2244 :=
  prefix_length_next 2195801 32 142 2212 32 n2195801_c32_prefix142 n2195801_c32_row142

theorem n2195801_c32_row143 : (rowSolutions 2195801 32 143).length=32 := by decide +kernel
theorem n2195801_c32_prefix144 : (solutionPrefix 2195801 32 144).length=2276 :=
  prefix_length_next 2195801 32 143 2244 32 n2195801_c32_prefix143 n2195801_c32_row143

theorem n2195801_c32_row144 : (rowSolutions 2195801 32 144).length=8 := by decide +kernel
theorem n2195801_c32_prefix145 : (solutionPrefix 2195801 32 145).length=2284 :=
  prefix_length_next 2195801 32 144 2276 8 n2195801_c32_prefix144 n2195801_c32_row144

theorem n2195801_c32_row145 : (rowSolutions 2195801 32 145).length=16 := by decide +kernel
theorem n2195801_c32_prefix146 : (solutionPrefix 2195801 32 146).length=2300 :=
  prefix_length_next 2195801 32 145 2284 16 n2195801_c32_prefix145 n2195801_c32_row145

theorem n2195801_c32_row146 : (rowSolutions 2195801 32 146).length=16 := by decide +kernel
theorem n2195801_c32_prefix147 : (solutionPrefix 2195801 32 147).length=2316 :=
  prefix_length_next 2195801 32 146 2300 16 n2195801_c32_prefix146 n2195801_c32_row146

theorem n2195801_c32_row147 : (rowSolutions 2195801 32 147).length=32 := by decide +kernel
theorem n2195801_c32_prefix148 : (solutionPrefix 2195801 32 148).length=2348 :=
  prefix_length_next 2195801 32 147 2316 32 n2195801_c32_prefix147 n2195801_c32_row147

theorem n2195801_c32_row148 : (rowSolutions 2195801 32 148).length=48 := by decide +kernel
theorem n2195801_c32_prefix149 : (solutionPrefix 2195801 32 149).length=2396 :=
  prefix_length_next 2195801 32 148 2348 48 n2195801_c32_prefix148 n2195801_c32_row148

theorem n2195801_c32_row149 : (rowSolutions 2195801 32 149).length=24 := by decide +kernel
theorem n2195801_c32_prefix150 : (solutionPrefix 2195801 32 150).length=2420 :=
  prefix_length_next 2195801 32 149 2396 24 n2195801_c32_prefix149 n2195801_c32_row149

theorem n2195801_c32_row150 : (rowSolutions 2195801 32 150).length=0 := by decide +kernel
theorem n2195801_c32_prefix151 : (solutionPrefix 2195801 32 151).length=2420 :=
  prefix_length_next 2195801 32 150 2420 0 n2195801_c32_prefix150 n2195801_c32_row150

theorem n2195801_c32_row151 : (rowSolutions 2195801 32 151).length=16 := by decide +kernel
theorem n2195801_c32_prefix152 : (solutionPrefix 2195801 32 152).length=2436 :=
  prefix_length_next 2195801 32 151 2420 16 n2195801_c32_prefix151 n2195801_c32_row151

theorem n2195801_c32_row152 : (rowSolutions 2195801 32 152).length=0 := by decide +kernel
theorem n2195801_c32_prefix153 : (solutionPrefix 2195801 32 153).length=2436 :=
  prefix_length_next 2195801 32 152 2436 0 n2195801_c32_prefix152 n2195801_c32_row152

theorem n2195801_c32_row153 : (rowSolutions 2195801 32 153).length=8 := by decide +kernel
theorem n2195801_c32_prefix154 : (solutionPrefix 2195801 32 154).length=2444 :=
  prefix_length_next 2195801 32 153 2436 8 n2195801_c32_prefix153 n2195801_c32_row153

theorem n2195801_c32_row154 : (rowSolutions 2195801 32 154).length=16 := by decide +kernel
theorem n2195801_c32_prefix155 : (solutionPrefix 2195801 32 155).length=2460 :=
  prefix_length_next 2195801 32 154 2444 16 n2195801_c32_prefix154 n2195801_c32_row154

theorem n2195801_c32_row155 : (rowSolutions 2195801 32 155).length=32 := by decide +kernel
theorem n2195801_c32_prefix156 : (solutionPrefix 2195801 32 156).length=2492 :=
  prefix_length_next 2195801 32 155 2460 32 n2195801_c32_prefix155 n2195801_c32_row155

theorem n2195801_c32_row156 : (rowSolutions 2195801 32 156).length=0 := by decide +kernel
theorem n2195801_c32_prefix157 : (solutionPrefix 2195801 32 157).length=2492 :=
  prefix_length_next 2195801 32 156 2492 0 n2195801_c32_prefix156 n2195801_c32_row156

theorem n2195801_c32_row157 : (rowSolutions 2195801 32 157).length=0 := by decide +kernel
theorem n2195801_c32_prefix158 : (solutionPrefix 2195801 32 158).length=2492 :=
  prefix_length_next 2195801 32 157 2492 0 n2195801_c32_prefix157 n2195801_c32_row157

theorem n2195801_c32_row158 : (rowSolutions 2195801 32 158).length=0 := by decide +kernel
theorem n2195801_c32_prefix159 : (solutionPrefix 2195801 32 159).length=2492 :=
  prefix_length_next 2195801 32 158 2492 0 n2195801_c32_prefix158 n2195801_c32_row158

theorem n2195801_c32_row159 : (rowSolutions 2195801 32 159).length=16 := by decide +kernel
theorem n2195801_c32_prefix160 : (solutionPrefix 2195801 32 160).length=2508 :=
  prefix_length_next 2195801 32 159 2492 16 n2195801_c32_prefix159 n2195801_c32_row159

theorem n2195801_c32_row160 : (rowSolutions 2195801 32 160).length=0 := by decide +kernel
theorem n2195801_c32_prefix161 : (solutionPrefix 2195801 32 161).length=2508 :=
  prefix_length_next 2195801 32 160 2508 0 n2195801_c32_prefix160 n2195801_c32_row160

theorem n2195801_c32_row161 : (rowSolutions 2195801 32 161).length=16 := by decide +kernel
theorem n2195801_c32_prefix162 : (solutionPrefix 2195801 32 162).length=2524 :=
  prefix_length_next 2195801 32 161 2508 16 n2195801_c32_prefix161 n2195801_c32_row161

theorem n2195801_c32_row162 : (rowSolutions 2195801 32 162).length=16 := by decide +kernel
theorem n2195801_c32_prefix163 : (solutionPrefix 2195801 32 163).length=2540 :=
  prefix_length_next 2195801 32 162 2524 16 n2195801_c32_prefix162 n2195801_c32_row162

theorem n2195801_c32_row163 : (rowSolutions 2195801 32 163).length=16 := by decide +kernel
theorem n2195801_c32_prefix164 : (solutionPrefix 2195801 32 164).length=2556 :=
  prefix_length_next 2195801 32 163 2540 16 n2195801_c32_prefix163 n2195801_c32_row163

theorem n2195801_c32_row164 : (rowSolutions 2195801 32 164).length=0 := by decide +kernel
theorem n2195801_c32_prefix165 : (solutionPrefix 2195801 32 165).length=2556 :=
  prefix_length_next 2195801 32 164 2556 0 n2195801_c32_prefix164 n2195801_c32_row164

theorem n2195801_c32_row165 : (rowSolutions 2195801 32 165).length=0 := by decide +kernel
theorem n2195801_c32_prefix166 : (solutionPrefix 2195801 32 166).length=2556 :=
  prefix_length_next 2195801 32 165 2556 0 n2195801_c32_prefix165 n2195801_c32_row165

theorem n2195801_c32_row166 : (rowSolutions 2195801 32 166).length=64 := by decide +kernel
theorem n2195801_c32_prefix167 : (solutionPrefix 2195801 32 167).length=2620 :=
  prefix_length_next 2195801 32 166 2556 64 n2195801_c32_prefix166 n2195801_c32_row166

theorem n2195801_c32_row167 : (rowSolutions 2195801 32 167).length=24 := by decide +kernel
theorem n2195801_c32_prefix168 : (solutionPrefix 2195801 32 168).length=2644 :=
  prefix_length_next 2195801 32 167 2620 24 n2195801_c32_prefix167 n2195801_c32_row167

theorem n2195801_c32_row168 : (rowSolutions 2195801 32 168).length=8 := by decide +kernel
theorem n2195801_c32_prefix169 : (solutionPrefix 2195801 32 169).length=2652 :=
  prefix_length_next 2195801 32 168 2644 8 n2195801_c32_prefix168 n2195801_c32_row168

theorem n2195801_c32_row169 : (rowSolutions 2195801 32 169).length=16 := by decide +kernel
theorem n2195801_c32_prefix170 : (solutionPrefix 2195801 32 170).length=2668 :=
  prefix_length_next 2195801 32 169 2652 16 n2195801_c32_prefix169 n2195801_c32_row169

theorem n2195801_c32_row170 : (rowSolutions 2195801 32 170).length=16 := by decide +kernel
theorem n2195801_c32_prefix171 : (solutionPrefix 2195801 32 171).length=2684 :=
  prefix_length_next 2195801 32 170 2668 16 n2195801_c32_prefix170 n2195801_c32_row170

theorem n2195801_c32_row171 : (rowSolutions 2195801 32 171).length=16 := by decide +kernel
theorem n2195801_c32_prefix172 : (solutionPrefix 2195801 32 172).length=2700 :=
  prefix_length_next 2195801 32 171 2684 16 n2195801_c32_prefix171 n2195801_c32_row171

theorem n2195801_c32_row172 : (rowSolutions 2195801 32 172).length=32 := by decide +kernel
theorem n2195801_c32_prefix173 : (solutionPrefix 2195801 32 173).length=2732 :=
  prefix_length_next 2195801 32 172 2700 32 n2195801_c32_prefix172 n2195801_c32_row172

theorem n2195801_c32_row173 : (rowSolutions 2195801 32 173).length=32 := by decide +kernel
theorem n2195801_c32_prefix174 : (solutionPrefix 2195801 32 174).length=2764 :=
  prefix_length_next 2195801 32 173 2732 32 n2195801_c32_prefix173 n2195801_c32_row173

theorem n2195801_c32_row174 : (rowSolutions 2195801 32 174).length=16 := by decide +kernel
theorem n2195801_c32_prefix175 : (solutionPrefix 2195801 32 175).length=2780 :=
  prefix_length_next 2195801 32 174 2764 16 n2195801_c32_prefix174 n2195801_c32_row174

theorem n2195801_c32_row175 : (rowSolutions 2195801 32 175).length=24 := by decide +kernel
theorem n2195801_c32_prefix176 : (solutionPrefix 2195801 32 176).length=2804 :=
  prefix_length_next 2195801 32 175 2780 24 n2195801_c32_prefix175 n2195801_c32_row175

theorem n2195801_c32_row176 : (rowSolutions 2195801 32 176).length=48 := by decide +kernel
theorem n2195801_c32_prefix177 : (solutionPrefix 2195801 32 177).length=2852 :=
  prefix_length_next 2195801 32 176 2804 48 n2195801_c32_prefix176 n2195801_c32_row176

theorem n2195801_c32_row177 : (rowSolutions 2195801 32 177).length=0 := by decide +kernel
theorem n2195801_c32_prefix178 : (solutionPrefix 2195801 32 178).length=2852 :=
  prefix_length_next 2195801 32 177 2852 0 n2195801_c32_prefix177 n2195801_c32_row177

theorem n2195801_c32_row178 : (rowSolutions 2195801 32 178).length=32 := by decide +kernel
theorem n2195801_c32_prefix179 : (solutionPrefix 2195801 32 179).length=2884 :=
  prefix_length_next 2195801 32 178 2852 32 n2195801_c32_prefix178 n2195801_c32_row178

theorem n2195801_c32_row179 : (rowSolutions 2195801 32 179).length=0 := by decide +kernel
theorem n2195801_c32_prefix180 : (solutionPrefix 2195801 32 180).length=2884 :=
  prefix_length_next 2195801 32 179 2884 0 n2195801_c32_prefix179 n2195801_c32_row179

theorem n2195801_c32_row180 : (rowSolutions 2195801 32 180).length=8 := by decide +kernel
theorem n2195801_c32_prefix181 : (solutionPrefix 2195801 32 181).length=2892 :=
  prefix_length_next 2195801 32 180 2884 8 n2195801_c32_prefix180 n2195801_c32_row180

theorem n2195801_c32_row181 : (rowSolutions 2195801 32 181).length=0 := by decide +kernel
theorem n2195801_c32_prefix182 : (solutionPrefix 2195801 32 182).length=2892 :=
  prefix_length_next 2195801 32 181 2892 0 n2195801_c32_prefix181 n2195801_c32_row181

theorem n2195801_c32_row182 : (rowSolutions 2195801 32 182).length=32 := by decide +kernel
theorem n2195801_c32_prefix183 : (solutionPrefix 2195801 32 183).length=2924 :=
  prefix_length_next 2195801 32 182 2892 32 n2195801_c32_prefix182 n2195801_c32_row182

theorem n2195801_c32_row183 : (rowSolutions 2195801 32 183).length=0 := by decide +kernel
theorem n2195801_c32_prefix184 : (solutionPrefix 2195801 32 184).length=2924 :=
  prefix_length_next 2195801 32 183 2924 0 n2195801_c32_prefix183 n2195801_c32_row183

theorem n2195801_c32_row184 : (rowSolutions 2195801 32 184).length=24 := by decide +kernel
theorem n2195801_c32_prefix185 : (solutionPrefix 2195801 32 185).length=2948 :=
  prefix_length_next 2195801 32 184 2924 24 n2195801_c32_prefix184 n2195801_c32_row184

theorem n2195801_c32_row185 : (rowSolutions 2195801 32 185).length=32 := by decide +kernel
theorem n2195801_c32_prefix186 : (solutionPrefix 2195801 32 186).length=2980 :=
  prefix_length_next 2195801 32 185 2948 32 n2195801_c32_prefix185 n2195801_c32_row185

theorem n2195801_c32_row186 : (rowSolutions 2195801 32 186).length=0 := by decide +kernel
theorem n2195801_c32_prefix187 : (solutionPrefix 2195801 32 187).length=2980 :=
  prefix_length_next 2195801 32 186 2980 0 n2195801_c32_prefix186 n2195801_c32_row186

theorem n2195801_c32_row187 : (rowSolutions 2195801 32 187).length=16 := by decide +kernel
theorem n2195801_c32_prefix188 : (solutionPrefix 2195801 32 188).length=2996 :=
  prefix_length_next 2195801 32 187 2980 16 n2195801_c32_prefix187 n2195801_c32_row187

theorem n2195801_c32_row188 : (rowSolutions 2195801 32 188).length=0 := by decide +kernel
theorem n2195801_c32_prefix189 : (solutionPrefix 2195801 32 189).length=2996 :=
  prefix_length_next 2195801 32 188 2996 0 n2195801_c32_prefix188 n2195801_c32_row188

theorem n2195801_c32_row189 : (rowSolutions 2195801 32 189).length=0 := by decide +kernel
theorem n2195801_c32_prefix190 : (solutionPrefix 2195801 32 190).length=2996 :=
  prefix_length_next 2195801 32 189 2996 0 n2195801_c32_prefix189 n2195801_c32_row189

theorem n2195801_c32_row190 : (rowSolutions 2195801 32 190).length=16 := by decide +kernel
theorem n2195801_c32_prefix191 : (solutionPrefix 2195801 32 191).length=3012 :=
  prefix_length_next 2195801 32 190 2996 16 n2195801_c32_prefix190 n2195801_c32_row190

theorem n2195801_c32_row191 : (rowSolutions 2195801 32 191).length=16 := by decide +kernel
theorem n2195801_c32_prefix192 : (solutionPrefix 2195801 32 192).length=3028 :=
  prefix_length_next 2195801 32 191 3012 16 n2195801_c32_prefix191 n2195801_c32_row191

theorem n2195801_c32_row192 : (rowSolutions 2195801 32 192).length=8 := by decide +kernel
theorem n2195801_c32_prefix193 : (solutionPrefix 2195801 32 193).length=3036 :=
  prefix_length_next 2195801 32 192 3028 8 n2195801_c32_prefix192 n2195801_c32_row192

theorem n2195801_c32_row193 : (rowSolutions 2195801 32 193).length=88 := by decide +kernel
theorem n2195801_c32_prefix194 : (solutionPrefix 2195801 32 194).length=3124 :=
  prefix_length_next 2195801 32 193 3036 88 n2195801_c32_prefix193 n2195801_c32_row193

theorem n2195801_c32_row194 : (rowSolutions 2195801 32 194).length=24 := by decide +kernel
theorem n2195801_c32_prefix195 : (solutionPrefix 2195801 32 195).length=3148 :=
  prefix_length_next 2195801 32 194 3124 24 n2195801_c32_prefix194 n2195801_c32_row194

theorem n2195801_c32_row195 : (rowSolutions 2195801 32 195).length=8 := by decide +kernel
theorem n2195801_c32_prefix196 : (solutionPrefix 2195801 32 196).length=3156 :=
  prefix_length_next 2195801 32 195 3148 8 n2195801_c32_prefix195 n2195801_c32_row195

theorem n2195801_c32_row196 : (rowSolutions 2195801 32 196).length=32 := by decide +kernel
theorem n2195801_c32_prefix197 : (solutionPrefix 2195801 32 197).length=3188 :=
  prefix_length_next 2195801 32 196 3156 32 n2195801_c32_prefix196 n2195801_c32_row196

theorem n2195801_c32_row197 : (rowSolutions 2195801 32 197).length=16 := by decide +kernel
theorem n2195801_c32_prefix198 : (solutionPrefix 2195801 32 198).length=3204 :=
  prefix_length_next 2195801 32 197 3188 16 n2195801_c32_prefix197 n2195801_c32_row197

theorem n2195801_c32_row198 : (rowSolutions 2195801 32 198).length=24 := by decide +kernel
theorem n2195801_c32_prefix199 : (solutionPrefix 2195801 32 199).length=3228 :=
  prefix_length_next 2195801 32 198 3204 24 n2195801_c32_prefix198 n2195801_c32_row198

theorem n2195801_c32_row199 : (rowSolutions 2195801 32 199).length=16 := by decide +kernel
theorem n2195801_c32_prefix200 : (solutionPrefix 2195801 32 200).length=3244 :=
  prefix_length_next 2195801 32 199 3228 16 n2195801_c32_prefix199 n2195801_c32_row199

theorem n2195801_c32_row200 : (rowSolutions 2195801 32 200).length=16 := by decide +kernel
theorem n2195801_c32_prefix201 : (solutionPrefix 2195801 32 201).length=3260 :=
  prefix_length_next 2195801 32 200 3244 16 n2195801_c32_prefix200 n2195801_c32_row200

theorem n2195801_c32_row201 : (rowSolutions 2195801 32 201).length=0 := by decide +kernel
theorem n2195801_c32_prefix202 : (solutionPrefix 2195801 32 202).length=3260 :=
  prefix_length_next 2195801 32 201 3260 0 n2195801_c32_prefix201 n2195801_c32_row201

theorem n2195801_c32_row202 : (rowSolutions 2195801 32 202).length=24 := by decide +kernel
theorem n2195801_c32_prefix203 : (solutionPrefix 2195801 32 203).length=3284 :=
  prefix_length_next 2195801 32 202 3260 24 n2195801_c32_prefix202 n2195801_c32_row202

theorem n2195801_c32_row203 : (rowSolutions 2195801 32 203).length=48 := by decide +kernel
theorem n2195801_c32_prefix204 : (solutionPrefix 2195801 32 204).length=3332 :=
  prefix_length_next 2195801 32 203 3284 48 n2195801_c32_prefix203 n2195801_c32_row203

theorem n2195801_c32_row204 : (rowSolutions 2195801 32 204).length=0 := by decide +kernel
theorem n2195801_c32_prefix205 : (solutionPrefix 2195801 32 205).length=3332 :=
  prefix_length_next 2195801 32 204 3332 0 n2195801_c32_prefix204 n2195801_c32_row204

theorem n2195801_c32_row205 : (rowSolutions 2195801 32 205).length=32 := by decide +kernel
theorem n2195801_c32_prefix206 : (solutionPrefix 2195801 32 206).length=3364 :=
  prefix_length_next 2195801 32 205 3332 32 n2195801_c32_prefix205 n2195801_c32_row205

theorem n2195801_c32_row206 : (rowSolutions 2195801 32 206).length=0 := by decide +kernel
theorem n2195801_c32_prefix207 : (solutionPrefix 2195801 32 207).length=3364 :=
  prefix_length_next 2195801 32 206 3364 0 n2195801_c32_prefix206 n2195801_c32_row206

theorem n2195801_c32_row207 : (rowSolutions 2195801 32 207).length=16 := by decide +kernel
theorem n2195801_c32_prefix208 : (solutionPrefix 2195801 32 208).length=3380 :=
  prefix_length_next 2195801 32 207 3364 16 n2195801_c32_prefix207 n2195801_c32_row207

theorem n2195801_c32_row208 : (rowSolutions 2195801 32 208).length=16 := by decide +kernel
theorem n2195801_c32_prefix209 : (solutionPrefix 2195801 32 209).length=3396 :=
  prefix_length_next 2195801 32 208 3380 16 n2195801_c32_prefix208 n2195801_c32_row208

theorem n2195801_c32_row209 : (rowSolutions 2195801 32 209).length=16 := by decide +kernel
theorem n2195801_c32_prefix210 : (solutionPrefix 2195801 32 210).length=3412 :=
  prefix_length_next 2195801 32 209 3396 16 n2195801_c32_prefix209 n2195801_c32_row209

theorem n2195801_c32_row210 : (rowSolutions 2195801 32 210).length=16 := by decide +kernel
theorem n2195801_c32_prefix211 : (solutionPrefix 2195801 32 211).length=3428 :=
  prefix_length_next 2195801 32 210 3412 16 n2195801_c32_prefix210 n2195801_c32_row210

theorem n2195801_c32_row211 : (rowSolutions 2195801 32 211).length=0 := by decide +kernel
theorem n2195801_c32_prefix212 : (solutionPrefix 2195801 32 212).length=3428 :=
  prefix_length_next 2195801 32 211 3428 0 n2195801_c32_prefix211 n2195801_c32_row211

theorem n2195801_c32_row212 : (rowSolutions 2195801 32 212).length=0 := by decide +kernel
theorem n2195801_c32_prefix213 : (solutionPrefix 2195801 32 213).length=3428 :=
  prefix_length_next 2195801 32 212 3428 0 n2195801_c32_prefix212 n2195801_c32_row212

theorem n2195801_c32_row213 : (rowSolutions 2195801 32 213).length=16 := by decide +kernel
theorem n2195801_c32_prefix214 : (solutionPrefix 2195801 32 214).length=3444 :=
  prefix_length_next 2195801 32 213 3428 16 n2195801_c32_prefix213 n2195801_c32_row213

theorem n2195801_c32_row214 : (rowSolutions 2195801 32 214).length=0 := by decide +kernel
theorem n2195801_c32_prefix215 : (solutionPrefix 2195801 32 215).length=3444 :=
  prefix_length_next 2195801 32 214 3444 0 n2195801_c32_prefix214 n2195801_c32_row214

theorem n2195801_c32_row215 : (rowSolutions 2195801 32 215).length=32 := by decide +kernel
theorem n2195801_c32_prefix216 : (solutionPrefix 2195801 32 216).length=3476 :=
  prefix_length_next 2195801 32 215 3444 32 n2195801_c32_prefix215 n2195801_c32_row215

theorem n2195801_c32_row216 : (rowSolutions 2195801 32 216).length=8 := by decide +kernel
theorem n2195801_c32_prefix217 : (solutionPrefix 2195801 32 217).length=3484 :=
  prefix_length_next 2195801 32 216 3476 8 n2195801_c32_prefix216 n2195801_c32_row216

theorem n2195801_c32_row217 : (rowSolutions 2195801 32 217).length=0 := by decide +kernel
theorem n2195801_c32_prefix218 : (solutionPrefix 2195801 32 218).length=3484 :=
  prefix_length_next 2195801 32 217 3484 0 n2195801_c32_prefix217 n2195801_c32_row217

theorem n2195801_c32_row218 : (rowSolutions 2195801 32 218).length=0 := by decide +kernel
theorem n2195801_c32_prefix219 : (solutionPrefix 2195801 32 219).length=3484 :=
  prefix_length_next 2195801 32 218 3484 0 n2195801_c32_prefix218 n2195801_c32_row218

theorem n2195801_c32_row219 : (rowSolutions 2195801 32 219).length=8 := by decide +kernel
theorem n2195801_c32_prefix220 : (solutionPrefix 2195801 32 220).length=3492 :=
  prefix_length_next 2195801 32 219 3484 8 n2195801_c32_prefix219 n2195801_c32_row219

theorem n2195801_c32_row220 : (rowSolutions 2195801 32 220).length=0 := by decide +kernel
theorem n2195801_c32_prefix221 : (solutionPrefix 2195801 32 221).length=3492 :=
  prefix_length_next 2195801 32 220 3492 0 n2195801_c32_prefix220 n2195801_c32_row220

theorem n2195801_c32_row221 : (rowSolutions 2195801 32 221).length=24 := by decide +kernel
theorem n2195801_c32_prefix222 : (solutionPrefix 2195801 32 222).length=3516 :=
  prefix_length_next 2195801 32 221 3492 24 n2195801_c32_prefix221 n2195801_c32_row221

theorem n2195801_c32_row222 : (rowSolutions 2195801 32 222).length=16 := by decide +kernel
theorem n2195801_c32_prefix223 : (solutionPrefix 2195801 32 223).length=3532 :=
  prefix_length_next 2195801 32 222 3516 16 n2195801_c32_prefix222 n2195801_c32_row222

theorem n2195801_c32_row223 : (rowSolutions 2195801 32 223).length=16 := by decide +kernel
theorem n2195801_c32_prefix224 : (solutionPrefix 2195801 32 224).length=3548 :=
  prefix_length_next 2195801 32 223 3532 16 n2195801_c32_prefix223 n2195801_c32_row223

theorem n2195801_c32_row224 : (rowSolutions 2195801 32 224).length=0 := by decide +kernel
theorem n2195801_c32_prefix225 : (solutionPrefix 2195801 32 225).length=3548 :=
  prefix_length_next 2195801 32 224 3548 0 n2195801_c32_prefix224 n2195801_c32_row224

theorem n2195801_c32_row225 : (rowSolutions 2195801 32 225).length=0 := by decide +kernel
theorem n2195801_c32_prefix226 : (solutionPrefix 2195801 32 226).length=3548 :=
  prefix_length_next 2195801 32 225 3548 0 n2195801_c32_prefix225 n2195801_c32_row225

theorem n2195801_c32_row226 : (rowSolutions 2195801 32 226).length=16 := by decide +kernel
theorem n2195801_c32_prefix227 : (solutionPrefix 2195801 32 227).length=3564 :=
  prefix_length_next 2195801 32 226 3548 16 n2195801_c32_prefix226 n2195801_c32_row226

theorem n2195801_c32_row227 : (rowSolutions 2195801 32 227).length=32 := by decide +kernel
theorem n2195801_c32_prefix228 : (solutionPrefix 2195801 32 228).length=3596 :=
  prefix_length_next 2195801 32 227 3564 32 n2195801_c32_prefix227 n2195801_c32_row227

theorem n2195801_c32_row228 : (rowSolutions 2195801 32 228).length=8 := by decide +kernel
theorem n2195801_c32_prefix229 : (solutionPrefix 2195801 32 229).length=3604 :=
  prefix_length_next 2195801 32 228 3596 8 n2195801_c32_prefix228 n2195801_c32_row228

theorem n2195801_c32_row229 : (rowSolutions 2195801 32 229).length=48 := by decide +kernel
theorem n2195801_c32_prefix230 : (solutionPrefix 2195801 32 230).length=3652 :=
  prefix_length_next 2195801 32 229 3604 48 n2195801_c32_prefix229 n2195801_c32_row229

theorem n2195801_c32_row230 : (rowSolutions 2195801 32 230).length=24 := by decide +kernel
theorem n2195801_c32_prefix231 : (solutionPrefix 2195801 32 231).length=3676 :=
  prefix_length_next 2195801 32 230 3652 24 n2195801_c32_prefix230 n2195801_c32_row230

theorem n2195801_c32_row231 : (rowSolutions 2195801 32 231).length=8 := by decide +kernel
theorem n2195801_c32_prefix232 : (solutionPrefix 2195801 32 232).length=3684 :=
  prefix_length_next 2195801 32 231 3676 8 n2195801_c32_prefix231 n2195801_c32_row231

theorem n2195801_c32_row232 : (rowSolutions 2195801 32 232).length=32 := by decide +kernel
theorem n2195801_c32_prefix233 : (solutionPrefix 2195801 32 233).length=3716 :=
  prefix_length_next 2195801 32 232 3684 32 n2195801_c32_prefix232 n2195801_c32_row232

theorem n2195801_c32_row233 : (rowSolutions 2195801 32 233).length=16 := by decide +kernel
theorem n2195801_c32_prefix234 : (solutionPrefix 2195801 32 234).length=3732 :=
  prefix_length_next 2195801 32 233 3716 16 n2195801_c32_prefix233 n2195801_c32_row233

theorem n2195801_c32_row234 : (rowSolutions 2195801 32 234).length=8 := by decide +kernel
theorem n2195801_c32_prefix235 : (solutionPrefix 2195801 32 235).length=3740 :=
  prefix_length_next 2195801 32 234 3732 8 n2195801_c32_prefix234 n2195801_c32_row234

theorem n2195801_c32_row235 : (rowSolutions 2195801 32 235).length=16 := by decide +kernel
theorem n2195801_c32_prefix236 : (solutionPrefix 2195801 32 236).length=3756 :=
  prefix_length_next 2195801 32 235 3740 16 n2195801_c32_prefix235 n2195801_c32_row235

theorem n2195801_c32_row236 : (rowSolutions 2195801 32 236).length=32 := by decide +kernel
theorem n2195801_c32_prefix237 : (solutionPrefix 2195801 32 237).length=3788 :=
  prefix_length_next 2195801 32 236 3756 32 n2195801_c32_prefix236 n2195801_c32_row236

theorem n2195801_c32_row237 : (rowSolutions 2195801 32 237).length=8 := by decide +kernel
theorem n2195801_c32_prefix238 : (solutionPrefix 2195801 32 238).length=3796 :=
  prefix_length_next 2195801 32 237 3788 8 n2195801_c32_prefix237 n2195801_c32_row237

theorem n2195801_c32_row238 : (rowSolutions 2195801 32 238).length=24 := by decide +kernel
theorem n2195801_c32_prefix239 : (solutionPrefix 2195801 32 239).length=3820 :=
  prefix_length_next 2195801 32 238 3796 24 n2195801_c32_prefix238 n2195801_c32_row238

theorem n2195801_c32_row239 : (rowSolutions 2195801 32 239).length=32 := by decide +kernel
theorem n2195801_c32_prefix240 : (solutionPrefix 2195801 32 240).length=3852 :=
  prefix_length_next 2195801 32 239 3820 32 n2195801_c32_prefix239 n2195801_c32_row239

theorem n2195801_c32_row240 : (rowSolutions 2195801 32 240).length=8 := by decide +kernel
theorem n2195801_c32_prefix241 : (solutionPrefix 2195801 32 241).length=3860 :=
  prefix_length_next 2195801 32 240 3852 8 n2195801_c32_prefix240 n2195801_c32_row240

theorem n2195801_c32_row241 : (rowSolutions 2195801 32 241).length=16 := by decide +kernel
theorem n2195801_c32_prefix242 : (solutionPrefix 2195801 32 242).length=3876 :=
  prefix_length_next 2195801 32 241 3860 16 n2195801_c32_prefix241 n2195801_c32_row241

theorem n2195801_c32_row242 : (rowSolutions 2195801 32 242).length=16 := by decide +kernel
theorem n2195801_c32_prefix243 : (solutionPrefix 2195801 32 243).length=3892 :=
  prefix_length_next 2195801 32 242 3876 16 n2195801_c32_prefix242 n2195801_c32_row242

theorem n2195801_c32_row243 : (rowSolutions 2195801 32 243).length=0 := by decide +kernel
theorem n2195801_c32_prefix244 : (solutionPrefix 2195801 32 244).length=3892 :=
  prefix_length_next 2195801 32 243 3892 0 n2195801_c32_prefix243 n2195801_c32_row243

theorem n2195801_c32_row244 : (rowSolutions 2195801 32 244).length=64 := by decide +kernel
theorem n2195801_c32_prefix245 : (solutionPrefix 2195801 32 245).length=3956 :=
  prefix_length_next 2195801 32 244 3892 64 n2195801_c32_prefix244 n2195801_c32_row244

theorem n2195801_c32_row245 : (rowSolutions 2195801 32 245).length=0 := by decide +kernel
theorem n2195801_c32_prefix246 : (solutionPrefix 2195801 32 246).length=3956 :=
  prefix_length_next 2195801 32 245 3956 0 n2195801_c32_prefix245 n2195801_c32_row245

theorem n2195801_c32_row246 : (rowSolutions 2195801 32 246).length=0 := by decide +kernel
theorem n2195801_c32_prefix247 : (solutionPrefix 2195801 32 247).length=3956 :=
  prefix_length_next 2195801 32 246 3956 0 n2195801_c32_prefix246 n2195801_c32_row246

theorem n2195801_c32_row247 : (rowSolutions 2195801 32 247).length=0 := by decide +kernel
theorem n2195801_c32_prefix248 : (solutionPrefix 2195801 32 248).length=3956 :=
  prefix_length_next 2195801 32 247 3956 0 n2195801_c32_prefix247 n2195801_c32_row247

theorem n2195801_c32_row248 : (rowSolutions 2195801 32 248).length=48 := by decide +kernel
theorem n2195801_c32_prefix249 : (solutionPrefix 2195801 32 249).length=4004 :=
  prefix_length_next 2195801 32 248 3956 48 n2195801_c32_prefix248 n2195801_c32_row248

theorem n2195801_c32_row249 : (rowSolutions 2195801 32 249).length=16 := by decide +kernel
theorem n2195801_c32_prefix250 : (solutionPrefix 2195801 32 250).length=4020 :=
  prefix_length_next 2195801 32 249 4004 16 n2195801_c32_prefix249 n2195801_c32_row249

theorem n2195801_c32_row250 : (rowSolutions 2195801 32 250).length=16 := by decide +kernel
theorem n2195801_c32_prefix251 : (solutionPrefix 2195801 32 251).length=4036 :=
  prefix_length_next 2195801 32 250 4020 16 n2195801_c32_prefix250 n2195801_c32_row250

theorem n2195801_c32_row251 : (rowSolutions 2195801 32 251).length=0 := by decide +kernel
theorem n2195801_c32_prefix252 : (solutionPrefix 2195801 32 252).length=4036 :=
  prefix_length_next 2195801 32 251 4036 0 n2195801_c32_prefix251 n2195801_c32_row251

theorem n2195801_c32_row252 : (rowSolutions 2195801 32 252).length=8 := by decide +kernel
theorem n2195801_c32_prefix253 : (solutionPrefix 2195801 32 253).length=4044 :=
  prefix_length_next 2195801 32 252 4036 8 n2195801_c32_prefix252 n2195801_c32_row252

theorem n2195801_c32_row253 : (rowSolutions 2195801 32 253).length=16 := by decide +kernel
theorem n2195801_c32_prefix254 : (solutionPrefix 2195801 32 254).length=4060 :=
  prefix_length_next 2195801 32 253 4044 16 n2195801_c32_prefix253 n2195801_c32_row253

theorem n2195801_c32_row254 : (rowSolutions 2195801 32 254).length=32 := by decide +kernel
theorem n2195801_c32_prefix255 : (solutionPrefix 2195801 32 255).length=4092 :=
  prefix_length_next 2195801 32 254 4060 32 n2195801_c32_prefix254 n2195801_c32_row254

theorem n2195801_c32_row255 : (rowSolutions 2195801 32 255).length=8 := by decide +kernel
theorem n2195801_c32_prefix256 : (solutionPrefix 2195801 32 256).length=4100 :=
  prefix_length_next 2195801 32 255 4092 8 n2195801_c32_prefix255 n2195801_c32_row255

#print axioms n2195801_c32_prefix256

theorem n2195801_c32_row256 : (rowSolutions 2195801 32 256).length=48 := by decide +kernel
theorem n2195801_c32_prefix257 : (solutionPrefix 2195801 32 257).length=4148 :=
  prefix_length_next 2195801 32 256 4100 48 n2195801_c32_prefix256 n2195801_c32_row256

theorem n2195801_c32_row257 : (rowSolutions 2195801 32 257).length=24 := by decide +kernel
theorem n2195801_c32_prefix258 : (solutionPrefix 2195801 32 258).length=4172 :=
  prefix_length_next 2195801 32 257 4148 24 n2195801_c32_prefix257 n2195801_c32_row257

theorem n2195801_c32_row258 : (rowSolutions 2195801 32 258).length=0 := by decide +kernel
theorem n2195801_c32_prefix259 : (solutionPrefix 2195801 32 259).length=4172 :=
  prefix_length_next 2195801 32 258 4172 0 n2195801_c32_prefix258 n2195801_c32_row258

theorem n2195801_c32_row259 : (rowSolutions 2195801 32 259).length=0 := by decide +kernel
theorem n2195801_c32_prefix260 : (solutionPrefix 2195801 32 260).length=4172 :=
  prefix_length_next 2195801 32 259 4172 0 n2195801_c32_prefix259 n2195801_c32_row259

theorem n2195801_c32_row260 : (rowSolutions 2195801 32 260).length=16 := by decide +kernel
theorem n2195801_c32_prefix261 : (solutionPrefix 2195801 32 261).length=4188 :=
  prefix_length_next 2195801 32 260 4172 16 n2195801_c32_prefix260 n2195801_c32_row260

theorem n2195801_c32_row261 : (rowSolutions 2195801 32 261).length=16 := by decide +kernel
theorem n2195801_c32_prefix262 : (solutionPrefix 2195801 32 262).length=4204 :=
  prefix_length_next 2195801 32 261 4188 16 n2195801_c32_prefix261 n2195801_c32_row261

theorem count2195801_32 : (solutionList 2195801 32).length=4204 := by
  exact solutionList_length_of_prefix 2195801 32 262 4204
    (by decide +kernel) n2195801_c32_prefix262

#print axioms count2195801_32

end CongruentTunnell135
