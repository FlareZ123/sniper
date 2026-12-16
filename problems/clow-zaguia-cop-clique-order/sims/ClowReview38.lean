import Std

/-! Independent algebra and finite covering check for Agent72's polynomial
construction, valid in every field characteristic. -/
namespace ClowReview38
open Lean.Grind

variable {F : Type} [Field F]

def poly (i x y j t : F) : F := i*t*t + x*t + j*x*x - y

-- A difference of equal quadratic values at two distinct inputs gives
-- a linear coefficient relation, without division by 2.
theorem two_eval {a b c u v : F}
    (hu : a*u*u+b*u+c=0) (hv : a*v*v+b*v+c=0) (hn : u ≠ v) :
    a*(u+v)+b=0 := by
  have h : (u-v)*(a*(u+v)+b)=0 := by grind
  rcases Field.of_mul_eq_zero h with h | h
  · exfalso; apply hn; grind
  · exact h

-- Three distinct roots force the coefficients to vanish. The proof does
-- not use characteristic zero (in particular works in characteristic 2).
theorem three_roots {a b c u v w : F}
    (hu : a*u*u+b*u+c=0) (hv : a*v*v+b*v+c=0)
    (hw : a*w*w+b*w+c=0) (huv : u≠v) (huw : u≠w) (hvw : v≠w) :
    a=0 ∧ b=0 ∧ c=0 := by
  have h1 := two_eval hu hv huv
  have h2 := two_eval hu hw huw
  have h : a*(v-w)=0 := by grind
  have ha : a=0 := by
    rcases Field.of_mul_eq_zero h with h | h
    · exact h
    · exfalso; apply hvw; grind
  have hb : b=0 := by grind
  have hc : c=0 := by grind
  exact ⟨ha,hb,hc⟩

-- If three target abscissae are shared, source vertices coincide. The
-- target parameter j is common, so coefficient recovery is injective.
theorem common_three {i x y i' x' y' j u v w : F}
    (hu : poly i x y j u = poly i' x' y' j u)
    (hv : poly i x y j v = poly i' x' y' j v)
    (hw : poly i x y j w = poly i' x' y' j w)
    (huv : u≠v) (huw : u≠w) (hvw : v≠w) : i=i' ∧ x=x' ∧ y=y' := by
  unfold poly at hu hv hw
  let a := i-i'
  let b := x-x'
  let c := j*x*x-y-(j*x'*x'-y')
  have h₁ : a*u*u+b*u+c=0 := by dsimp [a,b,c]; grind
  have h₂ : a*v*v+b*v+c=0 := by dsimp [a,b,c]; grind
  have h₃ : a*w*w+b*w+c=0 := by dsimp [a,b,c]; grind
  obtain ⟨ha,hb,hc⟩ := three_roots h₁ h₂ h₃ huv huw hvw
  dsimp [a,b,c] at ha hb hc
  have hi : i=i' := by grind
  have hx : x=x' := by grind
  have hy : y=y' := by grind
  exact ⟨hi,hx,hy⟩

-- For two different abscissae, same source clique gives a sharper
-- one-intersection statement, also in characteristic 2.
theorem same_source_two {i x y x' y' j u v : F}
    (hu : poly i x y j u = poly i x' y' j u)
    (hv : poly i x y j v = poly i x' y' j v) (hn : u≠v) : x=x' ∧ y=y' := by
  unfold poly at hu hv
  have h : (x-x')*(u-v)=0 := by grind
  have hx : x=x' := by
    rcases Field.of_mul_eq_zero h with h | h
    · grind
    · exfalso; apply hn; grind
  exact ⟨hx,by grind⟩

#print axioms two_eval
#print axioms three_roots
#print axioms common_three
#print axioms same_source_two

-- This finite union budget counts a list of cop predicates with
-- multiplicities, so repeated cop vertices do not need a distinctness assumption.
theorem count_or {A : Type} (xs : List A) (p q : A → Bool) :
    xs.countP (fun x => p x || q x) ≤ xs.countP p + xs.countP q := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    cases hp : p x <;> cases hq : q x <;> simp [hp,hq] <;> omega

theorem count_covered {A : Type} (xs : List A) (gs : List (A → Bool)) (b : Nat)
    (h : ∀ g ∈ gs, xs.countP g ≤ b) :
    xs.countP (fun x => gs.any (fun g => g x)) ≤ gs.length * b := by
  induction gs with
  | nil => simp
  | cons g gs ih =>
    have hg := h g (by simp)
    have hs := ih (fun g' hg' => h g' (by simp [hg']))
    have ho := count_or xs g (fun x => gs.any (fun g => g x))
    simp only [List.any_cons,List.length_cons]
    rw [Nat.add_mul, Nat.one_mul]
    omega

theorem exists_uncovered {A : Type} (xs : List A) (gs : List (A → Bool)) (b : Nat)
    (h : ∀ g ∈ gs, xs.countP g ≤ b) (hlt : gs.length * b < xs.length) :
    ∃ x ∈ xs, gs.any (fun g => g x) = false := by
  have hcount := count_covered xs gs b h
  apply Classical.byContradiction
  intro hn
  have hall : ∀ x ∈ xs, gs.any (fun g => g x) = true := by
    intro x hx
    cases he : gs.any (fun g => g x) with
    | false => exact False.elim (hn ⟨x,hx,he⟩)
    | true => rfl
  have heq := List.countP_eq_length.mpr hall
  omega

#print axioms count_or
#print axioms count_covered
#print axioms exists_uncovered
end ClowReview38
