import Std
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 20000
set_option linter.unusedVariables false
namespace BookBroadBox61
abbrev Counts := List (Nat × Nat)
abbrev Margins := List Nat
def b (m i : Nat) : Bool := m.testBit i
def subtract (n : Margins) (m k : Nat) : Margins :=
  (List.range 4).map fun i => n[i]! - (if b m i then k else 0)
def limit (n : Margins) (m : Nat) : Nat :=
  (List.range 4).foldl (fun r i => if b m i then min r n[i]! else r) 5
def enum : List Nat → Margins → List Counts
  | [], n => [(List.range 4).map fun i => (2^i,n[i]!)]
  | m::ms, n => (List.range (limit n m + 1)).flatMap fun k =>
      (enum ms (subtract n m k)).map fun ps => (m,k)::ps
def nonSingleton : List Nat := [15,7,11,13,14,3,5,6,9,10,12]
def support (p : Counts) : Nat := p.foldl (fun s t => s+t.2) 0
def inter (p : Counts) (req forb : Nat) : Nat :=
  p.foldl (fun s (m,k) => if m &&& req == req && m &&& forb == 0 then s+k else s) 0
def cardinal (p : Counts) (n : Margins) : Int :=
  let t (m : Nat) : Int := inter p m 0
  let a : Int := n[0]!
  let b : Int := n[1]!
  let c : Int := n[2]!
  let d : Int := n[3]!
  a*b*c*d - (t 3*c*d+t 5*b*d+t 9*b*c+t 6*a*d+t 10*a*c+t 12*a*b) +
  (t 3*t 12+t 5*t 10+t 9*t 6) + 2*(t 7*d+t 11*c+t 13*b+t 14*a) - 6*t 15
abbrev R := Nat × Nat
def meet (x y : R) : R := (x.1 ||| y.1,x.2 ||| y.2)
def nR (p : Counts) (r : R) : Int := inter p r.1 r.2
def proper3 (p : Counts) (x y z : R) : Int :=
  nR p x*nR p y*nR p z - nR p (meet x y)*nR p z - nR p (meet x z)*nR p y -
    nR p (meet y z)*nR p x + 2*nR p (meet (meet x y) z)
def restricted (i j : Nat) (inside : Bool) : R :=
  if inside then (2^i ||| 2^j,0) else (2^j,2^i)
def excess (p : Counts) (n : Margins) (i c : Nat) : Int :=
  let others := (List.range 4).filter (· != i)
  let j := others[0]!
  let k := others[1]!
  let l := others[2]!
  (List.range 8).foldl (fun acc t =>
    let h := (if b t 0 then 1 else 0)+(if b t 1 then 1 else 0)+(if b t 2 then 1 else 0)
    let extra := n[i]! - h - c
    if extra==0 then acc else acc + (extra : Int) * proper3 p (restricted i j (b t 0))
      (restricted i k (b t 1)) (restricted i l (b t 2))) 0
def linear (p : Counts) (n cs : Margins) : Bool :=
  let slope : Int := (List.range 4).foldl (fun t i => t+(60/cs[i]! : Nat)) 0
  let intercept := (List.range 4).foldl (fun t i => t+(60/cs[i]! : Nat)*excess p n i cs[i]!) (0 : Int)
  decide (slope >= 60 ∧ (slope-60)*289 >= intercept)
def isWinner (p : Counts) (n : Margins) : Bool :=
  decide (n=[4,4,4,5] ∧ cardinal p n=300 ∧ support p=16 ∧
    (inter p 3 0=1 ∨ inter p 5 0=1 ∨ inter p 6 0=1))
def check (n cs : Margins) (p : Counts) : Bool :=
  let e := cardinal p n
  if e<289 || e+support p>316 then true
  else if isWinner p n then true
  else linear p n cs
def checkAll (n cs : Margins) : Bool := (enum nonSingleton n).all (check n cs)
#eval (enum nonSingleton [3,4,5,5]).length
#eval (enum nonSingleton [3,5,5,5]).length
#eval (enum nonSingleton [4,4,4,5]).length
#eval (enum nonSingleton [4,4,5,5]).length
#eval (enum nonSingleton [4,5,5,5]).length
#eval (enum nonSingleton [5,5,5,5]).length
#eval checkAll [3,4,5,5] [3,4,5,5]
#eval checkAll [3,5,5,5] [2,4,4,4]
#eval checkAll [4,4,4,5] [3,3,3,4]
#eval checkAll [4,4,5,5] [3,3,4,4]
#eval checkAll [4,5,5,5] [3,3,3,3]
#eval checkAll [5,5,5,5] [3,3,3,3]
theorem linear_implication (e l0 l1 l2 l3 E0 E1 E2 E3 : Nat)
    (he : 289 ≤ e) (h0 : e ≤ 2*l0+E0) (h1 : e ≤ 4*l1+E1)
    (h2 : e ≤ 4*l2+E2) (h3 : e ≤ 4*l3+E3)
    (hE : 30*E0+15*E1+15*E2+15*E3 ≤ 15*289) :
    e ≤ l0+l1+l2+l3 := by omega
theorem linear_implication_4455 (e l0 l1 l2 l3 E0 E1 E2 E3 : Nat)
    (he : 289 ≤ e) (h0 : e ≤ 3*l0+E0) (h1 : e ≤ 3*l1+E1)
    (h2 : e ≤ 4*l2+E2) (h3 : e ≤ 4*l3+E3)
    (hE : 20*E0+20*E1+15*E2+15*E3 ≤ 10*289) :
    e ≤ l0+l1+l2+l3 := by omega
theorem linear_implication_5555 (e l0 l1 l2 l3 E0 E1 E2 E3 : Nat)
    (he : 289 ≤ e) (h0 : e ≤ 3*l0+E0) (h1 : e ≤ 3*l1+E1)
    (h2 : e ≤ 3*l2+E2) (h3 : e ≤ 3*l3+E3)
    (hE : 20*E0+20*E1+20*E2+20*E3 ≤ 20*289) :
    e ≤ l0+l1+l2+l3 := by omega
def winner : Counts := [(1,3),(2,3),(3,1),(4,4),(8,5)]
theorem winner_card : cardinal winner [4,4,4,5] = 300 := by decide
theorem winner_support : support winner = 16 := by decide
#print axioms linear_implication
#print axioms linear_implication_4455
#print axioms linear_implication_5555
#print axioms winner_card
#print axioms winner_support
end BookBroadBox61
