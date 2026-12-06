import Std
set_option maxHeartbeats 0
namespace DirectionalCyclesAgent2

-- Index a marker by its left guard; pair entries occur at i+1,i+2.
def Marker (w : Nat → Nat) (i : Nat) : Prop :=
  w i < w (i+1) ∧ w i < w (i+2) ∧
  w (i+3) < w (i+1) ∧ w (i+3) < w (i+2)

theorem marker_no_adjacent (w : Nat → Nat) (i : Nat)
    (h : Marker w i) (h' : Marker w (i+1)) : False := by
  unfold Marker at h h'
  simp only [Nat.add_assoc, Nat.reduceAdd] at h'
  omega

theorem marker_no_two (w : Nat → Nat) (i : Nat)
    (h : Marker w i) (h' : Marker w (i+2)) : False := by
  unfold Marker at h h'
  simp only [Nat.add_assoc, Nat.reduceAdd] at h'
  omega

def bit (a : Bool) : Int := if a then 1 else 0
def correction (source dest : Bool) : Int := (1-2*bit source)*bit dest

-- If the interval pays its correction by an inversion, the coefficient is 0,1,2.
theorem nonnegative_coefficient (base active source dest : Bool)
    (h : active = true → base = true) :
    let c := bit base + (if active then correction source dest else 0)
    0 ≤ c ∧ c ≤ 2 := by
  cases base <;> cases active <;> cases source <;> cases dest <;>
    simp_all [bit, correction]

theorem threshold (B L n lo hi : Nat) (hL : 0 < L)
    (hlo : 1 ≤ lo) (hhi : hi + B ≤ n)
    (hspan : lo + B*(L-1) ≤ hi) : B*L+1 ≤ n := by
  have he : L-1+1=L := by omega
  have hm : B*(L-1)+B=B*L := by
    calc
      B*(L-1)+B = B*(L-1+1) := by rw [Nat.mul_add, Nat.mul_one]
      _ = B*L := by rw [he]
  omega

def xb (a b : Bool) : Bool := a != b
@[simp] theorem xb_cancel (a b : Bool) : xb a (xb a b) = b := by
  cases a <;> cases b <;> decide
@[simp] theorem xb_self (a : Bool) : xb a a = false := by cases a <;> decide
@[simp] theorem xb_false (a : Bool) : xb a false = a := by cases a <;> decide
theorem xb_assoc (a b c : Bool) : xb (xb a b) c = xb a (xb b c) := by
  cases a <;> cases b <;> cases c <;> decide
theorem xb_comm (a b : Bool) : xb a b = xb b a := by
  cases a <;> cases b <;> decide

def diffs (x : Bool) : List Bool → List Bool
  | [] => []
  | z::zs => xb x z :: diffs z zs

def recover (x : Bool) : List Bool → List Bool
  | [] => []
  | y::ys => xb x y :: recover (xb x y) ys

def parity : List Bool → Bool
  | [] => false
  | y::ys => xb y (parity ys)

def endBit (x : Bool) : List Bool → Bool
  | [] => x
  | z::zs => endBit z zs

theorem recover_diffs (x : Bool) (xs : List Bool) :
    recover x (diffs x xs) = xs := by
  induction xs generalizing x with
  | nil => rfl
  | cons z zs ih =>
    simp [recover, diffs, ih]

theorem diffs_recover (x : Bool) (ys : List Bool) :
    diffs x (recover x ys) = ys := by
  induction ys generalizing x with
  | nil => rfl
  | cons y ys ih =>
    simp [recover, diffs, ih]

theorem parity_diffs (x : Bool) (xs : List Bool) :
    parity (diffs x xs) = xb x (endBit x xs) := by
  induction xs generalizing x with
  | nil => simp [diffs, parity, endBit]
  | cons z zs ih =>
    simp only [diffs, parity, endBit, ih]
    rw [xb_assoc, xb_cancel]

def cycleDiff (x : Bool) (xs : List Bool) : List Bool :=
  diffs x xs ++ [xb (endBit x xs) x]

theorem cycle_recover (x : Bool) (ys : List Bool) :
    cycleDiff x (recover x ys) = ys ++ [parity ys] := by
  unfold cycleDiff
  rw [diffs_recover]
  have h := parity_diffs x (recover x ys)
  rw [diffs_recover, xb_comm x (endBit x (recover x ys))] at h
  rw [h]

theorem cycle_unique_given_first (x : Bool) (xs zs : List Bool)
    (h : diffs x xs = diffs x zs) : xs = zs := by
  have h' := congrArg (recover x) h
  simpa only [recover_diffs] using h'

theorem exact_small_parameters :
    9*2+2 = 20 ∧ 3*2*16+1 = 97 ∧ 9*3+2 = 29 ∧ 3*3*1036+1 = 9325 := by
  decide


theorem marker_swap_iff (w v : Nat → Nat) (i : Nat)
    (h0 : v i = w i) (h3 : v (i+3) = w (i+3))
    (h1 : v (i+1) = w (i+2)) (h2 : v (i+2) = w (i+1)) :
    Marker v i ↔ Marker w i := by
  unfold Marker
  rw [h0, h1, h2, h3]
  omega

theorem same_residue_gap (B x y : Nat) (hlt : x < y)
    (hmod : x % B = y % B) : x + B ≤ y := by
  have hx := Nat.mod_add_div x B
  have hy := Nat.mod_add_div y B
  have hdiv : x / B < y / B := by
    by_cases h : x / B < y / B
    · exact h
    · have hh : y / B ≤ x / B := by omega
      have hm := Nat.mul_le_mul_left B hh
      omega
  have hh : x / B + 1 ≤ y / B := by omega
  have hm := Nat.mul_le_mul_left B hh
  rw [Nat.mul_add, Nat.mul_one] at hm
  omega

theorem span_of_steps (f : Nat → Nat) (B m : Nat)
    (h : ∀ j, j < m → f j + B ≤ f (j+1)) :
    f 0 + B*m ≤ f m := by
  induction m with
  | zero => simp
  | succ m ih =>
    have hp := ih (fun j hj => h j (by omega))
    have hl := h m (by omega)
    rw [Nat.mul_succ]
    omega

theorem residue_span (f : Nat → Nat) (B m : Nat)
    (hinc : ∀ j, j < m → f j < f (j+1))
    (hres : ∀ j, j < m → f j % B = f (j+1) % B) :
    f 0 + B*m ≤ f m := by
  apply span_of_steps
  intro j hj
  exact same_residue_gap B (f j) (f (j+1)) (hinc j hj) (hres j hj)

def nextType (L t : Nat) : Nat := if t+1=L then 0 else t+1

theorem no_reverse_type (L a b : Nat) (hL : 2 < L)
    (ha : a < L) (hb : b < L)
    (h1 : nextType L a = b) (h2 : nextType L b = a) : False := by
  unfold nextType at h1 h2
  split at h1 <;> split at h2 <;> omega


def permsAux : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | n+1, xs => xs.flatMap (fun x => (permsAux n (xs.erase x)).map (fun p => x::p))

def alphabetOK (k : Nat) (p : List Nat) : Bool :=
  (List.range k).all (fun h =>
    p[3*h]! < p[3*h+1]! && p[3*h+1]! < p[3*h+2]! &&
    (h+1 == k || p[3*h+3]! < p[3*h+1]!))

def alphabet (k : Nat) : List (List Nat) :=
  (permsAux (3*k) (List.range (3*k))).filter (alphabetOK k)

set_option maxRecDepth 100000 in
theorem alphabet2_count : (alphabet 2).length = 16 := by decide

def zigzag (L : Nat) : List Nat :=
  (List.range L).map (fun i => if i%2==0 then i/2 else L-1-i/2)

def witness2 : List Nat :=
  let A := alphabet 2
  (List.range 16).flatMap (fun m =>
    (A[(zigzag 16)[m]!]!).map (fun x => 2+6*(15-m)+x)) ++ [1]

def markerCheck (w : List Nat) (i : Nat) : Bool :=
  i+3 < w.length && w[i]! < w[i+1]! && w[i]! < w[i+2]! &&
  w[i+3]! < w[i+1]! && w[i+3]! < w[i+2]!

def standardize (v : List Nat) : List Nat :=
  v.map (fun x => v.countP (fun y => y < x))

def blockCode2 (w : List Nat) (a : Nat) : List Nat :=
  let v := (w.drop a).take 6
  standardize [v[0]!, min v[1]! v[2]!, max v[1]! v[2]!,
               v[3]!, min v[4]! v[5]!, max v[4]! v[5]!]

def posOf2 (t : Nat) : Nat := ((zigzag 16).findIdx? (fun x => x==t)).getD 16

def witness2Checks : Bool :=
  let w := witness2
  w.length == 97 && w.isPerm ((List.range 97).map (·+1)) &&
  (List.range 32).all (fun h => markerCheck w (3*h)) &&
  (List.range 16).all (fun t =>
    let m := posOf2 t
    let j := posOf2 ((t+1)%16)
    let gap := max m j - min m j
    (gap == 1 || gap == 2) &&
    blockCode2 w (6*m) == (alphabet 2)[t]! &&
    blockCode2 w (6*j) == (alphabet 2)[(t+1)%16]! &&
    w[6*min m j]! > w[6*max m j+6]!)

set_option maxRecDepth 100000 in
theorem literal_witness2 : witness2Checks = true := by decide

#print axioms alphabet2_count
#print axioms literal_witness2
#print axioms marker_swap_iff
#print axioms same_residue_gap
#print axioms span_of_steps
#print axioms residue_span
#print axioms no_reverse_type
#print axioms marker_no_adjacent
#print axioms marker_no_two
#print axioms nonnegative_coefficient
#print axioms threshold
#print axioms recover_diffs
#print axioms diffs_recover
#print axioms parity_diffs
#print axioms cycle_recover
#print axioms cycle_unique_given_first
#print axioms exact_small_parameters

end DirectionalCyclesAgent2
