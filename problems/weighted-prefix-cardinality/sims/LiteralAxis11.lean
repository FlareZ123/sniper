import Std.Tactic

-- Pure arithmetic supporting the dyadic-payment lemma. The dyadic grouping
-- and UD defect/norm inputs are proved or cited in the companion manuscript.
theorem payWithDoubles (c u n : Nat) (h : c ≤ u + 2*n)
    (hp : u = 0 → c % 2 = 0) :
    ∃ z x : Nat, z ≤ u ∧ x ≤ n ∧ c = z + 2*x := by
  by_cases hcu : c ≤ u
  · exact ⟨c, 0, hcu, Nat.zero_le _, by simp⟩
  · by_cases he : (c-u)%2 = 0
    · refine ⟨u, (c-u)/2, Nat.le_refl _, ?_, ?_⟩ <;> omega
    · have hu : 0 < u := by
        by_cases hzero : u=0
        · have hh := hp hzero
          omega
        · omega
      refine ⟨u-1, (c-(u-1))/2, ?_, ?_, ?_⟩ <;> omega

theorem lowerUnitIff (s unit x : Nat) (hx : x ≤ s)
    (hx0 : x=0 ∨ unit ≤ x) :
    unit ≤ 3*s-2*x ↔ unit ≤ 3*s := by omega

theorem parityFailureOnlyOne (s unit c : Nat) (_hu : 0<unit)
    (h : c*unit ≤ 3*s+2*unit) (hl : 3*s<unit)
    (ho : c%2=1) : c=1 := by
  by_cases hc : c=1
  · exact hc
  · have h3 : 3 ≤ c := by omega
    have hm := Nat.mul_le_mul_right unit h3
    omega

-- All numbers can be expressed in a common integer mass denominator.
theorem reserveGap (delta d r a : Nat) (hd : 4*d≤delta)
    (hr : 32*r≤3*delta) (ha : 16*a≤delta) :
    delta≤2*(delta-d-r-a) := by omega

#print axioms payWithDoubles
#print axioms lowerUnitIff
#print axioms parityFailureOnlyOne
#print axioms reserveGap
