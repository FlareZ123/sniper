import Agent34MultiaffineCore

set_option maxRecDepth 8192
set_option maxHeartbeats 2000000

/-!
Actual rational-zero density for the determinant parametrization used in
four-by-four-density-agent146.md, including arbitrary rational coordinate
freezing. Uses Agent34's arbitrary-dimensional multiaffine density theorem,
not an assumed matrix-rank or interval-realization conclusion.

Trust boundary: ordered field K with an explicitly dense rational embedding.
The final theorem is an open-box theorem about the literal determinant
polynomial. Applying it to real matrices, nonzero-minor persistence and the
continuous row extension remain analytic in the manuscript.
-/

namespace Agent146DependentPair

open Lean.Grind Agent34Multiaffine

def freezePoint {K : Type} :
    (n : Nat) → Vertex n → Point K n → Point K n → Point K n
  | 0, _, _, _ => ()
  | n+1, (b,bs), (c,cs), (x,xs) =>
      (if b then c else x, freezePoint n bs cs xs)

def FixedCoordinates {K : Type} :
    (n : Nat) → Vertex n → Point K n → Point K n → Prop
  | 0, _, _, _ => True
  | n+1, (b,bs), (c,cs), (x,xs) =>
      (if b then x=c else True) ∧ FixedCoordinates n bs cs xs

theorem freezePoint_fixed {K : Type} (n : Nat) (mask : Vertex n)
    (c x : Point K n) :
    FixedCoordinates n mask c (freezePoint n mask c x) := by
  induction n with
  | zero => trivial
  | succ n ih =>
      obtain ⟨b,bs⟩ := mask
      obtain ⟨c,cs⟩ := c
      obtain ⟨x,xs⟩ := x
      cases b <;> exact ⟨by trivial, ih bs cs xs⟩

theorem freezePoint_eq_of_fixed {K : Type} (n : Nat) (mask : Vertex n)
    (c x : Point K n) (hx : FixedCoordinates n mask c x) :
    freezePoint n mask c x = x := by
  induction n with
  | zero => cases x; rfl
  | succ n ih =>
      obtain ⟨b,bs⟩ := mask
      obtain ⟨c,cs⟩ := c
      obtain ⟨x,xs⟩ := x
      have ht := ih bs cs xs hx.2
      cases b
      · simp only [freezePoint, Bool.false_eq_true, ite_false, ht]
        rfl
      · have hh : x=c := hx.1
        simp only [freezePoint, ite_true, ht, hh]
        rfl

theorem mapPoint_freeze {K L : Type} (e : K → L) (n : Nat)
    (mask : Vertex n) (c x : Point K n) :
    mapPoint e n (freezePoint n mask c x) =
      freezePoint n mask (mapPoint e n c) (mapPoint e n x) := by
  induction n with
  | zero => rfl
  | succ n ih =>
      obtain ⟨b,bs⟩ := mask
      obtain ⟨c,cs⟩ := c
      obtain ⟨x,xs⟩ := x
      cases b <;>
        simp only [freezePoint, mapPoint, Bool.false_eq_true, ite_false,
          ite_true, ih] <;> rfl

theorem multiaffine_freeze {K : Type} [Field K] (n : Nat)
    (f : Point K n → K) (hf : MultiAffine n f)
    (mask : Vertex n) (c : Point K n) :
    MultiAffine n (fun x => f (freezePoint n mask c x)) := by
  induction n with
  | zero => trivial
  | succ n ih =>
      obtain ⟨b,bs⟩ := mask
      obtain ⟨c,cs⟩ := c
      constructor
      · intro l h t xs
        cases b
        · exact hf.1 l h t (freezePoint n bs cs xs)
        · exact (mix_self (f (c, freezePoint n bs cs xs)) t).symm
      · intro a
        cases b
        · exact ih (fun xs => f (a,xs)) (hf.2 a) bs cs
        · exact ih (fun xs => f (c,xs)) (hf.2 c) bs cs

theorem strictBox_freeze {K : Type} [LT K] (n : Nat) (mask : Vertex n)
    (c lo hi x y : Point K n)
    (hfix : FixedCoordinates n mask c x)
    (hx : StrictBox n lo hi x) (hy : StrictBox n lo hi y) :
    StrictBox n lo hi (freezePoint n mask c y) := by
  induction n with
  | zero => trivial
  | succ n ih =>
      obtain ⟨b,bs⟩ := mask
      obtain ⟨c,cs⟩ := c
      obtain ⟨l,ls⟩ := lo
      obtain ⟨h,hs⟩ := hi
      obtain ⟨x,xs⟩ := x
      obtain ⟨y,ys⟩ := y
      have ht := ih bs cs ls hs xs ys hfix.2 hx.2.2 hy.2.2
      cases b
      · exact ⟨hy.1,hy.2.1,ht⟩
      · have hh : x=c := hfix.1
        subst c
        exact ⟨hx.1,hx.2.1,ht⟩

section Ordered

variable {K : Type} [Field K] [LE K] [LT K]
  [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K]

/-- Multiaffine density after any subset of coordinates is frozen at rational
values. The output preserves those coordinates literally. -/
theorem rational_zeros_dense_with_fixed_coordinates
    (e : RationalEmbedding K) (hdense : DenseRationals e)
    (n : Nat) (f : Point K n → K) (hf : MultiAffine n f)
    (hrational : ∀ q : Point Rat n,
      ∃ r : Rat, f (mapPoint e.map n q) = e.map r)
    (mask : Vertex n) (fixed : Point Rat n) (x : Point K n)
    (hfix : FixedCoordinates n mask (mapPoint e.map n fixed) x)
    (hz : f x = 0) (lo hi : Point K n) (hx : StrictBox n lo hi x) :
    ∃ q : Point Rat n,
      FixedCoordinates n mask fixed q ∧
      StrictBox n lo hi (mapPoint e.map n q) ∧
      f (mapPoint e.map n q) = 0 := by
  let g : Point K n → K := fun y =>
    f (freezePoint n mask (mapPoint e.map n fixed) y)
  have hg : MultiAffine n g :=
    multiaffine_freeze n f hf mask (mapPoint e.map n fixed)
  have hgrational (q : Point Rat n) :
      ∃ r : Rat, g (mapPoint e.map n q) = e.map r := by
    obtain ⟨r,hr⟩ := hrational (freezePoint n mask fixed q)
    refine ⟨r,?_⟩
    change f (freezePoint n mask (mapPoint e.map n fixed)
      (mapPoint e.map n q)) = e.map r
    rw [← mapPoint_freeze]
    exact hr
  have hgz : g x = 0 := by
    change f (freezePoint n mask (mapPoint e.map n fixed) x) = 0
    rw [freezePoint_eq_of_fixed n mask _ x hfix]
    exact hz
  obtain ⟨q,hq,hqz⟩ := rational_zeros_dense_in_boxes
    e hdense n g hg hgrational x hgz lo hi hx
  refine ⟨freezePoint n mask fixed q,freezePoint_fixed n mask fixed q,?_,?_⟩
  · rw [mapPoint_freeze]
    exact strictBox_freeze n mask _ lo hi x _ hfix hx hq
  · rw [mapPoint_freeze]
    exact hqz

theorem rationalEmbedding_injective (e : RationalEmbedding K)
    (a b : Rat) (hab : e.map a=e.map b) : a=b := by
  by_cases hlt : a<b
  · have hh := (e.lt_iff a b).mp hlt
    grind
  · by_cases hgt : b<a
    · have hh := (e.lt_iff b a).mp hgt
      grind
    · exact Rat.le_antisymm (Rat.not_lt.mp hgt) (Rat.not_lt.mp hlt)

end Ordered

section Polynomial

variable {K : Type} [Field K]

/-- Determinant of the three column vectors (w,c,d), listed by columns. -/
def det3 (w1 w2 w3 c1 c2 c3 d1 d2 d3 : K) : K :=
  w1*(c2*d3-c3*d2)-w2*(c1*d3-c3*d1)+w3*(c1*d2-c2*d1)

/-- Coordinates are rho,z1,z2,z3,c1,c2,c3,d1,d2,d3.
The coefficients a_i,b_i are fixed; the application freezes selected z,c,d
coordinates at rational values using FixedCoordinates. -/
def parameterPolynomial (a1 a2 a3 b1 b2 b3 : K) (p : Point K 10) : K :=
  let rho := p.1
  let z1 := p.2.1
  let z2 := p.2.2.1
  let z3 := p.2.2.2.1
  let c1 := p.2.2.2.2.1
  let c2 := p.2.2.2.2.2.1
  let c3 := p.2.2.2.2.2.2.1
  let d1 := p.2.2.2.2.2.2.2.1
  let d2 := p.2.2.2.2.2.2.2.2.1
  let d3 := p.2.2.2.2.2.2.2.2.2.1
  det3 (rho*a1+b1+rho*z1) (rho*a2+b2+rho*z2)
    (rho*a3+b3+rho*z3) c1 c2 c3 d1 d2 d3

theorem parameterPolynomial_multiaffine (a1 a2 a3 b1 b2 b3 : K) :
    MultiAffine 10 (parameterPolynomial a1 a2 a3 b1 b2 b3) := by
  constructor
  · intro l h t xs
    dsimp [parameterPolynomial,det3,mix]
    grind
  · intro x0
    constructor
    · intro l h t xs
      dsimp [parameterPolynomial,det3,mix]
      grind
    · intro x1
      constructor
      · intro l h t xs
        dsimp [parameterPolynomial,det3,mix]
        grind
      · intro x2
        constructor
        · intro l h t xs
          dsimp [parameterPolynomial,det3,mix]
          grind
        · intro x3
          constructor
          · intro l h t xs
            dsimp [parameterPolynomial,det3,mix]
            grind
          · intro x4
            constructor
            · intro l h t xs
              dsimp [parameterPolynomial,det3,mix]
              grind
            · intro x5
              constructor
              · intro l h t xs
                dsimp [parameterPolynomial,det3,mix]
                grind
              · intro x6
                constructor
                · intro l h t xs
                  dsimp [parameterPolynomial,det3,mix]
                  grind
                · intro x7
                  constructor
                  · intro l h t xs
                    dsimp [parameterPolynomial,det3,mix]
                    grind
                  · intro x8
                    constructor
                    · intro l h t xs
                      dsimp [parameterPolynomial,det3,mix]
                      grind
                    · intro x9
                      trivial

theorem parameterPolynomial_map [LT K] (e : RationalEmbedding K)
    (a1 a2 a3 b1 b2 b3 : Rat) (q : Point Rat 10) :
    parameterPolynomial (e.map a1) (e.map a2) (e.map a3)
      (e.map b1) (e.map b2) (e.map b3) (mapPoint e.map 10 q) =
      e.map (parameterPolynomial a1 a2 a3 b1 b2 b3 q) := by
  obtain ⟨rho,z1,z2,z3,c1,c2,c3,d1,d2,d3,u⟩ := q
  cases u
  simp only [parameterPolynomial,det3,mapPoint,e.map_add,e.map_mul,e.map_sub]

theorem scaled_determinant (a1 a2 a3 b1 b2 b3 rho z1 z2 z3
    c1 c2 c3 d1 d2 d3 : K) (hrho : rho ≠ 0) :
    parameterPolynomial a1 a2 a3 b1 b2 b3
      (rho,z1,z2,z3,c1,c2,c3,d1,d2,d3,()) =
      rho * det3 (a1+b1/rho+z1) (a2+b2/rho+z2) (a3+b3/rho+z3)
        c1 c2 c3 d1 d2 d3 := by
  have hi := Field.mul_inv_cancel hrho
  simp only [parameterPolynomial,det3,Field.div_eq_mul_inv]
  grind

theorem reconstructed_determinant_zero (a1 a2 a3 b1 b2 b3 rho z1 z2 z3
    c1 c2 c3 d1 d2 d3 : K) (hrho : rho ≠ 0)
    (hz : parameterPolynomial a1 a2 a3 b1 b2 b3
      (rho,z1,z2,z3,c1,c2,c3,d1,d2,d3,()) = 0) :
    det3 (a1+b1/rho+z1) (a2+b2/rho+z2) (a3+b3/rho+z3)
      c1 c2 c3 d1 d2 d3 = 0 := by
  have hp := scaled_determinant a1 a2 a3 b1 b2 b3 rho z1 z2 z3
    c1 c2 c3 d1 d2 d3 hrho
  have hprod : rho * det3 (a1+b1/rho+z1) (a2+b2/rho+z2)
      (a3+b3/rho+z3) c1 c2 c3 d1 d2 d3 = 0 := hp.symm.trans hz
  exact (Field.of_mul_eq_zero hprod).resolve_left hrho

/-- The four distinct maximal minors of the literal 3 by 4 reconstructed
block [w,rho*w,c,d] all vanish when its reduced determinant vanishes. -/
theorem dependent_pair_four_minors (rho w1 w2 w3 c1 c2 c3 d1 d2 d3 : K)
    (hz : det3 w1 w2 w3 c1 c2 c3 d1 d2 d3 = 0) :
    det3 w1 w2 w3 (rho*w1) (rho*w2) (rho*w3) c1 c2 c3 = 0 ∧
    det3 w1 w2 w3 (rho*w1) (rho*w2) (rho*w3) d1 d2 d3 = 0 ∧
    det3 w1 w2 w3 c1 c2 c3 d1 d2 d3 = 0 ∧
    det3 (rho*w1) (rho*w2) (rho*w3) c1 c2 c3 d1 d2 d3 = 0 := by
  unfold det3 at *
  constructor
  · grind
  constructor
  · grind
  constructor
  · exact hz
  · grind

theorem type_one_observation (a rho : K) : a+0/rho+0=a := by
  simp only [Field.div_eq_mul_inv]
  grind

theorem type_two_observation (b rho : K) (hrho : rho ≠ 0) :
    rho*(0+b/rho+0)=b := by
  have hi := Field.mul_inv_cancel hrho
  simp only [Field.div_eq_mul_inv]
  grind

end Polynomial

section OrderedApplication

variable {K : Type} [Field K] [LE K] [LT K]
  [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K]

/-- Actual rational zeros of the literal dependent-pair polynomial exist
in every open coordinate box around any zero, with any selected rational
coordinates fixed. No nonsingularity assumption is used. -/
theorem dependent_pair_rational_zeros_with_observations
    (e : RationalEmbedding K) (hdense : DenseRationals e)
    (a1 a2 a3 b1 b2 b3 : Rat)
    (mask : Vertex 10) (fixed : Point Rat 10) (x : Point K 10)
    (hfix : FixedCoordinates 10 mask (mapPoint e.map 10 fixed) x)
    (hz : parameterPolynomial (e.map a1) (e.map a2) (e.map a3)
      (e.map b1) (e.map b2) (e.map b3) x = 0)
    (lo hi : Point K 10) (hx : StrictBox 10 lo hi x) :
    ∃ q : Point Rat 10,
      FixedCoordinates 10 mask fixed q ∧
      StrictBox 10 lo hi (mapPoint e.map 10 q) ∧
      parameterPolynomial a1 a2 a3 b1 b2 b3 q = 0 := by
  let f := parameterPolynomial (e.map a1) (e.map a2) (e.map a3)
    (e.map b1) (e.map b2) (e.map b3)
  have hf : MultiAffine 10 f := parameterPolynomial_multiaffine
    (e.map a1) (e.map a2) (e.map a3) (e.map b1) (e.map b2) (e.map b3)
  have hrational (q : Point Rat 10) :
      ∃ r : Rat, f (mapPoint e.map 10 q) = e.map r := by
    exact ⟨parameterPolynomial a1 a2 a3 b1 b2 b3 q,
      parameterPolynomial_map e a1 a2 a3 b1 b2 b3 q⟩
  obtain ⟨q,hqfix,hqbox,hqzero⟩ := rational_zeros_dense_with_fixed_coordinates
    e hdense 10 f hf hrational mask fixed x hfix hz lo hi hx
  refine ⟨q,hqfix,hqbox,?_⟩
  apply rationalEmbedding_injective e _ 0
  have hmap := parameterPolynomial_map e a1 a2 a3 b1 b2 b3 q
  exact hmap.symm.trans (hqzero.trans e.map_zero.symm)

end OrderedApplication

end Agent146DependentPair

#print axioms Agent146DependentPair.multiaffine_freeze
#print axioms Agent146DependentPair.rational_zeros_dense_with_fixed_coordinates
#print axioms Agent146DependentPair.parameterPolynomial_multiaffine
#print axioms Agent146DependentPair.parameterPolynomial_map
#print axioms Agent146DependentPair.scaled_determinant
#print axioms Agent146DependentPair.reconstructed_determinant_zero
#print axioms Agent146DependentPair.dependent_pair_four_minors
#print axioms Agent146DependentPair.type_one_observation
#print axioms Agent146DependentPair.type_two_observation
#print axioms Agent146DependentPair.dependent_pair_rational_zeros_with_observations
#check Agent146DependentPair.dependent_pair_rational_zeros_with_observations
