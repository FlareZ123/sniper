import Std
namespace EllipseSkipThreshold9
set_option maxHeartbeats 0

-- The real part of the second elementary symmetric function, grouped into
-- outer and inner pairs. Trigonometric identities supply the pair sums.
theorem secondCoefficient (c1 s1 c2 s2 c3 s3 c4 s4 : Rat) :
  (c1*c2-s1*s2)+(c1*c3-s1*s3)+(c1*c4-s1*s4)+
  (c2*c3-s2*s3)+(c2*c4-s2*s4)+(c3*c4-s3*s4) =
  (c1*c4-s1*s4)+(c2*c3-s2*s3)+
    (c1+c4)*(c2+c3)-(s1+s4)*(s2+s3) := by grind

theorem symmetric_pair_sums (a b c s : Rat) (h : c*c+s*s=1) :
  (2*c*a)*(2*c*b)-(2*s*a)*(-2*s*b)=4*a*b := by grind

-- a = cos(outer halfspan), b = cos(inner halfspan), m = cos(2 midpoint).
-- Vieta gives (R+1)/(R-1)=m+2*a*b, with a>0, b,m<=1.
theorem span_bound (R a b m : Rat) (hR : 1<R) (ha : 0≤a)
    (hb : b≤1) (hm : m≤1) (hv : R+1=(R-1)*(m+2*a*b)) :
    1 ≤ (R-1)*a := by
  have h1 := Rat.mul_nonneg ha (show 0≤1-b by grind)
  have h2 := Rat.mul_nonneg (show 0≤R-1 by grind) (show 0≤1+2*a-(m+2*a*b) by grind)
  grind

theorem sq_nonneg (x : Rat) : 0≤x*x := by
  by_cases hx : 0≤x
  · exact Rat.mul_nonneg hx hx
  · have h := Rat.mul_nonneg (show 0≤ -x by grind) (show 0≤ -x by grind)
    grind

theorem strict_threshold (R c s : Rat) (hR : 1<R)
    (hc : 0≤c) (hs : c*c+s*s=1) (hbound : 1≤(R-1)*c)
    (hth : 3*(R-1)*(R-1)<4) : 4*s*s<1 := by
  have hprod := Rat.mul_nonneg (show 0≤(R-1)*c-1 by grind) (show 0≤(R-1)*c+1 by grind)
  have hsq : 1≤(R-1)*(R-1)*c*c := by grind
  by_cases h : 4*s*s<1
  · exact h
  have h1 := Rat.mul_nonneg (sq_nonneg (R-1)) (show 0≤3-4*c*c by grind)
  grind

theorem weak_threshold (R c s : Rat) (hR : 1<R)
    (hc : 0≤c) (hs : c*c+s*s=1) (hbound : 1≤(R-1)*c)
    (hth : 3*(R-1)*(R-1)≤4) : 4*s*s≤1 := by
  have hprod := Rat.mul_nonneg (show 0≤(R-1)*c-1 by grind) (show 0≤(R-1)*c+1 by grind)
  have hsq : 1≤(R-1)*(R-1)*c*c := by grind
  by_cases h : 4*s*s≤1
  · exact h
  have h1 := Rat.mul_pos (Rat.mul_pos (show 0<R-1 by grind) (show 0<R-1 by grind)) (show 0<3-4*c*c by grind)
  grind

theorem span_equality (R c b m : Rat) (hR : 1<R) (hc : 0<c)
    (hb : b≤1) (hm : m≤1) (hv : R+1=(R-1)*(m+2*c*b))
    (h : (R-1)*c=1) : m=1 ∧ b=1 := by
  have hp := Rat.mul_nonneg (show 0≤c by grind) (show 0≤1-b by grind)
  have hs : (R-1)*(1-m+2*c*(1-b))=0 := by grind
  have hsum : 1-m+2*c*(1-b)=0 := by grind
  have hb' : c*(1-b)=0 := by grind
  grind

-- Cap and far-tip estimates, with the safe enclosing range R <= 13/6.
theorem cap_constant : (13:Nat)*2500 < 34992 := by decide
theorem stationary_constant : (27378:Nat)*10 > 6859*39 := by decide
theorem tip_constant : (19/6:Rat)+7/15000+13/150 < 39/10 := by grind

-- Difference of squared interval endpoints in the sharp obstruction.
theorem interval_factor (R : Rat) :
  (3*R+1)*(3*R+1)*(R-1)-(3*R-1)*(3*R-1)*R =
    3*(R-1)*(R-1)-4 := by grind

theorem counterexample_gap (R t : Rat) (ht : 0<t) (ht' : t<1)
    (h1 : 1<R*(1-t*t)) (h2 : 3*R-1 < (3*R+1)*t) :
    4 < 4*R*(1-t*t) ∧
    4*R*(1-t*t) < R*(1-t*t)+(1+t)*(1+t) ∧
    4 < 4*R*(1-t*t)+4*t*t := by
  have h := Rat.mul_pos (show 0<1+t by grind) (show 0<1+t-3*R*(1-t) by grind)
  have hs := sq_nonneg t
  grind

-- Abstract minimum-diagonal/skip reduction. These are linear/cyclic order
-- facts, independent of coordinates or numerical approximation.
def adj (n i j : Nat) : Prop :=
  i+1=j ∨ j+1=i ∨ (i=0 ∧ j=n-1) ∨ (j=0 ∧ i=n-1)
def diag (n i j : Nat) : Prop := i≠j ∧ ¬adj n i j

theorem nonSkip_impossible (n k : Nat) (D : Nat→Nat→Rat) (d : Rat)
    (hn : 5≤n) (hk : 2≤k) (hk' : k+2≤n) (hD : D 0 k=d)
    (hmin : ∀ i j, i<n → j<n → diag n i j → d≤D i j)
    (hbr : ∀ b e, 0<b → b<k → k<e → e<n → D 0 k≤D 0 b → D 0 k≤D 0 e → D b e<D 0 k) :
    k=2 ∨ k+2=n := by
  by_cases h : k=2 ∨ k+2=n
  · exact h
  have h1 := hmin 0 (k-1) (by omega) (by omega) (by unfold diag adj; omega)
  have h2 := hmin 0 (k+1) (by omega) (by omega) (by unfold diag adj; omega)
  have h3 := hmin (k-1) (k+1) (by omega) (by omega) (by unfold diag adj; omega)
  have hb := hbr (k-1) (k+1) (by omega) (by omega) (by omega) (by omega) (by grind) (by grind)
  grind

theorem skip_middle_strict (n : Nat) (D : Nat→Nat→Rat) (d : Rat)
    (hn : 5≤n) (hD : D 0 2=d) (hs : ∀ i j, D i j=D j i)
    (hmin : ∀ i j, i<n → j<n → diag n i j → d≤D i j)
    (hbr1 : d≤D 0 1 → d≤D 0 3 → D 1 3<d)
    (hbr2 : d≤D 2 1 → d≤D 2 (n-1) → D 1 (n-1)<d) :
    D 1 0<d ∧ D 1 2<d := by
  constructor
  · by_cases h : D 1 0<d
    · exact h
    have h1 := hmin 0 3 (by omega) (by omega) (by unfold diag adj; omega)
    have h2 := hmin 1 3 (by omega) (by omega) (by unfold diag adj; omega)
    have hb := hbr1 (by grind) h1
    grind
  · by_cases h : D 1 2<d
    · exact h
    have h1 := hmin 2 (n-1) (by omega) (by omega) (by unfold diag adj; omega)
    have h2 := hmin 1 (n-1) (by omega) (by omega) (by unfold diag adj; omega)
    have hb := hbr2 (by grind) h1
    grind

theorem weak_nonSkip_gives_skip (n k : Nat) (D : Nat→Nat→Rat) (d : Rat)
    (hn : 5≤n) (hk : 3≤k) (hk' : k+3≤n) (hD : D 0 k=d)
    (hmin : ∀ i j, i<n → j<n → diag n i j → d≤D i j)
    (hbr : D 0 k≤D 0 (k-1) → D 0 k≤D 0 (k+1) → D (k-1) (k+1)≤d) :
    D (k-1) (k+1)=d := by
  have h1 := hmin 0 (k-1) (by omega) (by omega) (by unfold diag adj; omega)
  have h2 := hmin 0 (k+1) (by omega) (by omega) (by unfold diag adj; omega)
  have h3 := hmin (k-1) (k+1) (by omega) (by omega) (by unfold diag adj; omega)
  have hb := hbr (by grind) (by grind)
  grind

theorem weak_skip_repair (n : Nat) (D : Nat→Nat→Rat) (d : Rat)
    (hn : 5≤n) (hD : D 0 2=d) (hs : ∀ i j, D i j=D j i)
    (hmin : ∀ i j, i<n → j<n → diag n i j → d≤D i j)
    (hbad : d≤D 0 1)
    (hbr : d≤D 0 1 → d≤D 0 3 →
       D 1 3≤d ∧ (D 1 3=d → D 2 1<d ∧ D 2 3<d)) :
    D 1 3=d ∧ D 2 1<d ∧ D 2 3<d := by
  have h1 := hmin 0 3 (by omega) (by omega) (by unfold diag adj; omega)
  have h2 := hmin 1 3 (by omega) (by omega) (by unfold diag adj; omega)
  obtain ⟨hb,hstrict⟩ := hbr hbad h1
  have he : D 1 3=d := by grind
  exact ⟨he,hstrict he⟩

-- Literal arithmetic at R0=1+2*sqrt(3)/3, in Q(sqrt(3)).
-- Multiplication and comparisons are exact; a real embedding is given in
-- the manuscript. No numerical square-root approximation occurs here.
structure Q3 where
  a : Rat
  b : Rat
  deriving DecidableEq, Repr

def q (a : Rat) : Q3 := ⟨a,0⟩
def rt3 : Q3 := ⟨0,1⟩
def qadd (x y : Q3) : Q3 := ⟨x.a+y.a,x.b+y.b⟩
def qneg (x : Q3) : Q3 := ⟨-x.a,-x.b⟩
def qsub (x y : Q3) : Q3 := qadd x (qneg y)
def qmul (x y : Q3) : Q3 := ⟨x.a*y.a+3*x.b*y.b,x.a*y.b+x.b*y.a⟩
def qsq (x : Q3) := qmul x x

def qpos (x : Q3) : Bool :=
  if x.a≥0 then
    if x.b≥0 then decide (x.a>0 ∨ x.b>0)
    else decide (x.a*x.a>3*x.b*x.b)
  else if x.b>0 then decide (3*x.b*x.b>x.a*x.a)
  else false

def qlt (x y : Q3) : Bool := qpos (qsub y x)
def R0 : Q3 := ⟨1,2/3⟩
def t0 : Q3 := qsub rt3 (q 1)
def P0 : Q3×Q3 := (q 0,q 1)
def P1 : Q3×Q3 := (q 1,qneg t0)
def P2 : Q3×Q3 := (q 0,q (-1))
def P3 : Q3×Q3 := (q (-1),qneg t0)
def P4 : Q3×Q3 := (q (-1),t0)
def onEllipse (p : Q3×Q3) : Prop := qadd (qsq p.1) (qmul R0 (qsq p.2))=R0
def dist (p p' : Q3×Q3) : Q3 := qadd (qsq (qsub p.1 p'.1)) (qsq (qsub p.2 p'.2))

theorem endpoint_sites : onEllipse P0 ∧ onEllipse P1 ∧ onEllipse P2 ∧ onEllipse P3 ∧ onEllipse P4 := by unfold onEllipse; decide +kernel

theorem endpoint_distances : dist P0 P2=q 4 ∧ dist P1 P3=q 4 ∧
    dist P2 P4=q 4 ∧ dist P3 P0=q 4 ∧ qlt (q 4) (dist P4 P1)=true ∧
    dist P1 P0=q 4 ∧ qlt (dist P1 P2) (q 4)=true ∧ qlt P3.1 P0.1=true := by decide +kernel

#print axioms secondCoefficient
#print axioms symmetric_pair_sums
#print axioms span_bound
#print axioms strict_threshold
#print axioms weak_threshold
#print axioms span_equality
#print axioms cap_constant
#print axioms stationary_constant
#print axioms tip_constant
#print axioms interval_factor
#print axioms counterexample_gap
#print axioms nonSkip_impossible
#print axioms skip_middle_strict
#print axioms weak_nonSkip_gives_skip
#print axioms weak_skip_repair
#print axioms endpoint_sites
#print axioms endpoint_distances
end EllipseSkipThreshold9
