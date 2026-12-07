import Lean

/- Arithmetic cores of the near-maximal-tail theorem, with the analytical
   gate derivation retained in the companion manuscript. -/
namespace DesaiNearMaximal26

theorem firstGateUnique (d s r : Int)
    (hd : 11 <= d) (hs : 3 <= s) (hS : s <= d-3)
    (hr : 0 <= r) (hR : r <= d+1)
    (hc : r % d = (s-1) % d) : r = s-1 := by
  have hsp : 0 <= s-1 := by omega
  have hsl : s-1 < d := by omega
  rw [Int.emod_eq_of_lt hsp hsl] at hc
  by_cases hh : r < d
  · rw [Int.emod_eq_of_lt hr hh] at hc
    exact hc
  · have h1 : 0 <= r-d := by omega
    have h2 : r-d < d := by omega
    have h3 : (r-d) % d = r % d := by
      rw [Int.sub_emod, Int.emod_self, Int.sub_zero, Int.emod_emod]
    rw [Int.emod_eq_of_lt h1 h2] at h3
    omega

theorem emptyTailFirstGate (d r : Int)
    (hd : 11 <= d) (hr : 0 <= r) (hR : r <= d+1)
    (hc : r % d = (d-1) % d) : r = d-1 := by
  have hsp : 0 <= d-1 := by omega
  have hsl : d-1 < d := by omega
  rw [Int.emod_eq_of_lt hsp hsl] at hc
  by_cases hh : r < d
  · rw [Int.emod_eq_of_lt hr hh] at hc
    exact hc
  · have h1 : 0 <= r-d := by omega
    have h2 : r-d < d := by omega
    have h3 : (r-d) % d = r % d := by
      rw [Int.sub_emod, Int.emod_self, Int.sub_zero, Int.emod_emod]
    rw [Int.emod_eq_of_lt h1 h2] at h3
    omega

theorem firstGateEvenImpossible (d s r M k : Int)
    (hd : 11 <= d) (hdodd : d % 2 = 1)
    (hseven : s % 2 = 0) (hs : 3 <= s) (hS : s <= d-3)
    (hr : 0 <= r) (hR : r <= d+1)
    (hc : r % d = (s-1) % d)
    (hcong : 2*(M+3)-r = (d+1)*k) : False := by
  have huniq := firstGateUnique d s r hd hs hS hr hR hc
  have hm : d+1 = 2*((d+1)/2) := by omega
  rw [hm, Int.mul_assoc] at hcong
  omega

theorem secondGateTwoChoices (d r2 : Int)
    (hd : 11 <= d) (hr : 0 <= r2) (hR : r2 <= 2*(d+2))
    (hc : r2 % d = (d-3) % d) : r2 = d-3 ∨ r2 = 2*d-3 := by
  have hsp : 0 <= d-3 := by omega
  have hsl : d-3 < d := by omega
  rw [Int.emod_eq_of_lt hsp hsl] at hc
  by_cases hlt : r2 < d
  · rw [Int.emod_eq_of_lt hr hlt] at hc
    exact Or.inl hc
  · have h3 : (r2-d) % d = r2 % d := by
      rw [Int.sub_emod, Int.emod_self, Int.sub_zero, Int.emod_emod]
    by_cases hlt2 : r2-d < d
    · have h1 : 0 <= r2-d := by omega
      rw [Int.emod_eq_of_lt h1 hlt2] at h3
      exact Or.inr (by omega)
    · have h4 : (r2-d-d) % d = r2 % d := by
        rw [Int.sub_emod, Int.emod_self, Int.sub_zero, Int.emod_emod, h3]
      have h5 : 0 <= r2-d-d := by omega
      have h6 : r2-d-d < d := by omega
      rw [Int.emod_eq_of_lt h5 h6] at h4
      omega

theorem secondGateImpossible (d r2 k : Int)
    (hd : 11 <= d) (hdodd : d % 2 = 1)
    (hr : 0 <= r2) (hR : r2 <= 2*(d+2))
    (hc : r2 % d = (d-3) % d)
    (hm : 2*r2 = (d+1)*k) : False := by
  have hchoice := secondGateTwoChoices d r2 hd hr hR hc
  let a := (d+1)/2
  have ha : 6 <= a := by omega
  have hda : d+1 = 2*a := by omega
  rw [hda, Int.mul_assoc] at hm
  have heq : r2 = a*k := by omega
  have h1 : 0 < a-4 := by omega
  have h2 : a-4 < a := by omega
  have h3 : 0 < a-5 := by omega
  have h4 : a-5 < a := by omega
  rcases hchoice with h | h
  · have hh : r2 = a+(a-4) := by omega
    have hrem : r2 % a = a-4 := by
      rw [hh, Int.add_emod, Int.emod_self, Int.zero_add, Int.emod_emod, Int.emod_eq_of_lt (by omega : 0 <= a-4) h2]
    rw [heq, Int.mul_emod_right] at hrem
    omega
  · have hh : r2 = 3*a+(a-5) := by omega
    have hrem : r2 % a = a-5 := by
      rw [hh, Int.add_emod, Int.mul_emod_left, Int.zero_add, Int.emod_emod, Int.emod_eq_of_lt (by omega : 0 <= a-5) h4]
    rw [heq, Int.mul_emod_right] at hrem
    omega

#print axioms firstGateUnique
#print axioms emptyTailFirstGate
#print axioms firstGateEvenImpossible
#print axioms secondGateTwoChoices
#print axioms secondGateImpossible
end DesaiNearMaximal26
