import Std

namespace Bimonotone52

def flipN : Nat -> Bool -> Bool
  | 0, s => s
  | n+1, s => !(flipN n s)

theorem flip_add (m n : Nat) (s : Bool) :
    flipN (m+n) s = flipN n (flipN m s) := by
  induction n with
  | zero => rfl
  | succ n ih => simp [flipN, ih]

theorem flip_cancel (n : Nat) (s : Bool) : flipN n (flipN n s) = s := by
  have commute : ∀ (k : Nat) (b : Bool), flipN k (!b) = !(flipN k b) := by
    intro k b
    induction k with
    | zero => rfl
    | succ k ih => simp [flipN, ih]
  induction n with
  | zero => rfl
  | succ n ih => simp [flipN, commute, ih]

def fullGap (l : Nat) (a b : Bool) : Bool := b == flipN (l+1) a

def gapChanges (l : Nat) (a b : Bool) : Nat := l + (if fullGap l a b then 1 else 0)

-- The maximal parity-compatible gap count has the endpoint sign.
theorem gap_endpoint (l : Nat) (a b : Bool) :
    flipN (gapChanges l a b) a = b := by
  unfold gapChanges fullGap
  cases h : flipN l a <;> cases b <;> simp [flipN, h]

def chainChanges (s : Bool) : List (Nat × Bool) -> Nat
  | [] => 0
  | (l,t)::xs => gapChanges l s t + chainChanges t xs

def endSign (s : Bool) : List (Nat × Bool) -> Bool
  | [] => s
  | (_,t)::xs => endSign t xs

-- All interior gaps compose, including arbitrary sign changes and frozen runs.
theorem chain_endpoint (xs : List (Nat × Bool)) (s : Bool) :
    flipN (chainChanges s xs) s = endSign s xs := by
  induction xs generalizing s with
  | nil => rfl
  | cons p xs ih =>
    rcases p with ⟨l,t⟩
    simp [chainChanges, endSign, flip_add, gap_endpoint, ih]

-- Reversal makes the sign at the first ascending selected root equal to the
-- negative-axis cofactor sign. Here v_i has sign flipN(a+i) s (0-based i),
-- and multiplying x^(r-1-i) flips it that many times.
theorem cofactor_axis (a b h i : Nat) (s : Bool)
    (hi : i < 1+a+b+h) :
    flipN ((1+a+b+h)-1-i) (flipN (a+i) s) =
      flipN b (flipN h s) := by
  rw [← flip_add]
  have heq : a+i+((1+a+b+h)-1-i) = a+a+h+b := by omega
  rw [heq, flip_add, flip_add, flip_add, flip_cancel]

-- Common-root cancellation adds exactly the same number of lower (or weakly
-- lower) entries back to both sorted lists. A nonzero reduced secant then
-- guarantees a strict target gap at the appropriate full-cluster extremity.
theorem left_cluster_transfer (aLess bLess i commonLess : Nat)
    (ha : aLess < i) (hb : i ≤ bLess) :
    aLess + commonLess < bLess + commonLess := by omega

theorem right_cluster_transfer (aLe bLe i commonLe : Nat)
    (ha : i ≤ aLe) (hb : bLe < i) :
    bLe + commonLe < aLe + commonLe := by omega

theorem selected_double_orientation (a b : Bool)
    (alt : a ≠ b) (mono : a = true → b = true) :
    a = false ∧ b = true := by
  cases a <;> cases b <;> simp_all

theorem no_three_selected_same_cluster (a b c : Bool)
    (ab : a ≠ b) (bc : b ≠ c)
    (mab : a = true → b = true) (mbc : b = true → c = true) : False := by
  cases a <;> cases b <;> cases c <;> simp_all

#print axioms flip_add
#print axioms flip_cancel
#print axioms gap_endpoint
#print axioms chain_endpoint
#print axioms cofactor_axis
#print axioms left_cluster_transfer
#print axioms right_cluster_transfer
#print axioms selected_double_orientation
#print axioms no_three_selected_same_cluster
end Bimonotone52
