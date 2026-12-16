import Std

/- Scaled arithmetic for the balanced-cut parity-factor extension.
   The graph-theoretic incidence identities and Lovasz's theorem are analytic. -/
namespace BiregularBalancedCut61

/-- A balanced cut with k edges from each shore, j edges into T, and b
    edges into the chosen shore of S has k <= b+j. The shortfall of
    its weighted boundary can be charged at rate r-2*t to those edges. -/
theorem balanced_cut_charge (r t k j b : Int)
    (hr : 0 ≤ r) (ht : 0 ≤ t) (hhalf : 2*t ≤ r)
    (hk : 1 ≤ k) (hb : k ≤ b+j) :
    r ≤ t*(2*k-j)+(r-t)*j+(r-2*t)*b := by
  have h1 := Int.mul_nonneg hr (show 0 ≤ k-1 by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ r-2*t by omega) (show 0 ≤ b+j-k by omega)
  grind

/-- Half-bias interval with opposite parity when D is a multiple of four.
    Integer identities also establish nonnegative lower/upper endpoints. -/
theorem half_bias_endpoints (r s : Nat) (hs : 3 ≤ s) (hrs : s≤r)
    (hr : r%2=1) (hso : s%2=1) (hd : (r-s)%4=0) :
    let t := (r-1)/2
    let lo := (s-3)/2
    let hi := (s+1)/2
    2*t+1=r ∧ lo+2=hi ∧ hi≤s ∧ t%2≠hi%2 ∧
      3*t≥r ∧ 2*t≤r ∧ t+1≥hi := by
  dsimp
  omega

/-- The two inequalities bracketing the fractional half-bias B degree,
    together with the upper-slack budget. All are cleared of denominators. -/
theorem half_bias_slack (r s : Int) (hs : 3≤s) (hrs : s≤r) :
    r*(s-3) ≤ (r-1)*s ∧ (r-1)*s ≤ r*(s+1) ∧
    2*r ≤ 3*(r-1) ∧ 0 ≤ r-s ∧
    (r-1)*s+(s+1)*r≥2*r*s := by
  have h1 := Int.mul_nonneg (show 0≤r by omega) (show 0≤3 by omega)
  grind

/-- The prime-run interval bracket and slack. The input inequality is
    r/s >= (2*l+1)/(2*l-3), with l>=2. -/
theorem prime_run_scaled (r s l : Int)
    (hs : 3≤s) (hrs : s≤r) (hl : 2≤l)
    (hlo : (2*l+1)*s ≤ (2*l-3)*r) :
    r*(s+3-2*l) ≤ (r-2*l-1)*s ∧
    (r-2*l-1)*s ≤ r*(s+2*l-1) ∧
    (r-2*l-1)*s+(s+2*l-1)*r ≥ 2*r*s := by
  have h1 := Int.mul_nonneg (show 0≤r by omega) (show 0≤4*l-2 by omega)
  have h2 := Int.mul_nonneg (show 0≤s by omega) (show 0≤2*l+1 by omega)
  grind

/-- Positive bounds and opposite parity of the prime-run endpoints. -/
theorem prime_run_endpoints (r s l : Nat)
    (hs : 3≤s) (hr : r%2=1) (hso : s%2=1) (hgap : (r-s)%4=2)
    (hrs : s≤r) (hl : 2≤l) (hlcap : 2*l≤s+1) (ht : 2*l+1≤r) :
    let t := (r-1)/2-l
    let lo := (s+3)/2-l
    let hi := (s-1)/2+l
    2*t+2*l+1=r ∧ lo+2*(l-1)=hi ∧ hi≤s ∧ t%2≠lo%2 ∧
    t%2≠hi%2 := by
  dsimp
  omega

/-- If g>=5 divides both odd degrees and r>=3*g, then l<=g-1
    suffices for alpha=t/r >=1/g. -/
theorem prime_run_connectivity_large (r g l : Int)
    (hg : 5≤g) (hr : 3*g≤r) (hl : 0≤l) (hlg : l≤g-1) :
    2*r ≤ g*(r-2*l-1) := by
  have h1 := Int.mul_nonneg (show 0≤g-2 by omega) (show 0≤r-3*g by omega)
  have h2 := Int.mul_nonneg (show 0≤g by omega) (show 0≤g-1-l by omega)
  have h3 := Int.mul_nonneg (show 0≤g by omega) (show 0≤g-5 by omega)
  grind

/-- For g=3 the run has l=2 and r>=15 gives the same connectivity bound. -/
theorem prime_run_connectivity_three (r : Int) (hr : 15≤r) :
    2*r≤3*(r-5) := by omega

/-- For p>=5, a run of p-1 primitive odd differences yields the optimal
    ratio obstruction for parity intervals at or below half, when no
    truncation by the smaller ordinary degree is involved. -/
theorem ratio_obstruction_large (p k : Int)
    (hp : 5≤p) (hk : p≤k) :
    (2*p-1)*(2*p-4) < (2*k+1)*(2*p-5) := by
  have h1 := Int.mul_nonneg (show 0≤2*p-5 by omega) (show 0≤2*(k-p) by omega)
  grind

/-- The signed difference h-2*i is primitive modulo 2*h whenever h
    is odd and i is coprime to h; negative differences are included. -/
theorem signed_primitive_run (h i : Nat) (ho : h%2=1) (hc : Nat.Coprime h i) :
    Int.gcd (2*(h:Int)) ((h:Int)-2*(i:Int))=1 := by
  let d := Int.gcd (2*(h:Int)) ((h:Int)-2*(i:Int))
  have hd1 : (d:Int) ∣ 2*(h:Int) := Int.gcd_dvd_left _ _
  have hd2 : (d:Int) ∣ (h:Int)-2*(i:Int) := Int.gcd_dvd_right _ _
  have hdodd : d%2=1 := by
    by_cases hn : d%2=1
    · exact hn
    · have he : 2 ∣ d := Nat.dvd_of_mod_eq_zero (by omega)
      have he' : (2:Int) ∣ (d:Int) := Int.natCast_dvd_natCast.mpr he
      have hh := Int.dvd_iff_emod_eq_zero.mp (Int.dvd_trans he' hd2)
      omega
  have hdco : Nat.Coprime d 2 := by
    rw [Nat.coprime_iff_gcd_eq_one, Nat.gcd_comm d 2, Nat.gcd_rec, hdodd]
    decide
  have hdn : d ∣ 2*h := by
    apply Int.natCast_dvd_natCast.mp
    simpa using hd1
  have hdh : d ∣ h := Nat.Coprime.dvd_of_dvd_mul_left hdco hdn
  have hdh' : (d:Int) ∣ (h:Int) := Int.natCast_dvd_natCast.mpr hdh
  have hdi' : (d:Int) ∣ 2*(i:Int) := by
    have hh := Int.dvd_sub hdh' hd2
    have heq : (h:Int)-((h:Int)-2*(i:Int))=2*(i:Int) := by omega
    rw [heq] at hh
    exact hh
  have hdi : d ∣ i := by
    apply Nat.Coprime.dvd_of_dvd_mul_left hdco
    apply Int.natCast_dvd_natCast.mp
    simpa using hdi'
  exact Nat.gcd_eq_one_iff.mp hc.gcd_eq_one d hdh hdi

#print axioms balanced_cut_charge
#print axioms half_bias_endpoints
#print axioms half_bias_slack
#print axioms prime_run_scaled
#print axioms prime_run_endpoints
#print axioms prime_run_connectivity_large
#print axioms prime_run_connectivity_three
#print axioms ratio_obstruction_large
#print axioms signed_primitive_run
end BiregularBalancedCut61
