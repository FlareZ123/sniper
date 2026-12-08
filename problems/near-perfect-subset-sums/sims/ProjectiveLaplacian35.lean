import Std

theorem binaryLaplacian (x y z : Int)
    (hx : 0 ≤ x ∧ x ≤ 1) (hy : 0 ≤ y ∧ y ≤ 1)
    (hz : 0 ≤ z ∧ z ≤ 1) (h : x = y ∨ x = z) :
    -1 ≤ 2*x-y-z ∧ 2*x-y-z ≤ 1 := by
  rcases h with h | h <;> omega

theorem roundedLaplacian (D x y z v : Int) (hD : 0 < D)
    (hx : 0 ≤ x ∧ x < D) (hy : 0 ≤ y ∧ y < D)
    (hz : 0 ≤ z ∧ z < D) (hv : D*v = 2*x-y-z) :
    -1 ≤ v ∧ v ≤ 1 := by
  constructor
  · apply Classical.byContradiction
    intro h
    have hv' : v ≤ -2 := by omega
    have hmul := Int.mul_le_mul_of_nonneg_left hv' (Int.le_of_lt hD)
    rw [hv] at hmul
    omega
  · apply Classical.byContradiction
    intro h
    have hv' : 2 ≤ v := by omega
    have hmul := Int.mul_le_mul_of_nonneg_left hv' (Int.le_of_lt hD)
    rw [hv] at hmul
    omega

theorem exceptionalMaximum (M y : Int) (_hM : 0 ≤ M)
    (hy : -M ≤ y ∧ y ≤ M) (h : -1 ≤ 2*M+y ∧ 2*M+y ≤ 1) : M ≤ 1 := by
  omega

theorem exceptionalNegativeMaximum (M y : Int) (_hM : 0 ≤ M)
    (hy : -M ≤ y ∧ y ≤ M) (h : -1 ≤ -2*M+y ∧ -2*M+y ≤ 1) : M ≤ 1 := by
  omega

theorem exceptionalAlternates (x y : Int) (hx : -1 ≤ x ∧ x ≤ 1)
    (hy : -1 ≤ y ∧ y ≤ 1) (hn : x ≠ 0)
    (h : -1 ≤ 2*x+y ∧ 2*x+y ≤ 1) : y = -x := by
  omega

theorem alternationTwo (u : Nat → Int)
    (hb : ∀ i, -1 ≤ u i ∧ u i ≤ 1)
    (hL : ∀ i, -1 ≤ 2*u i+u (i+1) ∧ 2*u i+u (i+1) ≤ 1)
    (i : Nat) (hn : u i ≠ 0) : u (i+2) = u i := by
  have h1 := exceptionalAlternates (u i) (u (i+1)) (hb i) (hb (i+1)) hn (hL i)
  have hn1 : u (i+1) ≠ 0 := by omega
  have h2 := exceptionalAlternates (u (i+1)) (u (i+1+1)) (hb (i+1)) (hb (i+1+1)) hn1 (hL (i+1))
  have he : i+1+1 = i+2 := by omega
  rw [he] at h2
  omega

theorem oddPeriodNoNonzero (u : Nat → Int)
    (hb : ∀ i, -1 ≤ u i ∧ u i ≤ 1)
    (hL : ∀ i, -1 ≤ 2*u i+u (i+1) ∧ 2*u i+u (i+1) ≤ 1)
    (k i : Nat) (hp : u (i+2*k+1) = u i) : u i = 0 := by
  apply Classical.byContradiction
  intro hn
  have hE : ∀ l, u (i+2*l) = u i := by
    intro l
    induction l with
    | zero => simp
    | succ l ih =>
      have hn' : u (i+2*l) ≠ 0 := by rwa [ih]
      have h := alternationTwo u hb hL (i+2*l) hn'
      have he : i+2*(l+1) = i+2*l+2 := by omega
      rw [he, h, ih]
  have hn' : u (i+2*k) ≠ 0 := by rwa [hE k]
  have h := exceptionalAlternates (u (i+2*k)) (u (i+2*k+1))
      (hb (i+2*k)) (hb (i+2*k+1)) hn' (hL (i+2*k))
  rw [hE k, hp] at h
  omega

theorem geometricRecurrence (u : Nat → Int) (h : ∀ i, u (i+1) = -2*u i) (n : Nat) :
    u n = (-2 : Int)^n * u 0 := by
  induction n with
  | zero => simp
  | succ n ih => rw [h, ih, Int.pow_succ]; ac_rfl

theorem degreeSixIdentity (x : Int) :
    (5*x-12)*(x^6-1) - (5*x^5-2*x^4+x^3+x+2)*(x^2-2*x-1) = 14 := by
  grind

#print axioms binaryLaplacian
#print axioms roundedLaplacian
#print axioms exceptionalMaximum
#print axioms exceptionalNegativeMaximum
#print axioms exceptionalAlternates
#print axioms alternationTwo
#print axioms oddPeriodNoNonzero
#print axioms geometricRecurrence
#print axioms degreeSixIdentity
