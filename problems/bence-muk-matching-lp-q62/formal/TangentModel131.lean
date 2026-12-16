import Std

namespace Sniper.Agent131

structure PrefixModel (A : Type) where
  star : A → Bool
  forbidden : A → Prop
  earlier : A → A → Prop
  pair : A → A → Prop
  triple : A → A → A → Prop
  star_allowed : ∀ a, star a = true → ¬ forbidden a
  star_initial : ∀ a b, earlier a b → star b = true → star a = true
  pair_capacity : ∀ a b, pair a b → ¬ (star a = true ∧ star b = true)
  triple_capacity : ∀ a b c, triple a b c → ¬ (star a = true ∧ star b = true ∧ star c = true)

variable {A : Type} (M : PrefixModel A)

def indicator (a : A) : Int := if M.star a then 1 else 0
def base (D : Int) (a : A) : Int := if M.star a then D else 0
def total (xs : List A) (v : A → Int) : Int := (xs.map v).sum

structure Feasible (D : Int) (x : A → Int) : Prop where
  box : ∀ a, 0 ≤ x a ∧ x a ≤ D
  threshold : ∀ a, M.forbidden a → x a = 0
  shift : ∀ a b, M.earlier a b → x b ≤ x a
  pair : ∀ a b, M.pair a b → x a + x b ≤ D
  triple : ∀ a b c, M.triple a b c → x a + x b + x c ≤ 2*D

structure Tangent (D : Int) (v : A → Int) : Prop where
  boxStar : ∀ a, M.star a = true → -D ≤ v a ∧ v a ≤ 0
  boxOutside : ∀ a, M.star a = false → 0 ≤ v a ∧ v a ≤ D
  threshold : ∀ a, M.forbidden a → v a = 0
  shift : ∀ a b, M.earlier a b → M.star a = M.star b → v b ≤ v a
  pair : ∀ a b, M.pair a b → indicator M a + indicator M b = 1 → v a + v b ≤ 0
  triple : ∀ a b c, M.triple a b c →
    indicator M a + indicator M b + indicator M c = 2 → v a + v b + v c ≤ 0

theorem base_eq (D : Int) (a : A) : base M D a = D * indicator M a := by
  cases h : M.star a <;> simp [base, indicator, h]

theorem total_add (xs : List A) (v w : A → Int) :
    total xs (fun a => v a + w a) = total xs v + total xs w := by
  induction xs with
  | nil => simp [total]
  | cons a xs ih => simp [total] at ih ⊢; omega

theorem total_sub (xs : List A) (v w : A → Int) :
    total xs (fun a => v a - w a) = total xs v - total xs w := by
  induction xs with
  | nil => simp [total]
  | cons a xs ih => simp [total] at ih ⊢; omega

theorem total_base (xs : List A) (D : Int) :
    total xs (base M D) = D * total xs (indicator M) := by
  induction xs with
  | nil => simp [total]
  | cons a xs ih =>
    simp [total] at ih ⊢
    rw [base_eq M, ih, Int.mul_add]

theorem tangentFromFeasible (D : Int) (x : A → Int) (h : Feasible M D x) :
    Tangent M D (fun a => x a - base M D a) := by
  constructor
  · intro a ha
    have hb := h.box a
    simp [base, ha]
    omega
  · intro a ha
    simpa [base, ha] using h.box a
  · intro a ha
    have hz := h.threshold a ha
    cases hs : M.star a with
    | false => simp [hz, base, hs]
    | true => exact False.elim (M.star_allowed a hs ha)
  · intro a b hab heq
    have hh := h.shift a b hab
    cases ha : M.star a <;> have hb : M.star b = M.star a := heq.symm <;>
      simp [base, ha, hb] <;> omega
  · intro a b hab hc
    have hh := h.pair a b hab
    cases ha : M.star a <;> cases hb : M.star b <;>
      simp [indicator, ha, hb] at hc <;> simp [base, ha, hb] <;> omega
  · intro a b c habc hc
    have hh := h.triple a b c habc
    cases ha : M.star a <;> cases hb : M.star b <;> cases hcc : M.star c <;>
      simp [indicator, ha, hb, hcc] at hc <;> simp [base, ha, hb, hcc] <;> omega

theorem halfLiftFeasible (D : Int) (hD : 0 ≤ D) (v : A → Int) (h : Tangent M D v) :
    Feasible M (2*D) (fun a => base M (2*D) a + v a) := by
  constructor
  · intro a
    cases ha : M.star a with
    | false => have hh := h.boxOutside a ha; simp [base, ha]; omega
    | true => have hh := h.boxStar a ha; simp [base, ha]; omega
  · intro a ha
    have hz := h.threshold a ha
    cases hs : M.star a with
    | false => simp [base, hs, hz]
    | true => exact False.elim (M.star_allowed a hs ha)
  · intro a b hab
    cases ha : M.star a <;> cases hb : M.star b
    · have hh := h.shift a b hab (ha.trans hb.symm)
      simpa [base, ha, hb] using hh
    · have hh := M.star_initial a b hab hb
      simp [ha] at hh
    · have h₁ := h.boxStar a ha
      have h₂ := h.boxOutside b hb
      simp [base, ha, hb]; omega
    · have hh := h.shift a b hab (ha.trans hb.symm)
      simp [base, ha, hb]; omega
  · intro a b hab
    cases ha : M.star a <;> cases hb : M.star b
    · have h₁ := h.boxOutside a ha
      have h₂ := h.boxOutside b hb
      simp [base, ha, hb]; omega
    · have hh := h.pair a b hab (by simp [indicator, ha, hb])
      simp [base, ha, hb]; omega
    · have hh := h.pair a b hab (by simp [indicator, ha, hb])
      simp [base, ha, hb]; omega
    · exact False.elim (M.pair_capacity a b hab ⟨ha,hb⟩)
  · intro a b c habc
    cases ha : M.star a <;> cases hb : M.star b <;> cases hc : M.star c
    · have h₁ := h.boxOutside a ha
      have h₂ := h.boxOutside b hb
      have h₃ := h.boxOutside c hc
      simp [base, ha, hb, hc]; omega
    · have h₁ := h.boxOutside a ha
      have h₂ := h.boxOutside b hb
      have h₃ := h.boxStar c hc
      simp [base, ha, hb, hc]; omega
    · have h₁ := h.boxOutside a ha
      have h₂ := h.boxStar b hb
      have h₃ := h.boxOutside c hc
      simp [base, ha, hb, hc]; omega
    · have hh := h.triple a b c habc (by simp [indicator,ha,hb,hc])
      simp [base, ha, hb, hc]; omega
    · have h₁ := h.boxStar a ha
      have h₂ := h.boxOutside b hb
      have h₃ := h.boxOutside c hc
      simp [base, ha, hb, hc]; omega
    · have hh := h.triple a b c habc (by simp [indicator,ha,hb,hc])
      simp [base, ha, hb, hc]; omega
    · have hh := h.triple a b c habc (by simp [indicator,ha,hb,hc])
      simp [base, ha, hb, hc]; omega
    · exact False.elim (M.triple_capacity a b c habc ⟨ha,hb,hc⟩)

theorem halfLiftGainEquivalent (xs : List A) :
    (∃ (D : Int) (x : A → Int), 0 < D ∧ Feasible M D x ∧
      D * total xs (indicator M) < total xs x) ↔
    (∃ (D : Int) (v : A → Int), 0 < D ∧ Tangent M D v ∧ 0 < total xs v) := by
  constructor
  · rintro ⟨D,x,hD,hf,hg⟩
    refine ⟨D,fun a => x a - base M D a,hD,tangentFromFeasible M D x hf,?_⟩
    rw [total_sub, total_base]
    omega
  · rintro ⟨D,v,hD,ht,hg⟩
    refine ⟨2*D,fun a => base M (2*D) a + v a,by omega,
      halfLiftFeasible M D (by omega) v ht,?_⟩
    rw [total_add, total_base]
    omega

-- Instantiate directly with the literal prefix inequalities (all t ≥ 0).
-- For actual r-sets, p is the cardinality of the intersection with [t];
-- define p past the ground set to be r. This avoids separate finite indexing.
def actualPrefixModel (p : A → Nat → Nat) : PrefixModel A where
  star a := decide (1 ≤ p a 2)
  forbidden a := ∀ t, 3 * p a t ≤ t
  earlier a b := ∀ t, p b t ≤ p a t
  pair a b := (∀ t, 2*p a t+p b t ≤ t) ∨ (∀ t, p a t+2*p b t ≤ t)
  triple a b c := ∀ t, p a t+p b t+p c t ≤ t
  star_allowed := by
    intro a ha hf
    simp at ha
    have hh := hf 2
    omega
  star_initial := by
    intro a b hab hb
    simp at hb ⊢
    have hh := hab 2
    omega
  pair_capacity := by
    intro a b hp hh
    simp at hh
    rcases hp with hp | hp <;> have h := hp 2 <;> omega
  triple_capacity := by
    intro a b c hp hh
    simp at hh
    have h := hp 2
    omega

theorem literalPrefixHalfLift (p : A → Nat → Nat) (xs : List A) :
    (∃ (D : Int) (x : A → Int), 0 < D ∧ Feasible (actualPrefixModel p) D x ∧
      D * total xs (indicator (actualPrefixModel p)) < total xs x) ↔
    (∃ (D : Int) (v : A → Int), 0 < D ∧ Tangent (actualPrefixModel p) D v ∧ 0 < total xs v) :=
  halfLiftGainEquivalent (actualPrefixModel p) xs

end Sniper.Agent131

#print axioms Sniper.Agent131.tangentFromFeasible
#print axioms Sniper.Agent131.halfLiftFeasible
#print axioms Sniper.Agent131.halfLiftGainEquivalent
#print axioms Sniper.Agent131.actualPrefixModel
#print axioms Sniper.Agent131.literalPrefixHalfLift
