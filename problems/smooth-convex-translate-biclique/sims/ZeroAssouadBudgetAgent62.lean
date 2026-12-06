import ZeroAssouadAgent62

namespace SmoothTranslateAgent62

/-- Keeping the same slope codes and enlarging the intercept/point grid
    reaches every larger vertex budget, without using disconnected copies. -/
theorem arbitrary_budget (n W q : Nat) (hW : 0 < W) (hq : 0 < q)
    (hn : 3*W*q*q ≤ n) :
    let T := 3*q*q
    let W' := n/T
    W ≤ W' ∧ 3*W'*q*q ≤ n ∧ n*q ≤ 6*(W'*q*q*q) := by
  dsimp
  have hp : 0 < 3*q*q := Nat.mul_pos (Nat.mul_pos (by decide) hq) hq
  have h0 : W*(3*q*q) ≤ n := by
    simpa [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using hn
  have h1 : W ≤ n/(3*q*q) := (Nat.le_div_iff_mul_le hp).mpr h0
  have hT : 3*q*q ≤ n := by
    have hh := Nat.mul_le_mul_right (3*q*q) (show 1 ≤ W by omega)
    simp at hh
    omega
  have h := replication_vertices n (3*q*q) hp hT
  refine ⟨h1,?_,?_⟩
  · simpa [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using h.2
  · have hh := Nat.mul_le_mul_right q h.1
    have he : 2 * (3*q*q*(n/(3*q*q))) * q = 6 * (n/(3*q*q)*q*q*q) := by
      calc
        2 * (3*q*q*(n/(3*q*q))) * q = (2*3)*(n/(3*q*q)*q*q*q) := by ac_rfl
        _ = _ := rfl
    exact he ▸ hh

theorem mixed_radix_any_budget (bs : List Nat)
    (hb : ∀ b ∈ bs, 2 ≤ b) (n D : Nat)
    (hn : 3*(width bs)*(2^bs.length)*(2^bs.length) ≤ n)
    (cs : WeightedCover)
    (hc : ∀ e ∈ sparseWitnesses (codes bs) (n/(3*(2^bs.length)*(2^bs.length))) (2^bs.length),
      D ≤ coverage cs e) :
    D*(n*(2^bs.length)) ≤ 6*coverCost cs := by
  let q := 2^bs.length
  have hq : 0 < q := Nat.pow_pos (by decide)
  have hw := width_pos bs hb
  have h := arbitrary_budget n (width bs) q hw hq hn
  dsimp at h
  let W' := n/(3*q*q)
  have hbound : ∀ a ∈ codes bs, a < W' := by
    intro a ha
    exact Nat.lt_of_lt_of_le (codes_bound bs hb a ha) h.1
  have hlow := sparse_fractional_lower (codes bs) W' q D
    (codes_nodup bs hb) hbound (codes_length bs) cs hc
  change D*(n*q) ≤ 6*coverCost cs
  have hscale := Nat.mul_le_mul_left D h.2.2
  have hcost := Nat.mul_le_mul_left 6 hlow
  have he : D*(6*(W'*q*q*q)) = 6*(D*(W'*q*q*q)) := by ac_rfl
  rw [he] at hscale
  exact Nat.le_trans hscale hcost

#print axioms arbitrary_budget
#print axioms mixed_radix_any_budget

end SmoothTranslateAgent62
