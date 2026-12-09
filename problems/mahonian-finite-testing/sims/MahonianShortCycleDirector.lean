import Std

/- Literal local definitions for the ten-type Mahonian counterexample.
   The general fiber argument and occurrence-count identity are in the manuscript. -/
namespace MahonianShortCycleDirector

def v (w : List Nat) (i : Nat) : Nat := w[i]?.getD 0

def marker (w : List Nat) (i : Nat) : Bool :=
  decide (0 < i ∧ i+2 < w.length ∧
    v w (i-1) < v w i ∧ v w (i-1) < v w (i+1) ∧
    v w (i+2) < v w i ∧ v w (i+2) < v w (i+1))

theorem no_adjacent_markers (w : List Nat) (i : Nat)
    (h : marker w i = true) (h' : marker w (i+1) = true) : False := by
  simp [marker] at h h'
  rw [show i+1+1 = i+2 by omega] at h'
  omega

theorem no_distance_two_markers (w : List Nat) (i : Nat)
    (h : marker w i = true) (h' : marker w (i+2) = true) : False := by
  simp [marker] at h h'
  omega

/-- The arithmetic bound on the number of ordered marker starts. -/
theorem marker_capacity (n m : Nat) (p : Nat → Nat) (hm : 0 < m)
    (h0 : 1 ≤ p 0) (hgap : ∀ j, j+1 < m → p j+3 ≤ p (j+1))
    (hmax : ∀ j, j < m → p j+2 < n) : 3*m+1 ≤ n := by
  have hb : ∀ j, j < m → 3*j+1 ≤ p j := by
    intro j
    induction j with
    | zero => intro _; simpa using h0
    | succ j ih =>
      intro hj
      have hh := ih (by omega)
      have hg := hgap j (by omega)
      omega
  have hl := hb (m-1) (by omega)
  have hh := hmax (m-1) (by omega)
  omega

def below (g a b x : Nat) : Nat :=
  (if g < x then 1 else 0) + (if a < x then 1 else 0) + (if b < x then 1 else 0)

def codePair : Nat → Nat → Option Nat
  | 0, 0 => some 0 | 0, 1 => some 1 | 0, 2 => some 2 | 0, 3 => some 3
  | 1, 1 => some 4 | 1, 2 => some 5 | 1, 3 => some 6
  | 2, 2 => some 7 | 2, 3 => some 8 | 3, 3 => some 9
  | _, _ => none

def typ (w : List Nat) (i : Nat) : Option Nat :=
  if marker w i && marker w (i+3) then
    let g := v w (i-1)
    let a := v w i
    let b := v w (i+1)
    let x := v w (i+3)
    let y := v w (i+4)
    codePair (below g a b (min x y)) (below g a b (max x y))
  else none

def offset : Nat → Int
  | 0 | 1 | 2 | 3 => 6
  | 4 => 3
  | 5 | 6 | 7 | 8 => -6
  | 9 => -3
  | _ => 0

def descending (w : List Nat) (i j : Nat) : Bool :=
  decide (v w (min i j - 1) > v w (max i j + 5))

def active (w : List Nat) (i j : Nat) : Bool :=
  match typ w i, typ w j with
  | some t, some u => decide (u = (t+1)%10) &&
      decide ((j : Int) - (i : Int) = offset t) && descending w i j
  | _, _ => false

theorem descending_symm (w : List Nat) (i j : Nat) :
    descending w i j = descending w j i := by
  simp [descending, Nat.min_comm, Nat.max_comm]

theorem no_reciprocal_types (t u : Nat)
    (h : u = (t+1)%10) (h' : t = (u+1)%10) : False := by omega

theorem no_reciprocal_edges (w : List Nat) (i j : Nat)
    (h : active w i j = true) (h' : active w j i = true) : False := by
  cases ht : typ w i <;> cases hu : typ w j <;>
    simp only [active, ht, hu, Bool.and_eq_true, decide_eq_true_eq] at h h'
  all_goals first | contradiction | omega

theorem active_descending (w : List Nat) (i j : Nat)
    (h : active w i j = true) : descending w i j = true := by
  cases ht : typ w i <;> cases hu : typ w j <;> simp_all [active]

def bit (w : List Nat) (i : Nat) : Bool := decide (v w i > v w (i+1))
def delta (x y : Bool) : Int := if y then (if x then -1 else 1) else 0

def coeff (w : List Nat) (i j : Nat) : Int :=
  (if descending w i j then 1 else 0) +
  (if active w i j then delta (bit w i) (bit w j) else 0) +
  (if active w j i then delta (bit w j) (bit w i) else 0)

/-- Actual coefficient on an exact-span local window, not a surrogate signed correction. -/
theorem literal_coefficient_range (w : List Nat) (i j : Nat) :
    0 ≤ coeff w i j ∧ coeff w i j ≤ 2 := by
  have hn := no_reciprocal_edges w i j
  have h1 := active_descending w i j
  have h2 := active_descending w j i
  rw [← descending_symm w i j] at h2
  cases hd : descending w i j <;> cases hf : active w i j <;>
    cases hb : active w j i <;> cases hx : bit w i <;> cases hy : bit w j <;>
    simp_all [coeff, delta]

inductive TypePath : Nat → Nat → Nat → Prop where
  | nil (a : Nat) : TypePath a a 0
  | step {a b k : Nat} : TypePath a b k → TypePath a ((b+1)%10) (k+1)

theorem type_path_mod {a b k : Nat} (h : TypePath a b k) (ha : a < 10) :
    b = (a+k)%10 := by
  induction h with
  | nil => omega
  | step h ih => omega

theorem positive_closed_path_length {a k : Nat} (h : TypePath a a k)
    (ha : a < 10) (hk : 0 < k) : 10 ≤ k := by
  have hm := type_path_mod h ha
  omega

/-- The XOR reconstruction used on each directed path or cycle. -/
def reconstruct (x : Bool) : List Bool → List Bool
  | [] => [x]
  | y :: ys => x :: reconstruct (xor x y) ys

def differences : List Bool → List Bool
  | [] => []
  | [_] => []
  | a :: b :: xs => xor a b :: differences (b :: xs)

def endBit (x : Bool) (ys : List Bool) : Bool := ys.foldl xor x

theorem xor_cancel (x y : Bool) : xor x (xor x y) = y := by cases x <;> cases y <;> decide

theorem differences_reconstruct (x : Bool) (ys : List Bool) :
    differences (reconstruct x ys) = ys := by
  induction ys generalizing x with
  | nil => rfl
  | cons y ys ih =>
    cases ys with
    | nil => simp [reconstruct, differences]
    | cons z zs =>
      change xor x (xor x y) :: differences (reconstruct (xor x y) (z::zs)) = y::z::zs
      rw [xor_cancel, ih]

theorem reconstruct_unique (x : Bool) (xs : List Bool) :
    reconstruct x (differences (x :: xs)) = x :: xs := by
  induction xs generalizing x with
  | nil => rfl
  | cons y ys ih =>
    change x :: reconstruct (xor x (xor x y)) (differences (y::ys)) = x::y::ys
    rw [xor_cancel, ih]

theorem endBit_complement (x : Bool) (ys : List Bool) :
    endBit (!x) ys = !(endBit x ys) := by
  induction ys generalizing x with
  | nil => rfl
  | cons y ys ih =>
    simp only [endBit, List.foldl_cons]
    have hx : xor (!x) y = !(xor x y) := by cases x <;> cases y <;> decide
    rw [hx]
    exact ih (xor x y)

theorem cycle_closure_iff_even (x : Bool) (ys : List Bool) :
    endBit x ys = x ↔ endBit false ys = false := by
  cases x
  · rfl
  · have h := endBit_complement false ys
    change endBit true ys = !endBit false ys at h
    rw [h]
    cases endBit false ys <;> decide

def witness : List Nat :=
  [26,28,32,22,23,25,19,30,34,16,17,24,15,20,31,13,14,27,
   12,18,21,9,11,29,5,10,33,3,6,8,2,4,7,1]

def cycle : List Nat := [1,7,13,19,25,28,22,16,10,4]
def nextCycle : List Nat := [7,13,19,25,28,22,16,10,4,1]

theorem witness_is_permutation : witness.Nodup ∧ witness.length = 34 ∧
    witness.all (fun x => 1 ≤ x && x ≤ 34) = true := by decide

theorem exact_markers : (List.range witness.length).filter (marker witness) =
    [1,4,7,10,13,16,19,22,25,28,31] := by decide

theorem exact_cycle_types : cycle.map (typ witness) =
    [some 0,some 1,some 2,some 3,some 4,some 5,some 6,some 7,some 8,some 9] := by decide

theorem exact_literal_cycle : (cycle.zip nextCycle).all (fun (i,j) => active witness i j) = true := by decide

theorem counterexample_arithmetic : 2*14-1 ≤ 3*10 ∧ 3*10 < witness.length := by decide

#print axioms no_adjacent_markers
#print axioms no_distance_two_markers
#print axioms marker_capacity
#print axioms no_reciprocal_edges
#print axioms literal_coefficient_range
#print axioms positive_closed_path_length
#print axioms differences_reconstruct
#print axioms reconstruct_unique
#print axioms cycle_closure_iff_even
#print axioms witness_is_permutation
#print axioms exact_markers
#print axioms exact_cycle_types
#print axioms exact_literal_cycle
#print axioms counterexample_arithmetic
end MahonianShortCycleDirector
