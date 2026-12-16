import Std

namespace BearingSmallBlock10

/-- The nonroot candidate types of a degree-two ear-rooted tree. -/
theorem ear_candidates (n p q : Nat) (h : 5 + 3*p + 4*q ≤ n) (hn : n ≤ 13) :
    p ≤ 2 ∧ q ≤ 2 ∧ (p = 2 → q = 0) ∧ (q = 2 → p = 0) := by omega

theorem leaf_type3_candidates (n k : Nat) (h : 4*k+2 ≤ n) (hn : n ≤ 13) : k ≤ 2 := by omega

theorem two_type3_cross (n b c : Nat) (hb : 2 ≤ b) (hc : 2 ≤ c)
    (h : 3 + 2*(1+b+c) ≤ n) (hn : n ≤ 13) : b = 2 ∧ c = 2 ∧ n = 13 := by omega

theorem two_type3_same_impossible (n b c : Nat) (hb : 2 ≤ b) (hc : 2 ≤ c)
    (h : 5 + 2*(1+b+c) ≤ n) (hn : n ≤ 13) : False := by omega

theorem two_type2_same (n c : Nat) (hc : 2 ≤ c)
    (h : 5 + 2*(c+2) ≤ n) (hn : n ≤ 13) : c = 2 ∧ n = 13 := by omega

theorem two_type2_cross (n c : Nat) (hc : 2 ≤ c)
    (h : 3 + 2*(c+2) ≤ n) (hn : n ≤ 13) : c ≤ 3 ∧ (c = 3 → n = 13) := by omega

theorem cross_equal_branch_budget (n c r : Nat) (hc : 2 ≤ c) (hr : 1 ≤ r)
    (h : n = 1 + 2*(c+2+r)) (hn : n ≤ 13) : r ≤ 2 ∧ (c = 3 → r = 1) := by omega

theorem sites_with_two_triangles (n t k q : Nat) (ht : 2 ≤ t) (hk : 2 ≤ k)
    (h : n = 3*t+3*k+q) (hn : n ≤ 13) : t = 2 ∧ k = 2 ∧ q ≤ 1 := by omega

theorem same_arm_large (n a : Nat) (ha : 8 ≤ a) (hn : n ≤ 13) : n < 2*(a-1) := by omega

theorem two_equal_arms_small (n a c : Nat) (ha : 4 ≤ a) (hc : 1 ≤ c)
    (h : n = 2*a+c) (hn : n ≤ 13) : a ≤ 6 := by omega

theorem two_large_branches_impossible (n p : Nat) (hp : 4 ≤ p)
    (h : 2*(p+3) ≤ n) (hn : n ≤ 13) : False := by omega

theorem pendant_sites (n k : Nat) (h : 4*k ≤ n+2) (hn : n ≤ 13) : k ≤ 3 := by omega

theorem pendant_first_orders (n k : Nat) (h : 4*k ≤ n+2) (hk : 4 ≤ k)
    (hn : n ≤ 15) : k = 4 ∧ 14 ≤ n := by omega

/-- Strict comparison of products when the same sum is made more balanced. -/
theorem pair_product_strict (a b c d : Nat) (h : a+b=c+d) (hac : a<c)
    (hcd : c≤d) : a*b < c*d := by
  have he : b = d+(c-a) := by omega
  have hc : c = a+(c-a) := by omega
  have hp : 0 < c-a := by omega
  have hd : a<d := by omega
  have hmul : (c-a)*a < (c-a)*d := Nat.mul_lt_mul_of_pos_left hd hp
  calc
    a*b = a*d+(c-a)*a := by rw [he, Nat.mul_add, Nat.mul_comm a (c-a)]
    _ < a*d+(c-a)*d := Nat.add_lt_add_left hmul _
    _ = c*d := by rw [← Nat.add_mul, ← hc]

theorem sorted_pairs (a b c d : Nat) (hab : a≤b) (hcd : c≤d)
    (hs : a+b=c+d) (hp : a*b=c*d) : a=c ∧ b=d := by
  have hac : a=c := by
    rcases Nat.lt_trichotomy a c with h|h|h
    · have hlt := pair_product_strict a b c d hs h hcd
      omega
    · exact h
    · have hlt := pair_product_strict c d a b hs.symm h hab
      omega
  omega

/-- Each triangle's contribution summed over roots is three times the arm product. -/
theorem arm_moment (a b c : Nat) : a*(b*c)+b*(a*c)+c*(a*b) = 3*(a*b*c) := by
  have h1 : a*(b*c)=a*b*c := by ac_rfl
  have h2 : b*(a*c)=a*b*c := by ac_rfl
  have h3 : c*(a*b)=a*b*c := by ac_rfl
  rw [h1,h2,h3]
  omega

theorem end_subdivision_fingerprint : (5+8 : Nat) - (7+4) = 2 := by decide

theorem asymmetric_star_fingerprint : (7*2+4 : Nat) - (4*2+8) = 2 := by decide

#print axioms ear_candidates
#print axioms leaf_type3_candidates
#print axioms two_type3_cross
#print axioms two_type3_same_impossible
#print axioms two_type2_same
#print axioms two_type2_cross
#print axioms cross_equal_branch_budget
#print axioms sites_with_two_triangles
#print axioms same_arm_large
#print axioms two_equal_arms_small
#print axioms two_large_branches_impossible
#print axioms pendant_sites
#print axioms pendant_first_orders
#print axioms sorted_pairs
#print axioms arm_moment
#print axioms end_subdivision_fingerprint
#print axioms asymmetric_star_fingerprint
end BearingSmallBlock10
