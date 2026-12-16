import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace DyadicFour101
def zero (h : Nat) : List Int := List.replicate h 0
def one (h : Nat) : List Int := 1 :: List.replicate (h-1) 0
def plus (a b : List Int) : List Int := List.zipWith (· + ·) a b
def scale (n : Int) (a : List Int) : List Int := a.map (n * ·)
def minus (a b : List Int) : List Int := plus a (scale (-1) b)
def shift (h t : Nat) (a : List Int) : List Int :=
  (List.range h).map fun i =>
    let j := (i + 2*h - (t % (2*h))) % (2*h)
    if j < h then a[j]! else -(a[j-h]!)
def z (h t : Nat) := shift h t (one h)
def mul (h : Nat) (a b : List Int) : List Int :=
  (List.range h).foldl (fun c i => plus c (scale b[i]! (shift h i a))) (zero h)
def factors (counts : List Nat) : List Nat :=
  (List.range counts.length).flatMap fun t => List.replicate counts[t]! t
def prod (h s : Nat) (ts : List Nat) : List Int :=
  ts.foldl (fun a t => minus a (shift h (t + 2*h - s) a)) (one h)
def prodWithSum (h : Nat) (ts : List Nat) : List Int × List Int :=
  ts.foldl (fun (a,w) t =>
    (minus a (shift h t a), plus (minus w (shift h t w)) (plus a (shift h t a))))
    (one h, zero h)
def extras : List Nat := [0,0,1,0,2,2,3,2,3,2,0,1,1,1,0,0]
def gate : List Int × List Int :=
  let ts := factors extras
  let (E,W) := prodWithSum 8 ts
  let F := prod 8 1 ts
  let G := prod 8 14 ts
  let a := minus (one 8) (z 8 1)
  let b := minus (one 8) (z 8 14)
  let c := minus (z 8 1) (z 8 14)
  let L := mul 8 c (minus (mul 8 (mul 8 a b) W)
                          (scale 2 (mul 8 (minus (one 8) (z 8 15)) E)))
  (minus L (scale 2 (shift 8 28 (mul 8 (mul 8 a a) G))),
   scale 2 (shift 8 2 (mul 8 (mul 8 b b) F)))
theorem c16_gate : gate =
  ([640,512,384,256,0,-256,-384,-512],
   [-640,-512,-384,-256,0,256,384,512]) := by decide
theorem c16_cancel : plus gate.1 gate.2 = zero 8 := by decide
def witness31 : List Nat := [1,2,4,3,5,5,6,5,6,5,3,4,4,4,2,3]
theorem witness31_marginal : (List.range 8).map (fun i => witness31[i]!+witness31[i+8]!) =
    [7,7,7,7,9,9,8,8] := by decide
theorem witness31_size : witness31.foldl (· + ·) 0 = 62 := by decide
theorem oddBinaryPower (a j : Nat) (ha : a % 2 = 1) (h : a = 2^j) : a = 1 := by
  cases j with
  | zero => simpa using h
  | succ j => rw [h, Nat.pow_succ, Nat.mul_mod] at ha; simp at ha
theorem mixedC4Impossible (l t : Int) (hl : 0 < l) (ht : 0 < t)
    (h : l + 8*t = -2) : False := by omega
theorem cubicMoment (h x : Int) :
  (h*(x+1))*(h*(x+1)+1)*(h*(x+1)+2) =
    h*h*h*x*x*x + 3*h*h*(h+1)*x*x + h*(3*h*h+6*h+2)*x + h*(h+1)*(h+2) := by
  grind
theorem quadraticMoment (h x : Int) :
  (h*(x+1))*(h*(x+1)+1) = h*h*x*x + h*(2*h+1)*x + h*(h+1) := by
  grind
end DyadicFour101
#print axioms DyadicFour101.c16_gate
#print axioms DyadicFour101.c16_cancel
#print axioms DyadicFour101.witness31_marginal
#print axioms DyadicFour101.witness31_size
#print axioms DyadicFour101.oddBinaryPower
#print axioms DyadicFour101.mixedC4Impossible
#print axioms DyadicFour101.cubicMoment
#print axioms DyadicFour101.quadraticMoment
