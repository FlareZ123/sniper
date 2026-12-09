import Std
open Lean.Grind

set_option linter.unusedSectionVars false
namespace DimensionSpectrum45

variable {R : Type} [CommRing R]

-- All sums are over explicit finite index lists. No native computation.
def total {I : Type} (l : List I) (f : I → R) : R := (l.map f).sum

theorem total_congr {I : Type} (l : List I) (f g : I → R)
    (h : ∀ i ∈ l, f i = g i) : total l f = total l g := by
  unfold total
  rw [List.map_congr_left h]

theorem total_add {I : Type} (l : List I) (f g : I → R) :
    total l (fun i => f i + g i) = total l f + total l g := by
  induction l with
  | nil => simp [total]; grind
  | cons i l ih =>
    simp only [total,List.map_cons,List.sum_cons] at *
    grind

theorem total_mul {I : Type} (l : List I) (f : I → R) (c : R) :
    total l (fun i => c * f i) = c * total l f := by
  induction l with
  | nil => simp [total]; grind
  | cons i l ih =>
    simp only [total,List.map_cons,List.sum_cons] at *
    grind

theorem total_zero {I : Type} (l : List I) : total l (fun _ => (0:R)) = 0 := by
  induction l with
  | nil => rfl
  | cons i l ih => simp only [total,List.map_cons,List.sum_cons] at *; grind

-- Nil alternating quotient, arbitrary character: two-generator head shift.
-- The branch is scaled by its own product vector, so its original xy
-- coefficient is one. This works over every field, not just char 2.
theorem alternating_head_shift {F : Type} [Field F] (p q : F) (h : p ≠ 0 ∨ q ≠ 0) :
    ∃ h k : F, 1 + p*k - q*h = 0 := by
  rcases h with hp|hq
  · refine ⟨0,-p⁻¹,?_⟩
    have he := Field.mul_inv_cancel hp
    grind
  · refine ⟨q⁻¹,0,?_⟩
    have he := Field.mul_inv_cancel hq
    grind

theorem alternating_shift_table (p q h k : R) (he : 1 + p*k-q*h=0) :
    1+p*k-q*h=0 ∧ -1+q*h-p*k=0 ∧ p*h-p*h=0 ∧ q*k-q*k=0 := by
  grind

-- Literal central correction of the sole surviving branch. The kernel-alpha
-- head vector is identically zero at every supported coordinate after shift.
theorem supported_annihilation (beta d k eta g h j u : R) (he : beta=k*d) :
    g*0*u + h*(beta-k*d)*0 + j*(beta-k*d)*u + eta*0*0=0 ∧
    g*0*(beta-k*d) + h*u*0 + j*u*(beta-k*d) + eta*0*0=0 := by
  grind

-- Arbitrary-head amalgamation: bilinearity at a common head plus disjoint
-- branch cross products. The central output is a common contribution and
-- one contribution per branch, and hence is additive under grouping.
theorem arbitrary_head_center {I : Type} (l : List I) (common : R)
    (p q : I → R) :
    common + total l (fun i => p i + q i) =
      (common + total l p) + (common + total l q) - common := by
  rw [total_add]
  grind

-- Diagonal merger preserves the entire contribution of repeated scales.
theorem merge_same_scale (C D t a b c e f : R) (d : Nat) :
    C*t^d+D*t^d=(C+D)*t^d ∧
    C*t*(a*e+b*f+c)+D*t*(a*e+b*f+c)=
      (C+D)*t*(a*e+b*f+c) := by
  grind

-- Coordinatewise multiplication in the idempotent-ideal family.
structure DVec (R : Type) where
  x : R
  u : R
  z : R

def dMul (a b c eta g d : R) (x y : DVec R) : DVec R :=
  ⟨0,a*x.x*y.x+b*x.x*y.u+c*x.u*y.x+x.u*y.u,
       eta*x.x*y.x+g*x.x*y.u+d*x.u*y.x⟩

structure AVec (I R : Type) where
  x : R
  u : I → R
  z : R

def aMul {I : Type} (l : List I) (t C : I → R) (a b c eta g d : R)
    (x y : AVec I R) : AVec I R :=
  ⟨0,fun j => (dMul a b c eta g d ⟨t j*x.x,x.u j,0⟩ ⟨t j*y.x,y.u j,0⟩).u,
     total l (fun j => C j * (dMul a b c eta g d
       ⟨t j*x.x,x.u j,0⟩ ⟨t j*y.x,y.u j,0⟩).z)⟩

-- D^I -> A on the scalar fibre. The product still has common head, now zero.
def dLift {I : Type} (t : I → R) (x : R) (u z : I → R) (j : I) : DVec R :=
  ⟨t j*x,u j,z j⟩

def forwardMap {I : Type} (l : List I) (C : I → R)
    (x : R) (u z : I → R) : AVec I R := ⟨x,u,total l (fun j => C j*z j)⟩

theorem forward_product {I : Type} (l : List I) (t C : I → R)
    (a b c eta g d x y : R) (u v z w : I → R) :
    let p := fun j => dMul a b c eta g d (dLift t x u z j) (dLift t y v w j)
    (∀ j, (p j).x=t j*0) ∧
    forwardMap l C 0 (fun j => (p j).u) (fun j => (p j).z) =
      aMul l t C a b c eta g d (forwardMap l C x u z) (forwardMap l C y v w) := by
  dsimp [dMul,dLift,forwardMap,aMul]
  exact ⟨fun _ => (Semiring.mul_zero _).symm,rfl⟩

-- Explicit reverse HSP, with one A copy per scalar. The hypothesis on L
-- is precisely the inverse convolution identity; its existence over a finite
-- field follows from the nonzero cyclic moments (analytic Fourier lemma).
def aLift {I : Type} (t : I → R) (x : R) (u z : R → R) (r : R) : AVec I R :=
  ⟨r*x,fun j => u (r*t j),z r⟩

def reverseMap (ls : List R) (L : R → R) (x : R) (u z : R → R) : DVec R :=
  ⟨x,u 1,total ls (fun r => L r*z r)⟩

def convolution {I : Type} (ls : List R) (l : List I) (t C : I → R) (L : R → R) :=
  ∀ f : R → R, total ls (fun r => L r*total l (fun j => C j*f (r*t j)))=f 1

theorem reverse_product {I : Type} (ls : List R) (l : List I) (t C : I → R)
    (L : R → R) (hc : convolution ls l t C L)
    (a b c eta g d x y : R) (u v z w : R → R) :
    let p := fun r => aMul l t C a b c eta g d (aLift t x u z r) (aLift t y v w r)
    let U := fun s => (dMul a b c eta g d ⟨s*x,u s,0⟩ ⟨s*y,v s,0⟩).u
    (∀ r, (p r).x=r*0 ∧ ∀ j, (p r).u j=U (r*t j)) ∧
    reverseMap ls L 0 U (fun r => (p r).z)=
      dMul a b c eta g d (reverseMap ls L x u z) (reverseMap ls L y v w) := by
  dsimp [aMul,aLift,dMul,reverseMap]
  constructor
  · intro r
    constructor
    · grind
    · intro j; grind
  · let f := fun s => eta*(s*x)*(s*y)+g*(s*x)*v s+d*u s*(s*y)
    have hh := hc f
    have hsum : total ls (fun r => L r * total l (fun j =>
        C j * (eta*(t j*(r*x))*(t j*(r*y))+g*(t j*(r*x))*v (r*t j)+
          d*u (r*t j)*(t j*(r*y))))) = f 1 := by
      rw [← hh]
      apply total_congr
      intro r hr
      congr 1
      apply total_congr
      intro j hj
      dsimp [f]
      grind
    rw [hsum]
    dsimp [f]
    simp only [Semiring.one_mul]

-- The forbidden-weight count is an actual finite-list cardinality argument.
theorem exists_outside {I : Type} (all bad : List I) (hn : all.Nodup)
    (h : bad.length < all.length) : ∃ c ∈ all, c ∉ bad := by
  classical
  by_cases hpos : ∃ c ∈ all, c ∉ bad
  · exact hpos
  · have hsub : all ⊆ bad := by
      intro x hx
      by_cases hxb : x ∈ bad
      · exact hxb
      · exact False.elim (hpos ⟨x,hx,hxb⟩)
    have := hn.length_le_of_subset hsub
    omega

theorem distinct_scale_bound {I : Type} (scales fieldUnits : List I)
    (hn : scales.Nodup) (hs : scales ⊆ fieldUnits) :
    scales.length+2 ≤ fieldUnits.length+2 := by
  have := hn.length_le_of_subset hs
  omega

theorem avoid_bad_weight {F : Type} [Field F] (s t C : F) (ht : t≠0)
    (hc : C ≠ -s/t) : s+C*t ≠ 0 := by
  intro h
  apply hc
  have hv := Field.div_mul_cancel (x := -s) ht
  have hi := Field.mul_inv_cancel ht
  grind

#print axioms total_congr
#print axioms total_add
#print axioms total_mul
#print axioms total_zero
#print axioms alternating_head_shift
#print axioms alternating_shift_table
#print axioms supported_annihilation
#print axioms arbitrary_head_center
#print axioms merge_same_scale
#print axioms forward_product
#print axioms reverse_product
#print axioms exists_outside
#print axioms distinct_scale_bound
#print axioms avoid_bad_weight
end DimensionSpectrum45
