import Lean

set_option warningAsError true

namespace ConeParity143

-- Tight mass sum with m-1 cones: if all nonpair c's are odd and all
-- pair c's even, the number of pairs must be odd.
theorem pair_count_parity (m g pairs : Nat) (hg : g+1=m)
    (hp : pairs <= g) (h : (m-(g-pairs))%2=0) :
    pairs%2=1 := by omega

-- One rich cone and one singleton in dimension four.
theorem one_rich_range (c p t : Rat) (hpos : 0 < t)
    (hmax : t <= 3/4) (hzero : c/4=(c-1)*t)
    (hc : 1 < c) (hp : 1 < p) (hs : c+p=3) :
    3/2 <= c ∧ c < 2 := by
  have h : 0 <= (c-1)*(3/4-t) := Rat.mul_nonneg (by grind) (by grind)
  grind

-- Two rich cones must have the same c if their common kernel coordinate
-- is nonzero; t=1/4 is excluded directly by either zero-coordinate equation.
theorem equal_rich (c d t : Rat) (hc : c/4=(c-1)*t)
    (hd : d/4=(d-1)*t) : c=d := by
  have h1 : t ≠ 1/4 := by
    intro ht
    grind
  have hz : (c-d)*(1/4-t)=0 := by grind
  rcases Rat.mul_eq_zero.mp hz with h | h
  · grind
  · grind

theorem two_rich_range (c p t : Rat) (ht : t <= 1)
    (hzero : c/4=(c-1)*t) (hc : 1 < c)
    (hp : 1 < p) (hs : 2*c+p=4) :
    4/3 <= c ∧ c < 3/2 := by
  have h : 0 <= (c-1)*(1-t) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem double_mass_even (c : Int) (h : c%2=1) :
    (2*(2-c))%4=2 := by omega

theorem two_units_two_atoms (a b : Nat)
    (hcap : a+b <= 2) (ha : a%2=1) (hb : b%2=1) :
    a=1 ∧ b=1 := by omega

theorem fixed_gram_cubic_leading (a b c u v w t : Rat) :
    2*(a+t*u)*(b+t*v)*(c+t*w) =
    2*a*b*c+2*t*(u*b*c+a*v*c+a*b*w)+
    2*t*t*(u*v*c+u*b*w+a*v*w)+2*t*t*t*u*v*w := by grind

#print axioms pair_count_parity
#print axioms one_rich_range
#print axioms equal_rich
#print axioms two_rich_range
#print axioms double_mass_even
#print axioms two_units_two_atoms
#print axioms fixed_gram_cubic_leading
end ConeParity143
