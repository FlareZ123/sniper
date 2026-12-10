import Std

namespace MedialMixedCDF63

set_option maxHeartbeats 0
set_option maxRecDepth 100000

structure Row where
  ts : List Nat
  ws : List Nat
  rhs : Int
  deriving Repr

def rows : List Row := [
  ⟨[56,80],[128,64],1152⟩,
  ⟨[58,77],[128,64],1152⟩,
  ⟨[61,71],[128,64],1152⟩,
  ⟨[62,68],[128,64],1152⟩,
  ⟨[33,43,73,84],[64,64,48,16],1280⟩,
  ⟨[29,41,69,82],[48,80,32,32],1283⟩,
  ⟨[25,36,47,73],[32,32,64,64],1280⟩,
  ⟨[36,48,72],[64,64,64],1280⟩,
  ⟨[64],[192],1152⟩,
  ⟨[48],[192],1344⟩,
  ⟨[44,64],[48,144],1229⟩,
  ⟨[60,72],[120,72],1152⟩,
  ⟨[64,68],[96,96],1152⟩,
  ⟨[56,68],[48,144],1200⟩,
  ⟨[64,68],[48,144],1152⟩]

def mass : List (Nat × Int) := [(100,598),(116,25),(132,952),(164,2235),(172,1190),(188,7500),(232,5945),(244,6555),(288,10925),(292,488),(308,1697),(320,11890),(328,13370),(336,1090),(352,2091),(354,2091),(356,2091),(358,2091),(360,2091),(384,25085)]

def multipliers : List (List Int) := [
  [33980,96918,64858,110824,48250,61139,104334,47644,0,233949,176618,49153,0,0,33021],
  [50394,100084,71803,109619,131860,71290,116307,8691,111559,242039,25760,50758,0,0,48651],
  [41967,98031,67291,110409,76687,63843,102374,38543,21200,235842,141470,49717,0,0,43463],
  [48949,99622,70785,109799,120632,68595,119242,7974,85947,240799,58858,50524,0,0,47705],
  [47518,99164,69777,109977,109934,65925,121827,7264,61211,239674,90722,50292,0,0,46768],
  [46099,99455,68776,110152,97817,64284,114138,18095,42218,238129,114980,49264,0,0,45616],
  [45212,98482,68279,110238,90670,64136,105369,29230,35111,237213,123947,49946,0,0,44895]]

def chooseMultiplier (k : Nat) : Nat :=
  if k < 64 then 1 else if k < 66 then 3 else if k < 68 then 4 else
  if k < 70 then 5 else if k < 71 then 6 else if k < 74 then 2 else 0

def counts : List Nat → Nat → List (List Nat)
  | [], _ => [[]]
  | t::ts, n => (List.range (n/t+1)).flatMap (fun x => (counts ts (n-x*t)).map (fun a => x::a))

def stepCheck (r : Row) (a : List Nat) : Bool :=
  let levels := (List.range r.ws.length).map (fun i => (r.ws.take (i+1)).sum)
  let va := levels.zip a
  let S : Int := (va.map (fun (v,x) => (v:Int)*x)).sum
  let Q : Int := (va.map (fun (v,x) => (v:Int)*v*x)).sum
  let M : Int := ((va.map (fun (v,x) => if 0<x then v else 0)).foldl max 0 : Nat)
  decide (S*S-Q<=(r.rhs-768)*(S-M))

def rowValid (r : Row) : Bool :=
  decide (0<r.ts.length ∧ 0<r.ts.head! ∧ r.ts.getLast!<96 ∧ r.ts.length=r.ws.length ∧ r.ws.sum=192 ∧ 768<r.rhs) &&
  ((r.ts.zip r.ts.tail).all (fun (a,b) => decide (a<b))) &&
  (counts r.ts 191).all (stepCheck r)

def scale : Int := 1000000000
def grid : Int := 768
def PD : Int := 100000

def cdf (j : Nat) : Int := ((mass.filter (fun (i,_) => i<j)).map Prod.snd).sum

def tangent (k j : Nat) : Int × Int :=
  let zn := (801+(k:Int))*(j:Int)
  let zd : Int := 400*768
  let p := cdf j
  if zn >= zd then (0,0) else
  if p*zd <= (zd-zn)*PD then
    ((-scale*zd^2*p^2)/(zn^2*PD^2), (2*scale*zd^2*p)/(zn^2*PD))
  else
    ((-scale*(zd-zn)^2)/zn^2, (2*scale*zd*(zd-zn))/zn^2)

def suffixAfter (ls : List Int) : List Int :=
  (ls.foldr (fun v (s, acc) => (s+v,s::acc)) (0,[])).2

def coeff (r : Row) (j : Nat) : Int :=
  ((r.ts.zip r.ws).map (fun (t,w) => if 4*t<j then (w:Int) else 0)).sum

def allj : List Nat := (List.range 384).map (·+1)

def dualScore (m : List Int) (j : Nat) : Int :=
  800000 * ((m.zip rows).map (fun (a,r) => a*coeff r j)).sum

def jNumer (k : Nat) : Int :=
  let tv := allj.map (tangent k)
  let iSum := (tv.map Prod.fst).sum
  let after := suffixAfter (tv.map Prod.snd)
  let m := multipliers[chooseMultiplier k]!
  let scores := (after.zip allj).map (fun (g,j) => 1536*g+dualScore m j)
  let mn := scores.foldl min scores.head!
  1536*iSum+mn-100000*((m.zip rows).map (fun (a,r) => a*r.rhs)).sum

def d : Rat := 139/20

def base (x : Rat) : Rat :=
  let a := x*x/d
  let l := 1-x+a*x
  a*l*l+2/x

def deriv (x : Rat) : Rat :=
  let a := x*x/d
  let l := 1-x+a*x
  2*x/d*l*l+2*a*l*(3*x*x/d-1)-2/(x*x)

def absRat (a : Rat) : Rat := if a<0 then -a else a

def check (k : Nat) : Bool :=
  let x : Rat := (Rat.ofInt (1601+2*(k:Int)))/800
  let J : Rat := (Rat.ofInt (max 0 (jNumer k))) / (1536*1000000000*768)
  decide (base x-absRat (deriv x)/800+J>1)

theorem row_checks : rows.all rowValid = true := by decide +kernel

theorem mass_checks : (mass.map Prod.snd).sum=100000 ∧ mass.all (fun (j,v) => decide (0<j ∧ j<=384 ∧ 0<=v))=true := by decide +kernel

theorem nonnegative_multipliers : multipliers.all (fun m => decide (m.length=rows.length) && m.all (fun a => decide (0<=a)))=true := by decide +kernel

theorem right_endpoint : base (226/100)>1 ∧ deriv (226/100)>0 := by decide +kernel

theorem intervals_0_3 : ((List.range 4).map (fun j => 0+j)).all check = true := by decide +kernel

theorem intervals_4_7 : ((List.range 4).map (fun j => 4+j)).all check = true := by decide +kernel

theorem intervals_8_11 : ((List.range 4).map (fun j => 8+j)).all check = true := by decide +kernel

theorem intervals_12_15 : ((List.range 4).map (fun j => 12+j)).all check = true := by decide +kernel

theorem intervals_16_19 : ((List.range 4).map (fun j => 16+j)).all check = true := by decide +kernel

theorem intervals_20_23 : ((List.range 4).map (fun j => 20+j)).all check = true := by decide +kernel

theorem intervals_24_27 : ((List.range 4).map (fun j => 24+j)).all check = true := by decide +kernel

theorem intervals_28_31 : ((List.range 4).map (fun j => 28+j)).all check = true := by decide +kernel

theorem intervals_32_35 : ((List.range 4).map (fun j => 32+j)).all check = true := by decide +kernel

theorem intervals_36_39 : ((List.range 4).map (fun j => 36+j)).all check = true := by decide +kernel

theorem intervals_40_43 : ((List.range 4).map (fun j => 40+j)).all check = true := by decide +kernel

theorem intervals_44_47 : ((List.range 4).map (fun j => 44+j)).all check = true := by decide +kernel

theorem intervals_48_51 : ((List.range 4).map (fun j => 48+j)).all check = true := by decide +kernel

theorem intervals_52_55 : ((List.range 4).map (fun j => 52+j)).all check = true := by decide +kernel

theorem intervals_56_59 : ((List.range 4).map (fun j => 56+j)).all check = true := by decide +kernel

theorem intervals_60_63 : ((List.range 4).map (fun j => 60+j)).all check = true := by decide +kernel

theorem intervals_64_67 : ((List.range 4).map (fun j => 64+j)).all check = true := by decide +kernel

theorem intervals_68_71 : ((List.range 4).map (fun j => 68+j)).all check = true := by decide +kernel

theorem intervals_72_75 : ((List.range 4).map (fun j => 72+j)).all check = true := by decide +kernel

theorem intervals_76_79 : ((List.range 4).map (fun j => 76+j)).all check = true := by decide +kernel

theorem intervals_80_83 : ((List.range 4).map (fun j => 80+j)).all check = true := by decide +kernel

theorem intervals_84_87 : ((List.range 4).map (fun j => 84+j)).all check = true := by decide +kernel

theorem intervals_88_91 : ((List.range 4).map (fun j => 88+j)).all check = true := by decide +kernel

theorem intervals_92_95 : ((List.range 4).map (fun j => 92+j)).all check = true := by decide +kernel

theorem intervals_96_99 : ((List.range 4).map (fun j => 96+j)).all check = true := by decide +kernel

theorem intervals_100_103 : ((List.range 4).map (fun j => 100+j)).all check = true := by decide +kernel

#print axioms row_checks
#print axioms mass_checks
#print axioms nonnegative_multipliers
#print axioms right_endpoint
#print axioms intervals_0_3
#print axioms intervals_4_7
#print axioms intervals_8_11
#print axioms intervals_12_15
#print axioms intervals_16_19
#print axioms intervals_20_23
#print axioms intervals_24_27
#print axioms intervals_28_31
#print axioms intervals_32_35
#print axioms intervals_36_39
#print axioms intervals_40_43
#print axioms intervals_44_47
#print axioms intervals_48_51
#print axioms intervals_52_55
#print axioms intervals_56_59
#print axioms intervals_60_63
#print axioms intervals_64_67
#print axioms intervals_68_71
#print axioms intervals_72_75
#print axioms intervals_76_79
#print axioms intervals_80_83
#print axioms intervals_84_87
#print axioms intervals_88_91
#print axioms intervals_92_95
#print axioms intervals_96_99
#print axioms intervals_100_103

end MedialMixedCDF63
