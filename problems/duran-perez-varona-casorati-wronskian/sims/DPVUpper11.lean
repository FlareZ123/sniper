import Std

/- Independent finite certificate: Descartes/Mobius interval decomposition, not Sturm.
The real-polynomial interpretation, Descartes rule and Jacobi realization are in the review. -/
namespace DPVUpper11
abbrev P := List Rat

def add : P → P → P
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::add p q

def smul (a : Rat) (p : P) := p.map (fun x => a*x)
def neg (p : P) := smul (-1) p
def sub (p q : P) := add p (neg q)
def mul : P → P → P
  | [], _ => []
  | a::p, q => add (smul a q) (0::mul p q)
def pow (p : P) : Nat → P
  | 0 => [1]
  | n+1 => mul p (pow p n)
def trim (p : P) := (p.reverse.dropWhile (· == 0)).reverse
def eqp (p q : P) := trim p == trim q
def derAux : Nat → P → P
  | _, [] => []
  | n, a::p => ((n : Rat)*a)::derAux (n+1) p
def der (p : P) := derAux 1 p.tail
def ev (x : Rat) : P → Rat
  | [] => 0
  | a::p => a+x*ev x p

def hom : P → P → P → P
  | [], _, _ => []
  | a::p, n, d => add (smul a (pow d p.length)) (mul n (hom p n d))

def changes : List Bool → Nat
  | a::b::t => (if a == b then 0 else 1) + changes (b::t)
  | _ => 0

def var (p : P) := changes ((p.filter (· != 0)).map (fun c => decide (c > 0)))
def inner (p : P) : List Rat → List Nat
  | a::b::t => var (hom p [a,b] [1,1]) :: inner p (b::t)
  | _ => []
def increasing : List Rat → Bool
  | a::b::t => decide (a < b) && increasing (b::t)
  | _ => true

def intervalVars (p : P) (bs : List Rat) :=
  [var (hom p [bs.headD 0,-1] [1])] ++ inner p bs ++
  [var (hom p [bs.getLastD 0,1] [1])]
def validPartition (p : P) (bs : List Rat) (n : Nat) : Bool :=
  !bs.isEmpty && increasing bs && (bs.all (fun a => ev a p != 0)) &&
  ((intervalVars p bs).all (fun v => decide (v ≤ 1))) &&
  (intervalVars p bs).sum == n

def step (a b : Rat) (p q : P) := sub (mul [-a,1] p) (smul b q)
def polys (a b c d e f g h : Rat) : P × P :=
  let p1 : P := [0,1]
  let p2 := step a e p1 [1]
  let p3 := step b f p2 p1
  let p4 := step c g p3 p2
  let p5 := step d h p4 p3
  (p3,p5)
def wr (p q : P) : P :=
  sub (mul [0,1] (sub (mul (der p) (der (der q))) (mul (der (der p)) (der q))))
      (sub (mul p (der (der q))) (mul (der (der p)) q))

def cert (a b c d e f g h fac : Rat) (z : Option Rat) (S : P) (bs : List Rat) (n : Nat) : Bool :=
  let (p,q) := polys a b c d e f g h
  let W := wr p q
  let F : P := match z with | none => [1] | some t => [t*t,-2*t,1]
  let rank := match z with | none => true | some t => ev t S != 0 && t*ev t (der p) - ev t p != 0
  decide (0 < e ∧ 0 < f ∧ 0 < g ∧ 0 < h ∧ 0 < fac) &&
  (trim W).length == 7 && (trim W).getLastD 0 == 16 &&
  eqp (smul (fac/16) W) (mul F S) && rank &&
  validPartition S bs (n - (if z.isSome then 1 else 0)) &&
  decide ((if z.isSome then 1 else 0) ≤ n)

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem row0 : cert (-472/125) (833/1000) (-461/250) (-429/500) (109/500) (1/200) (173/1000) (21/100) 250000000000000 none [58143820721972,-72053989624875,-192205899375000,652684920937500,1557490781250000,1081031250000000,250000000000000] [-2,-1,0,1,2] 0 = true := by decide +kernel
theorem row1 : cert (3/2) (1/2) (-5/8) (13/8) (1/2) (27/4) 2 1 16 (some 0) [9,-5,36,-42,16] [-2,0,1,2] 1 = true := by decide +kernel
theorem row2 : cert (-39/20) (-61/25) (74/25) (-63/50) (1/50) (1/100) (12/5) (13/50) 100000000 none [-6313304,-7129050,9845400,-78303125,442841250,430125000,100000000] [-3,-3/2,0,3] 2 = true := by decide +kernel
theorem row3 : cert (-8/3) (1/3) (-311/81) (217/162) 3 (751/9) 27 1 48 (some 0) [-174,-60,203,171,48] [-2,-1,0,2] 3 = true := by decide +kernel
theorem row4 : cert (-113/50) (8/25) (6/5) (3/20) (53/100) (11/20) (57/100) (1/50) 2000000000 none [-81389503,601021590,-150096000,-3195522000,858450000,3352500000,2000000000] [-2,-1,0,1/4,1/2,1,2] 4 = true := by decide +kernel
theorem row5 : cert (-837/200) (589/200) (-12939502367/1634000000) (6452522367/1634000000) (3/500) (5155041/344000) 76 1 40000000 (some (-3/10)) [5859,-10387200,38496000,91350000,40000000] [-2,-1,0,1/8,1/4,1/2,1,2] 5 = true := by decide +kernel
theorem row6 : cert (-837/200) (589/200) (-32149/500) (60333/1000) (3/500) (8137/1000) 1 1 6400000000000 none [-5853891417,-166890850200,-441467280000,3431229700000,15490080000000,18444000000000,6400000000000] [-2,-1,-1/2,-1/4,-1/8,0,2] 6 = true := by decide +kernel

#print axioms row0
#print axioms row1
#print axioms row2
#print axioms row3
#print axioms row4
#print axioms row5
#print axioms row6
end DPVUpper11
