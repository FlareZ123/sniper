import Std
open Lean.Grind

namespace ClubCodimThreeAgent3

/-- The six anti-diagonal differences of the chosen 4 by 3 coset
    cannot be the differences of a rank-at-most-one matrix over any field.
    Rows/columns are zero-indexed; an outer product has entries xi*yj. -/
theorem hankel43_syndrome_impossible {F : Type} [Field F]
    (x0 x1 x2 x3 y0 y1 y2 : F)
    (h1 : x0*y1 - x1*y0 = 0)
    (h2 : x0*y2 - x1*y1 = 1)
    (h3 : x1*y1 - x2*y0 = 0)
    (h4 : x1*y2 - x2*y1 = 0)
    (h5 : x2*y1 - x3*y0 = 1)
    (h6 : x2*y2 - x3*y1 = 1) : False := by
  have hy : y1 = 0 := by
    have H := congrArg (fun z : F => z*y1) h2
    have A := congrArg (fun z : F => z*y2) h1
    have B := congrArg (fun z : F => z*y1) h3
    have C := congrArg (fun z : F => z*y0) h4
    grind
  have hy0 : y0 ≠ 0 := by
    intro H
    grind
  have I := Field.mul_inv_cancel hy0
  have H := congrArg (fun z : F => z*y0⁻¹) h3
  grind

/-- A nonzero quadratic form in two variables has a nonzero value
    at one of (1,0),(0,1),(1,1), even in characteristic two. -/
theorem quadratic_restriction_zero {F : Type} [Field F] (a b c : F)
    (h1 : a = 0) (h2 : c = 0) (h3 : a+b+c = 0) : b = 0 := by grind

abbrev Vec3 (F : Type) := F × F × F

def cross {F : Type} [CommRing F] (x y : Vec3 F) : Vec3 F :=
  (x.2.1*y.2.2-x.2.2*y.2.1,
   x.2.2*y.1-x.1*y.2.2,
   x.1*y.2.1-x.2.1*y.1)

def dot {F : Type} [CommRing F] (x y : Vec3 F) : F :=
  x.1*y.1+x.2.1*y.2.1+x.2.2*y.2.2

def addScaled {F : Type} [CommRing F] (y x : Vec3 F) (t : F) : Vec3 F :=
  (y.1+t*x.1,y.2.1+t*x.2.1,y.2.2+t*x.2.2)

def bilinear {F : Type} [CommRing F] (a b c : Vec3 F) (x y : Vec3 F) : F :=
  x.1*dot a y + x.2.1*dot b y + x.2.2*dot c y

/-- Prescribing an exterior product is possible for any nonzero x
    orthogonal to the target, uniformly in all characteristics. -/
theorem cross_lift {F : Type} [Field F] (x w : Vec3 F)
    (hx : x ≠ (0,0,0)) (h : dot x w = 0) : ∃ y : Vec3 F, cross x y = w := by
  rcases x with ⟨x0,x1,x2⟩
  rcases w with ⟨w0,w1,w2⟩
  simp only [dot] at h
  by_cases H0 : x0 = 0
  · by_cases H1 : x1 = 0
    · have H2 : x2 ≠ 0 := by intro H2; apply hx; simp [H0,H1,H2]
      have I := Field.mul_inv_cancel H2
      refine ⟨(w1*x2⁻¹,-w0*x2⁻¹,0),?_⟩
      simp only [cross, Prod.mk.injEq]
      have H := congrArg (fun z : F => z*x2⁻¹) h
      grind
    · have I := Field.mul_inv_cancel H1
      refine ⟨(-w2*x1⁻¹,0,w0*x1⁻¹),?_⟩
      simp only [cross, Prod.mk.injEq]
      have H := congrArg (fun z : F => z*x1⁻¹) h
      grind
  · have I := Field.mul_inv_cancel H0
    refine ⟨(0,w2*x0⁻¹,-w1*x0⁻¹),?_⟩
    simp only [cross, Prod.mk.injEq]
    have H := congrArg (fun z : F => z*x0⁻¹) h
    grind

/-- Shear preserves all three prescribed skew/alternating differences. -/
theorem cross_shear {F : Type} [CommRing F] (x y : Vec3 F) (t : F) :
    cross x (addScaled y x t) = cross x y := by
  rcases x with ⟨x0,x1,x2⟩
  rcases y with ⟨y0,y1,y2⟩
  simp only [cross, addScaled, Prod.mk.injEq]
  grind

/-- The additional relation's value changes by t times the quadratic value. -/
theorem bilinear_shear {F : Type} [CommRing F]
    (a b c x y : Vec3 F) (t : F) :
    bilinear a b c x (addScaled y x t) =
      bilinear a b c x y + t*bilinear a b c x x := by
  rcases a with ⟨a0,a1,a2⟩; rcases b with ⟨b0,b1,b2⟩; rcases c with ⟨c0,c1,c2⟩
  rcases x with ⟨x0,x1,x2⟩; rcases y with ⟨y0,y1,y2⟩
  simp only [bilinear,dot,addScaled]
  grind

/-- Rank-one lifting of all four relation values, given x in the
    prescribed wedge plane with nonzero quadratic value. The analytic
    proof establishes existence of such x from an irreducible relation. -/
theorem rankOne_lift {F : Type} [Field F] (a b c x w : Vec3 F) (d : F)
    (hx : x ≠ (0,0,0)) (ho : dot x w = 0)
    (hq : bilinear a b c x x ≠ 0) :
    ∃ y : Vec3 F, cross x y = w ∧ bilinear a b c x y = d := by
  obtain ⟨y,hy⟩ := cross_lift x w hx ho
  let t := (d - bilinear a b c x y) * (bilinear a b c x x)⁻¹
  refine ⟨addScaled y x t, ?_, ?_⟩
  · rw [cross_shear, hy]
  · rw [bilinear_shear]
    have I := Field.mul_inv_cancel hq
    dsimp [t]
    grind

/-- The counting step: q^(c-1) one-dimensional kernels cannot cover
    F_q^3 minus zero if c <= 3. -/
theorem kernel_cover_impossible (q n : Nat) (hq : 2 ≤ q) (hn : n ≤ q*q) :
    n * (q-1) < q*q*q-1 := by
  have hm : n*(q-1) ≤ (q*q)*(q-1) := Nat.mul_le_mul_right (q-1) hn
  have hprod : (q*q)*(q-1) = q*q*q-q*q := by
    rw [Nat.mul_sub_left_distrib, Nat.mul_one]
  rw [hprod] at hm
  have hqq : 2 ≤ q*q := by
    have hh := Nat.mul_le_mul_right q hq
    omega
  have hp : q*q ≤ q*q*q := by
    have hh := Nat.mul_le_mul_left (q*q) (show 1 ≤ q by omega)
    simpa using hh
  omega

/-- Field multiplication in F_64, polynomial basis X^6+X+1.
    Nonzero inverses are checked below; the quotient-ring model supplies
    distributivity and associativity, not an assumed irreducibility. -/
abbrev F64 := BitVec 6

def xtime (x : F64) : F64 := (x <<< 1) ^^^ (if x.getLsbD 5 then 3 else 0)
def mul (x y : F64) : F64 :=
  (List.finRange 6).foldl (fun s i => s ^^^ (if y.getLsbD i.val then
     (List.replicate i.val ()).foldl (fun a _ => xtime a) x else 0)) 0

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
/-- Every nonzero class has a multiplicative inverse. -/
theorem f64_inverses : ∀ x : F64, x ≠ 0 → ∃ y : F64, mul x y = 1 := by decide

/-- Explicit basis of the 2-club of rank 5 in F_64^2. -/
def cols : Fin 5 → F64 × F64
  | 0 => (1,0)
  | 1 => (2,0)
  | 2 => (4,1)
  | 3 => (0,2)
  | 4 => (40,4)

def sumMask (u : BitVec 5) : F64 × F64 :=
  (List.finRange 5).foldl (fun s i => if u.getLsbD i.val then
      (s.1 ^^^ (cols i).1, s.2 ^^^ (cols i).2) else s) (0,0)

def slopeCount (s : F64) : Nat :=
  ((List.finRange 32).filter (fun u =>
    let p := sumMask (BitVec.ofNat 5 u.val)
    p.1 == mul s p.2)).length

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
/-- All 32 literal masks are distinct: rational rank five. -/
theorem independentCols : ∀ x y : BitVec 5, sumMask x = sumMask y → x = y := by decide

/-- The exceptional line has exactly four rational vectors. -/
theorem headCount : ∀ u : BitVec 5, (sumMask u).2 = 0 ↔ u.toNat < 4 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
/-- Exact finite certificate: every nonexceptional line has weight <=1. -/
theorem allSlopes : ∀ s : F64, slopeCount s ≤ 2 := by decide

#print axioms hankel43_syndrome_impossible
#print axioms quadratic_restriction_zero
#print axioms cross_lift
#print axioms cross_shear
#print axioms bilinear_shear
#print axioms rankOne_lift
#print axioms kernel_cover_impossible
#print axioms f64_inverses
#print axioms independentCols
#print axioms headCount
#print axioms allSlopes
end ClubCodimThreeAgent3
