import Std

/-! A core-Lean certificate for the characteristic-three witness to
Craven--Csordas (1977), Question 1. No mathlib is required.  The outer
field is to be an algebraic closure, and the proper subfield a separable
closure.  The standard existence of that field pair is established in the
accompanying mathematical manuscript, not assumed as a theorem of Lean. -/

namespace Agent107
open Lean.Grind
universe u
variable {L : Type u} [Field L]

structure Subfield (L : Type u) [Field L] where
  mem : L → Prop
  zero_mem : mem 0
  one_mem : mem 1
  add_mem : ∀ {a b}, mem a → mem b → mem (a+b)
  mul_mem : ∀ {a b}, mem a → mem b → mem (a*b)
  neg_mem : ∀ {a}, mem a → mem (-a)
  inv_mem : ∀ {a}, mem a → mem a⁻¹

theorem Subfield.sub_mem (S : Subfield L) {a b : L}
    (ha : S.mem a) (hb : S.mem b) : S.mem (a-b) := by
  have h := S.add_mem ha (S.neg_mem hb)
  simpa [Ring.sub_eq_add_neg] using h

theorem Subfield.div_mem (S : Subfield L) {a b : L}
    (ha : S.mem a) (hb : S.mem b) : S.mem (a/b) := by
  rw [Field.div_eq_mul_inv]
  exact S.mul_mem ha (S.inv_mem hb)

def frob : Nat → L → L
  | 0, x => x
  | n+1, x => (frob n x)^3

theorem frob_zero (n : Nat) : frob n (0 : L) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [frob, ih]; grind

theorem frob_add (h3 : (3 : L) = 0) (n : Nat) (a b : L) :
    frob n (a+b) = frob n a + frob n b := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [frob, ih]; grind

theorem frob_mul (n : Nat) (a b : L) :
    frob n (a*b) = frob n a * frob n b := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [frob, ih]; grind

theorem frob_eq_zero (n : Nat) (a : L) : frob n a = 0 ↔ a=0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    constructor
    · intro h
      exact ih.mp (Field.of_pow_eq_zero _ _ h)
    · intro h
      rw [h, frob_zero]

theorem frob_mem (S : Subfield L) (n : Nat) {a : L} (ha : S.mem a) :
    S.mem (frob n a) := by
  induction n with
  | zero => exact ha
  | succ n ih =>
    change S.mem ((frob n a)^3)
    have h := S.mul_mem (S.mul_mem ih ih) ih
    have he : (frob n a)^3 = frob n a * frob n a * frob n a := by grind
    rw [he]
    exact h

-- A finite descent from any witness of pure inseparability.
theorem first_frob_step (S : Subfield L) {x : L} (hx : ¬ S.mem x)
    (h : ∃ n, S.mem (frob n x)) :
    ∃ n, ¬ S.mem (frob n x) ∧ S.mem ((frob n x)^3) := by
  obtain ⟨n, hn⟩ := h
  induction n with
  | zero => exact False.elim (hx hn)
  | succ n ih =>
    by_cases hm : S.mem (frob n x)
    · exact ih hm
    · exact ⟨n, hm, hn⟩

-- If beta^3 belongs to the subfield but beta does not, the three
-- monomials 1,beta,beta^2 are linearly independent over it.
-- This avoids relying on a formalization of minimal polynomials.
theorem cubic_independence (S : Subfield L) (h3 : (3 : L)=0)
    (b a0 a1 a2 : L) (hb : ¬ S.mem b) (hb3 : S.mem (b^3))
    (h0 : S.mem a0) (h1 : S.mem a1) (h2 : S.mem a2)
    (he : a0 + b*a1 + b^2*a2 = 0) : a0=0 ∧ a1=0 ∧ a2=0 := by
  by_cases h2z : a2=0
  · have he' : a0 + b*a1 = 0 := by grind
    by_cases h1z : a1=0
    · exact ⟨by grind, h1z, h2z⟩
    · have hdiv : b = (-a0)/a1 := by
        rw [Field.div_eq_mul_inv]
        have hi := Field.mul_inv_cancel h1z
        grind
      exact False.elim (hb (hdiv ▸ S.div_mem (S.neg_mem h0) h1))
  · let u := (-a1)/a2
    let v := (-a0)/a2
    have hu : S.mem u := S.div_mem (S.neg_mem h1) h2
    have hv : S.mem v := S.div_mem (S.neg_mem h0) h2
    have hq : b^2 = u*b+v := by
      dsimp [u,v]
      simp only [Field.div_eq_mul_inv]
      have hi := Field.mul_inv_cancel h2z
      grind
    have hc : b^3 = (u*u+v)*b+u*v := by
      calc
        b^3 = b^2*b := by grind
        _ = (u*b+v)*b := by rw [hq]
        _ = u*(b^2)+v*b := by grind
        _ = (u*u+v)*b+u*v := by rw [hq]; grind
    have hs : S.mem (u*u+v) := S.add_mem (S.mul_mem hu hu) hv
    by_cases hz : u*u+v=0
    · have hsq : (b+u)^2=0 := by grind
      have hbneg : b = -u := by
        have h := Field.of_pow_eq_zero _ _ hsq
        grind
      exact False.elim (hb (hbneg ▸ S.neg_mem hu))
    · have hdiv : b = (b^3-u*v)/(u*u+v) := by
        rw [Field.div_eq_mul_inv]
        have hi := Field.mul_inv_cancel hz
        grind
      have hm := S.div_mem (S.sub_mem hb3 (S.mul_mem hu hv)) hs
      exact False.elim (hb (hdiv ▸ hm))

-- Ascending coefficient lists. Trailing zeroes are harmless.
def eval (f : List L) (x : L) : L :=
  match f with
  | [] => 0
  | a :: as => a + x * eval as x

-- Exact diagonal operator on coefficients: the multipliers cycle a,b,c.
def scaleCycle (a b c : L) : List L → List L
  | [] => []
  | x :: xs => (a*x) :: scaleCycle b c a xs

def gamma (a b c : L) : Nat → L
  | 0 => a
  | n+1 => gamma b c a n

def coeff (f : List L) (n : Nat) : L :=
  match f,n with
  | [],_ => 0
  | a::_,0 => a
  | _::as,n+1 => coeff as n

omit [Field L] in
theorem gamma_period (a b c : L) (n : Nat) :
    gamma a b c (n+3) = gamma a b c n := by
  rfl

theorem scale_coeff (a b c : L) (f : List L) (n : Nat) :
    coeff (scaleCycle a b c f) n = gamma a b c n * coeff f n := by
  induction f generalizing a b c n with
  | nil => simp only [scaleCycle, coeff]; grind
  | cons x xs ih =>
    cases n with
    | zero => rfl
    | succ n => exact ih b c a n

theorem scale_comp (a b c d e g : L) (f : List L) :
    scaleCycle a b c (scaleCycle d e g f) =
    scaleCycle (a*d) (b*e) (c*g) f := by
  induction f generalizing a b c d e g with
  | nil => rfl
  | cons x xs ih =>
    simp only [scaleCycle, ih]
    congr 1
    grind

theorem scale_one (f : List L) : scaleCycle 1 1 1 f = f := by
  induction f with
  | nil => rfl
  | cons a as ih => simp [scaleCycle, ih, Semiring.one_mul]

-- f(z) = A(z^3) + z B(z^3) + z^2 C(z^3).
def components (f : List L) (x : L) : L × L × L :=
  match f with
  | [] => (0,0,0)
  | a::as => let (A,B,C) := components as x; (a + x*C, A, B)

theorem eval_components (f : List L) (x : L) :
    eval f x = (components f (x^3)).1 + x*(components f (x^3)).2.1 +
                    x^2*(components f (x^3)).2.2 := by
  induction f with
  | nil => simp only [eval, components]; grind
  | cons a as ih =>
    simp only [eval, components]
    cases he : components as (x^3) with
    | mk A BC =>
      cases BC with
      | mk B C =>
        simp only [he] at ih
        simp only [ih]
        grind

theorem scale_components (f : List L) (a b c x : L) :
    components (scaleCycle a b c f) x =
      (a*(components f x).1,b*(components f x).2.1,c*(components f x).2.2) := by
  induction f generalizing a b c with
  | nil => simp only [components, scaleCycle]; congr <;> grind
  | cons y ys ih =>
    simp only [components, scaleCycle, ih]
    cases he : components ys x with
    | mk A BC =>
      cases BC with
      | mk B C =>
        congr <;> grind

theorem components_mem (S : Subfield L) (f : List L) (x : L)
    (hf : ∀ y, y ∈ f → S.mem y) (hx : S.mem x) :
    S.mem (components f x).1 ∧ S.mem (components f x).2.1 ∧
      S.mem (components f x).2.2 := by
  induction f with
  | nil => exact ⟨S.zero_mem,S.zero_mem,S.zero_mem⟩
  | cons a as ih =>
    have ha := hf a (by simp)
    obtain ⟨hA,hB,hC⟩ := ih (fun y hy => hf y (by simp [hy]))
    simp only [components]
    cases he : components as x with
    | mk A BC =>
      cases BC with
      | mk B C =>
        rw [he] at hA hB hC
        exact ⟨S.add_mem ha (S.mul_mem hx hC),hA,hB⟩

theorem frob_eval (h3 : (3 : L)=0) (n : Nat) (f : List L) (x : L) :
    frob n (eval f x) = eval (f.map (frob n)) (frob n x) := by
  induction f with
  | nil => simp [eval, frob_zero]
  | cons a as ih =>
    simp only [eval, List.map_cons, frob_add h3, frob_mul, ih]

theorem frob_scale (n : Nat) (f : List L) (a b c : L) :
    (scaleCycle a b c f).map (frob n) =
    scaleCycle (frob n a) (frob n b) (frob n c) (f.map (frob n)) := by
  induction f generalizing a b c with
  | nil => rfl
  | cons y ys ih => simp only [scaleCycle, List.map_cons, frob_mul, ih]

theorem eval_cycle_at_first_step (S : Subfield L) (h3 : (3 : L)=0)
    (f : List L) (x a b c : L) (hf : ∀ y, y ∈ f → S.mem y)
    (hx : ¬ S.mem x) (hx3 : S.mem (x^3))
    (ha : S.mem a) (hb : S.mem b) (hc : S.mem c)
    (hane : a≠0) (hbne : b≠0) (hcne : c≠0) :
    eval (scaleCycle a b c f) x = 0 ↔ eval f x = 0 := by
  let A := (components f (x^3)).1
  let B := (components f (x^3)).2.1
  let C := (components f (x^3)).2.2
  obtain ⟨hA,hB,hC⟩ := components_mem S f (x^3) hf hx3
  have he : eval f x = A + x*B + x^2*C := eval_components f x
  have hs : eval (scaleCycle a b c f) x = a*A+x*(b*B)+x^2*(c*C) := by
    rw [eval_components, scale_components]
  constructor
  · intro h
    have h' : a*A+x*(b*B)+x^2*(c*C)=0 := hs.symm.trans h
    obtain ⟨ha',hb',hc'⟩ := cubic_independence S h3 x (a*A) (b*B) (c*C)
      hx hx3 (S.mul_mem ha hA) (S.mul_mem hb hB) (S.mul_mem hc hC) h'
    have hAz := (Field.of_mul_eq_zero ha').resolve_left hane
    have hBz := (Field.of_mul_eq_zero hb').resolve_left hbne
    have hCz := (Field.of_mul_eq_zero hc').resolve_left hcne
    rw [he, hAz, hBz, hCz]
    grind
  · intro h
    obtain ⟨hAz,hBz,hCz⟩ := cubic_independence S h3 x A B C
      hx hx3 hA hB hC (he.symm.trans h)
    rw [hs, hAz, hBz, hCz]
    grind

-- Main unconditional-in-degree statement: no root outside the subfield
-- is gained or lost, for arbitrary characteristic-three purely inseparable
-- extension L/S, and arbitrary nonzero cycle multipliers in S.
theorem outside_root_iff (S : Subfield L) (h3 : (3 : L)=0)
    (hpure : ∀ x : L, ∃ n, S.mem (frob n x))
    (f : List L) (x a b c : L) (hf : ∀ y, y ∈ f → S.mem y)
    (hx : ¬ S.mem x) (ha : S.mem a) (hb : S.mem b) (hc : S.mem c)
    (hane : a≠0) (hbne : b≠0) (hcne : c≠0) :
    eval (scaleCycle a b c f) x = 0 ↔ eval f x = 0 := by
  obtain ⟨n, hn, hn3⟩ := first_frob_step S hx (hpure x)
  have hf' : ∀ y, y ∈ f.map (frob n) → S.mem y := by
    intro y hy
    obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hy
    exact frob_mem S n (hf z hz)
  have h := eval_cycle_at_first_step S h3 (f.map (frob n)) (frob n x)
    (frob n a) (frob n b) (frob n c) hf' hn hn3
    (frob_mem S n ha) (frob_mem S n hb) (frob_mem S n hc)
    (fun h => hane ((frob_eq_zero n a).mp h))
    (fun h => hbne ((frob_eq_zero n b).mp h))
    (fun h => hcne ((frob_eq_zero n c).mp h))
  rw [← frob_scale, ← frob_eval h3, ← frob_eval h3] at h
  exact (frob_eq_zero n _).symm.trans (h.trans (frob_eq_zero n _))

-- Over an algebraically closed ambient field, this is precisely the split
-- condition for a nonzero polynomial with coefficients in the subfield.
def allRootsIn (S : Subfield L) (f : List L) : Prop :=
  ∀ x : L, eval f x = 0 → S.mem x

theorem allRoots_cycle_iff (S : Subfield L) (h3 : (3 : L)=0)
    (hpure : ∀ x : L, ∃ n, S.mem (frob n x))
    (f : List L) (a b c : L) (hf : ∀ y, y ∈ f → S.mem y)
    (ha : S.mem a) (hb : S.mem b) (hc : S.mem c)
    (hane : a≠0) (hbne : b≠0) (hcne : c≠0) :
    allRootsIn S (scaleCycle a b c f) ↔ allRootsIn S f := by
  constructor <;> intro H x hx <;> apply Classical.byContradiction <;> intro hn
  · exact hn (H x ((outside_root_iff S h3 hpure f x a b c hf hn ha hb hc hane hbne hcne).mpr hx))
  · exact hn (H x ((outside_root_iff S h3 hpure f x a b c hf hn ha hb hc hane hbne hcne).mp hx))

-- The literal normalized nontrivial witness in characteristic three.
def witness (L : Type u) [Field L] (n : Nat) : L := gamma 1 1 (-1) n

theorem witness_normalized (h3 : (3 : L)=0) :
    witness L 0 = 1 ∧ witness L 1 = 1 ∧ witness L 2 ≠ 1 := by
  change (1:L)=1 ∧ (1:L)=1 ∧ (-1:L)≠1
  refine ⟨rfl,rfl,?_⟩
  intro he
  have h2 : (2 : L) = 0 := by
    calc
      (2:L) = 1+1 := Semiring.ofNat_succ 1
      _ = (-1)+1 := congrArg (fun z : L => z+1) he.symm
      _ = 0 := AddCommGroup.neg_add_cancel 1
  have he3 : (3:L) = 2+1 := Semiring.ofNat_succ 2
  rw [h2, AddCommMonoid.zero_add] at he3
  exact Field.zero_ne_one (h3.symm.trans he3)

theorem witness_involution (f : List L) :
    scaleCycle 1 1 (-1) (scaleCycle 1 1 (-1) f) = f := by
  rw [scale_comp]
  have h : (-1:L)*(-1)=1 := by grind
  simpa [h, Semiring.one_mul] using (scale_one f)

theorem witness_preserves (S : Subfield L) (h3 : (3 : L)=0)
    (hpure : ∀ x : L, ∃ n, S.mem (frob n x))
    (f : List L) (hf : ∀ y, y ∈ f → S.mem y) :
    allRootsIn S (scaleCycle 1 1 (-1) f) ↔ allRootsIn S f := by
  have h1 : (1:L)≠0 := Ne.symm Field.zero_ne_one
  have hm : (-1:L)≠0 := by grind
  exact allRoots_cycle_iff S h3 hpure f 1 1 (-1) hf S.one_mem S.one_mem
    (S.neg_mem S.one_mem) h1 h1 hm

-- Link the cycling implementation to the literal diagonal operator.
def diagonal (g : Nat → L) : List L → List L
  | [] => []
  | x::xs => (g 0*x)::diagonal (fun k => g (k+1)) xs

theorem diagonal_cycle (a b c : L) (f : List L) :
    diagonal (gamma a b c) f = scaleCycle a b c f := by
  induction f generalizing a b c with
  | nil => rfl
  | cons x xs ih =>
    change (a*x)::diagonal (gamma b c a) xs = (a*x)::scaleCycle b c a xs
    rw [ih]

theorem gamma_mem (S : Subfield L) (a b c : L)
    (ha : S.mem a) (hb : S.mem b) (hc : S.mem c) (n : Nat) :
    S.mem (gamma a b c n) := by
  induction n generalizing a b c with
  | zero => exact ha
  | succ n ih => exact ih b c a hb hc ha

theorem gamma_sq_one (a b c : L) (ha : a*a=1) (hb : b*b=1) (hc : c*c=1)
    (n : Nat) : gamma a b c n * gamma a b c n = 1 := by
  induction n generalizing a b c with
  | zero => exact ha
  | succ n ih => exact ih b c a hb hc ha

theorem cycle_mem (S : Subfield L) (f : List L) (a b c : L)
    (hf : ∀ x, x ∈ f → S.mem x) (ha : S.mem a) (hb : S.mem b) (hc : S.mem c) :
    ∀ x, x ∈ scaleCycle a b c f → S.mem x := by
  induction f generalizing a b c with
  | nil => intro x hx; cases hx
  | cons y ys ih =>
    intro x hx
    rcases List.mem_cons.mp hx with he|hm
    · rw [he]
      exact S.mul_mem ha (hf y (by simp))
    · exact ih b c a (fun z hz => hf z (by simp [hz])) hb hc ha x hm

def zeroPoly (f : List L) : Prop := ∀ x, x ∈ f → x=0

def splitsOrZero (S : Subfield L) (f : List L) : Prop :=
  zeroPoly f ∨ allRootsIn S f

theorem cycle_zero_iff (a b c : L) (ha : a≠0) (hb : b≠0) (hc : c≠0)
    (f : List L) : zeroPoly (scaleCycle a b c f) ↔ zeroPoly f := by
  induction f generalizing a b c with
  | nil => rfl
  | cons x xs ih =>
    have he (y : L) (ys : List L) : zeroPoly (y::ys) ↔ y=0 ∧ zeroPoly ys := by
      constructor
      · intro H
        exact ⟨H y (by simp), fun z hz => H z (by simp [hz])⟩
      · intro H z hz
        rcases List.mem_cons.mp hz with rfl|hm
        · exact H.1
        · exact H.2 z hm
    simp only [scaleCycle, he, ih b c a hb hc ha]
    constructor
    · intro H
      exact ⟨(Field.of_mul_eq_zero H.1).resolve_left ha,H.2⟩
    · intro H
      exact ⟨by rw [H.1, Semiring.mul_zero],H.2⟩

-- A proper purely inseparable extension in characteristic three gives
-- a cube equation in the subfield which has no solution in the subfield.
theorem missing_cube (S : Subfield L) (h3 : (3:L)=0)
    (hpure : ∀ x : L, ∃ n, S.mem (frob n x))
    (hproper : ∃ x : L, ¬ S.mem x) :
    ∃ a : L, S.mem a ∧ ∀ y : L, S.mem y → y^3 ≠ a := by
  obtain ⟨x,hx⟩ := hproper
  obtain ⟨n,hn,hn3⟩ := first_frob_step S hx (hpure x)
  let b := frob n x
  refine ⟨b^3,hn3,?_⟩
  intro y hy he
  have h : (y-b)^3=0 := by grind
  have hz := Field.of_pow_eq_zero _ _ h
  have hyb : y=b := by grind
  have hyb' : y = frob n x := hyb
  exact hn (hyb' ▸ hy)

-- Both the multiplier and its inverse are admissible, since the
-- multiplier is its own coefficientwise inverse. This predicate includes
-- normalized samples, sample membership, invertibility, preservation in
-- every degree and preservation of the actual coefficient field.
def normalizedUnit (S : Subfield L) (g : Nat → L) : Prop :=
  g 0=1 ∧ g 1=1 ∧ (∃ n, g n ≠ 1) ∧
  (∀ n, S.mem (g n) ∧ g n*g n=1) ∧
  ∀ f : List L, (∀ x, x ∈ f → S.mem x) →
    (∀ x, x ∈ diagonal g f → S.mem x) ∧
    (splitsOrZero S (diagonal g f) ↔ splitsOrZero S f) ∧
    diagonal g (diagonal g f)=f

theorem characteristic_three_candidate (S : Subfield L) (h3 : (3:L)=0)
    (hpure : ∀ x : L, ∃ n, S.mem (frob n x))
    (hproper : ∃ x : L, ¬ S.mem x) :
    (∃ a : L, S.mem a ∧ ∀ y : L, S.mem y → y^3 ≠ a) ∧
    ∃ g : Nat → L, normalizedUnit S g := by
  refine ⟨missing_cube S h3 hpure hproper, witness L,?_⟩
  obtain ⟨h0,h1,h2⟩ := witness_normalized h3
  refine ⟨h0,h1,⟨2,h2⟩,?_,?_⟩
  · intro n
    exact ⟨gamma_mem S 1 1 (-1) S.one_mem S.one_mem (S.neg_mem S.one_mem) n,
      gamma_sq_one 1 1 (-1) (by grind) (by grind) (by grind) n⟩
  · intro f hf
    change (∀ x, x ∈ diagonal (gamma 1 1 (-1)) f → S.mem x) ∧
      (splitsOrZero S (diagonal (gamma 1 1 (-1)) f) ↔ splitsOrZero S f) ∧
      diagonal (gamma 1 1 (-1)) (diagonal (gamma 1 1 (-1)) f)=f
    simp only [diagonal_cycle]
    refine ⟨cycle_mem S f 1 1 (-1) hf S.one_mem S.one_mem (S.neg_mem S.one_mem),?_,witness_involution f⟩
    have hne : (1:L) ≠ 0 := Ne.symm Field.zero_ne_one
    have hm : (-1:L) ≠ 0 := by grind
    unfold splitsOrZero
    rw [cycle_zero_iff 1 1 (-1) hne hne hm, witness_preserves S h3 hpure f hf]

#print axioms cubic_independence
#print axioms scale_coeff
#print axioms eval_components
#print axioms scale_components
#print axioms outside_root_iff
#print axioms allRoots_cycle_iff
#print axioms witness_normalized
#print axioms witness_involution
#print axioms witness_preserves
#print axioms diagonal_cycle
#print axioms missing_cube
#print axioms characteristic_three_candidate
end Agent107
