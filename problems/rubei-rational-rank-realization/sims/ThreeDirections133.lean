import Lean

/-!
Supporting algebra for the three-rank-one-directions rational-density theorem.
These statements formalize determinant multiaffinity, cube interpolation, and
an exact rational zero on an edge. They do not claim to formalize rational
subspace density, rank compression, or the manuscript's full analytic theorem.
-/
namespace ThreeDirections133

abbrev Mat (R : Type) (n : Nat) := Fin n → Fin n → R

def det2 {R : Type} [Sub R] [Mul R] (A : Mat R 2) : R :=
  A 0 0 * A 1 1 - A 0 1 * A 1 0

def det3 {R : Type} [Add R] [Sub R] [Mul R] (A : Mat R 3) : R :=
  A 0 0 * (A 1 1 * A 2 2 - A 1 2 * A 2 1) -
  A 0 1 * (A 1 0 * A 2 2 - A 1 2 * A 2 0) +
  A 0 2 * (A 1 0 * A 2 1 - A 1 1 * A 2 0)

def update {R : Type} [Add R] [Mul R] {n : Nat}
    (A : Mat R n) (u v : Fin n → R) (t : R) : Mat R n :=
  fun i j => A i j + t * u i * v j

theorem det2_rank_one_affine {R : Type} [Lean.Grind.CommRing R]
    (A : Mat R 2) (u v : Fin 2 → R) (t : R) :
    det2 (update A u v t) = det2 A + t * (det2 (update A u v 1) - det2 A) := by
  unfold det2 update
  grind

theorem det3_rank_one_affine {R : Type} [Lean.Grind.CommRing R]
    (A : Mat R 3) (u v : Fin 3 → R) (t : R) :
    det3 (update A u v t) = det3 A + t * (det3 (update A u v 1) - det3 A) := by
  unfold det3 update
  grind

theorem update_zero {R : Type} [Lean.Grind.CommRing R] {n : Nat}
    (A : Mat R n) (u v : Fin n → R) : update A u v 0 = A := by
  funext i j
  simp [update]
  grind

theorem update_swap {R : Type} [Lean.Grind.CommRing R] {n : Nat}
    (A : Mat R n) (u v p q : Fin n → R) (s t : R) :
    update (update A u v s) p q t = update (update A p q t) u v s := by
  funext i j
  simp [update]
  grind

-- The displayed eight coefficients are the ordinary product interpolation weights.
def cubeValue {R : Type} [Lean.Grind.CommRing R]
    (f : R → R → R → R) (x y z : R) : R :=
  (1-x)*(1-y)*(1-z)*f 0 0 0 +
  (1-x)*(1-y)*z*f 0 0 1 +
  (1-x)*y*(1-z)*f 0 1 0 +
  (1-x)*y*z*f 0 1 1 +
  x*(1-y)*(1-z)*f 1 0 0 +
  x*(1-y)*z*f 1 0 1 +
  x*y*(1-z)*f 1 1 0 +
  x*y*z*f 1 1 1

theorem multiaffine_cube_identity {R : Type} [Lean.Grind.CommRing R]
    (f : R → R → R → R)
    (hx : ∀ x y z, f x y z = (1-x)*f 0 y z + x*f 1 y z)
    (hy : ∀ x y z, f x y z = (1-y)*f x 0 z + y*f x 1 z)
    (hz : ∀ x y z, f x y z = (1-z)*f x y 0 + z*f x y 1)
    (x y z : R) : f x y z = cubeValue f x y z := by
  rw [hx x y z,hy 0 y z,hy 1 y z,hz 0 0 z,hz 0 1 z,hz 1 0 z,hz 1 1 z]
  unfold cubeValue
  grind

def family3 {R : Type} [Add R] [Mul R] {n : Nat}
    (A : Mat R n) (u0 v0 u1 v1 u2 v2 : Fin n → R) (x y z : R) : Mat R n :=
  update (update (update A u0 v0 x) u1 v1 y) u2 v2 z

theorem family3_x {R : Type} [Lean.Grind.CommRing R] {n : Nat}
    (A : Mat R n) (u0 v0 u1 v1 u2 v2 : Fin n → R) (x y z : R) :
    family3 A u0 v0 u1 v1 u2 v2 x y z =
    update (update (update A u1 v1 y) u2 v2 z) u0 v0 x := by
  funext i j
  simp [family3,update]
  grind

theorem family3_y {R : Type} [Lean.Grind.CommRing R] {n : Nat}
    (A : Mat R n) (u0 v0 u1 v1 u2 v2 : Fin n → R) (x y z : R) :
    family3 A u0 v0 u1 v1 u2 v2 x y z =
    update (update (update A u0 v0 x) u2 v2 z) u1 v1 y := by
  funext i j
  simp [family3,update]
  grind

theorem det3_three_direction_cube {R : Type} [Lean.Grind.CommRing R]
    (A : Mat R 3) (u0 v0 u1 v1 u2 v2 : Fin 3 → R) (x y z : R) :
    det3 (family3 A u0 v0 u1 v1 u2 v2 x y z) =
    cubeValue (fun x y z => det3 (family3 A u0 v0 u1 v1 u2 v2 x y z)) x y z := by
  refine multiaffine_cube_identity (fun a b c => det3 (family3 A u0 v0 u1 v1 u2 v2 a b c)) ?_ ?_ ?_ x y z
  · intro a b c
    rw [family3_x A u0 v0 u1 v1 u2 v2 a b c,
      family3_x A u0 v0 u1 v1 u2 v2 0 b c,
      family3_x A u0 v0 u1 v1 u2 v2 1 b c,update_zero]
    have h := det3_rank_one_affine (update (update A u1 v1 b) u2 v2 c) u0 v0 a
    grind
  · intro a b c
    rw [family3_y A u0 v0 u1 v1 u2 v2 a b c,
      family3_y A u0 v0 u1 v1 u2 v2 a 0 c,
      family3_y A u0 v0 u1 v1 u2 v2 a 1 c,update_zero]
    have h := det3_rank_one_affine (update (update A u0 v0 a) u2 v2 c) u1 v1 b
    grind
  · intro a b c
    unfold family3
    rw [update_zero]
    have h := det3_rank_one_affine (update (update A u0 v0 a) u1 v1 b) u2 v2 c
    grind

-- An exact rational barycentric root determined solely by rational endpoint values.
def edgeRoot (l h fl fh : Rat) : Rat := (l*fh-h*fl)/(fh-fl)

theorem rational_opposite_sign_edge (l h fl fh : Rat)
    (hlh : l<h) (hfl : fl<0) (hfh : 0<fh) :
    l < edgeRoot l h fl fh ∧ edgeRoot l h fl fh < h ∧
    (h-edgeRoot l h fl fh)*fl + (edgeRoot l h fl fh-l)*fh = 0 := by
  have hd : 0 < fh-fl := by grind
  have hn : 0 < -fl := by grind
  have hmlo := Rat.mul_lt_mul_of_pos_right hlh hn
  have hmhi := Rat.mul_lt_mul_of_pos_right hlh hfh
  unfold edgeRoot
  constructor
  · apply (Rat.lt_div_iff hd).mpr
    grind
  constructor
  · apply (Rat.div_lt_iff hd).mpr
    grind
  · have hd0 : fh-fl ≠ 0 := by grind
    grind

-- This is the actual zero of the rational affine polynomial, not just of
-- an unrelated interpolation expression.
theorem rational_affine_edge_zero (a b l h : Rat)
    (hlh : l<h) (hl : a+b*l<0) (hh : 0<a+b*h) :
    ∃ z : Rat, l<z ∧ z<h ∧ a+b*z=0 := by
  let z := edgeRoot l h (a+b*l) (a+b*h)
  have he := rational_opposite_sign_edge l h (a+b*l) (a+b*h) hlh hl hh
  refine ⟨z,he.1,he.2.1,?_⟩
  have hz : (h-z)*(a+b*l)+(z-l)*(a+b*h)=0 := he.2.2
  have hn : h-l ≠ 0 := by grind
  grind

theorem rational_affine_any_opposite_signs (a b l h : Rat)
    (hlh : l<h)
    (hs : (a+b*l<0 ∧ 0<a+b*h) ∨ (0<a+b*l ∧ a+b*h<0)) :
    ∃ z : Rat, l<z ∧ z<h ∧ a+b*z=0 := by
  rcases hs with hp | hp
  · exact rational_affine_edge_zero a b l h hlh hp.1 hp.2
  · have hlo : -a+(-b)*l<0 := by grind
    have hhi : 0 < -a+(-b)*h := by grind
    obtain ⟨z,hzl,hzh,hz⟩ := rational_affine_edge_zero (-a) (-b) l h hlh hlo hhi
    refine ⟨z,hzl,hzh,?_⟩
    grind

#print axioms det2_rank_one_affine
#print axioms det3_rank_one_affine
#print axioms update_zero
#print axioms update_swap
#print axioms multiaffine_cube_identity
#print axioms det3_three_direction_cube
#print axioms rational_opposite_sign_edge
#print axioms rational_affine_edge_zero
#print axioms rational_affine_any_opposite_signs
end ThreeDirections133
