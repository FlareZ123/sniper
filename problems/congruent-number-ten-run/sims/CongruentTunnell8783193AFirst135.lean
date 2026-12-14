import CongruentTunnellDefinitions135

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace CongruentTunnell135

theorem n8783193_c8_prefix0 : (solutionPrefix 8783193 8 0).length=0 := rfl

theorem n8783193_c8_row0 : (rowSolutions 8783193 8 0).length=0 := by decide +kernel
theorem n8783193_c8_prefix1 : (solutionPrefix 8783193 8 1).length=0 :=
  prefix_length_next 8783193 8 0 0 0 n8783193_c8_prefix0 n8783193_c8_row0

#print axioms n8783193_c8_prefix1

theorem n8783193_c8_row1 : (rowSolutions 8783193 8 1).length=0 := by decide +kernel
theorem n8783193_c8_prefix2 : (solutionPrefix 8783193 8 2).length=0 :=
  prefix_length_next 8783193 8 1 0 0 n8783193_c8_prefix1 n8783193_c8_row1

theorem n8783193_c8_row2 : (rowSolutions 8783193 8 2).length=8 := by decide +kernel
theorem n8783193_c8_prefix3 : (solutionPrefix 8783193 8 3).length=8 :=
  prefix_length_next 8783193 8 2 0 8 n8783193_c8_prefix2 n8783193_c8_row2

theorem n8783193_c8_row3 : (rowSolutions 8783193 8 3).length=16 := by decide +kernel
theorem n8783193_c8_prefix4 : (solutionPrefix 8783193 8 4).length=24 :=
  prefix_length_next 8783193 8 3 8 16 n8783193_c8_prefix3 n8783193_c8_row3

theorem n8783193_c8_row4 : (rowSolutions 8783193 8 4).length=0 := by decide +kernel
theorem n8783193_c8_prefix5 : (solutionPrefix 8783193 8 5).length=24 :=
  prefix_length_next 8783193 8 4 24 0 n8783193_c8_prefix4 n8783193_c8_row4

theorem n8783193_c8_row5 : (rowSolutions 8783193 8 5).length=32 := by decide +kernel
theorem n8783193_c8_prefix6 : (solutionPrefix 8783193 8 6).length=56 :=
  prefix_length_next 8783193 8 5 24 32 n8783193_c8_prefix5 n8783193_c8_row5

theorem n8783193_c8_row6 : (rowSolutions 8783193 8 6).length=0 := by decide +kernel
theorem n8783193_c8_prefix7 : (solutionPrefix 8783193 8 7).length=56 :=
  prefix_length_next 8783193 8 6 56 0 n8783193_c8_prefix6 n8783193_c8_row6

theorem n8783193_c8_row7 : (rowSolutions 8783193 8 7).length=0 := by decide +kernel
theorem n8783193_c8_prefix8 : (solutionPrefix 8783193 8 8).length=56 :=
  prefix_length_next 8783193 8 7 56 0 n8783193_c8_prefix7 n8783193_c8_row7

theorem n8783193_c8_row8 : (rowSolutions 8783193 8 8).length=16 := by decide +kernel
theorem n8783193_c8_prefix9 : (solutionPrefix 8783193 8 9).length=72 :=
  prefix_length_next 8783193 8 8 56 16 n8783193_c8_prefix8 n8783193_c8_row8

theorem n8783193_c8_row9 : (rowSolutions 8783193 8 9).length=0 := by decide +kernel
theorem n8783193_c8_prefix10 : (solutionPrefix 8783193 8 10).length=72 :=
  prefix_length_next 8783193 8 9 72 0 n8783193_c8_prefix9 n8783193_c8_row9

theorem n8783193_c8_row10 : (rowSolutions 8783193 8 10).length=0 := by decide +kernel
theorem n8783193_c8_prefix11 : (solutionPrefix 8783193 8 11).length=72 :=
  prefix_length_next 8783193 8 10 72 0 n8783193_c8_prefix10 n8783193_c8_row10

theorem n8783193_c8_row11 : (rowSolutions 8783193 8 11).length=8 := by decide +kernel
theorem n8783193_c8_prefix12 : (solutionPrefix 8783193 8 12).length=80 :=
  prefix_length_next 8783193 8 11 72 8 n8783193_c8_prefix11 n8783193_c8_row11

theorem n8783193_c8_row12 : (rowSolutions 8783193 8 12).length=0 := by decide +kernel
theorem n8783193_c8_prefix13 : (solutionPrefix 8783193 8 13).length=80 :=
  prefix_length_next 8783193 8 12 80 0 n8783193_c8_prefix12 n8783193_c8_row12

theorem n8783193_c8_row13 : (rowSolutions 8783193 8 13).length=16 := by decide +kernel
theorem n8783193_c8_prefix14 : (solutionPrefix 8783193 8 14).length=96 :=
  prefix_length_next 8783193 8 13 80 16 n8783193_c8_prefix13 n8783193_c8_row13

theorem n8783193_c8_row14 : (rowSolutions 8783193 8 14).length=0 := by decide +kernel
theorem n8783193_c8_prefix15 : (solutionPrefix 8783193 8 15).length=96 :=
  prefix_length_next 8783193 8 14 96 0 n8783193_c8_prefix14 n8783193_c8_row14

theorem n8783193_c8_row15 : (rowSolutions 8783193 8 15).length=16 := by decide +kernel
theorem n8783193_c8_prefix16 : (solutionPrefix 8783193 8 16).length=112 :=
  prefix_length_next 8783193 8 15 96 16 n8783193_c8_prefix15 n8783193_c8_row15

#print axioms n8783193_c8_prefix16

theorem n8783193_c8_row16 : (rowSolutions 8783193 8 16).length=0 := by decide +kernel
theorem n8783193_c8_prefix17 : (solutionPrefix 8783193 8 17).length=112 :=
  prefix_length_next 8783193 8 16 112 0 n8783193_c8_prefix16 n8783193_c8_row16

theorem n8783193_c8_row17 : (rowSolutions 8783193 8 17).length=0 := by decide +kernel
theorem n8783193_c8_prefix18 : (solutionPrefix 8783193 8 18).length=112 :=
  prefix_length_next 8783193 8 17 112 0 n8783193_c8_prefix17 n8783193_c8_row17

theorem n8783193_c8_row18 : (rowSolutions 8783193 8 18).length=32 := by decide +kernel
theorem n8783193_c8_prefix19 : (solutionPrefix 8783193 8 19).length=144 :=
  prefix_length_next 8783193 8 18 112 32 n8783193_c8_prefix18 n8783193_c8_row18

theorem n8783193_c8_row19 : (rowSolutions 8783193 8 19).length=0 := by decide +kernel
theorem n8783193_c8_prefix20 : (solutionPrefix 8783193 8 20).length=144 :=
  prefix_length_next 8783193 8 19 144 0 n8783193_c8_prefix19 n8783193_c8_row19

theorem n8783193_c8_row20 : (rowSolutions 8783193 8 20).length=8 := by decide +kernel
theorem n8783193_c8_prefix21 : (solutionPrefix 8783193 8 21).length=152 :=
  prefix_length_next 8783193 8 20 144 8 n8783193_c8_prefix20 n8783193_c8_row20

theorem n8783193_c8_row21 : (rowSolutions 8783193 8 21).length=0 := by decide +kernel
theorem n8783193_c8_prefix22 : (solutionPrefix 8783193 8 22).length=152 :=
  prefix_length_next 8783193 8 21 152 0 n8783193_c8_prefix21 n8783193_c8_row21

theorem n8783193_c8_row22 : (rowSolutions 8783193 8 22).length=8 := by decide +kernel
theorem n8783193_c8_prefix23 : (solutionPrefix 8783193 8 23).length=160 :=
  prefix_length_next 8783193 8 22 152 8 n8783193_c8_prefix22 n8783193_c8_row22

theorem n8783193_c8_row23 : (rowSolutions 8783193 8 23).length=0 := by decide +kernel
theorem n8783193_c8_prefix24 : (solutionPrefix 8783193 8 24).length=160 :=
  prefix_length_next 8783193 8 23 160 0 n8783193_c8_prefix23 n8783193_c8_row23

theorem n8783193_c8_row24 : (rowSolutions 8783193 8 24).length=0 := by decide +kernel
theorem n8783193_c8_prefix25 : (solutionPrefix 8783193 8 25).length=160 :=
  prefix_length_next 8783193 8 24 160 0 n8783193_c8_prefix24 n8783193_c8_row24

theorem n8783193_c8_row25 : (rowSolutions 8783193 8 25).length=0 := by decide +kernel
theorem n8783193_c8_prefix26 : (solutionPrefix 8783193 8 26).length=160 :=
  prefix_length_next 8783193 8 25 160 0 n8783193_c8_prefix25 n8783193_c8_row25

theorem n8783193_c8_row26 : (rowSolutions 8783193 8 26).length=0 := by decide +kernel
theorem n8783193_c8_prefix27 : (solutionPrefix 8783193 8 27).length=160 :=
  prefix_length_next 8783193 8 26 160 0 n8783193_c8_prefix26 n8783193_c8_row26

theorem n8783193_c8_row27 : (rowSolutions 8783193 8 27).length=0 := by decide +kernel
theorem n8783193_c8_prefix28 : (solutionPrefix 8783193 8 28).length=160 :=
  prefix_length_next 8783193 8 27 160 0 n8783193_c8_prefix27 n8783193_c8_row27

theorem n8783193_c8_row28 : (rowSolutions 8783193 8 28).length=0 := by decide +kernel
theorem n8783193_c8_prefix29 : (solutionPrefix 8783193 8 29).length=160 :=
  prefix_length_next 8783193 8 28 160 0 n8783193_c8_prefix28 n8783193_c8_row28

theorem n8783193_c8_row29 : (rowSolutions 8783193 8 29).length=0 := by decide +kernel
theorem n8783193_c8_prefix30 : (solutionPrefix 8783193 8 30).length=160 :=
  prefix_length_next 8783193 8 29 160 0 n8783193_c8_prefix29 n8783193_c8_row29

theorem n8783193_c8_row30 : (rowSolutions 8783193 8 30).length=0 := by decide +kernel
theorem n8783193_c8_prefix31 : (solutionPrefix 8783193 8 31).length=160 :=
  prefix_length_next 8783193 8 30 160 0 n8783193_c8_prefix30 n8783193_c8_row30

theorem n8783193_c8_row31 : (rowSolutions 8783193 8 31).length=0 := by decide +kernel
theorem n8783193_c8_prefix32 : (solutionPrefix 8783193 8 32).length=160 :=
  prefix_length_next 8783193 8 31 160 0 n8783193_c8_prefix31 n8783193_c8_row31

#print axioms n8783193_c8_prefix32

theorem n8783193_c8_row32 : (rowSolutions 8783193 8 32).length=8 := by decide +kernel
theorem n8783193_c8_prefix33 : (solutionPrefix 8783193 8 33).length=168 :=
  prefix_length_next 8783193 8 32 160 8 n8783193_c8_prefix32 n8783193_c8_row32

theorem n8783193_c8_row33 : (rowSolutions 8783193 8 33).length=16 := by decide +kernel
theorem n8783193_c8_prefix34 : (solutionPrefix 8783193 8 34).length=184 :=
  prefix_length_next 8783193 8 33 168 16 n8783193_c8_prefix33 n8783193_c8_row33

theorem n8783193_c8_row34 : (rowSolutions 8783193 8 34).length=0 := by decide +kernel
theorem n8783193_c8_prefix35 : (solutionPrefix 8783193 8 35).length=184 :=
  prefix_length_next 8783193 8 34 184 0 n8783193_c8_prefix34 n8783193_c8_row34

theorem n8783193_c8_row35 : (rowSolutions 8783193 8 35).length=8 := by decide +kernel
theorem n8783193_c8_prefix36 : (solutionPrefix 8783193 8 36).length=192 :=
  prefix_length_next 8783193 8 35 184 8 n8783193_c8_prefix35 n8783193_c8_row35

theorem n8783193_c8_row36 : (rowSolutions 8783193 8 36).length=0 := by decide +kernel
theorem n8783193_c8_prefix37 : (solutionPrefix 8783193 8 37).length=192 :=
  prefix_length_next 8783193 8 36 192 0 n8783193_c8_prefix36 n8783193_c8_row36

theorem n8783193_c8_row37 : (rowSolutions 8783193 8 37).length=8 := by decide +kernel
theorem n8783193_c8_prefix38 : (solutionPrefix 8783193 8 38).length=200 :=
  prefix_length_next 8783193 8 37 192 8 n8783193_c8_prefix37 n8783193_c8_row37

theorem n8783193_c8_row38 : (rowSolutions 8783193 8 38).length=8 := by decide +kernel
theorem n8783193_c8_prefix39 : (solutionPrefix 8783193 8 39).length=208 :=
  prefix_length_next 8783193 8 38 200 8 n8783193_c8_prefix38 n8783193_c8_row38

theorem n8783193_c8_row39 : (rowSolutions 8783193 8 39).length=32 := by decide +kernel
theorem n8783193_c8_prefix40 : (solutionPrefix 8783193 8 40).length=240 :=
  prefix_length_next 8783193 8 39 208 32 n8783193_c8_prefix39 n8783193_c8_row39

theorem n8783193_c8_row40 : (rowSolutions 8783193 8 40).length=16 := by decide +kernel
theorem n8783193_c8_prefix41 : (solutionPrefix 8783193 8 41).length=256 :=
  prefix_length_next 8783193 8 40 240 16 n8783193_c8_prefix40 n8783193_c8_row40

theorem n8783193_c8_row41 : (rowSolutions 8783193 8 41).length=0 := by decide +kernel
theorem n8783193_c8_prefix42 : (solutionPrefix 8783193 8 42).length=256 :=
  prefix_length_next 8783193 8 41 256 0 n8783193_c8_prefix41 n8783193_c8_row41

theorem n8783193_c8_row42 : (rowSolutions 8783193 8 42).length=32 := by decide +kernel
theorem n8783193_c8_prefix43 : (solutionPrefix 8783193 8 43).length=288 :=
  prefix_length_next 8783193 8 42 256 32 n8783193_c8_prefix42 n8783193_c8_row42

theorem n8783193_c8_row43 : (rowSolutions 8783193 8 43).length=8 := by decide +kernel
theorem n8783193_c8_prefix44 : (solutionPrefix 8783193 8 44).length=296 :=
  prefix_length_next 8783193 8 43 288 8 n8783193_c8_prefix43 n8783193_c8_row43

theorem n8783193_c8_row44 : (rowSolutions 8783193 8 44).length=0 := by decide +kernel
theorem n8783193_c8_prefix45 : (solutionPrefix 8783193 8 45).length=296 :=
  prefix_length_next 8783193 8 44 296 0 n8783193_c8_prefix44 n8783193_c8_row44

theorem n8783193_c8_row45 : (rowSolutions 8783193 8 45).length=16 := by decide +kernel
theorem n8783193_c8_prefix46 : (solutionPrefix 8783193 8 46).length=312 :=
  prefix_length_next 8783193 8 45 296 16 n8783193_c8_prefix45 n8783193_c8_row45

theorem n8783193_c8_row46 : (rowSolutions 8783193 8 46).length=0 := by decide +kernel
theorem n8783193_c8_prefix47 : (solutionPrefix 8783193 8 47).length=312 :=
  prefix_length_next 8783193 8 46 312 0 n8783193_c8_prefix46 n8783193_c8_row46

theorem n8783193_c8_row47 : (rowSolutions 8783193 8 47).length=0 := by decide +kernel
theorem n8783193_c8_prefix48 : (solutionPrefix 8783193 8 48).length=312 :=
  prefix_length_next 8783193 8 47 312 0 n8783193_c8_prefix47 n8783193_c8_row47

theorem n8783193_c8_row48 : (rowSolutions 8783193 8 48).length=32 := by decide +kernel
theorem n8783193_c8_prefix49 : (solutionPrefix 8783193 8 49).length=344 :=
  prefix_length_next 8783193 8 48 312 32 n8783193_c8_prefix48 n8783193_c8_row48

theorem n8783193_c8_row49 : (rowSolutions 8783193 8 49).length=0 := by decide +kernel
theorem n8783193_c8_prefix50 : (solutionPrefix 8783193 8 50).length=344 :=
  prefix_length_next 8783193 8 49 344 0 n8783193_c8_prefix49 n8783193_c8_row49

theorem n8783193_c8_row50 : (rowSolutions 8783193 8 50).length=16 := by decide +kernel
theorem n8783193_c8_prefix51 : (solutionPrefix 8783193 8 51).length=360 :=
  prefix_length_next 8783193 8 50 344 16 n8783193_c8_prefix50 n8783193_c8_row50

theorem n8783193_c8_row51 : (rowSolutions 8783193 8 51).length=0 := by decide +kernel
theorem n8783193_c8_prefix52 : (solutionPrefix 8783193 8 52).length=360 :=
  prefix_length_next 8783193 8 51 360 0 n8783193_c8_prefix51 n8783193_c8_row51

theorem n8783193_c8_row52 : (rowSolutions 8783193 8 52).length=0 := by decide +kernel
theorem n8783193_c8_prefix53 : (solutionPrefix 8783193 8 53).length=360 :=
  prefix_length_next 8783193 8 52 360 0 n8783193_c8_prefix52 n8783193_c8_row52

theorem n8783193_c8_row53 : (rowSolutions 8783193 8 53).length=8 := by decide +kernel
theorem n8783193_c8_prefix54 : (solutionPrefix 8783193 8 54).length=368 :=
  prefix_length_next 8783193 8 53 360 8 n8783193_c8_prefix53 n8783193_c8_row53

theorem n8783193_c8_row54 : (rowSolutions 8783193 8 54).length=0 := by decide +kernel
theorem n8783193_c8_prefix55 : (solutionPrefix 8783193 8 55).length=368 :=
  prefix_length_next 8783193 8 54 368 0 n8783193_c8_prefix54 n8783193_c8_row54

theorem n8783193_c8_row55 : (rowSolutions 8783193 8 55).length=8 := by decide +kernel
theorem n8783193_c8_prefix56 : (solutionPrefix 8783193 8 56).length=376 :=
  prefix_length_next 8783193 8 55 368 8 n8783193_c8_prefix55 n8783193_c8_row55

theorem n8783193_c8_row56 : (rowSolutions 8783193 8 56).length=0 := by decide +kernel
theorem n8783193_c8_prefix57 : (solutionPrefix 8783193 8 57).length=376 :=
  prefix_length_next 8783193 8 56 376 0 n8783193_c8_prefix56 n8783193_c8_row56

theorem n8783193_c8_row57 : (rowSolutions 8783193 8 57).length=32 := by decide +kernel
theorem n8783193_c8_prefix58 : (solutionPrefix 8783193 8 58).length=408 :=
  prefix_length_next 8783193 8 57 376 32 n8783193_c8_prefix57 n8783193_c8_row57

theorem n8783193_c8_row58 : (rowSolutions 8783193 8 58).length=0 := by decide +kernel
theorem n8783193_c8_prefix59 : (solutionPrefix 8783193 8 59).length=408 :=
  prefix_length_next 8783193 8 58 408 0 n8783193_c8_prefix58 n8783193_c8_row58

theorem n8783193_c8_row59 : (rowSolutions 8783193 8 59).length=0 := by decide +kernel
theorem n8783193_c8_prefix60 : (solutionPrefix 8783193 8 60).length=408 :=
  prefix_length_next 8783193 8 59 408 0 n8783193_c8_prefix59 n8783193_c8_row59

theorem n8783193_c8_row60 : (rowSolutions 8783193 8 60).length=16 := by decide +kernel
theorem n8783193_c8_prefix61 : (solutionPrefix 8783193 8 61).length=424 :=
  prefix_length_next 8783193 8 60 408 16 n8783193_c8_prefix60 n8783193_c8_row60

theorem n8783193_c8_row61 : (rowSolutions 8783193 8 61).length=8 := by decide +kernel
theorem n8783193_c8_prefix62 : (solutionPrefix 8783193 8 62).length=432 :=
  prefix_length_next 8783193 8 61 424 8 n8783193_c8_prefix61 n8783193_c8_row61

theorem n8783193_c8_row62 : (rowSolutions 8783193 8 62).length=8 := by decide +kernel
theorem n8783193_c8_prefix63 : (solutionPrefix 8783193 8 63).length=440 :=
  prefix_length_next 8783193 8 62 432 8 n8783193_c8_prefix62 n8783193_c8_row62

theorem n8783193_c8_row63 : (rowSolutions 8783193 8 63).length=16 := by decide +kernel
theorem n8783193_c8_prefix64 : (solutionPrefix 8783193 8 64).length=456 :=
  prefix_length_next 8783193 8 63 440 16 n8783193_c8_prefix63 n8783193_c8_row63

#print axioms n8783193_c8_prefix64

theorem n8783193_c8_row64 : (rowSolutions 8783193 8 64).length=16 := by decide +kernel
theorem n8783193_c8_prefix65 : (solutionPrefix 8783193 8 65).length=472 :=
  prefix_length_next 8783193 8 64 456 16 n8783193_c8_prefix64 n8783193_c8_row64

theorem n8783193_c8_row65 : (rowSolutions 8783193 8 65).length=0 := by decide +kernel
theorem n8783193_c8_prefix66 : (solutionPrefix 8783193 8 66).length=472 :=
  prefix_length_next 8783193 8 65 472 0 n8783193_c8_prefix65 n8783193_c8_row65

theorem n8783193_c8_row66 : (rowSolutions 8783193 8 66).length=0 := by decide +kernel
theorem n8783193_c8_prefix67 : (solutionPrefix 8783193 8 67).length=472 :=
  prefix_length_next 8783193 8 66 472 0 n8783193_c8_prefix66 n8783193_c8_row66

theorem n8783193_c8_row67 : (rowSolutions 8783193 8 67).length=0 := by decide +kernel
theorem n8783193_c8_prefix68 : (solutionPrefix 8783193 8 68).length=472 :=
  prefix_length_next 8783193 8 67 472 0 n8783193_c8_prefix67 n8783193_c8_row67

theorem n8783193_c8_row68 : (rowSolutions 8783193 8 68).length=16 := by decide +kernel
theorem n8783193_c8_prefix69 : (solutionPrefix 8783193 8 69).length=488 :=
  prefix_length_next 8783193 8 68 472 16 n8783193_c8_prefix68 n8783193_c8_row68

theorem n8783193_c8_row69 : (rowSolutions 8783193 8 69).length=0 := by decide +kernel
theorem n8783193_c8_prefix70 : (solutionPrefix 8783193 8 70).length=488 :=
  prefix_length_next 8783193 8 69 488 0 n8783193_c8_prefix69 n8783193_c8_row69

theorem n8783193_c8_row70 : (rowSolutions 8783193 8 70).length=0 := by decide +kernel
theorem n8783193_c8_prefix71 : (solutionPrefix 8783193 8 71).length=488 :=
  prefix_length_next 8783193 8 70 488 0 n8783193_c8_prefix70 n8783193_c8_row70

theorem n8783193_c8_row71 : (rowSolutions 8783193 8 71).length=0 := by decide +kernel
theorem n8783193_c8_prefix72 : (solutionPrefix 8783193 8 72).length=488 :=
  prefix_length_next 8783193 8 71 488 0 n8783193_c8_prefix71 n8783193_c8_row71

theorem n8783193_c8_row72 : (rowSolutions 8783193 8 72).length=0 := by decide +kernel
theorem n8783193_c8_prefix73 : (solutionPrefix 8783193 8 73).length=488 :=
  prefix_length_next 8783193 8 72 488 0 n8783193_c8_prefix72 n8783193_c8_row72

theorem n8783193_c8_row73 : (rowSolutions 8783193 8 73).length=8 := by decide +kernel
theorem n8783193_c8_prefix74 : (solutionPrefix 8783193 8 74).length=496 :=
  prefix_length_next 8783193 8 73 488 8 n8783193_c8_prefix73 n8783193_c8_row73

theorem n8783193_c8_row74 : (rowSolutions 8783193 8 74).length=0 := by decide +kernel
theorem n8783193_c8_prefix75 : (solutionPrefix 8783193 8 75).length=496 :=
  prefix_length_next 8783193 8 74 496 0 n8783193_c8_prefix74 n8783193_c8_row74

theorem n8783193_c8_row75 : (rowSolutions 8783193 8 75).length=0 := by decide +kernel
theorem n8783193_c8_prefix76 : (solutionPrefix 8783193 8 76).length=496 :=
  prefix_length_next 8783193 8 75 496 0 n8783193_c8_prefix75 n8783193_c8_row75

theorem n8783193_c8_row76 : (rowSolutions 8783193 8 76).length=0 := by decide +kernel
theorem n8783193_c8_prefix77 : (solutionPrefix 8783193 8 77).length=496 :=
  prefix_length_next 8783193 8 76 496 0 n8783193_c8_prefix76 n8783193_c8_row76

theorem n8783193_c8_row77 : (rowSolutions 8783193 8 77).length=8 := by decide +kernel
theorem n8783193_c8_prefix78 : (solutionPrefix 8783193 8 78).length=504 :=
  prefix_length_next 8783193 8 77 496 8 n8783193_c8_prefix77 n8783193_c8_row77

theorem n8783193_c8_row78 : (rowSolutions 8783193 8 78).length=16 := by decide +kernel
theorem n8783193_c8_prefix79 : (solutionPrefix 8783193 8 79).length=520 :=
  prefix_length_next 8783193 8 78 504 16 n8783193_c8_prefix78 n8783193_c8_row78

theorem n8783193_c8_row79 : (rowSolutions 8783193 8 79).length=0 := by decide +kernel
theorem n8783193_c8_prefix80 : (solutionPrefix 8783193 8 80).length=520 :=
  prefix_length_next 8783193 8 79 520 0 n8783193_c8_prefix79 n8783193_c8_row79

theorem n8783193_c8_row80 : (rowSolutions 8783193 8 80).length=8 := by decide +kernel
theorem n8783193_c8_prefix81 : (solutionPrefix 8783193 8 81).length=528 :=
  prefix_length_next 8783193 8 80 520 8 n8783193_c8_prefix80 n8783193_c8_row80

theorem n8783193_c8_row81 : (rowSolutions 8783193 8 81).length=0 := by decide +kernel
theorem n8783193_c8_prefix82 : (solutionPrefix 8783193 8 82).length=528 :=
  prefix_length_next 8783193 8 81 528 0 n8783193_c8_prefix81 n8783193_c8_row81

theorem n8783193_c8_row82 : (rowSolutions 8783193 8 82).length=8 := by decide +kernel
theorem n8783193_c8_prefix83 : (solutionPrefix 8783193 8 83).length=536 :=
  prefix_length_next 8783193 8 82 528 8 n8783193_c8_prefix82 n8783193_c8_row82

theorem n8783193_c8_row83 : (rowSolutions 8783193 8 83).length=0 := by decide +kernel
theorem n8783193_c8_prefix84 : (solutionPrefix 8783193 8 84).length=536 :=
  prefix_length_next 8783193 8 83 536 0 n8783193_c8_prefix83 n8783193_c8_row83

theorem n8783193_c8_row84 : (rowSolutions 8783193 8 84).length=0 := by decide +kernel
theorem n8783193_c8_prefix85 : (solutionPrefix 8783193 8 85).length=536 :=
  prefix_length_next 8783193 8 84 536 0 n8783193_c8_prefix84 n8783193_c8_row84

theorem n8783193_c8_row85 : (rowSolutions 8783193 8 85).length=16 := by decide +kernel
theorem n8783193_c8_prefix86 : (solutionPrefix 8783193 8 86).length=552 :=
  prefix_length_next 8783193 8 85 536 16 n8783193_c8_prefix85 n8783193_c8_row85

theorem n8783193_c8_row86 : (rowSolutions 8783193 8 86).length=0 := by decide +kernel
theorem n8783193_c8_prefix87 : (solutionPrefix 8783193 8 87).length=552 :=
  prefix_length_next 8783193 8 86 552 0 n8783193_c8_prefix86 n8783193_c8_row86

theorem n8783193_c8_row87 : (rowSolutions 8783193 8 87).length=16 := by decide +kernel
theorem n8783193_c8_prefix88 : (solutionPrefix 8783193 8 88).length=568 :=
  prefix_length_next 8783193 8 87 552 16 n8783193_c8_prefix87 n8783193_c8_row87

theorem n8783193_c8_row88 : (rowSolutions 8783193 8 88).length=0 := by decide +kernel
theorem n8783193_c8_prefix89 : (solutionPrefix 8783193 8 89).length=568 :=
  prefix_length_next 8783193 8 88 568 0 n8783193_c8_prefix88 n8783193_c8_row88

theorem n8783193_c8_row89 : (rowSolutions 8783193 8 89).length=0 := by decide +kernel
theorem n8783193_c8_prefix90 : (solutionPrefix 8783193 8 90).length=568 :=
  prefix_length_next 8783193 8 89 568 0 n8783193_c8_prefix89 n8783193_c8_row89

theorem n8783193_c8_row90 : (rowSolutions 8783193 8 90).length=16 := by decide +kernel
theorem n8783193_c8_prefix91 : (solutionPrefix 8783193 8 91).length=584 :=
  prefix_length_next 8783193 8 90 568 16 n8783193_c8_prefix90 n8783193_c8_row90

theorem n8783193_c8_row91 : (rowSolutions 8783193 8 91).length=0 := by decide +kernel
theorem n8783193_c8_prefix92 : (solutionPrefix 8783193 8 92).length=584 :=
  prefix_length_next 8783193 8 91 584 0 n8783193_c8_prefix91 n8783193_c8_row91

theorem n8783193_c8_row92 : (rowSolutions 8783193 8 92).length=0 := by decide +kernel
theorem n8783193_c8_prefix93 : (solutionPrefix 8783193 8 93).length=584 :=
  prefix_length_next 8783193 8 92 584 0 n8783193_c8_prefix92 n8783193_c8_row92

theorem n8783193_c8_row93 : (rowSolutions 8783193 8 93).length=16 := by decide +kernel
theorem n8783193_c8_prefix94 : (solutionPrefix 8783193 8 94).length=600 :=
  prefix_length_next 8783193 8 93 584 16 n8783193_c8_prefix93 n8783193_c8_row93

theorem n8783193_c8_row94 : (rowSolutions 8783193 8 94).length=0 := by decide +kernel
theorem n8783193_c8_prefix95 : (solutionPrefix 8783193 8 95).length=600 :=
  prefix_length_next 8783193 8 94 600 0 n8783193_c8_prefix94 n8783193_c8_row94

theorem n8783193_c8_row95 : (rowSolutions 8783193 8 95).length=16 := by decide +kernel
theorem n8783193_c8_prefix96 : (solutionPrefix 8783193 8 96).length=616 :=
  prefix_length_next 8783193 8 95 600 16 n8783193_c8_prefix95 n8783193_c8_row95

theorem n8783193_c8_row96 : (rowSolutions 8783193 8 96).length=0 := by decide +kernel
theorem n8783193_c8_prefix97 : (solutionPrefix 8783193 8 97).length=616 :=
  prefix_length_next 8783193 8 96 616 0 n8783193_c8_prefix96 n8783193_c8_row96

theorem n8783193_c8_row97 : (rowSolutions 8783193 8 97).length=16 := by decide +kernel
theorem n8783193_c8_prefix98 : (solutionPrefix 8783193 8 98).length=632 :=
  prefix_length_next 8783193 8 97 616 16 n8783193_c8_prefix97 n8783193_c8_row97

theorem n8783193_c8_row98 : (rowSolutions 8783193 8 98).length=8 := by decide +kernel
theorem n8783193_c8_prefix99 : (solutionPrefix 8783193 8 99).length=640 :=
  prefix_length_next 8783193 8 98 632 8 n8783193_c8_prefix98 n8783193_c8_row98

theorem n8783193_c8_row99 : (rowSolutions 8783193 8 99).length=0 := by decide +kernel
theorem n8783193_c8_prefix100 : (solutionPrefix 8783193 8 100).length=640 :=
  prefix_length_next 8783193 8 99 640 0 n8783193_c8_prefix99 n8783193_c8_row99

theorem n8783193_c8_row100 : (rowSolutions 8783193 8 100).length=0 := by decide +kernel
theorem n8783193_c8_prefix101 : (solutionPrefix 8783193 8 101).length=640 :=
  prefix_length_next 8783193 8 100 640 0 n8783193_c8_prefix100 n8783193_c8_row100

theorem n8783193_c8_row101 : (rowSolutions 8783193 8 101).length=0 := by decide +kernel
theorem n8783193_c8_prefix102 : (solutionPrefix 8783193 8 102).length=640 :=
  prefix_length_next 8783193 8 101 640 0 n8783193_c8_prefix101 n8783193_c8_row101

theorem n8783193_c8_row102 : (rowSolutions 8783193 8 102).length=0 := by decide +kernel
theorem n8783193_c8_prefix103 : (solutionPrefix 8783193 8 103).length=640 :=
  prefix_length_next 8783193 8 102 640 0 n8783193_c8_prefix102 n8783193_c8_row102

theorem n8783193_c8_row103 : (rowSolutions 8783193 8 103).length=0 := by decide +kernel
theorem n8783193_c8_prefix104 : (solutionPrefix 8783193 8 104).length=640 :=
  prefix_length_next 8783193 8 103 640 0 n8783193_c8_prefix103 n8783193_c8_row103

theorem n8783193_c8_row104 : (rowSolutions 8783193 8 104).length=0 := by decide +kernel
theorem n8783193_c8_prefix105 : (solutionPrefix 8783193 8 105).length=640 :=
  prefix_length_next 8783193 8 104 640 0 n8783193_c8_prefix104 n8783193_c8_row104

theorem n8783193_c8_row105 : (rowSolutions 8783193 8 105).length=0 := by decide +kernel
theorem n8783193_c8_prefix106 : (solutionPrefix 8783193 8 106).length=640 :=
  prefix_length_next 8783193 8 105 640 0 n8783193_c8_prefix105 n8783193_c8_row105

theorem n8783193_c8_row106 : (rowSolutions 8783193 8 106).length=0 := by decide +kernel
theorem n8783193_c8_prefix107 : (solutionPrefix 8783193 8 107).length=640 :=
  prefix_length_next 8783193 8 106 640 0 n8783193_c8_prefix106 n8783193_c8_row106

theorem n8783193_c8_row107 : (rowSolutions 8783193 8 107).length=16 := by decide +kernel
theorem n8783193_c8_prefix108 : (solutionPrefix 8783193 8 108).length=656 :=
  prefix_length_next 8783193 8 107 640 16 n8783193_c8_prefix107 n8783193_c8_row107

theorem n8783193_c8_row108 : (rowSolutions 8783193 8 108).length=16 := by decide +kernel
theorem n8783193_c8_prefix109 : (solutionPrefix 8783193 8 109).length=672 :=
  prefix_length_next 8783193 8 108 656 16 n8783193_c8_prefix108 n8783193_c8_row108

theorem n8783193_c8_row109 : (rowSolutions 8783193 8 109).length=0 := by decide +kernel
theorem n8783193_c8_prefix110 : (solutionPrefix 8783193 8 110).length=672 :=
  prefix_length_next 8783193 8 109 672 0 n8783193_c8_prefix109 n8783193_c8_row109

theorem n8783193_c8_row110 : (rowSolutions 8783193 8 110).length=16 := by decide +kernel
theorem n8783193_c8_prefix111 : (solutionPrefix 8783193 8 111).length=688 :=
  prefix_length_next 8783193 8 110 672 16 n8783193_c8_prefix110 n8783193_c8_row110

theorem n8783193_c8_row111 : (rowSolutions 8783193 8 111).length=0 := by decide +kernel
theorem n8783193_c8_prefix112 : (solutionPrefix 8783193 8 112).length=688 :=
  prefix_length_next 8783193 8 111 688 0 n8783193_c8_prefix111 n8783193_c8_row111

theorem n8783193_c8_row112 : (rowSolutions 8783193 8 112).length=8 := by decide +kernel
theorem n8783193_c8_prefix113 : (solutionPrefix 8783193 8 113).length=696 :=
  prefix_length_next 8783193 8 112 688 8 n8783193_c8_prefix112 n8783193_c8_row112

theorem n8783193_c8_row113 : (rowSolutions 8783193 8 113).length=0 := by decide +kernel
theorem n8783193_c8_prefix114 : (solutionPrefix 8783193 8 114).length=696 :=
  prefix_length_next 8783193 8 113 696 0 n8783193_c8_prefix113 n8783193_c8_row113

theorem n8783193_c8_row114 : (rowSolutions 8783193 8 114).length=0 := by decide +kernel
theorem n8783193_c8_prefix115 : (solutionPrefix 8783193 8 115).length=696 :=
  prefix_length_next 8783193 8 114 696 0 n8783193_c8_prefix114 n8783193_c8_row114

theorem n8783193_c8_row115 : (rowSolutions 8783193 8 115).length=8 := by decide +kernel
theorem n8783193_c8_prefix116 : (solutionPrefix 8783193 8 116).length=704 :=
  prefix_length_next 8783193 8 115 696 8 n8783193_c8_prefix115 n8783193_c8_row115

theorem n8783193_c8_row116 : (rowSolutions 8783193 8 116).length=0 := by decide +kernel
theorem n8783193_c8_prefix117 : (solutionPrefix 8783193 8 117).length=704 :=
  prefix_length_next 8783193 8 116 704 0 n8783193_c8_prefix116 n8783193_c8_row116

theorem n8783193_c8_row117 : (rowSolutions 8783193 8 117).length=32 := by decide +kernel
theorem n8783193_c8_prefix118 : (solutionPrefix 8783193 8 118).length=736 :=
  prefix_length_next 8783193 8 117 704 32 n8783193_c8_prefix117 n8783193_c8_row117

theorem n8783193_c8_row118 : (rowSolutions 8783193 8 118).length=0 := by decide +kernel
theorem n8783193_c8_prefix119 : (solutionPrefix 8783193 8 119).length=736 :=
  prefix_length_next 8783193 8 118 736 0 n8783193_c8_prefix118 n8783193_c8_row118

theorem n8783193_c8_row119 : (rowSolutions 8783193 8 119).length=0 := by decide +kernel
theorem n8783193_c8_prefix120 : (solutionPrefix 8783193 8 120).length=736 :=
  prefix_length_next 8783193 8 119 736 0 n8783193_c8_prefix119 n8783193_c8_row119

theorem n8783193_c8_row120 : (rowSolutions 8783193 8 120).length=16 := by decide +kernel
theorem n8783193_c8_prefix121 : (solutionPrefix 8783193 8 121).length=752 :=
  prefix_length_next 8783193 8 120 736 16 n8783193_c8_prefix120 n8783193_c8_row120

theorem n8783193_c8_row121 : (rowSolutions 8783193 8 121).length=0 := by decide +kernel
theorem n8783193_c8_prefix122 : (solutionPrefix 8783193 8 122).length=752 :=
  prefix_length_next 8783193 8 121 752 0 n8783193_c8_prefix121 n8783193_c8_row121

theorem n8783193_c8_row122 : (rowSolutions 8783193 8 122).length=0 := by decide +kernel
theorem n8783193_c8_prefix123 : (solutionPrefix 8783193 8 123).length=752 :=
  prefix_length_next 8783193 8 122 752 0 n8783193_c8_prefix122 n8783193_c8_row122

theorem n8783193_c8_row123 : (rowSolutions 8783193 8 123).length=0 := by decide +kernel
theorem n8783193_c8_prefix124 : (solutionPrefix 8783193 8 124).length=752 :=
  prefix_length_next 8783193 8 123 752 0 n8783193_c8_prefix123 n8783193_c8_row123

theorem n8783193_c8_row124 : (rowSolutions 8783193 8 124).length=0 := by decide +kernel
theorem n8783193_c8_prefix125 : (solutionPrefix 8783193 8 125).length=752 :=
  prefix_length_next 8783193 8 124 752 0 n8783193_c8_prefix124 n8783193_c8_row124

theorem n8783193_c8_row125 : (rowSolutions 8783193 8 125).length=8 := by decide +kernel
theorem n8783193_c8_prefix126 : (solutionPrefix 8783193 8 126).length=760 :=
  prefix_length_next 8783193 8 125 752 8 n8783193_c8_prefix125 n8783193_c8_row125

theorem n8783193_c8_row126 : (rowSolutions 8783193 8 126).length=0 := by decide +kernel
theorem n8783193_c8_prefix127 : (solutionPrefix 8783193 8 127).length=760 :=
  prefix_length_next 8783193 8 126 760 0 n8783193_c8_prefix126 n8783193_c8_row126

theorem n8783193_c8_row127 : (rowSolutions 8783193 8 127).length=0 := by decide +kernel
theorem n8783193_c8_prefix128 : (solutionPrefix 8783193 8 128).length=760 :=
  prefix_length_next 8783193 8 127 760 0 n8783193_c8_prefix127 n8783193_c8_row127

#print axioms n8783193_c8_prefix128

theorem n8783193_c8_row128 : (rowSolutions 8783193 8 128).length=0 := by decide +kernel
theorem n8783193_c8_prefix129 : (solutionPrefix 8783193 8 129).length=760 :=
  prefix_length_next 8783193 8 128 760 0 n8783193_c8_prefix128 n8783193_c8_row128

theorem n8783193_c8_row129 : (rowSolutions 8783193 8 129).length=0 := by decide +kernel
theorem n8783193_c8_prefix130 : (solutionPrefix 8783193 8 130).length=760 :=
  prefix_length_next 8783193 8 129 760 0 n8783193_c8_prefix129 n8783193_c8_row129

theorem n8783193_c8_row130 : (rowSolutions 8783193 8 130).length=8 := by decide +kernel
theorem n8783193_c8_prefix131 : (solutionPrefix 8783193 8 131).length=768 :=
  prefix_length_next 8783193 8 130 760 8 n8783193_c8_prefix130 n8783193_c8_row130

theorem n8783193_c8_row131 : (rowSolutions 8783193 8 131).length=0 := by decide +kernel
theorem n8783193_c8_prefix132 : (solutionPrefix 8783193 8 132).length=768 :=
  prefix_length_next 8783193 8 131 768 0 n8783193_c8_prefix131 n8783193_c8_row131

theorem n8783193_c8_row132 : (rowSolutions 8783193 8 132).length=16 := by decide +kernel
theorem n8783193_c8_prefix133 : (solutionPrefix 8783193 8 133).length=784 :=
  prefix_length_next 8783193 8 132 768 16 n8783193_c8_prefix132 n8783193_c8_row132

theorem n8783193_c8_row133 : (rowSolutions 8783193 8 133).length=0 := by decide +kernel
theorem n8783193_c8_prefix134 : (solutionPrefix 8783193 8 134).length=784 :=
  prefix_length_next 8783193 8 133 784 0 n8783193_c8_prefix133 n8783193_c8_row133

theorem n8783193_c8_row134 : (rowSolutions 8783193 8 134).length=0 := by decide +kernel
theorem n8783193_c8_prefix135 : (solutionPrefix 8783193 8 135).length=784 :=
  prefix_length_next 8783193 8 134 784 0 n8783193_c8_prefix134 n8783193_c8_row134

theorem n8783193_c8_row135 : (rowSolutions 8783193 8 135).length=16 := by decide +kernel
theorem n8783193_c8_prefix136 : (solutionPrefix 8783193 8 136).length=800 :=
  prefix_length_next 8783193 8 135 784 16 n8783193_c8_prefix135 n8783193_c8_row135

theorem n8783193_c8_row136 : (rowSolutions 8783193 8 136).length=16 := by decide +kernel
theorem n8783193_c8_prefix137 : (solutionPrefix 8783193 8 137).length=816 :=
  prefix_length_next 8783193 8 136 800 16 n8783193_c8_prefix136 n8783193_c8_row136

theorem n8783193_c8_row137 : (rowSolutions 8783193 8 137).length=0 := by decide +kernel
theorem n8783193_c8_prefix138 : (solutionPrefix 8783193 8 138).length=816 :=
  prefix_length_next 8783193 8 137 816 0 n8783193_c8_prefix137 n8783193_c8_row137

theorem n8783193_c8_row138 : (rowSolutions 8783193 8 138).length=32 := by decide +kernel
theorem n8783193_c8_prefix139 : (solutionPrefix 8783193 8 139).length=848 :=
  prefix_length_next 8783193 8 138 816 32 n8783193_c8_prefix138 n8783193_c8_row138

theorem n8783193_c8_row139 : (rowSolutions 8783193 8 139).length=0 := by decide +kernel
theorem n8783193_c8_prefix140 : (solutionPrefix 8783193 8 140).length=848 :=
  prefix_length_next 8783193 8 139 848 0 n8783193_c8_prefix139 n8783193_c8_row139

theorem n8783193_c8_row140 : (rowSolutions 8783193 8 140).length=16 := by decide +kernel
theorem n8783193_c8_prefix141 : (solutionPrefix 8783193 8 141).length=864 :=
  prefix_length_next 8783193 8 140 848 16 n8783193_c8_prefix140 n8783193_c8_row140

theorem n8783193_c8_row141 : (rowSolutions 8783193 8 141).length=0 := by decide +kernel
theorem n8783193_c8_prefix142 : (solutionPrefix 8783193 8 142).length=864 :=
  prefix_length_next 8783193 8 141 864 0 n8783193_c8_prefix141 n8783193_c8_row141

theorem n8783193_c8_row142 : (rowSolutions 8783193 8 142).length=0 := by decide +kernel
theorem n8783193_c8_prefix143 : (solutionPrefix 8783193 8 143).length=864 :=
  prefix_length_next 8783193 8 142 864 0 n8783193_c8_prefix142 n8783193_c8_row142

theorem n8783193_c8_row143 : (rowSolutions 8783193 8 143).length=8 := by decide +kernel
theorem n8783193_c8_prefix144 : (solutionPrefix 8783193 8 144).length=872 :=
  prefix_length_next 8783193 8 143 864 8 n8783193_c8_prefix143 n8783193_c8_row143

theorem n8783193_c8_row144 : (rowSolutions 8783193 8 144).length=0 := by decide +kernel
theorem n8783193_c8_prefix145 : (solutionPrefix 8783193 8 145).length=872 :=
  prefix_length_next 8783193 8 144 872 0 n8783193_c8_prefix144 n8783193_c8_row144

theorem n8783193_c8_row145 : (rowSolutions 8783193 8 145).length=0 := by decide +kernel
theorem n8783193_c8_prefix146 : (solutionPrefix 8783193 8 146).length=872 :=
  prefix_length_next 8783193 8 145 872 0 n8783193_c8_prefix145 n8783193_c8_row145

theorem n8783193_c8_row146 : (rowSolutions 8783193 8 146).length=0 := by decide +kernel
theorem n8783193_c8_prefix147 : (solutionPrefix 8783193 8 147).length=872 :=
  prefix_length_next 8783193 8 146 872 0 n8783193_c8_prefix146 n8783193_c8_row146

theorem n8783193_c8_row147 : (rowSolutions 8783193 8 147).length=16 := by decide +kernel
theorem n8783193_c8_prefix148 : (solutionPrefix 8783193 8 148).length=888 :=
  prefix_length_next 8783193 8 147 872 16 n8783193_c8_prefix147 n8783193_c8_row147

theorem n8783193_c8_row148 : (rowSolutions 8783193 8 148).length=0 := by decide +kernel
theorem n8783193_c8_prefix149 : (solutionPrefix 8783193 8 149).length=888 :=
  prefix_length_next 8783193 8 148 888 0 n8783193_c8_prefix148 n8783193_c8_row148

theorem n8783193_c8_row149 : (rowSolutions 8783193 8 149).length=0 := by decide +kernel
theorem n8783193_c8_prefix150 : (solutionPrefix 8783193 8 150).length=888 :=
  prefix_length_next 8783193 8 149 888 0 n8783193_c8_prefix149 n8783193_c8_row149

theorem n8783193_c8_row150 : (rowSolutions 8783193 8 150).length=0 := by decide +kernel
theorem n8783193_c8_prefix151 : (solutionPrefix 8783193 8 151).length=888 :=
  prefix_length_next 8783193 8 150 888 0 n8783193_c8_prefix150 n8783193_c8_row150

theorem n8783193_c8_row151 : (rowSolutions 8783193 8 151).length=0 := by decide +kernel
theorem n8783193_c8_prefix152 : (solutionPrefix 8783193 8 152).length=888 :=
  prefix_length_next 8783193 8 151 888 0 n8783193_c8_prefix151 n8783193_c8_row151

theorem n8783193_c8_row152 : (rowSolutions 8783193 8 152).length=8 := by decide +kernel
theorem n8783193_c8_prefix153 : (solutionPrefix 8783193 8 153).length=896 :=
  prefix_length_next 8783193 8 152 888 8 n8783193_c8_prefix152 n8783193_c8_row152

theorem n8783193_c8_row153 : (rowSolutions 8783193 8 153).length=16 := by decide +kernel
theorem n8783193_c8_prefix154 : (solutionPrefix 8783193 8 154).length=912 :=
  prefix_length_next 8783193 8 153 896 16 n8783193_c8_prefix153 n8783193_c8_row153

theorem n8783193_c8_row154 : (rowSolutions 8783193 8 154).length=0 := by decide +kernel
theorem n8783193_c8_prefix155 : (solutionPrefix 8783193 8 155).length=912 :=
  prefix_length_next 8783193 8 154 912 0 n8783193_c8_prefix154 n8783193_c8_row154

theorem n8783193_c8_row155 : (rowSolutions 8783193 8 155).length=0 := by decide +kernel
theorem n8783193_c8_prefix156 : (solutionPrefix 8783193 8 156).length=912 :=
  prefix_length_next 8783193 8 155 912 0 n8783193_c8_prefix155 n8783193_c8_row155

theorem n8783193_c8_row156 : (rowSolutions 8783193 8 156).length=0 := by decide +kernel
theorem n8783193_c8_prefix157 : (solutionPrefix 8783193 8 157).length=912 :=
  prefix_length_next 8783193 8 156 912 0 n8783193_c8_prefix156 n8783193_c8_row156

theorem n8783193_c8_row157 : (rowSolutions 8783193 8 157).length=0 := by decide +kernel
theorem n8783193_c8_prefix158 : (solutionPrefix 8783193 8 158).length=912 :=
  prefix_length_next 8783193 8 157 912 0 n8783193_c8_prefix157 n8783193_c8_row157

theorem n8783193_c8_row158 : (rowSolutions 8783193 8 158).length=8 := by decide +kernel
theorem n8783193_c8_prefix159 : (solutionPrefix 8783193 8 159).length=920 :=
  prefix_length_next 8783193 8 158 912 8 n8783193_c8_prefix158 n8783193_c8_row158

theorem n8783193_c8_row159 : (rowSolutions 8783193 8 159).length=0 := by decide +kernel
theorem n8783193_c8_prefix160 : (solutionPrefix 8783193 8 160).length=920 :=
  prefix_length_next 8783193 8 159 920 0 n8783193_c8_prefix159 n8783193_c8_row159

theorem n8783193_c8_row160 : (rowSolutions 8783193 8 160).length=0 := by decide +kernel
theorem n8783193_c8_prefix161 : (solutionPrefix 8783193 8 161).length=920 :=
  prefix_length_next 8783193 8 160 920 0 n8783193_c8_prefix160 n8783193_c8_row160

theorem n8783193_c8_row161 : (rowSolutions 8783193 8 161).length=0 := by decide +kernel
theorem n8783193_c8_prefix162 : (solutionPrefix 8783193 8 162).length=920 :=
  prefix_length_next 8783193 8 161 920 0 n8783193_c8_prefix161 n8783193_c8_row161

theorem n8783193_c8_row162 : (rowSolutions 8783193 8 162).length=0 := by decide +kernel
theorem n8783193_c8_prefix163 : (solutionPrefix 8783193 8 163).length=920 :=
  prefix_length_next 8783193 8 162 920 0 n8783193_c8_prefix162 n8783193_c8_row162

theorem n8783193_c8_row163 : (rowSolutions 8783193 8 163).length=8 := by decide +kernel
theorem n8783193_c8_prefix164 : (solutionPrefix 8783193 8 164).length=928 :=
  prefix_length_next 8783193 8 163 920 8 n8783193_c8_prefix163 n8783193_c8_row163

theorem n8783193_c8_row164 : (rowSolutions 8783193 8 164).length=16 := by decide +kernel
theorem n8783193_c8_prefix165 : (solutionPrefix 8783193 8 165).length=944 :=
  prefix_length_next 8783193 8 164 928 16 n8783193_c8_prefix164 n8783193_c8_row164

theorem n8783193_c8_row165 : (rowSolutions 8783193 8 165).length=16 := by decide +kernel
theorem n8783193_c8_prefix166 : (solutionPrefix 8783193 8 166).length=960 :=
  prefix_length_next 8783193 8 165 944 16 n8783193_c8_prefix165 n8783193_c8_row165

theorem n8783193_c8_row166 : (rowSolutions 8783193 8 166).length=0 := by decide +kernel
theorem n8783193_c8_prefix167 : (solutionPrefix 8783193 8 167).length=960 :=
  prefix_length_next 8783193 8 166 960 0 n8783193_c8_prefix166 n8783193_c8_row166

theorem n8783193_c8_row167 : (rowSolutions 8783193 8 167).length=16 := by decide +kernel
theorem n8783193_c8_prefix168 : (solutionPrefix 8783193 8 168).length=976 :=
  prefix_length_next 8783193 8 167 960 16 n8783193_c8_prefix167 n8783193_c8_row167

theorem n8783193_c8_row168 : (rowSolutions 8783193 8 168).length=16 := by decide +kernel
theorem n8783193_c8_prefix169 : (solutionPrefix 8783193 8 169).length=992 :=
  prefix_length_next 8783193 8 168 976 16 n8783193_c8_prefix168 n8783193_c8_row168

theorem n8783193_c8_row169 : (rowSolutions 8783193 8 169).length=0 := by decide +kernel
theorem n8783193_c8_prefix170 : (solutionPrefix 8783193 8 170).length=992 :=
  prefix_length_next 8783193 8 169 992 0 n8783193_c8_prefix169 n8783193_c8_row169

theorem n8783193_c8_row170 : (rowSolutions 8783193 8 170).length=8 := by decide +kernel
theorem n8783193_c8_prefix171 : (solutionPrefix 8783193 8 171).length=1000 :=
  prefix_length_next 8783193 8 170 992 8 n8783193_c8_prefix170 n8783193_c8_row170

theorem n8783193_c8_row171 : (rowSolutions 8783193 8 171).length=0 := by decide +kernel
theorem n8783193_c8_prefix172 : (solutionPrefix 8783193 8 172).length=1000 :=
  prefix_length_next 8783193 8 171 1000 0 n8783193_c8_prefix171 n8783193_c8_row171

theorem n8783193_c8_row172 : (rowSolutions 8783193 8 172).length=8 := by decide +kernel
theorem n8783193_c8_prefix173 : (solutionPrefix 8783193 8 173).length=1008 :=
  prefix_length_next 8783193 8 172 1000 8 n8783193_c8_prefix172 n8783193_c8_row172

theorem n8783193_c8_row173 : (rowSolutions 8783193 8 173).length=0 := by decide +kernel
theorem n8783193_c8_prefix174 : (solutionPrefix 8783193 8 174).length=1008 :=
  prefix_length_next 8783193 8 173 1008 0 n8783193_c8_prefix173 n8783193_c8_row173

theorem n8783193_c8_row174 : (rowSolutions 8783193 8 174).length=0 := by decide +kernel
theorem n8783193_c8_prefix175 : (solutionPrefix 8783193 8 175).length=1008 :=
  prefix_length_next 8783193 8 174 1008 0 n8783193_c8_prefix174 n8783193_c8_row174

theorem n8783193_c8_row175 : (rowSolutions 8783193 8 175).length=8 := by decide +kernel
theorem n8783193_c8_prefix176 : (solutionPrefix 8783193 8 176).length=1016 :=
  prefix_length_next 8783193 8 175 1008 8 n8783193_c8_prefix175 n8783193_c8_row175

theorem n8783193_c8_row176 : (rowSolutions 8783193 8 176).length=0 := by decide +kernel
theorem n8783193_c8_prefix177 : (solutionPrefix 8783193 8 177).length=1016 :=
  prefix_length_next 8783193 8 176 1016 0 n8783193_c8_prefix176 n8783193_c8_row176

theorem n8783193_c8_row177 : (rowSolutions 8783193 8 177).length=32 := by decide +kernel
theorem n8783193_c8_prefix178 : (solutionPrefix 8783193 8 178).length=1048 :=
  prefix_length_next 8783193 8 177 1016 32 n8783193_c8_prefix177 n8783193_c8_row177

theorem n8783193_c8_row178 : (rowSolutions 8783193 8 178).length=0 := by decide +kernel
theorem n8783193_c8_prefix179 : (solutionPrefix 8783193 8 179).length=1048 :=
  prefix_length_next 8783193 8 178 1048 0 n8783193_c8_prefix178 n8783193_c8_row178

theorem n8783193_c8_row179 : (rowSolutions 8783193 8 179).length=0 := by decide +kernel
theorem n8783193_c8_prefix180 : (solutionPrefix 8783193 8 180).length=1048 :=
  prefix_length_next 8783193 8 179 1048 0 n8783193_c8_prefix179 n8783193_c8_row179

theorem n8783193_c8_row180 : (rowSolutions 8783193 8 180).length=0 := by decide +kernel
theorem n8783193_c8_prefix181 : (solutionPrefix 8783193 8 181).length=1048 :=
  prefix_length_next 8783193 8 180 1048 0 n8783193_c8_prefix180 n8783193_c8_row180

theorem n8783193_c8_row181 : (rowSolutions 8783193 8 181).length=0 := by decide +kernel
theorem n8783193_c8_prefix182 : (solutionPrefix 8783193 8 182).length=1048 :=
  prefix_length_next 8783193 8 181 1048 0 n8783193_c8_prefix181 n8783193_c8_row181

theorem n8783193_c8_row182 : (rowSolutions 8783193 8 182).length=0 := by decide +kernel
theorem n8783193_c8_prefix183 : (solutionPrefix 8783193 8 183).length=1048 :=
  prefix_length_next 8783193 8 182 1048 0 n8783193_c8_prefix182 n8783193_c8_row182

theorem n8783193_c8_row183 : (rowSolutions 8783193 8 183).length=32 := by decide +kernel
theorem n8783193_c8_prefix184 : (solutionPrefix 8783193 8 184).length=1080 :=
  prefix_length_next 8783193 8 183 1048 32 n8783193_c8_prefix183 n8783193_c8_row183

theorem n8783193_c8_row184 : (rowSolutions 8783193 8 184).length=0 := by decide +kernel
theorem n8783193_c8_prefix185 : (solutionPrefix 8783193 8 185).length=1080 :=
  prefix_length_next 8783193 8 184 1080 0 n8783193_c8_prefix184 n8783193_c8_row184

theorem n8783193_c8_row185 : (rowSolutions 8783193 8 185).length=32 := by decide +kernel
theorem n8783193_c8_prefix186 : (solutionPrefix 8783193 8 186).length=1112 :=
  prefix_length_next 8783193 8 185 1080 32 n8783193_c8_prefix185 n8783193_c8_row185

theorem n8783193_c8_row186 : (rowSolutions 8783193 8 186).length=0 := by decide +kernel
theorem n8783193_c8_prefix187 : (solutionPrefix 8783193 8 187).length=1112 :=
  prefix_length_next 8783193 8 186 1112 0 n8783193_c8_prefix186 n8783193_c8_row186

theorem n8783193_c8_row187 : (rowSolutions 8783193 8 187).length=16 := by decide +kernel
theorem n8783193_c8_prefix188 : (solutionPrefix 8783193 8 188).length=1128 :=
  prefix_length_next 8783193 8 187 1112 16 n8783193_c8_prefix187 n8783193_c8_row187

theorem n8783193_c8_row188 : (rowSolutions 8783193 8 188).length=16 := by decide +kernel
theorem n8783193_c8_prefix189 : (solutionPrefix 8783193 8 189).length=1144 :=
  prefix_length_next 8783193 8 188 1128 16 n8783193_c8_prefix188 n8783193_c8_row188

theorem n8783193_c8_row189 : (rowSolutions 8783193 8 189).length=32 := by decide +kernel
theorem n8783193_c8_prefix190 : (solutionPrefix 8783193 8 190).length=1176 :=
  prefix_length_next 8783193 8 189 1144 32 n8783193_c8_prefix189 n8783193_c8_row189

theorem n8783193_c8_row190 : (rowSolutions 8783193 8 190).length=0 := by decide +kernel
theorem n8783193_c8_prefix191 : (solutionPrefix 8783193 8 191).length=1176 :=
  prefix_length_next 8783193 8 190 1176 0 n8783193_c8_prefix190 n8783193_c8_row190

theorem n8783193_c8_row191 : (rowSolutions 8783193 8 191).length=0 := by decide +kernel
theorem n8783193_c8_prefix192 : (solutionPrefix 8783193 8 192).length=1176 :=
  prefix_length_next 8783193 8 191 1176 0 n8783193_c8_prefix191 n8783193_c8_row191

theorem n8783193_c8_row192 : (rowSolutions 8783193 8 192).length=0 := by decide +kernel
theorem n8783193_c8_prefix193 : (solutionPrefix 8783193 8 193).length=1176 :=
  prefix_length_next 8783193 8 192 1176 0 n8783193_c8_prefix192 n8783193_c8_row192

theorem n8783193_c8_row193 : (rowSolutions 8783193 8 193).length=8 := by decide +kernel
theorem n8783193_c8_prefix194 : (solutionPrefix 8783193 8 194).length=1184 :=
  prefix_length_next 8783193 8 193 1176 8 n8783193_c8_prefix193 n8783193_c8_row193

theorem n8783193_c8_row194 : (rowSolutions 8783193 8 194).length=0 := by decide +kernel
theorem n8783193_c8_prefix195 : (solutionPrefix 8783193 8 195).length=1184 :=
  prefix_length_next 8783193 8 194 1184 0 n8783193_c8_prefix194 n8783193_c8_row194

theorem n8783193_c8_row195 : (rowSolutions 8783193 8 195).length=0 := by decide +kernel
theorem n8783193_c8_prefix196 : (solutionPrefix 8783193 8 196).length=1184 :=
  prefix_length_next 8783193 8 195 1184 0 n8783193_c8_prefix195 n8783193_c8_row195

theorem n8783193_c8_row196 : (rowSolutions 8783193 8 196).length=0 := by decide +kernel
theorem n8783193_c8_prefix197 : (solutionPrefix 8783193 8 197).length=1184 :=
  prefix_length_next 8783193 8 196 1184 0 n8783193_c8_prefix196 n8783193_c8_row196

theorem n8783193_c8_row197 : (rowSolutions 8783193 8 197).length=8 := by decide +kernel
theorem n8783193_c8_prefix198 : (solutionPrefix 8783193 8 198).length=1192 :=
  prefix_length_next 8783193 8 197 1184 8 n8783193_c8_prefix197 n8783193_c8_row197

theorem n8783193_c8_row198 : (rowSolutions 8783193 8 198).length=0 := by decide +kernel
theorem n8783193_c8_prefix199 : (solutionPrefix 8783193 8 199).length=1192 :=
  prefix_length_next 8783193 8 198 1192 0 n8783193_c8_prefix198 n8783193_c8_row198

theorem n8783193_c8_row199 : (rowSolutions 8783193 8 199).length=0 := by decide +kernel
theorem n8783193_c8_prefix200 : (solutionPrefix 8783193 8 200).length=1192 :=
  prefix_length_next 8783193 8 199 1192 0 n8783193_c8_prefix199 n8783193_c8_row199

theorem n8783193_c8_row200 : (rowSolutions 8783193 8 200).length=8 := by decide +kernel
theorem n8783193_c8_prefix201 : (solutionPrefix 8783193 8 201).length=1200 :=
  prefix_length_next 8783193 8 200 1192 8 n8783193_c8_prefix200 n8783193_c8_row200

theorem n8783193_c8_row201 : (rowSolutions 8783193 8 201).length=0 := by decide +kernel
theorem n8783193_c8_prefix202 : (solutionPrefix 8783193 8 202).length=1200 :=
  prefix_length_next 8783193 8 201 1200 0 n8783193_c8_prefix201 n8783193_c8_row201

theorem n8783193_c8_row202 : (rowSolutions 8783193 8 202).length=8 := by decide +kernel
theorem n8783193_c8_prefix203 : (solutionPrefix 8783193 8 203).length=1208 :=
  prefix_length_next 8783193 8 202 1200 8 n8783193_c8_prefix202 n8783193_c8_row202

theorem n8783193_c8_row203 : (rowSolutions 8783193 8 203).length=16 := by decide +kernel
theorem n8783193_c8_prefix204 : (solutionPrefix 8783193 8 204).length=1224 :=
  prefix_length_next 8783193 8 203 1208 16 n8783193_c8_prefix203 n8783193_c8_row203

theorem n8783193_c8_row204 : (rowSolutions 8783193 8 204).length=0 := by decide +kernel
theorem n8783193_c8_prefix205 : (solutionPrefix 8783193 8 205).length=1224 :=
  prefix_length_next 8783193 8 204 1224 0 n8783193_c8_prefix204 n8783193_c8_row204

theorem n8783193_c8_row205 : (rowSolutions 8783193 8 205).length=16 := by decide +kernel
theorem n8783193_c8_prefix206 : (solutionPrefix 8783193 8 206).length=1240 :=
  prefix_length_next 8783193 8 205 1224 16 n8783193_c8_prefix205 n8783193_c8_row205

theorem n8783193_c8_row206 : (rowSolutions 8783193 8 206).length=0 := by decide +kernel
theorem n8783193_c8_prefix207 : (solutionPrefix 8783193 8 207).length=1240 :=
  prefix_length_next 8783193 8 206 1240 0 n8783193_c8_prefix206 n8783193_c8_row206

theorem n8783193_c8_row207 : (rowSolutions 8783193 8 207).length=0 := by decide +kernel
theorem n8783193_c8_prefix208 : (solutionPrefix 8783193 8 208).length=1240 :=
  prefix_length_next 8783193 8 207 1240 0 n8783193_c8_prefix207 n8783193_c8_row207

theorem n8783193_c8_row208 : (rowSolutions 8783193 8 208).length=8 := by decide +kernel
theorem n8783193_c8_prefix209 : (solutionPrefix 8783193 8 209).length=1248 :=
  prefix_length_next 8783193 8 208 1240 8 n8783193_c8_prefix208 n8783193_c8_row208

theorem n8783193_c8_row209 : (rowSolutions 8783193 8 209).length=0 := by decide +kernel
theorem n8783193_c8_prefix210 : (solutionPrefix 8783193 8 210).length=1248 :=
  prefix_length_next 8783193 8 209 1248 0 n8783193_c8_prefix209 n8783193_c8_row209

theorem n8783193_c8_row210 : (rowSolutions 8783193 8 210).length=32 := by decide +kernel
theorem n8783193_c8_prefix211 : (solutionPrefix 8783193 8 211).length=1280 :=
  prefix_length_next 8783193 8 210 1248 32 n8783193_c8_prefix210 n8783193_c8_row210

theorem n8783193_c8_row211 : (rowSolutions 8783193 8 211).length=8 := by decide +kernel
theorem n8783193_c8_prefix212 : (solutionPrefix 8783193 8 212).length=1288 :=
  prefix_length_next 8783193 8 211 1280 8 n8783193_c8_prefix211 n8783193_c8_row211

theorem n8783193_c8_row212 : (rowSolutions 8783193 8 212).length=0 := by decide +kernel
theorem n8783193_c8_prefix213 : (solutionPrefix 8783193 8 213).length=1288 :=
  prefix_length_next 8783193 8 212 1288 0 n8783193_c8_prefix212 n8783193_c8_row212

theorem n8783193_c8_row213 : (rowSolutions 8783193 8 213).length=0 := by decide +kernel
theorem n8783193_c8_prefix214 : (solutionPrefix 8783193 8 214).length=1288 :=
  prefix_length_next 8783193 8 213 1288 0 n8783193_c8_prefix213 n8783193_c8_row213

theorem n8783193_c8_row214 : (rowSolutions 8783193 8 214).length=0 := by decide +kernel
theorem n8783193_c8_prefix215 : (solutionPrefix 8783193 8 215).length=1288 :=
  prefix_length_next 8783193 8 214 1288 0 n8783193_c8_prefix214 n8783193_c8_row214

theorem n8783193_c8_row215 : (rowSolutions 8783193 8 215).length=0 := by decide +kernel
theorem n8783193_c8_prefix216 : (solutionPrefix 8783193 8 216).length=1288 :=
  prefix_length_next 8783193 8 215 1288 0 n8783193_c8_prefix215 n8783193_c8_row215

theorem n8783193_c8_row216 : (rowSolutions 8783193 8 216).length=0 := by decide +kernel
theorem n8783193_c8_prefix217 : (solutionPrefix 8783193 8 217).length=1288 :=
  prefix_length_next 8783193 8 216 1288 0 n8783193_c8_prefix216 n8783193_c8_row216

theorem n8783193_c8_row217 : (rowSolutions 8783193 8 217).length=8 := by decide +kernel
theorem n8783193_c8_prefix218 : (solutionPrefix 8783193 8 218).length=1296 :=
  prefix_length_next 8783193 8 217 1288 8 n8783193_c8_prefix217 n8783193_c8_row217

theorem n8783193_c8_row218 : (rowSolutions 8783193 8 218).length=0 := by decide +kernel
theorem n8783193_c8_prefix219 : (solutionPrefix 8783193 8 219).length=1296 :=
  prefix_length_next 8783193 8 218 1296 0 n8783193_c8_prefix218 n8783193_c8_row218

theorem n8783193_c8_row219 : (rowSolutions 8783193 8 219).length=0 := by decide +kernel
theorem n8783193_c8_prefix220 : (solutionPrefix 8783193 8 220).length=1296 :=
  prefix_length_next 8783193 8 219 1296 0 n8783193_c8_prefix219 n8783193_c8_row219

theorem n8783193_c8_row220 : (rowSolutions 8783193 8 220).length=0 := by decide +kernel
theorem n8783193_c8_prefix221 : (solutionPrefix 8783193 8 221).length=1296 :=
  prefix_length_next 8783193 8 220 1296 0 n8783193_c8_prefix220 n8783193_c8_row220

theorem n8783193_c8_row221 : (rowSolutions 8783193 8 221).length=0 := by decide +kernel
theorem n8783193_c8_prefix222 : (solutionPrefix 8783193 8 222).length=1296 :=
  prefix_length_next 8783193 8 221 1296 0 n8783193_c8_prefix221 n8783193_c8_row221

theorem n8783193_c8_row222 : (rowSolutions 8783193 8 222).length=32 := by decide +kernel
theorem n8783193_c8_prefix223 : (solutionPrefix 8783193 8 223).length=1328 :=
  prefix_length_next 8783193 8 222 1296 32 n8783193_c8_prefix222 n8783193_c8_row222

theorem n8783193_c8_row223 : (rowSolutions 8783193 8 223).length=16 := by decide +kernel
theorem n8783193_c8_prefix224 : (solutionPrefix 8783193 8 224).length=1344 :=
  prefix_length_next 8783193 8 223 1328 16 n8783193_c8_prefix223 n8783193_c8_row223

theorem n8783193_c8_row224 : (rowSolutions 8783193 8 224).length=0 := by decide +kernel
theorem n8783193_c8_prefix225 : (solutionPrefix 8783193 8 225).length=1344 :=
  prefix_length_next 8783193 8 224 1344 0 n8783193_c8_prefix224 n8783193_c8_row224

theorem n8783193_c8_row225 : (rowSolutions 8783193 8 225).length=32 := by decide +kernel
theorem n8783193_c8_prefix226 : (solutionPrefix 8783193 8 226).length=1376 :=
  prefix_length_next 8783193 8 225 1344 32 n8783193_c8_prefix225 n8783193_c8_row225

theorem n8783193_c8_row226 : (rowSolutions 8783193 8 226).length=0 := by decide +kernel
theorem n8783193_c8_prefix227 : (solutionPrefix 8783193 8 227).length=1376 :=
  prefix_length_next 8783193 8 226 1376 0 n8783193_c8_prefix226 n8783193_c8_row226

theorem n8783193_c8_row227 : (rowSolutions 8783193 8 227).length=0 := by decide +kernel
theorem n8783193_c8_prefix228 : (solutionPrefix 8783193 8 228).length=1376 :=
  prefix_length_next 8783193 8 227 1376 0 n8783193_c8_prefix227 n8783193_c8_row227

theorem n8783193_c8_row228 : (rowSolutions 8783193 8 228).length=64 := by decide +kernel
theorem n8783193_c8_prefix229 : (solutionPrefix 8783193 8 229).length=1440 :=
  prefix_length_next 8783193 8 228 1376 64 n8783193_c8_prefix228 n8783193_c8_row228

theorem n8783193_c8_row229 : (rowSolutions 8783193 8 229).length=0 := by decide +kernel
theorem n8783193_c8_prefix230 : (solutionPrefix 8783193 8 230).length=1440 :=
  prefix_length_next 8783193 8 229 1440 0 n8783193_c8_prefix229 n8783193_c8_row229

theorem n8783193_c8_row230 : (rowSolutions 8783193 8 230).length=8 := by decide +kernel
theorem n8783193_c8_prefix231 : (solutionPrefix 8783193 8 231).length=1448 :=
  prefix_length_next 8783193 8 230 1440 8 n8783193_c8_prefix230 n8783193_c8_row230

theorem n8783193_c8_row231 : (rowSolutions 8783193 8 231).length=0 := by decide +kernel
theorem n8783193_c8_prefix232 : (solutionPrefix 8783193 8 232).length=1448 :=
  prefix_length_next 8783193 8 231 1448 0 n8783193_c8_prefix231 n8783193_c8_row231

theorem n8783193_c8_row232 : (rowSolutions 8783193 8 232).length=8 := by decide +kernel
theorem n8783193_c8_prefix233 : (solutionPrefix 8783193 8 233).length=1456 :=
  prefix_length_next 8783193 8 232 1448 8 n8783193_c8_prefix232 n8783193_c8_row232

theorem n8783193_c8_row233 : (rowSolutions 8783193 8 233).length=8 := by decide +kernel
theorem n8783193_c8_prefix234 : (solutionPrefix 8783193 8 234).length=1464 :=
  prefix_length_next 8783193 8 233 1456 8 n8783193_c8_prefix233 n8783193_c8_row233

theorem n8783193_c8_row234 : (rowSolutions 8783193 8 234).length=0 := by decide +kernel
theorem n8783193_c8_prefix235 : (solutionPrefix 8783193 8 235).length=1464 :=
  prefix_length_next 8783193 8 234 1464 0 n8783193_c8_prefix234 n8783193_c8_row234

theorem n8783193_c8_row235 : (rowSolutions 8783193 8 235).length=8 := by decide +kernel
theorem n8783193_c8_prefix236 : (solutionPrefix 8783193 8 236).length=1472 :=
  prefix_length_next 8783193 8 235 1464 8 n8783193_c8_prefix235 n8783193_c8_row235

theorem n8783193_c8_row236 : (rowSolutions 8783193 8 236).length=0 := by decide +kernel
theorem n8783193_c8_prefix237 : (solutionPrefix 8783193 8 237).length=1472 :=
  prefix_length_next 8783193 8 236 1472 0 n8783193_c8_prefix236 n8783193_c8_row236

theorem n8783193_c8_row237 : (rowSolutions 8783193 8 237).length=0 := by decide +kernel
theorem n8783193_c8_prefix238 : (solutionPrefix 8783193 8 238).length=1472 :=
  prefix_length_next 8783193 8 237 1472 0 n8783193_c8_prefix237 n8783193_c8_row237

theorem n8783193_c8_row238 : (rowSolutions 8783193 8 238).length=0 := by decide +kernel
theorem n8783193_c8_prefix239 : (solutionPrefix 8783193 8 239).length=1472 :=
  prefix_length_next 8783193 8 238 1472 0 n8783193_c8_prefix238 n8783193_c8_row238

theorem n8783193_c8_row239 : (rowSolutions 8783193 8 239).length=8 := by decide +kernel
theorem n8783193_c8_prefix240 : (solutionPrefix 8783193 8 240).length=1480 :=
  prefix_length_next 8783193 8 239 1472 8 n8783193_c8_prefix239 n8783193_c8_row239

theorem n8783193_c8_row240 : (rowSolutions 8783193 8 240).length=0 := by decide +kernel
theorem n8783193_c8_prefix241 : (solutionPrefix 8783193 8 241).length=1480 :=
  prefix_length_next 8783193 8 240 1480 0 n8783193_c8_prefix240 n8783193_c8_row240

theorem n8783193_c8_row241 : (rowSolutions 8783193 8 241).length=0 := by decide +kernel
theorem n8783193_c8_prefix242 : (solutionPrefix 8783193 8 242).length=1480 :=
  prefix_length_next 8783193 8 241 1480 0 n8783193_c8_prefix241 n8783193_c8_row241

theorem n8783193_c8_row242 : (rowSolutions 8783193 8 242).length=8 := by decide +kernel
theorem n8783193_c8_prefix243 : (solutionPrefix 8783193 8 243).length=1488 :=
  prefix_length_next 8783193 8 242 1480 8 n8783193_c8_prefix242 n8783193_c8_row242

theorem n8783193_c8_row243 : (rowSolutions 8783193 8 243).length=16 := by decide +kernel
theorem n8783193_c8_prefix244 : (solutionPrefix 8783193 8 244).length=1504 :=
  prefix_length_next 8783193 8 243 1488 16 n8783193_c8_prefix243 n8783193_c8_row243

theorem n8783193_c8_row244 : (rowSolutions 8783193 8 244).length=0 := by decide +kernel
theorem n8783193_c8_prefix245 : (solutionPrefix 8783193 8 245).length=1504 :=
  prefix_length_next 8783193 8 244 1504 0 n8783193_c8_prefix244 n8783193_c8_row244

theorem n8783193_c8_row245 : (rowSolutions 8783193 8 245).length=8 := by decide +kernel
theorem n8783193_c8_prefix246 : (solutionPrefix 8783193 8 246).length=1512 :=
  prefix_length_next 8783193 8 245 1504 8 n8783193_c8_prefix245 n8783193_c8_row245

theorem n8783193_c8_row246 : (rowSolutions 8783193 8 246).length=0 := by decide +kernel
theorem n8783193_c8_prefix247 : (solutionPrefix 8783193 8 247).length=1512 :=
  prefix_length_next 8783193 8 246 1512 0 n8783193_c8_prefix246 n8783193_c8_row246

theorem n8783193_c8_row247 : (rowSolutions 8783193 8 247).length=8 := by decide +kernel
theorem n8783193_c8_prefix248 : (solutionPrefix 8783193 8 248).length=1520 :=
  prefix_length_next 8783193 8 247 1512 8 n8783193_c8_prefix247 n8783193_c8_row247

theorem n8783193_c8_row248 : (rowSolutions 8783193 8 248).length=0 := by decide +kernel
theorem n8783193_c8_prefix249 : (solutionPrefix 8783193 8 249).length=1520 :=
  prefix_length_next 8783193 8 248 1520 0 n8783193_c8_prefix248 n8783193_c8_row248

theorem n8783193_c8_row249 : (rowSolutions 8783193 8 249).length=0 := by decide +kernel
theorem n8783193_c8_prefix250 : (solutionPrefix 8783193 8 250).length=1520 :=
  prefix_length_next 8783193 8 249 1520 0 n8783193_c8_prefix249 n8783193_c8_row249

theorem n8783193_c8_row250 : (rowSolutions 8783193 8 250).length=8 := by decide +kernel
theorem n8783193_c8_prefix251 : (solutionPrefix 8783193 8 251).length=1528 :=
  prefix_length_next 8783193 8 250 1520 8 n8783193_c8_prefix250 n8783193_c8_row250

theorem n8783193_c8_row251 : (rowSolutions 8783193 8 251).length=0 := by decide +kernel
theorem n8783193_c8_prefix252 : (solutionPrefix 8783193 8 252).length=1528 :=
  prefix_length_next 8783193 8 251 1528 0 n8783193_c8_prefix251 n8783193_c8_row251

theorem n8783193_c8_row252 : (rowSolutions 8783193 8 252).length=0 := by decide +kernel
theorem n8783193_c8_prefix253 : (solutionPrefix 8783193 8 253).length=1528 :=
  prefix_length_next 8783193 8 252 1528 0 n8783193_c8_prefix252 n8783193_c8_row252

theorem n8783193_c8_row253 : (rowSolutions 8783193 8 253).length=0 := by decide +kernel
theorem n8783193_c8_prefix254 : (solutionPrefix 8783193 8 254).length=1528 :=
  prefix_length_next 8783193 8 253 1528 0 n8783193_c8_prefix253 n8783193_c8_row253

theorem n8783193_c8_row254 : (rowSolutions 8783193 8 254).length=0 := by decide +kernel
theorem n8783193_c8_prefix255 : (solutionPrefix 8783193 8 255).length=1528 :=
  prefix_length_next 8783193 8 254 1528 0 n8783193_c8_prefix254 n8783193_c8_row254

theorem n8783193_c8_row255 : (rowSolutions 8783193 8 255).length=0 := by decide +kernel
theorem n8783193_c8_prefix256 : (solutionPrefix 8783193 8 256).length=1528 :=
  prefix_length_next 8783193 8 255 1528 0 n8783193_c8_prefix255 n8783193_c8_row255

#print axioms n8783193_c8_prefix256

theorem n8783193_c8_row256 : (rowSolutions 8783193 8 256).length=0 := by decide +kernel
theorem n8783193_c8_prefix257 : (solutionPrefix 8783193 8 257).length=1528 :=
  prefix_length_next 8783193 8 256 1528 0 n8783193_c8_prefix256 n8783193_c8_row256

theorem n8783193_c8_row257 : (rowSolutions 8783193 8 257).length=8 := by decide +kernel
theorem n8783193_c8_prefix258 : (solutionPrefix 8783193 8 258).length=1536 :=
  prefix_length_next 8783193 8 257 1528 8 n8783193_c8_prefix257 n8783193_c8_row257

theorem n8783193_c8_row258 : (rowSolutions 8783193 8 258).length=0 := by decide +kernel
theorem n8783193_c8_prefix259 : (solutionPrefix 8783193 8 259).length=1536 :=
  prefix_length_next 8783193 8 258 1536 0 n8783193_c8_prefix258 n8783193_c8_row258

theorem n8783193_c8_row259 : (rowSolutions 8783193 8 259).length=0 := by decide +kernel
theorem n8783193_c8_prefix260 : (solutionPrefix 8783193 8 260).length=1536 :=
  prefix_length_next 8783193 8 259 1536 0 n8783193_c8_prefix259 n8783193_c8_row259

theorem n8783193_c8_row260 : (rowSolutions 8783193 8 260).length=0 := by decide +kernel
theorem n8783193_c8_prefix261 : (solutionPrefix 8783193 8 261).length=1536 :=
  prefix_length_next 8783193 8 260 1536 0 n8783193_c8_prefix260 n8783193_c8_row260

theorem n8783193_c8_row261 : (rowSolutions 8783193 8 261).length=16 := by decide +kernel
theorem n8783193_c8_prefix262 : (solutionPrefix 8783193 8 262).length=1552 :=
  prefix_length_next 8783193 8 261 1536 16 n8783193_c8_prefix261 n8783193_c8_row261

theorem n8783193_c8_row262 : (rowSolutions 8783193 8 262).length=16 := by decide +kernel
theorem n8783193_c8_prefix263 : (solutionPrefix 8783193 8 263).length=1568 :=
  prefix_length_next 8783193 8 262 1552 16 n8783193_c8_prefix262 n8783193_c8_row262

theorem n8783193_c8_row263 : (rowSolutions 8783193 8 263).length=0 := by decide +kernel
theorem n8783193_c8_prefix264 : (solutionPrefix 8783193 8 264).length=1568 :=
  prefix_length_next 8783193 8 263 1568 0 n8783193_c8_prefix263 n8783193_c8_row263

theorem n8783193_c8_row264 : (rowSolutions 8783193 8 264).length=32 := by decide +kernel
theorem n8783193_c8_prefix265 : (solutionPrefix 8783193 8 265).length=1600 :=
  prefix_length_next 8783193 8 264 1568 32 n8783193_c8_prefix264 n8783193_c8_row264

theorem n8783193_c8_row265 : (rowSolutions 8783193 8 265).length=0 := by decide +kernel
theorem n8783193_c8_prefix266 : (solutionPrefix 8783193 8 266).length=1600 :=
  prefix_length_next 8783193 8 265 1600 0 n8783193_c8_prefix265 n8783193_c8_row265

theorem n8783193_c8_row266 : (rowSolutions 8783193 8 266).length=0 := by decide +kernel
theorem n8783193_c8_prefix267 : (solutionPrefix 8783193 8 267).length=1600 :=
  prefix_length_next 8783193 8 266 1600 0 n8783193_c8_prefix266 n8783193_c8_row266

theorem n8783193_c8_row267 : (rowSolutions 8783193 8 267).length=32 := by decide +kernel
theorem n8783193_c8_prefix268 : (solutionPrefix 8783193 8 268).length=1632 :=
  prefix_length_next 8783193 8 267 1600 32 n8783193_c8_prefix267 n8783193_c8_row267

theorem n8783193_c8_row268 : (rowSolutions 8783193 8 268).length=8 := by decide +kernel
theorem n8783193_c8_prefix269 : (solutionPrefix 8783193 8 269).length=1640 :=
  prefix_length_next 8783193 8 268 1632 8 n8783193_c8_prefix268 n8783193_c8_row268

theorem n8783193_c8_row269 : (rowSolutions 8783193 8 269).length=0 := by decide +kernel
theorem n8783193_c8_prefix270 : (solutionPrefix 8783193 8 270).length=1640 :=
  prefix_length_next 8783193 8 269 1640 0 n8783193_c8_prefix269 n8783193_c8_row269

theorem n8783193_c8_row270 : (rowSolutions 8783193 8 270).length=16 := by decide +kernel
theorem n8783193_c8_prefix271 : (solutionPrefix 8783193 8 271).length=1656 :=
  prefix_length_next 8783193 8 270 1640 16 n8783193_c8_prefix270 n8783193_c8_row270

theorem n8783193_c8_row271 : (rowSolutions 8783193 8 271).length=0 := by decide +kernel
theorem n8783193_c8_prefix272 : (solutionPrefix 8783193 8 272).length=1656 :=
  prefix_length_next 8783193 8 271 1656 0 n8783193_c8_prefix271 n8783193_c8_row271

theorem n8783193_c8_row272 : (rowSolutions 8783193 8 272).length=8 := by decide +kernel
theorem n8783193_c8_prefix273 : (solutionPrefix 8783193 8 273).length=1664 :=
  prefix_length_next 8783193 8 272 1656 8 n8783193_c8_prefix272 n8783193_c8_row272

theorem n8783193_c8_row273 : (rowSolutions 8783193 8 273).length=0 := by decide +kernel
theorem n8783193_c8_prefix274 : (solutionPrefix 8783193 8 274).length=1664 :=
  prefix_length_next 8783193 8 273 1664 0 n8783193_c8_prefix273 n8783193_c8_row273

theorem n8783193_c8_row274 : (rowSolutions 8783193 8 274).length=0 := by decide +kernel
theorem n8783193_c8_prefix275 : (solutionPrefix 8783193 8 275).length=1664 :=
  prefix_length_next 8783193 8 274 1664 0 n8783193_c8_prefix274 n8783193_c8_row274

theorem n8783193_c8_row275 : (rowSolutions 8783193 8 275).length=8 := by decide +kernel
theorem n8783193_c8_prefix276 : (solutionPrefix 8783193 8 276).length=1672 :=
  prefix_length_next 8783193 8 275 1664 8 n8783193_c8_prefix275 n8783193_c8_row275

theorem n8783193_c8_row276 : (rowSolutions 8783193 8 276).length=0 := by decide +kernel
theorem n8783193_c8_prefix277 : (solutionPrefix 8783193 8 277).length=1672 :=
  prefix_length_next 8783193 8 276 1672 0 n8783193_c8_prefix276 n8783193_c8_row276

theorem n8783193_c8_row277 : (rowSolutions 8783193 8 277).length=16 := by decide +kernel
theorem n8783193_c8_prefix278 : (solutionPrefix 8783193 8 278).length=1688 :=
  prefix_length_next 8783193 8 277 1672 16 n8783193_c8_prefix277 n8783193_c8_row277

theorem n8783193_c8_row278 : (rowSolutions 8783193 8 278).length=0 := by decide +kernel
theorem n8783193_c8_prefix279 : (solutionPrefix 8783193 8 279).length=1688 :=
  prefix_length_next 8783193 8 278 1688 0 n8783193_c8_prefix278 n8783193_c8_row278

theorem n8783193_c8_row279 : (rowSolutions 8783193 8 279).length=0 := by decide +kernel
theorem n8783193_c8_prefix280 : (solutionPrefix 8783193 8 280).length=1688 :=
  prefix_length_next 8783193 8 279 1688 0 n8783193_c8_prefix279 n8783193_c8_row279

theorem n8783193_c8_row280 : (rowSolutions 8783193 8 280).length=0 := by decide +kernel
theorem n8783193_c8_prefix281 : (solutionPrefix 8783193 8 281).length=1688 :=
  prefix_length_next 8783193 8 280 1688 0 n8783193_c8_prefix280 n8783193_c8_row280

theorem n8783193_c8_row281 : (rowSolutions 8783193 8 281).length=0 := by decide +kernel
theorem n8783193_c8_prefix282 : (solutionPrefix 8783193 8 282).length=1688 :=
  prefix_length_next 8783193 8 281 1688 0 n8783193_c8_prefix281 n8783193_c8_row281

theorem n8783193_c8_row282 : (rowSolutions 8783193 8 282).length=0 := by decide +kernel
theorem n8783193_c8_prefix283 : (solutionPrefix 8783193 8 283).length=1688 :=
  prefix_length_next 8783193 8 282 1688 0 n8783193_c8_prefix282 n8783193_c8_row282

theorem n8783193_c8_row283 : (rowSolutions 8783193 8 283).length=16 := by decide +kernel
theorem n8783193_c8_prefix284 : (solutionPrefix 8783193 8 284).length=1704 :=
  prefix_length_next 8783193 8 283 1688 16 n8783193_c8_prefix283 n8783193_c8_row283

theorem n8783193_c8_row284 : (rowSolutions 8783193 8 284).length=0 := by decide +kernel
theorem n8783193_c8_prefix285 : (solutionPrefix 8783193 8 285).length=1704 :=
  prefix_length_next 8783193 8 284 1704 0 n8783193_c8_prefix284 n8783193_c8_row284

theorem n8783193_c8_row285 : (rowSolutions 8783193 8 285).length=0 := by decide +kernel
theorem n8783193_c8_prefix286 : (solutionPrefix 8783193 8 286).length=1704 :=
  prefix_length_next 8783193 8 285 1704 0 n8783193_c8_prefix285 n8783193_c8_row285

theorem n8783193_c8_row286 : (rowSolutions 8783193 8 286).length=8 := by decide +kernel
theorem n8783193_c8_prefix287 : (solutionPrefix 8783193 8 287).length=1712 :=
  prefix_length_next 8783193 8 286 1704 8 n8783193_c8_prefix286 n8783193_c8_row286

theorem n8783193_c8_row287 : (rowSolutions 8783193 8 287).length=16 := by decide +kernel
theorem n8783193_c8_prefix288 : (solutionPrefix 8783193 8 288).length=1728 :=
  prefix_length_next 8783193 8 287 1712 16 n8783193_c8_prefix287 n8783193_c8_row287

theorem n8783193_c8_row288 : (rowSolutions 8783193 8 288).length=32 := by decide +kernel
theorem n8783193_c8_prefix289 : (solutionPrefix 8783193 8 289).length=1760 :=
  prefix_length_next 8783193 8 288 1728 32 n8783193_c8_prefix288 n8783193_c8_row288

theorem n8783193_c8_row289 : (rowSolutions 8783193 8 289).length=0 := by decide +kernel
theorem n8783193_c8_prefix290 : (solutionPrefix 8783193 8 290).length=1760 :=
  prefix_length_next 8783193 8 289 1760 0 n8783193_c8_prefix289 n8783193_c8_row289

theorem n8783193_c8_row290 : (rowSolutions 8783193 8 290).length=8 := by decide +kernel
theorem n8783193_c8_prefix291 : (solutionPrefix 8783193 8 291).length=1768 :=
  prefix_length_next 8783193 8 290 1760 8 n8783193_c8_prefix290 n8783193_c8_row290

theorem n8783193_c8_row291 : (rowSolutions 8783193 8 291).length=0 := by decide +kernel
theorem n8783193_c8_prefix292 : (solutionPrefix 8783193 8 292).length=1768 :=
  prefix_length_next 8783193 8 291 1768 0 n8783193_c8_prefix291 n8783193_c8_row291

theorem n8783193_c8_row292 : (rowSolutions 8783193 8 292).length=8 := by decide +kernel
theorem n8783193_c8_prefix293 : (solutionPrefix 8783193 8 293).length=1776 :=
  prefix_length_next 8783193 8 292 1768 8 n8783193_c8_prefix292 n8783193_c8_row292

theorem n8783193_c8_row293 : (rowSolutions 8783193 8 293).length=16 := by decide +kernel
theorem n8783193_c8_prefix294 : (solutionPrefix 8783193 8 294).length=1792 :=
  prefix_length_next 8783193 8 293 1776 16 n8783193_c8_prefix293 n8783193_c8_row293

theorem n8783193_c8_row294 : (rowSolutions 8783193 8 294).length=0 := by decide +kernel
theorem n8783193_c8_prefix295 : (solutionPrefix 8783193 8 295).length=1792 :=
  prefix_length_next 8783193 8 294 1792 0 n8783193_c8_prefix294 n8783193_c8_row294

theorem n8783193_c8_row295 : (rowSolutions 8783193 8 295).length=0 := by decide +kernel
theorem n8783193_c8_prefix296 : (solutionPrefix 8783193 8 296).length=1792 :=
  prefix_length_next 8783193 8 295 1792 0 n8783193_c8_prefix295 n8783193_c8_row295

theorem n8783193_c8_row296 : (rowSolutions 8783193 8 296).length=0 := by decide +kernel
theorem n8783193_c8_prefix297 : (solutionPrefix 8783193 8 297).length=1792 :=
  prefix_length_next 8783193 8 296 1792 0 n8783193_c8_prefix296 n8783193_c8_row296

theorem n8783193_c8_row297 : (rowSolutions 8783193 8 297).length=16 := by decide +kernel
theorem n8783193_c8_prefix298 : (solutionPrefix 8783193 8 298).length=1808 :=
  prefix_length_next 8783193 8 297 1792 16 n8783193_c8_prefix297 n8783193_c8_row297

theorem n8783193_c8_row298 : (rowSolutions 8783193 8 298).length=8 := by decide +kernel
theorem n8783193_c8_prefix299 : (solutionPrefix 8783193 8 299).length=1816 :=
  prefix_length_next 8783193 8 298 1808 8 n8783193_c8_prefix298 n8783193_c8_row298

theorem n8783193_c8_row299 : (rowSolutions 8783193 8 299).length=0 := by decide +kernel
theorem n8783193_c8_prefix300 : (solutionPrefix 8783193 8 300).length=1816 :=
  prefix_length_next 8783193 8 299 1816 0 n8783193_c8_prefix299 n8783193_c8_row299

theorem n8783193_c8_row300 : (rowSolutions 8783193 8 300).length=0 := by decide +kernel
theorem n8783193_c8_prefix301 : (solutionPrefix 8783193 8 301).length=1816 :=
  prefix_length_next 8783193 8 300 1816 0 n8783193_c8_prefix300 n8783193_c8_row300

theorem n8783193_c8_row301 : (rowSolutions 8783193 8 301).length=0 := by decide +kernel
theorem n8783193_c8_prefix302 : (solutionPrefix 8783193 8 302).length=1816 :=
  prefix_length_next 8783193 8 301 1816 0 n8783193_c8_prefix301 n8783193_c8_row301

theorem n8783193_c8_row302 : (rowSolutions 8783193 8 302).length=0 := by decide +kernel
theorem n8783193_c8_prefix303 : (solutionPrefix 8783193 8 303).length=1816 :=
  prefix_length_next 8783193 8 302 1816 0 n8783193_c8_prefix302 n8783193_c8_row302

theorem n8783193_c8_row303 : (rowSolutions 8783193 8 303).length=0 := by decide +kernel
theorem n8783193_c8_prefix304 : (solutionPrefix 8783193 8 304).length=1816 :=
  prefix_length_next 8783193 8 303 1816 0 n8783193_c8_prefix303 n8783193_c8_row303

theorem n8783193_c8_row304 : (rowSolutions 8783193 8 304).length=0 := by decide +kernel
theorem n8783193_c8_prefix305 : (solutionPrefix 8783193 8 305).length=1816 :=
  prefix_length_next 8783193 8 304 1816 0 n8783193_c8_prefix304 n8783193_c8_row304

theorem n8783193_c8_row305 : (rowSolutions 8783193 8 305).length=16 := by decide +kernel
theorem n8783193_c8_prefix306 : (solutionPrefix 8783193 8 306).length=1832 :=
  prefix_length_next 8783193 8 305 1816 16 n8783193_c8_prefix305 n8783193_c8_row305

theorem n8783193_c8_row306 : (rowSolutions 8783193 8 306).length=0 := by decide +kernel
theorem n8783193_c8_prefix307 : (solutionPrefix 8783193 8 307).length=1832 :=
  prefix_length_next 8783193 8 306 1832 0 n8783193_c8_prefix306 n8783193_c8_row306

theorem n8783193_c8_row307 : (rowSolutions 8783193 8 307).length=0 := by decide +kernel
theorem n8783193_c8_prefix308 : (solutionPrefix 8783193 8 308).length=1832 :=
  prefix_length_next 8783193 8 307 1832 0 n8783193_c8_prefix307 n8783193_c8_row307

theorem n8783193_c8_row308 : (rowSolutions 8783193 8 308).length=8 := by decide +kernel
theorem n8783193_c8_prefix309 : (solutionPrefix 8783193 8 309).length=1840 :=
  prefix_length_next 8783193 8 308 1832 8 n8783193_c8_prefix308 n8783193_c8_row308

theorem n8783193_c8_row309 : (rowSolutions 8783193 8 309).length=0 := by decide +kernel
theorem n8783193_c8_prefix310 : (solutionPrefix 8783193 8 310).length=1840 :=
  prefix_length_next 8783193 8 309 1840 0 n8783193_c8_prefix309 n8783193_c8_row309

theorem n8783193_c8_row310 : (rowSolutions 8783193 8 310).length=0 := by decide +kernel
theorem n8783193_c8_prefix311 : (solutionPrefix 8783193 8 311).length=1840 :=
  prefix_length_next 8783193 8 310 1840 0 n8783193_c8_prefix310 n8783193_c8_row310

theorem n8783193_c8_row311 : (rowSolutions 8783193 8 311).length=8 := by decide +kernel
theorem n8783193_c8_prefix312 : (solutionPrefix 8783193 8 312).length=1848 :=
  prefix_length_next 8783193 8 311 1840 8 n8783193_c8_prefix311 n8783193_c8_row311

theorem n8783193_c8_row312 : (rowSolutions 8783193 8 312).length=32 := by decide +kernel
theorem n8783193_c8_prefix313 : (solutionPrefix 8783193 8 313).length=1880 :=
  prefix_length_next 8783193 8 312 1848 32 n8783193_c8_prefix312 n8783193_c8_row312

theorem n8783193_c8_row313 : (rowSolutions 8783193 8 313).length=0 := by decide +kernel
theorem n8783193_c8_prefix314 : (solutionPrefix 8783193 8 314).length=1880 :=
  prefix_length_next 8783193 8 313 1880 0 n8783193_c8_prefix313 n8783193_c8_row313

theorem n8783193_c8_row314 : (rowSolutions 8783193 8 314).length=16 := by decide +kernel
theorem n8783193_c8_prefix315 : (solutionPrefix 8783193 8 315).length=1896 :=
  prefix_length_next 8783193 8 314 1880 16 n8783193_c8_prefix314 n8783193_c8_row314

theorem n8783193_c8_row315 : (rowSolutions 8783193 8 315).length=32 := by decide +kernel
theorem n8783193_c8_prefix316 : (solutionPrefix 8783193 8 316).length=1928 :=
  prefix_length_next 8783193 8 315 1896 32 n8783193_c8_prefix315 n8783193_c8_row315

theorem n8783193_c8_row316 : (rowSolutions 8783193 8 316).length=0 := by decide +kernel
theorem n8783193_c8_prefix317 : (solutionPrefix 8783193 8 317).length=1928 :=
  prefix_length_next 8783193 8 316 1928 0 n8783193_c8_prefix316 n8783193_c8_row316

theorem n8783193_c8_row317 : (rowSolutions 8783193 8 317).length=8 := by decide +kernel
theorem n8783193_c8_prefix318 : (solutionPrefix 8783193 8 318).length=1936 :=
  prefix_length_next 8783193 8 317 1928 8 n8783193_c8_prefix317 n8783193_c8_row317

theorem n8783193_c8_row318 : (rowSolutions 8783193 8 318).length=16 := by decide +kernel
theorem n8783193_c8_prefix319 : (solutionPrefix 8783193 8 319).length=1952 :=
  prefix_length_next 8783193 8 318 1936 16 n8783193_c8_prefix318 n8783193_c8_row318

theorem n8783193_c8_row319 : (rowSolutions 8783193 8 319).length=0 := by decide +kernel
theorem n8783193_c8_prefix320 : (solutionPrefix 8783193 8 320).length=1952 :=
  prefix_length_next 8783193 8 319 1952 0 n8783193_c8_prefix319 n8783193_c8_row319

theorem n8783193_c8_row320 : (rowSolutions 8783193 8 320).length=0 := by decide +kernel
theorem n8783193_c8_prefix321 : (solutionPrefix 8783193 8 321).length=1952 :=
  prefix_length_next 8783193 8 320 1952 0 n8783193_c8_prefix320 n8783193_c8_row320

theorem n8783193_c8_row321 : (rowSolutions 8783193 8 321).length=0 := by decide +kernel
theorem n8783193_c8_prefix322 : (solutionPrefix 8783193 8 322).length=1952 :=
  prefix_length_next 8783193 8 321 1952 0 n8783193_c8_prefix321 n8783193_c8_row321

theorem n8783193_c8_row322 : (rowSolutions 8783193 8 322).length=8 := by decide +kernel
theorem n8783193_c8_prefix323 : (solutionPrefix 8783193 8 323).length=1960 :=
  prefix_length_next 8783193 8 322 1952 8 n8783193_c8_prefix322 n8783193_c8_row322

theorem n8783193_c8_row323 : (rowSolutions 8783193 8 323).length=8 := by decide +kernel
theorem n8783193_c8_prefix324 : (solutionPrefix 8783193 8 324).length=1968 :=
  prefix_length_next 8783193 8 323 1960 8 n8783193_c8_prefix323 n8783193_c8_row323

theorem n8783193_c8_row324 : (rowSolutions 8783193 8 324).length=0 := by decide +kernel
theorem n8783193_c8_prefix325 : (solutionPrefix 8783193 8 325).length=1968 :=
  prefix_length_next 8783193 8 324 1968 0 n8783193_c8_prefix324 n8783193_c8_row324

theorem n8783193_c8_row325 : (rowSolutions 8783193 8 325).length=8 := by decide +kernel
theorem n8783193_c8_prefix326 : (solutionPrefix 8783193 8 326).length=1976 :=
  prefix_length_next 8783193 8 325 1968 8 n8783193_c8_prefix325 n8783193_c8_row325

theorem n8783193_c8_row326 : (rowSolutions 8783193 8 326).length=0 := by decide +kernel
theorem n8783193_c8_prefix327 : (solutionPrefix 8783193 8 327).length=1976 :=
  prefix_length_next 8783193 8 326 1976 0 n8783193_c8_prefix326 n8783193_c8_row326

theorem n8783193_c8_row327 : (rowSolutions 8783193 8 327).length=16 := by decide +kernel
theorem n8783193_c8_prefix328 : (solutionPrefix 8783193 8 328).length=1992 :=
  prefix_length_next 8783193 8 327 1976 16 n8783193_c8_prefix327 n8783193_c8_row327

theorem n8783193_c8_row328 : (rowSolutions 8783193 8 328).length=0 := by decide +kernel
theorem n8783193_c8_prefix329 : (solutionPrefix 8783193 8 329).length=1992 :=
  prefix_length_next 8783193 8 328 1992 0 n8783193_c8_prefix328 n8783193_c8_row328

theorem n8783193_c8_row329 : (rowSolutions 8783193 8 329).length=0 := by decide +kernel
theorem n8783193_c8_prefix330 : (solutionPrefix 8783193 8 330).length=1992 :=
  prefix_length_next 8783193 8 329 1992 0 n8783193_c8_prefix329 n8783193_c8_row329

theorem n8783193_c8_row330 : (rowSolutions 8783193 8 330).length=16 := by decide +kernel
theorem n8783193_c8_prefix331 : (solutionPrefix 8783193 8 331).length=2008 :=
  prefix_length_next 8783193 8 330 1992 16 n8783193_c8_prefix330 n8783193_c8_row330

theorem n8783193_c8_row331 : (rowSolutions 8783193 8 331).length=0 := by decide +kernel
theorem n8783193_c8_prefix332 : (solutionPrefix 8783193 8 332).length=2008 :=
  prefix_length_next 8783193 8 331 2008 0 n8783193_c8_prefix331 n8783193_c8_row331

theorem n8783193_c8_row332 : (rowSolutions 8783193 8 332).length=8 := by decide +kernel
theorem n8783193_c8_prefix333 : (solutionPrefix 8783193 8 333).length=2016 :=
  prefix_length_next 8783193 8 332 2008 8 n8783193_c8_prefix332 n8783193_c8_row332

theorem n8783193_c8_row333 : (rowSolutions 8783193 8 333).length=16 := by decide +kernel
theorem n8783193_c8_prefix334 : (solutionPrefix 8783193 8 334).length=2032 :=
  prefix_length_next 8783193 8 333 2016 16 n8783193_c8_prefix333 n8783193_c8_row333

theorem n8783193_c8_row334 : (rowSolutions 8783193 8 334).length=0 := by decide +kernel
theorem n8783193_c8_prefix335 : (solutionPrefix 8783193 8 335).length=2032 :=
  prefix_length_next 8783193 8 334 2032 0 n8783193_c8_prefix334 n8783193_c8_row334

theorem n8783193_c8_row335 : (rowSolutions 8783193 8 335).length=0 := by decide +kernel
theorem n8783193_c8_prefix336 : (solutionPrefix 8783193 8 336).length=2032 :=
  prefix_length_next 8783193 8 335 2032 0 n8783193_c8_prefix335 n8783193_c8_row335

theorem n8783193_c8_row336 : (rowSolutions 8783193 8 336).length=0 := by decide +kernel
theorem n8783193_c8_prefix337 : (solutionPrefix 8783193 8 337).length=2032 :=
  prefix_length_next 8783193 8 336 2032 0 n8783193_c8_prefix336 n8783193_c8_row336

theorem n8783193_c8_row337 : (rowSolutions 8783193 8 337).length=0 := by decide +kernel
theorem n8783193_c8_prefix338 : (solutionPrefix 8783193 8 338).length=2032 :=
  prefix_length_next 8783193 8 337 2032 0 n8783193_c8_prefix337 n8783193_c8_row337

theorem n8783193_c8_row338 : (rowSolutions 8783193 8 338).length=8 := by decide +kernel
theorem n8783193_c8_prefix339 : (solutionPrefix 8783193 8 339).length=2040 :=
  prefix_length_next 8783193 8 338 2032 8 n8783193_c8_prefix338 n8783193_c8_row338

theorem n8783193_c8_row339 : (rowSolutions 8783193 8 339).length=16 := by decide +kernel
theorem n8783193_c8_prefix340 : (solutionPrefix 8783193 8 340).length=2056 :=
  prefix_length_next 8783193 8 339 2040 16 n8783193_c8_prefix339 n8783193_c8_row339

theorem n8783193_c8_row340 : (rowSolutions 8783193 8 340).length=0 := by decide +kernel
theorem n8783193_c8_prefix341 : (solutionPrefix 8783193 8 341).length=2056 :=
  prefix_length_next 8783193 8 340 2056 0 n8783193_c8_prefix340 n8783193_c8_row340

theorem n8783193_c8_row341 : (rowSolutions 8783193 8 341).length=0 := by decide +kernel
theorem n8783193_c8_prefix342 : (solutionPrefix 8783193 8 342).length=2056 :=
  prefix_length_next 8783193 8 341 2056 0 n8783193_c8_prefix341 n8783193_c8_row341

theorem n8783193_c8_row342 : (rowSolutions 8783193 8 342).length=16 := by decide +kernel
theorem n8783193_c8_prefix343 : (solutionPrefix 8783193 8 343).length=2072 :=
  prefix_length_next 8783193 8 342 2056 16 n8783193_c8_prefix342 n8783193_c8_row342

theorem n8783193_c8_row343 : (rowSolutions 8783193 8 343).length=0 := by decide +kernel
theorem n8783193_c8_prefix344 : (solutionPrefix 8783193 8 344).length=2072 :=
  prefix_length_next 8783193 8 343 2072 0 n8783193_c8_prefix343 n8783193_c8_row343

theorem n8783193_c8_row344 : (rowSolutions 8783193 8 344).length=0 := by decide +kernel
theorem n8783193_c8_prefix345 : (solutionPrefix 8783193 8 345).length=2072 :=
  prefix_length_next 8783193 8 344 2072 0 n8783193_c8_prefix344 n8783193_c8_row344

theorem n8783193_c8_row345 : (rowSolutions 8783193 8 345).length=0 := by decide +kernel
theorem n8783193_c8_prefix346 : (solutionPrefix 8783193 8 346).length=2072 :=
  prefix_length_next 8783193 8 345 2072 0 n8783193_c8_prefix345 n8783193_c8_row345

theorem n8783193_c8_row346 : (rowSolutions 8783193 8 346).length=0 := by decide +kernel
theorem n8783193_c8_prefix347 : (solutionPrefix 8783193 8 347).length=2072 :=
  prefix_length_next 8783193 8 346 2072 0 n8783193_c8_prefix346 n8783193_c8_row346

theorem n8783193_c8_row347 : (rowSolutions 8783193 8 347).length=8 := by decide +kernel
theorem n8783193_c8_prefix348 : (solutionPrefix 8783193 8 348).length=2080 :=
  prefix_length_next 8783193 8 347 2072 8 n8783193_c8_prefix347 n8783193_c8_row347

theorem n8783193_c8_row348 : (rowSolutions 8783193 8 348).length=0 := by decide +kernel
theorem n8783193_c8_prefix349 : (solutionPrefix 8783193 8 349).length=2080 :=
  prefix_length_next 8783193 8 348 2080 0 n8783193_c8_prefix348 n8783193_c8_row348

theorem n8783193_c8_row349 : (rowSolutions 8783193 8 349).length=0 := by decide +kernel
theorem n8783193_c8_prefix350 : (solutionPrefix 8783193 8 350).length=2080 :=
  prefix_length_next 8783193 8 349 2080 0 n8783193_c8_prefix349 n8783193_c8_row349

theorem n8783193_c8_row350 : (rowSolutions 8783193 8 350).length=8 := by decide +kernel
theorem n8783193_c8_prefix351 : (solutionPrefix 8783193 8 351).length=2088 :=
  prefix_length_next 8783193 8 350 2080 8 n8783193_c8_prefix350 n8783193_c8_row350

theorem n8783193_c8_row351 : (rowSolutions 8783193 8 351).length=0 := by decide +kernel
theorem n8783193_c8_prefix352 : (solutionPrefix 8783193 8 352).length=2088 :=
  prefix_length_next 8783193 8 351 2088 0 n8783193_c8_prefix351 n8783193_c8_row351

theorem n8783193_c8_row352 : (rowSolutions 8783193 8 352).length=8 := by decide +kernel
theorem n8783193_c8_prefix353 : (solutionPrefix 8783193 8 353).length=2096 :=
  prefix_length_next 8783193 8 352 2088 8 n8783193_c8_prefix352 n8783193_c8_row352

theorem n8783193_c8_row353 : (rowSolutions 8783193 8 353).length=16 := by decide +kernel
theorem n8783193_c8_prefix354 : (solutionPrefix 8783193 8 354).length=2112 :=
  prefix_length_next 8783193 8 353 2096 16 n8783193_c8_prefix353 n8783193_c8_row353

theorem n8783193_c8_row354 : (rowSolutions 8783193 8 354).length=0 := by decide +kernel
theorem n8783193_c8_prefix355 : (solutionPrefix 8783193 8 355).length=2112 :=
  prefix_length_next 8783193 8 354 2112 0 n8783193_c8_prefix354 n8783193_c8_row354

theorem n8783193_c8_row355 : (rowSolutions 8783193 8 355).length=8 := by decide +kernel
theorem n8783193_c8_prefix356 : (solutionPrefix 8783193 8 356).length=2120 :=
  prefix_length_next 8783193 8 355 2112 8 n8783193_c8_prefix355 n8783193_c8_row355

theorem n8783193_c8_row356 : (rowSolutions 8783193 8 356).length=0 := by decide +kernel
theorem n8783193_c8_prefix357 : (solutionPrefix 8783193 8 357).length=2120 :=
  prefix_length_next 8783193 8 356 2120 0 n8783193_c8_prefix356 n8783193_c8_row356

theorem n8783193_c8_row357 : (rowSolutions 8783193 8 357).length=0 := by decide +kernel
theorem n8783193_c8_prefix358 : (solutionPrefix 8783193 8 358).length=2120 :=
  prefix_length_next 8783193 8 357 2120 0 n8783193_c8_prefix357 n8783193_c8_row357

theorem n8783193_c8_row358 : (rowSolutions 8783193 8 358).length=16 := by decide +kernel
theorem n8783193_c8_prefix359 : (solutionPrefix 8783193 8 359).length=2136 :=
  prefix_length_next 8783193 8 358 2120 16 n8783193_c8_prefix358 n8783193_c8_row358

theorem n8783193_c8_row359 : (rowSolutions 8783193 8 359).length=0 := by decide +kernel
theorem n8783193_c8_prefix360 : (solutionPrefix 8783193 8 360).length=2136 :=
  prefix_length_next 8783193 8 359 2136 0 n8783193_c8_prefix359 n8783193_c8_row359

theorem n8783193_c8_row360 : (rowSolutions 8783193 8 360).length=0 := by decide +kernel
theorem n8783193_c8_prefix361 : (solutionPrefix 8783193 8 361).length=2136 :=
  prefix_length_next 8783193 8 360 2136 0 n8783193_c8_prefix360 n8783193_c8_row360

theorem n8783193_c8_row361 : (rowSolutions 8783193 8 361).length=0 := by decide +kernel
theorem n8783193_c8_prefix362 : (solutionPrefix 8783193 8 362).length=2136 :=
  prefix_length_next 8783193 8 361 2136 0 n8783193_c8_prefix361 n8783193_c8_row361

theorem n8783193_c8_row362 : (rowSolutions 8783193 8 362).length=0 := by decide +kernel
theorem n8783193_c8_prefix363 : (solutionPrefix 8783193 8 363).length=2136 :=
  prefix_length_next 8783193 8 362 2136 0 n8783193_c8_prefix362 n8783193_c8_row362

theorem n8783193_c8_row363 : (rowSolutions 8783193 8 363).length=0 := by decide +kernel
theorem n8783193_c8_prefix364 : (solutionPrefix 8783193 8 364).length=2136 :=
  prefix_length_next 8783193 8 363 2136 0 n8783193_c8_prefix363 n8783193_c8_row363

theorem n8783193_c8_row364 : (rowSolutions 8783193 8 364).length=8 := by decide +kernel
theorem n8783193_c8_prefix365 : (solutionPrefix 8783193 8 365).length=2144 :=
  prefix_length_next 8783193 8 364 2136 8 n8783193_c8_prefix364 n8783193_c8_row364

theorem n8783193_c8_row365 : (rowSolutions 8783193 8 365).length=0 := by decide +kernel
theorem n8783193_c8_prefix366 : (solutionPrefix 8783193 8 366).length=2144 :=
  prefix_length_next 8783193 8 365 2144 0 n8783193_c8_prefix365 n8783193_c8_row365

theorem n8783193_c8_row366 : (rowSolutions 8783193 8 366).length=0 := by decide +kernel
theorem n8783193_c8_prefix367 : (solutionPrefix 8783193 8 367).length=2144 :=
  prefix_length_next 8783193 8 366 2144 0 n8783193_c8_prefix366 n8783193_c8_row366

theorem n8783193_c8_row367 : (rowSolutions 8783193 8 367).length=0 := by decide +kernel
theorem n8783193_c8_prefix368 : (solutionPrefix 8783193 8 368).length=2144 :=
  prefix_length_next 8783193 8 367 2144 0 n8783193_c8_prefix367 n8783193_c8_row367

theorem n8783193_c8_row368 : (rowSolutions 8783193 8 368).length=8 := by decide +kernel
theorem n8783193_c8_prefix369 : (solutionPrefix 8783193 8 369).length=2152 :=
  prefix_length_next 8783193 8 368 2144 8 n8783193_c8_prefix368 n8783193_c8_row368

theorem n8783193_c8_row369 : (rowSolutions 8783193 8 369).length=0 := by decide +kernel
theorem n8783193_c8_prefix370 : (solutionPrefix 8783193 8 370).length=2152 :=
  prefix_length_next 8783193 8 369 2152 0 n8783193_c8_prefix369 n8783193_c8_row369

theorem n8783193_c8_row370 : (rowSolutions 8783193 8 370).length=8 := by decide +kernel
theorem n8783193_c8_prefix371 : (solutionPrefix 8783193 8 371).length=2160 :=
  prefix_length_next 8783193 8 370 2152 8 n8783193_c8_prefix370 n8783193_c8_row370

theorem n8783193_c8_row371 : (rowSolutions 8783193 8 371).length=0 := by decide +kernel
theorem n8783193_c8_prefix372 : (solutionPrefix 8783193 8 372).length=2160 :=
  prefix_length_next 8783193 8 371 2160 0 n8783193_c8_prefix371 n8783193_c8_row371

theorem n8783193_c8_row372 : (rowSolutions 8783193 8 372).length=0 := by decide +kernel
theorem n8783193_c8_prefix373 : (solutionPrefix 8783193 8 373).length=2160 :=
  prefix_length_next 8783193 8 372 2160 0 n8783193_c8_prefix372 n8783193_c8_row372

theorem n8783193_c8_row373 : (rowSolutions 8783193 8 373).length=8 := by decide +kernel
theorem n8783193_c8_prefix374 : (solutionPrefix 8783193 8 374).length=2168 :=
  prefix_length_next 8783193 8 373 2160 8 n8783193_c8_prefix373 n8783193_c8_row373

theorem n8783193_c8_row374 : (rowSolutions 8783193 8 374).length=0 := by decide +kernel
theorem n8783193_c8_prefix375 : (solutionPrefix 8783193 8 375).length=2168 :=
  prefix_length_next 8783193 8 374 2168 0 n8783193_c8_prefix374 n8783193_c8_row374

theorem n8783193_c8_row375 : (rowSolutions 8783193 8 375).length=0 := by decide +kernel
theorem n8783193_c8_prefix376 : (solutionPrefix 8783193 8 376).length=2168 :=
  prefix_length_next 8783193 8 375 2168 0 n8783193_c8_prefix375 n8783193_c8_row375

theorem n8783193_c8_row376 : (rowSolutions 8783193 8 376).length=0 := by decide +kernel
theorem n8783193_c8_prefix377 : (solutionPrefix 8783193 8 377).length=2168 :=
  prefix_length_next 8783193 8 376 2168 0 n8783193_c8_prefix376 n8783193_c8_row376

theorem n8783193_c8_row377 : (rowSolutions 8783193 8 377).length=0 := by decide +kernel
theorem n8783193_c8_prefix378 : (solutionPrefix 8783193 8 378).length=2168 :=
  prefix_length_next 8783193 8 377 2168 0 n8783193_c8_prefix377 n8783193_c8_row377

theorem n8783193_c8_row378 : (rowSolutions 8783193 8 378).length=32 := by decide +kernel
theorem n8783193_c8_prefix379 : (solutionPrefix 8783193 8 379).length=2200 :=
  prefix_length_next 8783193 8 378 2168 32 n8783193_c8_prefix378 n8783193_c8_row378

theorem n8783193_c8_row379 : (rowSolutions 8783193 8 379).length=0 := by decide +kernel
theorem n8783193_c8_prefix380 : (solutionPrefix 8783193 8 380).length=2200 :=
  prefix_length_next 8783193 8 379 2200 0 n8783193_c8_prefix379 n8783193_c8_row379

theorem n8783193_c8_row380 : (rowSolutions 8783193 8 380).length=0 := by decide +kernel
theorem n8783193_c8_prefix381 : (solutionPrefix 8783193 8 381).length=2200 :=
  prefix_length_next 8783193 8 380 2200 0 n8783193_c8_prefix380 n8783193_c8_row380

theorem n8783193_c8_row381 : (rowSolutions 8783193 8 381).length=0 := by decide +kernel
theorem n8783193_c8_prefix382 : (solutionPrefix 8783193 8 382).length=2200 :=
  prefix_length_next 8783193 8 381 2200 0 n8783193_c8_prefix381 n8783193_c8_row381

theorem n8783193_c8_row382 : (rowSolutions 8783193 8 382).length=0 := by decide +kernel
theorem n8783193_c8_prefix383 : (solutionPrefix 8783193 8 383).length=2200 :=
  prefix_length_next 8783193 8 382 2200 0 n8783193_c8_prefix382 n8783193_c8_row382

theorem n8783193_c8_row383 : (rowSolutions 8783193 8 383).length=8 := by decide +kernel
theorem n8783193_c8_prefix384 : (solutionPrefix 8783193 8 384).length=2208 :=
  prefix_length_next 8783193 8 383 2200 8 n8783193_c8_prefix383 n8783193_c8_row383

theorem n8783193_c8_row384 : (rowSolutions 8783193 8 384).length=0 := by decide +kernel
theorem n8783193_c8_prefix385 : (solutionPrefix 8783193 8 385).length=2208 :=
  prefix_length_next 8783193 8 384 2208 0 n8783193_c8_prefix384 n8783193_c8_row384

theorem n8783193_c8_row385 : (rowSolutions 8783193 8 385).length=8 := by decide +kernel
theorem n8783193_c8_prefix386 : (solutionPrefix 8783193 8 386).length=2216 :=
  prefix_length_next 8783193 8 385 2208 8 n8783193_c8_prefix385 n8783193_c8_row385

theorem n8783193_c8_row386 : (rowSolutions 8783193 8 386).length=8 := by decide +kernel
theorem n8783193_c8_prefix387 : (solutionPrefix 8783193 8 387).length=2224 :=
  prefix_length_next 8783193 8 386 2216 8 n8783193_c8_prefix386 n8783193_c8_row386

theorem n8783193_c8_row387 : (rowSolutions 8783193 8 387).length=32 := by decide +kernel
theorem n8783193_c8_prefix388 : (solutionPrefix 8783193 8 388).length=2256 :=
  prefix_length_next 8783193 8 387 2224 32 n8783193_c8_prefix387 n8783193_c8_row387

theorem n8783193_c8_row388 : (rowSolutions 8783193 8 388).length=0 := by decide +kernel
theorem n8783193_c8_prefix389 : (solutionPrefix 8783193 8 389).length=2256 :=
  prefix_length_next 8783193 8 388 2256 0 n8783193_c8_prefix388 n8783193_c8_row388

theorem n8783193_c8_row389 : (rowSolutions 8783193 8 389).length=0 := by decide +kernel
theorem n8783193_c8_prefix390 : (solutionPrefix 8783193 8 390).length=2256 :=
  prefix_length_next 8783193 8 389 2256 0 n8783193_c8_prefix389 n8783193_c8_row389

theorem n8783193_c8_row390 : (rowSolutions 8783193 8 390).length=0 := by decide +kernel
theorem n8783193_c8_prefix391 : (solutionPrefix 8783193 8 391).length=2256 :=
  prefix_length_next 8783193 8 390 2256 0 n8783193_c8_prefix390 n8783193_c8_row390

theorem n8783193_c8_row391 : (rowSolutions 8783193 8 391).length=0 := by decide +kernel
theorem n8783193_c8_prefix392 : (solutionPrefix 8783193 8 392).length=2256 :=
  prefix_length_next 8783193 8 391 2256 0 n8783193_c8_prefix391 n8783193_c8_row391

theorem n8783193_c8_row392 : (rowSolutions 8783193 8 392).length=16 := by decide +kernel
theorem n8783193_c8_prefix393 : (solutionPrefix 8783193 8 393).length=2272 :=
  prefix_length_next 8783193 8 392 2256 16 n8783193_c8_prefix392 n8783193_c8_row392

theorem n8783193_c8_row393 : (rowSolutions 8783193 8 393).length=0 := by decide +kernel
theorem n8783193_c8_prefix394 : (solutionPrefix 8783193 8 394).length=2272 :=
  prefix_length_next 8783193 8 393 2272 0 n8783193_c8_prefix393 n8783193_c8_row393

theorem n8783193_c8_row394 : (rowSolutions 8783193 8 394).length=0 := by decide +kernel
theorem n8783193_c8_prefix395 : (solutionPrefix 8783193 8 395).length=2272 :=
  prefix_length_next 8783193 8 394 2272 0 n8783193_c8_prefix394 n8783193_c8_row394

theorem n8783193_c8_row395 : (rowSolutions 8783193 8 395).length=0 := by decide +kernel
theorem n8783193_c8_prefix396 : (solutionPrefix 8783193 8 396).length=2272 :=
  prefix_length_next 8783193 8 395 2272 0 n8783193_c8_prefix395 n8783193_c8_row395

theorem n8783193_c8_row396 : (rowSolutions 8783193 8 396).length=0 := by decide +kernel
theorem n8783193_c8_prefix397 : (solutionPrefix 8783193 8 397).length=2272 :=
  prefix_length_next 8783193 8 396 2272 0 n8783193_c8_prefix396 n8783193_c8_row396

theorem n8783193_c8_row397 : (rowSolutions 8783193 8 397).length=8 := by decide +kernel
theorem n8783193_c8_prefix398 : (solutionPrefix 8783193 8 398).length=2280 :=
  prefix_length_next 8783193 8 397 2272 8 n8783193_c8_prefix397 n8783193_c8_row397

theorem n8783193_c8_row398 : (rowSolutions 8783193 8 398).length=16 := by decide +kernel
theorem n8783193_c8_prefix399 : (solutionPrefix 8783193 8 399).length=2296 :=
  prefix_length_next 8783193 8 398 2280 16 n8783193_c8_prefix398 n8783193_c8_row398

theorem n8783193_c8_row399 : (rowSolutions 8783193 8 399).length=0 := by decide +kernel
theorem n8783193_c8_prefix400 : (solutionPrefix 8783193 8 400).length=2296 :=
  prefix_length_next 8783193 8 399 2296 0 n8783193_c8_prefix399 n8783193_c8_row399

theorem n8783193_c8_row400 : (rowSolutions 8783193 8 400).length=0 := by decide +kernel
theorem n8783193_c8_prefix401 : (solutionPrefix 8783193 8 401).length=2296 :=
  prefix_length_next 8783193 8 400 2296 0 n8783193_c8_prefix400 n8783193_c8_row400

theorem n8783193_c8_row401 : (rowSolutions 8783193 8 401).length=0 := by decide +kernel
theorem n8783193_c8_prefix402 : (solutionPrefix 8783193 8 402).length=2296 :=
  prefix_length_next 8783193 8 401 2296 0 n8783193_c8_prefix401 n8783193_c8_row401

theorem n8783193_c8_row402 : (rowSolutions 8783193 8 402).length=0 := by decide +kernel
theorem n8783193_c8_prefix403 : (solutionPrefix 8783193 8 403).length=2296 :=
  prefix_length_next 8783193 8 402 2296 0 n8783193_c8_prefix402 n8783193_c8_row402

theorem n8783193_c8_row403 : (rowSolutions 8783193 8 403).length=16 := by decide +kernel
theorem n8783193_c8_prefix404 : (solutionPrefix 8783193 8 404).length=2312 :=
  prefix_length_next 8783193 8 403 2296 16 n8783193_c8_prefix403 n8783193_c8_row403

theorem n8783193_c8_row404 : (rowSolutions 8783193 8 404).length=0 := by decide +kernel
theorem n8783193_c8_prefix405 : (solutionPrefix 8783193 8 405).length=2312 :=
  prefix_length_next 8783193 8 404 2312 0 n8783193_c8_prefix404 n8783193_c8_row404

theorem n8783193_c8_row405 : (rowSolutions 8783193 8 405).length=32 := by decide +kernel
theorem n8783193_c8_prefix406 : (solutionPrefix 8783193 8 406).length=2344 :=
  prefix_length_next 8783193 8 405 2312 32 n8783193_c8_prefix405 n8783193_c8_row405

theorem n8783193_c8_row406 : (rowSolutions 8783193 8 406).length=0 := by decide +kernel
theorem n8783193_c8_prefix407 : (solutionPrefix 8783193 8 407).length=2344 :=
  prefix_length_next 8783193 8 406 2344 0 n8783193_c8_prefix406 n8783193_c8_row406

theorem n8783193_c8_row407 : (rowSolutions 8783193 8 407).length=0 := by decide +kernel
theorem n8783193_c8_prefix408 : (solutionPrefix 8783193 8 408).length=2344 :=
  prefix_length_next 8783193 8 407 2344 0 n8783193_c8_prefix407 n8783193_c8_row407

theorem n8783193_c8_row408 : (rowSolutions 8783193 8 408).length=16 := by decide +kernel
theorem n8783193_c8_prefix409 : (solutionPrefix 8783193 8 409).length=2360 :=
  prefix_length_next 8783193 8 408 2344 16 n8783193_c8_prefix408 n8783193_c8_row408

theorem n8783193_c8_row409 : (rowSolutions 8783193 8 409).length=0 := by decide +kernel
theorem n8783193_c8_prefix410 : (solutionPrefix 8783193 8 410).length=2360 :=
  prefix_length_next 8783193 8 409 2360 0 n8783193_c8_prefix409 n8783193_c8_row409

theorem n8783193_c8_row410 : (rowSolutions 8783193 8 410).length=16 := by decide +kernel
theorem n8783193_c8_prefix411 : (solutionPrefix 8783193 8 411).length=2376 :=
  prefix_length_next 8783193 8 410 2360 16 n8783193_c8_prefix410 n8783193_c8_row410

theorem n8783193_c8_row411 : (rowSolutions 8783193 8 411).length=0 := by decide +kernel
theorem n8783193_c8_prefix412 : (solutionPrefix 8783193 8 412).length=2376 :=
  prefix_length_next 8783193 8 411 2376 0 n8783193_c8_prefix411 n8783193_c8_row411

theorem n8783193_c8_row412 : (rowSolutions 8783193 8 412).length=16 := by decide +kernel
theorem n8783193_c8_prefix413 : (solutionPrefix 8783193 8 413).length=2392 :=
  prefix_length_next 8783193 8 412 2376 16 n8783193_c8_prefix412 n8783193_c8_row412

theorem n8783193_c8_row413 : (rowSolutions 8783193 8 413).length=0 := by decide +kernel
theorem n8783193_c8_prefix414 : (solutionPrefix 8783193 8 414).length=2392 :=
  prefix_length_next 8783193 8 413 2392 0 n8783193_c8_prefix413 n8783193_c8_row413

theorem n8783193_c8_row414 : (rowSolutions 8783193 8 414).length=0 := by decide +kernel
theorem n8783193_c8_prefix415 : (solutionPrefix 8783193 8 415).length=2392 :=
  prefix_length_next 8783193 8 414 2392 0 n8783193_c8_prefix414 n8783193_c8_row414

theorem n8783193_c8_row415 : (rowSolutions 8783193 8 415).length=0 := by decide +kernel
theorem n8783193_c8_prefix416 : (solutionPrefix 8783193 8 416).length=2392 :=
  prefix_length_next 8783193 8 415 2392 0 n8783193_c8_prefix415 n8783193_c8_row415

theorem n8783193_c8_row416 : (rowSolutions 8783193 8 416).length=0 := by decide +kernel
theorem n8783193_c8_prefix417 : (solutionPrefix 8783193 8 417).length=2392 :=
  prefix_length_next 8783193 8 416 2392 0 n8783193_c8_prefix416 n8783193_c8_row416

theorem n8783193_c8_row417 : (rowSolutions 8783193 8 417).length=0 := by decide +kernel
theorem n8783193_c8_prefix418 : (solutionPrefix 8783193 8 418).length=2392 :=
  prefix_length_next 8783193 8 417 2392 0 n8783193_c8_prefix417 n8783193_c8_row417

theorem n8783193_c8_row418 : (rowSolutions 8783193 8 418).length=0 := by decide +kernel
theorem n8783193_c8_prefix419 : (solutionPrefix 8783193 8 419).length=2392 :=
  prefix_length_next 8783193 8 418 2392 0 n8783193_c8_prefix418 n8783193_c8_row418

theorem n8783193_c8_row419 : (rowSolutions 8783193 8 419).length=0 := by decide +kernel
theorem n8783193_c8_prefix420 : (solutionPrefix 8783193 8 420).length=2392 :=
  prefix_length_next 8783193 8 419 2392 0 n8783193_c8_prefix419 n8783193_c8_row419

theorem n8783193_c8_row420 : (rowSolutions 8783193 8 420).length=32 := by decide +kernel
theorem n8783193_c8_prefix421 : (solutionPrefix 8783193 8 421).length=2424 :=
  prefix_length_next 8783193 8 420 2392 32 n8783193_c8_prefix420 n8783193_c8_row420

theorem n8783193_c8_row421 : (rowSolutions 8783193 8 421).length=0 := by decide +kernel
theorem n8783193_c8_prefix422 : (solutionPrefix 8783193 8 422).length=2424 :=
  prefix_length_next 8783193 8 421 2424 0 n8783193_c8_prefix421 n8783193_c8_row421

theorem n8783193_c8_row422 : (rowSolutions 8783193 8 422).length=0 := by decide +kernel
theorem n8783193_c8_prefix423 : (solutionPrefix 8783193 8 423).length=2424 :=
  prefix_length_next 8783193 8 422 2424 0 n8783193_c8_prefix422 n8783193_c8_row422

theorem n8783193_c8_row423 : (rowSolutions 8783193 8 423).length=0 := by decide +kernel
theorem n8783193_c8_prefix424 : (solutionPrefix 8783193 8 424).length=2424 :=
  prefix_length_next 8783193 8 423 2424 0 n8783193_c8_prefix423 n8783193_c8_row423

theorem n8783193_c8_row424 : (rowSolutions 8783193 8 424).length=0 := by decide +kernel
theorem n8783193_c8_prefix425 : (solutionPrefix 8783193 8 425).length=2424 :=
  prefix_length_next 8783193 8 424 2424 0 n8783193_c8_prefix424 n8783193_c8_row424

theorem n8783193_c8_row425 : (rowSolutions 8783193 8 425).length=16 := by decide +kernel
theorem n8783193_c8_prefix426 : (solutionPrefix 8783193 8 426).length=2440 :=
  prefix_length_next 8783193 8 425 2424 16 n8783193_c8_prefix425 n8783193_c8_row425

theorem n8783193_c8_row426 : (rowSolutions 8783193 8 426).length=0 := by decide +kernel
theorem n8783193_c8_prefix427 : (solutionPrefix 8783193 8 427).length=2440 :=
  prefix_length_next 8783193 8 426 2440 0 n8783193_c8_prefix426 n8783193_c8_row426

theorem n8783193_c8_row427 : (rowSolutions 8783193 8 427).length=8 := by decide +kernel
theorem n8783193_c8_prefix428 : (solutionPrefix 8783193 8 428).length=2448 :=
  prefix_length_next 8783193 8 427 2440 8 n8783193_c8_prefix427 n8783193_c8_row427

theorem n8783193_c8_row428 : (rowSolutions 8783193 8 428).length=16 := by decide +kernel
theorem n8783193_c8_prefix429 : (solutionPrefix 8783193 8 429).length=2464 :=
  prefix_length_next 8783193 8 428 2448 16 n8783193_c8_prefix428 n8783193_c8_row428

theorem n8783193_c8_row429 : (rowSolutions 8783193 8 429).length=0 := by decide +kernel
theorem n8783193_c8_prefix430 : (solutionPrefix 8783193 8 430).length=2464 :=
  prefix_length_next 8783193 8 429 2464 0 n8783193_c8_prefix429 n8783193_c8_row429

theorem n8783193_c8_row430 : (rowSolutions 8783193 8 430).length=8 := by decide +kernel
theorem n8783193_c8_prefix431 : (solutionPrefix 8783193 8 431).length=2472 :=
  prefix_length_next 8783193 8 430 2464 8 n8783193_c8_prefix430 n8783193_c8_row430

theorem n8783193_c8_row431 : (rowSolutions 8783193 8 431).length=0 := by decide +kernel
theorem n8783193_c8_prefix432 : (solutionPrefix 8783193 8 432).length=2472 :=
  prefix_length_next 8783193 8 431 2472 0 n8783193_c8_prefix431 n8783193_c8_row431

theorem n8783193_c8_row432 : (rowSolutions 8783193 8 432).length=0 := by decide +kernel
theorem n8783193_c8_prefix433 : (solutionPrefix 8783193 8 433).length=2472 :=
  prefix_length_next 8783193 8 432 2472 0 n8783193_c8_prefix432 n8783193_c8_row432

theorem n8783193_c8_row433 : (rowSolutions 8783193 8 433).length=0 := by decide +kernel
theorem n8783193_c8_prefix434 : (solutionPrefix 8783193 8 434).length=2472 :=
  prefix_length_next 8783193 8 433 2472 0 n8783193_c8_prefix433 n8783193_c8_row433

theorem n8783193_c8_row434 : (rowSolutions 8783193 8 434).length=0 := by decide +kernel
theorem n8783193_c8_prefix435 : (solutionPrefix 8783193 8 435).length=2472 :=
  prefix_length_next 8783193 8 434 2472 0 n8783193_c8_prefix434 n8783193_c8_row434

theorem n8783193_c8_row435 : (rowSolutions 8783193 8 435).length=16 := by decide +kernel
theorem n8783193_c8_prefix436 : (solutionPrefix 8783193 8 436).length=2488 :=
  prefix_length_next 8783193 8 435 2472 16 n8783193_c8_prefix435 n8783193_c8_row435

theorem n8783193_c8_row436 : (rowSolutions 8783193 8 436).length=8 := by decide +kernel
theorem n8783193_c8_prefix437 : (solutionPrefix 8783193 8 437).length=2496 :=
  prefix_length_next 8783193 8 436 2488 8 n8783193_c8_prefix436 n8783193_c8_row436

theorem n8783193_c8_row437 : (rowSolutions 8783193 8 437).length=0 := by decide +kernel
theorem n8783193_c8_prefix438 : (solutionPrefix 8783193 8 438).length=2496 :=
  prefix_length_next 8783193 8 437 2496 0 n8783193_c8_prefix437 n8783193_c8_row437

theorem n8783193_c8_row438 : (rowSolutions 8783193 8 438).length=16 := by decide +kernel
theorem n8783193_c8_prefix439 : (solutionPrefix 8783193 8 439).length=2512 :=
  prefix_length_next 8783193 8 438 2496 16 n8783193_c8_prefix438 n8783193_c8_row438

theorem n8783193_c8_row439 : (rowSolutions 8783193 8 439).length=8 := by decide +kernel
theorem n8783193_c8_prefix440 : (solutionPrefix 8783193 8 440).length=2520 :=
  prefix_length_next 8783193 8 439 2512 8 n8783193_c8_prefix439 n8783193_c8_row439

theorem n8783193_c8_row440 : (rowSolutions 8783193 8 440).length=16 := by decide +kernel
theorem n8783193_c8_prefix441 : (solutionPrefix 8783193 8 441).length=2536 :=
  prefix_length_next 8783193 8 440 2520 16 n8783193_c8_prefix440 n8783193_c8_row440

theorem n8783193_c8_row441 : (rowSolutions 8783193 8 441).length=0 := by decide +kernel
theorem n8783193_c8_prefix442 : (solutionPrefix 8783193 8 442).length=2536 :=
  prefix_length_next 8783193 8 441 2536 0 n8783193_c8_prefix441 n8783193_c8_row441

theorem n8783193_c8_row442 : (rowSolutions 8783193 8 442).length=0 := by decide +kernel
theorem n8783193_c8_prefix443 : (solutionPrefix 8783193 8 443).length=2536 :=
  prefix_length_next 8783193 8 442 2536 0 n8783193_c8_prefix442 n8783193_c8_row442

theorem n8783193_c8_row443 : (rowSolutions 8783193 8 443).length=8 := by decide +kernel
theorem n8783193_c8_prefix444 : (solutionPrefix 8783193 8 444).length=2544 :=
  prefix_length_next 8783193 8 443 2536 8 n8783193_c8_prefix443 n8783193_c8_row443

theorem n8783193_c8_row444 : (rowSolutions 8783193 8 444).length=0 := by decide +kernel
theorem n8783193_c8_prefix445 : (solutionPrefix 8783193 8 445).length=2544 :=
  prefix_length_next 8783193 8 444 2544 0 n8783193_c8_prefix444 n8783193_c8_row444

theorem n8783193_c8_row445 : (rowSolutions 8783193 8 445).length=0 := by decide +kernel
theorem n8783193_c8_prefix446 : (solutionPrefix 8783193 8 446).length=2544 :=
  prefix_length_next 8783193 8 445 2544 0 n8783193_c8_prefix445 n8783193_c8_row445

theorem n8783193_c8_row446 : (rowSolutions 8783193 8 446).length=0 := by decide +kernel
theorem n8783193_c8_prefix447 : (solutionPrefix 8783193 8 447).length=2544 :=
  prefix_length_next 8783193 8 446 2544 0 n8783193_c8_prefix446 n8783193_c8_row446

theorem n8783193_c8_row447 : (rowSolutions 8783193 8 447).length=0 := by decide +kernel
theorem n8783193_c8_prefix448 : (solutionPrefix 8783193 8 448).length=2544 :=
  prefix_length_next 8783193 8 447 2544 0 n8783193_c8_prefix447 n8783193_c8_row447

theorem n8783193_c8_row448 : (rowSolutions 8783193 8 448).length=16 := by decide +kernel
theorem n8783193_c8_prefix449 : (solutionPrefix 8783193 8 449).length=2560 :=
  prefix_length_next 8783193 8 448 2544 16 n8783193_c8_prefix448 n8783193_c8_row448

theorem n8783193_c8_row449 : (rowSolutions 8783193 8 449).length=0 := by decide +kernel
theorem n8783193_c8_prefix450 : (solutionPrefix 8783193 8 450).length=2560 :=
  prefix_length_next 8783193 8 449 2560 0 n8783193_c8_prefix449 n8783193_c8_row449

theorem n8783193_c8_row450 : (rowSolutions 8783193 8 450).length=0 := by decide +kernel
theorem n8783193_c8_prefix451 : (solutionPrefix 8783193 8 451).length=2560 :=
  prefix_length_next 8783193 8 450 2560 0 n8783193_c8_prefix450 n8783193_c8_row450

theorem n8783193_c8_row451 : (rowSolutions 8783193 8 451).length=0 := by decide +kernel
theorem n8783193_c8_prefix452 : (solutionPrefix 8783193 8 452).length=2560 :=
  prefix_length_next 8783193 8 451 2560 0 n8783193_c8_prefix451 n8783193_c8_row451

theorem n8783193_c8_row452 : (rowSolutions 8783193 8 452).length=0 := by decide +kernel
theorem n8783193_c8_prefix453 : (solutionPrefix 8783193 8 453).length=2560 :=
  prefix_length_next 8783193 8 452 2560 0 n8783193_c8_prefix452 n8783193_c8_row452

theorem n8783193_c8_row453 : (rowSolutions 8783193 8 453).length=0 := by decide +kernel
theorem n8783193_c8_prefix454 : (solutionPrefix 8783193 8 454).length=2560 :=
  prefix_length_next 8783193 8 453 2560 0 n8783193_c8_prefix453 n8783193_c8_row453

theorem n8783193_c8_row454 : (rowSolutions 8783193 8 454).length=0 := by decide +kernel
theorem n8783193_c8_prefix455 : (solutionPrefix 8783193 8 455).length=2560 :=
  prefix_length_next 8783193 8 454 2560 0 n8783193_c8_prefix454 n8783193_c8_row454

theorem n8783193_c8_row455 : (rowSolutions 8783193 8 455).length=0 := by decide +kernel
theorem n8783193_c8_prefix456 : (solutionPrefix 8783193 8 456).length=2560 :=
  prefix_length_next 8783193 8 455 2560 0 n8783193_c8_prefix455 n8783193_c8_row455

theorem n8783193_c8_row456 : (rowSolutions 8783193 8 456).length=0 := by decide +kernel
theorem n8783193_c8_prefix457 : (solutionPrefix 8783193 8 457).length=2560 :=
  prefix_length_next 8783193 8 456 2560 0 n8783193_c8_prefix456 n8783193_c8_row456

theorem n8783193_c8_row457 : (rowSolutions 8783193 8 457).length=0 := by decide +kernel
theorem n8783193_c8_prefix458 : (solutionPrefix 8783193 8 458).length=2560 :=
  prefix_length_next 8783193 8 457 2560 0 n8783193_c8_prefix457 n8783193_c8_row457

theorem n8783193_c8_row458 : (rowSolutions 8783193 8 458).length=8 := by decide +kernel
theorem n8783193_c8_prefix459 : (solutionPrefix 8783193 8 459).length=2568 :=
  prefix_length_next 8783193 8 458 2560 8 n8783193_c8_prefix458 n8783193_c8_row458

theorem n8783193_c8_row459 : (rowSolutions 8783193 8 459).length=0 := by decide +kernel
theorem n8783193_c8_prefix460 : (solutionPrefix 8783193 8 460).length=2568 :=
  prefix_length_next 8783193 8 459 2568 0 n8783193_c8_prefix459 n8783193_c8_row459

theorem n8783193_c8_row460 : (rowSolutions 8783193 8 460).length=0 := by decide +kernel
theorem n8783193_c8_prefix461 : (solutionPrefix 8783193 8 461).length=2568 :=
  prefix_length_next 8783193 8 460 2568 0 n8783193_c8_prefix460 n8783193_c8_row460

theorem n8783193_c8_row461 : (rowSolutions 8783193 8 461).length=0 := by decide +kernel
theorem n8783193_c8_prefix462 : (solutionPrefix 8783193 8 462).length=2568 :=
  prefix_length_next 8783193 8 461 2568 0 n8783193_c8_prefix461 n8783193_c8_row461

theorem n8783193_c8_row462 : (rowSolutions 8783193 8 462).length=16 := by decide +kernel
theorem n8783193_c8_prefix463 : (solutionPrefix 8783193 8 463).length=2584 :=
  prefix_length_next 8783193 8 462 2568 16 n8783193_c8_prefix462 n8783193_c8_row462

theorem n8783193_c8_row463 : (rowSolutions 8783193 8 463).length=16 := by decide +kernel
theorem n8783193_c8_prefix464 : (solutionPrefix 8783193 8 464).length=2600 :=
  prefix_length_next 8783193 8 463 2584 16 n8783193_c8_prefix463 n8783193_c8_row463

theorem n8783193_c8_row464 : (rowSolutions 8783193 8 464).length=16 := by decide +kernel
theorem n8783193_c8_prefix465 : (solutionPrefix 8783193 8 465).length=2616 :=
  prefix_length_next 8783193 8 464 2600 16 n8783193_c8_prefix464 n8783193_c8_row464

theorem n8783193_c8_row465 : (rowSolutions 8783193 8 465).length=32 := by decide +kernel
theorem n8783193_c8_prefix466 : (solutionPrefix 8783193 8 466).length=2648 :=
  prefix_length_next 8783193 8 465 2616 32 n8783193_c8_prefix465 n8783193_c8_row465

theorem n8783193_c8_row466 : (rowSolutions 8783193 8 466).length=0 := by decide +kernel
theorem n8783193_c8_prefix467 : (solutionPrefix 8783193 8 467).length=2648 :=
  prefix_length_next 8783193 8 466 2648 0 n8783193_c8_prefix466 n8783193_c8_row466

theorem n8783193_c8_row467 : (rowSolutions 8783193 8 467).length=16 := by decide +kernel
theorem n8783193_c8_prefix468 : (solutionPrefix 8783193 8 468).length=2664 :=
  prefix_length_next 8783193 8 467 2648 16 n8783193_c8_prefix467 n8783193_c8_row467

theorem n8783193_c8_row468 : (rowSolutions 8783193 8 468).length=16 := by decide +kernel
theorem n8783193_c8_prefix469 : (solutionPrefix 8783193 8 469).length=2680 :=
  prefix_length_next 8783193 8 468 2664 16 n8783193_c8_prefix468 n8783193_c8_row468

theorem n8783193_c8_row469 : (rowSolutions 8783193 8 469).length=0 := by decide +kernel
theorem n8783193_c8_prefix470 : (solutionPrefix 8783193 8 470).length=2680 :=
  prefix_length_next 8783193 8 469 2680 0 n8783193_c8_prefix469 n8783193_c8_row469

theorem n8783193_c8_row470 : (rowSolutions 8783193 8 470).length=16 := by decide +kernel
theorem n8783193_c8_prefix471 : (solutionPrefix 8783193 8 471).length=2696 :=
  prefix_length_next 8783193 8 470 2680 16 n8783193_c8_prefix470 n8783193_c8_row470

theorem n8783193_c8_row471 : (rowSolutions 8783193 8 471).length=0 := by decide +kernel
theorem n8783193_c8_prefix472 : (solutionPrefix 8783193 8 472).length=2696 :=
  prefix_length_next 8783193 8 471 2696 0 n8783193_c8_prefix471 n8783193_c8_row471

theorem n8783193_c8_row472 : (rowSolutions 8783193 8 472).length=0 := by decide +kernel
theorem n8783193_c8_prefix473 : (solutionPrefix 8783193 8 473).length=2696 :=
  prefix_length_next 8783193 8 472 2696 0 n8783193_c8_prefix472 n8783193_c8_row472

theorem n8783193_c8_row473 : (rowSolutions 8783193 8 473).length=0 := by decide +kernel
theorem n8783193_c8_prefix474 : (solutionPrefix 8783193 8 474).length=2696 :=
  prefix_length_next 8783193 8 473 2696 0 n8783193_c8_prefix473 n8783193_c8_row473

theorem n8783193_c8_row474 : (rowSolutions 8783193 8 474).length=0 := by decide +kernel
theorem n8783193_c8_prefix475 : (solutionPrefix 8783193 8 475).length=2696 :=
  prefix_length_next 8783193 8 474 2696 0 n8783193_c8_prefix474 n8783193_c8_row474

theorem n8783193_c8_row475 : (rowSolutions 8783193 8 475).length=0 := by decide +kernel
theorem n8783193_c8_prefix476 : (solutionPrefix 8783193 8 476).length=2696 :=
  prefix_length_next 8783193 8 475 2696 0 n8783193_c8_prefix475 n8783193_c8_row475

theorem n8783193_c8_row476 : (rowSolutions 8783193 8 476).length=0 := by decide +kernel
theorem n8783193_c8_prefix477 : (solutionPrefix 8783193 8 477).length=2696 :=
  prefix_length_next 8783193 8 476 2696 0 n8783193_c8_prefix476 n8783193_c8_row476

theorem n8783193_c8_row477 : (rowSolutions 8783193 8 477).length=16 := by decide +kernel
theorem n8783193_c8_prefix478 : (solutionPrefix 8783193 8 478).length=2712 :=
  prefix_length_next 8783193 8 477 2696 16 n8783193_c8_prefix477 n8783193_c8_row477

theorem n8783193_c8_row478 : (rowSolutions 8783193 8 478).length=16 := by decide +kernel
theorem n8783193_c8_prefix479 : (solutionPrefix 8783193 8 479).length=2728 :=
  prefix_length_next 8783193 8 478 2712 16 n8783193_c8_prefix478 n8783193_c8_row478

theorem n8783193_c8_row479 : (rowSolutions 8783193 8 479).length=0 := by decide +kernel
theorem n8783193_c8_prefix480 : (solutionPrefix 8783193 8 480).length=2728 :=
  prefix_length_next 8783193 8 479 2728 0 n8783193_c8_prefix479 n8783193_c8_row479

theorem n8783193_c8_row480 : (rowSolutions 8783193 8 480).length=32 := by decide +kernel
theorem n8783193_c8_prefix481 : (solutionPrefix 8783193 8 481).length=2760 :=
  prefix_length_next 8783193 8 480 2728 32 n8783193_c8_prefix480 n8783193_c8_row480

theorem n8783193_c8_row481 : (rowSolutions 8783193 8 481).length=0 := by decide +kernel
theorem n8783193_c8_prefix482 : (solutionPrefix 8783193 8 482).length=2760 :=
  prefix_length_next 8783193 8 481 2760 0 n8783193_c8_prefix481 n8783193_c8_row481

theorem n8783193_c8_row482 : (rowSolutions 8783193 8 482).length=16 := by decide +kernel
theorem n8783193_c8_prefix483 : (solutionPrefix 8783193 8 483).length=2776 :=
  prefix_length_next 8783193 8 482 2760 16 n8783193_c8_prefix482 n8783193_c8_row482

theorem n8783193_c8_row483 : (rowSolutions 8783193 8 483).length=16 := by decide +kernel
theorem n8783193_c8_prefix484 : (solutionPrefix 8783193 8 484).length=2792 :=
  prefix_length_next 8783193 8 483 2776 16 n8783193_c8_prefix483 n8783193_c8_row483

theorem n8783193_c8_row484 : (rowSolutions 8783193 8 484).length=0 := by decide +kernel
theorem n8783193_c8_prefix485 : (solutionPrefix 8783193 8 485).length=2792 :=
  prefix_length_next 8783193 8 484 2792 0 n8783193_c8_prefix484 n8783193_c8_row484

theorem n8783193_c8_row485 : (rowSolutions 8783193 8 485).length=16 := by decide +kernel
theorem n8783193_c8_prefix486 : (solutionPrefix 8783193 8 486).length=2808 :=
  prefix_length_next 8783193 8 485 2792 16 n8783193_c8_prefix485 n8783193_c8_row485

theorem n8783193_c8_row486 : (rowSolutions 8783193 8 486).length=0 := by decide +kernel
theorem n8783193_c8_prefix487 : (solutionPrefix 8783193 8 487).length=2808 :=
  prefix_length_next 8783193 8 486 2808 0 n8783193_c8_prefix486 n8783193_c8_row486

theorem n8783193_c8_row487 : (rowSolutions 8783193 8 487).length=16 := by decide +kernel
theorem n8783193_c8_prefix488 : (solutionPrefix 8783193 8 488).length=2824 :=
  prefix_length_next 8783193 8 487 2808 16 n8783193_c8_prefix487 n8783193_c8_row487

theorem n8783193_c8_row488 : (rowSolutions 8783193 8 488).length=0 := by decide +kernel
theorem n8783193_c8_prefix489 : (solutionPrefix 8783193 8 489).length=2824 :=
  prefix_length_next 8783193 8 488 2824 0 n8783193_c8_prefix488 n8783193_c8_row488

theorem n8783193_c8_row489 : (rowSolutions 8783193 8 489).length=0 := by decide +kernel
theorem n8783193_c8_prefix490 : (solutionPrefix 8783193 8 490).length=2824 :=
  prefix_length_next 8783193 8 489 2824 0 n8783193_c8_prefix489 n8783193_c8_row489

theorem n8783193_c8_row490 : (rowSolutions 8783193 8 490).length=8 := by decide +kernel
theorem n8783193_c8_prefix491 : (solutionPrefix 8783193 8 491).length=2832 :=
  prefix_length_next 8783193 8 490 2824 8 n8783193_c8_prefix490 n8783193_c8_row490

theorem n8783193_c8_row491 : (rowSolutions 8783193 8 491).length=0 := by decide +kernel
theorem n8783193_c8_prefix492 : (solutionPrefix 8783193 8 492).length=2832 :=
  prefix_length_next 8783193 8 491 2832 0 n8783193_c8_prefix491 n8783193_c8_row491

theorem n8783193_c8_row492 : (rowSolutions 8783193 8 492).length=32 := by decide +kernel
theorem n8783193_c8_prefix493 : (solutionPrefix 8783193 8 493).length=2864 :=
  prefix_length_next 8783193 8 492 2832 32 n8783193_c8_prefix492 n8783193_c8_row492

theorem n8783193_c8_row493 : (rowSolutions 8783193 8 493).length=8 := by decide +kernel
theorem n8783193_c8_prefix494 : (solutionPrefix 8783193 8 494).length=2872 :=
  prefix_length_next 8783193 8 493 2864 8 n8783193_c8_prefix493 n8783193_c8_row493

theorem n8783193_c8_row494 : (rowSolutions 8783193 8 494).length=0 := by decide +kernel
theorem n8783193_c8_prefix495 : (solutionPrefix 8783193 8 495).length=2872 :=
  prefix_length_next 8783193 8 494 2872 0 n8783193_c8_prefix494 n8783193_c8_row494

theorem n8783193_c8_row495 : (rowSolutions 8783193 8 495).length=0 := by decide +kernel
theorem n8783193_c8_prefix496 : (solutionPrefix 8783193 8 496).length=2872 :=
  prefix_length_next 8783193 8 495 2872 0 n8783193_c8_prefix495 n8783193_c8_row495

theorem n8783193_c8_row496 : (rowSolutions 8783193 8 496).length=0 := by decide +kernel
theorem n8783193_c8_prefix497 : (solutionPrefix 8783193 8 497).length=2872 :=
  prefix_length_next 8783193 8 496 2872 0 n8783193_c8_prefix496 n8783193_c8_row496

theorem n8783193_c8_row497 : (rowSolutions 8783193 8 497).length=8 := by decide +kernel
theorem n8783193_c8_prefix498 : (solutionPrefix 8783193 8 498).length=2880 :=
  prefix_length_next 8783193 8 497 2872 8 n8783193_c8_prefix497 n8783193_c8_row497

theorem n8783193_c8_row498 : (rowSolutions 8783193 8 498).length=0 := by decide +kernel
theorem n8783193_c8_prefix499 : (solutionPrefix 8783193 8 499).length=2880 :=
  prefix_length_next 8783193 8 498 2880 0 n8783193_c8_prefix498 n8783193_c8_row498

theorem n8783193_c8_row499 : (rowSolutions 8783193 8 499).length=0 := by decide +kernel
theorem n8783193_c8_prefix500 : (solutionPrefix 8783193 8 500).length=2880 :=
  prefix_length_next 8783193 8 499 2880 0 n8783193_c8_prefix499 n8783193_c8_row499

theorem n8783193_c8_row500 : (rowSolutions 8783193 8 500).length=8 := by decide +kernel
theorem n8783193_c8_prefix501 : (solutionPrefix 8783193 8 501).length=2888 :=
  prefix_length_next 8783193 8 500 2880 8 n8783193_c8_prefix500 n8783193_c8_row500

theorem n8783193_c8_row501 : (rowSolutions 8783193 8 501).length=0 := by decide +kernel
theorem n8783193_c8_prefix502 : (solutionPrefix 8783193 8 502).length=2888 :=
  prefix_length_next 8783193 8 501 2888 0 n8783193_c8_prefix501 n8783193_c8_row501

theorem n8783193_c8_row502 : (rowSolutions 8783193 8 502).length=8 := by decide +kernel
theorem n8783193_c8_prefix503 : (solutionPrefix 8783193 8 503).length=2896 :=
  prefix_length_next 8783193 8 502 2888 8 n8783193_c8_prefix502 n8783193_c8_row502

theorem n8783193_c8_row503 : (rowSolutions 8783193 8 503).length=16 := by decide +kernel
theorem n8783193_c8_prefix504 : (solutionPrefix 8783193 8 504).length=2912 :=
  prefix_length_next 8783193 8 503 2896 16 n8783193_c8_prefix503 n8783193_c8_row503

theorem n8783193_c8_row504 : (rowSolutions 8783193 8 504).length=0 := by decide +kernel
theorem n8783193_c8_prefix505 : (solutionPrefix 8783193 8 505).length=2912 :=
  prefix_length_next 8783193 8 504 2912 0 n8783193_c8_prefix504 n8783193_c8_row504

theorem n8783193_c8_row505 : (rowSolutions 8783193 8 505).length=0 := by decide +kernel
theorem n8783193_c8_prefix506 : (solutionPrefix 8783193 8 506).length=2912 :=
  prefix_length_next 8783193 8 505 2912 0 n8783193_c8_prefix505 n8783193_c8_row505

theorem n8783193_c8_row506 : (rowSolutions 8783193 8 506).length=0 := by decide +kernel
theorem n8783193_c8_prefix507 : (solutionPrefix 8783193 8 507).length=2912 :=
  prefix_length_next 8783193 8 506 2912 0 n8783193_c8_prefix506 n8783193_c8_row506

theorem n8783193_c8_row507 : (rowSolutions 8783193 8 507).length=32 := by decide +kernel
theorem n8783193_c8_prefix508 : (solutionPrefix 8783193 8 508).length=2944 :=
  prefix_length_next 8783193 8 507 2912 32 n8783193_c8_prefix507 n8783193_c8_row507

theorem n8783193_c8_row508 : (rowSolutions 8783193 8 508).length=0 := by decide +kernel
theorem n8783193_c8_prefix509 : (solutionPrefix 8783193 8 509).length=2944 :=
  prefix_length_next 8783193 8 508 2944 0 n8783193_c8_prefix508 n8783193_c8_row508

theorem n8783193_c8_row509 : (rowSolutions 8783193 8 509).length=0 := by decide +kernel
theorem n8783193_c8_prefix510 : (solutionPrefix 8783193 8 510).length=2944 :=
  prefix_length_next 8783193 8 509 2944 0 n8783193_c8_prefix509 n8783193_c8_row509

theorem n8783193_c8_row510 : (rowSolutions 8783193 8 510).length=0 := by decide +kernel
theorem n8783193_c8_prefix511 : (solutionPrefix 8783193 8 511).length=2944 :=
  prefix_length_next 8783193 8 510 2944 0 n8783193_c8_prefix510 n8783193_c8_row510

theorem n8783193_c8_row511 : (rowSolutions 8783193 8 511).length=0 := by decide +kernel
theorem n8783193_c8_prefix512 : (solutionPrefix 8783193 8 512).length=2944 :=
  prefix_length_next 8783193 8 511 2944 0 n8783193_c8_prefix511 n8783193_c8_row511

#print axioms n8783193_c8_prefix512

theorem n8783193_c8_row512 : (rowSolutions 8783193 8 512).length=8 := by decide +kernel
theorem n8783193_c8_prefix513 : (solutionPrefix 8783193 8 513).length=2952 :=
  prefix_length_next 8783193 8 512 2944 8 n8783193_c8_prefix512 n8783193_c8_row512

theorem n8783193_c8_row513 : (rowSolutions 8783193 8 513).length=0 := by decide +kernel
theorem n8783193_c8_prefix514 : (solutionPrefix 8783193 8 514).length=2952 :=
  prefix_length_next 8783193 8 513 2952 0 n8783193_c8_prefix513 n8783193_c8_row513

theorem n8783193_c8_row514 : (rowSolutions 8783193 8 514).length=0 := by decide +kernel
theorem n8783193_c8_prefix515 : (solutionPrefix 8783193 8 515).length=2952 :=
  prefix_length_next 8783193 8 514 2952 0 n8783193_c8_prefix514 n8783193_c8_row514

theorem n8783193_c8_row515 : (rowSolutions 8783193 8 515).length=16 := by decide +kernel
theorem n8783193_c8_prefix516 : (solutionPrefix 8783193 8 516).length=2968 :=
  prefix_length_next 8783193 8 515 2952 16 n8783193_c8_prefix515 n8783193_c8_row515

theorem n8783193_c8_row516 : (rowSolutions 8783193 8 516).length=0 := by decide +kernel
theorem n8783193_c8_prefix517 : (solutionPrefix 8783193 8 517).length=2968 :=
  prefix_length_next 8783193 8 516 2968 0 n8783193_c8_prefix516 n8783193_c8_row516

theorem n8783193_c8_row517 : (rowSolutions 8783193 8 517).length=0 := by decide +kernel
theorem n8783193_c8_prefix518 : (solutionPrefix 8783193 8 518).length=2968 :=
  prefix_length_next 8783193 8 517 2968 0 n8783193_c8_prefix517 n8783193_c8_row517

theorem n8783193_c8_row518 : (rowSolutions 8783193 8 518).length=0 := by decide +kernel
theorem n8783193_c8_prefix519 : (solutionPrefix 8783193 8 519).length=2968 :=
  prefix_length_next 8783193 8 518 2968 0 n8783193_c8_prefix518 n8783193_c8_row518

theorem n8783193_c8_row519 : (rowSolutions 8783193 8 519).length=0 := by decide +kernel
theorem n8783193_c8_prefix520 : (solutionPrefix 8783193 8 520).length=2968 :=
  prefix_length_next 8783193 8 519 2968 0 n8783193_c8_prefix519 n8783193_c8_row519

theorem n8783193_c8_row520 : (rowSolutions 8783193 8 520).length=16 := by decide +kernel
theorem n8783193_c8_prefix521 : (solutionPrefix 8783193 8 521).length=2984 :=
  prefix_length_next 8783193 8 520 2968 16 n8783193_c8_prefix520 n8783193_c8_row520

theorem n8783193_c8_row521 : (rowSolutions 8783193 8 521).length=0 := by decide +kernel
theorem n8783193_c8_prefix522 : (solutionPrefix 8783193 8 522).length=2984 :=
  prefix_length_next 8783193 8 521 2984 0 n8783193_c8_prefix521 n8783193_c8_row521

theorem n8783193_c8_row522 : (rowSolutions 8783193 8 522).length=16 := by decide +kernel
theorem n8783193_c8_prefix523 : (solutionPrefix 8783193 8 523).length=3000 :=
  prefix_length_next 8783193 8 522 2984 16 n8783193_c8_prefix522 n8783193_c8_row522

theorem n8783193_c8_row523 : (rowSolutions 8783193 8 523).length=16 := by decide +kernel
theorem n8783193_c8_prefix524 : (solutionPrefix 8783193 8 524).length=3016 :=
  prefix_length_next 8783193 8 523 3000 16 n8783193_c8_prefix523 n8783193_c8_row523

#print axioms n8783193_c8_prefix524

end CongruentTunnell135
