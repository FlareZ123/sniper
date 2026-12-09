import Std

/-! Discrete arithmetic and spectral-index cores for the rank-two conic
    exclusion theorem. Polynomial/complex analytic bridges are handwritten. -/
namespace ConicFiltration96

/-- Two distinct adjacent-grade eigenvalue pairs at frequencies 1 and m-1
cannot be equal if m >= 3. This includes the case m=3, where they share
one grade; no disjointness assumption is used. -/
theorem opposite_frequency_impossible {T : Type} (m : Nat) (hm : 3 ≤ m)
    (lam : Nat → T)
    (distinct : ∀ i j, i ≤ m → j ≤ m → lam i = lam j → i = j)
    (pairs : ∀ t, (t = lam 1 ∨ t = lam 2) ↔
      (t = lam (m-1) ∨ t = lam m)) : False := by
  have h := (pairs (lam 1)).mp (Or.inl rfl)
  rcases h with h | h
  · have := distinct 1 (m-1) (by omega) (by omega) h
    omega
  · have := distinct 1 m (by omega) (by omega) h
    omega

/-- Parabolic degrees 1 and n-1 are opposite circulant frequencies but
belong to different full Q-grades once n >= 4. -/
theorem parabola_opposite_grade (n : Nat) (hn : 4 ≤ n) :
    (1+1)/2 ≠ ((n-1)+1)/2 := by omega

/-- Laurent exponent bounds in the elementary-symmetric recursion. A
positive power-sum moment at index s has exponents in [1-s,s]. -/
theorem positive_support_product (r s a b : Int)
    (hrs : 1 ≤ s ∧ s < r)
    (ha : 1-(r-s) ≤ a ∧ a ≤ r-s)
    (hb : 1-s ≤ b ∧ b ≤ s) :
    1-r ≤ a+b ∧ a+b ≤ r := by omega

/-- Negative-moment coefficient bounds are the mirror image. -/
theorem negative_support_product (r s a b : Int)
    (hrs : 1 ≤ s ∧ s < r)
    (ha : -(r-s) ≤ a ∧ a ≤ r-s-1)
    (hb : -s ≤ b ∧ b ≤ s-1) :
    -r ≤ a+b ∧ a+b ≤ r-1 := by omega

/-- A product of the kth positive elementary coefficient and the rth
reciprocal elementary coefficient has Laurent width at most 4k-2. -/
theorem reciprocal_product_support (k r a b : Int)
    (hk : 1 ≤ k) (hr : 1 ≤ r ∧ r ≤ k)
    (ha : 1-k ≤ a ∧ a ≤ k)
    (hb : -r ≤ b ∧ b ≤ r-1) :
    1-2*k ≤ a+b ∧ a+b ≤ 2*k-1 := by omega

/-- The competing e_(k-r) lies inside the same bounding interval. -/
theorem reciprocal_difference_support (k r a : Int)
    (hk : 1 ≤ k) (hr : 1 ≤ r ∧ r < k)
    (ha : 1-(k-r) ≤ a ∧ a ≤ k-r) :
    1-2*k ≤ a ∧ a ≤ 2*k-1 := by omega

/-- Monic long-division support invariant: replacing a term z^a Y^h
by a multiple of an indexed Laurent coefficient cannot increase either
of the two weighted total-degree bounds. -/
theorem laurent_division_step (D h r a b : Int)
    (hr : 1 ≤ r) (hh : r ≤ h)
    (ha : a+h ≤ D ∧ -a+h ≤ D)
    (hb : 1-r ≤ b ∧ b ≤ r) :
    (a+b)+(h-r) ≤ D ∧ -(a+b)+(h-r) ≤ D := by omega

/-- Initial monomials of Y^(k-1) P(Y,z) satisfy the same invariant. -/
theorem reversed_polynomial_support (k r s : Int)
    (hk : 1 ≤ k) (hr : 1 ≤ r ∧ r ≤ k)
    (hs : 1-r ≤ s ∧ s ≤ r) :
    let a := k-r
    let h := k-1+s
    0 ≤ h ∧ a+h ≤ 2*k-1 ∧ -a+h ≤ 2*k-1 := by
  dsimp
  omega

/-- Laurent units have zero width, from the extreme-exponent product
identities (the latter follow from absence of zero divisors). -/
theorem laurent_unit_width (lo₁ hi₁ lo₂ hi₂ : Int)
    (h₁ : lo₁ ≤ hi₁) (h₂ : lo₂ ≤ hi₂)
    (low : lo₁+lo₂ = 0) (high : hi₁+hi₂ = 0) :
    lo₁ = hi₁ ∧ lo₂ = hi₂ := by omega

/-- Once e_k is c z^k, the reciprocal identity forces each e_(k-r)
to be a single possible power, since its upper bound meets its new lower. -/
theorem monomial_coefficient (k r a b : Int)
    (a_top : a ≤ k-r) (recip_low : -r ≤ b)
    (eq_exp : a = k+b) : a = k-r := by omega

/-- No connected/co-connected simple regular graph on four vertices:
connectedness forces each valency at least two. -/
theorem four_vertex_degree_impossible (k l : Nat)
    (hk : 2 ≤ k) (hl : 2 ≤ l) (sum : k+l=3) : False := by omega

#print axioms opposite_frequency_impossible
#print axioms parabola_opposite_grade
#print axioms positive_support_product
#print axioms negative_support_product
#print axioms reciprocal_product_support
#print axioms reciprocal_difference_support
#print axioms laurent_division_step
#print axioms reversed_polynomial_support
#print axioms laurent_unit_width
#print axioms monomial_coefficient
#print axioms four_vertex_degree_impossible
end ConicFiltration96
