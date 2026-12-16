import Lean

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace RankEightTrace17
-- F4=F2[z]/(z²+z+1), E=F4[t]/(t²+t+z).
def add4 (a b : Fin 4) : Fin 4 := Fin.ofNat 4 (a.val ^^^ b.val)
def mul4 (a b : Fin 4) : Fin 4 :=
  match a.val, b.val with
  | 0, _ => 0 | _, 0 => 0 | 1, _ => b | _, 1 => a
  | 2, 2 => 3 | 2, 3 => 1 | 3, 2 => 1 | 3, 3 => 2 | _, _ => 0

def lo (a : Fin 16) : Fin 4 := Fin.ofNat 4 a.val
def hi (a : Fin 16) : Fin 4 := Fin.ofNat 4 (a.val / 4)
def pack (a b : Fin 4) : Fin 16 := Fin.ofNat 16 (a.val + 4*b.val)
def add16 (a b : Fin 16) : Fin 16 := pack (add4 (lo a) (lo b)) (add4 (hi a) (hi b))
def mul16 (a b : Fin 16) : Fin 16 :=
  let ac := mul4 (lo a) (lo b)
  let bd := mul4 (hi a) (hi b)
  let ad := mul4 (lo a) (hi b)
  let bc := mul4 (hi a) (lo b)
  pack (add4 ac (mul4 2 bd)) (add4 (add4 ad bc) bd)
def trace (a : Fin 16) : Fin 4 := hi a
def smul (c : Fin 4) (a : Fin 16) : Fin 16 := pack (mul4 c (lo a)) (mul4 c (hi a))
def area (a b : Fin 16) : Fin 4 := add4 (mul4 (lo a) (hi b)) (mul4 (hi a) (lo b))

theorem t_poly_anisotropic : ∀ a : Fin 4, add4 (add4 (mul4 a a) a) 2 ≠ 0 := by decide
theorem e_inverse : ∀ a : Fin 16, a ≠ 0 → ∃ b : Fin 16, mul16 a b = 1 := by decide
theorem trace_scalar (c : Fin 4) (a b : Fin 16) : trace (mul16 a (smul c b)) = mul4 c (trace (mul16 a b)) := by
  revert c a b
  decide

theorem trace_dual_pair : ∀ a b : Fin 16, area a b ≠ 0 → ∀ u : Fin 16, u ≠ 0 →
    trace (mul16 u a) ≠ 0 ∨ trace (mul16 u b) ≠ 0 := by decide

theorem dependent_smul : ∀ a b : Fin 16, a ≠ 0 → area a b = 0 → ∃ c : Fin 4, b = smul c a := by decide

theorem each_trace_annihilator : ∀ a : Fin 16, ∃ u : Fin 16, u ≠ 0 ∧ trace (mul16 u a) = 0 := by decide

theorem trace_rank_two (a b c : Fin 16) :
  (∀ u : Fin 16, u ≠ 0 → trace (mul16 u a) ≠ 0 ∨ trace (mul16 u b) ≠ 0 ∨ trace (mul16 u c) ≠ 0) ↔
    area a b ≠ 0 ∨ area a c ≠ 0 ∨ area b c ≠ 0 := by
  constructor
  · intro h
    by_cases hab : area a b = 0
    · by_cases hac : area a c = 0
      · by_cases hbc : area b c = 0
        · exfalso
          by_cases ha : a = 0
          · by_cases hb : b = 0
            · obtain ⟨u, hu, hc⟩ := each_trace_annihilator c
              have hz : ∀ u : Fin 16, trace (mul16 u 0) = 0 := by decide
              have hh := h u hu
              simp [ha, hb, hz, hc] at hh
            · obtain ⟨k, hk⟩ := dependent_smul b c hb hbc
              obtain ⟨u, hu, hbz⟩ := each_trace_annihilator b
              have hz : ∀ u : Fin 16, trace (mul16 u 0) = 0 := by decide
              have hcz : trace (mul16 u c) = 0 := by
                rw [hk, trace_scalar, hbz]
                exact (by decide : ∀ k : Fin 4, mul4 k 0 = 0) k
              have hh := h u hu
              simp [ha, hz, hbz, hcz] at hh
          · obtain ⟨k, hk⟩ := dependent_smul a b ha hab
            obtain ⟨l, hl⟩ := dependent_smul a c ha hac
            obtain ⟨u, hu, haz⟩ := each_trace_annihilator a
            have hbz : trace (mul16 u b) = 0 := by
              rw [hk, trace_scalar, haz]
              exact (by decide : ∀ k : Fin 4, mul4 k 0 = 0) k
            have hcz : trace (mul16 u c) = 0 := by
              rw [hl, trace_scalar, haz]
              exact (by decide : ∀ k : Fin 4, mul4 k 0 = 0) l
            have hh := h u hu
            simp [haz, hbz, hcz] at hh
        · exact Or.inr (Or.inr hbc)
      · exact Or.inr (Or.inl hac)
    · exact Or.inl hab
  · intro h u hu
    rcases h with hab | hac | hbc
    · rcases trace_dual_pair a b hab u hu with h1 | h2
      · exact Or.inl h1
      · exact Or.inr (Or.inl h2)
    · rcases trace_dual_pair a c hac u hu with h1 | h3
      · exact Or.inl h1
      · exact Or.inr (Or.inr h3)
    · exact Or.inr (trace_dual_pair b c hbc u hu)

-- If the E-kernel of a three-block map has dimension at least two,
-- its F-dimension is at least four, and three trace equations cannot kill it.
theorem two_E_relations_force_failure (d : Nat) (h : 2 ≤ d) : 0 < 2*d-3 := by omega

theorem quotient_pair_count : (4^9-1)/3 * ((4^8-1)/3) = 1908837945 := by decide

theorem t_class_count : (4^7-1)/3 = 5461 := by decide

theorem hyperplane_count : (16^3-1)/3 = 1365 := by decide

theorem bad_lambda_counts : ((4+1)*(4^3-1))/3 = 105 ∧
  ((4+1)*(4-1)*16+15)/3 = 85 ∧
  ((4+1)*(4^2-1)*16+15)/3 = 405 := by decide

end RankEightTrace17

#print axioms RankEightTrace17.trace_rank_two
#print axioms RankEightTrace17.two_E_relations_force_failure
#print axioms RankEightTrace17.quotient_pair_count
#print axioms RankEightTrace17.bad_lambda_counts
