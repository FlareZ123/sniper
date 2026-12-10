import Std

/- Arithmetic cores for the hyperplane-incidence bound. The hypotheses are
   the integer identities obtained from subspace partition geometry; this
   file does not formalize finite-field linear algebra or the APN bridge. -/
namespace OddHalfGap109

/-- Unique large radical: low-part mass and the bound on each low weight. -/
theorem largeCaseBound (u e p : Int)
    (hp : 1 <= p) (heu : e < u)
    (hpack : p * (u - 1) <= (e + p) * (e - 1)) : u <= e * e := by
  have h1 : p * (u - e) <= e * (e - 1) := by
    simp only [Int.mul_sub, Int.add_mul] at hpack ⊢
    omega
  have h2 := Int.mul_le_mul_of_nonneg_right hp (show 0 <= u - e by omega)
  simp at h2
  rw [Int.mul_sub e e 1, Int.mul_one] at h1
  omega

/-- Same case with s weight-four radicals. -/
theorem largeCaseSemi (u e p s : Int)
    (hp : 1 <= p) (heu : e < u)
    (hpack : p * (u - 1) <= (e + p) * (e - 1) - s * (e - 4)) :
    u <= e * e - s * (e - 4) := by
  have h1 : p * (u - e) <= e * (e - 1) - s * (e - 4) := by
    simp only [Int.mul_sub, Int.add_mul] at hpack ⊢
    omega
  have h2 := Int.mul_le_mul_of_nonneg_right hp (show 0 <= u - e by omega)
  simp at h2
  rw [Int.mul_sub e e 1, Int.mul_one] at h1
  omega

/-- If w is the largest low weight, the stronger mass bound is multiplicative. -/
theorem largeCaseWeight (u e p w : Int)
    (hp : 1 <= p) (hwu : w < u)
    (hpack : p * (u - 1) <= (e + p) * (w - 1)) : u - w <= e * (w - 1) := by
  have h1 : p * (u - w) <= e * (w - 1) := by
    simp only [Int.mul_sub, Int.add_mul] at hpack ⊢
    omega
  have h2 := Int.mul_le_mul_of_nonneg_right hp (show 0 <= u - w by omega)
  simp at h2
  omega

/-- No large radical: incidence forces at least four missing maximal parts. -/
theorem maxParts (u a : Int) (hu : 1 <= u)
    (hinc : a * (4*u-1) <= 4*(4*u*u-1)) : a <= 4*u := by
  by_cases hn : a <= 4*u
  · exact hn
  have h1 := Int.mul_le_mul_of_nonneg_right (show 4*u+1 <= a by omega)
    (show 0 <= 4*u-1 by omega)
  simp only [Int.add_mul, Int.mul_sub, Int.mul_one, Int.one_mul,
    Int.mul_assoc] at h1 hinc
  have eq : u*(4*u) = 4*(u*u) := by ac_rfl
  rw [eq] at h1
  omega

/-- Mass bound implies enough maximal parts for the local incidence argument. -/
theorem numerousMaxParts (u e p : Int) (hu : 1 <= u) (he : 0 <= e)
    (heu : e < u) (_hp : 0 <= p)
    (hpack : 4*(p*u+e) <= (e-3+p)*u) : 11*u < 3*(4*u+4-p) := by
  have h1 : (3*p-e+3)*u <= -4*e := by
    simp only [Int.add_mul, Int.sub_mul, Int.mul_add, Int.mul_assoc] at hpack ⊢
    omega
  have h2 : 3*p-e+3 <= 0 := by
    by_cases hn : 3*p-e+3 <= 0
    · exact hn
    have h := Int.mul_le_mul_of_nonneg_right (show 1 <= 3*p-e+3 by omega)
      (show 0 <= u by omega)
    simp at h
    omega
  omega

/-- The expected number of maximal parts in a hyperplane through a low part
    is strictly above three. -/
theorem incidenceFour (u a w : Int) (hu : 1 <= u)
    (hw : 0 <= w) (hwu : 4*w <= u) (ha : 11*u < 3*a) :
    3*(4*u*u-w) < a*(4*u-w) := by
  have ha0 : 0 <= a := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left (show 15*u <= 4*(4*u-w) by omega) ha0
  have h2 := Int.mul_le_mul_of_nonneg_right (show 11*u <= 3*a by omega)
    (show 0 <= 15*u by omega)
  have h3 := Int.mul_le_mul_of_nonneg_right hu (show 0 <= u by omega)
  have eq1 : a*(15*u) = 15*(a*u) := by ac_rfl
  have eq2 : a*(4*(4*u-w)) = 4*(a*(4*u-w)) := by ac_rfl
  have eq3 : (11*u)*(15*u) = 165*(u*u) := by
    calc
      _ = (11*15)*(u*u) := by ac_rfl
      _ = _ := by rfl
  have eq4 : (3*a)*(15*u) = 45*(a*u) := by
    calc
      _ = (3*15)*(a*u) := by ac_rfl
      _ = _ := by rfl
  rw [eq1, eq2] at h1
  rw [eq3, eq4] at h2
  simp at h3
  have eq5 : 4*u*u = 4*(u*u) := by ac_rfl
  rw [eq5]
  omega

/-- No-large case: the low-part mass bound with all weights <= e. -/
theorem smallCaseSemi (u e p s : Int)
    (hp : 4 <= p) (heu : e < u)
    (hpack : p*(u-1)+3 <= (e-3+p)*(e-1) - s*(e-4)) :
    4*u <= e*e - s*(e-4) := by
  have h1 : p*(u-e)+3 <= (e-3)*(e-1) - s*(e-4) := by
    simp only [Int.mul_sub, Int.add_mul, Int.sub_mul, Int.mul_one] at hpack ⊢
    omega
  have h2 := Int.mul_le_mul_of_nonneg_right hp (show 0 <= u-e by omega)
  rw [Int.sub_mul e 3 (e-1), Int.mul_sub e e 1, Int.mul_one] at h1
  omega

/-- At the pure square threshold, a weight-four part forces strictness. -/
theorem semiStrict (v e s : Int) (he : e = v) (hv : 4 < v) (hs : 1 <= s)
    (h : v*v <= e*e - s*(e-4)) : False := by
  subst e
  have h1 := Int.mul_le_mul_of_nonneg_right hs (show 0 <= v-4 by omega)
  simp at h1
  omega

/-- Power-of-four rounding: a low-weight cap below 2v forces a contradiction
    when u=v^2 and the possible weights below 2v are at most v/2. -/
theorem oddRounding (v e w : Int) (hv : 1 <= v) (hw : 1 <= w)
    (he : 0 <= e) (hev : e < 2*v) (hwv : 2*w <= v)
    (h : v*v-w <= e*(w-1)) : False := by
  have h1 := Int.mul_le_mul_of_nonneg_right (show e <= 2*v by omega)
    (show 0 <= w-1 by omega)
  have h2 := Int.mul_le_mul_of_nonneg_right hwv (show 0 <= v by omega)
  have eq1 : 2*v*(w-1) = 2*w*v-2*v := by
    rw [Int.mul_sub, Int.mul_one]
    have eq : 2*v*w = 2*w*v := by ac_rfl
    rw [eq]
  rw [eq1] at h1
  omega

end OddHalfGap109
#print axioms OddHalfGap109.largeCaseBound
#print axioms OddHalfGap109.largeCaseSemi
#print axioms OddHalfGap109.largeCaseWeight
#print axioms OddHalfGap109.maxParts
#print axioms OddHalfGap109.numerousMaxParts
#print axioms OddHalfGap109.incidenceFour
#print axioms OddHalfGap109.smallCaseSemi
#print axioms OddHalfGap109.semiStrict
#print axioms OddHalfGap109.oddRounding
