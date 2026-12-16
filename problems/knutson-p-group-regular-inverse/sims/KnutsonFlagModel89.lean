import KnutsonFlag89

/-! Abstract cyclic-Clifford flag model for the complete regular-inverse proof.

Coefficients are functions on ambient G-orbits of irreducibles (so invariance
is built in). The fields of Step are exactly the local Clifford facts, tensor
induction identities, and regular-character identities justified analytically
in the manuscript. The proof below derives global correctness and integrality
from these local laws; it does not posit a regular inverse at any layer.
-/
set_option linter.unusedSimpArgs false
namespace KnutsonFlagModel89
open KnutsonFlag89

structure Stage where
  X : Type
  orbit : X → Nat
  targetOrbit : Nat
  targetDegree : Nat
  regular : X → Rat
  product : (X → Rat) → X → Rat

def scale {X : Type} (q : Rat) (c : X → Rat) : X → Rat := fun x => q * c x

def root : Stage where
  X := Unit
  orbit := fun _ => 0
  targetOrbit := 0
  targetDegree := 0
  regular := fun _ => 1
  product := id

structure Step (p : Nat) (lo hi : Stage) where
  target : Shape
  tested : hi.X → Shape
  prev : hi.X → lo.X
  selected : hi.X → Bool
  targetOrbitBalance : hi.targetOrbit + indBit target = lo.targetOrbit + fullBit target
  targetDegreeBalance : hi.targetDegree = lo.targetDegree + indBit target
  testOrbitBalance : ∀ x, hi.orbit x + indBit (tested x) = lo.orbit (prev x) + fullBit (tested x)
  ind : (lo.X → Rat) → hi.X → Rat
  res : (hi.X → Rat) → lo.X → Rat
  lift : (lo.X → Rat) → hi.X → Rat
  indCoeff : ∀ c x, ind c x = if tested x = .induced then c (prev x) * (p : Rat) else c (prev x)
  liftCoeff : ∀ c x, lift c x = if selected x then (if tested x = .full then c (prev x) / (p : Rat) else c (prev x)) else 0
  resLift : ∀ c, res (lift c) = c
  indScale : ∀ q c, ind (scale q c) = scale q (ind c)
  indRegular : ind lo.regular = hi.regular
  productA : target = .single → ∀ c, hi.product (ind c) = ind (lo.product c)
  productB : target = .full → ∀ c, hi.product c = ind (lo.product (res c))
  -- Derived from Ind Res h = p h for the supported invariant product h.
  productC : target = .induced → ∀ c, hi.product c = scale ((p : Rat)⁻¹) (ind (lo.product (res c)))

def Step.transfer {p lo hi} (s : Step p lo hi) (c : lo.X → Rat) : hi.X → Rat :=
  if s.target = .single then s.ind c else s.lift c

inductive Flag (p : Nat) : Stage → Type 1 where
  | start : Flag p root
  | next {lo hi : Stage} : Flag p lo → Step p lo hi → Flag p hi

def Flag.construct {p S} (f : Flag p S) (e : Nat) : S.X → Rat :=
  match f with
  | .start => fun _ => (p : Rat)^e
  | .next f s => s.transfer (f.construct e)

def Flag.trace {p S} (f : Flag p S) (x : S.X) : List Layer :=
  match f with
  | .start => []
  | .next f s => ⟨s.target, s.tested x⟩ :: f.trace (s.prev x)

theorem target_degree {p S} (f : Flag p S) (x : S.X) :
    total (fun l => indBit l.target) (f.trace x) = S.targetDegree := by
  induction f with
  | start => rfl
  | next f s ih =>
    have hb := s.targetDegreeBalance
    simp only [Flag.trace, total, List.map_cons, List.sum_cons]
    have he := ih (s.prev x)
    unfold total at he
    omega

theorem target_orbit {p S} (f : Flag p S) (x : S.X) :
    total (fun l => fullBit l.target) (f.trace x) = S.targetOrbit + total (fun l => indBit l.target) (f.trace x) := by
  induction f with
  | start => rfl
  | next f s ih =>
    have hb := s.targetOrbitBalance
    have he := ih (s.prev x)
    simp only [Flag.trace, total, List.map_cons, List.sum_cons] at *
    omega

theorem tested_orbit {p S} (f : Flag p S) (x : S.X) :
    total (fun l => fullBit l.test) (f.trace x) = S.orbit x + total (fun l => indBit l.test) (f.trace x) := by
  induction f with
  | start => rfl
  | next f s ih =>
    have hb := s.testOrbitBalance x
    have he := ih (s.prev x)
    simp only [Flag.trace, total, List.map_cons, List.sum_cons] at *
    omega

theorem scale_comp {X : Type} (a b : Rat) (c : X → Rat) : scale a (scale b c) = scale (a*b) c := by
  funext x
  simp [scale, Rat.mul_assoc]

theorem scale_one {X : Type} (c : X → Rat) : scale 1 c = c := by
  funext x
  simp [scale, Rat.one_mul]

theorem step_product {p lo hi} (s : Step p lo hi) (c : lo.X → Rat) (q : Rat)
    (h : lo.product c = scale q lo.regular) :
    hi.product (s.transfer c) = scale (if s.target = .induced then (p : Rat)⁻¹*q else q) hi.regular := by
  cases ht : s.target with
  | single =>
    simp only [Step.transfer, ht, ite_eq_left, reduceCtorEq, ite_false]
    rw [s.productA ht, h, s.indScale, s.indRegular]
  | full =>
    simp only [Step.transfer, ht, reduceCtorEq, ite_false]
    rw [s.productB ht, s.resLift, h, s.indScale, s.indRegular]
  | induced =>
    simp only [Step.transfer, ht, reduceCtorEq, ite_false, ite_eq_left]
    rw [s.productC ht, s.resLift, h, s.indScale, s.indRegular, scale_comp]

theorem inverse_power_step (q : Rat) (hq : q ≠ 0) (n : Nat) :
    q⁻¹*q^(n+1) = q^n := by
  rw [Rat.pow_succ, ← Rat.mul_assoc, Rat.mul_comm q⁻¹, Rat.mul_assoc, Rat.inv_mul_cancel _ hq, Rat.mul_one]

theorem construction_product {p S} (f : Flag p S) (hp : (p : Rat) ≠ 0) (e : Nat)
    (he : S.targetDegree ≤ e) : S.product (f.construct e) = scale ((p : Rat)^(e-S.targetDegree)) S.regular := by
  induction f with
  | start =>
    funext x
    change (p : Rat)^e = (p : Rat)^(e-0)*1
    simp [Rat.mul_one]
  | @next lo hi f s ih =>
    have hd := s.targetDegreeBalance
    have hlo : _ := ih (by omega)
    rw [Flag.construct, step_product s _ _ hlo]
    cases ht : s.target with
    | single =>
      simp only [ht, indBit] at hd
      simp [ht, hd]
    | full =>
      simp only [ht, indBit] at hd
      simp [ht, hd]
    | induced =>
      simp only [ht, indBit] at hd
      have hn : e - lo.targetDegree = (e - hi.targetDegree) + 1 := by omega
      simp only [ht, ite_eq_left]
      rw [hn, inverse_power_step _ hp]

-- The coefficient ratio increases its numerator or denominator exponent by
-- one exactly as prescribed by the finite local gain/loss table.
theorem numerator_step (q : Rat) (a b : Nat) :
    (q^a / q^b)*q = q^(a+1) / q^b := by
  rw [Rat.pow_succ, Rat.div_def, Rat.div_def, Rat.mul_assoc, Rat.mul_comm (q^b)⁻¹ q, ← Rat.mul_assoc]

theorem denominator_step (q : Rat) (a b : Nat) :
    (q^a / q^b)/q = q^a / q^(b+1) := by
  rw [Rat.pow_succ, Rat.div_def, Rat.div_def, Rat.div_def, Rat.inv_mul_rev, Rat.mul_assoc, Rat.mul_comm (q^b)⁻¹ q⁻¹]

theorem zero_divide (q : Rat) : (0 : Rat)/q = 0 := by
  rw [Rat.div_def, Rat.zero_mul]

theorem coefficient_path {p S} (f : Flag p S) (e : Nat) (x : S.X) :
    f.construct e x = 0 ∨ f.construct e x = (p : Rat)^(e+total gain (f.trace x)) / (p : Rat)^(total loss (f.trace x)) := by
  induction f with
  | start =>
    right
    change (p : Rat)^e = (p : Rat)^(e+0)/(p : Rat)^0
    simp only [Nat.add_zero, Rat.pow_zero, Rat.div_def]
    rw [show (1 : Rat)⁻¹ = 1 by apply Rat.inv_eq_of_mul_eq_one; simp [Rat.one_mul], Rat.mul_one]
  | next f s ih =>
    have h := ih (s.prev x)
    rw [Flag.construct, Step.transfer]
    simp only [Flag.trace, total, List.map_cons, List.sum_cons]
    unfold total at h
    cases ht : s.target with
    | single =>
      simp only [ht, ite_eq_left, s.indCoeff]
      cases hs : s.tested x with
      | single => simpa [ht, hs, gain, loss] using h
      | full => simpa [ht, hs, gain, loss] using h
      | induced =>
        simp only [hs, ite_eq_left]
        rcases h with hz | hn
        · left; rw [hz, Rat.zero_mul]
        · right
          rw [hn, numerator_step]
          simp [gain, loss]
          congr 2 <;> omega
    | full =>
      simp only [ht, reduceCtorEq, ite_false, s.liftCoeff]
      cases hsel : s.selected x
      · left; simp [hsel]
      · simp only [hsel, ite_true]
        cases hs : s.tested x with
        | single => simpa [ht, hs, gain, loss] using h
        | induced => simpa [ht, hs, gain, loss] using h
        | full =>
          simp only [hs, ite_eq_left]
          rcases h with hz | hn
          · left; rw [hz, zero_divide]
          · right
            rw [hn, denominator_step]
            simp [gain, loss]
            congr 2 <;> omega
    | induced =>
      simp only [ht, reduceCtorEq, ite_false, s.liftCoeff]
      cases hsel : s.selected x
      · left; simp [hsel]
      · simp only [hsel, ite_true]
        cases hs : s.tested x with
        | single => simpa [ht, hs, gain, loss] using h
        | induced => simpa [ht, hs, gain, loss] using h
        | full =>
          simp only [hs, ite_eq_left]
          rcases h with hz | hn
          · left; rw [hz, zero_divide]
          · right
            rw [hn, denominator_step]
            simp [gain, loss]
            congr 2 <;> omega

-- At the final group the ambient orbits are singletons; this is the
-- complete abstract statement of the construction with a natural-valued
-- inverse coefficient function, not merely an exponent inequality.
theorem genuine_inverse {p S} (f : Flag p S) (hp : (p : Rat) ≠ 0)
    (ht : S.targetOrbit = 0) (hx : ∀ x, S.orbit x = 0) :
    ∃ b : S.X → Nat, S.product (fun x => (b x : Rat)) = S.regular := by
  have hprod := construction_product f hp S.targetDegree (Nat.le_refl _)
  have hcoef : ∀ x, ∃ c : Nat, f.construct S.targetDegree x = (c : Rat) := by
    intro x
    rcases coefficient_path f S.targetDegree x with hz | hn
    · exact ⟨0, by simpa using hz⟩
    · rw [hn]
      apply integer_coefficient p hp (f.trace x) S.targetDegree (target_degree f x)
      · have ho := target_orbit f x
        rw [ht, Nat.zero_add, target_degree f x] at ho
        exact ho
      · have ho := tested_orbit f x
        rw [hx x, Nat.zero_add] at ho
        exact ho
  let b := fun x => Classical.choose (hcoef x)
  refine ⟨b, ?_⟩
  have hb : (fun x => (b x : Rat)) = f.construct S.targetDegree := by
    funext x
    exact (Classical.choose_spec (hcoef x)).symm
  rw [hb, hprod, Nat.sub_self]
  simpa using scale_one S.regular

#print axioms target_degree
#print axioms target_orbit
#print axioms tested_orbit
#print axioms step_product
#print axioms construction_product
#print axioms coefficient_path
#print axioms genuine_inverse
end KnutsonFlagModel89
