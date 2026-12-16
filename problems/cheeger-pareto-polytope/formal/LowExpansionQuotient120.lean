import Std

/-!
Semantic arithmetic for the low-expansion balanced-path construction.

`pathCut` is the actual internal-plus-root cut expression of one marked path.
`quotientCut` uses the actual six pairs on four P-root Boolean selections and
one H-root selection.  `quotientSize` uses their actual scaled cell sizes.
The results are universal in the six scaled Q-selection sizes, not a grid test.

The graph interpretation, path discrepancy and P/H-star rounding are separate
lemmas in the manuscript (and the companion path formalization).  No arbitrary
real graph or complete graph-to-quotient reduction is asserted by this file.
-/
namespace LowExpansionQuotient120
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def bit (b : Bool) : Nat := if b then 1 else 0

def envelope (R : Nat) (K u : Int) : Int :=
  match R with
  | 0 => u
  | 1 => K+u
  | 2 => 2*K-u
  | _ => K-u

def pathCut (R : Nat) (delta d p : Int) : Int :=
  delta+(R : Int)*d+(3-2*(R : Int))*p

/-- The four cut envelopes follow from the literal path discrepancy and mark
count.  In graph units p is the number of selected marks and u=h|A|; in the
integer-scaled formal application all four quantities are multiplied by L. -/
theorem path_envelope (R : Nat) (hR : R≤3) (delta d p u : Int)
    (hp0 : 0≤p) (hpd : p≤d)
    (hleft : u-p≤delta) (hright : p-u≤delta) :
    envelope R d u ≤ pathCut R delta d p := by
  by_cases h0 : R=0
  · subst R; simp [envelope, pathCut]; omega
  by_cases h1 : R=1
  · subst R; simp [envelope, pathCut]; omega
  by_cases h2 : R=2
  · subst R; simp [envelope, pathCut]; omega
  have h3 : R=3 := by omega
  subst R; simp [envelope, pathCut]; omega

def quotientSize (p0 p1 p2 p3 z : Bool)
    (K u01 u02 u03 u12 u13 u23 : Int) : Int :=
  K*(2*((bit p0 : Int)+(bit p1 : Int)+(bit p2 : Int)+(bit p3 : Int))+
      (bit z : Int))+u01+u02+u03+u12+u13+u23

def quotientCut (p0 p1 p2 p3 z : Bool)
    (K u01 u02 u03 u12 u13 u23 : Int) : Int :=
  envelope (bit p0+bit p1+bit z) K u01 +
  envelope (bit p0+bit p2+bit z) K u02 +
  envelope (bit p0+bit p3+bit z) K u03 +
  envelope (bit p1+bit p2+bit z) K u12 +
  envelope (bit p1+bit p3+bit z) K u13 +
  envelope (bit p2+bit p3+bit z) K u23

/-- This covers every Boolean root pattern and every continuous-in-principle
Q-size pattern after exact integer scaling.  No cardinality grid is imposed. -/
theorem fractional_quotient_expansion (p0 p1 p2 p3 z : Bool)
    (K u01 u02 u03 u12 u13 u23 : Int) (hK : 0≤K)
    (h01 : 0≤u01 ∧ u01≤K) (h02 : 0≤u02 ∧ u02≤K)
    (h03 : 0≤u03 ∧ u03≤K) (h12 : 0≤u12 ∧ u12≤K)
    (h13 : 0≤u13 ∧ u13≤K) (h23 : 0≤u23 ∧ u23≤K)
    (hhalf : 2*quotientSize p0 p1 p2 p3 z K u01 u02 u03 u12 u13 u23≤15*K) :
    quotientSize p0 p1 p2 p3 z K u01 u02 u03 u12 u13 u23 ≤
      quotientCut p0 p1 p2 p3 z K u01 u02 u03 u12 u13 u23 := by
  cases p0 <;> cases p1 <;> cases p2 <;> cases p3 <;> cases z <;>
    simp_all [quotientSize, quotientCut, envelope, bit] <;> omega

/-- All admissible root patterns containing H have enough cut for mass6K. -/
theorem fractional_quotient_hub_mass (p0 p1 p2 p3 : Bool)
    (K u01 u02 u03 u12 u13 u23 : Int) (hK : 0≤K)
    (h01 : 0≤u01 ∧ u01≤K) (h02 : 0≤u02 ∧ u02≤K)
    (h03 : 0≤u03 ∧ u03≤K) (h12 : 0≤u12 ∧ u12≤K)
    (h13 : 0≤u13 ∧ u13≤K) (h23 : 0≤u23 ∧ u23≤K)
    (hhalf : 2*quotientSize p0 p1 p2 p3 true K u01 u02 u03 u12 u13 u23≤15*K) :
    6*K ≤ quotientCut p0 p1 p2 p3 true K u01 u02 u03 u12 u13 u23 := by
  cases p0 <;> cases p1 <;> cases p2 <;> cases p3 <;>
    simp_all [quotientSize, quotientCut, envelope, bit] <;> omega

theorem exact_complement_size (p0 p1 p2 p3 z : Bool)
    (K u01 u02 u03 u12 u13 u23 : Int) :
    quotientSize (!p0) (!p1) (!p2) (!p3) (!z)
      K (K-u01) (K-u02) (K-u03) (K-u12) (K-u13) (K-u23) =
    15*K-quotientSize p0 p1 p2 p3 z K u01 u02 u03 u12 u13 u23 := by
  cases p0 <;> cases p1 <;> cases p2 <;> cases p3 <;> cases z <;>
    simp [quotientSize, bit] <;> omega

theorem exact_complement_cut (p0 p1 p2 p3 z : Bool)
    (K u01 u02 u03 u12 u13 u23 : Int) :
    quotientCut (!p0) (!p1) (!p2) (!p3) (!z)
      K (K-u01) (K-u02) (K-u03) (K-u12) (K-u13) (K-u23) =
    quotientCut p0 p1 p2 p3 z K u01 u02 u03 u12 u13 u23 := by
  cases p0 <;> cases p1 <;> cases p2 <;> cases p3 <;> cases z <;>
    simp [quotientCut, envelope, bit] <;> omega

/-- Removing a small P-component from the three endpoint unions gives these
three inequalities. Their sum contradicts any positive external degree. -/
theorem small_P_component_zero_degree (r e0 e1 e2 : Nat)
    (hsum : e0+e1+e2=r) (h0 : r≤2*e0) (h1 : r≤2*e1) (h2 : r≤2*e2) :
    r=0 := by omega

/-- Forest edge counting once P/H are connected and each Q has at most g
components. The additive form avoids truncated natural subtraction. -/
theorem fixed_incidence_edge_bound (n k g internal edges : Nat)
    (hforest : n≤internal+5+6*g) (hcross : edges=internal+18*k) :
    n+18*k≤edges+6*g+5 := by omega

/-- Abstract scaled rounding with all mismatch quantities already in the same
units. This is the precise arithmetic used for P/H-star rounding. -/
theorem rounded_small (cut core W R A size : Int)
    (hsize : size+R=W+A) (hquot : W≤core)
    (hcut : core+R+A≤cut) (hR : 0≤R) : size≤cut := by omega

theorem rounded_large (cut core W R A size N : Int)
    (hsize : size+R=W+A) (hadm : 2*size≤N)
    (hquot : N-W≤core) (hcut : core+R+A≤cut) (hA : 0≤A) : size≤cut := by omega

theorem rounded_large_mass (cut core W R A size K : Int)
    (hsize : size+R=W+A) (hadm : 2*size≤15*K)
    (hquot : 15*K-W≤core) (hcut : core+R+A≤cut)
    (hA : 0≤A) (hK : 0≤K) : 6*K≤cut := by omega

#print axioms path_envelope
#print axioms fractional_quotient_expansion
#print axioms fractional_quotient_hub_mass
#print axioms exact_complement_size
#print axioms exact_complement_cut
#print axioms small_P_component_zero_degree
#print axioms fixed_incidence_edge_bound
#print axioms rounded_small
#print axioms rounded_large
#print axioms rounded_large_mass
end LowExpansionQuotient120
