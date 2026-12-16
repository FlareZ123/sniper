import Std

/-- In a total ranking monotone under divisibility, strict heavy choices
cannot be adjacent: both complement ranks would be at most the other rank. -/
theorem heavy_choices_nonadjacent (d e dc ec : Nat)
  (hd : d < dc) (he : e < ec) : ¬ (dc <= e ∧ ec <= d) := by omega

/-- A strict heavy choice cannot meet the self-complementary class. -/
theorem heavy_self_nonadjacent (d dc c : Nat)
  (hd : d < dc) : ¬ (dc <= c ∧ c <= d) := by omega

/-- Without strictness, adjacency forces equality throughout. -/
theorem tie_forced (d e dc ec : Nat)
  (hd : d <= dc) (he : e <= ec) (ha : dc <= e) (hb : ec <= d) :
  d = dc ∧ e = ec ∧ d = e := by omega

/-- The selected capacities across complementary pairs cannot exceed the
larger weight. -/
theorem pair_bound (a b x y : Nat)
  (hx : x <= a) (hy : y <= b) (h : x = 0 ∨ y = 0) :
  x+y <= max a b := by
  cases h with
  | inl h => simpa [h] using Nat.le_trans hy (Nat.le_max_right a b)
  | inr h => simpa [h] using Nat.le_trans hx (Nat.le_max_left a b)

/-- An unequal pair attains its upper bound only by taking the larger side. -/
theorem pair_equality (a b x y : Nat)
  (hab : b < a) (hx : x <= a) (hy : y <= b) (h : x = 0 ∨ y = 0)
  (hm : x+y = a) : x = a ∧ y = 0 := by omega

/-- Two selected light classes adjacent to one another cannot both occur;
this elementary multiplicative cancellation gives the extra tie conflicts
when the common totient-preserving quotient equals two. -/
theorem tie_product (u v n d e : Nat)
  (hn : n = 2*u*v) (hd : d = 2*u) (he : e = 2*v) : d*e = 2*n := by grind

/-- The exponent loss after selecting a light class and omitting its
nonempty factor in the signed expansion is at least the paired heavy size. -/
theorem omitted_block_deficit (D a b free loss : Nat)
  (h1 : free+a+loss <= D) (hb : b <= a) :
  free+b <= D ∧ free+a <= D := by omega

#print axioms heavy_choices_nonadjacent
#print axioms heavy_self_nonadjacent
#print axioms tie_forced
#print axioms pair_bound
#print axioms pair_equality
#print axioms tie_product
#print axioms omitted_block_deficit
