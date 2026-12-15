import Std

namespace DominantRank21

-- Denominator-cleared cross identity for the two involutive x rows.
theorem cross_product (u v g h : Int) :
    (u+g)*(v+h) - (u-g)*(v-h) = 2*(u*h+g*v) := by grind

-- The real parts of the three quotient-coset Fourier sums cannot all
-- coincide: the zero coset has nonzero real part and the two other
-- cosets obey the cross identity with coefficients of nonzero sum.
theorem nonconstant_coset_real (g1 g2 r0 r1 r2 : Int)
    (hg : g1+g2 ≠ 0) (hr : r0 ≠ 0)
    (hc : g2*r1+g1*r2=0) : r1 ≠ r0 ∨ r2 ≠ r0 := by
  by_cases h1 : r1=r0
  · by_cases h2 : r2=r0
    · subst r1
      subst r2
      have hprod : (g1+g2)*r0=0 := by grind
      exact False.elim ((Int.mul_eq_zero.mp hprod).elim hg hr)
    · exact Or.inr h2
  · exact Or.inl h1

-- A list of fiber sizes is the original support grouped by restricted
-- character. Its image has at most one element per nonempty fiber.
def occupied (xs : List Nat) : Nat := (xs.map (fun x => if x=0 then 0 else 1)).sum

def excess (xs : List Nat) : Nat := (xs.map (fun x => x-1)).sum

theorem fiber_accounting (xs : List Nat) : xs.sum = occupied xs + excess xs := by
  induction xs with
  | nil => simp [occupied, excess]
  | cons a xs ih =>
    simp [occupied, excess, List.sum_cons] at *
    split <;> omega

theorem excess_positive (xs : List Nat) (hx : ∃ a ∈ xs, 2 ≤ a) : 1 ≤ excess xs := by
  induction xs with
  | nil => simp at hx
  | cons a xs ih =>
    obtain ⟨b,hb,h2⟩ := hx
    simp only [List.mem_cons] at hb
    simp only [excess,List.map_cons,List.sum_cons]
    rcases hb with rfl | hb
    · omega
    · have h := ih ⟨b,hb,h2⟩
      unfold excess at h
      omega

-- For each distinct restricted y character, one witnessed x-fiber
-- with >=2 lifts suffices to force one unit of total support loss.
theorem loss_per_character (groups : List (List Nat))
    (h : ∀ xs ∈ groups, ∃ a ∈ xs, 2 ≤ a) :
    groups.length ≤ (groups.map excess).sum := by
  induction groups with
  | nil => simp
  | cons xs ys ih =>
    have hx : 1 ≤ excess xs := excess_positive xs (h xs (by simp))
    have hy := ih (fun zs hz => h zs (by simp [hz]))
    simp only [List.length_cons,List.map_cons,List.sum_cons]
    omega

-- If the remaining order-three stratum is the only mixed primitive
-- x-sector, its restriction loses at least P/2 primitive frequencies,
-- and the lower sector loses one per y character of the subgroup.
theorem even_only_three_budget (P c k r s : Nat)
    (hp : P=2*c) (hk : k≥1) (hd : P≥3*k-1)
    (hs : s≥P+k-1) (hr : r≥s+c+k) : r≥P+3*k-1 := by omega

theorem even_with_pure_budget (P k r s : Nat)
    (hk : k≥1) (hd : P≥3*k-1)
    (hs : s≥P+k-1) (hr : r≥s+P) : r≥P+3*k-1 := by omega

-- For odd p coprime to 3, phi(P)>=4P/5; losing that many primitive
-- frequencies on the same restriction suffices even without the
-- additional per-character loss.
theorem odd_three_budget (P t k r s : Nat)
    (ht : 5*t≥4*P) (hk : k≥3) (hd : P≥3*k-1)
    (hs : s≥P+k-1) (hr : r≥s+t) : r≥P+3*k-1 := by omega

theorem exclude_high_mixed (P m t w : Nat)
    (ht : 2*t≥P) (hw : 4≤w) (hm : m≥1) (hd : P≥m-1) :
    t*w≥P+m-1 := by
  have h := Nat.mul_le_mul_left t hw
  omega

#print axioms cross_product
#print axioms nonconstant_coset_real
#print axioms fiber_accounting
#print axioms excess_positive
#print axioms loss_per_character
#print axioms even_only_three_budget
#print axioms even_with_pure_budget
#print axioms odd_three_budget
#print axioms exclude_high_mixed

end DominantRank21
