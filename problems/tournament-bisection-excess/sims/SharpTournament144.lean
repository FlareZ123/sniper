import Std.Tactic

namespace SharpTournament144

-- All quantities here are mathematical integers.  The two endpoint signs on
-- the selection errors are supplied by the actual extreme cut profiles.
def absI (x : Int) : Int := max x (-x)

theorem absI_le_iff (x b : Int) : absI x ≤ b ↔ x ≤ b ∧ -x ≤ b := by
  exact Int.max_le

theorem positive_residual (k L a e h J Em Ep : Int)
    (hm : Em ≤ 0) (hp : Ep ≤ e)
    (gm : k - L ≤ k - a - e - 2*h*J + 2*Em)
    (gp : k - L ≤ k - a - e + 2*h*J + 2*Ep) :
    a + absI (2*h*J + e) ≤ L := by
  have hh : absI (2*h*J+e) ≤ L-a := by
    rw [absI_le_iff]
    constructor <;> omega
  omega

theorem negative_residual (k L g e s J Em Ep : Int)
    (hm : 0 ≤ Em) (hp : e ≤ Ep)
    (gm : -k + g - (2*s+1)*J - e + 2*Em ≤ -k+L)
    (gp : -k + g + (2*s+1)*J - e + 2*Ep ≤ -k+L) :
    g + absI (-(2*s+1)*J - e) ≤ L := by
  have hnorm : -(2*s+1)*J = -((2*s+1)*J) := Int.neg_mul _ _
  have hh : absI (-(2*s+1)*J-e) ≤ L-g := by
    rw [absI_le_iff, hnorm]
    constructor <;> omega
  omega

theorem force_delta_zero (k d : Int) (hk : 0 < k)
    (hl : -k < k*(1-2*d)) (hu : k*(1-2*d) < 3*k) : d=0 := by
  by_cases hn : d = 0
  · exact hn
  · have cases : d ≤ -1 ∨ 1 ≤ d := by omega
    rcases cases with h | h
    · have h' : 3 ≤ 1-2*d := by omega
      have H := Int.mul_le_mul_of_nonneg_left h' (Int.le_of_lt hk)
      omega
    · have h' : 1-2*d ≤ -1 := by omega
      have H := Int.mul_le_mul_of_nonneg_left h' (Int.le_of_lt hk)
      omega

theorem force_delta_one (k d : Int) (hk : 0 < k)
    (hl : -3*k < k*(1-2*d)) (hu : k*(1-2*d) < k) : d=1 := by
  by_cases hn : d = 1
  · exact hn
  · have cases : d ≤ 0 ∨ 2 ≤ d := by omega
    rcases cases with h | h
    · have h' : 1 ≤ 1-2*d := by omega
      have H := Int.mul_le_mul_of_nonneg_left h' (Int.le_of_lt hk)
      omega
    · have h' : 1-2*d ≤ -3 := by omega
      have H := Int.mul_le_mul_of_nonneg_left h' (Int.le_of_lt hk)
      omega

theorem count_identity (k s h a b g e : Int)
    (total : (2*s+1)*(-k+a)+2*(k-s-h)*b+2*h*(k-g)+e=0) :
    k*(1-2*(b-(s-h))) = a+2*s*(a-b)-2*h*(g+b)+e := by
  grind

theorem positive_rearrangement (k s h a b g e : Int)
    (total : (2*s+1)*(-k+a)+2*(k-s-h)*b+2*h*(k-g)+e=0) :
    let t := s-h
    let delta := b-t
    let r := 2*h*(a-g-2*b)+e
    k*(1-2*delta) = a+2*t*(a-t-delta)+r := by
  dsimp
  grind

theorem negative_rearrangement (k s h a b g e : Int)
    (total : (2*s+1)*(-k+a)+2*(k-s-h)*b+2*h*(k-g)+e=0) :
    let u := h-s
    let delta := b+u
    let r := -(2*s+1)*(a-g-2*b)-e
    k*(1-2*delta) = g-2*u+2*delta-2*u*(g-u+delta)-r := by
  dsimp
  grind

-- The exact near-product representation, including positivity and the cost.
-- The condition on the main term is automatic for large k in the prose proof.
theorem positive_product (k t a r L : Int)
    (ht : 0 ≤ t) (hmain : 0 < 2*t*(a-t))
    (he : k=a+2*t*(a-t)+r) (hcost : a+absI r≤L) :
    ∃ p q : Int, 1 < p ∧ 1 < q ∧ p=2*t+1 ∧ q=2*(a-t)+1 ∧
      2*k+1=p*q+2*r ∧ (p+q-2)/2 + absI r ≤ L := by
  have ht' : 0 < t := by
    by_cases hh : t=0
    · simp [hh] at hmain
    · omega
  have hq : 0 < a-t := by
    by_cases hh : 0 < a-t
    · exact hh
    · have h2 := Int.mul_nonpos_of_nonneg_of_nonpos (show 0≤2*t by omega) (show a-t≤0 by omega)
      omega
  refine ⟨2*t+1, 2*(a-t)+1, by omega, by omega, rfl, rfl, ?_, ?_⟩
  · grind
  · have H : (2*t+1+ (2*(a-t)+1)-2)/2 = a := by omega
    rw [H]
    exact hcost

theorem negative_product (k u g r L : Int)
    (hu : 1 ≤ u) (hmain : 0 < 2*u*(g-u))
    (he : k=2*u*(g-u)+4*u-g-2+r) (hcost : g+absI r≤L) :
    ∃ p q : Int, 0 < p ∧ 1 < q ∧ p=2*u-1 ∧ q=2*(g-u)+3 ∧
      2*k+1=p*q+2*r ∧ (p+q-2)/2 + absI r ≤ L := by
  have hq : 0 < g-u := by
    by_cases hh : 0 < g-u
    · exact hh
    · have h2 := Int.mul_nonpos_of_nonneg_of_nonpos (show 0≤2*u by omega) (show g-u≤0 by omega)
      omega
  refine ⟨2*u-1, 2*(g-u)+3, by omega, by omega, rfl, rfl, ?_, ?_⟩
  · grind
  · have H : (2*u-1+ (2*(g-u)+3)-2)/2 = g := by omega
    rw [H]
    exact hcost

-- Degree-profile construction: p=2s+1, q=2v+1, n=pq+2r. The low
-- degrees are s+v+epsilon_i, with epsilon_i all 0 or sgn(r) and sum r.
-- Each middle degree is k+s. If u low vertices are selected, the cut
-- deviation is k*s-u*(k-v)+E, where E is their total epsilon.
def profileSum (s v r u E : Int) : Int :=
  let k := 2*s*v+s+v+r
  k*s-u*(k-v)+E

theorem profile_at_s (s v r E : Int) : profileSum s v r s E = s*v+E := by
  simp [profileSum]
  grind

theorem profile_at_succ (s v r E : Int) :
    profileSum s v r (s+1) E = -s*(v+1)-r+E := by
  simp [profileSum]
  grind

theorem profile_step (s v r u E ep : Int) (hs : 1≤s) (hv : 1≤v)
    (hr : -s≤r) (he : ep≤1) :
    profileSum s v r (u+1) (E+ep) < profileSum s v r u E := by
  have hmul := Int.mul_le_mul_of_nonneg_left hv (show 0≤2*s by omega)
  simp [profileSum]
  grind

theorem profile_abs_lower (s v r u E : Int)
    (hs : 1≤s) (hv : 1≤v) (hrlo : -s≤r) (_hrhi : r≤s)
    (hElo : min r 0 ≤ E) (hEhi : E≤max r 0) :
    s*v+min r 0 ≤ absI (profileSum s v r u E) := by
  have hprod := Int.mul_le_mul_of_nonneg_left hv (show 0≤s by omega)
  have hprod' := Int.mul_le_mul_of_nonneg_left hv (show 0≤2*s by omega)
  have hstep : 0≤2*s*v+s+r := by grind
  by_cases hu : u≤s
  · have hmul := Int.mul_nonneg (show 0≤s-u by omega) hstep
    have hh : s*v+min r 0 ≤ profileSum s v r u E := by
      simp [profileSum]
      grind
    have H : profileSum s v r u E ≤ absI (profileSum s v r u E) := Int.le_max_left _ _
    omega
  · have hmul := Int.mul_nonneg (show 0≤u-s-1 by omega) hstep
    have hh : profileSum s v r u E ≤ -(s*v+min r 0) := by
      have hx : max r 0 - r = -min r 0 := by
        simp [Int.max_def, Int.min_def]
        split <;> omega
      -- At u=s+1 the upper sum is -s*(v+1)-min(r,0).
      -- It is below -(sv+min(r,0)) by exactly s.
      simp [profileSum]
      grind
    have H : -profileSum s v r u E ≤ absI (profileSum s v r u E) := Int.le_max_right _ _
    omega

theorem profile_attains (s v r : Int)
    (hs : 1≤s) (hv : 1≤v) (hrlo : -s≤r) :
    absI (profileSum s v r s (min r 0)) = s*v+min r 0 := by
  rw [profile_at_s]
  have hh := Int.mul_le_mul_of_nonneg_left hv (show 0≤s by omega)
  have h : 0≤s*v+min r 0 := by
    simp [Int.min_def]
    split <;> omega
  exact Int.max_eq_left (by omega)

theorem attained_cost (s v r : Int) :
    2*s*v+s+v+r-2*(s*v+min r 0)=s+v+absI r := by
  have hh : 2*s*v=2*(s*v) := by grind
  rw [hh]
  simp [absI, Int.max_def, Int.min_def]
  split <;> split <;> omega

theorem product_order (s v r : Int) :
    2*(2*s*v+s+v+r)+1=(2*s+1)*(2*v+1)+2*r := by
  grind

#print axioms positive_residual
#print axioms negative_residual
#print axioms force_delta_zero
#print axioms force_delta_one
#print axioms count_identity
#print axioms positive_rearrangement
#print axioms negative_rearrangement
#print axioms positive_product
#print axioms negative_product
#print axioms profile_at_s
#print axioms profile_at_succ
#print axioms profile_step
#print axioms profile_abs_lower
#print axioms profile_attains
#print axioms attained_cost
#print axioms product_order

end SharpTournament144
