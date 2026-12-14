import Lean

/-!
Independent Agent122 companion to the four-star Rubei correction.
The statements below are universal in the positive integer parameter t.
No numerical enumeration is used for the irrationality or rank-two algebra.

The analytic manuscript identifies vanishing 3-minors with rank at most two
over a field, and supplies the real roots and interval membership. The Lean
statements deliberately expose that interface rather than assuming it.
-/
namespace RubeiUniform122

theorem integer_discriminant_not_square (t s : Int) (ht : 1 ≤ t) :
    s * s ≠ t * t + 4 := by
  intro hs
  have ha : 0 ≤ (s.natAbs : Int) := by omega
  have hs' : (s.natAbs : Int) * (s.natAbs : Int) = t * t + 4 := by
    simpa using hs
  by_cases ht1 : t = 1
  · subst t
    by_cases hsmall : (s.natAbs : Int) ≤ 2
    · have h := Int.mul_self_le_mul_self ha hsmall
      omega
    · have h := Int.mul_self_le_mul_self (a := 3) (b := (s.natAbs : Int))
        (by omega) (by omega)
      omega
  · have ht2 : 2 ≤ t := by omega
    by_cases hsmall : (s.natAbs : Int) ≤ t
    · have h := Int.mul_self_le_mul_self ha hsmall
      omega
    · have h := Int.mul_self_le_mul_self (a := t+1) (b := (s.natAbs : Int))
        (by omega) (by omega)
      have he : (t+1)*(t+1) = t*t+2*t+1 := by grind
      omega

theorem rational_discriminant_not_square (t : Int) (ht : 1 ≤ t) (u : Rat) :
    u ^ 2 ≠ ((t*t+4 : Int) : Rat) := by
  intro h
  have hn := congrArg Rat.num h
  simp only [Rat.num_pow, Rat.num_intCast] at hn
  have hnn : u.num * u.num = t*t+4 := by simpa [Int.pow_succ] using hn
  exact integer_discriminant_not_square t u.num ht hnn

theorem no_rational_quadratic_root (t : Int) (ht : 1 ≤ t) (x : Rat) :
    x*x - (t : Rat)*x - 1 ≠ 0 := by
  intro h
  have hsq : (2*x-(t : Rat))^2 = ((t*t+4 : Int) : Rat) := by
    simp only [Rat.intCast_add, Rat.intCast_mul, Rat.intCast_ofNat]
    grind
  exact rational_discriminant_not_square t ht (2*x-(t : Rat)) hsq

theorem four_star_scalar_obstruction (t : Int) (ht : 1 ≤ t)
    (x y z w : Rat) (h1 : x*z = -1) (h2 : x+w = (t : Rat))
    (h3 : y+z = (t : Rat)) (h4 : y*w = -1) : False := by
  have ht0 : (t : Rat) ≠ 0 := by
    intro h
    have := Rat.intCast_eq_zero_iff.mp h
    omega
  have hp : (t : Rat)*(x+z-(t : Rat)) = 0 := by grind
  have hz : x+z = (t : Rat) := by
    have hz0 := (Rat.mul_eq_zero.mp hp).resolve_left ht0
    grind
  have hx : x*x-(t : Rat)*x-1 = 0 := by grind
  exact no_rational_quadratic_root t ht x hx

abbrev Matrix (K : Type) (I J : Type) := I → J → K

def det3 {K I J : Type} [Lean.Grind.CommRing K] (M : Matrix K I J)
    (i j k : I) (a b c : J) : K :=
  M i a * (M j b * M k c - M j c * M k b) -
  M i b * (M j a * M k c - M j c * M k a) +
  M i c * (M j a * M k b - M j b * M k a)

def RankLE2 {K I J : Type} [Lean.Grind.CommRing K] (M : Matrix K I J) : Prop :=
  ∀ (i j k : I) (a b c : J), det3 M i j k a b c = 0

def factor2 {K I J : Type} [Lean.Grind.CommRing K]
    (U : I → K × K) (V : J → K × K) : Matrix K I J :=
  fun i j => (U i).1*(V j).1 + (U i).2*(V j).2

theorem every_two_factor_has_rankLE2 {K I J : Type} [Lean.Grind.CommRing K]
    (U : I → K × K) (V : J → K × K) : RankLE2 (factor2 U V) := by
  intro i j k a b c
  simp only [det3, factor2]
  grind

abbrev Mat4 (K : Type) := Matrix K (Fin 4) (Fin 4)

def gadget {K : Type} [Lean.Grind.CommRing K] (t x y z w : K) : Mat4 K :=
  fun i j =>
    if i = 0 then (if j = 0 then 1 else if j = 1 then 0 else if j = 2 then z else 1)
    else if i = 1 then (if j = 0 then 0 else if j = 1 then 1 else if j = 2 then 1 else w)
    else if i = 2 then (if j = 0 then x else if j = 1 then 1 else if j = 2 then 0 else t)
    else (if j = 0 then 1 else if j = 1 then y else if j = 2 then t else 0)

theorem gadget_no_rational_rankLE2 (t : Int) (ht : 1 ≤ t) (x y z w : Rat) :
    ¬ RankLE2 (gadget (t : Rat) x y z w) := by
  intro hR
  have h1 := hR 0 1 2 0 1 2
  have h2 := hR 0 1 2 0 1 3
  have h3 := hR 0 1 3 0 1 2
  have h4 := hR 0 1 3 0 1 3
  simp [det3, gadget] at h1 h2 h3 h4
  exact four_star_scalar_obstruction t ht x y z w (by grind) (by grind) (by grind) (by grind)

def gadgetU {K : Type} [Lean.Grind.CommRing K] (x : K) (i : Fin 4) : K × K :=
  if i = 0 then (1,0) else if i = 1 then (0,1)
  else if i = 2 then (x,1) else (1,x)

def gadgetV {K : Type} [Lean.Grind.CommRing K] (z : K) (j : Fin 4) : K × K :=
  if j = 0 then (1,0) else if j = 1 then (0,1)
  else if j = 2 then (z,1) else (1,z)

theorem gadget_factorization {K : Type} [Lean.Grind.CommRing K]
    (t x z : K) (hp : x*z = -1) (hs : x+z = t) :
    gadget t x x z z = factor2 (gadgetU x) (gadgetV z) := by
  funext i j
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
  have hj : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega
  rcases hi with h0 | h1 | h2 | h3 <;> subst i
  all_goals rcases hj with h0 | h1 | h2 | h3 <;> subst j
  all_goals simp [gadget, factor2, gadgetU, gadgetV] <;> grind

theorem gadget_root_rankLE2 {K : Type} [Lean.Grind.CommRing K]
    (t x : K) (hx : x*x-t*x-1 = 0) :
    RankLE2 (gadget t x x (t-x) (t-x)) := by
  have hp : x*(t-x) = -1 := by grind
  have hs : x+(t-x) = t := by grind
  rw [gadget_factorization t x (t-x) hp hs]
  exact every_two_factor_has_rankLE2 (gadgetU x) (gadgetV (t-x))

theorem gadget_identity_anchor {K : Type} [Lean.Grind.CommRing K]
    (t x y z w : K) :
    gadget t x y z w 0 0 * gadget t x y z w 1 1 -
      gadget t x y z w 0 1 * gadget t x y z w 1 0 = 1 := by
  simp [gadget]
  grind

def star (i j : Fin 4) : Prop :=
  (i = 0 ∧ j = 2) ∨ (i = 1 ∧ j = 3) ∨
  (i = 2 ∧ j = 0) ∨ (i = 3 ∧ j = 1)

instance (i j : Fin 4) : Decidable (star i j) := by unfold star; infer_instance

def box (t : Int) (i j : Fin 4) : Rat × Rat :=
  if star i j then (-1, (t : Rat)+1)
  else (gadget (t : Rat) 0 0 0 0 i j, gadget (t : Rat) 0 0 0 0 i j)

def InBox (t : Int) (M : Mat4 Rat) : Prop :=
  ∀ i j, (box t i j).1 ≤ M i j ∧ M i j ≤ (box t i j).2

theorem box_gadget (t : Int) (M : Mat4 Rat) (hM : InBox t M) :
    M = gadget (t : Rat) (M 2 0) (M 3 1) (M 0 2) (M 1 3) := by
  funext i j
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
  have hj : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega
  have h := hM i j
  rcases hi with h0 | h1 | h2 | h3 <;> subst i
  all_goals rcases hj with h0 | h1 | h2 | h3 <;> subst j
  all_goals simp [box, star, gadget] at h ⊢ <;> grind

theorem no_rational_box_completion (t : Int) (ht : 1 ≤ t)
    (M : Mat4 Rat) (hM : InBox t M) : ¬ RankLE2 M := by
  have h := box_gadget t M hM
  rw [h]
  exact gadget_no_rational_rankLE2 t ht (M 2 0) (M 3 1) (M 0 2) (M 1 3)

def det4 {K : Type} [Lean.Grind.CommRing K] (M : Mat4 K) : K :=
  M 0 0 * det3 M 1 2 3 1 2 3 -
  M 0 1 * det3 M 1 2 3 0 2 3 +
  M 0 2 * det3 M 1 2 3 0 1 3 -
  M 0 3 * det3 M 1 2 3 0 1 2

def rationalRankThree (t : Int) : Mat4 Rat :=
  gadget (t : Rat) 0 0 ((t : Rat)-1) ((t : Rat)-1)

theorem rational_rank_three_in_box (t : Int) (ht : 1 ≤ t) :
    InBox t (rationalRankThree t) := by
  have htR : (1 : Rat) ≤ (t : Rat) := Rat.intCast_le_intCast.mpr ht
  intro i j
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by omega
  have hj : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega
  rcases hi with h0 | h1 | h2 | h3 <;> subst i
  all_goals rcases hj with h0 | h1 | h2 | h3 <;> subst j
  all_goals simp [box, star, rationalRankThree, gadget] <;> grind

theorem rational_rank_three_det (t : Int) : det4 (rationalRankThree t) = 0 := by
  simp [det4, det3, rationalRankThree, gadget]
  grind

theorem rational_rank_three_minor (t : Int) :
    det3 (rationalRankThree t) 0 1 2 0 1 2 = -1 := by
  simp [det3, rationalRankThree, gadget]
  grind

theorem rational_minimum_three_certificate (t : Int) (ht : 1 ≤ t) :
    InBox t (rationalRankThree t) ∧
    det4 (rationalRankThree t) = 0 ∧
    det3 (rationalRankThree t) 0 1 2 0 1 2 ≠ 0 ∧
    (∀ M : Mat4 Rat, InBox t M → ¬ RankLE2 M) := by
  refine ⟨rational_rank_three_in_box t ht, rational_rank_three_det t, ?_, ?_⟩
  · rw [rational_rank_three_minor]
    decide
  · exact fun M hM => no_rational_box_completion t ht M hM

#print axioms integer_discriminant_not_square
#print axioms rational_discriminant_not_square
#print axioms no_rational_quadratic_root
#print axioms four_star_scalar_obstruction
#print axioms every_two_factor_has_rankLE2
#print axioms gadget_no_rational_rankLE2
#print axioms gadget_factorization
#print axioms gadget_root_rankLE2
#print axioms gadget_identity_anchor
#print axioms box_gadget
#print axioms no_rational_box_completion
#print axioms rational_rank_three_in_box
#print axioms rational_rank_three_det
#print axioms rational_rank_three_minor
#print axioms rational_minimum_three_certificate

end RubeiUniform122
