import Std

namespace AsymmetricResilience99

-- A constant-propagation lemma requiring no structure on the value type.
theorem interval_constant {α : Type} (f : Int → α) (lo hi : Int)
    (step : ∀ i : Int, lo ≤ i → i < hi → f i = f (i+1)) :
    ∀ i : Int, lo ≤ i → i ≤ hi → f i = f lo := by
  have aux : ∀ k : Nat, lo+(k:Int) ≤ hi → f (lo+(k:Int)) = f lo := by
    intro k
    induction k with
    | zero => intro _; simp
    | succ k ih =>
      intro hk
      have h := ih (by omega)
      have hs := step (lo+(k:Int)) (by omega) (by omega)
      have e : lo+(↑(k+1):Int) = lo+(k:Int)+1 := by omega
      rw [e, ← hs, h]
  intro i hl hh
  let k := (i-lo).toNat
  have e : lo+(k:Int) = i := by dsimp [k]; omega
  rw [← e]
  exact aux k (by omega)

def inJ (r i : Int) : Prop := -r ≤ i ∧ i ≤ r-1

theorem step_pos {α : Type} (r a : Int) (U V : Int → α) (A : Int → Prop)
    (ha : 0 ≤ a ∧ a+1 ≤ r) (ha0 : A a) (ha1 : A (a+1))
    (edge : ∀ i k, inJ r i → inJ r k → A (k-i) → U i = V k) :
    ∀ i, -r ≤ i → i < r-1-a → U i = U (i+1) := by
  intro i hlo hhi
  have h1 := edge i (i+a+1) (by unfold inJ; omega) (by unfold inJ; omega) (by
    have e : i+a+1-i = a+1 := by omega
    rw [e]; exact ha1)
  have h2 := edge (i+1) (i+a+1) (by unfold inJ; omega) (by unfold inJ; omega) (by
    have e : i+a+1-(i+1) = a := by omega
    rw [e]; exact ha0)
  exact h1.trans h2.symm

theorem step_neg {α : Type} (r b : Int) (U V : Int → α) (A : Int → Prop)
    (hb : -r ≤ b ∧ b+1 ≤ 0) (hb0 : A b) (hb1 : A (b+1))
    (edge : ∀ i k, inJ r i → inJ r k → A (k-i) → U i = V k) :
    ∀ i, -r-b-1 ≤ i → i < r-1 → U i = U (i+1) := by
  intro i hlo hhi
  have h1 := edge i (i+b+1) (by unfold inJ; omega) (by unfold inJ; omega) (by
    have e : i+b+1-i = b+1 := by omega
    rw [e]; exact hb1)
  have h2 := edge (i+1) (i+b+1) (by unfold inJ; omega) (by unfold inJ; omega) (by
    have e : i+b+1-(i+1) = b := by omega
    rw [e]; exact hb0)
  exact h1.trans h2.symm

-- Complete graph-equality implication once the two adjacent pairs are available.
theorem one_deleted_two_pairs {α : Type} (r a b : Int) (U V : Int → α) (A : Int → Prop)
    (hr : 1 ≤ r) (ha : 0 ≤ a ∧ a+1 ≤ r) (hb : -r ≤ b ∧ b+1 ≤ 0)
    (ha0 : A a) (ha1 : A (a+1)) (hb0 : A b) (hb1 : A (b+1))
    (edge : ∀ i k, inJ r i → inJ r k → A (k-i) → U i = V k)
    (neighbor : ∀ k, inJ r k → ∃ i, inJ r i ∧ A (k-i)) :
    (∀ i, inJ r i → U i = U (-r)) ∧ (∀ k, inJ r k → V k = U (-r)) := by
  have hU : ∀ i, inJ r i → U i = U (-r) := by
    intro i hi
    apply interval_constant U (-r) (r-1) _ i hi.1 hi.2
    intro j hjl hjh
    by_cases h : j < r-1-a
    · exact step_pos r a U V A ha ha0 ha1 edge j hjl h
    · exact step_neg r b U V A hb hb0 hb1 edge j (by omega) hjh
  refine ⟨hU, ?_⟩
  intro k hk
  obtain ⟨i, hi, hai⟩ := neighbor k hk
  exact (edge i k hi hk hai).symm.trans (hU i hi)

-- Complete graph-equality implication for one nonnegative adjacent pair
-- and a negative bridge difference. Reflection handles the opposite case.
theorem one_deleted_single_pair {α : Type} (r a b : Int) (U V : Int → α) (A : Int → Prop)
    (hr : 1 ≤ r) (ha : 0 ≤ a ∧ a+1 ≤ r) (hb : 1 ≤ b) (hab : a+b ≤ r)
    (ha0 : A a) (ha1 : A (a+1)) (hb0 : A (-b))
    (edge : ∀ i k, inJ r i → inJ r k → A (k-i) → U i = V k) :
    (∀ i, inJ r i → U i = U (-r)) ∧ (∀ k, inJ r k → V k = U (-r)) := by
  have hUmain : ∀ i, -r ≤ i → i ≤ r-1-a → U i = U (-r) :=
    interval_constant U (-r) (r-1-a) (step_pos r a U V A ha ha0 ha1 edge)
  have hVmain : ∀ k, -r+a ≤ k → k ≤ r-1 → V k = U (-r) := by
    intro k hkl hkh
    have e : k-(k-a) = a := by omega
    have h := edge (k-a) k (by unfold inJ; omega) (by unfold inJ; omega) (by rw [e]; exact ha0)
    exact h.symm.trans (hUmain (k-a) (by omega) (by omega))
  have hU : ∀ i, inJ r i → U i = U (-r) := by
    intro i hi
    have hil := hi.1; have hih := hi.2
    by_cases h : i ≤ r-1-a
    · exact hUmain i hil h
    · have e : i-b-i = -b := by omega
      have he := edge i (i-b) hi (by unfold inJ; omega) (by rw [e]; exact hb0)
      exact he.trans (hVmain (i-b) (by omega) (by omega))
  refine ⟨hU, ?_⟩
  intro k hk
  have hkl := hk.1; have hkh := hk.2
  by_cases h : -r+a ≤ k
  · exact hVmain k h hkh
  · have e : k-(k+b) = -b := by omega
    have he := edge (k+b) k (by unfold inJ; omega) hk (by rw [e]; exact hb0)
    exact he.symm.trans (hUmain (k+b) (by omega) (by omega))

theorem single_pair_count (r a b m : Int) (hm : m ≥ r+2)
    (hcount : 2*m ≤ 3*r-b-a+4) : a+b ≤ r := by omega

theorem asymmetric_parameters (r t1 t2 t3 : Int)
    (ht : 0 ≤ t3 ∧ t3 ≤ t2 ∧ t2 ≤ t1)
    (hr1 : r ≥ 2*t1+1) (hr2 : r ≥ t1+2*t2+1) :
    r > t1+t2+t3 ∧ 2*r ≥ 3*t1+t2+t3+2 := by omega

theorem asymmetric_center (r t1 t2 d i : Int)
    (ht : 0 ≤ t2 ∧ t2 ≤ t1) (hr : r ≥ t1+2*t2+1)
    (hd : 1 ≤ d ∧ d ≤ t1+1) (hmid : -r ≤ 2*i+d ∧ 2*i+d ≤ r) :
    2*r+1-d-max 0 (-i-d)-max 0 i > t1+3*t2 := by omega

theorem asymmetric_good_count (r t1 t2 t3 d k u v w : Int)
    (hs : 2*r ≥ 3*t1+t2+t3+2) (hd : d+k ≤ t1+2)
    (hw : w ≤ t1) (huvw : u+v+w ≤ t1+t2+t3) :
    2*r+1-d-2*w-k > u+v := by omega

theorem equal_boundary_center (r t d i : Int)
    (ht : t ≥ 2) (hr : r = 3*t) (hd : 1 ≤ d ∧ d ≤ t+1)
    (hmid : -r ≤ 2*i+d ∧ 2*i+d ≤ r) :
    2*r+1-d-max 0 (-i-d)-max 0 i > 4*t := by omega

theorem equal_boundary_good (t d k : Int)
    (ht : t ≥ 2) (h : d+k ≤ t+2) : 6*t+1-d-2*t-k > 2*t := by omega

theorem no_outside_edge (t i j : Int) (ht : t ≥ 2)
    (hi : i ≥ 2*t-1) (hj : j ≥ 2*t-1) : i+j+1 > 3*t := by omega

theorem raw_count (r d i : Int)
    (hi : -r ≤ i ∧ i ≤ r-d) (hd : 1 ≤ d ∧ d ≤ r) :
    2*r+1-d-max 0 (-i-d)-max 0 i ≥ r+1 := by omega

theorem same_sign_common (r d i j : Int)
    (hd : 1 ≤ d ∧ d ≤ r)
    (hi : -r ≤ i ∧ i ≤ r-d) (hj : -r ≤ j ∧ j ≤ r-d)
    (hsg : (2*i+d < 0 ∧ 2*j+d < 0) ∨ (2*i+d ≥ 0 ∧ 2*j+d ≥ 0)) :
    2*r+1-d-max 0 (max (-i-d) (-j-d))-max 0 (max i j) ≥ r+1 := by omega

theorem opposite_common (r d i j t : Int)
    (hd : d ≥ 1) (hi : 2*i+d < 0) (hj : 2*j+d ≥ 0)
    (hgap : j-i ≤ 2*t+1) :
    2*r+1-d-max 0 (max (-i-d) (-j-d))-max 0 (max i j) ≥ 2*r+1-d-2*t := by omega

theorem two_part_bridge (r t u q d : Int)
    (hr : r ≥ 2*t+u+q) (hd : d ≤ 2*q) :
    2*r+1-d-4*t-2*u ≥ 1 := by omega

theorem two_part_degree (r t u q : Int) (hr : r ≥ 2*t+u+q) :
    r+1-2*t-u ≥ q+1 := by omega

#print axioms interval_constant
#print axioms step_pos
#print axioms step_neg
#print axioms one_deleted_two_pairs
#print axioms one_deleted_single_pair
#print axioms single_pair_count
#print axioms asymmetric_parameters
#print axioms asymmetric_center
#print axioms asymmetric_good_count
#print axioms equal_boundary_center
#print axioms equal_boundary_good
#print axioms no_outside_edge
#print axioms raw_count
#print axioms same_sign_common
#print axioms opposite_common
#print axioms two_part_bridge
#print axioms two_part_degree

end AsymmetricResilience99
