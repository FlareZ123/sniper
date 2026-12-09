import SaturatedBurning11

namespace MaxToleranceBurning11
open SaturatedBurning11

/-- The left central point of a run of 2(T+1) heavy vertices must be
    the last point of a full non-heavy-capable tile, of maximum tolerance. -/
theorem left_central_tile (heavy : Nat → Bool) (p T lo k t : Nat)
    (hkt : t < k) (ht : t ≤ T)
    (hl : heavyCount heavy (lo+1) k ≤ t)
    (hr : heavyCount heavy (lo+k) k ≤ t)
    (hlo : lo ≤ p+T) (hhi : p+T < lo+2*k+1)
    (run : ∀ i, p ≤ i → i < p+2*(T+1) → heavy i = true) :
    lo+2*k+1 = p+T+1 ∧ t=T := by
  have hstart : lo < p := by
    by_cases h : lo < p
    · exact h
    · have hprefix := left_endpoint_run_bound heavy lo k t (t+2) hkt hl (by
        intro i hi hj
        apply run i <;> omega)
      omega
  have hend : lo+2*k+1 = p+T+1 := by
    by_cases h : lo+2*k+1 ≤ p+T+1
    · omega
    · by_cases inside : lo+2*k+1 ≤ p+2*(T+1)
      · let ell := lo+2*k+1-p
        have hsuf := right_endpoint_run_bound heavy lo k t ell hkt (by dsimp [ell]; omega) hr (by
          intro i hi hj
          dsimp [ell] at hi
          apply run i <;> omega)
        dsimp [ell] at hsuf
        omega
      · have hinter := interior_run_bound heavy lo k t p (2*(T+1)) (by omega) hl hr (by omega) (by omega) run
        omega
  have hsuf := right_endpoint_run_bound heavy lo k t (T+1) hkt (by omega) hr (by
    intro i hi hj
    apply run i <;> omega)
  exact ⟨hend, by omega⟩

/-- The right central point must begin a maximum-tolerance tile. -/
theorem right_central_tile (heavy : Nat → Bool) (p T lo k t : Nat)
    (hkt : t < k) (ht : t ≤ T)
    (hl : heavyCount heavy (lo+1) k ≤ t)
    (hr : heavyCount heavy (lo+k) k ≤ t)
    (hlo : lo ≤ p+T+1) (hhi : p+T+1 < lo+2*k+1)
    (run : ∀ i, p ≤ i → i < p+2*(T+1) → heavy i = true) :
    lo = p+T+1 ∧ t=T := by
  have hend : p+2*(T+1) < lo+2*k+1 := by
    by_cases h : p+2*(T+1) < lo+2*k+1
    · exact h
    · have hsuf := right_endpoint_run_bound heavy lo k t (t+2) hkt (by omega) hr (by
        intro i hi hj
        apply run i <;> omega)
      omega
  have hstart : lo = p+T+1 := by
    by_cases h : p+T+1 ≤ lo
    · omega
    · by_cases inside : p ≤ lo
      · let ell := p+2*(T+1)-lo
        have hpre := left_endpoint_run_bound heavy lo k t ell hkt hl (by
          intro i hi hj
          dsimp [ell] at hj
          apply run i <;> omega)
        dsimp [ell] at hpre
        omega
      · have hinter := interior_run_bound heavy lo k t p (2*(T+1)) (by omega) hl hr (by omega) (by omega) run
        omega
  have hpre := left_endpoint_run_bound heavy lo k t (T+1) hkt hl (by
    intro i hi hj
    apply run i <;> omega)
  exact ⟨hstart, by omega⟩

/-- An even bin cannot consist of just one odd tile. -/
theorem even_bin_ne_single (k z : Nat) (h : z%2=0) : z ≠ 2*k+1 := by omega

/-- The cardinality constraint for maximum-tolerance slots is tight. -/
theorem maximum_slot_counts (fillers variables available used : Nat)
    (hmin : fillers+2*variables ≤ used) (hcap : used ≤ available)
    (heq : available=fillers+2*variables) : used=available := by omega

/-- Equality of high-slot volume and core volume leaves no room for any
    positive-length lower-tolerance tile. -/
theorem no_lower_volume (high lower core : Nat)
    (h : high=core) (hcover : high+lower=core) : lower=0 := by omega

/-- A target sum in the middle range cannot use two source items from the
    same separated range. -/
theorem separated_pair_left (C x y z : Nat) (hx : x<C) (hy : y<C) :
    (C+x)+(C+y) ≠ 4*C+z := by omega

theorem separated_pair_right (C x y z : Nat) (hz : z<C) (hC : 0<C) :
    (3*C+x)+(3*C+y) ≠ 4*C+z := by omega

theorem separated_pair_cross (C x y z : Nat) :
    (2*(C+x)+1)+(2*(3*C+y)+1)=2*(4*C+z)+2 ↔ x+y=z := by omega

/-- The sum of the low-index odd lengths beginning at K. -/
def oddsFrom (K : Nat) : Nat → Nat
  | 0 => 0
  | n+1 => oddsFrom K n + (2*(K+n)+1)

theorem odds_from_difference (K n : Nat) : oddsFrom K n + K*K = (K+n)*(K+n) := by
  induction n with
  | zero => simp [oddsFrom]
  | succ n ih =>
    change oddsFrom K n + (2*(K+n)+1) + K*K = (K+n+1)*(K+n+1)
    rw [Nat.add_mul, Nat.mul_add, Nat.mul_add, Nat.one_mul, Nat.mul_one]
    omega

#print axioms left_central_tile
#print axioms right_central_tile
#print axioms even_bin_ne_single
#print axioms maximum_slot_counts
#print axioms no_lower_volume
#print axioms separated_pair_left
#print axioms separated_pair_right
#print axioms separated_pair_cross
#print axioms odds_from_difference
end MaxToleranceBurning11
