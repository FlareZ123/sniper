import CongruentTunnellDefinitions135

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace CongruentTunnell135

theorem n2195801_c8_prefix0 : (solutionPrefix 2195801 8 0).length=0 := rfl

theorem n2195801_c8_row0 : (rowSolutions 2195801 8 0).length=4 := by decide +kernel
theorem n2195801_c8_prefix1 : (solutionPrefix 2195801 8 1).length=4 :=
  prefix_length_next 2195801 8 0 0 4 n2195801_c8_prefix0 n2195801_c8_row0

#print axioms n2195801_c8_prefix1

theorem n2195801_c8_row1 : (rowSolutions 2195801 8 1).length=0 := by decide +kernel
theorem n2195801_c8_prefix2 : (solutionPrefix 2195801 8 2).length=4 :=
  prefix_length_next 2195801 8 1 4 0 n2195801_c8_prefix1 n2195801_c8_row1

theorem n2195801_c8_row2 : (rowSolutions 2195801 8 2).length=16 := by decide +kernel
theorem n2195801_c8_prefix3 : (solutionPrefix 2195801 8 3).length=20 :=
  prefix_length_next 2195801 8 2 4 16 n2195801_c8_prefix2 n2195801_c8_row2

theorem n2195801_c8_row3 : (rowSolutions 2195801 8 3).length=8 := by decide +kernel
theorem n2195801_c8_prefix4 : (solutionPrefix 2195801 8 4).length=28 :=
  prefix_length_next 2195801 8 3 20 8 n2195801_c8_prefix3 n2195801_c8_row3

theorem n2195801_c8_row4 : (rowSolutions 2195801 8 4).length=32 := by decide +kernel
theorem n2195801_c8_prefix5 : (solutionPrefix 2195801 8 5).length=60 :=
  prefix_length_next 2195801 8 4 28 32 n2195801_c8_prefix4 n2195801_c8_row4

theorem n2195801_c8_row5 : (rowSolutions 2195801 8 5).length=32 := by decide +kernel
theorem n2195801_c8_prefix6 : (solutionPrefix 2195801 8 6).length=92 :=
  prefix_length_next 2195801 8 5 60 32 n2195801_c8_prefix5 n2195801_c8_row5

theorem n2195801_c8_row6 : (rowSolutions 2195801 8 6).length=0 := by decide +kernel
theorem n2195801_c8_prefix7 : (solutionPrefix 2195801 8 7).length=92 :=
  prefix_length_next 2195801 8 6 92 0 n2195801_c8_prefix6 n2195801_c8_row6

theorem n2195801_c8_row7 : (rowSolutions 2195801 8 7).length=16 := by decide +kernel
theorem n2195801_c8_prefix8 : (solutionPrefix 2195801 8 8).length=108 :=
  prefix_length_next 2195801 8 7 92 16 n2195801_c8_prefix7 n2195801_c8_row7

theorem n2195801_c8_row8 : (rowSolutions 2195801 8 8).length=32 := by decide +kernel
theorem n2195801_c8_prefix9 : (solutionPrefix 2195801 8 9).length=140 :=
  prefix_length_next 2195801 8 8 108 32 n2195801_c8_prefix8 n2195801_c8_row8

theorem n2195801_c8_row9 : (rowSolutions 2195801 8 9).length=0 := by decide +kernel
theorem n2195801_c8_prefix10 : (solutionPrefix 2195801 8 10).length=140 :=
  prefix_length_next 2195801 8 9 140 0 n2195801_c8_prefix9 n2195801_c8_row9

theorem n2195801_c8_row10 : (rowSolutions 2195801 8 10).length=24 := by decide +kernel
theorem n2195801_c8_prefix11 : (solutionPrefix 2195801 8 11).length=164 :=
  prefix_length_next 2195801 8 10 140 24 n2195801_c8_prefix10 n2195801_c8_row10

theorem n2195801_c8_row11 : (rowSolutions 2195801 8 11).length=16 := by decide +kernel
theorem n2195801_c8_prefix12 : (solutionPrefix 2195801 8 12).length=180 :=
  prefix_length_next 2195801 8 11 164 16 n2195801_c8_prefix11 n2195801_c8_row11

theorem n2195801_c8_row12 : (rowSolutions 2195801 8 12).length=16 := by decide +kernel
theorem n2195801_c8_prefix13 : (solutionPrefix 2195801 8 13).length=196 :=
  prefix_length_next 2195801 8 12 180 16 n2195801_c8_prefix12 n2195801_c8_row12

theorem n2195801_c8_row13 : (rowSolutions 2195801 8 13).length=16 := by decide +kernel
theorem n2195801_c8_prefix14 : (solutionPrefix 2195801 8 14).length=212 :=
  prefix_length_next 2195801 8 13 196 16 n2195801_c8_prefix13 n2195801_c8_row13

theorem n2195801_c8_row14 : (rowSolutions 2195801 8 14).length=0 := by decide +kernel
theorem n2195801_c8_prefix15 : (solutionPrefix 2195801 8 15).length=212 :=
  prefix_length_next 2195801 8 14 212 0 n2195801_c8_prefix14 n2195801_c8_row14

theorem n2195801_c8_row15 : (rowSolutions 2195801 8 15).length=16 := by decide +kernel
theorem n2195801_c8_prefix16 : (solutionPrefix 2195801 8 16).length=228 :=
  prefix_length_next 2195801 8 15 212 16 n2195801_c8_prefix15 n2195801_c8_row15

#print axioms n2195801_c8_prefix16

theorem n2195801_c8_row16 : (rowSolutions 2195801 8 16).length=16 := by decide +kernel
theorem n2195801_c8_prefix17 : (solutionPrefix 2195801 8 17).length=244 :=
  prefix_length_next 2195801 8 16 228 16 n2195801_c8_prefix16 n2195801_c8_row16

theorem n2195801_c8_row17 : (rowSolutions 2195801 8 17).length=48 := by decide +kernel
theorem n2195801_c8_prefix18 : (solutionPrefix 2195801 8 18).length=292 :=
  prefix_length_next 2195801 8 17 244 48 n2195801_c8_prefix17 n2195801_c8_row17

theorem n2195801_c8_row18 : (rowSolutions 2195801 8 18).length=8 := by decide +kernel
theorem n2195801_c8_prefix19 : (solutionPrefix 2195801 8 19).length=300 :=
  prefix_length_next 2195801 8 18 292 8 n2195801_c8_prefix18 n2195801_c8_row18

theorem n2195801_c8_row19 : (rowSolutions 2195801 8 19).length=40 := by decide +kernel
theorem n2195801_c8_prefix20 : (solutionPrefix 2195801 8 20).length=340 :=
  prefix_length_next 2195801 8 19 300 40 n2195801_c8_prefix19 n2195801_c8_row19

theorem n2195801_c8_row20 : (rowSolutions 2195801 8 20).length=16 := by decide +kernel
theorem n2195801_c8_prefix21 : (solutionPrefix 2195801 8 21).length=356 :=
  prefix_length_next 2195801 8 20 340 16 n2195801_c8_prefix20 n2195801_c8_row20

theorem n2195801_c8_row21 : (rowSolutions 2195801 8 21).length=8 := by decide +kernel
theorem n2195801_c8_prefix22 : (solutionPrefix 2195801 8 22).length=364 :=
  prefix_length_next 2195801 8 21 356 8 n2195801_c8_prefix21 n2195801_c8_row21

theorem n2195801_c8_row22 : (rowSolutions 2195801 8 22).length=32 := by decide +kernel
theorem n2195801_c8_prefix23 : (solutionPrefix 2195801 8 23).length=396 :=
  prefix_length_next 2195801 8 22 364 32 n2195801_c8_prefix22 n2195801_c8_row22

theorem n2195801_c8_row23 : (rowSolutions 2195801 8 23).length=32 := by decide +kernel
theorem n2195801_c8_prefix24 : (solutionPrefix 2195801 8 24).length=428 :=
  prefix_length_next 2195801 8 23 396 32 n2195801_c8_prefix23 n2195801_c8_row23

theorem n2195801_c8_row24 : (rowSolutions 2195801 8 24).length=8 := by decide +kernel
theorem n2195801_c8_prefix25 : (solutionPrefix 2195801 8 25).length=436 :=
  prefix_length_next 2195801 8 24 428 8 n2195801_c8_prefix24 n2195801_c8_row24

theorem n2195801_c8_row25 : (rowSolutions 2195801 8 25).length=0 := by decide +kernel
theorem n2195801_c8_prefix26 : (solutionPrefix 2195801 8 26).length=436 :=
  prefix_length_next 2195801 8 25 436 0 n2195801_c8_prefix25 n2195801_c8_row25

theorem n2195801_c8_row26 : (rowSolutions 2195801 8 26).length=0 := by decide +kernel
theorem n2195801_c8_prefix27 : (solutionPrefix 2195801 8 27).length=436 :=
  prefix_length_next 2195801 8 26 436 0 n2195801_c8_prefix26 n2195801_c8_row26

theorem n2195801_c8_row27 : (rowSolutions 2195801 8 27).length=32 := by decide +kernel
theorem n2195801_c8_prefix28 : (solutionPrefix 2195801 8 28).length=468 :=
  prefix_length_next 2195801 8 27 436 32 n2195801_c8_prefix27 n2195801_c8_row27

theorem n2195801_c8_row28 : (rowSolutions 2195801 8 28).length=0 := by decide +kernel
theorem n2195801_c8_prefix29 : (solutionPrefix 2195801 8 29).length=468 :=
  prefix_length_next 2195801 8 28 468 0 n2195801_c8_prefix28 n2195801_c8_row28

theorem n2195801_c8_row29 : (rowSolutions 2195801 8 29).length=32 := by decide +kernel
theorem n2195801_c8_prefix30 : (solutionPrefix 2195801 8 30).length=500 :=
  prefix_length_next 2195801 8 29 468 32 n2195801_c8_prefix29 n2195801_c8_row29

theorem n2195801_c8_row30 : (rowSolutions 2195801 8 30).length=0 := by decide +kernel
theorem n2195801_c8_prefix31 : (solutionPrefix 2195801 8 31).length=500 :=
  prefix_length_next 2195801 8 30 500 0 n2195801_c8_prefix30 n2195801_c8_row30

theorem n2195801_c8_row31 : (rowSolutions 2195801 8 31).length=16 := by decide +kernel
theorem n2195801_c8_prefix32 : (solutionPrefix 2195801 8 32).length=516 :=
  prefix_length_next 2195801 8 31 500 16 n2195801_c8_prefix31 n2195801_c8_row31

#print axioms n2195801_c8_prefix32

theorem n2195801_c8_row32 : (rowSolutions 2195801 8 32).length=16 := by decide +kernel
theorem n2195801_c8_prefix33 : (solutionPrefix 2195801 8 33).length=532 :=
  prefix_length_next 2195801 8 32 516 16 n2195801_c8_prefix32 n2195801_c8_row32

theorem n2195801_c8_row33 : (rowSolutions 2195801 8 33).length=0 := by decide +kernel
theorem n2195801_c8_prefix34 : (solutionPrefix 2195801 8 34).length=532 :=
  prefix_length_next 2195801 8 33 532 0 n2195801_c8_prefix33 n2195801_c8_row33

theorem n2195801_c8_row34 : (rowSolutions 2195801 8 34).length=16 := by decide +kernel
theorem n2195801_c8_prefix35 : (solutionPrefix 2195801 8 35).length=548 :=
  prefix_length_next 2195801 8 34 532 16 n2195801_c8_prefix34 n2195801_c8_row34

theorem n2195801_c8_row35 : (rowSolutions 2195801 8 35).length=32 := by decide +kernel
theorem n2195801_c8_prefix36 : (solutionPrefix 2195801 8 36).length=580 :=
  prefix_length_next 2195801 8 35 548 32 n2195801_c8_prefix35 n2195801_c8_row35

theorem n2195801_c8_row36 : (rowSolutions 2195801 8 36).length=8 := by decide +kernel
theorem n2195801_c8_prefix37 : (solutionPrefix 2195801 8 37).length=588 :=
  prefix_length_next 2195801 8 36 580 8 n2195801_c8_prefix36 n2195801_c8_row36

theorem n2195801_c8_row37 : (rowSolutions 2195801 8 37).length=0 := by decide +kernel
theorem n2195801_c8_prefix38 : (solutionPrefix 2195801 8 38).length=588 :=
  prefix_length_next 2195801 8 37 588 0 n2195801_c8_prefix37 n2195801_c8_row37

theorem n2195801_c8_row38 : (rowSolutions 2195801 8 38).length=0 := by decide +kernel
theorem n2195801_c8_prefix39 : (solutionPrefix 2195801 8 39).length=588 :=
  prefix_length_next 2195801 8 38 588 0 n2195801_c8_prefix38 n2195801_c8_row38

theorem n2195801_c8_row39 : (rowSolutions 2195801 8 39).length=16 := by decide +kernel
theorem n2195801_c8_prefix40 : (solutionPrefix 2195801 8 40).length=604 :=
  prefix_length_next 2195801 8 39 588 16 n2195801_c8_prefix39 n2195801_c8_row39

theorem n2195801_c8_row40 : (rowSolutions 2195801 8 40).length=16 := by decide +kernel
theorem n2195801_c8_prefix41 : (solutionPrefix 2195801 8 41).length=620 :=
  prefix_length_next 2195801 8 40 604 16 n2195801_c8_prefix40 n2195801_c8_row40

theorem n2195801_c8_row41 : (rowSolutions 2195801 8 41).length=16 := by decide +kernel
theorem n2195801_c8_prefix42 : (solutionPrefix 2195801 8 42).length=636 :=
  prefix_length_next 2195801 8 41 620 16 n2195801_c8_prefix41 n2195801_c8_row41

theorem n2195801_c8_row42 : (rowSolutions 2195801 8 42).length=8 := by decide +kernel
theorem n2195801_c8_prefix43 : (solutionPrefix 2195801 8 43).length=644 :=
  prefix_length_next 2195801 8 42 636 8 n2195801_c8_prefix42 n2195801_c8_row42

theorem n2195801_c8_row43 : (rowSolutions 2195801 8 43).length=16 := by decide +kernel
theorem n2195801_c8_prefix44 : (solutionPrefix 2195801 8 44).length=660 :=
  prefix_length_next 2195801 8 43 644 16 n2195801_c8_prefix43 n2195801_c8_row43

theorem n2195801_c8_row44 : (rowSolutions 2195801 8 44).length=24 := by decide +kernel
theorem n2195801_c8_prefix45 : (solutionPrefix 2195801 8 45).length=684 :=
  prefix_length_next 2195801 8 44 660 24 n2195801_c8_prefix44 n2195801_c8_row44

theorem n2195801_c8_row45 : (rowSolutions 2195801 8 45).length=16 := by decide +kernel
theorem n2195801_c8_prefix46 : (solutionPrefix 2195801 8 46).length=700 :=
  prefix_length_next 2195801 8 45 684 16 n2195801_c8_prefix45 n2195801_c8_row45

theorem n2195801_c8_row46 : (rowSolutions 2195801 8 46).length=0 := by decide +kernel
theorem n2195801_c8_prefix47 : (solutionPrefix 2195801 8 47).length=700 :=
  prefix_length_next 2195801 8 46 700 0 n2195801_c8_prefix46 n2195801_c8_row46

theorem n2195801_c8_row47 : (rowSolutions 2195801 8 47).length=16 := by decide +kernel
theorem n2195801_c8_prefix48 : (solutionPrefix 2195801 8 48).length=716 :=
  prefix_length_next 2195801 8 47 700 16 n2195801_c8_prefix47 n2195801_c8_row47

theorem n2195801_c8_row48 : (rowSolutions 2195801 8 48).length=0 := by decide +kernel
theorem n2195801_c8_prefix49 : (solutionPrefix 2195801 8 49).length=716 :=
  prefix_length_next 2195801 8 48 716 0 n2195801_c8_prefix48 n2195801_c8_row48

theorem n2195801_c8_row49 : (rowSolutions 2195801 8 49).length=16 := by decide +kernel
theorem n2195801_c8_prefix50 : (solutionPrefix 2195801 8 50).length=732 :=
  prefix_length_next 2195801 8 49 716 16 n2195801_c8_prefix49 n2195801_c8_row49

theorem n2195801_c8_row50 : (rowSolutions 2195801 8 50).length=0 := by decide +kernel
theorem n2195801_c8_prefix51 : (solutionPrefix 2195801 8 51).length=732 :=
  prefix_length_next 2195801 8 50 732 0 n2195801_c8_prefix50 n2195801_c8_row50

theorem n2195801_c8_row51 : (rowSolutions 2195801 8 51).length=16 := by decide +kernel
theorem n2195801_c8_prefix52 : (solutionPrefix 2195801 8 52).length=748 :=
  prefix_length_next 2195801 8 51 732 16 n2195801_c8_prefix51 n2195801_c8_row51

theorem n2195801_c8_row52 : (rowSolutions 2195801 8 52).length=16 := by decide +kernel
theorem n2195801_c8_prefix53 : (solutionPrefix 2195801 8 53).length=764 :=
  prefix_length_next 2195801 8 52 748 16 n2195801_c8_prefix52 n2195801_c8_row52

theorem n2195801_c8_row53 : (rowSolutions 2195801 8 53).length=48 := by decide +kernel
theorem n2195801_c8_prefix54 : (solutionPrefix 2195801 8 54).length=812 :=
  prefix_length_next 2195801 8 53 764 48 n2195801_c8_prefix53 n2195801_c8_row53

theorem n2195801_c8_row54 : (rowSolutions 2195801 8 54).length=8 := by decide +kernel
theorem n2195801_c8_prefix55 : (solutionPrefix 2195801 8 55).length=820 :=
  prefix_length_next 2195801 8 54 812 8 n2195801_c8_prefix54 n2195801_c8_row54

theorem n2195801_c8_row55 : (rowSolutions 2195801 8 55).length=0 := by decide +kernel
theorem n2195801_c8_prefix56 : (solutionPrefix 2195801 8 56).length=820 :=
  prefix_length_next 2195801 8 55 820 0 n2195801_c8_prefix55 n2195801_c8_row55

theorem n2195801_c8_row56 : (rowSolutions 2195801 8 56).length=0 := by decide +kernel
theorem n2195801_c8_prefix57 : (solutionPrefix 2195801 8 57).length=820 :=
  prefix_length_next 2195801 8 56 820 0 n2195801_c8_prefix56 n2195801_c8_row56

theorem n2195801_c8_row57 : (rowSolutions 2195801 8 57).length=0 := by decide +kernel
theorem n2195801_c8_prefix58 : (solutionPrefix 2195801 8 58).length=820 :=
  prefix_length_next 2195801 8 57 820 0 n2195801_c8_prefix57 n2195801_c8_row57

theorem n2195801_c8_row58 : (rowSolutions 2195801 8 58).length=16 := by decide +kernel
theorem n2195801_c8_prefix59 : (solutionPrefix 2195801 8 59).length=836 :=
  prefix_length_next 2195801 8 58 820 16 n2195801_c8_prefix58 n2195801_c8_row58

theorem n2195801_c8_row59 : (rowSolutions 2195801 8 59).length=0 := by decide +kernel
theorem n2195801_c8_prefix60 : (solutionPrefix 2195801 8 60).length=836 :=
  prefix_length_next 2195801 8 59 836 0 n2195801_c8_prefix59 n2195801_c8_row59

theorem n2195801_c8_row60 : (rowSolutions 2195801 8 60).length=0 := by decide +kernel
theorem n2195801_c8_prefix61 : (solutionPrefix 2195801 8 61).length=836 :=
  prefix_length_next 2195801 8 60 836 0 n2195801_c8_prefix60 n2195801_c8_row60

theorem n2195801_c8_row61 : (rowSolutions 2195801 8 61).length=16 := by decide +kernel
theorem n2195801_c8_prefix62 : (solutionPrefix 2195801 8 62).length=852 :=
  prefix_length_next 2195801 8 61 836 16 n2195801_c8_prefix61 n2195801_c8_row61

theorem n2195801_c8_row62 : (rowSolutions 2195801 8 62).length=40 := by decide +kernel
theorem n2195801_c8_prefix63 : (solutionPrefix 2195801 8 63).length=892 :=
  prefix_length_next 2195801 8 62 852 40 n2195801_c8_prefix62 n2195801_c8_row62

theorem n2195801_c8_row63 : (rowSolutions 2195801 8 63).length=16 := by decide +kernel
theorem n2195801_c8_prefix64 : (solutionPrefix 2195801 8 64).length=908 :=
  prefix_length_next 2195801 8 63 892 16 n2195801_c8_prefix63 n2195801_c8_row63

#print axioms n2195801_c8_prefix64

theorem n2195801_c8_row64 : (rowSolutions 2195801 8 64).length=0 := by decide +kernel
theorem n2195801_c8_prefix65 : (solutionPrefix 2195801 8 65).length=908 :=
  prefix_length_next 2195801 8 64 908 0 n2195801_c8_prefix64 n2195801_c8_row64

theorem n2195801_c8_row65 : (rowSolutions 2195801 8 65).length=32 := by decide +kernel
theorem n2195801_c8_prefix66 : (solutionPrefix 2195801 8 66).length=940 :=
  prefix_length_next 2195801 8 65 908 32 n2195801_c8_prefix65 n2195801_c8_row65

theorem n2195801_c8_row66 : (rowSolutions 2195801 8 66).length=8 := by decide +kernel
theorem n2195801_c8_prefix67 : (solutionPrefix 2195801 8 67).length=948 :=
  prefix_length_next 2195801 8 66 940 8 n2195801_c8_prefix66 n2195801_c8_row66

theorem n2195801_c8_row67 : (rowSolutions 2195801 8 67).length=0 := by decide +kernel
theorem n2195801_c8_prefix68 : (solutionPrefix 2195801 8 68).length=948 :=
  prefix_length_next 2195801 8 67 948 0 n2195801_c8_prefix67 n2195801_c8_row67

theorem n2195801_c8_row68 : (rowSolutions 2195801 8 68).length=0 := by decide +kernel
theorem n2195801_c8_prefix69 : (solutionPrefix 2195801 8 69).length=948 :=
  prefix_length_next 2195801 8 68 948 0 n2195801_c8_prefix68 n2195801_c8_row68

theorem n2195801_c8_row69 : (rowSolutions 2195801 8 69).length=0 := by decide +kernel
theorem n2195801_c8_prefix70 : (solutionPrefix 2195801 8 70).length=948 :=
  prefix_length_next 2195801 8 69 948 0 n2195801_c8_prefix69 n2195801_c8_row69

theorem n2195801_c8_row70 : (rowSolutions 2195801 8 70).length=32 := by decide +kernel
theorem n2195801_c8_prefix71 : (solutionPrefix 2195801 8 71).length=980 :=
  prefix_length_next 2195801 8 70 948 32 n2195801_c8_prefix70 n2195801_c8_row70

theorem n2195801_c8_row71 : (rowSolutions 2195801 8 71).length=48 := by decide +kernel
theorem n2195801_c8_prefix72 : (solutionPrefix 2195801 8 72).length=1028 :=
  prefix_length_next 2195801 8 71 980 48 n2195801_c8_prefix71 n2195801_c8_row71

theorem n2195801_c8_row72 : (rowSolutions 2195801 8 72).length=8 := by decide +kernel
theorem n2195801_c8_prefix73 : (solutionPrefix 2195801 8 73).length=1036 :=
  prefix_length_next 2195801 8 72 1028 8 n2195801_c8_prefix72 n2195801_c8_row72

theorem n2195801_c8_row73 : (rowSolutions 2195801 8 73).length=64 := by decide +kernel
theorem n2195801_c8_prefix74 : (solutionPrefix 2195801 8 74).length=1100 :=
  prefix_length_next 2195801 8 73 1036 64 n2195801_c8_prefix73 n2195801_c8_row73

theorem n2195801_c8_row74 : (rowSolutions 2195801 8 74).length=16 := by decide +kernel
theorem n2195801_c8_prefix75 : (solutionPrefix 2195801 8 75).length=1116 :=
  prefix_length_next 2195801 8 74 1100 16 n2195801_c8_prefix74 n2195801_c8_row74

theorem n2195801_c8_row75 : (rowSolutions 2195801 8 75).length=8 := by decide +kernel
theorem n2195801_c8_prefix76 : (solutionPrefix 2195801 8 76).length=1124 :=
  prefix_length_next 2195801 8 75 1116 8 n2195801_c8_prefix75 n2195801_c8_row75

theorem n2195801_c8_row76 : (rowSolutions 2195801 8 76).length=16 := by decide +kernel
theorem n2195801_c8_prefix77 : (solutionPrefix 2195801 8 77).length=1140 :=
  prefix_length_next 2195801 8 76 1124 16 n2195801_c8_prefix76 n2195801_c8_row76

theorem n2195801_c8_row77 : (rowSolutions 2195801 8 77).length=16 := by decide +kernel
theorem n2195801_c8_prefix78 : (solutionPrefix 2195801 8 78).length=1156 :=
  prefix_length_next 2195801 8 77 1140 16 n2195801_c8_prefix77 n2195801_c8_row77

theorem n2195801_c8_row78 : (rowSolutions 2195801 8 78).length=16 := by decide +kernel
theorem n2195801_c8_prefix79 : (solutionPrefix 2195801 8 79).length=1172 :=
  prefix_length_next 2195801 8 78 1156 16 n2195801_c8_prefix78 n2195801_c8_row78

theorem n2195801_c8_row79 : (rowSolutions 2195801 8 79).length=32 := by decide +kernel
theorem n2195801_c8_prefix80 : (solutionPrefix 2195801 8 80).length=1204 :=
  prefix_length_next 2195801 8 79 1172 32 n2195801_c8_prefix79 n2195801_c8_row79

theorem n2195801_c8_row80 : (rowSolutions 2195801 8 80).length=96 := by decide +kernel
theorem n2195801_c8_prefix81 : (solutionPrefix 2195801 8 81).length=1300 :=
  prefix_length_next 2195801 8 80 1204 96 n2195801_c8_prefix80 n2195801_c8_row80

theorem n2195801_c8_row81 : (rowSolutions 2195801 8 81).length=8 := by decide +kernel
theorem n2195801_c8_prefix82 : (solutionPrefix 2195801 8 82).length=1308 :=
  prefix_length_next 2195801 8 81 1300 8 n2195801_c8_prefix81 n2195801_c8_row81

theorem n2195801_c8_row82 : (rowSolutions 2195801 8 82).length=24 := by decide +kernel
theorem n2195801_c8_prefix83 : (solutionPrefix 2195801 8 83).length=1332 :=
  prefix_length_next 2195801 8 82 1308 24 n2195801_c8_prefix82 n2195801_c8_row82

theorem n2195801_c8_row83 : (rowSolutions 2195801 8 83).length=16 := by decide +kernel
theorem n2195801_c8_prefix84 : (solutionPrefix 2195801 8 84).length=1348 :=
  prefix_length_next 2195801 8 83 1332 16 n2195801_c8_prefix83 n2195801_c8_row83

theorem n2195801_c8_row84 : (rowSolutions 2195801 8 84).length=8 := by decide +kernel
theorem n2195801_c8_prefix85 : (solutionPrefix 2195801 8 85).length=1356 :=
  prefix_length_next 2195801 8 84 1348 8 n2195801_c8_prefix84 n2195801_c8_row84

theorem n2195801_c8_row85 : (rowSolutions 2195801 8 85).length=0 := by decide +kernel
theorem n2195801_c8_prefix86 : (solutionPrefix 2195801 8 86).length=1356 :=
  prefix_length_next 2195801 8 85 1356 0 n2195801_c8_prefix85 n2195801_c8_row85

theorem n2195801_c8_row86 : (rowSolutions 2195801 8 86).length=0 := by decide +kernel
theorem n2195801_c8_prefix87 : (solutionPrefix 2195801 8 87).length=1356 :=
  prefix_length_next 2195801 8 86 1356 0 n2195801_c8_prefix86 n2195801_c8_row86

theorem n2195801_c8_row87 : (rowSolutions 2195801 8 87).length=0 := by decide +kernel
theorem n2195801_c8_prefix88 : (solutionPrefix 2195801 8 88).length=1356 :=
  prefix_length_next 2195801 8 87 1356 0 n2195801_c8_prefix87 n2195801_c8_row87

theorem n2195801_c8_row88 : (rowSolutions 2195801 8 88).length=0 := by decide +kernel
theorem n2195801_c8_prefix89 : (solutionPrefix 2195801 8 89).length=1356 :=
  prefix_length_next 2195801 8 88 1356 0 n2195801_c8_prefix88 n2195801_c8_row88

theorem n2195801_c8_row89 : (rowSolutions 2195801 8 89).length=32 := by decide +kernel
theorem n2195801_c8_prefix90 : (solutionPrefix 2195801 8 90).length=1388 :=
  prefix_length_next 2195801 8 89 1356 32 n2195801_c8_prefix89 n2195801_c8_row89

theorem n2195801_c8_row90 : (rowSolutions 2195801 8 90).length=16 := by decide +kernel
theorem n2195801_c8_prefix91 : (solutionPrefix 2195801 8 91).length=1404 :=
  prefix_length_next 2195801 8 90 1388 16 n2195801_c8_prefix90 n2195801_c8_row90

theorem n2195801_c8_row91 : (rowSolutions 2195801 8 91).length=0 := by decide +kernel
theorem n2195801_c8_prefix92 : (solutionPrefix 2195801 8 92).length=1404 :=
  prefix_length_next 2195801 8 91 1404 0 n2195801_c8_prefix91 n2195801_c8_row91

theorem n2195801_c8_row92 : (rowSolutions 2195801 8 92).length=0 := by decide +kernel
theorem n2195801_c8_prefix93 : (solutionPrefix 2195801 8 93).length=1404 :=
  prefix_length_next 2195801 8 92 1404 0 n2195801_c8_prefix92 n2195801_c8_row92

theorem n2195801_c8_row93 : (rowSolutions 2195801 8 93).length=0 := by decide +kernel
theorem n2195801_c8_prefix94 : (solutionPrefix 2195801 8 94).length=1404 :=
  prefix_length_next 2195801 8 93 1404 0 n2195801_c8_prefix93 n2195801_c8_row93

theorem n2195801_c8_row94 : (rowSolutions 2195801 8 94).length=16 := by decide +kernel
theorem n2195801_c8_prefix95 : (solutionPrefix 2195801 8 95).length=1420 :=
  prefix_length_next 2195801 8 94 1404 16 n2195801_c8_prefix94 n2195801_c8_row94

theorem n2195801_c8_row95 : (rowSolutions 2195801 8 95).length=0 := by decide +kernel
theorem n2195801_c8_prefix96 : (solutionPrefix 2195801 8 96).length=1420 :=
  prefix_length_next 2195801 8 95 1420 0 n2195801_c8_prefix95 n2195801_c8_row95

theorem n2195801_c8_row96 : (rowSolutions 2195801 8 96).length=8 := by decide +kernel
theorem n2195801_c8_prefix97 : (solutionPrefix 2195801 8 97).length=1428 :=
  prefix_length_next 2195801 8 96 1420 8 n2195801_c8_prefix96 n2195801_c8_row96

theorem n2195801_c8_row97 : (rowSolutions 2195801 8 97).length=32 := by decide +kernel
theorem n2195801_c8_prefix98 : (solutionPrefix 2195801 8 98).length=1460 :=
  prefix_length_next 2195801 8 97 1428 32 n2195801_c8_prefix97 n2195801_c8_row97

theorem n2195801_c8_row98 : (rowSolutions 2195801 8 98).length=24 := by decide +kernel
theorem n2195801_c8_prefix99 : (solutionPrefix 2195801 8 99).length=1484 :=
  prefix_length_next 2195801 8 98 1460 24 n2195801_c8_prefix98 n2195801_c8_row98

theorem n2195801_c8_row99 : (rowSolutions 2195801 8 99).length=0 := by decide +kernel
theorem n2195801_c8_prefix100 : (solutionPrefix 2195801 8 100).length=1484 :=
  prefix_length_next 2195801 8 99 1484 0 n2195801_c8_prefix99 n2195801_c8_row99

theorem n2195801_c8_row100 : (rowSolutions 2195801 8 100).length=48 := by decide +kernel
theorem n2195801_c8_prefix101 : (solutionPrefix 2195801 8 101).length=1532 :=
  prefix_length_next 2195801 8 100 1484 48 n2195801_c8_prefix100 n2195801_c8_row100

theorem n2195801_c8_row101 : (rowSolutions 2195801 8 101).length=16 := by decide +kernel
theorem n2195801_c8_prefix102 : (solutionPrefix 2195801 8 102).length=1548 :=
  prefix_length_next 2195801 8 101 1532 16 n2195801_c8_prefix101 n2195801_c8_row101

theorem n2195801_c8_row102 : (rowSolutions 2195801 8 102).length=8 := by decide +kernel
theorem n2195801_c8_prefix103 : (solutionPrefix 2195801 8 103).length=1556 :=
  prefix_length_next 2195801 8 102 1548 8 n2195801_c8_prefix102 n2195801_c8_row102

theorem n2195801_c8_row103 : (rowSolutions 2195801 8 103).length=16 := by decide +kernel
theorem n2195801_c8_prefix104 : (solutionPrefix 2195801 8 104).length=1572 :=
  prefix_length_next 2195801 8 103 1556 16 n2195801_c8_prefix103 n2195801_c8_row103

theorem n2195801_c8_row104 : (rowSolutions 2195801 8 104).length=32 := by decide +kernel
theorem n2195801_c8_prefix105 : (solutionPrefix 2195801 8 105).length=1604 :=
  prefix_length_next 2195801 8 104 1572 32 n2195801_c8_prefix104 n2195801_c8_row104

theorem n2195801_c8_row105 : (rowSolutions 2195801 8 105).length=8 := by decide +kernel
theorem n2195801_c8_prefix106 : (solutionPrefix 2195801 8 106).length=1612 :=
  prefix_length_next 2195801 8 105 1604 8 n2195801_c8_prefix105 n2195801_c8_row105

theorem n2195801_c8_row106 : (rowSolutions 2195801 8 106).length=32 := by decide +kernel
theorem n2195801_c8_prefix107 : (solutionPrefix 2195801 8 107).length=1644 :=
  prefix_length_next 2195801 8 106 1612 32 n2195801_c8_prefix106 n2195801_c8_row106

theorem n2195801_c8_row107 : (rowSolutions 2195801 8 107).length=72 := by decide +kernel
theorem n2195801_c8_prefix108 : (solutionPrefix 2195801 8 108).length=1716 :=
  prefix_length_next 2195801 8 107 1644 72 n2195801_c8_prefix107 n2195801_c8_row107

theorem n2195801_c8_row108 : (rowSolutions 2195801 8 108).length=8 := by decide +kernel
theorem n2195801_c8_prefix109 : (solutionPrefix 2195801 8 109).length=1724 :=
  prefix_length_next 2195801 8 108 1716 8 n2195801_c8_prefix108 n2195801_c8_row108

theorem n2195801_c8_row109 : (rowSolutions 2195801 8 109).length=24 := by decide +kernel
theorem n2195801_c8_prefix110 : (solutionPrefix 2195801 8 110).length=1748 :=
  prefix_length_next 2195801 8 109 1724 24 n2195801_c8_prefix109 n2195801_c8_row109

theorem n2195801_c8_row110 : (rowSolutions 2195801 8 110).length=32 := by decide +kernel
theorem n2195801_c8_prefix111 : (solutionPrefix 2195801 8 111).length=1780 :=
  prefix_length_next 2195801 8 110 1748 32 n2195801_c8_prefix110 n2195801_c8_row110

theorem n2195801_c8_row111 : (rowSolutions 2195801 8 111).length=16 := by decide +kernel
theorem n2195801_c8_prefix112 : (solutionPrefix 2195801 8 112).length=1796 :=
  prefix_length_next 2195801 8 111 1780 16 n2195801_c8_prefix111 n2195801_c8_row111

theorem n2195801_c8_row112 : (rowSolutions 2195801 8 112).length=16 := by decide +kernel
theorem n2195801_c8_prefix113 : (solutionPrefix 2195801 8 113).length=1812 :=
  prefix_length_next 2195801 8 112 1796 16 n2195801_c8_prefix112 n2195801_c8_row112

theorem n2195801_c8_row113 : (rowSolutions 2195801 8 113).length=0 := by decide +kernel
theorem n2195801_c8_prefix114 : (solutionPrefix 2195801 8 114).length=1812 :=
  prefix_length_next 2195801 8 113 1812 0 n2195801_c8_prefix113 n2195801_c8_row113

theorem n2195801_c8_row114 : (rowSolutions 2195801 8 114).length=16 := by decide +kernel
theorem n2195801_c8_prefix115 : (solutionPrefix 2195801 8 115).length=1828 :=
  prefix_length_next 2195801 8 114 1812 16 n2195801_c8_prefix114 n2195801_c8_row114

theorem n2195801_c8_row115 : (rowSolutions 2195801 8 115).length=0 := by decide +kernel
theorem n2195801_c8_prefix116 : (solutionPrefix 2195801 8 116).length=1828 :=
  prefix_length_next 2195801 8 115 1828 0 n2195801_c8_prefix115 n2195801_c8_row115

theorem n2195801_c8_row116 : (rowSolutions 2195801 8 116).length=32 := by decide +kernel
theorem n2195801_c8_prefix117 : (solutionPrefix 2195801 8 117).length=1860 :=
  prefix_length_next 2195801 8 116 1828 32 n2195801_c8_prefix116 n2195801_c8_row116

theorem n2195801_c8_row117 : (rowSolutions 2195801 8 117).length=0 := by decide +kernel
theorem n2195801_c8_prefix118 : (solutionPrefix 2195801 8 118).length=1860 :=
  prefix_length_next 2195801 8 117 1860 0 n2195801_c8_prefix117 n2195801_c8_row117

theorem n2195801_c8_row118 : (rowSolutions 2195801 8 118).length=24 := by decide +kernel
theorem n2195801_c8_prefix119 : (solutionPrefix 2195801 8 119).length=1884 :=
  prefix_length_next 2195801 8 118 1860 24 n2195801_c8_prefix118 n2195801_c8_row118

theorem n2195801_c8_row119 : (rowSolutions 2195801 8 119).length=32 := by decide +kernel
theorem n2195801_c8_prefix120 : (solutionPrefix 2195801 8 120).length=1916 :=
  prefix_length_next 2195801 8 119 1884 32 n2195801_c8_prefix119 n2195801_c8_row119

theorem n2195801_c8_row120 : (rowSolutions 2195801 8 120).length=16 := by decide +kernel
theorem n2195801_c8_prefix121 : (solutionPrefix 2195801 8 121).length=1932 :=
  prefix_length_next 2195801 8 120 1916 16 n2195801_c8_prefix120 n2195801_c8_row120

theorem n2195801_c8_row121 : (rowSolutions 2195801 8 121).length=32 := by decide +kernel
theorem n2195801_c8_prefix122 : (solutionPrefix 2195801 8 122).length=1964 :=
  prefix_length_next 2195801 8 121 1932 32 n2195801_c8_prefix121 n2195801_c8_row121

theorem n2195801_c8_row122 : (rowSolutions 2195801 8 122).length=32 := by decide +kernel
theorem n2195801_c8_prefix123 : (solutionPrefix 2195801 8 123).length=1996 :=
  prefix_length_next 2195801 8 122 1964 32 n2195801_c8_prefix122 n2195801_c8_row122

theorem n2195801_c8_row123 : (rowSolutions 2195801 8 123).length=16 := by decide +kernel
theorem n2195801_c8_prefix124 : (solutionPrefix 2195801 8 124).length=2012 :=
  prefix_length_next 2195801 8 123 1996 16 n2195801_c8_prefix123 n2195801_c8_row123

theorem n2195801_c8_row124 : (rowSolutions 2195801 8 124).length=64 := by decide +kernel
theorem n2195801_c8_prefix125 : (solutionPrefix 2195801 8 125).length=2076 :=
  prefix_length_next 2195801 8 124 2012 64 n2195801_c8_prefix124 n2195801_c8_row124

theorem n2195801_c8_row125 : (rowSolutions 2195801 8 125).length=24 := by decide +kernel
theorem n2195801_c8_prefix126 : (solutionPrefix 2195801 8 126).length=2100 :=
  prefix_length_next 2195801 8 125 2076 24 n2195801_c8_prefix125 n2195801_c8_row125

theorem n2195801_c8_row126 : (rowSolutions 2195801 8 126).length=0 := by decide +kernel
theorem n2195801_c8_prefix127 : (solutionPrefix 2195801 8 127).length=2100 :=
  prefix_length_next 2195801 8 126 2100 0 n2195801_c8_prefix126 n2195801_c8_row126

theorem n2195801_c8_row127 : (rowSolutions 2195801 8 127).length=64 := by decide +kernel
theorem n2195801_c8_prefix128 : (solutionPrefix 2195801 8 128).length=2164 :=
  prefix_length_next 2195801 8 127 2100 64 n2195801_c8_prefix127 n2195801_c8_row127

#print axioms n2195801_c8_prefix128

theorem n2195801_c8_row128 : (rowSolutions 2195801 8 128).length=0 := by decide +kernel
theorem n2195801_c8_prefix129 : (solutionPrefix 2195801 8 129).length=2164 :=
  prefix_length_next 2195801 8 128 2164 0 n2195801_c8_prefix128 n2195801_c8_row128

theorem n2195801_c8_row129 : (rowSolutions 2195801 8 129).length=8 := by decide +kernel
theorem n2195801_c8_prefix130 : (solutionPrefix 2195801 8 130).length=2172 :=
  prefix_length_next 2195801 8 129 2164 8 n2195801_c8_prefix129 n2195801_c8_row129

theorem n2195801_c8_row130 : (rowSolutions 2195801 8 130).length=0 := by decide +kernel
theorem n2195801_c8_prefix131 : (solutionPrefix 2195801 8 131).length=2172 :=
  prefix_length_next 2195801 8 130 2172 0 n2195801_c8_prefix130 n2195801_c8_row130

theorem n2195801_c8_row131 : (rowSolutions 2195801 8 131).length=0 := by decide +kernel
theorem n2195801_c8_prefix132 : (solutionPrefix 2195801 8 132).length=2172 :=
  prefix_length_next 2195801 8 131 2172 0 n2195801_c8_prefix131 n2195801_c8_row131

theorem n2195801_c8_row132 : (rowSolutions 2195801 8 132).length=8 := by decide +kernel
theorem n2195801_c8_prefix133 : (solutionPrefix 2195801 8 133).length=2180 :=
  prefix_length_next 2195801 8 132 2172 8 n2195801_c8_prefix132 n2195801_c8_row132

theorem n2195801_c8_row133 : (rowSolutions 2195801 8 133).length=32 := by decide +kernel
theorem n2195801_c8_prefix134 : (solutionPrefix 2195801 8 134).length=2212 :=
  prefix_length_next 2195801 8 133 2180 32 n2195801_c8_prefix133 n2195801_c8_row133

theorem n2195801_c8_row134 : (rowSolutions 2195801 8 134).length=48 := by decide +kernel
theorem n2195801_c8_prefix135 : (solutionPrefix 2195801 8 135).length=2260 :=
  prefix_length_next 2195801 8 134 2212 48 n2195801_c8_prefix134 n2195801_c8_row134

theorem n2195801_c8_row135 : (rowSolutions 2195801 8 135).length=16 := by decide +kernel
theorem n2195801_c8_prefix136 : (solutionPrefix 2195801 8 136).length=2276 :=
  prefix_length_next 2195801 8 135 2260 16 n2195801_c8_prefix135 n2195801_c8_row135

theorem n2195801_c8_row136 : (rowSolutions 2195801 8 136).length=24 := by decide +kernel
theorem n2195801_c8_prefix137 : (solutionPrefix 2195801 8 137).length=2300 :=
  prefix_length_next 2195801 8 136 2276 24 n2195801_c8_prefix136 n2195801_c8_row136

theorem n2195801_c8_row137 : (rowSolutions 2195801 8 137).length=16 := by decide +kernel
theorem n2195801_c8_prefix138 : (solutionPrefix 2195801 8 138).length=2316 :=
  prefix_length_next 2195801 8 137 2300 16 n2195801_c8_prefix137 n2195801_c8_row137

theorem n2195801_c8_row138 : (rowSolutions 2195801 8 138).length=8 := by decide +kernel
theorem n2195801_c8_prefix139 : (solutionPrefix 2195801 8 139).length=2324 :=
  prefix_length_next 2195801 8 138 2316 8 n2195801_c8_prefix138 n2195801_c8_row138

theorem n2195801_c8_row139 : (rowSolutions 2195801 8 139).length=16 := by decide +kernel
theorem n2195801_c8_prefix140 : (solutionPrefix 2195801 8 140).length=2340 :=
  prefix_length_next 2195801 8 139 2324 16 n2195801_c8_prefix139 n2195801_c8_row139

theorem n2195801_c8_row140 : (rowSolutions 2195801 8 140).length=0 := by decide +kernel
theorem n2195801_c8_prefix141 : (solutionPrefix 2195801 8 141).length=2340 :=
  prefix_length_next 2195801 8 140 2340 0 n2195801_c8_prefix140 n2195801_c8_row140

theorem n2195801_c8_row141 : (rowSolutions 2195801 8 141).length=16 := by decide +kernel
theorem n2195801_c8_prefix142 : (solutionPrefix 2195801 8 142).length=2356 :=
  prefix_length_next 2195801 8 141 2340 16 n2195801_c8_prefix141 n2195801_c8_row141

theorem n2195801_c8_row142 : (rowSolutions 2195801 8 142).length=16 := by decide +kernel
theorem n2195801_c8_prefix143 : (solutionPrefix 2195801 8 143).length=2372 :=
  prefix_length_next 2195801 8 142 2356 16 n2195801_c8_prefix142 n2195801_c8_row142

theorem n2195801_c8_row143 : (rowSolutions 2195801 8 143).length=48 := by decide +kernel
theorem n2195801_c8_prefix144 : (solutionPrefix 2195801 8 144).length=2420 :=
  prefix_length_next 2195801 8 143 2372 48 n2195801_c8_prefix143 n2195801_c8_row143

theorem n2195801_c8_row144 : (rowSolutions 2195801 8 144).length=0 := by decide +kernel
theorem n2195801_c8_prefix145 : (solutionPrefix 2195801 8 145).length=2420 :=
  prefix_length_next 2195801 8 144 2420 0 n2195801_c8_prefix144 n2195801_c8_row144

theorem n2195801_c8_row145 : (rowSolutions 2195801 8 145).length=24 := by decide +kernel
theorem n2195801_c8_prefix146 : (solutionPrefix 2195801 8 146).length=2444 :=
  prefix_length_next 2195801 8 145 2420 24 n2195801_c8_prefix145 n2195801_c8_row145

theorem n2195801_c8_row146 : (rowSolutions 2195801 8 146).length=0 := by decide +kernel
theorem n2195801_c8_prefix147 : (solutionPrefix 2195801 8 147).length=2444 :=
  prefix_length_next 2195801 8 146 2444 0 n2195801_c8_prefix146 n2195801_c8_row146

theorem n2195801_c8_row147 : (rowSolutions 2195801 8 147).length=0 := by decide +kernel
theorem n2195801_c8_prefix148 : (solutionPrefix 2195801 8 148).length=2444 :=
  prefix_length_next 2195801 8 147 2444 0 n2195801_c8_prefix147 n2195801_c8_row147

theorem n2195801_c8_row148 : (rowSolutions 2195801 8 148).length=32 := by decide +kernel
theorem n2195801_c8_prefix149 : (solutionPrefix 2195801 8 149).length=2476 :=
  prefix_length_next 2195801 8 148 2444 32 n2195801_c8_prefix148 n2195801_c8_row148

theorem n2195801_c8_row149 : (rowSolutions 2195801 8 149).length=0 := by decide +kernel
theorem n2195801_c8_prefix150 : (solutionPrefix 2195801 8 150).length=2476 :=
  prefix_length_next 2195801 8 149 2476 0 n2195801_c8_prefix149 n2195801_c8_row149

theorem n2195801_c8_row150 : (rowSolutions 2195801 8 150).length=8 := by decide +kernel
theorem n2195801_c8_prefix151 : (solutionPrefix 2195801 8 151).length=2484 :=
  prefix_length_next 2195801 8 150 2476 8 n2195801_c8_prefix150 n2195801_c8_row150

theorem n2195801_c8_row151 : (rowSolutions 2195801 8 151).length=16 := by decide +kernel
theorem n2195801_c8_prefix152 : (solutionPrefix 2195801 8 152).length=2500 :=
  prefix_length_next 2195801 8 151 2484 16 n2195801_c8_prefix151 n2195801_c8_row151

theorem n2195801_c8_row152 : (rowSolutions 2195801 8 152).length=24 := by decide +kernel
theorem n2195801_c8_prefix153 : (solutionPrefix 2195801 8 153).length=2524 :=
  prefix_length_next 2195801 8 152 2500 24 n2195801_c8_prefix152 n2195801_c8_row152

theorem n2195801_c8_row153 : (rowSolutions 2195801 8 153).length=8 := by decide +kernel
theorem n2195801_c8_prefix154 : (solutionPrefix 2195801 8 154).length=2532 :=
  prefix_length_next 2195801 8 153 2524 8 n2195801_c8_prefix153 n2195801_c8_row153

theorem n2195801_c8_row154 : (rowSolutions 2195801 8 154).length=0 := by decide +kernel
theorem n2195801_c8_prefix155 : (solutionPrefix 2195801 8 155).length=2532 :=
  prefix_length_next 2195801 8 154 2532 0 n2195801_c8_prefix154 n2195801_c8_row154

theorem n2195801_c8_row155 : (rowSolutions 2195801 8 155).length=16 := by decide +kernel
theorem n2195801_c8_prefix156 : (solutionPrefix 2195801 8 156).length=2548 :=
  prefix_length_next 2195801 8 155 2532 16 n2195801_c8_prefix155 n2195801_c8_row155

theorem n2195801_c8_row156 : (rowSolutions 2195801 8 156).length=0 := by decide +kernel
theorem n2195801_c8_prefix157 : (solutionPrefix 2195801 8 157).length=2548 :=
  prefix_length_next 2195801 8 156 2548 0 n2195801_c8_prefix156 n2195801_c8_row156

theorem n2195801_c8_row157 : (rowSolutions 2195801 8 157).length=16 := by decide +kernel
theorem n2195801_c8_prefix158 : (solutionPrefix 2195801 8 158).length=2564 :=
  prefix_length_next 2195801 8 157 2548 16 n2195801_c8_prefix157 n2195801_c8_row157

theorem n2195801_c8_row158 : (rowSolutions 2195801 8 158).length=32 := by decide +kernel
theorem n2195801_c8_prefix159 : (solutionPrefix 2195801 8 159).length=2596 :=
  prefix_length_next 2195801 8 158 2564 32 n2195801_c8_prefix158 n2195801_c8_row158

theorem n2195801_c8_row159 : (rowSolutions 2195801 8 159).length=8 := by decide +kernel
theorem n2195801_c8_prefix160 : (solutionPrefix 2195801 8 160).length=2604 :=
  prefix_length_next 2195801 8 159 2596 8 n2195801_c8_prefix159 n2195801_c8_row159

theorem n2195801_c8_row160 : (rowSolutions 2195801 8 160).length=32 := by decide +kernel
theorem n2195801_c8_prefix161 : (solutionPrefix 2195801 8 161).length=2636 :=
  prefix_length_next 2195801 8 160 2604 32 n2195801_c8_prefix160 n2195801_c8_row160

theorem n2195801_c8_row161 : (rowSolutions 2195801 8 161).length=0 := by decide +kernel
theorem n2195801_c8_prefix162 : (solutionPrefix 2195801 8 162).length=2636 :=
  prefix_length_next 2195801 8 161 2636 0 n2195801_c8_prefix161 n2195801_c8_row161

theorem n2195801_c8_row162 : (rowSolutions 2195801 8 162).length=8 := by decide +kernel
theorem n2195801_c8_prefix163 : (solutionPrefix 2195801 8 163).length=2644 :=
  prefix_length_next 2195801 8 162 2636 8 n2195801_c8_prefix162 n2195801_c8_row162

theorem n2195801_c8_row163 : (rowSolutions 2195801 8 163).length=24 := by decide +kernel
theorem n2195801_c8_prefix164 : (solutionPrefix 2195801 8 164).length=2668 :=
  prefix_length_next 2195801 8 163 2644 24 n2195801_c8_prefix163 n2195801_c8_row163

theorem n2195801_c8_row164 : (rowSolutions 2195801 8 164).length=0 := by decide +kernel
theorem n2195801_c8_prefix165 : (solutionPrefix 2195801 8 165).length=2668 :=
  prefix_length_next 2195801 8 164 2668 0 n2195801_c8_prefix164 n2195801_c8_row164

theorem n2195801_c8_row165 : (rowSolutions 2195801 8 165).length=32 := by decide +kernel
theorem n2195801_c8_prefix166 : (solutionPrefix 2195801 8 166).length=2700 :=
  prefix_length_next 2195801 8 165 2668 32 n2195801_c8_prefix165 n2195801_c8_row165

theorem n2195801_c8_row166 : (rowSolutions 2195801 8 166).length=32 := by decide +kernel
theorem n2195801_c8_prefix167 : (solutionPrefix 2195801 8 167).length=2732 :=
  prefix_length_next 2195801 8 166 2700 32 n2195801_c8_prefix166 n2195801_c8_row166

theorem n2195801_c8_row167 : (rowSolutions 2195801 8 167).length=32 := by decide +kernel
theorem n2195801_c8_prefix168 : (solutionPrefix 2195801 8 168).length=2764 :=
  prefix_length_next 2195801 8 167 2732 32 n2195801_c8_prefix167 n2195801_c8_row167

theorem n2195801_c8_row168 : (rowSolutions 2195801 8 168).length=16 := by decide +kernel
theorem n2195801_c8_prefix169 : (solutionPrefix 2195801 8 169).length=2780 :=
  prefix_length_next 2195801 8 168 2764 16 n2195801_c8_prefix168 n2195801_c8_row168

theorem n2195801_c8_row169 : (rowSolutions 2195801 8 169).length=0 := by decide +kernel
theorem n2195801_c8_prefix170 : (solutionPrefix 2195801 8 170).length=2780 :=
  prefix_length_next 2195801 8 169 2780 0 n2195801_c8_prefix169 n2195801_c8_row169

theorem n2195801_c8_row170 : (rowSolutions 2195801 8 170).length=32 := by decide +kernel
theorem n2195801_c8_prefix171 : (solutionPrefix 2195801 8 171).length=2812 :=
  prefix_length_next 2195801 8 170 2780 32 n2195801_c8_prefix170 n2195801_c8_row170

theorem n2195801_c8_row171 : (rowSolutions 2195801 8 171).length=8 := by decide +kernel
theorem n2195801_c8_prefix172 : (solutionPrefix 2195801 8 172).length=2820 :=
  prefix_length_next 2195801 8 171 2812 8 n2195801_c8_prefix171 n2195801_c8_row171

theorem n2195801_c8_row172 : (rowSolutions 2195801 8 172).length=24 := by decide +kernel
theorem n2195801_c8_prefix173 : (solutionPrefix 2195801 8 173).length=2844 :=
  prefix_length_next 2195801 8 172 2820 24 n2195801_c8_prefix172 n2195801_c8_row172

theorem n2195801_c8_row173 : (rowSolutions 2195801 8 173).length=0 := by decide +kernel
theorem n2195801_c8_prefix174 : (solutionPrefix 2195801 8 174).length=2844 :=
  prefix_length_next 2195801 8 173 2844 0 n2195801_c8_prefix173 n2195801_c8_row173

theorem n2195801_c8_row174 : (rowSolutions 2195801 8 174).length=8 := by decide +kernel
theorem n2195801_c8_prefix175 : (solutionPrefix 2195801 8 175).length=2852 :=
  prefix_length_next 2195801 8 174 2844 8 n2195801_c8_prefix174 n2195801_c8_row174

theorem n2195801_c8_row175 : (rowSolutions 2195801 8 175).length=0 := by decide +kernel
theorem n2195801_c8_prefix176 : (solutionPrefix 2195801 8 176).length=2852 :=
  prefix_length_next 2195801 8 175 2852 0 n2195801_c8_prefix175 n2195801_c8_row175

theorem n2195801_c8_row176 : (rowSolutions 2195801 8 176).length=32 := by decide +kernel
theorem n2195801_c8_prefix177 : (solutionPrefix 2195801 8 177).length=2884 :=
  prefix_length_next 2195801 8 176 2852 32 n2195801_c8_prefix176 n2195801_c8_row176

theorem n2195801_c8_row177 : (rowSolutions 2195801 8 177).length=8 := by decide +kernel
theorem n2195801_c8_prefix178 : (solutionPrefix 2195801 8 178).length=2892 :=
  prefix_length_next 2195801 8 177 2884 8 n2195801_c8_prefix177 n2195801_c8_row177

theorem n2195801_c8_row178 : (rowSolutions 2195801 8 178).length=32 := by decide +kernel
theorem n2195801_c8_prefix179 : (solutionPrefix 2195801 8 179).length=2924 :=
  prefix_length_next 2195801 8 178 2892 32 n2195801_c8_prefix178 n2195801_c8_row178

theorem n2195801_c8_row179 : (rowSolutions 2195801 8 179).length=24 := by decide +kernel
theorem n2195801_c8_prefix180 : (solutionPrefix 2195801 8 180).length=2948 :=
  prefix_length_next 2195801 8 179 2924 24 n2195801_c8_prefix179 n2195801_c8_row179

theorem n2195801_c8_row180 : (rowSolutions 2195801 8 180).length=0 := by decide +kernel
theorem n2195801_c8_prefix181 : (solutionPrefix 2195801 8 181).length=2948 :=
  prefix_length_next 2195801 8 180 2948 0 n2195801_c8_prefix180 n2195801_c8_row180

theorem n2195801_c8_row181 : (rowSolutions 2195801 8 181).length=40 := by decide +kernel
theorem n2195801_c8_prefix182 : (solutionPrefix 2195801 8 182).length=2988 :=
  prefix_length_next 2195801 8 181 2948 40 n2195801_c8_prefix181 n2195801_c8_row181

theorem n2195801_c8_row182 : (rowSolutions 2195801 8 182).length=64 := by decide +kernel
theorem n2195801_c8_prefix183 : (solutionPrefix 2195801 8 183).length=3052 :=
  prefix_length_next 2195801 8 182 2988 64 n2195801_c8_prefix182 n2195801_c8_row182

theorem n2195801_c8_row183 : (rowSolutions 2195801 8 183).length=0 := by decide +kernel
theorem n2195801_c8_prefix184 : (solutionPrefix 2195801 8 184).length=3052 :=
  prefix_length_next 2195801 8 183 3052 0 n2195801_c8_prefix183 n2195801_c8_row183

theorem n2195801_c8_row184 : (rowSolutions 2195801 8 184).length=32 := by decide +kernel
theorem n2195801_c8_prefix185 : (solutionPrefix 2195801 8 185).length=3084 :=
  prefix_length_next 2195801 8 184 3052 32 n2195801_c8_prefix184 n2195801_c8_row184

theorem n2195801_c8_row185 : (rowSolutions 2195801 8 185).length=16 := by decide +kernel
theorem n2195801_c8_prefix186 : (solutionPrefix 2195801 8 186).length=3100 :=
  prefix_length_next 2195801 8 185 3084 16 n2195801_c8_prefix185 n2195801_c8_row185

theorem n2195801_c8_row186 : (rowSolutions 2195801 8 186).length=0 := by decide +kernel
theorem n2195801_c8_prefix187 : (solutionPrefix 2195801 8 187).length=3100 :=
  prefix_length_next 2195801 8 186 3100 0 n2195801_c8_prefix186 n2195801_c8_row186

theorem n2195801_c8_row187 : (rowSolutions 2195801 8 187).length=0 := by decide +kernel
theorem n2195801_c8_prefix188 : (solutionPrefix 2195801 8 188).length=3100 :=
  prefix_length_next 2195801 8 187 3100 0 n2195801_c8_prefix187 n2195801_c8_row187

theorem n2195801_c8_row188 : (rowSolutions 2195801 8 188).length=24 := by decide +kernel
theorem n2195801_c8_prefix189 : (solutionPrefix 2195801 8 189).length=3124 :=
  prefix_length_next 2195801 8 188 3100 24 n2195801_c8_prefix188 n2195801_c8_row188

theorem n2195801_c8_row189 : (rowSolutions 2195801 8 189).length=0 := by decide +kernel
theorem n2195801_c8_prefix190 : (solutionPrefix 2195801 8 190).length=3124 :=
  prefix_length_next 2195801 8 189 3124 0 n2195801_c8_prefix189 n2195801_c8_row189

theorem n2195801_c8_row190 : (rowSolutions 2195801 8 190).length=24 := by decide +kernel
theorem n2195801_c8_prefix191 : (solutionPrefix 2195801 8 191).length=3148 :=
  prefix_length_next 2195801 8 190 3124 24 n2195801_c8_prefix190 n2195801_c8_row190

theorem n2195801_c8_row191 : (rowSolutions 2195801 8 191).length=16 := by decide +kernel
theorem n2195801_c8_prefix192 : (solutionPrefix 2195801 8 192).length=3164 :=
  prefix_length_next 2195801 8 191 3148 16 n2195801_c8_prefix191 n2195801_c8_row191

theorem n2195801_c8_row192 : (rowSolutions 2195801 8 192).length=0 := by decide +kernel
theorem n2195801_c8_prefix193 : (solutionPrefix 2195801 8 193).length=3164 :=
  prefix_length_next 2195801 8 192 3164 0 n2195801_c8_prefix192 n2195801_c8_row192

theorem n2195801_c8_row193 : (rowSolutions 2195801 8 193).length=32 := by decide +kernel
theorem n2195801_c8_prefix194 : (solutionPrefix 2195801 8 194).length=3196 :=
  prefix_length_next 2195801 8 193 3164 32 n2195801_c8_prefix193 n2195801_c8_row193

theorem n2195801_c8_row194 : (rowSolutions 2195801 8 194).length=0 := by decide +kernel
theorem n2195801_c8_prefix195 : (solutionPrefix 2195801 8 195).length=3196 :=
  prefix_length_next 2195801 8 194 3196 0 n2195801_c8_prefix194 n2195801_c8_row194

theorem n2195801_c8_row195 : (rowSolutions 2195801 8 195).length=8 := by decide +kernel
theorem n2195801_c8_prefix196 : (solutionPrefix 2195801 8 196).length=3204 :=
  prefix_length_next 2195801 8 195 3196 8 n2195801_c8_prefix195 n2195801_c8_row195

theorem n2195801_c8_row196 : (rowSolutions 2195801 8 196).length=16 := by decide +kernel
theorem n2195801_c8_prefix197 : (solutionPrefix 2195801 8 197).length=3220 :=
  prefix_length_next 2195801 8 196 3204 16 n2195801_c8_prefix196 n2195801_c8_row196

theorem n2195801_c8_row197 : (rowSolutions 2195801 8 197).length=32 := by decide +kernel
theorem n2195801_c8_prefix198 : (solutionPrefix 2195801 8 198).length=3252 :=
  prefix_length_next 2195801 8 197 3220 32 n2195801_c8_prefix197 n2195801_c8_row197

theorem n2195801_c8_row198 : (rowSolutions 2195801 8 198).length=8 := by decide +kernel
theorem n2195801_c8_prefix199 : (solutionPrefix 2195801 8 199).length=3260 :=
  prefix_length_next 2195801 8 198 3252 8 n2195801_c8_prefix198 n2195801_c8_row198

theorem n2195801_c8_row199 : (rowSolutions 2195801 8 199).length=48 := by decide +kernel
theorem n2195801_c8_prefix200 : (solutionPrefix 2195801 8 200).length=3308 :=
  prefix_length_next 2195801 8 199 3260 48 n2195801_c8_prefix199 n2195801_c8_row199

theorem n2195801_c8_row200 : (rowSolutions 2195801 8 200).length=16 := by decide +kernel
theorem n2195801_c8_prefix201 : (solutionPrefix 2195801 8 201).length=3324 :=
  prefix_length_next 2195801 8 200 3308 16 n2195801_c8_prefix200 n2195801_c8_row200

theorem n2195801_c8_row201 : (rowSolutions 2195801 8 201).length=16 := by decide +kernel
theorem n2195801_c8_prefix202 : (solutionPrefix 2195801 8 202).length=3340 :=
  prefix_length_next 2195801 8 201 3324 16 n2195801_c8_prefix201 n2195801_c8_row201

theorem n2195801_c8_row202 : (rowSolutions 2195801 8 202).length=0 := by decide +kernel
theorem n2195801_c8_prefix203 : (solutionPrefix 2195801 8 203).length=3340 :=
  prefix_length_next 2195801 8 202 3340 0 n2195801_c8_prefix202 n2195801_c8_row202

theorem n2195801_c8_row203 : (rowSolutions 2195801 8 203).length=16 := by decide +kernel
theorem n2195801_c8_prefix204 : (solutionPrefix 2195801 8 204).length=3356 :=
  prefix_length_next 2195801 8 203 3340 16 n2195801_c8_prefix203 n2195801_c8_row203

theorem n2195801_c8_row204 : (rowSolutions 2195801 8 204).length=0 := by decide +kernel
theorem n2195801_c8_prefix205 : (solutionPrefix 2195801 8 205).length=3356 :=
  prefix_length_next 2195801 8 204 3356 0 n2195801_c8_prefix204 n2195801_c8_row204

theorem n2195801_c8_row205 : (rowSolutions 2195801 8 205).length=16 := by decide +kernel
theorem n2195801_c8_prefix206 : (solutionPrefix 2195801 8 206).length=3372 :=
  prefix_length_next 2195801 8 205 3356 16 n2195801_c8_prefix205 n2195801_c8_row205

theorem n2195801_c8_row206 : (rowSolutions 2195801 8 206).length=0 := by decide +kernel
theorem n2195801_c8_prefix207 : (solutionPrefix 2195801 8 207).length=3372 :=
  prefix_length_next 2195801 8 206 3372 0 n2195801_c8_prefix206 n2195801_c8_row206

theorem n2195801_c8_row207 : (rowSolutions 2195801 8 207).length=16 := by decide +kernel
theorem n2195801_c8_prefix208 : (solutionPrefix 2195801 8 208).length=3388 :=
  prefix_length_next 2195801 8 207 3372 16 n2195801_c8_prefix207 n2195801_c8_row207

theorem n2195801_c8_row208 : (rowSolutions 2195801 8 208).length=32 := by decide +kernel
theorem n2195801_c8_prefix209 : (solutionPrefix 2195801 8 209).length=3420 :=
  prefix_length_next 2195801 8 208 3388 32 n2195801_c8_prefix208 n2195801_c8_row208

theorem n2195801_c8_row209 : (rowSolutions 2195801 8 209).length=64 := by decide +kernel
theorem n2195801_c8_prefix210 : (solutionPrefix 2195801 8 210).length=3484 :=
  prefix_length_next 2195801 8 209 3420 64 n2195801_c8_prefix209 n2195801_c8_row209

theorem n2195801_c8_row210 : (rowSolutions 2195801 8 210).length=16 := by decide +kernel
theorem n2195801_c8_prefix211 : (solutionPrefix 2195801 8 211).length=3500 :=
  prefix_length_next 2195801 8 210 3484 16 n2195801_c8_prefix210 n2195801_c8_row210

theorem n2195801_c8_row211 : (rowSolutions 2195801 8 211).length=0 := by decide +kernel
theorem n2195801_c8_prefix212 : (solutionPrefix 2195801 8 212).length=3500 :=
  prefix_length_next 2195801 8 211 3500 0 n2195801_c8_prefix211 n2195801_c8_row211

theorem n2195801_c8_row212 : (rowSolutions 2195801 8 212).length=16 := by decide +kernel
theorem n2195801_c8_prefix213 : (solutionPrefix 2195801 8 213).length=3516 :=
  prefix_length_next 2195801 8 212 3500 16 n2195801_c8_prefix212 n2195801_c8_row212

theorem n2195801_c8_row213 : (rowSolutions 2195801 8 213).length=0 := by decide +kernel
theorem n2195801_c8_prefix214 : (solutionPrefix 2195801 8 214).length=3516 :=
  prefix_length_next 2195801 8 213 3516 0 n2195801_c8_prefix213 n2195801_c8_row213

theorem n2195801_c8_row214 : (rowSolutions 2195801 8 214).length=32 := by decide +kernel
theorem n2195801_c8_prefix215 : (solutionPrefix 2195801 8 215).length=3548 :=
  prefix_length_next 2195801 8 214 3516 32 n2195801_c8_prefix214 n2195801_c8_row214

theorem n2195801_c8_row215 : (rowSolutions 2195801 8 215).length=24 := by decide +kernel
theorem n2195801_c8_prefix216 : (solutionPrefix 2195801 8 216).length=3572 :=
  prefix_length_next 2195801 8 215 3548 24 n2195801_c8_prefix215 n2195801_c8_row215

theorem n2195801_c8_row216 : (rowSolutions 2195801 8 216).length=16 := by decide +kernel
theorem n2195801_c8_prefix217 : (solutionPrefix 2195801 8 217).length=3588 :=
  prefix_length_next 2195801 8 216 3572 16 n2195801_c8_prefix216 n2195801_c8_row216

theorem n2195801_c8_row217 : (rowSolutions 2195801 8 217).length=24 := by decide +kernel
theorem n2195801_c8_prefix218 : (solutionPrefix 2195801 8 218).length=3612 :=
  prefix_length_next 2195801 8 217 3588 24 n2195801_c8_prefix217 n2195801_c8_row217

theorem n2195801_c8_row218 : (rowSolutions 2195801 8 218).length=32 := by decide +kernel
theorem n2195801_c8_prefix219 : (solutionPrefix 2195801 8 219).length=3644 :=
  prefix_length_next 2195801 8 218 3612 32 n2195801_c8_prefix218 n2195801_c8_row218

theorem n2195801_c8_row219 : (rowSolutions 2195801 8 219).length=16 := by decide +kernel
theorem n2195801_c8_prefix220 : (solutionPrefix 2195801 8 220).length=3660 :=
  prefix_length_next 2195801 8 219 3644 16 n2195801_c8_prefix219 n2195801_c8_row219

theorem n2195801_c8_row220 : (rowSolutions 2195801 8 220).length=16 := by decide +kernel
theorem n2195801_c8_prefix221 : (solutionPrefix 2195801 8 221).length=3676 :=
  prefix_length_next 2195801 8 220 3660 16 n2195801_c8_prefix220 n2195801_c8_row220

theorem n2195801_c8_row221 : (rowSolutions 2195801 8 221).length=32 := by decide +kernel
theorem n2195801_c8_prefix222 : (solutionPrefix 2195801 8 222).length=3708 :=
  prefix_length_next 2195801 8 221 3676 32 n2195801_c8_prefix221 n2195801_c8_row221

theorem n2195801_c8_row222 : (rowSolutions 2195801 8 222).length=8 := by decide +kernel
theorem n2195801_c8_prefix223 : (solutionPrefix 2195801 8 223).length=3716 :=
  prefix_length_next 2195801 8 222 3708 8 n2195801_c8_prefix222 n2195801_c8_row222

theorem n2195801_c8_row223 : (rowSolutions 2195801 8 223).length=0 := by decide +kernel
theorem n2195801_c8_prefix224 : (solutionPrefix 2195801 8 224).length=3716 :=
  prefix_length_next 2195801 8 223 3716 0 n2195801_c8_prefix223 n2195801_c8_row223

theorem n2195801_c8_row224 : (rowSolutions 2195801 8 224).length=40 := by decide +kernel
theorem n2195801_c8_prefix225 : (solutionPrefix 2195801 8 225).length=3756 :=
  prefix_length_next 2195801 8 224 3716 40 n2195801_c8_prefix224 n2195801_c8_row224

theorem n2195801_c8_row225 : (rowSolutions 2195801 8 225).length=0 := by decide +kernel
theorem n2195801_c8_prefix226 : (solutionPrefix 2195801 8 226).length=3756 :=
  prefix_length_next 2195801 8 225 3756 0 n2195801_c8_prefix225 n2195801_c8_row225

theorem n2195801_c8_row226 : (rowSolutions 2195801 8 226).length=48 := by decide +kernel
theorem n2195801_c8_prefix227 : (solutionPrefix 2195801 8 227).length=3804 :=
  prefix_length_next 2195801 8 226 3756 48 n2195801_c8_prefix226 n2195801_c8_row226

theorem n2195801_c8_row227 : (rowSolutions 2195801 8 227).length=16 := by decide +kernel
theorem n2195801_c8_prefix228 : (solutionPrefix 2195801 8 228).length=3820 :=
  prefix_length_next 2195801 8 227 3804 16 n2195801_c8_prefix227 n2195801_c8_row227

theorem n2195801_c8_row228 : (rowSolutions 2195801 8 228).length=0 := by decide +kernel
theorem n2195801_c8_prefix229 : (solutionPrefix 2195801 8 229).length=3820 :=
  prefix_length_next 2195801 8 228 3820 0 n2195801_c8_prefix228 n2195801_c8_row228

theorem n2195801_c8_row229 : (rowSolutions 2195801 8 229).length=0 := by decide +kernel
theorem n2195801_c8_prefix230 : (solutionPrefix 2195801 8 230).length=3820 :=
  prefix_length_next 2195801 8 229 3820 0 n2195801_c8_prefix229 n2195801_c8_row229

theorem n2195801_c8_row230 : (rowSolutions 2195801 8 230).length=16 := by decide +kernel
theorem n2195801_c8_prefix231 : (solutionPrefix 2195801 8 231).length=3836 :=
  prefix_length_next 2195801 8 230 3820 16 n2195801_c8_prefix230 n2195801_c8_row230

theorem n2195801_c8_row231 : (rowSolutions 2195801 8 231).length=0 := by decide +kernel
theorem n2195801_c8_prefix232 : (solutionPrefix 2195801 8 232).length=3836 :=
  prefix_length_next 2195801 8 231 3836 0 n2195801_c8_prefix231 n2195801_c8_row231

theorem n2195801_c8_row232 : (rowSolutions 2195801 8 232).length=16 := by decide +kernel
theorem n2195801_c8_prefix233 : (solutionPrefix 2195801 8 233).length=3852 :=
  prefix_length_next 2195801 8 232 3836 16 n2195801_c8_prefix232 n2195801_c8_row232

theorem n2195801_c8_row233 : (rowSolutions 2195801 8 233).length=0 := by decide +kernel
theorem n2195801_c8_prefix234 : (solutionPrefix 2195801 8 234).length=3852 :=
  prefix_length_next 2195801 8 233 3852 0 n2195801_c8_prefix233 n2195801_c8_row233

theorem n2195801_c8_row234 : (rowSolutions 2195801 8 234).length=0 := by decide +kernel
theorem n2195801_c8_prefix235 : (solutionPrefix 2195801 8 235).length=3852 :=
  prefix_length_next 2195801 8 234 3852 0 n2195801_c8_prefix234 n2195801_c8_row234

theorem n2195801_c8_row235 : (rowSolutions 2195801 8 235).length=0 := by decide +kernel
theorem n2195801_c8_prefix236 : (solutionPrefix 2195801 8 236).length=3852 :=
  prefix_length_next 2195801 8 235 3852 0 n2195801_c8_prefix235 n2195801_c8_row235

theorem n2195801_c8_row236 : (rowSolutions 2195801 8 236).length=0 := by decide +kernel
theorem n2195801_c8_prefix237 : (solutionPrefix 2195801 8 237).length=3852 :=
  prefix_length_next 2195801 8 236 3852 0 n2195801_c8_prefix236 n2195801_c8_row236

theorem n2195801_c8_row237 : (rowSolutions 2195801 8 237).length=8 := by decide +kernel
theorem n2195801_c8_prefix238 : (solutionPrefix 2195801 8 238).length=3860 :=
  prefix_length_next 2195801 8 237 3852 8 n2195801_c8_prefix237 n2195801_c8_row237

theorem n2195801_c8_row238 : (rowSolutions 2195801 8 238).length=32 := by decide +kernel
theorem n2195801_c8_prefix239 : (solutionPrefix 2195801 8 239).length=3892 :=
  prefix_length_next 2195801 8 238 3860 32 n2195801_c8_prefix238 n2195801_c8_row238

theorem n2195801_c8_row239 : (rowSolutions 2195801 8 239).length=16 := by decide +kernel
theorem n2195801_c8_prefix240 : (solutionPrefix 2195801 8 240).length=3908 :=
  prefix_length_next 2195801 8 239 3892 16 n2195801_c8_prefix239 n2195801_c8_row239

theorem n2195801_c8_row240 : (rowSolutions 2195801 8 240).length=8 := by decide +kernel
theorem n2195801_c8_prefix241 : (solutionPrefix 2195801 8 241).length=3916 :=
  prefix_length_next 2195801 8 240 3908 8 n2195801_c8_prefix240 n2195801_c8_row240

theorem n2195801_c8_row241 : (rowSolutions 2195801 8 241).length=32 := by decide +kernel
theorem n2195801_c8_prefix242 : (solutionPrefix 2195801 8 242).length=3948 :=
  prefix_length_next 2195801 8 241 3916 32 n2195801_c8_prefix241 n2195801_c8_row241

theorem n2195801_c8_row242 : (rowSolutions 2195801 8 242).length=0 := by decide +kernel
theorem n2195801_c8_prefix243 : (solutionPrefix 2195801 8 243).length=3948 :=
  prefix_length_next 2195801 8 242 3948 0 n2195801_c8_prefix242 n2195801_c8_row242

theorem n2195801_c8_row243 : (rowSolutions 2195801 8 243).length=16 := by decide +kernel
theorem n2195801_c8_prefix244 : (solutionPrefix 2195801 8 244).length=3964 :=
  prefix_length_next 2195801 8 243 3948 16 n2195801_c8_prefix243 n2195801_c8_row243

theorem n2195801_c8_row244 : (rowSolutions 2195801 8 244).length=24 := by decide +kernel
theorem n2195801_c8_prefix245 : (solutionPrefix 2195801 8 245).length=3988 :=
  prefix_length_next 2195801 8 244 3964 24 n2195801_c8_prefix244 n2195801_c8_row244

theorem n2195801_c8_row245 : (rowSolutions 2195801 8 245).length=16 := by decide +kernel
theorem n2195801_c8_prefix246 : (solutionPrefix 2195801 8 246).length=4004 :=
  prefix_length_next 2195801 8 245 3988 16 n2195801_c8_prefix245 n2195801_c8_row245

theorem n2195801_c8_row246 : (rowSolutions 2195801 8 246).length=8 := by decide +kernel
theorem n2195801_c8_prefix247 : (solutionPrefix 2195801 8 247).length=4012 :=
  prefix_length_next 2195801 8 246 4004 8 n2195801_c8_prefix246 n2195801_c8_row246

theorem n2195801_c8_row247 : (rowSolutions 2195801 8 247).length=16 := by decide +kernel
theorem n2195801_c8_prefix248 : (solutionPrefix 2195801 8 248).length=4028 :=
  prefix_length_next 2195801 8 247 4012 16 n2195801_c8_prefix247 n2195801_c8_row247

theorem n2195801_c8_row248 : (rowSolutions 2195801 8 248).length=0 := by decide +kernel
theorem n2195801_c8_prefix249 : (solutionPrefix 2195801 8 249).length=4028 :=
  prefix_length_next 2195801 8 248 4028 0 n2195801_c8_prefix248 n2195801_c8_row248

theorem n2195801_c8_row249 : (rowSolutions 2195801 8 249).length=8 := by decide +kernel
theorem n2195801_c8_prefix250 : (solutionPrefix 2195801 8 250).length=4036 :=
  prefix_length_next 2195801 8 249 4028 8 n2195801_c8_prefix249 n2195801_c8_row249

theorem n2195801_c8_row250 : (rowSolutions 2195801 8 250).length=64 := by decide +kernel
theorem n2195801_c8_prefix251 : (solutionPrefix 2195801 8 251).length=4100 :=
  prefix_length_next 2195801 8 250 4036 64 n2195801_c8_prefix250 n2195801_c8_row250

theorem n2195801_c8_row251 : (rowSolutions 2195801 8 251).length=32 := by decide +kernel
theorem n2195801_c8_prefix252 : (solutionPrefix 2195801 8 252).length=4132 :=
  prefix_length_next 2195801 8 251 4100 32 n2195801_c8_prefix251 n2195801_c8_row251

theorem n2195801_c8_row252 : (rowSolutions 2195801 8 252).length=16 := by decide +kernel
theorem n2195801_c8_prefix253 : (solutionPrefix 2195801 8 253).length=4148 :=
  prefix_length_next 2195801 8 252 4132 16 n2195801_c8_prefix252 n2195801_c8_row252

theorem n2195801_c8_row253 : (rowSolutions 2195801 8 253).length=24 := by decide +kernel
theorem n2195801_c8_prefix254 : (solutionPrefix 2195801 8 254).length=4172 :=
  prefix_length_next 2195801 8 253 4148 24 n2195801_c8_prefix253 n2195801_c8_row253

theorem n2195801_c8_row254 : (rowSolutions 2195801 8 254).length=0 := by decide +kernel
theorem n2195801_c8_prefix255 : (solutionPrefix 2195801 8 255).length=4172 :=
  prefix_length_next 2195801 8 254 4172 0 n2195801_c8_prefix254 n2195801_c8_row254

theorem n2195801_c8_row255 : (rowSolutions 2195801 8 255).length=0 := by decide +kernel
theorem n2195801_c8_prefix256 : (solutionPrefix 2195801 8 256).length=4172 :=
  prefix_length_next 2195801 8 255 4172 0 n2195801_c8_prefix255 n2195801_c8_row255

#print axioms n2195801_c8_prefix256

theorem n2195801_c8_row256 : (rowSolutions 2195801 8 256).length=0 := by decide +kernel
theorem n2195801_c8_prefix257 : (solutionPrefix 2195801 8 257).length=4172 :=
  prefix_length_next 2195801 8 256 4172 0 n2195801_c8_prefix256 n2195801_c8_row256

theorem n2195801_c8_row257 : (rowSolutions 2195801 8 257).length=0 := by decide +kernel
theorem n2195801_c8_prefix258 : (solutionPrefix 2195801 8 258).length=4172 :=
  prefix_length_next 2195801 8 257 4172 0 n2195801_c8_prefix257 n2195801_c8_row257

theorem n2195801_c8_row258 : (rowSolutions 2195801 8 258).length=8 := by decide +kernel
theorem n2195801_c8_prefix259 : (solutionPrefix 2195801 8 259).length=4180 :=
  prefix_length_next 2195801 8 258 4172 8 n2195801_c8_prefix258 n2195801_c8_row258

theorem n2195801_c8_row259 : (rowSolutions 2195801 8 259).length=16 := by decide +kernel
theorem n2195801_c8_prefix260 : (solutionPrefix 2195801 8 260).length=4196 :=
  prefix_length_next 2195801 8 259 4180 16 n2195801_c8_prefix259 n2195801_c8_row259

theorem n2195801_c8_row260 : (rowSolutions 2195801 8 260).length=0 := by decide +kernel
theorem n2195801_c8_prefix261 : (solutionPrefix 2195801 8 261).length=4196 :=
  prefix_length_next 2195801 8 260 4196 0 n2195801_c8_prefix260 n2195801_c8_row260

theorem n2195801_c8_row261 : (rowSolutions 2195801 8 261).length=16 := by decide +kernel
theorem n2195801_c8_prefix262 : (solutionPrefix 2195801 8 262).length=4212 :=
  prefix_length_next 2195801 8 261 4196 16 n2195801_c8_prefix261 n2195801_c8_row261

theorem n2195801_c8_row262 : (rowSolutions 2195801 8 262).length=0 := by decide +kernel
theorem n2195801_c8_prefix263 : (solutionPrefix 2195801 8 263).length=4212 :=
  prefix_length_next 2195801 8 262 4212 0 n2195801_c8_prefix262 n2195801_c8_row262

theorem n2195801_c8_row263 : (rowSolutions 2195801 8 263).length=16 := by decide +kernel
theorem n2195801_c8_prefix264 : (solutionPrefix 2195801 8 264).length=4228 :=
  prefix_length_next 2195801 8 263 4212 16 n2195801_c8_prefix263 n2195801_c8_row263

theorem n2195801_c8_row264 : (rowSolutions 2195801 8 264).length=16 := by decide +kernel
theorem n2195801_c8_prefix265 : (solutionPrefix 2195801 8 265).length=4244 :=
  prefix_length_next 2195801 8 264 4228 16 n2195801_c8_prefix264 n2195801_c8_row264

theorem n2195801_c8_row265 : (rowSolutions 2195801 8 265).length=16 := by decide +kernel
theorem n2195801_c8_prefix266 : (solutionPrefix 2195801 8 266).length=4260 :=
  prefix_length_next 2195801 8 265 4244 16 n2195801_c8_prefix265 n2195801_c8_row265

theorem n2195801_c8_row266 : (rowSolutions 2195801 8 266).length=0 := by decide +kernel
theorem n2195801_c8_prefix267 : (solutionPrefix 2195801 8 267).length=4260 :=
  prefix_length_next 2195801 8 266 4260 0 n2195801_c8_prefix266 n2195801_c8_row266

theorem n2195801_c8_row267 : (rowSolutions 2195801 8 267).length=16 := by decide +kernel
theorem n2195801_c8_prefix268 : (solutionPrefix 2195801 8 268).length=4276 :=
  prefix_length_next 2195801 8 267 4260 16 n2195801_c8_prefix267 n2195801_c8_row267

theorem n2195801_c8_row268 : (rowSolutions 2195801 8 268).length=32 := by decide +kernel
theorem n2195801_c8_prefix269 : (solutionPrefix 2195801 8 269).length=4308 :=
  prefix_length_next 2195801 8 268 4276 32 n2195801_c8_prefix268 n2195801_c8_row268

theorem n2195801_c8_row269 : (rowSolutions 2195801 8 269).length=24 := by decide +kernel
theorem n2195801_c8_prefix270 : (solutionPrefix 2195801 8 270).length=4332 :=
  prefix_length_next 2195801 8 269 4308 24 n2195801_c8_prefix269 n2195801_c8_row269

theorem n2195801_c8_row270 : (rowSolutions 2195801 8 270).length=8 := by decide +kernel
theorem n2195801_c8_prefix271 : (solutionPrefix 2195801 8 271).length=4340 :=
  prefix_length_next 2195801 8 270 4332 8 n2195801_c8_prefix270 n2195801_c8_row270

theorem n2195801_c8_row271 : (rowSolutions 2195801 8 271).length=24 := by decide +kernel
theorem n2195801_c8_prefix272 : (solutionPrefix 2195801 8 272).length=4364 :=
  prefix_length_next 2195801 8 271 4340 24 n2195801_c8_prefix271 n2195801_c8_row271

theorem n2195801_c8_row272 : (rowSolutions 2195801 8 272).length=0 := by decide +kernel
theorem n2195801_c8_prefix273 : (solutionPrefix 2195801 8 273).length=4364 :=
  prefix_length_next 2195801 8 272 4364 0 n2195801_c8_prefix272 n2195801_c8_row272

theorem n2195801_c8_row273 : (rowSolutions 2195801 8 273).length=0 := by decide +kernel
theorem n2195801_c8_prefix274 : (solutionPrefix 2195801 8 274).length=4364 :=
  prefix_length_next 2195801 8 273 4364 0 n2195801_c8_prefix273 n2195801_c8_row273

theorem n2195801_c8_row274 : (rowSolutions 2195801 8 274).length=16 := by decide +kernel
theorem n2195801_c8_prefix275 : (solutionPrefix 2195801 8 275).length=4380 :=
  prefix_length_next 2195801 8 274 4364 16 n2195801_c8_prefix274 n2195801_c8_row274

theorem n2195801_c8_row275 : (rowSolutions 2195801 8 275).length=16 := by decide +kernel
theorem n2195801_c8_prefix276 : (solutionPrefix 2195801 8 276).length=4396 :=
  prefix_length_next 2195801 8 275 4380 16 n2195801_c8_prefix275 n2195801_c8_row275

theorem n2195801_c8_row276 : (rowSolutions 2195801 8 276).length=8 := by decide +kernel
theorem n2195801_c8_prefix277 : (solutionPrefix 2195801 8 277).length=4404 :=
  prefix_length_next 2195801 8 276 4396 8 n2195801_c8_prefix276 n2195801_c8_row276

theorem n2195801_c8_row277 : (rowSolutions 2195801 8 277).length=32 := by decide +kernel
theorem n2195801_c8_prefix278 : (solutionPrefix 2195801 8 278).length=4436 :=
  prefix_length_next 2195801 8 277 4404 32 n2195801_c8_prefix277 n2195801_c8_row277

theorem n2195801_c8_row278 : (rowSolutions 2195801 8 278).length=32 := by decide +kernel
theorem n2195801_c8_prefix279 : (solutionPrefix 2195801 8 279).length=4468 :=
  prefix_length_next 2195801 8 278 4436 32 n2195801_c8_prefix278 n2195801_c8_row278

theorem n2195801_c8_row279 : (rowSolutions 2195801 8 279).length=16 := by decide +kernel
theorem n2195801_c8_prefix280 : (solutionPrefix 2195801 8 280).length=4484 :=
  prefix_length_next 2195801 8 279 4468 16 n2195801_c8_prefix279 n2195801_c8_row279

theorem n2195801_c8_row280 : (rowSolutions 2195801 8 280).length=24 := by decide +kernel
theorem n2195801_c8_prefix281 : (solutionPrefix 2195801 8 281).length=4508 :=
  prefix_length_next 2195801 8 280 4484 24 n2195801_c8_prefix280 n2195801_c8_row280

theorem n2195801_c8_row281 : (rowSolutions 2195801 8 281).length=0 := by decide +kernel
theorem n2195801_c8_prefix282 : (solutionPrefix 2195801 8 282).length=4508 :=
  prefix_length_next 2195801 8 281 4508 0 n2195801_c8_prefix281 n2195801_c8_row281

theorem n2195801_c8_row282 : (rowSolutions 2195801 8 282).length=8 := by decide +kernel
theorem n2195801_c8_prefix283 : (solutionPrefix 2195801 8 283).length=4516 :=
  prefix_length_next 2195801 8 282 4508 8 n2195801_c8_prefix282 n2195801_c8_row282

theorem n2195801_c8_row283 : (rowSolutions 2195801 8 283).length=0 := by decide +kernel
theorem n2195801_c8_prefix284 : (solutionPrefix 2195801 8 284).length=4516 :=
  prefix_length_next 2195801 8 283 4516 0 n2195801_c8_prefix283 n2195801_c8_row283

theorem n2195801_c8_row284 : (rowSolutions 2195801 8 284).length=32 := by decide +kernel
theorem n2195801_c8_prefix285 : (solutionPrefix 2195801 8 285).length=4548 :=
  prefix_length_next 2195801 8 284 4516 32 n2195801_c8_prefix284 n2195801_c8_row284

theorem n2195801_c8_row285 : (rowSolutions 2195801 8 285).length=0 := by decide +kernel
theorem n2195801_c8_prefix286 : (solutionPrefix 2195801 8 286).length=4548 :=
  prefix_length_next 2195801 8 285 4548 0 n2195801_c8_prefix285 n2195801_c8_row285

theorem n2195801_c8_row286 : (rowSolutions 2195801 8 286).length=32 := by decide +kernel
theorem n2195801_c8_prefix287 : (solutionPrefix 2195801 8 287).length=4580 :=
  prefix_length_next 2195801 8 286 4548 32 n2195801_c8_prefix286 n2195801_c8_row286

theorem n2195801_c8_row287 : (rowSolutions 2195801 8 287).length=24 := by decide +kernel
theorem n2195801_c8_prefix288 : (solutionPrefix 2195801 8 288).length=4604 :=
  prefix_length_next 2195801 8 287 4580 24 n2195801_c8_prefix287 n2195801_c8_row287

theorem n2195801_c8_row288 : (rowSolutions 2195801 8 288).length=8 := by decide +kernel
theorem n2195801_c8_prefix289 : (solutionPrefix 2195801 8 289).length=4612 :=
  prefix_length_next 2195801 8 288 4604 8 n2195801_c8_prefix288 n2195801_c8_row288

theorem n2195801_c8_row289 : (rowSolutions 2195801 8 289).length=0 := by decide +kernel
theorem n2195801_c8_prefix290 : (solutionPrefix 2195801 8 290).length=4612 :=
  prefix_length_next 2195801 8 289 4612 0 n2195801_c8_prefix289 n2195801_c8_row289

theorem n2195801_c8_row290 : (rowSolutions 2195801 8 290).length=16 := by decide +kernel
theorem n2195801_c8_prefix291 : (solutionPrefix 2195801 8 291).length=4628 :=
  prefix_length_next 2195801 8 290 4612 16 n2195801_c8_prefix290 n2195801_c8_row290

theorem n2195801_c8_row291 : (rowSolutions 2195801 8 291).length=0 := by decide +kernel
theorem n2195801_c8_prefix292 : (solutionPrefix 2195801 8 292).length=4628 :=
  prefix_length_next 2195801 8 291 4628 0 n2195801_c8_prefix291 n2195801_c8_row291

theorem n2195801_c8_row292 : (rowSolutions 2195801 8 292).length=16 := by decide +kernel
theorem n2195801_c8_prefix293 : (solutionPrefix 2195801 8 293).length=4644 :=
  prefix_length_next 2195801 8 292 4628 16 n2195801_c8_prefix292 n2195801_c8_row292

theorem n2195801_c8_row293 : (rowSolutions 2195801 8 293).length=16 := by decide +kernel
theorem n2195801_c8_prefix294 : (solutionPrefix 2195801 8 294).length=4660 :=
  prefix_length_next 2195801 8 293 4644 16 n2195801_c8_prefix293 n2195801_c8_row293

theorem n2195801_c8_row294 : (rowSolutions 2195801 8 294).length=32 := by decide +kernel
theorem n2195801_c8_prefix295 : (solutionPrefix 2195801 8 295).length=4692 :=
  prefix_length_next 2195801 8 294 4660 32 n2195801_c8_prefix294 n2195801_c8_row294

theorem n2195801_c8_row295 : (rowSolutions 2195801 8 295).length=32 := by decide +kernel
theorem n2195801_c8_prefix296 : (solutionPrefix 2195801 8 296).length=4724 :=
  prefix_length_next 2195801 8 295 4692 32 n2195801_c8_prefix295 n2195801_c8_row295

theorem n2195801_c8_row296 : (rowSolutions 2195801 8 296).length=48 := by decide +kernel
theorem n2195801_c8_prefix297 : (solutionPrefix 2195801 8 297).length=4772 :=
  prefix_length_next 2195801 8 296 4724 48 n2195801_c8_prefix296 n2195801_c8_row296

theorem n2195801_c8_row297 : (rowSolutions 2195801 8 297).length=8 := by decide +kernel
theorem n2195801_c8_prefix298 : (solutionPrefix 2195801 8 298).length=4780 :=
  prefix_length_next 2195801 8 297 4772 8 n2195801_c8_prefix297 n2195801_c8_row297

theorem n2195801_c8_row298 : (rowSolutions 2195801 8 298).length=24 := by decide +kernel
theorem n2195801_c8_prefix299 : (solutionPrefix 2195801 8 299).length=4804 :=
  prefix_length_next 2195801 8 298 4780 24 n2195801_c8_prefix298 n2195801_c8_row298

theorem n2195801_c8_row299 : (rowSolutions 2195801 8 299).length=16 := by decide +kernel
theorem n2195801_c8_prefix300 : (solutionPrefix 2195801 8 300).length=4820 :=
  prefix_length_next 2195801 8 299 4804 16 n2195801_c8_prefix299 n2195801_c8_row299

theorem n2195801_c8_row300 : (rowSolutions 2195801 8 300).length=0 := by decide +kernel
theorem n2195801_c8_prefix301 : (solutionPrefix 2195801 8 301).length=4820 :=
  prefix_length_next 2195801 8 300 4820 0 n2195801_c8_prefix300 n2195801_c8_row300

theorem n2195801_c8_row301 : (rowSolutions 2195801 8 301).length=32 := by decide +kernel
theorem n2195801_c8_prefix302 : (solutionPrefix 2195801 8 302).length=4852 :=
  prefix_length_next 2195801 8 301 4820 32 n2195801_c8_prefix301 n2195801_c8_row301

theorem n2195801_c8_row302 : (rowSolutions 2195801 8 302).length=16 := by decide +kernel
theorem n2195801_c8_prefix303 : (solutionPrefix 2195801 8 303).length=4868 :=
  prefix_length_next 2195801 8 302 4852 16 n2195801_c8_prefix302 n2195801_c8_row302

theorem n2195801_c8_row303 : (rowSolutions 2195801 8 303).length=8 := by decide +kernel
theorem n2195801_c8_prefix304 : (solutionPrefix 2195801 8 304).length=4876 :=
  prefix_length_next 2195801 8 303 4868 8 n2195801_c8_prefix303 n2195801_c8_row303

theorem n2195801_c8_row304 : (rowSolutions 2195801 8 304).length=0 := by decide +kernel
theorem n2195801_c8_prefix305 : (solutionPrefix 2195801 8 305).length=4876 :=
  prefix_length_next 2195801 8 304 4876 0 n2195801_c8_prefix304 n2195801_c8_row304

theorem n2195801_c8_row305 : (rowSolutions 2195801 8 305).length=40 := by decide +kernel
theorem n2195801_c8_prefix306 : (solutionPrefix 2195801 8 306).length=4916 :=
  prefix_length_next 2195801 8 305 4876 40 n2195801_c8_prefix305 n2195801_c8_row305

theorem n2195801_c8_row306 : (rowSolutions 2195801 8 306).length=8 := by decide +kernel
theorem n2195801_c8_prefix307 : (solutionPrefix 2195801 8 307).length=4924 :=
  prefix_length_next 2195801 8 306 4916 8 n2195801_c8_prefix306 n2195801_c8_row306

theorem n2195801_c8_row307 : (rowSolutions 2195801 8 307).length=24 := by decide +kernel
theorem n2195801_c8_prefix308 : (solutionPrefix 2195801 8 308).length=4948 :=
  prefix_length_next 2195801 8 307 4924 24 n2195801_c8_prefix307 n2195801_c8_row307

theorem n2195801_c8_row308 : (rowSolutions 2195801 8 308).length=16 := by decide +kernel
theorem n2195801_c8_prefix309 : (solutionPrefix 2195801 8 309).length=4964 :=
  prefix_length_next 2195801 8 308 4948 16 n2195801_c8_prefix308 n2195801_c8_row308

theorem n2195801_c8_row309 : (rowSolutions 2195801 8 309).length=16 := by decide +kernel
theorem n2195801_c8_prefix310 : (solutionPrefix 2195801 8 310).length=4980 :=
  prefix_length_next 2195801 8 309 4964 16 n2195801_c8_prefix309 n2195801_c8_row309

theorem n2195801_c8_row310 : (rowSolutions 2195801 8 310).length=32 := by decide +kernel
theorem n2195801_c8_prefix311 : (solutionPrefix 2195801 8 311).length=5012 :=
  prefix_length_next 2195801 8 310 4980 32 n2195801_c8_prefix310 n2195801_c8_row310

theorem n2195801_c8_row311 : (rowSolutions 2195801 8 311).length=32 := by decide +kernel
theorem n2195801_c8_prefix312 : (solutionPrefix 2195801 8 312).length=5044 :=
  prefix_length_next 2195801 8 311 5012 32 n2195801_c8_prefix311 n2195801_c8_row311

theorem n2195801_c8_row312 : (rowSolutions 2195801 8 312).length=0 := by decide +kernel
theorem n2195801_c8_prefix313 : (solutionPrefix 2195801 8 313).length=5044 :=
  prefix_length_next 2195801 8 312 5044 0 n2195801_c8_prefix312 n2195801_c8_row312

theorem n2195801_c8_row313 : (rowSolutions 2195801 8 313).length=32 := by decide +kernel
theorem n2195801_c8_prefix314 : (solutionPrefix 2195801 8 314).length=5076 :=
  prefix_length_next 2195801 8 313 5044 32 n2195801_c8_prefix313 n2195801_c8_row313

theorem n2195801_c8_row314 : (rowSolutions 2195801 8 314).length=0 := by decide +kernel
theorem n2195801_c8_prefix315 : (solutionPrefix 2195801 8 315).length=5076 :=
  prefix_length_next 2195801 8 314 5076 0 n2195801_c8_prefix314 n2195801_c8_row314

theorem n2195801_c8_row315 : (rowSolutions 2195801 8 315).length=0 := by decide +kernel
theorem n2195801_c8_prefix316 : (solutionPrefix 2195801 8 316).length=5076 :=
  prefix_length_next 2195801 8 315 5076 0 n2195801_c8_prefix315 n2195801_c8_row315

theorem n2195801_c8_row316 : (rowSolutions 2195801 8 316).length=0 := by decide +kernel
theorem n2195801_c8_prefix317 : (solutionPrefix 2195801 8 317).length=5076 :=
  prefix_length_next 2195801 8 316 5076 0 n2195801_c8_prefix316 n2195801_c8_row316

theorem n2195801_c8_row317 : (rowSolutions 2195801 8 317).length=16 := by decide +kernel
theorem n2195801_c8_prefix318 : (solutionPrefix 2195801 8 318).length=5092 :=
  prefix_length_next 2195801 8 317 5076 16 n2195801_c8_prefix317 n2195801_c8_row317

theorem n2195801_c8_row318 : (rowSolutions 2195801 8 318).length=16 := by decide +kernel
theorem n2195801_c8_prefix319 : (solutionPrefix 2195801 8 319).length=5108 :=
  prefix_length_next 2195801 8 318 5092 16 n2195801_c8_prefix318 n2195801_c8_row318

theorem n2195801_c8_row319 : (rowSolutions 2195801 8 319).length=16 := by decide +kernel
theorem n2195801_c8_prefix320 : (solutionPrefix 2195801 8 320).length=5124 :=
  prefix_length_next 2195801 8 319 5108 16 n2195801_c8_prefix319 n2195801_c8_row319

theorem n2195801_c8_row320 : (rowSolutions 2195801 8 320).length=0 := by decide +kernel
theorem n2195801_c8_prefix321 : (solutionPrefix 2195801 8 321).length=5124 :=
  prefix_length_next 2195801 8 320 5124 0 n2195801_c8_prefix320 n2195801_c8_row320

theorem n2195801_c8_row321 : (rowSolutions 2195801 8 321).length=0 := by decide +kernel
theorem n2195801_c8_prefix322 : (solutionPrefix 2195801 8 322).length=5124 :=
  prefix_length_next 2195801 8 321 5124 0 n2195801_c8_prefix321 n2195801_c8_row321

theorem n2195801_c8_row322 : (rowSolutions 2195801 8 322).length=16 := by decide +kernel
theorem n2195801_c8_prefix323 : (solutionPrefix 2195801 8 323).length=5140 :=
  prefix_length_next 2195801 8 322 5124 16 n2195801_c8_prefix322 n2195801_c8_row322

theorem n2195801_c8_row323 : (rowSolutions 2195801 8 323).length=24 := by decide +kernel
theorem n2195801_c8_prefix324 : (solutionPrefix 2195801 8 324).length=5164 :=
  prefix_length_next 2195801 8 323 5140 24 n2195801_c8_prefix323 n2195801_c8_row323

theorem n2195801_c8_row324 : (rowSolutions 2195801 8 324).length=16 := by decide +kernel
theorem n2195801_c8_prefix325 : (solutionPrefix 2195801 8 325).length=5180 :=
  prefix_length_next 2195801 8 324 5164 16 n2195801_c8_prefix324 n2195801_c8_row324

theorem n2195801_c8_row325 : (rowSolutions 2195801 8 325).length=24 := by decide +kernel
theorem n2195801_c8_prefix326 : (solutionPrefix 2195801 8 326).length=5204 :=
  prefix_length_next 2195801 8 325 5180 24 n2195801_c8_prefix325 n2195801_c8_row325

theorem n2195801_c8_row326 : (rowSolutions 2195801 8 326).length=16 := by decide +kernel
theorem n2195801_c8_prefix327 : (solutionPrefix 2195801 8 327).length=5220 :=
  prefix_length_next 2195801 8 326 5204 16 n2195801_c8_prefix326 n2195801_c8_row326

theorem n2195801_c8_row327 : (rowSolutions 2195801 8 327).length=8 := by decide +kernel
theorem n2195801_c8_prefix328 : (solutionPrefix 2195801 8 328).length=5228 :=
  prefix_length_next 2195801 8 327 5220 8 n2195801_c8_prefix327 n2195801_c8_row327

theorem n2195801_c8_row328 : (rowSolutions 2195801 8 328).length=0 := by decide +kernel
theorem n2195801_c8_prefix329 : (solutionPrefix 2195801 8 329).length=5228 :=
  prefix_length_next 2195801 8 328 5228 0 n2195801_c8_prefix328 n2195801_c8_row328

theorem n2195801_c8_row329 : (rowSolutions 2195801 8 329).length=16 := by decide +kernel
theorem n2195801_c8_prefix330 : (solutionPrefix 2195801 8 330).length=5244 :=
  prefix_length_next 2195801 8 329 5228 16 n2195801_c8_prefix329 n2195801_c8_row329

theorem n2195801_c8_row330 : (rowSolutions 2195801 8 330).length=0 := by decide +kernel
theorem n2195801_c8_prefix331 : (solutionPrefix 2195801 8 331).length=5244 :=
  prefix_length_next 2195801 8 330 5244 0 n2195801_c8_prefix330 n2195801_c8_row330

theorem n2195801_c8_row331 : (rowSolutions 2195801 8 331).length=16 := by decide +kernel
theorem n2195801_c8_prefix332 : (solutionPrefix 2195801 8 332).length=5260 :=
  prefix_length_next 2195801 8 331 5244 16 n2195801_c8_prefix331 n2195801_c8_row331

theorem n2195801_c8_row332 : (rowSolutions 2195801 8 332).length=64 := by decide +kernel
theorem n2195801_c8_prefix333 : (solutionPrefix 2195801 8 333).length=5324 :=
  prefix_length_next 2195801 8 332 5260 64 n2195801_c8_prefix332 n2195801_c8_row332

theorem n2195801_c8_row333 : (rowSolutions 2195801 8 333).length=0 := by decide +kernel
theorem n2195801_c8_prefix334 : (solutionPrefix 2195801 8 334).length=5324 :=
  prefix_length_next 2195801 8 333 5324 0 n2195801_c8_prefix333 n2195801_c8_row333

theorem n2195801_c8_row334 : (rowSolutions 2195801 8 334).length=24 := by decide +kernel
theorem n2195801_c8_prefix335 : (solutionPrefix 2195801 8 335).length=5348 :=
  prefix_length_next 2195801 8 334 5324 24 n2195801_c8_prefix334 n2195801_c8_row334

theorem n2195801_c8_row335 : (rowSolutions 2195801 8 335).length=0 := by decide +kernel
theorem n2195801_c8_prefix336 : (solutionPrefix 2195801 8 336).length=5348 :=
  prefix_length_next 2195801 8 335 5348 0 n2195801_c8_prefix335 n2195801_c8_row335

theorem n2195801_c8_row336 : (rowSolutions 2195801 8 336).length=8 := by decide +kernel
theorem n2195801_c8_prefix337 : (solutionPrefix 2195801 8 337).length=5356 :=
  prefix_length_next 2195801 8 336 5348 8 n2195801_c8_prefix336 n2195801_c8_row336

theorem n2195801_c8_row337 : (rowSolutions 2195801 8 337).length=16 := by decide +kernel
theorem n2195801_c8_prefix338 : (solutionPrefix 2195801 8 338).length=5372 :=
  prefix_length_next 2195801 8 337 5356 16 n2195801_c8_prefix337 n2195801_c8_row337

theorem n2195801_c8_row338 : (rowSolutions 2195801 8 338).length=16 := by decide +kernel
theorem n2195801_c8_prefix339 : (solutionPrefix 2195801 8 339).length=5388 :=
  prefix_length_next 2195801 8 338 5372 16 n2195801_c8_prefix338 n2195801_c8_row338

theorem n2195801_c8_row339 : (rowSolutions 2195801 8 339).length=8 := by decide +kernel
theorem n2195801_c8_prefix340 : (solutionPrefix 2195801 8 340).length=5396 :=
  prefix_length_next 2195801 8 339 5388 8 n2195801_c8_prefix339 n2195801_c8_row339

theorem n2195801_c8_row340 : (rowSolutions 2195801 8 340).length=16 := by decide +kernel
theorem n2195801_c8_prefix341 : (solutionPrefix 2195801 8 341).length=5412 :=
  prefix_length_next 2195801 8 340 5396 16 n2195801_c8_prefix340 n2195801_c8_row340

theorem n2195801_c8_row341 : (rowSolutions 2195801 8 341).length=24 := by decide +kernel
theorem n2195801_c8_prefix342 : (solutionPrefix 2195801 8 342).length=5436 :=
  prefix_length_next 2195801 8 341 5412 24 n2195801_c8_prefix341 n2195801_c8_row341

theorem n2195801_c8_row342 : (rowSolutions 2195801 8 342).length=16 := by decide +kernel
theorem n2195801_c8_prefix343 : (solutionPrefix 2195801 8 343).length=5452 :=
  prefix_length_next 2195801 8 342 5436 16 n2195801_c8_prefix342 n2195801_c8_row342

theorem n2195801_c8_row343 : (rowSolutions 2195801 8 343).length=56 := by decide +kernel
theorem n2195801_c8_prefix344 : (solutionPrefix 2195801 8 344).length=5508 :=
  prefix_length_next 2195801 8 343 5452 56 n2195801_c8_prefix343 n2195801_c8_row343

theorem n2195801_c8_row344 : (rowSolutions 2195801 8 344).length=32 := by decide +kernel
theorem n2195801_c8_prefix345 : (solutionPrefix 2195801 8 345).length=5540 :=
  prefix_length_next 2195801 8 344 5508 32 n2195801_c8_prefix344 n2195801_c8_row344

theorem n2195801_c8_row345 : (rowSolutions 2195801 8 345).length=0 := by decide +kernel
theorem n2195801_c8_prefix346 : (solutionPrefix 2195801 8 346).length=5540 :=
  prefix_length_next 2195801 8 345 5540 0 n2195801_c8_prefix345 n2195801_c8_row345

theorem n2195801_c8_row346 : (rowSolutions 2195801 8 346).length=32 := by decide +kernel
theorem n2195801_c8_prefix347 : (solutionPrefix 2195801 8 347).length=5572 :=
  prefix_length_next 2195801 8 346 5540 32 n2195801_c8_prefix346 n2195801_c8_row346

theorem n2195801_c8_row347 : (rowSolutions 2195801 8 347).length=0 := by decide +kernel
theorem n2195801_c8_prefix348 : (solutionPrefix 2195801 8 348).length=5572 :=
  prefix_length_next 2195801 8 347 5572 0 n2195801_c8_prefix347 n2195801_c8_row347

theorem n2195801_c8_row348 : (rowSolutions 2195801 8 348).length=16 := by decide +kernel
theorem n2195801_c8_prefix349 : (solutionPrefix 2195801 8 349).length=5588 :=
  prefix_length_next 2195801 8 348 5572 16 n2195801_c8_prefix348 n2195801_c8_row348

theorem n2195801_c8_row349 : (rowSolutions 2195801 8 349).length=0 := by decide +kernel
theorem n2195801_c8_prefix350 : (solutionPrefix 2195801 8 350).length=5588 :=
  prefix_length_next 2195801 8 349 5588 0 n2195801_c8_prefix349 n2195801_c8_row349

theorem n2195801_c8_row350 : (rowSolutions 2195801 8 350).length=24 := by decide +kernel
theorem n2195801_c8_prefix351 : (solutionPrefix 2195801 8 351).length=5612 :=
  prefix_length_next 2195801 8 350 5588 24 n2195801_c8_prefix350 n2195801_c8_row350

theorem n2195801_c8_row351 : (rowSolutions 2195801 8 351).length=8 := by decide +kernel
theorem n2195801_c8_prefix352 : (solutionPrefix 2195801 8 352).length=5620 :=
  prefix_length_next 2195801 8 351 5612 8 n2195801_c8_prefix351 n2195801_c8_row351

theorem n2195801_c8_row352 : (rowSolutions 2195801 8 352).length=48 := by decide +kernel
theorem n2195801_c8_prefix353 : (solutionPrefix 2195801 8 353).length=5668 :=
  prefix_length_next 2195801 8 352 5620 48 n2195801_c8_prefix352 n2195801_c8_row352

theorem n2195801_c8_row353 : (rowSolutions 2195801 8 353).length=16 := by decide +kernel
theorem n2195801_c8_prefix354 : (solutionPrefix 2195801 8 354).length=5684 :=
  prefix_length_next 2195801 8 353 5668 16 n2195801_c8_prefix353 n2195801_c8_row353

theorem n2195801_c8_row354 : (rowSolutions 2195801 8 354).length=0 := by decide +kernel
theorem n2195801_c8_prefix355 : (solutionPrefix 2195801 8 355).length=5684 :=
  prefix_length_next 2195801 8 354 5684 0 n2195801_c8_prefix354 n2195801_c8_row354

theorem n2195801_c8_row355 : (rowSolutions 2195801 8 355).length=32 := by decide +kernel
theorem n2195801_c8_prefix356 : (solutionPrefix 2195801 8 356).length=5716 :=
  prefix_length_next 2195801 8 355 5684 32 n2195801_c8_prefix355 n2195801_c8_row355

theorem n2195801_c8_row356 : (rowSolutions 2195801 8 356).length=32 := by decide +kernel
theorem n2195801_c8_prefix357 : (solutionPrefix 2195801 8 357).length=5748 :=
  prefix_length_next 2195801 8 356 5716 32 n2195801_c8_prefix356 n2195801_c8_row356

theorem n2195801_c8_row357 : (rowSolutions 2195801 8 357).length=16 := by decide +kernel
theorem n2195801_c8_prefix358 : (solutionPrefix 2195801 8 358).length=5764 :=
  prefix_length_next 2195801 8 357 5748 16 n2195801_c8_prefix357 n2195801_c8_row357

theorem n2195801_c8_row358 : (rowSolutions 2195801 8 358).length=0 := by decide +kernel
theorem n2195801_c8_prefix359 : (solutionPrefix 2195801 8 359).length=5764 :=
  prefix_length_next 2195801 8 358 5764 0 n2195801_c8_prefix358 n2195801_c8_row358

theorem n2195801_c8_row359 : (rowSolutions 2195801 8 359).length=64 := by decide +kernel
theorem n2195801_c8_prefix360 : (solutionPrefix 2195801 8 360).length=5828 :=
  prefix_length_next 2195801 8 359 5764 64 n2195801_c8_prefix359 n2195801_c8_row359

theorem n2195801_c8_row360 : (rowSolutions 2195801 8 360).length=8 := by decide +kernel
theorem n2195801_c8_prefix361 : (solutionPrefix 2195801 8 361).length=5836 :=
  prefix_length_next 2195801 8 360 5828 8 n2195801_c8_prefix360 n2195801_c8_row360

theorem n2195801_c8_row361 : (rowSolutions 2195801 8 361).length=48 := by decide +kernel
theorem n2195801_c8_prefix362 : (solutionPrefix 2195801 8 362).length=5884 :=
  prefix_length_next 2195801 8 361 5836 48 n2195801_c8_prefix361 n2195801_c8_row361

theorem n2195801_c8_row362 : (rowSolutions 2195801 8 362).length=0 := by decide +kernel
theorem n2195801_c8_prefix363 : (solutionPrefix 2195801 8 363).length=5884 :=
  prefix_length_next 2195801 8 362 5884 0 n2195801_c8_prefix362 n2195801_c8_row362

theorem n2195801_c8_row363 : (rowSolutions 2195801 8 363).length=8 := by decide +kernel
theorem n2195801_c8_prefix364 : (solutionPrefix 2195801 8 364).length=5892 :=
  prefix_length_next 2195801 8 363 5884 8 n2195801_c8_prefix363 n2195801_c8_row363

theorem n2195801_c8_row364 : (rowSolutions 2195801 8 364).length=32 := by decide +kernel
theorem n2195801_c8_prefix365 : (solutionPrefix 2195801 8 365).length=5924 :=
  prefix_length_next 2195801 8 364 5892 32 n2195801_c8_prefix364 n2195801_c8_row364

theorem n2195801_c8_row365 : (rowSolutions 2195801 8 365).length=32 := by decide +kernel
theorem n2195801_c8_prefix366 : (solutionPrefix 2195801 8 366).length=5956 :=
  prefix_length_next 2195801 8 365 5924 32 n2195801_c8_prefix365 n2195801_c8_row365

theorem n2195801_c8_row366 : (rowSolutions 2195801 8 366).length=0 := by decide +kernel
theorem n2195801_c8_prefix367 : (solutionPrefix 2195801 8 367).length=5956 :=
  prefix_length_next 2195801 8 366 5956 0 n2195801_c8_prefix366 n2195801_c8_row366

theorem n2195801_c8_row367 : (rowSolutions 2195801 8 367).length=16 := by decide +kernel
theorem n2195801_c8_prefix368 : (solutionPrefix 2195801 8 368).length=5972 :=
  prefix_length_next 2195801 8 367 5956 16 n2195801_c8_prefix367 n2195801_c8_row367

theorem n2195801_c8_row368 : (rowSolutions 2195801 8 368).length=24 := by decide +kernel
theorem n2195801_c8_prefix369 : (solutionPrefix 2195801 8 369).length=5996 :=
  prefix_length_next 2195801 8 368 5972 24 n2195801_c8_prefix368 n2195801_c8_row368

theorem n2195801_c8_row369 : (rowSolutions 2195801 8 369).length=16 := by decide +kernel
theorem n2195801_c8_prefix370 : (solutionPrefix 2195801 8 370).length=6012 :=
  prefix_length_next 2195801 8 369 5996 16 n2195801_c8_prefix369 n2195801_c8_row369

theorem n2195801_c8_row370 : (rowSolutions 2195801 8 370).length=32 := by decide +kernel
theorem n2195801_c8_prefix371 : (solutionPrefix 2195801 8 371).length=6044 :=
  prefix_length_next 2195801 8 370 6012 32 n2195801_c8_prefix370 n2195801_c8_row370

theorem n2195801_c8_row371 : (rowSolutions 2195801 8 371).length=16 := by decide +kernel
theorem n2195801_c8_prefix372 : (solutionPrefix 2195801 8 372).length=6060 :=
  prefix_length_next 2195801 8 371 6044 16 n2195801_c8_prefix371 n2195801_c8_row371

theorem n2195801_c8_row372 : (rowSolutions 2195801 8 372).length=0 := by decide +kernel
theorem n2195801_c8_prefix373 : (solutionPrefix 2195801 8 373).length=6060 :=
  prefix_length_next 2195801 8 372 6060 0 n2195801_c8_prefix372 n2195801_c8_row372

theorem n2195801_c8_row373 : (rowSolutions 2195801 8 373).length=32 := by decide +kernel
theorem n2195801_c8_prefix374 : (solutionPrefix 2195801 8 374).length=6092 :=
  prefix_length_next 2195801 8 373 6060 32 n2195801_c8_prefix373 n2195801_c8_row373

theorem n2195801_c8_row374 : (rowSolutions 2195801 8 374).length=16 := by decide +kernel
theorem n2195801_c8_prefix375 : (solutionPrefix 2195801 8 375).length=6108 :=
  prefix_length_next 2195801 8 374 6092 16 n2195801_c8_prefix374 n2195801_c8_row374

theorem n2195801_c8_row375 : (rowSolutions 2195801 8 375).length=0 := by decide +kernel
theorem n2195801_c8_prefix376 : (solutionPrefix 2195801 8 376).length=6108 :=
  prefix_length_next 2195801 8 375 6108 0 n2195801_c8_prefix375 n2195801_c8_row375

theorem n2195801_c8_row376 : (rowSolutions 2195801 8 376).length=0 := by decide +kernel
theorem n2195801_c8_prefix377 : (solutionPrefix 2195801 8 377).length=6108 :=
  prefix_length_next 2195801 8 376 6108 0 n2195801_c8_prefix376 n2195801_c8_row376

theorem n2195801_c8_row377 : (rowSolutions 2195801 8 377).length=0 := by decide +kernel
theorem n2195801_c8_prefix378 : (solutionPrefix 2195801 8 378).length=6108 :=
  prefix_length_next 2195801 8 377 6108 0 n2195801_c8_prefix377 n2195801_c8_row377

theorem n2195801_c8_row378 : (rowSolutions 2195801 8 378).length=0 := by decide +kernel
theorem n2195801_c8_prefix379 : (solutionPrefix 2195801 8 379).length=6108 :=
  prefix_length_next 2195801 8 378 6108 0 n2195801_c8_prefix378 n2195801_c8_row378

theorem n2195801_c8_row379 : (rowSolutions 2195801 8 379).length=48 := by decide +kernel
theorem n2195801_c8_prefix380 : (solutionPrefix 2195801 8 380).length=6156 :=
  prefix_length_next 2195801 8 379 6108 48 n2195801_c8_prefix379 n2195801_c8_row379

theorem n2195801_c8_row380 : (rowSolutions 2195801 8 380).length=16 := by decide +kernel
theorem n2195801_c8_prefix381 : (solutionPrefix 2195801 8 381).length=6172 :=
  prefix_length_next 2195801 8 380 6156 16 n2195801_c8_prefix380 n2195801_c8_row380

theorem n2195801_c8_row381 : (rowSolutions 2195801 8 381).length=8 := by decide +kernel
theorem n2195801_c8_prefix382 : (solutionPrefix 2195801 8 382).length=6180 :=
  prefix_length_next 2195801 8 381 6172 8 n2195801_c8_prefix381 n2195801_c8_row381

theorem n2195801_c8_row382 : (rowSolutions 2195801 8 382).length=16 := by decide +kernel
theorem n2195801_c8_prefix383 : (solutionPrefix 2195801 8 383).length=6196 :=
  prefix_length_next 2195801 8 382 6180 16 n2195801_c8_prefix382 n2195801_c8_row382

theorem n2195801_c8_row383 : (rowSolutions 2195801 8 383).length=0 := by decide +kernel
theorem n2195801_c8_prefix384 : (solutionPrefix 2195801 8 384).length=6196 :=
  prefix_length_next 2195801 8 383 6196 0 n2195801_c8_prefix383 n2195801_c8_row383

theorem n2195801_c8_row384 : (rowSolutions 2195801 8 384).length=8 := by decide +kernel
theorem n2195801_c8_prefix385 : (solutionPrefix 2195801 8 385).length=6204 :=
  prefix_length_next 2195801 8 384 6196 8 n2195801_c8_prefix384 n2195801_c8_row384

theorem n2195801_c8_row385 : (rowSolutions 2195801 8 385).length=16 := by decide +kernel
theorem n2195801_c8_prefix386 : (solutionPrefix 2195801 8 386).length=6220 :=
  prefix_length_next 2195801 8 385 6204 16 n2195801_c8_prefix385 n2195801_c8_row385

theorem n2195801_c8_row386 : (rowSolutions 2195801 8 386).length=88 := by decide +kernel
theorem n2195801_c8_prefix387 : (solutionPrefix 2195801 8 387).length=6308 :=
  prefix_length_next 2195801 8 386 6220 88 n2195801_c8_prefix386 n2195801_c8_row386

theorem n2195801_c8_row387 : (rowSolutions 2195801 8 387).length=8 := by decide +kernel
theorem n2195801_c8_prefix388 : (solutionPrefix 2195801 8 388).length=6316 :=
  prefix_length_next 2195801 8 387 6308 8 n2195801_c8_prefix387 n2195801_c8_row387

theorem n2195801_c8_row388 : (rowSolutions 2195801 8 388).length=24 := by decide +kernel
theorem n2195801_c8_prefix389 : (solutionPrefix 2195801 8 389).length=6340 :=
  prefix_length_next 2195801 8 388 6316 24 n2195801_c8_prefix388 n2195801_c8_row388

theorem n2195801_c8_row389 : (rowSolutions 2195801 8 389).length=16 := by decide +kernel
theorem n2195801_c8_prefix390 : (solutionPrefix 2195801 8 390).length=6356 :=
  prefix_length_next 2195801 8 389 6340 16 n2195801_c8_prefix389 n2195801_c8_row389

theorem n2195801_c8_row390 : (rowSolutions 2195801 8 390).length=8 := by decide +kernel
theorem n2195801_c8_prefix391 : (solutionPrefix 2195801 8 391).length=6364 :=
  prefix_length_next 2195801 8 390 6356 8 n2195801_c8_prefix390 n2195801_c8_row390

theorem n2195801_c8_row391 : (rowSolutions 2195801 8 391).length=16 := by decide +kernel
theorem n2195801_c8_prefix392 : (solutionPrefix 2195801 8 392).length=6380 :=
  prefix_length_next 2195801 8 391 6364 16 n2195801_c8_prefix391 n2195801_c8_row391

theorem n2195801_c8_row392 : (rowSolutions 2195801 8 392).length=32 := by decide +kernel
theorem n2195801_c8_prefix393 : (solutionPrefix 2195801 8 393).length=6412 :=
  prefix_length_next 2195801 8 392 6380 32 n2195801_c8_prefix392 n2195801_c8_row392

theorem n2195801_c8_row393 : (rowSolutions 2195801 8 393).length=0 := by decide +kernel
theorem n2195801_c8_prefix394 : (solutionPrefix 2195801 8 394).length=6412 :=
  prefix_length_next 2195801 8 393 6412 0 n2195801_c8_prefix393 n2195801_c8_row393

theorem n2195801_c8_row394 : (rowSolutions 2195801 8 394).length=16 := by decide +kernel
theorem n2195801_c8_prefix395 : (solutionPrefix 2195801 8 395).length=6428 :=
  prefix_length_next 2195801 8 394 6412 16 n2195801_c8_prefix394 n2195801_c8_row394

theorem n2195801_c8_row395 : (rowSolutions 2195801 8 395).length=48 := by decide +kernel
theorem n2195801_c8_prefix396 : (solutionPrefix 2195801 8 396).length=6476 :=
  prefix_length_next 2195801 8 395 6428 48 n2195801_c8_prefix395 n2195801_c8_row395

theorem n2195801_c8_row396 : (rowSolutions 2195801 8 396).length=24 := by decide +kernel
theorem n2195801_c8_prefix397 : (solutionPrefix 2195801 8 397).length=6500 :=
  prefix_length_next 2195801 8 396 6476 24 n2195801_c8_prefix396 n2195801_c8_row396

theorem n2195801_c8_row397 : (rowSolutions 2195801 8 397).length=0 := by decide +kernel
theorem n2195801_c8_prefix398 : (solutionPrefix 2195801 8 398).length=6500 :=
  prefix_length_next 2195801 8 397 6500 0 n2195801_c8_prefix397 n2195801_c8_row397

theorem n2195801_c8_row398 : (rowSolutions 2195801 8 398).length=16 := by decide +kernel
theorem n2195801_c8_prefix399 : (solutionPrefix 2195801 8 399).length=6516 :=
  prefix_length_next 2195801 8 398 6500 16 n2195801_c8_prefix398 n2195801_c8_row398

theorem n2195801_c8_row399 : (rowSolutions 2195801 8 399).length=16 := by decide +kernel
theorem n2195801_c8_prefix400 : (solutionPrefix 2195801 8 400).length=6532 :=
  prefix_length_next 2195801 8 399 6516 16 n2195801_c8_prefix399 n2195801_c8_row399

theorem n2195801_c8_row400 : (rowSolutions 2195801 8 400).length=16 := by decide +kernel
theorem n2195801_c8_prefix401 : (solutionPrefix 2195801 8 401).length=6548 :=
  prefix_length_next 2195801 8 400 6532 16 n2195801_c8_prefix400 n2195801_c8_row400

theorem n2195801_c8_row401 : (rowSolutions 2195801 8 401).length=32 := by decide +kernel
theorem n2195801_c8_prefix402 : (solutionPrefix 2195801 8 402).length=6580 :=
  prefix_length_next 2195801 8 401 6548 32 n2195801_c8_prefix401 n2195801_c8_row401

theorem n2195801_c8_row402 : (rowSolutions 2195801 8 402).length=0 := by decide +kernel
theorem n2195801_c8_prefix403 : (solutionPrefix 2195801 8 403).length=6580 :=
  prefix_length_next 2195801 8 402 6580 0 n2195801_c8_prefix402 n2195801_c8_row402

theorem n2195801_c8_row403 : (rowSolutions 2195801 8 403).length=32 := by decide +kernel
theorem n2195801_c8_prefix404 : (solutionPrefix 2195801 8 404).length=6612 :=
  prefix_length_next 2195801 8 403 6580 32 n2195801_c8_prefix403 n2195801_c8_row403

theorem n2195801_c8_row404 : (rowSolutions 2195801 8 404).length=24 := by decide +kernel
theorem n2195801_c8_prefix405 : (solutionPrefix 2195801 8 405).length=6636 :=
  prefix_length_next 2195801 8 404 6612 24 n2195801_c8_prefix404 n2195801_c8_row404

theorem n2195801_c8_row405 : (rowSolutions 2195801 8 405).length=0 := by decide +kernel
theorem n2195801_c8_prefix406 : (solutionPrefix 2195801 8 406).length=6636 :=
  prefix_length_next 2195801 8 405 6636 0 n2195801_c8_prefix405 n2195801_c8_row405

theorem n2195801_c8_row406 : (rowSolutions 2195801 8 406).length=48 := by decide +kernel
theorem n2195801_c8_prefix407 : (solutionPrefix 2195801 8 407).length=6684 :=
  prefix_length_next 2195801 8 406 6636 48 n2195801_c8_prefix406 n2195801_c8_row406

theorem n2195801_c8_row407 : (rowSolutions 2195801 8 407).length=0 := by decide +kernel
theorem n2195801_c8_prefix408 : (solutionPrefix 2195801 8 408).length=6684 :=
  prefix_length_next 2195801 8 407 6684 0 n2195801_c8_prefix407 n2195801_c8_row407

theorem n2195801_c8_row408 : (rowSolutions 2195801 8 408).length=0 := by decide +kernel
theorem n2195801_c8_prefix409 : (solutionPrefix 2195801 8 409).length=6684 :=
  prefix_length_next 2195801 8 408 6684 0 n2195801_c8_prefix408 n2195801_c8_row408

theorem n2195801_c8_row409 : (rowSolutions 2195801 8 409).length=0 := by decide +kernel
theorem n2195801_c8_prefix410 : (solutionPrefix 2195801 8 410).length=6684 :=
  prefix_length_next 2195801 8 409 6684 0 n2195801_c8_prefix409 n2195801_c8_row409

theorem n2195801_c8_row410 : (rowSolutions 2195801 8 410).length=32 := by decide +kernel
theorem n2195801_c8_prefix411 : (solutionPrefix 2195801 8 411).length=6716 :=
  prefix_length_next 2195801 8 410 6684 32 n2195801_c8_prefix410 n2195801_c8_row410

theorem n2195801_c8_row411 : (rowSolutions 2195801 8 411).length=8 := by decide +kernel
theorem n2195801_c8_prefix412 : (solutionPrefix 2195801 8 412).length=6724 :=
  prefix_length_next 2195801 8 411 6716 8 n2195801_c8_prefix411 n2195801_c8_row411

theorem n2195801_c8_row412 : (rowSolutions 2195801 8 412).length=0 := by decide +kernel
theorem n2195801_c8_prefix413 : (solutionPrefix 2195801 8 413).length=6724 :=
  prefix_length_next 2195801 8 412 6724 0 n2195801_c8_prefix412 n2195801_c8_row412

theorem n2195801_c8_row413 : (rowSolutions 2195801 8 413).length=64 := by decide +kernel
theorem n2195801_c8_prefix414 : (solutionPrefix 2195801 8 414).length=6788 :=
  prefix_length_next 2195801 8 413 6724 64 n2195801_c8_prefix413 n2195801_c8_row413

theorem n2195801_c8_row414 : (rowSolutions 2195801 8 414).length=16 := by decide +kernel
theorem n2195801_c8_prefix415 : (solutionPrefix 2195801 8 415).length=6804 :=
  prefix_length_next 2195801 8 414 6788 16 n2195801_c8_prefix414 n2195801_c8_row414

theorem n2195801_c8_row415 : (rowSolutions 2195801 8 415).length=48 := by decide +kernel
theorem n2195801_c8_prefix416 : (solutionPrefix 2195801 8 416).length=6852 :=
  prefix_length_next 2195801 8 415 6804 48 n2195801_c8_prefix415 n2195801_c8_row415

theorem n2195801_c8_row416 : (rowSolutions 2195801 8 416).length=16 := by decide +kernel
theorem n2195801_c8_prefix417 : (solutionPrefix 2195801 8 417).length=6868 :=
  prefix_length_next 2195801 8 416 6852 16 n2195801_c8_prefix416 n2195801_c8_row416

theorem n2195801_c8_row417 : (rowSolutions 2195801 8 417).length=8 := by decide +kernel
theorem n2195801_c8_prefix418 : (solutionPrefix 2195801 8 418).length=6876 :=
  prefix_length_next 2195801 8 417 6868 8 n2195801_c8_prefix417 n2195801_c8_row417

theorem n2195801_c8_row418 : (rowSolutions 2195801 8 418).length=16 := by decide +kernel
theorem n2195801_c8_prefix419 : (solutionPrefix 2195801 8 419).length=6892 :=
  prefix_length_next 2195801 8 418 6876 16 n2195801_c8_prefix418 n2195801_c8_row418

theorem n2195801_c8_row419 : (rowSolutions 2195801 8 419).length=0 := by decide +kernel
theorem n2195801_c8_prefix420 : (solutionPrefix 2195801 8 420).length=6892 :=
  prefix_length_next 2195801 8 419 6892 0 n2195801_c8_prefix419 n2195801_c8_row419

theorem n2195801_c8_row420 : (rowSolutions 2195801 8 420).length=16 := by decide +kernel
theorem n2195801_c8_prefix421 : (solutionPrefix 2195801 8 421).length=6908 :=
  prefix_length_next 2195801 8 420 6892 16 n2195801_c8_prefix420 n2195801_c8_row420

theorem n2195801_c8_row421 : (rowSolutions 2195801 8 421).length=0 := by decide +kernel
theorem n2195801_c8_prefix422 : (solutionPrefix 2195801 8 422).length=6908 :=
  prefix_length_next 2195801 8 421 6908 0 n2195801_c8_prefix421 n2195801_c8_row421

theorem n2195801_c8_row422 : (rowSolutions 2195801 8 422).length=0 := by decide +kernel
theorem n2195801_c8_prefix423 : (solutionPrefix 2195801 8 423).length=6908 :=
  prefix_length_next 2195801 8 422 6908 0 n2195801_c8_prefix422 n2195801_c8_row422

theorem n2195801_c8_row423 : (rowSolutions 2195801 8 423).length=8 := by decide +kernel
theorem n2195801_c8_prefix424 : (solutionPrefix 2195801 8 424).length=6916 :=
  prefix_length_next 2195801 8 423 6908 8 n2195801_c8_prefix423 n2195801_c8_row423

theorem n2195801_c8_row424 : (rowSolutions 2195801 8 424).length=0 := by decide +kernel
theorem n2195801_c8_prefix425 : (solutionPrefix 2195801 8 425).length=6916 :=
  prefix_length_next 2195801 8 424 6916 0 n2195801_c8_prefix424 n2195801_c8_row424

theorem n2195801_c8_row425 : (rowSolutions 2195801 8 425).length=16 := by decide +kernel
theorem n2195801_c8_prefix426 : (solutionPrefix 2195801 8 426).length=6932 :=
  prefix_length_next 2195801 8 425 6916 16 n2195801_c8_prefix425 n2195801_c8_row425

theorem n2195801_c8_row426 : (rowSolutions 2195801 8 426).length=16 := by decide +kernel
theorem n2195801_c8_prefix427 : (solutionPrefix 2195801 8 427).length=6948 :=
  prefix_length_next 2195801 8 426 6932 16 n2195801_c8_prefix426 n2195801_c8_row426

theorem n2195801_c8_row427 : (rowSolutions 2195801 8 427).length=16 := by decide +kernel
theorem n2195801_c8_prefix428 : (solutionPrefix 2195801 8 428).length=6964 :=
  prefix_length_next 2195801 8 427 6948 16 n2195801_c8_prefix427 n2195801_c8_row427

theorem n2195801_c8_row428 : (rowSolutions 2195801 8 428).length=0 := by decide +kernel
theorem n2195801_c8_prefix429 : (solutionPrefix 2195801 8 429).length=6964 :=
  prefix_length_next 2195801 8 428 6964 0 n2195801_c8_prefix428 n2195801_c8_row428

theorem n2195801_c8_row429 : (rowSolutions 2195801 8 429).length=8 := by decide +kernel
theorem n2195801_c8_prefix430 : (solutionPrefix 2195801 8 430).length=6972 :=
  prefix_length_next 2195801 8 429 6964 8 n2195801_c8_prefix429 n2195801_c8_row429

theorem n2195801_c8_row430 : (rowSolutions 2195801 8 430).length=32 := by decide +kernel
theorem n2195801_c8_prefix431 : (solutionPrefix 2195801 8 431).length=7004 :=
  prefix_length_next 2195801 8 430 6972 32 n2195801_c8_prefix430 n2195801_c8_row430

theorem n2195801_c8_row431 : (rowSolutions 2195801 8 431).length=24 := by decide +kernel
theorem n2195801_c8_prefix432 : (solutionPrefix 2195801 8 432).length=7028 :=
  prefix_length_next 2195801 8 431 7004 24 n2195801_c8_prefix431 n2195801_c8_row431

theorem n2195801_c8_row432 : (rowSolutions 2195801 8 432).length=8 := by decide +kernel
theorem n2195801_c8_prefix433 : (solutionPrefix 2195801 8 433).length=7036 :=
  prefix_length_next 2195801 8 432 7028 8 n2195801_c8_prefix432 n2195801_c8_row432

theorem n2195801_c8_row433 : (rowSolutions 2195801 8 433).length=0 := by decide +kernel
theorem n2195801_c8_prefix434 : (solutionPrefix 2195801 8 434).length=7036 :=
  prefix_length_next 2195801 8 433 7036 0 n2195801_c8_prefix433 n2195801_c8_row433

theorem n2195801_c8_row434 : (rowSolutions 2195801 8 434).length=0 := by decide +kernel
theorem n2195801_c8_prefix435 : (solutionPrefix 2195801 8 435).length=7036 :=
  prefix_length_next 2195801 8 434 7036 0 n2195801_c8_prefix434 n2195801_c8_row434

theorem n2195801_c8_row435 : (rowSolutions 2195801 8 435).length=8 := by decide +kernel
theorem n2195801_c8_prefix436 : (solutionPrefix 2195801 8 436).length=7044 :=
  prefix_length_next 2195801 8 435 7036 8 n2195801_c8_prefix435 n2195801_c8_row435

theorem n2195801_c8_row436 : (rowSolutions 2195801 8 436).length=0 := by decide +kernel
theorem n2195801_c8_prefix437 : (solutionPrefix 2195801 8 437).length=7044 :=
  prefix_length_next 2195801 8 436 7044 0 n2195801_c8_prefix436 n2195801_c8_row436

theorem n2195801_c8_row437 : (rowSolutions 2195801 8 437).length=32 := by decide +kernel
theorem n2195801_c8_prefix438 : (solutionPrefix 2195801 8 438).length=7076 :=
  prefix_length_next 2195801 8 437 7044 32 n2195801_c8_prefix437 n2195801_c8_row437

theorem n2195801_c8_row438 : (rowSolutions 2195801 8 438).length=8 := by decide +kernel
theorem n2195801_c8_prefix439 : (solutionPrefix 2195801 8 439).length=7084 :=
  prefix_length_next 2195801 8 438 7076 8 n2195801_c8_prefix438 n2195801_c8_row438

theorem n2195801_c8_row439 : (rowSolutions 2195801 8 439).length=0 := by decide +kernel
theorem n2195801_c8_prefix440 : (solutionPrefix 2195801 8 440).length=7084 :=
  prefix_length_next 2195801 8 439 7084 0 n2195801_c8_prefix439 n2195801_c8_row439

theorem n2195801_c8_row440 : (rowSolutions 2195801 8 440).length=0 := by decide +kernel
theorem n2195801_c8_prefix441 : (solutionPrefix 2195801 8 441).length=7084 :=
  prefix_length_next 2195801 8 440 7084 0 n2195801_c8_prefix440 n2195801_c8_row440

theorem n2195801_c8_row441 : (rowSolutions 2195801 8 441).length=0 := by decide +kernel
theorem n2195801_c8_prefix442 : (solutionPrefix 2195801 8 442).length=7084 :=
  prefix_length_next 2195801 8 441 7084 0 n2195801_c8_prefix441 n2195801_c8_row441

theorem n2195801_c8_row442 : (rowSolutions 2195801 8 442).length=24 := by decide +kernel
theorem n2195801_c8_prefix443 : (solutionPrefix 2195801 8 443).length=7108 :=
  prefix_length_next 2195801 8 442 7084 24 n2195801_c8_prefix442 n2195801_c8_row442

theorem n2195801_c8_row443 : (rowSolutions 2195801 8 443).length=32 := by decide +kernel
theorem n2195801_c8_prefix444 : (solutionPrefix 2195801 8 444).length=7140 :=
  prefix_length_next 2195801 8 443 7108 32 n2195801_c8_prefix443 n2195801_c8_row443

theorem n2195801_c8_row444 : (rowSolutions 2195801 8 444).length=16 := by decide +kernel
theorem n2195801_c8_prefix445 : (solutionPrefix 2195801 8 445).length=7156 :=
  prefix_length_next 2195801 8 444 7140 16 n2195801_c8_prefix444 n2195801_c8_row444

theorem n2195801_c8_row445 : (rowSolutions 2195801 8 445).length=0 := by decide +kernel
theorem n2195801_c8_prefix446 : (solutionPrefix 2195801 8 446).length=7156 :=
  prefix_length_next 2195801 8 445 7156 0 n2195801_c8_prefix445 n2195801_c8_row445

theorem n2195801_c8_row446 : (rowSolutions 2195801 8 446).length=16 := by decide +kernel
theorem n2195801_c8_prefix447 : (solutionPrefix 2195801 8 447).length=7172 :=
  prefix_length_next 2195801 8 446 7156 16 n2195801_c8_prefix446 n2195801_c8_row446

theorem n2195801_c8_row447 : (rowSolutions 2195801 8 447).length=32 := by decide +kernel
theorem n2195801_c8_prefix448 : (solutionPrefix 2195801 8 448).length=7204 :=
  prefix_length_next 2195801 8 447 7172 32 n2195801_c8_prefix447 n2195801_c8_row447

theorem n2195801_c8_row448 : (rowSolutions 2195801 8 448).length=0 := by decide +kernel
theorem n2195801_c8_prefix449 : (solutionPrefix 2195801 8 449).length=7204 :=
  prefix_length_next 2195801 8 448 7204 0 n2195801_c8_prefix448 n2195801_c8_row448

theorem n2195801_c8_row449 : (rowSolutions 2195801 8 449).length=48 := by decide +kernel
theorem n2195801_c8_prefix450 : (solutionPrefix 2195801 8 450).length=7252 :=
  prefix_length_next 2195801 8 449 7204 48 n2195801_c8_prefix449 n2195801_c8_row449

theorem n2195801_c8_row450 : (rowSolutions 2195801 8 450).length=0 := by decide +kernel
theorem n2195801_c8_prefix451 : (solutionPrefix 2195801 8 451).length=7252 :=
  prefix_length_next 2195801 8 450 7252 0 n2195801_c8_prefix450 n2195801_c8_row450

theorem n2195801_c8_row451 : (rowSolutions 2195801 8 451).length=32 := by decide +kernel
theorem n2195801_c8_prefix452 : (solutionPrefix 2195801 8 452).length=7284 :=
  prefix_length_next 2195801 8 451 7252 32 n2195801_c8_prefix451 n2195801_c8_row451

theorem n2195801_c8_row452 : (rowSolutions 2195801 8 452).length=16 := by decide +kernel
theorem n2195801_c8_prefix453 : (solutionPrefix 2195801 8 453).length=7300 :=
  prefix_length_next 2195801 8 452 7284 16 n2195801_c8_prefix452 n2195801_c8_row452

theorem n2195801_c8_row453 : (rowSolutions 2195801 8 453).length=8 := by decide +kernel
theorem n2195801_c8_prefix454 : (solutionPrefix 2195801 8 454).length=7308 :=
  prefix_length_next 2195801 8 453 7300 8 n2195801_c8_prefix453 n2195801_c8_row453

theorem n2195801_c8_row454 : (rowSolutions 2195801 8 454).length=32 := by decide +kernel
theorem n2195801_c8_prefix455 : (solutionPrefix 2195801 8 455).length=7340 :=
  prefix_length_next 2195801 8 454 7308 32 n2195801_c8_prefix454 n2195801_c8_row454

theorem n2195801_c8_row455 : (rowSolutions 2195801 8 455).length=48 := by decide +kernel
theorem n2195801_c8_prefix456 : (solutionPrefix 2195801 8 456).length=7388 :=
  prefix_length_next 2195801 8 455 7340 48 n2195801_c8_prefix455 n2195801_c8_row455

theorem n2195801_c8_row456 : (rowSolutions 2195801 8 456).length=8 := by decide +kernel
theorem n2195801_c8_prefix457 : (solutionPrefix 2195801 8 457).length=7396 :=
  prefix_length_next 2195801 8 456 7388 8 n2195801_c8_prefix456 n2195801_c8_row456

theorem n2195801_c8_row457 : (rowSolutions 2195801 8 457).length=16 := by decide +kernel
theorem n2195801_c8_prefix458 : (solutionPrefix 2195801 8 458).length=7412 :=
  prefix_length_next 2195801 8 457 7396 16 n2195801_c8_prefix457 n2195801_c8_row457

theorem n2195801_c8_row458 : (rowSolutions 2195801 8 458).length=48 := by decide +kernel
theorem n2195801_c8_prefix459 : (solutionPrefix 2195801 8 459).length=7460 :=
  prefix_length_next 2195801 8 458 7412 48 n2195801_c8_prefix458 n2195801_c8_row458

theorem n2195801_c8_row459 : (rowSolutions 2195801 8 459).length=0 := by decide +kernel
theorem n2195801_c8_prefix460 : (solutionPrefix 2195801 8 460).length=7460 :=
  prefix_length_next 2195801 8 459 7460 0 n2195801_c8_prefix459 n2195801_c8_row459

theorem n2195801_c8_row460 : (rowSolutions 2195801 8 460).length=24 := by decide +kernel
theorem n2195801_c8_prefix461 : (solutionPrefix 2195801 8 461).length=7484 :=
  prefix_length_next 2195801 8 460 7460 24 n2195801_c8_prefix460 n2195801_c8_row460

theorem n2195801_c8_row461 : (rowSolutions 2195801 8 461).length=16 := by decide +kernel
theorem n2195801_c8_prefix462 : (solutionPrefix 2195801 8 462).length=7500 :=
  prefix_length_next 2195801 8 461 7484 16 n2195801_c8_prefix461 n2195801_c8_row461

theorem n2195801_c8_row462 : (rowSolutions 2195801 8 462).length=8 := by decide +kernel
theorem n2195801_c8_prefix463 : (solutionPrefix 2195801 8 463).length=7508 :=
  prefix_length_next 2195801 8 462 7500 8 n2195801_c8_prefix462 n2195801_c8_row462

theorem n2195801_c8_row463 : (rowSolutions 2195801 8 463).length=0 := by decide +kernel
theorem n2195801_c8_prefix464 : (solutionPrefix 2195801 8 464).length=7508 :=
  prefix_length_next 2195801 8 463 7508 0 n2195801_c8_prefix463 n2195801_c8_row463

theorem n2195801_c8_row464 : (rowSolutions 2195801 8 464).length=32 := by decide +kernel
theorem n2195801_c8_prefix465 : (solutionPrefix 2195801 8 465).length=7540 :=
  prefix_length_next 2195801 8 464 7508 32 n2195801_c8_prefix464 n2195801_c8_row464

theorem n2195801_c8_row465 : (rowSolutions 2195801 8 465).length=0 := by decide +kernel
theorem n2195801_c8_prefix466 : (solutionPrefix 2195801 8 466).length=7540 :=
  prefix_length_next 2195801 8 465 7540 0 n2195801_c8_prefix465 n2195801_c8_row465

theorem n2195801_c8_row466 : (rowSolutions 2195801 8 466).length=16 := by decide +kernel
theorem n2195801_c8_prefix467 : (solutionPrefix 2195801 8 467).length=7556 :=
  prefix_length_next 2195801 8 466 7540 16 n2195801_c8_prefix466 n2195801_c8_row466

theorem n2195801_c8_row467 : (rowSolutions 2195801 8 467).length=40 := by decide +kernel
theorem n2195801_c8_prefix468 : (solutionPrefix 2195801 8 468).length=7596 :=
  prefix_length_next 2195801 8 467 7556 40 n2195801_c8_prefix467 n2195801_c8_row467

theorem n2195801_c8_row468 : (rowSolutions 2195801 8 468).length=8 := by decide +kernel
theorem n2195801_c8_prefix469 : (solutionPrefix 2195801 8 469).length=7604 :=
  prefix_length_next 2195801 8 468 7596 8 n2195801_c8_prefix468 n2195801_c8_row468

theorem n2195801_c8_row469 : (rowSolutions 2195801 8 469).length=0 := by decide +kernel
theorem n2195801_c8_prefix470 : (solutionPrefix 2195801 8 470).length=7604 :=
  prefix_length_next 2195801 8 469 7604 0 n2195801_c8_prefix469 n2195801_c8_row469

theorem n2195801_c8_row470 : (rowSolutions 2195801 8 470).length=16 := by decide +kernel
theorem n2195801_c8_prefix471 : (solutionPrefix 2195801 8 471).length=7620 :=
  prefix_length_next 2195801 8 470 7604 16 n2195801_c8_prefix470 n2195801_c8_row470

theorem n2195801_c8_row471 : (rowSolutions 2195801 8 471).length=0 := by decide +kernel
theorem n2195801_c8_prefix472 : (solutionPrefix 2195801 8 472).length=7620 :=
  prefix_length_next 2195801 8 471 7620 0 n2195801_c8_prefix471 n2195801_c8_row471

theorem n2195801_c8_row472 : (rowSolutions 2195801 8 472).length=32 := by decide +kernel
theorem n2195801_c8_prefix473 : (solutionPrefix 2195801 8 473).length=7652 :=
  prefix_length_next 2195801 8 472 7620 32 n2195801_c8_prefix472 n2195801_c8_row472

theorem n2195801_c8_row473 : (rowSolutions 2195801 8 473).length=32 := by decide +kernel
theorem n2195801_c8_prefix474 : (solutionPrefix 2195801 8 474).length=7684 :=
  prefix_length_next 2195801 8 473 7652 32 n2195801_c8_prefix473 n2195801_c8_row473

theorem n2195801_c8_row474 : (rowSolutions 2195801 8 474).length=8 := by decide +kernel
theorem n2195801_c8_prefix475 : (solutionPrefix 2195801 8 475).length=7692 :=
  prefix_length_next 2195801 8 474 7684 8 n2195801_c8_prefix474 n2195801_c8_row474

theorem n2195801_c8_row475 : (rowSolutions 2195801 8 475).length=16 := by decide +kernel
theorem n2195801_c8_prefix476 : (solutionPrefix 2195801 8 476).length=7708 :=
  prefix_length_next 2195801 8 475 7692 16 n2195801_c8_prefix475 n2195801_c8_row475

theorem n2195801_c8_row476 : (rowSolutions 2195801 8 476).length=24 := by decide +kernel
theorem n2195801_c8_prefix477 : (solutionPrefix 2195801 8 477).length=7732 :=
  prefix_length_next 2195801 8 476 7708 24 n2195801_c8_prefix476 n2195801_c8_row476

theorem n2195801_c8_row477 : (rowSolutions 2195801 8 477).length=8 := by decide +kernel
theorem n2195801_c8_prefix478 : (solutionPrefix 2195801 8 478).length=7740 :=
  prefix_length_next 2195801 8 477 7732 8 n2195801_c8_prefix477 n2195801_c8_row477

theorem n2195801_c8_row478 : (rowSolutions 2195801 8 478).length=32 := by decide +kernel
theorem n2195801_c8_prefix479 : (solutionPrefix 2195801 8 479).length=7772 :=
  prefix_length_next 2195801 8 478 7740 32 n2195801_c8_prefix478 n2195801_c8_row478

theorem n2195801_c8_row479 : (rowSolutions 2195801 8 479).length=16 := by decide +kernel
theorem n2195801_c8_prefix480 : (solutionPrefix 2195801 8 480).length=7788 :=
  prefix_length_next 2195801 8 479 7772 16 n2195801_c8_prefix479 n2195801_c8_row479

theorem n2195801_c8_row480 : (rowSolutions 2195801 8 480).length=8 := by decide +kernel
theorem n2195801_c8_prefix481 : (solutionPrefix 2195801 8 481).length=7796 :=
  prefix_length_next 2195801 8 480 7788 8 n2195801_c8_prefix480 n2195801_c8_row480

theorem n2195801_c8_row481 : (rowSolutions 2195801 8 481).length=32 := by decide +kernel
theorem n2195801_c8_prefix482 : (solutionPrefix 2195801 8 482).length=7828 :=
  prefix_length_next 2195801 8 481 7796 32 n2195801_c8_prefix481 n2195801_c8_row481

theorem n2195801_c8_row482 : (rowSolutions 2195801 8 482).length=16 := by decide +kernel
theorem n2195801_c8_prefix483 : (solutionPrefix 2195801 8 483).length=7844 :=
  prefix_length_next 2195801 8 482 7828 16 n2195801_c8_prefix482 n2195801_c8_row482

theorem n2195801_c8_row483 : (rowSolutions 2195801 8 483).length=8 := by decide +kernel
theorem n2195801_c8_prefix484 : (solutionPrefix 2195801 8 484).length=7852 :=
  prefix_length_next 2195801 8 483 7844 8 n2195801_c8_prefix483 n2195801_c8_row483

theorem n2195801_c8_row484 : (rowSolutions 2195801 8 484).length=16 := by decide +kernel
theorem n2195801_c8_prefix485 : (solutionPrefix 2195801 8 485).length=7868 :=
  prefix_length_next 2195801 8 484 7852 16 n2195801_c8_prefix484 n2195801_c8_row484

theorem n2195801_c8_row485 : (rowSolutions 2195801 8 485).length=48 := by decide +kernel
theorem n2195801_c8_prefix486 : (solutionPrefix 2195801 8 486).length=7916 :=
  prefix_length_next 2195801 8 485 7868 48 n2195801_c8_prefix485 n2195801_c8_row485

theorem n2195801_c8_row486 : (rowSolutions 2195801 8 486).length=0 := by decide +kernel
theorem n2195801_c8_prefix487 : (solutionPrefix 2195801 8 487).length=7916 :=
  prefix_length_next 2195801 8 486 7916 0 n2195801_c8_prefix486 n2195801_c8_row486

theorem n2195801_c8_row487 : (rowSolutions 2195801 8 487).length=24 := by decide +kernel
theorem n2195801_c8_prefix488 : (solutionPrefix 2195801 8 488).length=7940 :=
  prefix_length_next 2195801 8 487 7916 24 n2195801_c8_prefix487 n2195801_c8_row487

theorem n2195801_c8_row488 : (rowSolutions 2195801 8 488).length=64 := by decide +kernel
theorem n2195801_c8_prefix489 : (solutionPrefix 2195801 8 489).length=8004 :=
  prefix_length_next 2195801 8 488 7940 64 n2195801_c8_prefix488 n2195801_c8_row488

theorem n2195801_c8_row489 : (rowSolutions 2195801 8 489).length=8 := by decide +kernel
theorem n2195801_c8_prefix490 : (solutionPrefix 2195801 8 490).length=8012 :=
  prefix_length_next 2195801 8 489 8004 8 n2195801_c8_prefix489 n2195801_c8_row489

theorem n2195801_c8_row490 : (rowSolutions 2195801 8 490).length=0 := by decide +kernel
theorem n2195801_c8_prefix491 : (solutionPrefix 2195801 8 491).length=8012 :=
  prefix_length_next 2195801 8 490 8012 0 n2195801_c8_prefix490 n2195801_c8_row490

theorem n2195801_c8_row491 : (rowSolutions 2195801 8 491).length=16 := by decide +kernel
theorem n2195801_c8_prefix492 : (solutionPrefix 2195801 8 492).length=8028 :=
  prefix_length_next 2195801 8 491 8012 16 n2195801_c8_prefix491 n2195801_c8_row491

theorem n2195801_c8_row492 : (rowSolutions 2195801 8 492).length=0 := by decide +kernel
theorem n2195801_c8_prefix493 : (solutionPrefix 2195801 8 493).length=8028 :=
  prefix_length_next 2195801 8 492 8028 0 n2195801_c8_prefix492 n2195801_c8_row492

theorem n2195801_c8_row493 : (rowSolutions 2195801 8 493).length=0 := by decide +kernel
theorem n2195801_c8_prefix494 : (solutionPrefix 2195801 8 494).length=8028 :=
  prefix_length_next 2195801 8 493 8028 0 n2195801_c8_prefix493 n2195801_c8_row493

theorem n2195801_c8_row494 : (rowSolutions 2195801 8 494).length=0 := by decide +kernel
theorem n2195801_c8_prefix495 : (solutionPrefix 2195801 8 495).length=8028 :=
  prefix_length_next 2195801 8 494 8028 0 n2195801_c8_prefix494 n2195801_c8_row494

theorem n2195801_c8_row495 : (rowSolutions 2195801 8 495).length=8 := by decide +kernel
theorem n2195801_c8_prefix496 : (solutionPrefix 2195801 8 496).length=8036 :=
  prefix_length_next 2195801 8 495 8028 8 n2195801_c8_prefix495 n2195801_c8_row495

theorem n2195801_c8_row496 : (rowSolutions 2195801 8 496).length=48 := by decide +kernel
theorem n2195801_c8_prefix497 : (solutionPrefix 2195801 8 497).length=8084 :=
  prefix_length_next 2195801 8 496 8036 48 n2195801_c8_prefix496 n2195801_c8_row496

theorem n2195801_c8_row497 : (rowSolutions 2195801 8 497).length=16 := by decide +kernel
theorem n2195801_c8_prefix498 : (solutionPrefix 2195801 8 498).length=8100 :=
  prefix_length_next 2195801 8 497 8084 16 n2195801_c8_prefix497 n2195801_c8_row497

theorem n2195801_c8_row498 : (rowSolutions 2195801 8 498).length=16 := by decide +kernel
theorem n2195801_c8_prefix499 : (solutionPrefix 2195801 8 499).length=8116 :=
  prefix_length_next 2195801 8 498 8100 16 n2195801_c8_prefix498 n2195801_c8_row498

theorem n2195801_c8_row499 : (rowSolutions 2195801 8 499).length=16 := by decide +kernel
theorem n2195801_c8_prefix500 : (solutionPrefix 2195801 8 500).length=8132 :=
  prefix_length_next 2195801 8 499 8116 16 n2195801_c8_prefix499 n2195801_c8_row499

theorem n2195801_c8_row500 : (rowSolutions 2195801 8 500).length=16 := by decide +kernel
theorem n2195801_c8_prefix501 : (solutionPrefix 2195801 8 501).length=8148 :=
  prefix_length_next 2195801 8 500 8132 16 n2195801_c8_prefix500 n2195801_c8_row500

theorem n2195801_c8_row501 : (rowSolutions 2195801 8 501).length=8 := by decide +kernel
theorem n2195801_c8_prefix502 : (solutionPrefix 2195801 8 502).length=8156 :=
  prefix_length_next 2195801 8 501 8148 8 n2195801_c8_prefix501 n2195801_c8_row501

theorem n2195801_c8_row502 : (rowSolutions 2195801 8 502).length=0 := by decide +kernel
theorem n2195801_c8_prefix503 : (solutionPrefix 2195801 8 503).length=8156 :=
  prefix_length_next 2195801 8 502 8156 0 n2195801_c8_prefix502 n2195801_c8_row502

theorem n2195801_c8_row503 : (rowSolutions 2195801 8 503).length=24 := by decide +kernel
theorem n2195801_c8_prefix504 : (solutionPrefix 2195801 8 504).length=8180 :=
  prefix_length_next 2195801 8 503 8156 24 n2195801_c8_prefix503 n2195801_c8_row503

theorem n2195801_c8_row504 : (rowSolutions 2195801 8 504).length=8 := by decide +kernel
theorem n2195801_c8_prefix505 : (solutionPrefix 2195801 8 505).length=8188 :=
  prefix_length_next 2195801 8 504 8180 8 n2195801_c8_prefix504 n2195801_c8_row504

theorem n2195801_c8_row505 : (rowSolutions 2195801 8 505).length=80 := by decide +kernel
theorem n2195801_c8_prefix506 : (solutionPrefix 2195801 8 506).length=8268 :=
  prefix_length_next 2195801 8 505 8188 80 n2195801_c8_prefix505 n2195801_c8_row505

theorem n2195801_c8_row506 : (rowSolutions 2195801 8 506).length=16 := by decide +kernel
theorem n2195801_c8_prefix507 : (solutionPrefix 2195801 8 507).length=8284 :=
  prefix_length_next 2195801 8 506 8268 16 n2195801_c8_prefix506 n2195801_c8_row506

theorem n2195801_c8_row507 : (rowSolutions 2195801 8 507).length=8 := by decide +kernel
theorem n2195801_c8_prefix508 : (solutionPrefix 2195801 8 508).length=8292 :=
  prefix_length_next 2195801 8 507 8284 8 n2195801_c8_prefix507 n2195801_c8_row507

theorem n2195801_c8_row508 : (rowSolutions 2195801 8 508).length=32 := by decide +kernel
theorem n2195801_c8_prefix509 : (solutionPrefix 2195801 8 509).length=8324 :=
  prefix_length_next 2195801 8 508 8292 32 n2195801_c8_prefix508 n2195801_c8_row508

theorem n2195801_c8_row509 : (rowSolutions 2195801 8 509).length=16 := by decide +kernel
theorem n2195801_c8_prefix510 : (solutionPrefix 2195801 8 510).length=8340 :=
  prefix_length_next 2195801 8 509 8324 16 n2195801_c8_prefix509 n2195801_c8_row509

theorem n2195801_c8_row510 : (rowSolutions 2195801 8 510).length=8 := by decide +kernel
theorem n2195801_c8_prefix511 : (solutionPrefix 2195801 8 511).length=8348 :=
  prefix_length_next 2195801 8 510 8340 8 n2195801_c8_prefix510 n2195801_c8_row510

theorem n2195801_c8_row511 : (rowSolutions 2195801 8 511).length=0 := by decide +kernel
theorem n2195801_c8_prefix512 : (solutionPrefix 2195801 8 512).length=8348 :=
  prefix_length_next 2195801 8 511 8348 0 n2195801_c8_prefix511 n2195801_c8_row511

#print axioms n2195801_c8_prefix512

theorem n2195801_c8_row512 : (rowSolutions 2195801 8 512).length=48 := by decide +kernel
theorem n2195801_c8_prefix513 : (solutionPrefix 2195801 8 513).length=8396 :=
  prefix_length_next 2195801 8 512 8348 48 n2195801_c8_prefix512 n2195801_c8_row512

theorem n2195801_c8_row513 : (rowSolutions 2195801 8 513).length=0 := by decide +kernel
theorem n2195801_c8_prefix514 : (solutionPrefix 2195801 8 514).length=8396 :=
  prefix_length_next 2195801 8 513 8396 0 n2195801_c8_prefix513 n2195801_c8_row513

theorem n2195801_c8_row514 : (rowSolutions 2195801 8 514).length=24 := by decide +kernel
theorem n2195801_c8_prefix515 : (solutionPrefix 2195801 8 515).length=8420 :=
  prefix_length_next 2195801 8 514 8396 24 n2195801_c8_prefix514 n2195801_c8_row514

theorem n2195801_c8_row515 : (rowSolutions 2195801 8 515).length=32 := by decide +kernel
theorem n2195801_c8_prefix516 : (solutionPrefix 2195801 8 516).length=8452 :=
  prefix_length_next 2195801 8 515 8420 32 n2195801_c8_prefix515 n2195801_c8_row515

theorem n2195801_c8_row516 : (rowSolutions 2195801 8 516).length=0 := by decide +kernel
theorem n2195801_c8_prefix517 : (solutionPrefix 2195801 8 517).length=8452 :=
  prefix_length_next 2195801 8 516 8452 0 n2195801_c8_prefix516 n2195801_c8_row516

theorem n2195801_c8_row517 : (rowSolutions 2195801 8 517).length=16 := by decide +kernel
theorem n2195801_c8_prefix518 : (solutionPrefix 2195801 8 518).length=8468 :=
  prefix_length_next 2195801 8 517 8452 16 n2195801_c8_prefix517 n2195801_c8_row517

theorem n2195801_c8_row518 : (rowSolutions 2195801 8 518).length=0 := by decide +kernel
theorem n2195801_c8_prefix519 : (solutionPrefix 2195801 8 519).length=8468 :=
  prefix_length_next 2195801 8 518 8468 0 n2195801_c8_prefix518 n2195801_c8_row518

theorem n2195801_c8_row519 : (rowSolutions 2195801 8 519).length=16 := by decide +kernel
theorem n2195801_c8_prefix520 : (solutionPrefix 2195801 8 520).length=8484 :=
  prefix_length_next 2195801 8 519 8468 16 n2195801_c8_prefix519 n2195801_c8_row519

theorem n2195801_c8_row520 : (rowSolutions 2195801 8 520).length=16 := by decide +kernel
theorem n2195801_c8_prefix521 : (solutionPrefix 2195801 8 521).length=8500 :=
  prefix_length_next 2195801 8 520 8484 16 n2195801_c8_prefix520 n2195801_c8_row520

theorem n2195801_c8_row521 : (rowSolutions 2195801 8 521).length=0 := by decide +kernel
theorem n2195801_c8_prefix522 : (solutionPrefix 2195801 8 522).length=8500 :=
  prefix_length_next 2195801 8 521 8500 0 n2195801_c8_prefix521 n2195801_c8_row521

theorem n2195801_c8_row522 : (rowSolutions 2195801 8 522).length=16 := by decide +kernel
theorem n2195801_c8_prefix523 : (solutionPrefix 2195801 8 523).length=8516 :=
  prefix_length_next 2195801 8 522 8500 16 n2195801_c8_prefix522 n2195801_c8_row522

theorem n2195801_c8_row523 : (rowSolutions 2195801 8 523).length=12 := by decide +kernel
theorem n2195801_c8_prefix524 : (solutionPrefix 2195801 8 524).length=8528 :=
  prefix_length_next 2195801 8 523 8516 12 n2195801_c8_prefix523 n2195801_c8_row523

theorem count2195801_8 : (solutionList 2195801 8).length=8528 := by
  exact solutionList_length_of_prefix 2195801 8 524 8528
    (by decide +kernel) n2195801_c8_prefix524

#print axioms count2195801_8

end CongruentTunnell135
