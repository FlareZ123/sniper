import Std

set_option warningAsError true

namespace AsymmetricRank145

-- All inequalities below are exact integer cross-multiplications.
theorem order_lower (r n : Int) (hr : 1000 <= r)
    (hn : 3*r*r - 9*r - 2 <= 2*n) : 149*r*r <= 100*n := by
  have h : 0 <= r * (r - 1000) := Int.mul_nonneg (by omega) (by omega)
  rw [Int.mul_sub, Int.mul_comm r 1000] at h
  simp only [Int.mul_assoc] at hn ⊢
  omega

theorem bad_count (r k : Int) (hr : 1000 <= r)
    (h : 9*k*r < 2*r*r + 6*r + 4) : 4*k < r := by
  apply Classical.byContradiction
  intro hn
  have hm : 0 <= (4*k-r)*r := Int.mul_nonneg (by omega) (by omega)
  have hq : 0 <= (r-1000)*r := Int.mul_nonneg (by omega) (by omega)
  simp only [Int.sub_mul, Int.mul_assoc] at hm hq h
  omega

theorem top_count (r k l : Int) (hr : 1000 <= r) (hk : 4*k < r)
    (hl : 2*(l-1) <= k+1) : 100*(l-1) <= 13*r := by omega

theorem low_pair_capacity (r k a s : Int) (hr : 1000 <= r)
    (hk : 4*k < r) (ha : 200*a >= 173*r) (hs : 10*s <= 3*r) :
    a >= 2*s+k+2 := by omega

theorem high_pair_capacity (r a s : Int) (hr : 1000 <= r)
    (ha : 600*a >= 469*r) (hs : 5*s <= 2*r) : a >= s+2 := by omega

theorem common_neighbour_capacity (a s k l h : Int)
    (ha : a >= 2*s+k+2) (hl : l+h=k+3) :
    a-2*s-(l-1) >= h := by omega

theorem low_retention_constants :
    (149*8*499*5 : Int) > (100*499*5 + 375*100*8*5 + 3*100*8*499) := by decide

theorem high_retention_constants :
    (149*599*20 : Int) > (500*100*20 + 3*100*599 + 10*100*599) := by decide

theorem low_loss_square_margin : (3*34*400 : Int) > 3*10*25*50 + 9*10*25 := by decide

theorem high_loss_square_margin : (2*149*100 : Int) > 5*100*54 := by decide

theorem larger_part_no_surplus (a pSmall pLarge pOther : Int)
    (_hs : 0 <= pSmall) (hl : 0 <= pLarge) (_ho : 0 <= pOther)
    (hp : pSmall+pLarge+pOther=1)
    (hbalance : a+1+pLarge <= a+pSmall+pOther) : pLarge=0 := by omega

theorem packed_three_impossible (v : Int) (hv : 2 < v)
    (hbalance : 2*(v-2) <= v-2) : False := by omega

-- Greedy distinct choices from separate candidate lists. The supplied
-- lower bound only concerns their cardinalities, not a common reservoir.
theorem fresh_of_length {α : Type} [DecidableEq α] (c used : List α)
    (hn : c.Nodup) (h : used.length < c.length) :
    ∃ x, x ∈ c ∧ x ∉ used := by
  apply Classical.byContradiction
  intro hnone
  have hsub : c.Subset used := by
    intro x hx
    apply Classical.byContradiction
    intro hx'
    exact hnone ⟨x, hx, hx'⟩
  have hc : c.length <= used.length := List.Nodup.length_le_of_subset hn hsub
  omega

theorem distinct_choices {α : Type} [DecidableEq α] (cs : List (List α))
    (used : List α) (hu : used.Nodup)
    (hc : ∀ c ∈ cs, c.Nodup ∧ cs.length + used.length <= c.length) :
    ∃ out : List α, out.length = cs.length ∧ (out ++ used).Nodup ∧
      (∀ i : Nat, ∀ h1 : i < out.length, ∀ h2 : i < cs.length, out[i] ∈ cs[i]) := by
  induction cs generalizing used with
  | nil => exact ⟨[], rfl, hu, by simp⟩
  | cons c cs ih =>
    have hhead := hc c (by simp)
    obtain ⟨x, hx, hxu⟩ := fresh_of_length c used hhead.1 (by simp at hhead; omega)
    have hu' : (x :: used).Nodup := List.nodup_cons.mpr ⟨hxu, hu⟩
    have hc' : ∀ d ∈ cs, d.Nodup ∧ cs.length + (x :: used).length <= d.length := by
      intro d hd
      have hh := hc d (by simp [hd])
      simp only [List.length_cons] at hh ⊢
      exact ⟨hh.1, by omega⟩
    obtain ⟨out, hout, hnd, hmem⟩ := ih (x :: used) hu' hc'
    have hnew : ((x :: out) ++ used).Nodup := by
      have hp : (out ++ x :: used).Perm (x :: out ++ used) := List.perm_middle
      exact hp.nodup hnd
    refine ⟨x :: out, by simp [hout], hnew, ?_⟩
    intro i h1 h2
    cases i with
    | zero => simpa using hx
    | succ i =>
      simpa using hmem i (by simp at h1; omega) (by simp at h2; omega)

#print axioms order_lower
#print axioms bad_count
#print axioms top_count
#print axioms low_pair_capacity
#print axioms high_pair_capacity
#print axioms common_neighbour_capacity
#print axioms low_retention_constants
#print axioms high_retention_constants
#print axioms low_loss_square_margin
#print axioms high_loss_square_margin
#print axioms larger_part_no_surplus
#print axioms packed_three_impossible
#print axioms fresh_of_length
#print axioms distinct_choices
end AsymmetricRank145
