import Std
namespace SparseAffine19

/-- The gap left by the potentially exceptional star-straddling change is
    at least one, not zero. This removes the old (3,3) exception. -/
theorem congruence_gap_with_star (b t : Nat) (hb : b >= 3) (ht : t >= 3) :
    b*t-1 < 2*((t-2)*(2*b-2)+1) := by
  obtain ⟨a, rfl⟩ : ∃ a : Nat, b = a+3 := ⟨b-3, by omega⟩
  obtain ⟨c, rfl⟩ : ∃ c : Nat, t = c+3 := ⟨t-3, by omega⟩
  have h1 : c+3-2 = c+1 := by omega
  have h2 : 2*(a+3)-2 = 2*a+4 := by omega
  have h3 : (a+3)*(c+3)-1 = a*c+3*a+3*c+8 := by
    simp only [Nat.add_mul, Nat.mul_add]; omega
  rw [h1,h2,h3]
  grind

/-- An exceptional star inside a gap reduces its error allowance by one;
    outside the considered gaps it consumes an extra unselected label.
    Either way this strict inequality has no degree-nine exception. -/
theorem type_gap_with_star (p t : Nat) (hp : p >= 3) (ht : t >= 3) :
    3*(p*t-1) < 2*((t-1)*(4*p-6)+3) := by
  obtain ⟨a, rfl⟩ : ∃ a : Nat, p = a+3 := ⟨p-3, by omega⟩
  obtain ⟨c, rfl⟩ : ∃ c : Nat, t = c+3 := ⟨t-3, by omega⟩
  have h1 : c+3-1 = c+2 := by omega
  have h2 : 4*(a+3)-6 = 4*a+6 := by omega
  have h3 : (a+3)*(c+3)-1 = a*c+3*a+3*c+8 := by
    simp only [Nat.add_mul, Nat.mul_add]; omega
  rw [h1,h2,h3]
  grind

/-- At each rank in a two-point invariant orbit in degree five, both
    deletion-position classes have size two. -/
theorem saturated_rank_cut (a b : Nat) (ha : a <= 2) (hb : b <= 2)
    (hs : a+b=4) : a=2 ∧ b=2 := by omega

/-- The extra unit is available either in one charged gap or outside all
    charged gaps. This is the scalar part of the star accounting. -/
theorem star_budget (inside outside lower charged remainder : Nat)
    (hstar : inside+outside=1) (hcharged : lower+inside<=charged)
    (hrem : outside<=remainder) : lower+1<=charged+remainder := by omega

#print axioms congruence_gap_with_star
#print axioms type_gap_with_star
#print axioms saturated_rank_cut
#print axioms star_budget
end SparseAffine19
