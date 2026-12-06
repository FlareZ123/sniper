import Std

namespace RepresentationAgent3

/-- Little-endian radix encoding; each row chooses either 0 or a single column. -/
def code (b : Nat) : List Nat → Nat
  | [] => 0
  | d :: ds => d + b * code b ds

/-- The deterministic specialization never reaches the extension degree. -/
theorem code_lt_pow {b : Nat} (hb : 0 < b) (ds : List Nat)
    (hd : ∀ d ∈ ds, d < b) : code b ds < b ^ ds.length := by
  induction ds with
  | nil => simp [code]
  | cons d ds ih =>
    have h₁ : d < b := hd d (by simp)
    have h₂ : code b ds < b ^ ds.length := ih (by
      intro x hx
      exact hd x (by simp [hx]))
    have h₃ : b * (code b ds + 1) ≤ b * b ^ ds.length :=
      Nat.mul_le_mul_left b (by omega)
    simp [code, Nat.pow_succ, Nat.mul_comm (b ^ ds.length) b]
    rw [Nat.mul_add] at h₃
    simp at h₃
    omega

/-- Distinct equal-length bounded digit sequences give distinct exponents. -/
theorem code_injective {b : Nat} (hb : 0 < b) (xs ys : List Nat)
    (hx : ∀ d ∈ xs, d < b) (hy : ∀ d ∈ ys, d < b)
    (hl : xs.length = ys.length) (he : code b xs = code b ys) : xs = ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => rfl
    | cons y ys => simp at hl
  | cons x xs ih =>
    cases ys with
    | nil => simp at hl
    | cons y ys =>
      have hxb := hx x (by simp)
      have hyb := hy y (by simp)
      have hmod := congrArg (fun a : Nat => a % b) he
      simp [code, Nat.add_mod, Nat.mod_eq_of_lt hxb, Nat.mod_eq_of_lt hyb] at hmod
      have hxy : x = y := hmod
      subst y
      simp only [code, Nat.add_right_inj] at he
      have htail : code b xs = code b ys := Nat.eq_of_mul_eq_mul_left hb he
      have hh := ih ys (by intro d hd; exact hx d (by simp [hd]))
        (by intro d hd; exact hy d (by simp [hd])) (by simpa using hl) htail
      simp [hh]

/-- Removing the last coordinate from an equal-weight squarefree monomial is injective.
    Together with radix 2 this gives the 2^(n-1) deterministic field-degree bound. -/
theorem last_digit_recovered (xs ys : List Nat) (x y : Nat)
    (h : xs = ys) (hw : xs.sum + x = ys.sum + y) :
    xs ++ [x] = ys ++ [y] := by
  subst ys
  have : x = y := by omega
  simp [this]

/-- Rank k1+k2 specialization: the number of unfilled upper dimensions
    equals the number of projected bottom-kernel directions. -/
theorem basis_defect_balance (k1 k2 d m : Nat)
    (h : d + m = k1 + k2) (hd : d ≤ k1) (hm : k2 ≤ m) :
    k1 - d = m - k2 := by omega

/-- Necessary rank inequalities are equivalent to the free-product independence
    predicate, once the intersection subspace is independent. -/
theorem independence_arithmetic (k1 d m r : Nat) (hd : d ≤ k1) (hr : r ≤ m) :
    d + m ≤ k1 + r ↔ m - r ≤ k1 - d := by omega

#print axioms code_lt_pow
#print axioms code_injective
#print axioms last_digit_recovered
#print axioms basis_defect_balance
#print axioms independence_arithmetic

end RepresentationAgent3

namespace RepresentationAgent3
open Lean.Grind

/-- Determinant of three columns in a commutative ring, with literal column order. -/
def det3 {F : Type} [CommRing F] (u v w : F × F × F) : F :=
  u.1 * (v.2.1 * w.2.2 - v.2.2 * w.2.1) -
  v.1 * (u.2.1 * w.2.2 - u.2.2 * w.2.1) +
  w.1 * (u.2.1 * v.2.2 - u.2.2 * v.2.1)

/-- The Fano obstruction with basis columns normalized to the identity.
    The three side columns and seventh column have their exact forced support.
    The four remaining Fano lines force characteristic two, over any field. -/
theorem fano_char_two {F : Type} [Field F]
    (a b c d e f g h i : F)
    (ha : a ≠ 0) (hd : d ≠ 0) (he : e ≠ 0) (hg : g ≠ 0)
    (h437 : det3 (a,b,0) (0,0,1) (g,h,i) = 0)
    (h527 : det3 (c,0,d) (0,1,0) (g,h,i) = 0)
    (h617 : det3 (0,e,f) (1,0,0) (g,h,i) = 0)
    (h456 : det3 (a,b,0) (c,0,d) (0,e,f) = 0) : (2 : F) = 0 := by
  have h₁ : a * h = b * g := by
    simp only [det3] at h437
    grind
  have h₂ : c * i = d * g := by
    simp only [det3] at h527
    grind
  have h₃ : e * i = f * h := by
    simp only [det3] at h617
    grind
  have h₄ : a * e * d + b * c * f = 0 := by
    simp only [det3] at h456
    grind
  have h₅ : (a * e * d) * g = (b * c * f) * g := calc
    (a * e * d) * g = (a * e) * (d * g) := by grind
    _ = (a * e) * (c * i) := by rw [← h₂]
    _ = (a * c) * (e * i) := by grind
    _ = (a * c) * (f * h) := by rw [h₃]
    _ = (c * f) * (a * h) := by grind
    _ = (c * f) * (b * g) := by rw [h₁]
    _ = (b * c * f) * g := by grind
  have h₆ : a * e * d = b * c * f := by
    have H := congrArg (fun x : F => x * g⁻¹) h₅
    have hg' := Field.mul_inv_cancel hg
    grind
  have h₇ : (2 : F) * (a * e * d) = 0 := by grind
  have h₈ : a * e * d ≠ 0 := by
    intro H
    have A := Field.mul_inv_cancel ha
    have D := Field.mul_inv_cancel hd
    have E := Field.mul_inv_cancel he
    grind
  have H := congrArg (fun x : F => x * (a * e * d)⁻¹) h₇
  have I := Field.mul_inv_cancel h₈
  grind

#print axioms fano_char_two

end RepresentationAgent3

namespace RepresentationAgent3
open Lean.Grind

/-- Adjugate coordinates (no division): ordinary coordinates multiplied by the
    determinant of the chosen basis. -/
def adjCoord {F : Type} [CommRing F] (u v w x : F × F × F) : F × F × F :=
  (det3 x v w, det3 u x w, det3 u v x)

/-- The determinant transformation law for adjugate coordinates. -/
theorem adjCoord_det {F : Type} [CommRing F] (u v w x y z : F × F × F) :
    det3 (adjCoord u v w x) (adjCoord u v w y) (adjCoord u v w z) =
      (det3 u v w)^2 * det3 x y z := by
  rcases u with ⟨u1,u2,u3⟩
  rcases v with ⟨v1,v2,v3⟩
  rcases w with ⟨w1,w2,w3⟩
  rcases x with ⟨x1,x2,x3⟩
  rcases y with ⟨y1,y2,y3⟩
  rcases z with ⟨z1,z2,z3⟩
  simp only [adjCoord, det3]
  grind

/-- Normalized adjugate coordinates of the basis columns. -/
theorem adjCoord_basis {F : Type} [CommRing F] (u v w : F × F × F) :
    adjCoord u v w u = (det3 u v w,0,0) ∧
    adjCoord u v w v = (0,det3 u v w,0) ∧
    adjCoord u v w w = (0,0,det3 u v w) := by
  rcases u with ⟨u1,u2,u3⟩
  rcases v with ⟨v1,v2,v3⟩
  rcases w with ⟨w1,w2,w3⟩
  simp only [adjCoord, det3, Prod.mk.injEq]
  grind

/-- Any rank-three Fano representation would satisfy the indicated seven line
    determinants and the five indicated basis nonvanishing conditions.
    They imply 2=0 without a normalization or column-scaling assumption.
    This is a universal obstruction to Fano representability in odd characteristic. -/
theorem fano_unscaled {F : Type} [Field F] (v1 v2 v3 v4 v5 v6 v7 : F × F × F)
    (h123 : det3 v1 v2 v3 ≠ 0)
    (h423 : det3 v4 v2 v3 ≠ 0)
    (h125 : det3 v1 v2 v5 ≠ 0)
    (h163 : det3 v1 v6 v3 ≠ 0)
    (h723 : det3 v7 v2 v3 ≠ 0)
    (h124 : det3 v1 v2 v4 = 0)
    (h153 : det3 v1 v5 v3 = 0)
    (h623 : det3 v6 v2 v3 = 0)
    (h437 : det3 v4 v3 v7 = 0)
    (h527 : det3 v5 v2 v7 = 0)
    (h617 : det3 v6 v1 v7 = 0)
    (h456 : det3 v4 v5 v6 = 0) : (2 : F) = 0 := by
  let D := det3 v1 v2 v3
  let a := det3 v4 v2 v3
  let b := det3 v1 v4 v3
  let c := det3 v5 v2 v3
  let d := det3 v1 v2 v5
  let e := det3 v1 v6 v3
  let f := det3 v1 v2 v6
  let g := det3 v7 v2 v3
  let h := det3 v1 v7 v3
  let i := det3 v1 v2 v7
  have C4 : adjCoord v1 v2 v3 v4 = (a,b,0) := by simp [adjCoord, a,b,h124]
  have C5 : adjCoord v1 v2 v3 v5 = (c,0,d) := by simp [adjCoord, c,d,h153]
  have C6 : adjCoord v1 v2 v3 v6 = (0,e,f) := by simp [adjCoord, e,f,h623]
  have C7 : adjCoord v1 v2 v3 v7 = (g,h,i) := rfl
  obtain ⟨B1,B2,B3⟩ := adjCoord_basis v1 v2 v3
  have L437 := adjCoord_det v1 v2 v3 v4 v3 v7
  rw [h437,C4,B3,C7] at L437
  change det3 (a,b,0) (0,0,D) (g,h,i) = D^2 * 0 at L437
  have L527 := adjCoord_det v1 v2 v3 v5 v2 v7
  rw [h527,C5,B2,C7] at L527
  change det3 (c,0,d) (0,D,0) (g,h,i) = D^2 * 0 at L527
  have L617 := adjCoord_det v1 v2 v3 v6 v1 v7
  rw [h617,C6,B1,C7] at L617
  change det3 (0,e,f) (D,0,0) (g,h,i) = D^2 * 0 at L617
  have L456 := adjCoord_det v1 v2 v3 v4 v5 v6
  rw [h456,C4,C5,C6] at L456
  change det3 (a,b,0) (c,0,d) (0,e,f) = D^2 * 0 at L456
  have hD : D ≠ 0 := h123
  have hInv := Field.mul_inv_cancel hD
  apply fano_char_two a b c d e f g h i h423 h125 h163 h723
  · have H := congrArg (fun x : F => x * D⁻¹) L437
    simp only [det3] at H ⊢
    grind
  · have H := congrArg (fun x : F => x * D⁻¹) L527
    simp only [det3] at H ⊢
    grind
  · have H := congrArg (fun x : F => x * D⁻¹) L617
    simp only [det3] at H ⊢
    grind
  · grind

#print axioms adjCoord_det
#print axioms adjCoord_basis
#print axioms fano_unscaled

end RepresentationAgent3

namespace RepresentationAgent3

/-- The seven binary columns, indexed by source labels minus one. -/
def binaryColumns : Fin 7 → Int × Int × Int
  | 0 => (1,0,0)
  | 1 => (0,1,0)
  | 2 => (0,0,1)
  | 3 => (1,1,0)
  | 4 => (1,0,1)
  | 5 => (0,1,1)
  | 6 => (1,1,1)

/-- Literal integral determinant (its reduction modulo 2 gives the F_2 determinant). -/
def intDet (u v w : Int × Int × Int) : Int :=
  u.1 * (v.2.1 * w.2.2 - v.2.2 * w.2.1) -
  v.1 * (u.2.1 * w.2.2 - u.2.2 * w.2.1) +
  w.1 * (u.2.1 * v.2.2 - u.2.2 * v.2.1)

def isFanoLine (i j k : Fin 7) : Bool :=
  [(0,1,3), (0,2,4), (1,2,5), (2,3,6), (1,4,6), (0,5,6), (3,4,5)].contains (i,j,k)

/-- Exhaustive literal determinant check of all 35 increasing triples.
    Uses kernel reduction (`decide`), not native computation axioms. -/
theorem binary_fano_exact : ∀ i j k : Fin 7, i < j → j < k →
    (intDet (binaryColumns i) (binaryColumns j) (binaryColumns k) % 2 = 0 ↔
      isFanoLine i j k = true) := by decide

#print axioms binary_fano_exact
end RepresentationAgent3
