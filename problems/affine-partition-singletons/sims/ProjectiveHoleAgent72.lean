import Std

/-! Arithmetic core of the point-preserving projection and weighted
projective completion argument. All incidence and finite-field geometric
facts and the cited minihyper classification are used in the written proof;
this file checks the integer inequalities and transformation identities. -/

namespace ProjectiveHoleAgent72

/-- At most half the one-dimensional directions are bad for the selected
point, using the bound from the planes through that point. -/
theorem bad_direction_bound (q m n b : Int) (hq : 3 ≤ q) (hm : 1 ≤ m)
    (hmq : 3*m ≤ q) (hn : n = m*q) (hb : (q-1)*b ≤ (q-1)*n+n*n) :
    2*b ≤ q*q*q := by
  have hq0 : 0 ≤ q := by omega
  have hm0 : 0 ≤ m := by omega
  have hn0 : 0 ≤ n := by rw [hn]; exact Int.mul_nonneg hm0 hq0
  have hm2 : 2*m ≤ q-1 := by omega
  have h2 := Int.mul_le_mul_of_nonneg_right hm2 hq0
  have h3 := Int.mul_le_mul_of_nonneg_right hmq hq0
  have h2n : 2*n ≤ q*(q-1) := by grind
  have h3n : 3*n ≤ q*q := by grind
  have h4 := Int.mul_le_mul_of_nonneg_right h2n hn0
  have h5 := Int.mul_le_mul_of_nonneg_right (show q+2 ≤ 3*q by omega) hn0
  have h6 := Int.mul_le_mul_of_nonneg_left h3n hq0
  have h7 : (q+2)*n ≤ q*q*q := by grind
  have h8 := Int.mul_le_mul_of_nonneg_left h7 (show 0 ≤ q-1 by omega)
  have h9 : (q-1)*(2*b) ≤ (q-1)*(q*q*q) := by grind
  exact Int.le_of_mul_le_mul_left h9 (by omega)

/-- If at least half the directions are good, one good direction has a
collision cost at most twice the all-direction average. -/
theorem good_direction_average (d g c n : Int) (hc : 0 ≤ c)
    (hg : d ≤ 2*g) (hs : g*c ≤ n*n) : d*c ≤ 2*n*n := by
  have h := Int.mul_le_mul_of_nonneg_right hg hc
  grind

/-- The factor 3 telescopes the collision budgets along successive
projection dimensions: 2N²/D ≤ 3N²(1/D-1/(qD)). -/
theorem projection_budget_step (q d c n : Int) (hq : 3 ≤ q)
    (h : d*c ≤ 2*n*n) (hn : 0 ≤ n) :
    q*d*c ≤ 3*n*n*(q-1) := by
  have h1 := Int.mul_le_mul_of_nonneg_left h (show 0 ≤ q by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right (show 2*q ≤ 3*(q-1) by omega)
    (Int.mul_nonneg hn hn)
  grind

/-- The resulting final collision budget J is no larger than m. -/
theorem collision_budget (q m j : Int) (hq : 1 ≤ q) (hm : 0 ≤ m)
    (h3 : 3*m ≤ q) (hj : q*j ≤ 3*m*m) : j ≤ m := by
  have h := Int.mul_le_mul_of_nonneg_right h3 hm
  have h' : q*j ≤ q*m := by grind
  exact Int.le_of_mul_le_mul_left h' (by omega)

/-- Nonnegative total direction mass forces s≥m. -/
theorem excess_nonnegative (q m s t : Int) (hq : 1 ≤ q) (hm : 1 ≤ m)
    (hmq : m < q) (ht : 0 ≤ t) (h : t = (q+1)*s-m*q) : m ≤ s := by
  by_cases hn : m ≤ s
  · exact hn
  · have h1 := Int.mul_le_mul_of_nonneg_left (show s ≤ m-1 by omega)
      (show 0 ≤ q+1 by omega)
    have h2 : t ≤ m-q-1 := by grind
    omega

/-- Projective completion has the claimed cardinality. -/
theorem completion_size (q m e t : Int) (ht : t=m+(q+1)*e) :
    m*q+t = (m+e)*(q+1) := by grind

/-- The completed affine-plane weight is exactly δ+qk. -/
theorem completion_plane (q m e r w k : Int) (h : r+w=m) :
    (r+q*k)+(e+w) = (m+e)+q*k := by grind

/-- The second-moment equation, allowing collisions of projected points,
forces the excess e to satisfy e(q-m)≤m(m-1)+J. -/
theorem defect_bound (q m e w k2 w2 j : Int) (hq : 1 ≤ q)
    (hw : w=m*(q+1)+q*e) (hk : w ≤ k2) (hw2 : w2 ≤ m*w)
    (hmoment : q*k2-w2=q*(m*q+j)-m*m) :
    (q-m)*e ≤ m*(m-1)+j := by
  have h1 := Int.mul_le_mul_of_nonneg_left hk (show 0 ≤ q by omega)
  have h2 : (q-m)*w ≤ q*(m*q+j)-m*m := by grind
  have heq : (q-m)*w - (q*(m*q+j)-m*m) =
      q*((q-m)*e) - q*(m*(m-1)+j) := by
    rw [hw]
    clear hw h1 h2 hk hw2 hmoment hq
    grind
  have h3 : q*((q-m)*e) ≤ q*(m*(m-1)+j) := by omega
  exact Int.le_of_mul_le_mul_left h3 (by omega)

/-- In a prime field the projected completion is within the classical
weighted minihyper line-decomposition threshold. -/
theorem prime_threshold (q m e j : Int) (hm : 1 ≤ m) (he : 0 ≤ e)
    (h3 : 3*m ≤ q) (hj : j ≤ m) (hd : (q-m)*e ≤ m*(m-1)+j) :
    2*(m+e) ≤ q := by
  have h1 := Int.mul_le_mul_of_nonneg_right (show 2*m ≤ q-m by omega) he
  have h2 : m*(2*e) ≤ m*m := by grind
  have h3' := Int.le_of_mul_le_mul_left h2 (show 0 < m by omega)
  omega

/-- For q=p², m≤(q-1)/5 puts the completion within Storme's
weighted lines-and-Baer-subgeometries range. -/
theorem square_threshold (q m e j : Int) (hm : 1 ≤ m) (he : 0 ≤ e)
    (h5 : 5*m ≤ q-1) (hj : j ≤ m) (hd : (q-m)*e ≤ m*(m-1)+j) :
    4*(m+e) ≤ q-1 := by
  have h1 := Int.mul_le_mul_of_nonneg_right (show 4*m ≤ q-m by omega) he
  have h2 : m*(4*e) ≤ m*m := by grind
  have h3 := Int.le_of_mul_le_mul_left h2 (show 0 < m by omega)
  omega

/-- A Baer PG(3,p) has mass p+1 in the minihyper decomposition. -/
theorem baer_mass (p : Int) : p*p*p+p*p+p+1=(p+1)*(p*p+1) := by grind

/-- A separator for all other components, followed by the point separator
inside the selected Baer subgeometry, uses degree δ+2p-3. -/
theorem separator_degree_identity (p l b delta : Int)
    (h : l+b*(p+1)=delta) :
    l+(b-1)*(p+1)+3*p-2=delta+2*p-3 := by grind

/-- The separator degree is below the vanishing moment threshold. -/
theorem separator_degree_bound (p delta : Int) (hp : 11 ≤ p)
    (hd : 4*delta ≤ p*p-1) : delta+2*p-3 ≤ p*p-2 := by
  have h1 := Int.mul_nonneg (show 0 ≤ p by omega) (show 0 ≤ 3*p-8 by omega)
  have h2 : 8*p ≤ 3*p*p := by grind
  have h3 : 4*(delta+2*p-3) ≤ 4*(p*p-2) := by grind
  omega

#print axioms bad_direction_bound
#print axioms good_direction_average
#print axioms projection_budget_step
#print axioms collision_budget
#print axioms excess_nonnegative
#print axioms completion_size
#print axioms completion_plane
#print axioms defect_bound
#print axioms prime_threshold
#print axioms square_threshold
#print axioms baer_mass
#print axioms separator_degree_identity
#print axioms separator_degree_bound

end ProjectiveHoleAgent72
