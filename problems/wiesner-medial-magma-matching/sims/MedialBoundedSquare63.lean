import MedialMixedCDF63

namespace MedialBoundedSquare63
open MedialMixedCDF63

set_option maxHeartbeats 0
set_option maxRecDepth 100000

def baseS (x d : Rat) (s K : Nat) : Rat :=
  let a := x*x/d
  let w := (Rat.ofInt (s-1))/(Rat.ofInt s)
  let l := 1-x+w*a*x
  a*l*l/(Rat.ofInt K)+2/x

def derivS (x d : Rat) (s K : Nat) : Rat :=
  let a := x*x/d
  let w := (Rat.ofInt (s-1))/(Rat.ofInt s)
  let l := 1-x+w*a*x
  (2*x/d*l*l+2*a*l*(3*w*x*x/d-1))/(Rat.ofInt K)-2/(x*x)

def checkS (d : Rat) (s K k : Nat) : Bool :=
  let x : Rat := (Rat.ofInt (1601+2*(k:Int)))/800
  let J : Rat := (Rat.ofInt (max 0 (jNumer k))) / (1536*1000000000*768)
  decide (baseS x d s K-absRat (derivS x d s K)/800+J>1)

theorem hypotheses_two : (8:Rat)*6/7/(119/25)>1 ∧ (12:Rat)*6/7/(119/25)>1 ∧ (873/400:Rat)^2>119/25 := by decide +kernel

theorem hypotheses_three : (8:Rat)*3/4/(106/25)>1 ∧ (12:Rat)*3/4/(106/25)>1 ∧ (824/400:Rat)^2>106/25 := by decide +kernel

theorem two_0_3 : ((List.range 4).map (fun j => 0+j)).all (checkS (119/25) 7 7) = true := by decide +kernel

theorem two_4_7 : ((List.range 4).map (fun j => 4+j)).all (checkS (119/25) 7 7) = true := by decide +kernel

theorem two_8_11 : ((List.range 4).map (fun j => 8+j)).all (checkS (119/25) 7 7) = true := by decide +kernel

theorem two_12_15 : ((List.range 4).map (fun j => 12+j)).all (checkS (119/25) 7 7) = true := by decide +kernel

theorem two_16_19 : ((List.range 4).map (fun j => 16+j)).all (checkS (119/25) 7 7) = true := by decide +kernel

theorem two_20_23 : ((List.range 4).map (fun j => 20+j)).all (checkS (119/25) 7 7) = true := by decide +kernel

theorem two_24_27 : ((List.range 4).map (fun j => 24+j)).all (checkS (119/25) 7 7) = true := by decide +kernel

theorem two_28_31 : ((List.range 4).map (fun j => 28+j)).all (checkS (119/25) 7 7) = true := by decide +kernel

theorem two_32_35 : ((List.range 4).map (fun j => 32+j)).all (checkS (119/25) 7 7) = true := by decide +kernel

theorem two_36_39 : ((List.range 4).map (fun j => 36+j)).all (checkS (119/25) 7 7) = true := by decide +kernel

theorem two_40_43 : ((List.range 4).map (fun j => 40+j)).all (checkS (119/25) 7 7) = true := by decide +kernel

theorem two_44_47 : ((List.range 4).map (fun j => 44+j)).all (checkS (119/25) 7 7) = true := by decide +kernel

theorem two_48_51 : ((List.range 4).map (fun j => 48+j)).all (checkS (119/25) 7 7) = true := by decide +kernel

theorem two_52_55 : ((List.range 4).map (fun j => 52+j)).all (checkS (119/25) 7 7) = true := by decide +kernel

theorem two_56_59 : ((List.range 4).map (fun j => 56+j)).all (checkS (119/25) 7 7) = true := by decide +kernel

theorem two_60_63 : ((List.range 4).map (fun j => 60+j)).all (checkS (119/25) 7 7) = true := by decide +kernel

theorem two_64_67 : ((List.range 4).map (fun j => 64+j)).all (checkS (119/25) 7 7) = true := by decide +kernel

theorem two_68_71 : ((List.range 4).map (fun j => 68+j)).all (checkS (119/25) 7 7) = true := by decide +kernel

theorem two_72_72 : ((List.range 1).map (fun j => 72+j)).all (checkS (119/25) 7 7) = true := by decide +kernel

theorem three_0_3 : ((List.range 4).map (fun j => 0+j)).all (checkS (106/25) 4 16) = true := by decide +kernel

theorem three_4_7 : ((List.range 4).map (fun j => 4+j)).all (checkS (106/25) 4 16) = true := by decide +kernel

theorem three_8_11 : ((List.range 4).map (fun j => 8+j)).all (checkS (106/25) 4 16) = true := by decide +kernel

theorem three_12_15 : ((List.range 4).map (fun j => 12+j)).all (checkS (106/25) 4 16) = true := by decide +kernel

theorem three_16_19 : ((List.range 4).map (fun j => 16+j)).all (checkS (106/25) 4 16) = true := by decide +kernel

theorem three_20_23 : ((List.range 4).map (fun j => 20+j)).all (checkS (106/25) 4 16) = true := by decide +kernel

#print axioms hypotheses_two
#print axioms hypotheses_three
#print axioms two_0_3
#print axioms two_4_7
#print axioms two_8_11
#print axioms two_12_15
#print axioms two_16_19
#print axioms two_20_23
#print axioms two_24_27
#print axioms two_28_31
#print axioms two_32_35
#print axioms two_36_39
#print axioms two_40_43
#print axioms two_44_47
#print axioms two_48_51
#print axioms two_52_55
#print axioms two_56_59
#print axioms two_60_63
#print axioms two_64_67
#print axioms two_68_71
#print axioms two_72_72
#print axioms three_0_3
#print axioms three_4_7
#print axioms three_8_11
#print axioms three_12_15
#print axioms three_16_19
#print axioms three_20_23

end MedialBoundedSquare63
