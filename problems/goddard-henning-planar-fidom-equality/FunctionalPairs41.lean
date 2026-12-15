import IncidenceReduction41

namespace FunctionalPairs41
open IncidenceReduction41

variable {V : Type} [DecidableEq V]
abbrev X (V : Type) := V × Bool
abbrev Y (V : Type) := Sum V (X V)

def E (f : V → V) (x : X V) (y : Y V) : Bool :=
  match y with
  | .inl j => x.1 == j
  | .inr z => x == z || x.1 == f z.1

def U (F S : V → Bool) (o : V → Bool) (x : X V) : Bool :=
  F x.1 || (S x.1 && x.2 == o x.1)

def leftSet (F S o : V → Bool) : X V → Bool := fun x => !U F S o x

def rightSet (f : V → V) (F S o : V → Bool) : Y V → Bool :=
  fun y => match y with
  | .inl j => F j
  | .inr z => U F S o z && F (f z.1)

omit [DecidableEq V] in
theorem full_has_both (F S o : V → Bool) (i : V) :
    F i = true → ∀ b, U F S o (i,b) = true := by
  intro h b
  simp [U,h]

omit [DecidableEq V] in
theorem both_iff_full (F S o : V → Bool) (i : V) :
    (U F S o (i,false) = true ∧ U F S o (i,true) = true) ↔ F i = true := by
  cases hf : F i <;> cases hs : S i <;> cases ho : o i <;> simp [U,hf,hs,ho]

theorem state_valid (f : V → V) (F S o : V → Bool)
    (dep : ∀ i, S i = true → F (f i) = true) :
    ID (E f) (leftSet F S o) (rightSet f F S o) := by
  refine ⟨?_,?_,?_⟩
  · intro x y ha hb
    have hx : U F S o x = false := by simpa [leftSet] using ha
    cases y with
    | inl i =>
      have hf : F i = true := hb
      by_cases h : x.1=i
      · have ht : U F S o x = true := by simp [U,h,hf]
        simp_all
      · simp [E,h]
    | inr z =>
      have h := Bool.and_eq_true_iff.mp hb
      have hn : x ≠ z := by intro he; subst x; simp_all
      have hm : x.1 ≠ f z.1 := by
        intro he
        have ht : U F S o x = true := by simp [U,he,h.2]
        simp_all
      simp [E,hn,hm]
  · intro x ha
    have hx : U F S o x = true := by simpa [leftSet] using ha
    by_cases h : F x.1 = true
    · exact ⟨.inl x.1,h,by simp [E]⟩
    · have hs : S x.1 = true := by
        cases hF : F x.1 <;> cases hS : S x.1 <;> simp_all [U]
      exact ⟨.inr x,by simp [rightSet,hx,dep x.1 hs],by simp [E]⟩
  · intro y hb
    cases y with
    | inl i =>
      have hF : F i = false := hb
      let x : X V := (i,!o i)
      refine ⟨x,?_,by simp [E,x]⟩
      cases ho : o i <;> simp [leftSet,U,x,hF,ho]
    | inr z =>
      by_cases hz : U F S o z = true
      · have hf : F (f z.1) = false := by
          change (U F S o z && F (f z.1)) = false at hb
          simp [hz] at hb
          exact hb
        let x : X V := (f z.1,!o (f z.1))
        refine ⟨x,?_,by simp [E,x]⟩
        cases ho : o (f z.1) <;> simp [leftSet,U,x,hf,ho]
      · refine ⟨z,?_,by simp [E]⟩
        cases hu : U F S o z <;> simp_all [leftSet]

-- If exactly one member of a pair is outside the chosen left set,
-- the pair to which it points must have both members outside.
theorem split_requires_target (f : V → V) (A : X V → Bool) (B : Y V → Bool)
    (h : ID (E f) A B) (i : V) (b : Bool)
    (hu : A (i,b) = false) (ha : A (i,!b) = true) :
    A (f i,false) = false ∧ A (f i,true) = false := by
  obtain ⟨y,hb,he⟩ := h.2.1 (i,b) hu
  cases y with
  | inl j =>
    have hj : i=j := by simpa [E] using he
    subst j
    have hh := h.1 (i,!b) (.inl i) ha hb
    simp [E] at hh
  | inr z =>
    have hh := h.1 (i,!b) (.inr z) ha hb
    have hn : i ≠ f z.1 := by
      intro heq
      simp [E,heq] at hh
    have hz : (i,b)=z := by simpa [E,hn] using he
    subst z
    constructor <;> rename_i b'
    all_goals
      first
      | cases hf : A (f i,false)
        · rfl
        · have hf' := h.1 (f i,false) (.inr (i,b)) hf hb
          simp [E] at hf'
      | cases hf : A (f i,true)
        · rfl
        · have hf' := h.1 (f i,true) (.inr (i,b)) hf hb
          simp [E] at hf'

-- Scalar convex-hull upper: S <= F and branch omission mass <= q.
theorem cycle_upper (n N K f s : Nat) (hs : s ≤ f)
    (hf : f ≤ n*K) (hb : 2*n*N ≤ 2*n*K+2*f+s) : 2*N ≤ 5*K ∨ n=0 := by
  by_cases hn : n=0
  · exact Or.inr hn
  · left
    have h : 2*n*N ≤ n*(5*K) := by
      calc
        2*n*N = 2*n*N := rfl
        _ ≤ 2*n*K+2*f+s := by simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using hb
        _ ≤ 2*n*K+3*(n*K) := by omega
        _ = 2*(n*K)+3*(n*K) := by rw [Nat.mul_assoc]
        _ = 5*(n*K) := by omega
        _ = n*(5*K) := by ac_rfl
    have hh : n*(2*N) ≤ n*(5*K) := by simpa [Nat.mul_assoc,Nat.mul_comm,Nat.mul_left_comm] using h
    exact Nat.le_of_mul_le_mul_left hh (Nat.pos_of_ne_zero hn)

-- For n >= 2 except 3, at least 2n/5 disjoint cyclic SF slots exist.
theorem cycle_slots (n : Nat) (hn : 2≤n) (h3 : n≠3) : 2*n ≤ 5*(n/2) := by omega

theorem triangle_upper (N K f s : Nat) (hs : s ≤ N) (hf : f ≤ 3*K)
    (hb : 6*N ≤ 6*K+2*f+s) : 5*N ≤ 12*K := by omega

theorem triangle_weights : 3*1+1*2=5 ∧ 3*1+1*1=4 ∧ 2*12-2*5-4=10 := by decide

#print axioms state_valid
#print axioms split_requires_target
#print axioms cycle_upper
#print axioms cycle_slots
#print axioms triangle_upper
#print axioms triangle_weights
end FunctionalPairs41
