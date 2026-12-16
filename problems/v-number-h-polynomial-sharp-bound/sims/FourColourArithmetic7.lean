import Lean

/-! Standard-axiom kernel proofs of the exact integer reductions in the
four-colour completion. Graph-theoretic hypotheses, the packing lemma,
connected upper bounds and the finite C++ enumeration remain separate. -/
namespace FourColourArithmetic7

-- Good step: s <= min(a,4)*z, p <= 2*x and nonnegative residual deficits.
theorem good_low_deficit (D a m z s x j p g : Int)
    (hD : 0 ≤ D ∧ D ≤ 3) (ha : 1 ≤ a) (hm : 0 ≤ m)
    (hz : 0 ≤ z) (hs : 0 ≤ s) (hx : 0 ≤ x) (hj : 0 ≤ j)
    (hp : p ≤ 2*x) (hg : 0 ≤ g)
    (hs' : s ≤ min a 4*z)
    (he : D = a+m+8*z-2*s+3*x+j-p+8*g) :
    a ≤ 3 ∧ z=0 ∧ s=0 ∧ g=0 ∧ a+m+x+j≤D ∧
      D=a+m+3*x+j-p := by
  have h4 : min a 4 ≤ 4 := by omega
  have hmul := Int.mul_le_mul_of_nonneg_right h4 hz
  have h3 : a ≤ 3 := by omega
  have hcases : a=1 ∨ a=2 ∨ a=3 := by omega
  rcases hcases with h1 | h2 | h3
  · subst a
    have heq : min (1:Int) 4 = 1 := by decide
    rw [heq] at hs'
    omega
  · subst a
    have heq : min (2:Int) 4 = 2 := by decide
    rw [heq] at hs'
    omega
  · subst a
    have heq : min (3:Int) 4 = 3 := by decide
    rw [heq] at hs'
    omega

-- Pure step: the maximum-degree pivot gives p<=2Δ-2.
theorem pure_low_deficit (D deg j p g : Int)
    (hD : 1 ≤ D ∧ D ≤ 3) (hd : 4 ≤ deg) (hj : 0 ≤ j)
    (hp : p ≤ 2*deg-2) (hg : 0 ≤ g)
    (he : D=3*deg-5+j-p+8*g) :
    g=0 ∧ deg≤D+3 ∧ j≤D-deg+3 ∧ p=3*deg-5+j-D := by omega

-- Arbitrary deletion stability: the nonexceptional pieces all have D>=0.
theorem deletion_nonincrease (D c x p drest diff : Int)
    (hD : 0 ≤ D ∧ D ≤ 2) (hc : 0 ≤ c ∧ c≤D) (hx : 0≤x)
    (hp : p≤2*x+2*c) (hrest : -p≤drest)
    (he : 8*diff=D-drest-3*x) : diff≤0 := by omega

theorem pure_deletion_save (D x p drest diff : Int)
    (hx : D<x) (hp : p≤2*x) (hrest : -p≤drest)
    (he : 8*diff=D-drest-3*x) : diff≤-1 := by omega

-- Exact J14 singleton or pair deletion possibilities if isolation does not save.
theorem j14_pair (p j C : Int) (hp : p≤4) (hj : 0≤j)
    (he : j-p = -4) (hn : 12=8*C-3*p) : p=4 ∧ j=0 ∧ C=3 := by omega

theorem j14_single (p j C L : Int) (hp : p≤2) (hj : 0≤j)
    (he : j-p = -1) (hn : 13=8*C-3*p+L)
    (hL : (j=0 → L=0) ∧ (j=1 → L=3 ∨ L=11)) :
    (p=1 ∧ j=0 ∧ C=2) ∨ (p=2 ∧ j=1 ∧ L=3 ∧ C=2) ∨
    (p=2 ∧ j=1 ∧ L=11 ∧ C=1) := by
  have h : j=0 ∨ j=1 := by omega
  rcases h with h | h
  · have := hL.1 h; omega
  · have := hL.2 h; omega

-- D=1,2,3 pure profiles are exact, not a floating-point estimate.
theorem pure_D1 (deg j p : Int) (hd : 4≤deg) (hj : 0≤j)
    (hp : p≤2*deg-2) (he : 1=3*deg-5+j-p) : deg=4 ∧ j=0 ∧ p=6 := by omega

theorem pure_D2 (deg j p : Int) (hd : 4≤deg) (hj : 0≤j)
    (hp : p≤2*deg-2) (he : 2=3*deg-5+j-p) :
    (deg=4 ∧ j=0 ∧ p=5) ∨ (deg=4 ∧ j=1 ∧ p=6) ∨ (deg=5 ∧ j=0 ∧ p=8) := by omega

theorem pure_D3 (deg j p : Int) (hd : 4≤deg) (hj : 0≤j)
    (hp : p≤2*deg-2) (he : 3=3*deg-5+j-p) :
    (deg=4 ∧ j≤2 ∧ p=4+j) ∨ (deg=5 ∧ j≤1 ∧ p=7+j) ∨ (deg=6 ∧ j=0 ∧ p=10) := by omega

-- All six-vertex sorted loads satisfying the necessary load inequalities.
def loadOK (a b c d e f : Nat) : Bool :=
  let ws := [a,b,c,d,e,f]
  let zeros := (ws.filter (· == 0)).length
  (decide (a≥b ∧ b≥c ∧ c≥d ∧ d≥e ∧ e≥f ∧
      6≤a+b+c+d+e+f ∧ a+b+c+d+e+f≤9 ∧ a≤zeros))

def loadProfiles : List (List Nat) :=
  (List.range 6).flatMap fun a => (List.range (a+1)).flatMap fun b =>
  (List.range (b+1)).flatMap fun c => (List.range (c+1)).flatMap fun d =>
  (List.range (d+1)).flatMap fun e => (List.range (e+1)).filterMap fun f =>
  if loadOK a b c d e f then some [a,b,c,d,e,f] else none

theorem load_profiles_exact : loadProfiles.length = 13 := by decide

theorem load_profiles_list : loadProfiles =
  [[2,2,1,1,0,0],[2,2,2,0,0,0],[2,2,2,1,0,0],[2,2,2,2,0,0],
    [3,2,1,0,0,0],[3,2,2,0,0,0],[3,3,0,0,0,0],[3,3,1,0,0,0],
    [3,3,2,0,0,0],[3,3,3,0,0,0],[4,2,0,0,0,0],[4,3,0,0,0,0],[4,4,0,0,0,0]] := by decide

-- Arithmetic after the graph-theoretic saving-count exclusions.
theorem D3_degree4_cap (n C j L S : Int) (h : S≤3)
    (he : n=8*C-7-3*j+L) (hS : L=3*j+8*(S-C)) : n≤17 := by omega

theorem D3_degree5_cap (n C j L S : Int) (h : S≤4)
    (he : n=8*C-15-3*j+L) (hS : L=3*j+8*(S-C)) : n≤17 := by omega

theorem D3_degree6_cap (n C : Int) (h : C≤5) (he : n=8*C-23) : n≤17 := by omega

-- The actual target statement's parity and lower envelope, for all orders.
-- This is an existence statement for the maximizing-core candidate, not an
-- assumed equality of an approximate real-valued expression.
theorem four_colour_envelope (n d D : Int) (hd : 1≤d) (hD : 0≤D)
    (he : D=4*d-n) (hpar : n%2=d%2)
    (h0 : D=0 → n≤8) (h1 : D=1 → n≤11)
    (h2 : D=2 → n≤14) (h3 : D=3 → n≤17) :
    n≤3*d+2 ∨ ∃ a : Int, 1≤a ∧ a≤d ∧ a%2=d%2 ∧ n≤3*a+min a 4*(d-a) := by
  by_cases h : D≤3
  · left
    have hh : D=0 ∨ D=1 ∨ D=2 ∨ D=3 := by omega
    rcases hh with hh | hh | hh | hh
    · have := h0 hh; omega
    · have := h1 hh; omega
    · have := h2 hh; omega
    · have := h3 hh; omega
  · by_cases hs : d≤3
    · left; omega
    · right
      by_cases hp : d%2=0
      · refine ⟨4,by omega,by omega,by omega,?_⟩
        have hm : min (4:Int) 4 = 4 := by decide
        rw [hm]; omega
      · refine ⟨5,by omega,by omega,by omega,?_⟩
        have hm : min (5:Int) 4 = 4 := by decide
        rw [hm]; omega

#print axioms good_low_deficit
#print axioms pure_low_deficit
#print axioms deletion_nonincrease
#print axioms pure_deletion_save
#print axioms j14_pair
#print axioms j14_single
#print axioms pure_D1
#print axioms pure_D2
#print axioms pure_D3
#print axioms load_profiles_exact
#print axioms load_profiles_list
#print axioms D3_degree4_cap
#print axioms D3_degree5_cap
#print axioms D3_degree6_cap
#print axioms four_colour_envelope
end FourColourArithmetic7
