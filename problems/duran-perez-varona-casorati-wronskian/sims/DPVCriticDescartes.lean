import Std

/- Independent finite certificate: rational interval coefficient signs, not
Sturm chains. Analytic interpretation and Jacobi realization are in the review. -/
namespace DPVCritic
abbrev P := List Rat

def plus : P -> P -> P
  | [], q => q
  | p, [] => p
  | a::p, b::q => (a+b)::plus p q

def times (a : Rat) (p : P) : P := p.map (a * ·)
def minus (p q : P) : P := plus p (times (-1) q)
def prod : P -> P -> P
  | [], _ => []
  | a::p, q => plus (times a q) (0::prod p q)
def pow (p : P) : Nat -> P
  | 0 => [1]
  | n+1 => prod p (pow p n)
def norm (p : P) : P := (p.reverse.dropWhile (· == 0)).reverse
def same (p q : P) : Bool := norm p == norm q

def derivative (p : P) : P := p.tail.zipIdx |>.map (fun (a,i) => a * (i+1 : Nat))
def value (p : P) (t : Rat) : Rat := p.foldr (fun a z => a+t*z) 0

def compose (p q : P) : P := p.foldr (fun a z => plus [a] (prod q z)) []
def recurrence (a b : Rat) (p q : P) : P := minus (prod [-a,1] p) (times b q)

def det2 (a b c d : P) : P := minus (prod a d) (prod b c)
def determinant (a b c d e f g h i : P) : P :=
  plus (minus (prod a (det2 e f h i)) (prod b (det2 d f g i)))
    (prod c (det2 d e g h))

def wronskian (p q r : P) : P := determinant p (derivative p) (derivative (derivative p))
  q (derivative q) (derivative (derivative q)) r (derivative r) (derivative (derivative r))

-- (1+t)^n q((a+b*t)/(1+t)), t>0.
def interval (q : P) (a b : Rat) : P :=
  (q.zipIdx).foldl (fun acc (c,j) => plus acc
    (times c (prod (pow [a,b] j) (pow [1,1] (q.length-1-j))))) []

def changes : List Bool -> Nat
  | a::b::cs => (if a==b then 0 else 1) + changes (b::cs)
  | _ => 0

def variation (p : P) : Nat := changes ((p.filter (· != 0)).map (fun a => decide (a > 0)))

def middles (q : P) : List Rat -> List Nat
  | a::b::cs => variation (interval q a b) :: middles q (b::cs)
  | _ => []

def ordered : List Rat -> Bool
  | a::b::cs => decide (a<b) && ordered (b::cs)
  | _ => true

def variations (q : P) (cuts : List Rat) : List Nat :=
  variation (compose q [cuts.headD 0,-1]) ::
    middles q cuts ++ [variation (compose q [cuts.getLastD 0,1])]

def check (a1 a2 a3 a4 b1 b2 b3 b4 den : Rat)
    (dbl : Option Rat) (q : P) (cuts : List Rat) (vs : List Nat) (target : Nat) : Bool :=
  let p0 : P := [1]
  let p1 : P := [0,1]
  let p2 := recurrence a1 b1 p1 p0
  let p3 := recurrence a2 b2 p2 p1
  let p4 := recurrence a3 b3 p3 p2
  let p5 := recurrence a4 b4 p4 p3
  let w := norm (wronskian p1 p3 p5)
  let fac := match dbl with
    | none => [1]
    | some z => pow [-z,1] 2
  let extra := match dbl with
    | none => true
    | some z => value q z != 0 && value (det2 p1 (derivative p1) p3 (derivative p3)) z != 0
  decide (b1>0 ∧ b2>0 ∧ b3>0 ∧ b4>0 ∧ den>0) &&
    w.length == 7 && w.getLastD 0 == 16 && q == norm q && !q.isEmpty &&
    same (times den w) (prod fac q) && extra &&
    !cuts.isEmpty && ordered cuts && cuts.all (fun c => value q c != 0) &&
    variations q cuts == vs && vs.all (· ≤ 1) &&
    vs.foldl (· + ·) 0 + (if dbl.isSome then 1 else 0) == target

set_option maxRecDepth 100000
set_option maxHeartbeats 0

theorem row0 : check (-472/125) (833/1000) (-461/250) (-429/500) (109/500) (1/200) (173/1000) (21/100) 15625000000000 none
  [58143820721972,-72053989624875,-192205899375000,652684920937500,1557490781250000,1081031250000000,250000000000000]
  [-2,-1,0,1] [0,0,0,0,0] 0 = true := by decide +kernel

theorem row1 : check (3/2) (1/2) (-5/8) (13/8) (1/2) (27/4) 2 1 1 (some 0)
  [9,-5,36,-42,16] [0,1] [0,0,0] 1 = true := by decide +kernel

theorem row2 : check (-39/20) (-61/25) (74/25) (-63/50) (1/50) (1/100) (12/5) (13/50) 6250000 none
  [-6313304,-7129050,9845400,-78303125,442841250,430125000,100000000]
  [-4,-2,0,4] [0,0,1,1,0] 2 = true := by decide +kernel

theorem row3 : check (-8/3) (1/3) (-311/81) (217/162) 3 (751/9) 27 1 3 (some 0)
  [-174,-60,203,171,48] [-2,-1] [0,1,1] 3 = true := by decide +kernel

theorem row4 : check (-113/50) (8/25) (6/5) (3/20) (53/100) (11/20) (57/100) (1/50) 125000000 none
  [-81389503,601021590,-150096000,-3195522000,858450000,3352500000,2000000000]
  [-1,0,1/4,1/2] [0,1,1,1,1] 4 = true := by decide +kernel

theorem row5 : check (-837/200) (589/200) (-12939502367/1634000000) (6452522367/1634000000) (3/500) (5155041/344000) 76 1 2500000 (some (-3/10))
  [5859,-10387200,38496000,91350000,40000000] [-1,0,1/8] [1,1,1,1] 5 = true := by decide +kernel

theorem row6 : check (-837/200) (589/200) (-32149/500) (60333/1000) (3/500) (8137/1000) 1 1 400000000000 none
  [-5853891417,-166890850200,-441467280000,3431229700000,15490080000000,18444000000000,6400000000000]
  [-1,-1/2,-1/4,-1/8,0] [1,1,1,1,1,1] 6 = true := by decide +kernel

#print axioms row0
#print axioms row1
#print axioms row2
#print axioms row3
#print axioms row4
#print axioms row5
#print axioms row6
end DPVCritic
