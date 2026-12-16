import Std

namespace NCIBaer19
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def D : List Nat := [0,1,49,88,134,231,252,297,449,457,464,475,522,606,786,841,
     1013,1136,1141,1153,1215,1253,1255,1351,1394,1426,1429,1454,1498,
     1521,1580,1686,1715,1757,1847,2022,2151,2167,2181,2203,2244,2297,
     2465,2576,2742,2825,2935,2962,3016,3124,3279,3340,3525,3535,3559,
     3650,3683,3759,3763,3772,3955,4041,4105,4111,4142]

def differences : List Nat := D.flatMap (fun x => (D.filter (· != x)).map (fun y => (x+4161-y)%4161))

theorem D_size : D.length = 65 := by decide

theorem D_distinct : D.Nodup := by decide

theorem difference_certificate : differences.foldl (fun b x => b ||| (1 <<< x)) 0 = (1 <<< 4161)-2 := by decide

theorem coset_certificate : (List.range 57).map (fun i => (D.filter (fun x => x%57 == i)).length) =
    (List.range 57).map (fun i => if i=1 then 9 else 1) := by decide

def H (t : Int) : Int := 13*t-max 0 (t-57)

def Is (x : Int) : Int := if 2 ≤ x then 1 else 0

def row (k : Nat) (x y : Int) : Int :=
  if k=0 then -16+10*x+16*y-3*x*(x-1)-3*y*(y-1)+2*x*y
  else if k=1 then -28+28*x+28*y-6*x*(x-1)-3*y*(y-1)-4*x*y
  else -8+8*x+8*y-2*x*(x-1)-y*(y-1)

def rhs (k : Nat) (x y : Int) : Int :=
  if k=0 then 18*Is x+30*Is y+12*(if x=1 ∧ y=1 then 1 else 0)
  else if k=1 then 24*Is y+36*Is (x+y)
  else 4*Is x+12*Is y+4*(if x=1 ∧ y=1 then 1 else 0)+8*Is (x+y)

theorem local_rows : (List.range 3).all (fun k => (List.range 66).all (fun x =>
    (List.range (66-x)).all (fun y => decide (row k x y ≤ rhs k x y)))) = true := by decide

theorem single_rows : [3,4,5].all (fun (h : Int) => (List.range 66).all (fun j =>
    decide (2*h*((j:Int)-1)-(j:Int)*((j:Int)-1) ≤ h*(h-1)*Is j))) = true := by decide

-- A lower bound strictly greater than 57 before taking a ceiling is enough.
def singlePass (t : Int) : Bool := [3,4,5].any (fun h =>
    decide (2*h*(65*t-4161)-t*(t-1) > h*(h-1)*(H t+57)))

def jointPass (s t : Int) : Bool :=
  decide (-16*4161+10*65*s+16*65*t-3*s*(s-1)-3*t*(t-1)+2*s*t-18*H s-30*H t > 48*57) ||
  decide (-28*4161+28*65*s+28*65*t-6*s*(s-1)-3*t*(t-1)-4*s*t-24*H t-36*H (s+t) > 60*57) ||
  decide (-8*4161+8*65*s+8*65*t-2*s*(s-1)-t*(t-1)-4*H s-12*H t-8*H (s+t) > 24*57)

def goodSplit (s t : Nat) : Bool :=
  if s=0 ∨ s>t ∨ s+t<189 then true else
    singlePass s || singlePass t || singlePass ((s+t):Nat) || jointPass s t

theorem split_certificate : (List.range 189).all (fun s =>
    (List.range 189).all (fun t => goodSplit s t)) = true := by decide

theorem orders : 4161+51*4161+2 = 216374 ∧ 4161+51*(4161-57)+2 = 213467 := by decide

#print axioms D_size
#print axioms D_distinct
#print axioms difference_certificate
#print axioms coset_certificate
#print axioms local_rows
#print axioms single_rows
#print axioms split_certificate
#print axioms orders
end NCIBaer19
