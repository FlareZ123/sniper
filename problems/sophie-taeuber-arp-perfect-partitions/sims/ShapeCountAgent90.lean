import Std

/-! Arithmetic of the minimum-width normalization for convex polyiamonds.
The geometric fact that every shape is a parallelogram with two corner
triangles removed, the finite-field solution count and the prime-number
estimate are given in the accompanying manuscript, not assumed as Lean
axioms. -/
namespace ShapeCount90

def area (a b c d : Int) : Int := 2*a*b-c*c-d*d

def valid (a b c d : Int) : Prop :=
  0<a ∧ a≤b ∧ 0≤c ∧ c≤a ∧ 0≤d ∧ d≤a ∧ c+d≤b

theorem min_width_bound {a b c d : Int} (h : valid a b c d) :
    a*a ≤ area a b c d ∧ c*c ≤ area a b c d ∧
    d*d ≤ area a b c d ∧ 2*a*b ≤ 3*area a b c d := by
  rcases h with ⟨ha,hab,hc,hca,hd,hda,hs⟩
  have hcc : c*c ≤ a*c := Int.mul_le_mul_of_nonneg_right hca hc
  have hdd : d*d ≤ a*d := Int.mul_le_mul_of_nonneg_right hda hd
  have hsum : a*(c+d) ≤ a*b := Int.mul_le_mul_of_nonneg_left hs (by omega)
  have hab2 : a*a ≤ a*b := Int.mul_le_mul_of_nonneg_left hab (by omega)
  have hca2 : c*a ≤ a*a := Int.mul_le_mul_of_nonneg_right hca (by omega)
  have hda2 : d*a ≤ a*a := Int.mul_le_mul_of_nonneg_right hda (by omega)
  unfold area
  grind

-- A sufficiently small width a and two cutoffs in [0,a] describe
-- a valid minimum-width normalized polygon. The sharp sufficient condition
-- K >= 2a^2 (instead of 4a^2) also guarantees the third span >= a.
theorem lower_shape {K a b c d : Int} (ha : 0<a)
    (hc : 0≤c ∧ c≤a) (hd : 0≤d ∧ d≤a)
    (hk : 2*a*a≤K) (heq : 2*a*b=K+c*c+d*d) :
    valid a b c d ∧ area a b c d=K := by
  have hcc : 0≤c*c := Int.mul_nonneg hc.1 hc.1
  have hdd : 0≤d*d := Int.mul_nonneg hd.1 hd.1
  have hb : a≤b := by
    by_cases hn : a≤b
    · exact hn
    · have hlt : (2*a)*b < (2*a)*a := Int.mul_lt_mul_of_pos_left (by omega) (by omega)
      grind
  have hc' : 0≤(a-c)*(a-c) := Int.mul_nonneg (by omega) (by omega)
  have hd' : 0≤(a-d)*(a-d) := Int.mul_nonneg (by omega) (by omega)
  have hs : c+d≤b := by
    by_cases hn : c+d≤b
    · exact hn
    · have hlt : (2*a)*b < (2*a)*(c+d) := Int.mul_lt_mul_of_pos_left (by omega) (by omega)
      grind
  refine ⟨⟨ha,hb,hc.1,hc.2,hd.1,hd.2,hs⟩,?_⟩
  unfold area
  omega

-- Reflection of the first cutoff preserves its square modulo a, and if a
-- is odd toggles the parity of the sum of squares.  The integer witness
-- in the first conjunct avoids relying on unformalized modular notation.
theorem cutoff_reflection {a c : Int} (_ha : 0<a) (hc : 0≤c ∧ c≤a) :
    0≤a-c ∧ a-c≤a ∧ (a-c)*(a-c)-c*c=a*(a-2*c) := by
  refine ⟨by omega,by omega,?_⟩
  grind

-- If the sum K+c²+d² is a multiple of the odd a, reflect c if
-- necessary to make the quotient even.  Construct b explicitly;
-- no primality assumption is needed for this step.
theorem parity_lift {K a c d q : Int} (ha : 0<a)
    (hodd : a%2=1) (hc : 0≤c ∧ c≤a) (hd : 0≤d ∧ d≤a)
    (h : K+c*c+d*d=a*q) (hk : 2*a*a≤K) :
    ∃ c' b : Int, (c'=c ∨ c'=a-c) ∧
      valid a b c' d ∧ area a b c' d=K := by
  by_cases hq : q%2=0
  · have eq : q=2*(q/2) := by omega
    have heq : 2*a*(q/2)=K+c*c+d*d := by grind
    exact ⟨c,q/2,Or.inl rfl,lower_shape ha hc hd hk heq⟩
  · have href := cutoff_reflection ha hc
    let q' := q+a-2*c
    have hq' : q'%2=0 := by omega
    have he : q'=2*(q'/2) := by omega
    have hs : K+(a-c)*(a-c)+d*d=a*q' := by dsimp [q']; grind
    have heq : 2*a*(q'/2)=K+(a-c)*(a-c)+d*d := by grind
    exact ⟨a-c,q'/2,Or.inr rfl,lower_shape ha ⟨href.1,href.2.1⟩ hd hk heq⟩

-- Distinct normalized prime widths cannot be the same congruence orbit:
-- this is the arithmetic minimum of the three directional spans. The
-- invariance of their multiset under Euclidean congruence is in prose.
def minimumSpan (a b c d : Int) : Int := min a (min b (a+b-c-d))

theorem minimumSpan_eq {a b c d : Int} (h : valid a b c d) :
    minimumSpan a b c d=a := by
  rcases h with ⟨ha,hab,hc,hca,hd,hda,hs⟩
  have hz : a≤a+b-c-d := by omega
  exact Int.min_eq_left (Int.le_min.mpr ⟨hab,hz⟩)

-- Translation into hex(n): x0 in [-n,n-a], y0 in [-n,n-b],
-- and x0+y0 in [-n-c,n-(a+b-d)]. The four interval-overlap
-- inequalities are exactly the three width bounds and the two
-- a+b-c, a+b-d bounds, with no rational-to-integer gap.
def Fits (n a b c d : Int) : Prop :=
  ∃ x y : Int, -n≤x ∧ x+a≤n ∧ -n≤y ∧ y+b≤n ∧
    -n≤x+y+c ∧ x+y+a+b-d≤n

theorem fit_iff {n a b c d : Int} (hn : 0≤n) :
    Fits n a b c d ↔ a≤2*n ∧ b≤2*n ∧ a+b-c-d≤2*n ∧
      a+b-c≤3*n ∧ a+b-d≤3*n := by
  constructor
  · intro ⟨x,y,hx,hxa,hy,hyb,hz,hzd⟩
    omega
  · intro ⟨ha,hb,hz,hc,hd⟩
    let z := max (-2*n) (-n-c)
    have hz1 : -2*n≤z := Int.le_max_left _ _
    have hz2 : -n-c≤z := Int.le_max_right _ _
    have hz3 : z≤2*n-a-b := Int.max_le.mpr ⟨by omega,by omega⟩
    have hz4 : z≤n-a-b+d := Int.max_le.mpr ⟨by omega,by omega⟩
    let x := max (-n) (z-n+b)
    have hx1 : -n≤x := Int.le_max_left _ _
    have hx2 : z-n+b≤x := Int.le_max_right _ _
    have hx3 : x≤n-a := Int.max_le.mpr ⟨by omega,by omega⟩
    have hx4 : x≤z+n := Int.max_le.mpr ⟨by omega,by omega⟩
    exact ⟨x,z-x,by omega,by omega,by omega,by omega,by omega,by omega⟩

-- Let L be a positive common length bound (used as sqrt(K) in the
-- real estimate). Integer inequalities for a scaled square-root window
-- suffice to bound both large spans by 3L/2, for K <= L^2.
theorem span_bounds {K a b c d L : Int}
    (h : valid a b c d) (hK : area a b c d=K)
    (hL : 0<L) (hKL : K≤L*L) (hlo : 2*L≤3*a) (hhi : 4*a≤3*L) :
    2*b≤3*L ∧ 2*(a+b-c-d)≤3*L ∧ 4*(a+b)≤9*L := by
  rcases h with ⟨ha,hab,hc,hca,hd,hda,hs⟩
  have hcc : c*c≤a*a := by
    have H := Int.mul_le_mul_of_nonneg_right hca hc
    have H' := Int.mul_le_mul_of_nonneg_left hca (show 0≤a by omega)
    grind
  have hdd : d*d≤a*a := by
    have H := Int.mul_le_mul_of_nonneg_right hda hd
    have H' := Int.mul_le_mul_of_nonneg_left hda (show 0≤a by omega)
    grind
  have hcc' : (a-c)*(a-c)≤a*a := by
    have H : (a-c)*(a-c)≤a*(a-c) := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    have H' : a*(a-c)≤a*a := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    omega
  have hdd' : (a-d)*(a-d)≤a*a := by
    have H : (a-d)*(a-d)≤a*(a-d) := Int.mul_le_mul_of_nonneg_right (by omega) (by omega)
    have H' : a*(a-d)≤a*a := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
    omega
  have h1 : 2*L*L≤3*a*L := Int.mul_le_mul_of_nonneg_right hlo (by omega)
  have h2 : 4*a*a≤3*L*a := Int.mul_le_mul_of_nonneg_right hhi (by omega)
  have h3 : 2*(K+c*c+d*d)≤6*L*a := by grind
  have h4 : 2*(K+(a-c)*(a-c)+(a-d)*(a-d))≤6*L*a := by grind
  unfold area at hK
  have hb' : 2*b≤3*L := by
    by_cases hn : 2*b≤3*L
    · exact hn
    · have H : (2*a)*(3*L)<(2*a)*(2*b) := Int.mul_lt_mul_of_pos_left (by omega) (by omega)
      grind
  have hz' : 2*(a+b-c-d)≤3*L := by
    by_cases hn : 2*(a+b-c-d)≤3*L
    · exact hn
    · have H : (2*a)*(3*L)<(2*a)*(2*(a+b-c-d)) := Int.mul_lt_mul_of_pos_left (by omega) (by omega)
      grind
  exact ⟨hb',hz',by omega⟩

-- Any such spans fit when 3L <= 4n. This lemma is purely integer;
-- the manuscript uses the corresponding real bounds with L=sqrt(K).
theorem fit_from_span_bounds {n a b c d L : Int}
    (hn : 0≤n) (hc : 0≤c) (hd : 0≤d)
    (ha : 4*a≤3*L) (hb : 2*b≤3*L) (hz : 2*(a+b-c-d)≤3*L)
    (hab : 4*(a+b)≤9*L) (hL : 3*L≤4*n) : Fits n a b c d := by
  apply (fit_iff hn).2
  omega

#print axioms min_width_bound
#print axioms lower_shape
#print axioms cutoff_reflection
#print axioms parity_lift
#print axioms minimumSpan_eq
#print axioms fit_iff
#print axioms span_bounds
#print axioms fit_from_span_bounds
end ShapeCount90
