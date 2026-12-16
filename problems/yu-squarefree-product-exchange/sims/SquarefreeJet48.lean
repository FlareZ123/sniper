import Std

/-! A characteristic-independent squarefree translation jet lemma.
    No mathlib dependency. All ring/field parameters are Lean.Grind classes. -/
namespace SquarefreeJet48
set_option linter.unusedSimpArgs false
open Lean.Grind

inductive V (α : Type u) : Nat → Type u where
  | nil : V α 0
  | cons {n : Nat} : α → V α n → V α (n+1)

def weight : {n : Nat} → V Bool n → Nat
  | _, .nil => 0
  | _, .cons b t => (if b then 1 else 0) + weight t

def submask : {n : Nat} → V Bool n → V Bool n → Prop
  | _, .nil, .nil => True
  | _, .cons b t, .cons d u => (b = true → d = true) ∧ submask t u

theorem submask_refl (m : V Bool n) : submask m m := by
  induction m with
  | nil => trivial
  | cons b t ih => exact ⟨id, ih⟩

theorem weight_mono (a b : V Bool n) (h : submask a b) : weight a ≤ weight b := by
  induction a with
  | nil => cases b; exact Nat.le_refl 0
  | cons x a ih =>
    cases b with
    | cons y b =>
      obtain ⟨hxy, hab⟩ := h
      have ht := ih b hab
      cases x <;> cases y <;> simp [weight] at * <;> omega

theorem weight_eq_of_submask (a b : V Bool n) (h : submask a b)
    (he : weight a = weight b) : a = b := by
  induction a with
  | nil => cases b; rfl
  | cons x a ih =>
    cases b with
    | cons y b =>
      obtain ⟨hxy, hab⟩ := h
      have ht := weight_mono a b hab
      have hxy' : x = y := by
        cases x <;> cases y <;> simp [weight] at * <;> omega
      subst y
      have he' : weight a = weight b := by
        simp [weight] at he
        omega
      rw [ih b hab he']

def jet {K : Type u} [CommRing K] : {n : Nat} →
    (V Bool n → K) → V K n → V Bool n → K
  | _, c, .nil, .nil => c .nil
  | _, c, .cons _a as, .cons true t => jet (fun m => c (.cons false m)) as t
  | _, c, .cons a as, .cons false t =>
      jet (fun m => a * c (.cons false m) + c (.cons true m)) as t

/-- Outside M, the constant term of each affine factor is nonzero.
    No nonzero assumption is needed on positions belonging to M. -/
def outsideNonzero {K : Type u} [CommRing K] : {n : Nat} → V K n → V Bool n → Prop
  | _, .nil, .nil => True
  | _, .cons a as, .cons b m => (b = false → a ≠ 0) ∧ outsideNonzero as m

/-- The jet map is linear over the coefficient field. -/
theorem jet_linear {K : Type u} [CommRing K] (a : V K n) (t : V Bool n)
    (c d : V Bool n → K) (s : K) :
    jet (fun m => s * c m + d m) a t = s * jet c a t + jet d a t := by
  induction a with
  | nil => cases t; rfl
  | cons a as ih =>
    cases t with
    | cons b t =>
      cases b with
      | true => exact ih t (fun m => c (.cons false m)) (fun m => d (.cons false m))
      | false =>
        simp only [jet]
        have h : (fun m => a * (s * c (.cons false m) + d (.cons false m)) +
                    (s * c (.cons true m) + d (.cons true m))) =
                 (fun m => s * (a * c (.cons false m) + c (.cons true m)) +
                    (a * d (.cons false m) + d (.cons true m))) := by
          funext m; grind
        rw [h]
        exact ih t _ _

/-- Complement-monomial interpolation: a nonzero maximal-support coefficient is
    detected by a jet with support contained in that monomial. -/
theorem maximal_support_jet {K : Type u} [Field K] (a : V K n) (m : V Bool n)
    (c : V Bool n → K) (hm : c m ≠ 0)
    (hmax : ∀ A, submask m A → A ≠ m → c A = 0)
    (ha : outsideNonzero a m) : ∃ t, submask t m ∧ jet c a t ≠ 0 := by
  induction a with
  | nil =>
    cases m
    exact ⟨.nil, trivial, hm⟩
  | cons a as ih =>
    cases m with
    | cons b m =>
      obtain ⟨ha0, has⟩ := ha
      cases b with
      | false =>
        let d : V Bool _ → K := fun t => a * c (.cons false t) + c (.cons true t)
        have h1 : c (.cons true m) = 0 := hmax _ ⟨by simp, submask_refl m⟩ (by intro h; cases h)
        have hd : d m ≠ 0 := by
          intro h
          dsimp [d] at h
          rw [h1, Semiring.add_zero] at h
          rcases Field.of_mul_eq_zero h with h | h
          · exact (ha0 rfl) h
          · exact hm h
        have hdmax : ∀ A, submask m A → A ≠ m → d A = 0 := by
          intro A hA hne
          have h0 := hmax (.cons false A) ⟨id, hA⟩ (by intro e; cases e; exact hne rfl)
          have h1 := hmax (.cons true A) ⟨by simp, hA⟩ (by intro e; cases e)
          simp only [d, h0, h1, Semiring.mul_zero, Semiring.add_zero]
        obtain ⟨t, htm, ht⟩ := ih m d hd hdmax has
        exact ⟨.cons false t, ⟨id, htm⟩, ht⟩
      | true =>
        let c0 : V Bool _ → K := fun t => c (.cons false t)
        let c1 : V Bool _ → K := fun t => c (.cons true t)
        have h1max : ∀ A, submask m A → A ≠ m → c1 A = 0 := by
          intro A hA hn
          exact hmax (.cons true A) ⟨id, hA⟩ (by intro e; cases e; exact hn rfl)
        obtain ⟨t, htm, ht⟩ := ih m c1 hm h1max has
        by_cases h0 : jet c0 as t = 0
        · refine ⟨.cons false t, ⟨by simp, htm⟩, ?_⟩
          change jet (fun m => a * c0 m + c1 m) as t ≠ 0
          rw [jet_linear, h0, Semiring.mul_zero]
          simpa only [Semiring.add_comm (0 : K), Semiring.add_zero] using ht
        · exact ⟨.cons true t, ⟨id, htm⟩, h0⟩

/-- Homogeneity gives the maximal-support condition, so a jet of order
    at most the homogeneous degree detects any selected nonzero coefficient. -/
theorem homogeneous_jet {K : Type u} [Field K] (a : V K n) (m : V Bool n)
    (c : V Bool n → K) (hm : c m ≠ 0)
    (hc : ∀ A, weight A ≠ weight m → c A = 0)
    (ha : outsideNonzero a m) : ∃ t, submask t m ∧ weight t ≤ weight m ∧ jet c a t ≠ 0 := by
  have hmax : ∀ A, submask m A → A ≠ m → c A = 0 := by
    intro A hsub hne
    apply hc A
    intro he
    exact hne (weight_eq_of_submask m A hsub he.symm).symm
  obtain ⟨t, htm, ht⟩ := maximal_support_jet a m c hm hmax ha
  exact ⟨t, htm, weight_mono t m htm, ht⟩


abbrev Mask (n : Nat) := V Bool n
abbrev Exp (n : Nat) := V Nat n

def bit (b : Bool) : Nat := if b then 1 else 0

def toExp : {n : Nat} → Mask n → Exp n
  | _, .nil => .nil
  | _, .cons b t => .cons (bit b) (toExp t)

def expDegree : {n : Nat} → Exp n → Nat
  | _, .nil => 0
  | _, .cons a t => a + expDegree t

def intersect : {n : Nat} → Mask n → Mask n → Mask n
  | _, .nil, .nil => .nil
  | _, .cons b t, .cons d u => .cons (b && d) (intersect t u)

/-- A coefficient of F(x) P(x+y), computed in the squarefree x algebra.
    `c A E` represents F_A P_E. The input is allowed to be any coefficient
    array; the recurrence makes the polynomial interpretation transparent.
    If x_i occurs, either it comes from F or from the translation of P;
    in the latter case its binomial coefficient is y_i+1. -/
def transCoeff {K : Type u} [CommRing K] : {n : Nat} →
    (Mask n → Exp n → K) → Mask n → Exp n → K
  | _, c, .nil, .nil => c .nil .nil
  | _, c, .cons false b, .cons y e =>
      transCoeff (fun a d => c (.cons false a) (.cons y d)) b e
  | _, c, .cons true b, .cons y e =>
      transCoeff (fun a d => (OfNat.ofNat (α := K) (y+1)) *
        c (.cons false a) (.cons (y+1) d) + c (.cons true a) (.cons y d)) b e

/-- Fix total multidegree m+k, with each entry in {0,1,2}, and extract
    c(A,m+k-A), zero if A is not contained in the support of m+k. -/
def fixDegree {K : Type u} [CommRing K] : {n : Nat} →
    (Mask n → Exp n → K) → Mask n → Mask n → Mask n → K
  | _, c, .nil, .nil, .nil => c .nil .nil
  | _, c, .cons m ms, .cons k ks, .cons a as =>
      if a && !(m || k) then 0 else
      fixDegree (fun A E => c (.cons a A) (.cons (bit m + bit k - bit a) E)) ms ks as

def xMask : {n : Nat} → Mask n → Mask n → Mask n → Mask n
  | _, .nil, .nil, .nil => .nil
  | _, .cons m ms, .cons k ks, .cons t ts => .cons ((m || k) && !t) (xMask ms ks ts)

def yExp : {n : Nat} → Mask n → Mask n → Mask n → Exp n
  | _, .nil, .nil, .nil => .nil
  | _, .cons m ms, .cons k ks, .cons t ts => .cons (bit (m && k) + bit t) (yExp ms ks ts)

def shifts {K : Type u} [CommRing K] : {n : Nat} → Mask n → Mask n → V K n
  | _, .nil, .nil => .nil
  | _, .cons m ms, .cons k ks => .cons (if m && k then 2 else 1) (shifts ms ks)

theorem fix_linear {K : Type u} [CommRing K] (m k A : Mask n)
    (c d : Mask n → Exp n → K) (s : K) :
    fixDegree (fun a e => s * c a e + d a e) m k A =
    s * fixDegree c m k A + fixDegree d m k A := by
  induction m with
  | nil => cases k; cases A; rfl
  | cons m ms ih =>
    cases k with
    | cons k ks =>
      cases A with
      | cons a as =>
        cases m <;> cases k <;> cases a <;> simp only [fixDegree, Bool.and, Bool.or, Bool.not, ↓reduceIte]
        all_goals first | exact ih ks as _ _ | grind

theorem fix_linear_fun {K : Type u} [CommRing K] (m k : Mask n)
    (c d : Mask n → Exp n → K) (s : K) :
    fixDegree (fun a e => s * c a e + d a e) m k =
      fun A => s * fixDegree c m k A + fixDegree d m k A :=
  funext (fun A => fix_linear m k A c d s)

theorem fix_add_fun {K : Type u} [CommRing K] (m k : Mask n)
    (c d : Mask n → Exp n → K) :
    fixDegree (fun a e => c a e + d a e) m k =
      fun A => fixDegree c m k A + fixDegree d m k A := by
  simpa only [Semiring.one_mul] using fix_linear_fun m k c d (1 : K)

theorem jet_add {K : Type u} [CommRing K] (a : V K n) (t : Mask n)
    (c d : Mask n → K) : jet (fun m => c m + d m) a t = jet c a t + jet d a t := by
  simpa only [Semiring.one_mul] using jet_linear a t c d (1 : K)

theorem jet_zero {K : Type u} [CommRing K] (a : V K n) (t : Mask n) :
    jet (fun _ => (0 : K)) a t = 0 := by
  induction a with
  | nil => cases t; rfl
  | cons a as ih =>
    cases t with
    | cons b t =>
      cases b <;> simp only [jet, Semiring.mul_zero, Semiring.add_zero] <;> exact ih t

theorem fix_zero {K : Type u} [CommRing K] (m k A : Mask n)
    (c : Mask n → Exp n → K) (h : ∀ E, c A E = 0) :
    fixDegree c m k A = 0 := by
  induction m with
  | nil => cases k; cases A; exact h .nil
  | cons m ms ih =>
    cases k with
    | cons k ks =>
      cases A with
      | cons a as =>
        cases m <;> cases k <;> cases a <;> simp only [fixDegree, Bool.and, Bool.or, Bool.not, ↓reduceIte]
        all_goals apply ih ks as
        all_goals intro E; exact h _

theorem fix_at_witness {K : Type u} [CommRing K] (m k : Mask n)
    (c : Mask n → Exp n → K) :
    fixDegree c m k m = c m (toExp k) := by
  induction m with
  | nil => cases k; rfl
  | cons m ms ih =>
    cases k with
    | cons k ks =>
      cases m <;> cases k <;> simp only [fixDegree, bit, toExp, Bool.and, Bool.or, Bool.not, ↓reduceIte, Nat.reduceAdd, Nat.reduceSub] <;> exact ih ks _

theorem shifts_outside {K : Type u} [Field K] (m k : Mask n) :
    outsideNonzero (shifts (K := K) m k) m := by
  induction m with
  | nil => cases k; trivial
  | cons m ms ih =>
    cases k with
    | cons k ks =>
      refine ⟨?_, ih ks⟩
      intro h; subst m
      exact Ne.symm Field.zero_ne_one

theorem y_degree (m k t : Mask n) :
    expDegree (yExp m k t) = weight (intersect m k) + weight t := by
  induction m with
  | nil => cases k; cases t; rfl
  | cons m ms ih =>
    cases k with
    | cons k ks =>
      cases t with
      | cons t ts =>
        simp only [yExp, expDegree, intersect, weight, bit, ih ks ts]
        omega

theorem x_y_degree (m k t : Mask n) (h : submask t m) :
    weight (xMask m k t) + expDegree (yExp m k t) = weight m + weight k := by
  induction m with
  | nil => cases k; cases t; rfl
  | cons m ms ih =>
    cases k with
    | cons k ks =>
      cases t with
      | cons t ts =>
        obtain ⟨hm, ht⟩ := h
        have hi := ih ks ts ht
        cases m <;> cases k <;> cases t <;>
          simp [xMask, yExp, weight, expDegree, bit] at * <;> omega

/-- Exact translation coefficient identity.  The mask t records the optional
    additional y in each position, on top of the compulsory overlap. -/
theorem trans_eq_jet {K : Type u} [CommRing K] (m k t : Mask n)
    (c : Mask n → Exp n → K) (h : submask t m) :
    transCoeff c (xMask m k t) (yExp m k t) =
    jet (fixDegree c m k) (shifts m k) t := by
  induction m with
  | nil => cases k; cases t; rfl
  | cons m ms ih =>
    cases k with
    | cons k ks =>
      cases t with
      | cons t ts =>
        obtain ⟨hm, ht⟩ := h
        cases m <;> cases k <;> cases t <;> simp [xMask, yExp, bit, shifts, transCoeff, jet, fixDegree] at *
        all_goals try exact ih ks ts _ ht
        all_goals try rw [ih ks ts _ ht]
        all_goals try rw [jet_linear]
        all_goals try simp [Semiring.one_mul, Semiring.add_zero, Semiring.mul_zero, jet_zero]
        all_goals first | rw [fix_linear_fun, jet_linear] | rw [fix_add_fun, jet_add]

/-- Full coefficient statement, valid over every field including characteristic
    two.  F is a nonzero homogeneous squarefree coefficient array; P may have
    arbitrary nonsquarefree coefficients.  For any nonzero squarefree coefficient
    of P, a translation coefficient is nonzero with y-degree bounded by
    |M|+|M∩K| and total x+y degree |M|+|K|. -/
theorem translation_witness {K : Type u} [Field K] (m k : Mask n)
    (F : Mask n → K) (P : Exp n → K) (hF : F m ≠ 0)
    (hP : P (toExp k) ≠ 0)
    (hhom : ∀ A, weight A ≠ weight m → F A = 0) :
    ∃ B C, transCoeff (fun A E => F A * P E) B C ≠ 0 ∧
      expDegree C ≤ weight m + weight (intersect m k) ∧
      weight B + expDegree C = weight m + weight k := by
  let c : Mask n → Exp n → K := fun A E => F A * P E
  have hw : fixDegree c m k m ≠ 0 := by
    rw [fix_at_witness]
    intro h
    rcases Field.of_mul_eq_zero h with h | h
    · exact hF h
    · exact hP h
  have hc : ∀ A, weight A ≠ weight m → fixDegree c m k A = 0 := by
    intro A hA
    apply fix_zero
    intro E
    simp [c, hhom A hA, Semiring.zero_mul]
  obtain ⟨t, htm, htdeg, ht⟩ := homogeneous_jet (shifts m k) m (fixDegree c m k) hw hc (shifts_outside m k)
  refine ⟨xMask m k t, yExp m k t, ?_, ?_, x_y_degree m k t htm⟩
  · rwa [trans_eq_jet m k t c htm]
  · rw [y_degree]; omega

#print axioms weight_eq_of_submask
#print axioms maximal_support_jet
#print axioms homogeneous_jet
#print axioms trans_eq_jet
#print axioms translation_witness
end SquarefreeJet48
