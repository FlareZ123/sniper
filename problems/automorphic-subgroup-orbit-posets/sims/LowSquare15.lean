import Std

/-!
Combinatorial arithmetic for the lower-exponent-two orbit normal form.
The correspondence with subgroup automorphism orbits and the classical S₂
classification are proved in the accompanying manuscript, not assumed or
encoded here as a group-theoretic theorem.
-/
namespace LowSquare15

inductive Label where
  | pureHigh (u : Nat)
  | pureLow (v : Nat)
  | mixedA (u : Nat)
  | mixedB (u : Nat)
  | mixedC (u : Nat)
  | fork (u v : Nat)
  deriving DecidableEq, Repr

def Valid (a : Nat) : Label → Prop
  | .pureHigh u => u ≤ a
  | .pureLow v => v ≤ 2
  | .mixedA u => 2 ≤ u ∧ u ≤ a - 2
  | .mixedB u => 3 ≤ u ∧ u ≤ a - 1
  | .mixedC u => 3 ≤ u ∧ u ≤ a - 1
  | .fork u v => 2 ≤ u ∧ u + 2 ≤ v ∧ v ≤ a - 1

instance (a : Nat) (t : Label) : Decidable (Valid a t) := by
  cases t <;> unfold Valid <;> infer_instance

def high : Label → Nat
  | .pureHigh _ => 1
  | .pureLow _ => 0
  | .mixedA _ | .mixedB _ | .mixedC _ => 1
  | .fork _ _ => 2

def low : Label → Nat
  | .pureHigh _ => 0
  | _ => 1

def rank : Label → Nat
  | .pureHigh u | .pureLow u | .mixedA u | .mixedB u => u
  | .mixedC u => u + 1
  | .fork u v => u + v

def dual (a : Nat) : Label → Label
  | .pureHigh u => .pureHigh (a - u)
  | .pureLow v => .pureLow (2 - v)
  | .mixedA u => .mixedC (a + 1 - u)
  | .mixedB u => .mixedB (a + 2 - u)
  | .mixedC u => .mixedA (a + 1 - u)
  | .fork u v => .fork (a + 1 - v) (a + 1 - u)

theorem dual_valid (a : Nat) (ha : 3 ≤ a) (t : Label)
    (ht : Valid a t) : Valid a (dual a t) := by
  cases t <;> simp only [Valid, dual] at * <;> omega

theorem dual_involutive (a : Nat) (ha : 3 ≤ a) (t : Label)
    (ht : Valid a t) : dual a (dual a t) = t := by
  cases t <;> simp only [Valid, dual] at * <;> congr 1 <;> omega

theorem dual_high (a : Nat) (t : Label) : high (dual a t) = high t := by
  cases t <;> rfl

theorem dual_low (a : Nat) (t : Label) : low (dual a t) = low t := by
  cases t <;> rfl

theorem dual_rank (a : Nat) (ha : 3 ≤ a) (t : Label) (ht : Valid a t) :
    rank t + rank (dual a t) = a * high t + 2 * low t := by
  cases t <;> simp only [Valid, rank, dual, high, low] at * <;> omega

def listRank (ts : List Label) : Nat := (ts.map rank).sum
def listHigh (ts : List Label) : Nat := (ts.map high).sum
def listLow (ts : List Label) : Nat := (ts.map low).sum

theorem list_dual_involutive (a : Nat) (ha : 3 ≤ a) (ts : List Label)
    (ht : ∀ t ∈ ts, Valid a t) :
    (ts.map (dual a)).map (dual a) = ts := by
  induction ts with
  | nil => rfl
  | cons t ts ih =>
      simp only [List.map_cons]
      rw [dual_involutive a ha t (ht t (by simp))]
      rw [ih (fun u hu => ht u (by simp [hu]))]

theorem list_dual_rank (a : Nat) (ha : 3 ≤ a) (ts : List Label)
    (ht : ∀ t ∈ ts, Valid a t) :
    listRank ts + listRank (ts.map (dual a)) =
      a * listHigh ts + 2 * listLow ts := by
  induction ts with
  | nil => simp [listRank, listHigh, listLow]
  | cons t ts ih =>
      have h := dual_rank a ha t (ht t (by simp))
      have h' := ih (fun u hu => ht u (by simp [hu]))
      simp only [listRank, listHigh, listLow, List.map_cons, List.sum_cons,
        Nat.mul_add] at *
      omega

def PicketAdmissible (d t ell : Nat) : Prop :=
  1 ≤ d ∧ 1 ≤ t ∧ ell ≤ 2 ∧ ell ≤ t ∧ t ≤ d + ell

def pRho (t ell : Nat) : Nat := if ell < t then 1 else 0
def pSigma (d t ell : Nat) : Nat := if t - d < ell then 1 else 0

theorem picket_capacity_cases (d t ell : Nat)
    (h : PicketAdmissible d t ell) :
    (pRho t ell = 1 ∧ pSigma d t ell = 0) ∨
    (pRho t ell = 0 ∧ pSigma d t ell = 1) ∨
    (pRho t ell = 1 ∧ pSigma d t ell = 1) := by
  unfold PicketAdmissible at h
  unfold pRho pSigma
  split <;> split <;> omega

theorem picket_high_capacity_iff (d t ell : Nat)
    (h : PicketAdmissible d t ell) :
    (pRho t ell = 1 ∧ pSigma d t ell = 0) ↔
      (ell = 0 ∧ 1 ≤ t ∧ t ≤ d) ∨
      (ell = 1 ∧ t = d + 1) ∨ (ell = 2 ∧ t = d + 2) := by
  unfold PicketAdmissible at h
  unfold pRho pSigma
  split <;> split <;> omega

theorem picket_low_capacity_iff (d t ell : Nat)
    (h : PicketAdmissible d t ell) :
    (pRho t ell = 0 ∧ pSigma d t ell = 1) ↔
      (ell = 1 ∧ t = 1) ∨ (ell = 2 ∧ t = 2) := by
  unfold PicketAdmissible at h
  unfold pRho pSigma
  split <;> split <;> omega

theorem picket_mixed_capacity_iff (d t ell : Nat)
    (h : PicketAdmissible d t ell) :
    (pRho t ell = 1 ∧ pSigma d t ell = 1) ↔
      (ell = 1 ∧ 2 ≤ t ∧ t ≤ d) ∨
      (ell = 2 ∧ 3 ≤ t ∧ t ≤ d + 1) := by
  unfold PicketAdmissible at h
  unfold pRho pSigma
  split <;> split <;> omega

theorem bipicket_admissible_iff (d t w : Nat)
    (hwt : w + 2 ≤ t) :
    (t ≤ d + 1 ∧ w ≤ d) ↔ t ≤ d + 1 := by
  omega

theorem fork_bipicket_bijection (a u v : Nat) (ha : 3 ≤ a) :
    (2 ≤ u ∧ u + 2 ≤ v ∧ v ≤ a - 1) ↔
    (4 ≤ a + 1 - u ∧ a + 1 - u ≤ a - 1 ∧
      2 ≤ a + 1 - v ∧ a + 1 - v + 2 ≤ a + 1 - u) := by
  omega

#print axioms dual_valid
#print axioms dual_involutive
#print axioms dual_high
#print axioms dual_low
#print axioms dual_rank
#print axioms list_dual_involutive
#print axioms list_dual_rank
#print axioms picket_capacity_cases
#print axioms picket_high_capacity_iff
#print axioms picket_low_capacity_iff
#print axioms picket_mixed_capacity_iff
#print axioms bipicket_admissible_iff
#print axioms fork_bipicket_bijection

end LowSquare15
