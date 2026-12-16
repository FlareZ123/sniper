import Std

namespace A123

abbrev Bits (A : Type) := A → Bool
abbrev Mask (A : Type) := A → A → Bool

def step {A : Type} (M : Mask A) (v : Bits A) (a : A) : Bits A :=
  fun b => Bool.xor (v b) (M b a)

def steps {A : Type} (M : Mask A) (v : Bits A) (w : List A) : Bits A :=
  w.foldl (step M) v

def accepts {A : Type} (M : Mask A) (v : Bits A) : List A → Prop
  | [] => True
  | a :: w => v a = true ∧ accepts M (step M v a) w

theorem xor_four (x a b : Bool) :
    Bool.xor (Bool.xor (Bool.xor (Bool.xor x a) b) a) b = x := by
  cases x <;> cases a <;> cases b <;> decide

theorem abab_accepted {A : Type} (M : Mask A) (v : Bits A) (a b : A)
    (haa : M a a = true) (hbb : M b b = true)
    (hab : M a b = true) (hba : M b a = true)
    (ha : v a = true) (hb : v b = false) :
    accepts M v [a,b,a,b] := by
  simp [accepts, step, haa, hbb, hab, hba, ha, hb]

theorem abab_returns {A : Type} (M : Mask A) (v : Bits A) (a b : A) :
    steps M v [a,b,a,b] = v := by
  funext c
  change Bool.xor (Bool.xor (Bool.xor (Bool.xor (v c) (M c a)) (M c b)) (M c a)) (M c b) = v c
  exact xor_four _ _ _

theorem repeat_forbidden {A : Type} (M : Mask A) (v : Bits A) (a : A)
    (haa : M a a = true) (ha : v a = true) :
    ¬ accepts M v [a,a] := by
  simp [accepts, step, haa, ha]

def constantOn {A : Type} (v : Bits A) (C : A → Prop) : Prop :=
  ∀ a b, C a → C b → v a = v b

theorem component_move {A : Type} (M : Mask A) (v : Bits A) (C : A → Prop)
    (a : A) (haC : C a) (haa : M a a = true) (ha : v a = true)
    (hpre : constantOn v C) (hpost : constantOn (step M v a) C) :
    ∀ b, C b → M b a = true ∧ step M v a b = false := by
  intro b hbC
  have h1 : v b = true := (hpre b a hbC haC).trans ha
  have h2 : step M v a b = false := by
    rw [hpost b a hbC haC]
    simp [step, haa, ha]
  constructor
  · cases h : M b a <;> simp [step, h1, h] at h2 ⊢
  · exact h2

theorem outside_preserves {A : Type} (M : Mask A) (v : Bits A) (C : A → Prop)
    (a : A) (h : ∀ b, C b → M b a = false) :
    ∀ b, C b → step M v a b = v b := by
  intro b hb
  simp [step, h b hb]

theorem outside_word_preserves {A : Type} (M : Mask A) (C : A → Prop)
    (v : Bits A) (w : List A)
    (h : ∀ a, a ∈ w → ∀ b, C b → M b a = false) :
    ∀ b, C b → steps M v w b = v b := by
  induction w generalizing v with
  | nil => simp [steps]
  | cons a w ih =>
    intro b hb
    have hw : ∀ a, a ∈ w → ∀ b, C b → M b a = false := by
      intro c hc d hd
      exact h c (List.mem_cons_of_mem _ hc) d hd
    calc
      steps M v (a :: w) b = steps M (step M v a) w b := rfl
      _ = step M v a b := ih (step M v a) hw b hb
      _ = v b := outside_preserves M v C a (h a (by simp)) b hb

-- The two relevant fair completions have an even required parity sum.
theorem four_constant_sum_even (u : Bool) :
    ((if u then 4 else 0) : Nat) % 2 = (4*3/2) % 2 := by
  cases u <;> decide

theorem five_old_zero_sum_even (u : Bool) :
    ((if u then 4 else 0) : Nat) % 2 = (5*4/2) % 2 := by
  cases u <;> decide

#print axioms abab_accepted
#print axioms abab_returns
#print axioms repeat_forbidden
#print axioms component_move
#print axioms outside_preserves
#print axioms outside_word_preserves
#print axioms four_constant_sum_even
#print axioms five_old_zero_sum_even
end A123
