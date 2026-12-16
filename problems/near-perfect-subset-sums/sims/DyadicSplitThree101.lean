import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace DyadicSplitThree101

def zero (h : Nat) : List Int := List.replicate h 0
def one (h : Nat) : List Int := 1 :: List.replicate (h-1) 0
def plus (a b : List Int) : List Int := List.zipWith (· + ·) a b
def scale (n : Int) (a : List Int) : List Int := a.map (n * ·)
def minus (a b : List Int) : List Int := plus a (scale (-1) b)
def shift (h t : Nat) (a : List Int) : List Int :=
  (List.range h).map fun i =>
    let j := (i + 2*h - (t % (2*h))) % (2*h)
    if j < h then a[j]! else -(a[j-h]!)
def factors (counts : List Nat) : List Nat :=
  (List.range counts.length).flatMap fun t => List.replicate counts[t]! t

def prod (h s : Nat) (ts : List Nat) : List Int :=
  ts.foldl (fun a t => minus a (shift h (t + 2*h - s) a)) (one h)

def prodWithSum (h : Nat) (ts : List Nat) : List Int × List Int :=
  ts.foldl (fun (a,w) t =>
    (minus a (shift h t a), plus (minus w (shift h t w)) (plus a (shift h t a))))
    (one h, zero h)

def extras8 : List Nat := [0,0,3,4,0,0,2,0]
def extras16 : List Nat := [0,0,1,1,2,2,1,3,3,2,2,0,0,0,0,0]

def gate (h : Nat) (es : List Nat) : List Int × List Int :=
  let ts := factors es
  let (a,w) := prodWithSum h ts
  let b := prod h 1 ts
  (minus (minus w (shift h 1 w)) (plus a (shift h 1 a)),
   scale (-2) (shift h 1 b))

theorem c8_gate : gate 4 extras8 = ([-16,0,0,-16],[-16,0,0,-16]) := by decide

theorem c16_gate : gate 8 extras16 =
  ([-384,384,960,1152,1152,1152,1152,960],
   [-128,128,320,384,384,384,384,320]) := by decide

theorem c16_gate_ratio : (gate 8 extras16).1 = scale 3 (gate 8 extras16).2 := by decide

theorem halfSumRatio (A B g0 g1 : Int)
    (h : (A+B)*g1 = (B-A)*g0) :
    B*(g0-g1) = A*(g0+g1) := by
  have t := h
  simp [Int.add_mul, Int.sub_mul, Int.mul_sub, Int.mul_add] at t ⊢
  omega

def witness23 : List Nat := [1,0,4,2,5,3,4,4,6,3,5,1,3,1,3,1]

theorem witness23_marginal : (List.range 8).map (fun i => witness23[i]!+witness23[i+8]!) =
    [7,3,9,3,8,4,7,5] := by decide

theorem witness23_size : witness23.foldl (· + ·) 0 = 46 := by decide

theorem oddMulPow (b j : Nat) (hb : b % 2 = 1) (he : 2*b = 2^j) : b = 1 := by
  cases j with
  | zero => simp at he; omega
  | succ j =>
    simp [Nat.pow_succ] at he
    have h' : b = 2^j := by omega
    cases j with
    | zero => simpa using h'
    | succ j =>
      rw [h', Nat.pow_succ, Nat.mul_mod] at hb
      simp at hb

theorem liftBarrier (A B : Nat) (ha : A % 4 = 3) (hb : B % 4 = 3)
    (h : A = 3*B) : False := by
  rw [h, Nat.mul_mod] at ha
  omega

end DyadicSplitThree101

#print axioms DyadicSplitThree101.c8_gate
#print axioms DyadicSplitThree101.c16_gate
#print axioms DyadicSplitThree101.c16_gate_ratio
#print axioms DyadicSplitThree101.halfSumRatio
#print axioms DyadicSplitThree101.witness23_marginal
#print axioms DyadicSplitThree101.witness23_size
#print axioms DyadicSplitThree101.oddMulPow
#print axioms DyadicSplitThree101.liftBarrier
