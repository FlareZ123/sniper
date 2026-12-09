import Std

set_option maxHeartbeats 0
namespace FortPath11

-- A rational packing can be scaled to equally weighted labels. All counts
-- below are literal label counts, with multiplicity allowed in the list.
def wt {α : Type} : List α → (α → Bool) → Int
  | [], _ => 0
  | x :: xs, p => (if p x then 1 else 0) + wt xs p

def uni {α : Type} (p q : α → Bool) : α → Bool := fun x => p x || q x
def inter {α : Type} (p q : α → Bool) : α → Bool := fun x => p x && q x
def diff {α : Type} (p q : α → Bool) : α → Bool := fun x => p x && !q x

theorem wt_union_diff {α : Type} (xs : List α) (p q : α → Bool) :
    wt xs (uni p q) = wt xs p + wt xs (diff q p) := by
  induction xs with
  | nil => simp [wt]
  | cons x xs ih =>
    cases hp : p x <;> cases hq : q x <;> simp [wt, uni, diff, hp, hq] at * <;> omega

theorem wt_triangle {α : Type} (xs : List α) (p q r : α → Bool) :
    wt xs (diff p r) ≤ wt xs (diff p q) + wt xs (diff q r) := by
  induction xs with
  | nil => simp [wt]
  | cons x xs ih =>
    cases hp : p x <;> cases hq : q x <;> cases hr : r x <;>
      simp [wt, diff, hp, hq, hr] at * <;> omega

theorem wt_union_step {α : Type} (xs : List α) (p q r : α → Bool) :
    wt xs (uni p r) ≤ wt xs (uni p q) + wt xs (diff r q) := by
  induction xs with
  | nil => simp [wt]
  | cons x xs ih =>
    cases hp : p x <;> cases hq : q x <;> cases hr : r x <;>
      simp [wt, uni, diff, hp, hq, hr] at * <;> omega

theorem wt_disjoint_le {α : Type} (xs : List α) (p q : α → Bool)
    (h : ∀ x ∈ xs, (p x && q x) = false) :
    wt xs p + wt xs q ≤ (xs.length : Int) := by
  induction xs with
  | nil => simp [wt]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    cases hp : p x <;> cases hq : q x <;>
      simp [wt, hp, hq] at hx ⊢ <;> omega

theorem wt_inter_le_diff {α : Type} (xs : List α) (p q r : α → Bool)
    (h : ∀ x ∈ xs, (q x && r x) = false) :
    wt xs (inter p r) ≤ wt xs (diff p q) := by
  induction xs with
  | nil => simp [wt]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    cases hp : p x <;> cases hq : q x <;> cases hr : r x <;>
      simp [wt, inter, diff, hp, hq, hr] at hx ⊢ <;> omega

theorem wt_diff_self {α : Type} (xs : List α) (p : α → Bool) : wt xs (diff p p) = 0 := by
  induction xs with
  | nil => simp [wt]
  | cons x xs ih => cases hp : p x <;> simp [wt, diff, hp, ih]

theorem uni_comm_wt {α : Type} (xs : List α) (p q : α → Bool) :
    wt xs (uni p q) = wt xs (uni q p) := by
  induction xs with
  | nil => simp [wt]
  | cons x xs ih => cases hp : p x <;> cases hq : q x <;> simp [wt, uni, hp, hq, ih]

-- If there is an intervening zero set of sufficient size, the union of
-- the two even-index zero sets has capacity at most D.
theorem twoStep {α : Type} (xs : List α) (z : Nat → α → Bool) (D : Int) (L i : Nat)
    (hi : i + 2 ≤ L)
    (hsize : ∀ j ≤ L, (xs.length : Int) - D ≤ wt xs (z j))
    (hdisj : ∀ j < L, ∀ x ∈ xs, (z j x && z (j+1) x) = false) :
    wt xs (uni (z i) (z (i+2))) ≤ D := by
  have h : ∀ x ∈ xs, (uni (z i) (z (i+2)) x && z (i+1) x) = false := by
    intro x hx
    have h1 := hdisj i (by omega) x hx
    have h2 := hdisj (i+1) (by omega) x hx
    cases a : z i x <;> cases b : z (i+1) x <;> cases c : z (i+2) x <;>
      simp [uni, a, b, c] at h1 h2 ⊢
  have hd := wt_disjoint_le xs (uni (z i) (z (i+2))) (z (i+1)) h
  have hs := hsize (i+1) (by omega)
  omega

theorem even_endpoint_bound {α : Type} (xs : List α) (z : Nat → α → Bool)
    (D : Int) (L k : Nat) (hk : 0 < k) (hL : 2*k ≤ L)
    (hsize : ∀ j ≤ L, (xs.length : Int) - D ≤ wt xs (z j))
    (hdisj : ∀ j < L, ∀ x ∈ xs, (z j x && z (j+1) x) = false) :
    wt xs (uni (z 0) (z (2*k))) ≤ (xs.length : Int) - D + (k : Int) * (2*D - (xs.length : Int)) := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h0 : k = 0
    · subst k
      have hh := twoStep xs z D L 0 (by omega) hsize hdisj
      simp at hh ⊢
      omega
    · have hprev := ih (by omega) (by omega)
      have hn := twoStep xs z D L (2*k) (by omega) hsize hdisj
      have hs := hsize (2*k) (by omega)
      have he := wt_union_diff xs (z (2*k)) (z (2*k+2))
      have hstep := wt_union_step xs (z 0) (z (2*k)) (z (2*k+2))
      have hm : 2 * (k+1) = 2*k+2 := by omega
      rw [hm]
      simp only [Int.natCast_succ, Int.add_mul, Int.one_mul]
      omega

theorem even_difference_bound {α : Type} (xs : List α) (z : Nat → α → Bool)
    (D : Int) (L k : Nat) (hL : 2*k ≤ L)
    (hsize : ∀ j ≤ L, (xs.length : Int) - D ≤ wt xs (z j))
    (hdisj : ∀ j < L, ∀ x ∈ xs, (z j x && z (j+1) x) = false) :
    wt xs (diff (z 0) (z (2*k))) ≤ (k : Int) * (2*D - (xs.length : Int)) := by
  induction k with
  | zero => simp [wt_diff_self]
  | succ k ih =>
    have hprev := ih (by omega)
    have hn := twoStep xs z D L (2*k) (by omega) hsize hdisj
    have hs := hsize (2*k+2) (by omega)
    have he := wt_union_diff xs (z (2*k+2)) (z (2*k))
    have hc := uni_comm_wt xs (z (2*k)) (z (2*k+2))
    have ht := wt_triangle xs (z 0) (z (2*k)) (z (2*k+2))
    have hm : 2 * (k+1) = 2*k+2 := by omega
    rw [hm]
    simp only [Int.natCast_succ, Int.add_mul, Int.one_mul]
    omega

theorem odd_endpoint_bound {α : Type} (xs : List α) (z : Nat → α → Bool)
    (D : Int) (L k : Nat) (hL : 2*k+1 ≤ L)
    (hsize : ∀ j ≤ L, (xs.length : Int) - D ≤ wt xs (z j))
    (hdisj : ∀ j < L, ∀ x ∈ xs, (z j x && z (j+1) x) = false) :
    wt xs (inter (z 0) (z (2*k+1))) ≤ (k : Int) * (2*D - (xs.length : Int)) := by
  have ht := even_difference_bound xs z D L k (by omega) hsize hdisj
  have he := wt_inter_le_diff xs (z 0) (z (2*k)) (z (2*k+1)) (hdisj (2*k) (by omega))
  omega

#print axioms even_endpoint_bound
#print axioms odd_endpoint_bound
end FortPath11
