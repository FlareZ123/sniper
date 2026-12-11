import Std

/-! Rational polynomial certificates for the exact-size greedy matching proof.
These are scalar certificates, not a formalization of the probability argument. -/
namespace GreedyVariance33

def poly (x : Rat) : Rat := 36*x^6 - 6656*x^4 + 22528*x^3 + 16384*x^2 + 7077888

theorem interval0 (x : Rat) (ha : 0 ≤ x) (hb : x ≤ 8) : 0 ≤ poly x := by
  have hA : 0 ≤ x - 0 := by grind
  have hB : 0 ≤ 8 - x := by grind
  have heq : (8 : Rat)^6 * poly x = 7077888*(x-0)^0*(8-x)^6 + 42467328*(x-0)^1*(8-x)^5 + 107216896*(x-0)^2*(8-x)^4 + 157286400*(x-0)^3*(8-x)^3 + 119799808*(x-0)^4*(8-x)^2 + 26738688*(x-0)^5*(8-x)^1 + 1835008*(x-0)^6*(8-x)^0 := by
    unfold poly
    grind
  have h0 : 0 ≤ (7077888 : Rat)*(x-0)^0*(8-x)^6 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h1 : 0 ≤ (42467328 : Rat)*(x-0)^1*(8-x)^5 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h2 : 0 ≤ (107216896 : Rat)*(x-0)^2*(8-x)^4 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h3 : 0 ≤ (157286400 : Rat)*(x-0)^3*(8-x)^3 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h4 : 0 ≤ (119799808 : Rat)*(x-0)^4*(8-x)^2 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h5 : 0 ≤ (26738688 : Rat)*(x-0)^5*(8-x)^1 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h6 : 0 ≤ (1835008 : Rat)*(x-0)^6*(8-x)^0 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have hp : 0 ≤ (8 : Rat)^6 * poly x := by
    rw [heq]
    exact Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (h0) h1) h2) h3) h4) h5) h6
  apply Rat.le_of_mul_le_mul_left (c := (8 : Rat)^6)
  · simpa using hp
  · decide

theorem interval1 (x : Rat) (ha : 8 ≤ x) (hb : x ≤ 9) : 0 ≤ poly x := by
  have hA : 0 ≤ x - 8 := by grind
  have hB : 0 ≤ 9 - x := by grind
  have heq : (1 : Rat)^6 * poly x = 1835008*(x-8)^0*(9-x)^6 + 9043968*(x-8)^1*(9-x)^5 + 17907712*(x-8)^2*(9-x)^4 + 18069504*(x-8)^3*(9-x)^3 + 9704704*(x-8)^4*(9-x)^2 + 2623680*(x-8)^5*(9-x)^1 + 289764*(x-8)^6*(9-x)^0 := by
    unfold poly
    grind
  have h0 : 0 ≤ (1835008 : Rat)*(x-8)^0*(9-x)^6 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h1 : 0 ≤ (9043968 : Rat)*(x-8)^1*(9-x)^5 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h2 : 0 ≤ (17907712 : Rat)*(x-8)^2*(9-x)^4 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h3 : 0 ≤ (18069504 : Rat)*(x-8)^3*(9-x)^3 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h4 : 0 ≤ (9704704 : Rat)*(x-8)^4*(9-x)^2 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h5 : 0 ≤ (2623680 : Rat)*(x-8)^5*(9-x)^1 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h6 : 0 ≤ (289764 : Rat)*(x-8)^6*(9-x)^0 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have hp : 0 ≤ (1 : Rat)^6 * poly x := by
    rw [heq]
    exact Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (h0) h1) h2) h3) h4) h5) h6
  apply Rat.le_of_mul_le_mul_left (c := (1 : Rat)^6)
  · simpa using hp
  · decide

theorem interval2 (x : Rat) (ha : 9 ≤ x) (hb : x ≤ 10) : 0 ≤ poly x := by
  have hA : 0 ≤ x - 9 := by grind
  have hB : 0 ≤ 10 - x := by grind
  have heq : (1 : Rat)^6 * poly x = 289764*(x-9)^0*(10-x)^6 + 853488*(x-9)^1*(10-x)^5 + 853744*(x-9)^2*(10-x)^4 + 983168*(x-9)^3*(10-x)^3 + 2052544*(x-9)^4*(10-x)^2 + 2043648*(x-9)^5*(10-x)^1 + 684288*(x-9)^6*(10-x)^0 := by
    unfold poly
    grind
  have h0 : 0 ≤ (289764 : Rat)*(x-9)^0*(10-x)^6 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h1 : 0 ≤ (853488 : Rat)*(x-9)^1*(10-x)^5 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h2 : 0 ≤ (853744 : Rat)*(x-9)^2*(10-x)^4 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h3 : 0 ≤ (983168 : Rat)*(x-9)^3*(10-x)^3 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h4 : 0 ≤ (2052544 : Rat)*(x-9)^4*(10-x)^2 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h5 : 0 ≤ (2043648 : Rat)*(x-9)^5*(10-x)^1 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h6 : 0 ≤ (684288 : Rat)*(x-9)^6*(10-x)^0 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have hp : 0 ≤ (1 : Rat)^6 * poly x := by
    rw [heq]
    exact Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (h0) h1) h2) h3) h4) h5) h6
  apply Rat.le_of_mul_le_mul_left (c := (1 : Rat)^6)
  · simpa using hp
  · decide

theorem interval3 (x : Rat) (ha : 10 ≤ x) (hb : x ≤ 12) : 0 ≤ poly x := by
  have hA : 0 ≤ x - 10 := by grind
  have hB : 0 ≤ 12 - x := by grind
  have heq : (2 : Rat)^6 * poly x = 684288*(x-10)^0*(12-x)^6 + 8229888*(x-10)^1*(12-x)^5 + 39279616*(x-10)^2*(12-x)^4 + 92315648*(x-10)^3*(12-x)^3 + 114061312*(x-10)^4*(12-x)^2 + 71319552*(x-10)^5*(12-x)^1 + 17842176*(x-10)^6*(12-x)^0 := by
    unfold poly
    grind
  have h0 : 0 ≤ (684288 : Rat)*(x-10)^0*(12-x)^6 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h1 : 0 ≤ (8229888 : Rat)*(x-10)^1*(12-x)^5 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h2 : 0 ≤ (39279616 : Rat)*(x-10)^2*(12-x)^4 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h3 : 0 ≤ (92315648 : Rat)*(x-10)^3*(12-x)^3 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h4 : 0 ≤ (114061312 : Rat)*(x-10)^4*(12-x)^2 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h5 : 0 ≤ (71319552 : Rat)*(x-10)^5*(12-x)^1 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h6 : 0 ≤ (17842176 : Rat)*(x-10)^6*(12-x)^0 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have hp : 0 ≤ (2 : Rat)^6 * poly x := by
    rw [heq]
    exact Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (h0) h1) h2) h3) h4) h5) h6
  apply Rat.le_of_mul_le_mul_left (c := (2 : Rat)^6)
  · simpa using hp
  · decide

theorem interval4 (x : Rat) (ha : 12 ≤ x) (hb : x ≤ 16) : 0 ≤ poly x := by
  have hA : 0 ≤ x - 12 := by grind
  have hB : 0 ≤ 16 - x := by grind
  have heq : (4 : Rat)^6 * poly x = 17842176*(x-12)^0*(16-x)^6 + 178520064*(x-12)^1*(16-x)^5 + 725352448*(x-12)^2*(16-x)^4 + 1533673472*(x-12)^3*(16-x)^3 + 1784676352*(x-12)^4*(16-x)^2 + 1086849024*(x-12)^5*(16-x)^1 + 271319040*(x-12)^6*(16-x)^0 := by
    unfold poly
    grind
  have h0 : 0 ≤ (17842176 : Rat)*(x-12)^0*(16-x)^6 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h1 : 0 ≤ (178520064 : Rat)*(x-12)^1*(16-x)^5 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h2 : 0 ≤ (725352448 : Rat)*(x-12)^2*(16-x)^4 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h3 : 0 ≤ (1533673472 : Rat)*(x-12)^3*(16-x)^3 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h4 : 0 ≤ (1784676352 : Rat)*(x-12)^4*(16-x)^2 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h5 : 0 ≤ (1086849024 : Rat)*(x-12)^5*(16-x)^1 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have h6 : 0 ≤ (271319040 : Rat)*(x-12)^6*(16-x)^0 :=
    Rat.mul_nonneg (Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)) (Rat.pow_nonneg hB)
  have hp : 0 ≤ (4 : Rat)^6 * poly x := by
    rw [heq]
    exact Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (h0) h1) h2) h3) h4) h5) h6
  apply Rat.le_of_mul_le_mul_left (c := (4 : Rat)^6)
  · simpa using hp
  · decide

theorem tail (x : Rat) (ha : 16 ≤ x) : 0 ≤ poly x := by
  have hA : 0 ≤ x - 16 := by grind
  have heq : poly x = 271319040*(x-16)^0 + 135266304*(x-16)^1 + 26263552*(x-16)^2 + 2545664*(x-16)^3 + 131584*(x-16)^4 + 3456*(x-16)^5 + 36*(x-16)^6 := by
    unfold poly
    grind
  have h0 : 0 ≤ (271319040 : Rat)*(x-16)^0 :=
    Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)
  have h1 : 0 ≤ (135266304 : Rat)*(x-16)^1 :=
    Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)
  have h2 : 0 ≤ (26263552 : Rat)*(x-16)^2 :=
    Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)
  have h3 : 0 ≤ (2545664 : Rat)*(x-16)^3 :=
    Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)
  have h4 : 0 ≤ (131584 : Rat)*(x-16)^4 :=
    Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)
  have h5 : 0 ≤ (3456 : Rat)*(x-16)^5 :=
    Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)
  have h6 : 0 ≤ (36 : Rat)*(x-16)^6 :=
    Rat.mul_nonneg (by decide) (Rat.pow_nonneg hA)
  rw [heq]
  exact Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (h0) h1) h2) h3) h4) h5) h6

theorem poly_nonneg (x : Rat) (h : 0 ≤ x) : 0 ≤ poly x := by
  rcases Rat.le_total (a := x) (b := 8) with h8 | h8
  · exact interval0 x h h8
  rcases Rat.le_total (a := x) (b := 9) with h9 | h9
  · exact interval1 x h8 h9
  rcases Rat.le_total (a := x) (b := 10) with h10 | h10
  · exact interval2 x h9 h10
  rcases Rat.le_total (a := x) (b := 12) with h12 | h12
  · exact interval3 x h10 h12
  rcases Rat.le_total (a := x) (b := 16) with h16 | h16
  · exact interval4 x h12 h16
  exact tail x h16

theorem triple_poly_nonneg (u : Rat) (h : 0 ≤ u) :
    0 ≤ 36*u^6 - 104*u^4 + 44*u^3 + 4*u^2 + 27 := by
  have hp := poly_nonneg (8*u) (Rat.mul_nonneg (by decide) h)
  have heq : poly (8*u) = (262144 : Rat)*(36*u^6 - 104*u^4 + 44*u^3 + 4*u^2 + 27) := by
    unfold poly
    grind
  rw [heq] at hp
  apply Rat.le_of_mul_le_mul_left (c := (262144 : Rat))
  · simpa using hp
  · decide

theorem large_z_le (z : Rat) :
    0 ≤ 3*z^2/2 - 3*z + 13/6 := by
  have heq : 3*z^2/2 - 3*z + 13/6 = (3/2)*(z-1)^2 + 2/3 := by grind
  have hs : 0 ≤ (z-1)^2 := by
    have hh := Rat.le_total (a := 0) (b := (z-1))
    rcases hh with hh | hh
    · exact Rat.pow_nonneg hh
    · have hneg : 0 ≤ 1-z := by grind
      have he : (z-1)^2 = (1-z)^2 := by grind
      rw [he]
      exact Rat.pow_nonneg hneg
  rw [heq]
  exact Rat.add_nonneg (Rat.mul_nonneg (by grind) hs) (by grind)

theorem large_z_ge (z : Rat) (hz : 1 ≤ z) :
    0 ≤ 3*z^3 - 9*z^2 + 5*z + 11/3 := by
  have heq : 3*z^3 - 9*z^2 + 5*z + 11/3 = (3*z+1)*(z-5/3)^2 + 8/9 := by grind
  have hpos : 0 ≤ 3*z+1 := by grind
  have hs : 0 ≤ (z-5/3)^2 := by
    rcases Rat.le_total (a := 0) (b := (z-5/3)) with hh | hh
    · exact Rat.pow_nonneg hh
    · have hneg : 0 ≤ 5/3-z := by grind
      have he : (z-5/3)^2 = (5/3-z)^2 := by grind
      rw [he]
      exact Rat.pow_nonneg hneg
  rw [heq]
  exact Rat.add_nonneg (Rat.mul_nonneg hpos hs) (by grind)

theorem triple_clearing (u : Rat) :
    18*((11/9)*u^2*(u+1)^2 - (2*u^2+1)*(-u^4+4*u^2-3/2)) =
      36*u^6 - 104*u^4 + 44*u^3 + 4*u^2 + 27 := by grind

#print axioms poly_nonneg
#print axioms triple_poly_nonneg
#print axioms large_z_le
#print axioms large_z_ge
#print axioms triple_clearing
end GreedyVariance33
