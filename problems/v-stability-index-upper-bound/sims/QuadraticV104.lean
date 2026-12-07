import Std

namespace QuadraticV104

-- A path has two endpoints; interior occurrence nodes are all generators.
-- These lemmas use counts of red and blue occurrence nodes and non-generator ends.
theorem path_imbalance (r b er eb : Int)
    (hr : 0 ≤ er) (hb : 0 ≤ eb) (he : er + eb ≤ 2)
    (ha : -1 ≤ r-b ∧ r-b ≤ 1)
    (hs : r-b = 1 → eb = 0) (ht : r-b = -1 → er = 0)
    (hu : r = b → er ≤ 1 ∧ eb ≤ 1) :
    -1 ≤ (r-er)-(b-eb) ∧ (r-er)-(b-eb) ≤ 1 := by
  omega

theorem single_opposite_path (p : Nat) (d : Int)
    (hd : -1 ≤ d ∧ d ≤ 1) (h : (p : Int)+d = 0) : p ≤ 1 := by omega

theorem two_paths_bound (m p r : Nat) (hp : p ≤ 2)
    (hr : r ≤ p*(m+1)) : r ≤ 2*(m+1) := by
  exact Nat.le_trans hr (Nat.mul_le_mul_right (m+1) hp)

theorem arc_red_bound (m len red : Nat) (hl : len+1 ≤ 2*m)
    (hr : 2*red ≤ len+1) : red ≤ m := by omega

theorem path_red_bound (m len red : Nat) (hl : len-1 ≤ 2*m)
    (hr : 2*red ≤ len+1) : red ≤ m+1 := by omega

-- At most one occurrence of each coordinate in each parity class.
theorem parity_labels (m even odd : Nat) (he : even ≤ m) (ho : odd ≤ m) :
    even+odd ≤ 2*m := by omega

theorem equal_parity_even_difference (i j : Nat) (h : i ≤ j)
    (hp : i%2 = j%2) : (j-i)%2 = 0 := by omega

-- A balanced degree-two exchange preserves the generator count.
theorem degree_two_balance (r b : Nat) (h : 2*r = 2*b) : r = b := by omega

theorem dummy_balance (r b sr sb : Nat) (h : r = b) (hs : sr = sb) :
    r-sr = b-sb := by omega

-- Forest after removing one edge from each edge-disjoint odd cycle.
theorem odd_cactus_bound (n c e q : Nat) (hc : 1 ≤ c) (hcn : c ≤ n)
    (he : e = n-c+q) (hq : 2*q ≤ n-c) : e ≤ 3*(n-1)/2 := by omega

theorem support_bound (n c e q loops : Nat) (hc : 1 ≤ c) (hcn : c ≤ n)
    (he : e = n-c+q) (hq : 2*q ≤ n-c) (hl : loops ≤ n) :
    e+loops ≤ n+3*(n-1)/2 := by
  have := odd_cactus_bound n c e q hc hcn he hq
  omega

-- Pigeonhole in a support of size at most S.
theorem list_count_bound (xs : List Nat) (h : ∀ a ∈ xs, a ≤ 2*n+1) :
    xs.sum ≤ xs.length*(2*n+1) := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hx : ∀ b ∈ xs, b ≤ 2*n+1 := by
      intro b hb
      exact h b (by simp [hb])
    have ht := ih hx
    simp only [List.sum_cons, List.length_cons]
    rw [Nat.add_mul]
    omega

theorem abundant_coordinate (n S : Nat) (xs : List Nat) (hl : xs.length ≤ S)
    (hk : S*(2*n+1)+1 ≤ xs.sum) : ∃ a ∈ xs, 2*(n+1) ≤ a := by
  by_cases hn : ∃ a ∈ xs, 2*(n+1) ≤ a
  · exact hn
  · exfalso
    have hb : ∀ a ∈ xs, a ≤ 2*n+1 := by
      intro a ha
      by_cases h : 2*(n+1) ≤ a
      · exact False.elim (hn ⟨a, ha, h⟩)
      · omega
    have hsum := list_count_bound xs hb
    have hmul := Nat.mul_le_mul_right (2*n+1) hl
    omega

theorem seed_threshold (n : Nat) (hn : 2 ≤ n) :
    1+(n-1)*(2*(n+1)) ≤ (n+3*(n-1)/2)*(2*n+1)+1 := by
  have h0 : 2*(n+1) = (2*n+1)+1 := by omega
  rw [h0, Nat.mul_add, Nat.mul_one]
  have h1 : (n-1)+1 = n := by omega
  have h2 : (n-1)*(2*n+1)+(2*n+1) = n*(2*n+1) := by
    rw [← Nat.add_one_mul, h1]
  have h3 := Nat.mul_le_mul_right (2*n+1) (show n ≤ n+3*(n-1)/2 by omega)
  omega

-- Template classification: original matching budget is internal matchings
-- plus the number of copies in A; q' is the uncollapsed D-component count.
theorem template_lower (b b' q q' a d t : Nat)
    (hb : b ≤ b') (hq : q ≤ q') (hd : d+a=q') (ht : t=b'+a) :
    b+(q-d) ≤ t := by omega

theorem forest_cost (b q d t : Nat) (hd : d ≤ q) (ht : b+(q-d) ≤ t) :
    ∃ a r : Nat, a+d=q ∧ b+a+r=t := by
  exact ⟨q-d,t-(b+(q-d)),by omega,by omega⟩

theorem minimum_defect (b q c t : Nat) (hc : 1 ≤ c) (hcq : c ≤ q)
    (hb : b ≤ t) :
    let d := max c (q+b-t)
    c ≤ d ∧ d ≤ q ∧ b+(q-d) ≤ t ∧
      (∀ d' : Nat, c ≤ d' → b+(q-d') ≤ t → d ≤ d') := by
  dsimp
  refine ⟨?_, ?_, ?_, ?_⟩
  · omega
  · omega
  · omega
  · intro d' hd ht
    omega

theorem stabilization_threshold (b q c t : Nat) (hcq : c ≤ q) :
    b+(q-c) ≤ t ↔ b ≤ t ∧ max c (q+b-t) = c := by omega

theorem local_bound (n s b q c : Nat) (hn : 2 ≤ n)
    (hs : s ≤ n) (hc : 1 ≤ c) (hcq : c ≤ q) (hb : b+q ≤ s)
    (h : s < n ∨ 2 ≤ c) : 1+b+(q-c) ≤ n-1 := by omega

theorem odd_walk_bound (s l : Nat) (hl : 1 ≤ l) (hls : l ≤ s)
    (ho : l%2=1) : (l+2*(s-l)-1)/2+1 ≤ s := by omega

theorem odd_cycle_saving (s l : Nat) (hl : 3 ≤ l) (hls : l ≤ s)
    (ho : l%2=1) : (l+2*(s-l)-1)/2+2 ≤ s := by omega

theorem pump_defect (m t d : Nat) (h : m=2*t+d) :
    m+2=2*(t+1)+d := by omega

theorem sharp_path_cut (s a out : Nat) (ho : out=s-1)
    (ha : s+out ≤ a) : 2*s-1 ≤ a := by omega

#print axioms path_imbalance
#print axioms single_opposite_path
#print axioms two_paths_bound
#print axioms arc_red_bound
#print axioms path_red_bound
#print axioms parity_labels
#print axioms equal_parity_even_difference
#print axioms degree_two_balance
#print axioms dummy_balance
#print axioms odd_cactus_bound
#print axioms support_bound
#print axioms list_count_bound
#print axioms abundant_coordinate
#print axioms seed_threshold
#print axioms template_lower
#print axioms forest_cost
#print axioms minimum_defect
#print axioms stabilization_threshold
#print axioms local_bound
#print axioms odd_walk_bound
#print axioms odd_cycle_saving
#print axioms pump_defect
#print axioms sharp_path_cut
end QuadraticV104
