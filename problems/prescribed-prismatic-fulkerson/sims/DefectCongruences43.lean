import Std

namespace DefectCongruences43

def edgeDiff {w : Nat} (e : BitVec w) (f : BitVec w → Int) (x : BitVec w) : Int :=
  f (x ^^^ e) - f x

def expand {w : Nat} (es : List (BitVec w)) (f : BitVec w → Int) : BitVec w → Int :=
  match es with
  | [] => f
  | e :: tail => edgeDiff e (expand tail f)

def xorSum {w : Nat} : List (BitVec w) → BitVec w
  | [] => 0#w
  | e :: es => e ^^^ xorSum es

theorem xor_cancel {w : Nat} (x e s : BitVec w) :
    (x ^^^ (e ^^^ s)) ^^^ e = x ^^^ s := by
  rw [← BitVec.xor_assoc x e s, BitVec.xor_assoc (x ^^^ e) s e,
    BitVec.xor_comm s e, ← BitVec.xor_assoc (x ^^^ e) e s,
    BitVec.xor_assoc x e e, BitVec.xor_self, BitVec.xor_zero]

theorem expansion_shift {w : Nat} (es : List (BitVec w)) (f : BitVec w → Int)
    (x : BitVec w) :
    expand es f (x ^^^ xorSum es) = (-1 : Int)^es.length * expand es f x := by
  induction es generalizing x with
  | nil => simp [expand, xorSum]
  | cons e es ih =>
    simp only [expand, xorSum, edgeDiff, List.length_cons]
    rw [xor_cancel, ← BitVec.xor_assoc x e (xorSum es), ih x, ih (x ^^^ e)]
    rw [← Int.mul_sub, Int.pow_succ, Int.mul_assoc]
    simp [Int.neg_sub]

theorem odd_zero_xor_cancels {w : Nat} (es : List (BitVec w))
    (f : BitVec w → Int) (x : BitVec w)
    (hx : xorSum es = 0#w) (ho : es.length % 2 = 1) : expand es f x = 0 := by
  have h := expansion_shift es f x
  rw [hx, BitVec.xor_zero] at h
  have hp : (-1 : Int)^es.length = -1 := by
    change (-(1 : Int))^es.length = -1
    rw [Int.neg_pow, ho]
    simp [Int.one_pow]
  rw [hp] at h
  omega

def pathCounts : Nat → Nat × Nat
  | 0 => (1, 0)
  | n+1 => let (a,b) := pathCounts n; (2*b, a+b)

theorem path_parity (n : Nat) : (pathCounts (n+1)).1 % 2 = 0 ∧
    (pathCounts (n+1)).2 % 2 = 1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    change (2 * (pathCounts (n+1)).2) % 2 = 0 ∧
      ((pathCounts (n+1)).1 + (pathCounts (n+1)).2) % 2 = 1
    omega

theorem theta_quotient_odd (a b c d e f : Nat)
    (ha : a % 2 = 0) (hb : b % 2 = 0) (_hc : c % 2 = 0)
    (hd : d % 2 = 1) (he : e % 2 = 1) (hf : f % 2 = 1) :
    (a*b*c/2 + d*e*f) % 2 = 1 := by
  have h1 : (a*b*c)%4 = 0 := by
    rw [Nat.mul_mod, Nat.mul_mod a b]
    have ha' : a%4=0 ∨ a%4=2 := by omega
    have hb' : b%4=0 ∨ b%4=2 := by omega
    rcases ha' with h|h <;> rcases hb' with k|k <;> simp [h,k]
  have h2 : (d*e*f)%2 = 1 := by
    rw [Nat.mul_mod, Nat.mul_mod d e, hd, he, hf]
  omega

theorem theta_paths_odd (i j k : Nat) :
    ((pathCounts (i+1)).1*(pathCounts (j+1)).1*(pathCounts (k+1)).1/2 +
      (pathCounts (i+1)).2*(pathCounts (j+1)).2*(pathCounts (k+1)).2)%2=1 :=
  theta_quotient_odd _ _ _ _ _ _ (path_parity i).1 (path_parity j).1
    (path_parity k).1 (path_parity i).2 (path_parity j).2 (path_parity k).2

def exampleEdges : List (Nat × Nat) := [(0,2),(0,3),(0,5),(1,2),(1,4),(1,5),
  (2,3),(2,4),(3,4),(3,5)]

def colourings : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (colourings n).flatMap (fun x => [0,1,2].map (fun c => c::x))

def oddAt (es : List (Nat × Nat)) (c : List Nat) (v : Nat) : Bool :=
  ((es.filter (fun (i,j) => (i == v || j == v) && (c[i]! != c[j]!))).length % 2 == 1)

def exampleCount : Nat := ((colourings 6).filter fun c =>
  (List.range 6).all fun v => oddAt exampleEdges c v == (v == 2 || v == 5)).length

theorem literal_example_count : exampleCount = 12 := by decide

#print axioms literal_example_count
#print axioms expansion_shift
#print axioms odd_zero_xor_cancels
#print axioms path_parity
#print axioms theta_paths_odd
end DefectCongruences43
