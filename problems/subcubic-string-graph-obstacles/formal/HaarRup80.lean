import Std

namespace HaarRup80

-- Literal edge indices i=3*x+t, t=0,1,2, for shifts 0,-1,+3.
def left (i : Nat) : Nat := i/3
def right (i : Nat) : Nat := (i/3 + (if i%3=0 then 0 else if i%3=1 then 11 else 3)) % 12

def matching (M : Nat → Bool) : Prop := ∀ i j, i<36 → j<36 → i≠j → M i=true → M j=true → left i ≠ left j ∧ right i ≠ right j

def Clause := Nat × Nat

def sat (M : Nat → Bool) (c : Clause) : Prop :=
  ∃ i, i<36 ∧ ((c.1.testBit i=true ∧ M i=true) ∨ (c.2.testBit i=true ∧ M i=false))

inductive AllSat (M : Nat → Bool) : List Clause → Prop where
  | nil : AllSat M []
  | cons {c cs} : sat M c → AllSat M cs → AllSat M (c::cs)

def Known (M : Nat → Bool) (P N : Nat) : Prop :=
  (∀ i, i<36 → P.testBit i=true → M i=true) ∧
  (∀ i, i<36 → N.testBit i=true → M i=false)

def sub (p q : Nat) : Bool := (p &&& q) == p

theorem sub_bit (p q i : Nat) (h:sub p q=true) (hp:p.testBit i=true) : q.testBit i=true := by
  have he : p &&& q = p := beq_iff_eq.mp h
  have hh := congrArg (fun x : Nat => x.testBit i) he
  rw [Nat.testBit_and,hp] at hh
  simpa using hh

theorem no_sat_of_sub (M : Nat → Bool) (P N : Nat) (c : Clause)
    (hk:Known M P N) (hp:sub c.1 N=true) (hn:sub c.2 P=true) : ¬sat M c := by
  intro ⟨i,hi,h⟩
  rcases h with ⟨hp',hm⟩ | ⟨hn',hm⟩
  · have := hk.2 i hi (sub_bit _ _ _ hp hp'); rw [hm] at this; contradiction
  · have := hk.1 i hi (sub_bit _ _ _ hn hn'); rw [hm] at this; contradiction

theorem force_pos (M : Nat → Bool) (P N i : Nat) (c : Clause) (hk:Known M P N)
    (hp:sub c.1 (N ||| 2^i)=true) (hn:sub c.2 P=true) (hs:sat M c) : M i=true := by
  obtain ⟨j,hj,h⟩ := hs
  rcases h with ⟨hb,hm⟩ | ⟨hb,hm⟩
  · have hh := sub_bit _ _ _ hp hb
    rw [Nat.testBit_or, Nat.testBit_two_pow] at hh
    rcases Bool.or_eq_true_iff.mp hh with hN | hi
    · have := hk.2 j hj hN; rw [hm] at this; contradiction
    · have he : i=j := of_decide_eq_true hi; simpa [he] using hm
  · have := hk.1 j hj (sub_bit _ _ _ hn hb); rw [hm] at this; contradiction

theorem force_neg (M : Nat → Bool) (P N i : Nat) (c : Clause) (hk:Known M P N)
    (hp:sub c.1 N=true) (hn:sub c.2 (P ||| 2^i)=true) (hs:sat M c) : M i=false := by
  obtain ⟨j,hj,h⟩ := hs
  rcases h with ⟨hb,hm⟩ | ⟨hb,hm⟩
  · have := hk.2 j hj (sub_bit _ _ _ hp hb); rw [hm] at this; contradiction
  · have hh := sub_bit _ _ _ hn hb
    rw [Nat.testBit_or, Nat.testBit_two_pow] at hh
    rcases Bool.or_eq_true_iff.mp hh with hP | hi
    · have := hk.1 j hj hP; rw [hm] at this; contradiction
    · have he : i=j := of_decide_eq_true hi; simpa [he] using hm

theorem known_add_pos (M : Nat → Bool) (P N i : Nat) (hk:Known M P N) (hm:M i=true) : Known M (P ||| 2^i) N := by
  refine ⟨?_,hk.2⟩
  intro j hj h
  rw [Nat.testBit_or, Nat.testBit_two_pow] at h
  rcases Bool.or_eq_true_iff.mp h with h | h
  · exact hk.1 j hj h
  · have he : i=j := of_decide_eq_true h; simpa [he] using hm

theorem known_add_neg (M : Nat → Bool) (P N i : Nat) (hk:Known M P N) (hm:M i=false) : Known M P (N ||| 2^i) := by
  refine ⟨hk.1,?_⟩
  intro j hj h
  rw [Nat.testBit_or, Nat.testBit_two_pow] at h
  rcases Bool.or_eq_true_iff.mp h with h | h
  · exact hk.2 j hj h
  · have he : i=j := of_decide_eq_true h; simpa [he] using hm

-- Reverse unit propagation. log2 is only a heuristic for the candidate unit;
-- its correctness is not assumed: both clause inclusions are checked.
def checkRup (P N : Nat) : List Clause → Bool
  | [] => false
  | c::cs =>
    if sub c.1 N && sub c.2 P then true else
      let i := Nat.log2 (c.1 ^^^ (c.1 &&& N))
      let j := Nat.log2 (c.2 ^^^ (c.2 &&& P))
      if sub c.1 (N ||| 2^i) && sub c.2 P then checkRup (P ||| 2^i) N cs
      else if sub c.1 N && sub c.2 (P ||| 2^j) then checkRup P (N ||| 2^j) cs
      else false

theorem checkRup_sound (M : Nat → Bool) (P N : Nat) (cs : List Clause)
    (hk:Known M P N) (hs:AllSat M cs) (hc:checkRup P N cs=true) : False := by
  induction cs generalizing P N with
  | nil => simp [checkRup] at hc
  | cons c cs ih =>
    cases hs with
    | cons hsc hss =>
      simp only [checkRup] at hc
      split at hc <;> rename_i hh
      · have ⟨hp,hn⟩ := Bool.and_eq_true_iff.mp hh
        exact no_sat_of_sub M P N c hk hp hn hsc
      · split at hc <;> rename_i hp
        · have ⟨h1,h2⟩ := Bool.and_eq_true_iff.mp hp
          exact ih _ _ (known_add_pos M P N _ hk (force_pos M P N _ c hk h1 h2 hsc)) hss hc
        · split at hc <;> rename_i hn
          · have ⟨h1,h2⟩ := Bool.and_eq_true_iff.mp hn
            exact ih _ _ (known_add_neg M P N _ hk (force_neg M P N _ c hk h1 h2 hsc)) hss hc
          · contradiction

theorem rup_sound (M : Nat → Bool) (c : Clause) (cs : List Clause)
    (hc:checkRup c.2 c.1 cs=true) (hs:AllSat M cs) : sat M c := by
  by_cases h : sat M c
  · exact h
  · exfalso
    apply checkRup_sound M c.2 c.1 cs _ hs hc
    constructor
    · intro i hi hb
      cases hm : M i
      · exact False.elim (h ⟨i,hi,Or.inr ⟨hb,hm⟩⟩)
      · rfl
    · intro i hi hb
      cases hm : M i
      · rfl
      · exact False.elim (h ⟨i,hi,Or.inl ⟨hb,hm⟩⟩)

theorem sat_conflict (M : Nat → Bool) (hm:matching M) (i j : Nat)
    (hi:i<36) (hj:j<36) (hd:i≠j) (h: left i=left j ∨ right i=right j) :
    sat M (0,2^i ||| 2^j) := by
  cases hMi : M i
  · refine ⟨i,hi,Or.inr ⟨?_,hMi⟩⟩
    simp [Nat.testBit_or,Nat.testBit_two_pow]
  · cases hMj : M j
    · refine ⟨j,hj,Or.inr ⟨?_,hMj⟩⟩
      simp [Nat.testBit_or,Nat.testBit_two_pow]
    · have hh := hm i j hi hj hd hMi hMj
      exact False.elim (h.elim hh.1 hh.2)

def hits (M : Nat → Bool) (f : Nat) : Prop := ∃ i, i<36 ∧ f.testBit i=true ∧ M i=true

theorem sat_positive (M : Nat → Bool) (f : Nat) (h:hits M f) : sat M (f,0) := by
  obtain ⟨i,hi,hb,hm⟩ := h; exact ⟨i,hi,Or.inl ⟨hb,hm⟩⟩

theorem empty_unsat (M : Nat → Bool) : ¬sat M (0,0) := by
  intro ⟨i,_,h⟩; simp [Nat.zero_testBit] at h

#print axioms rup_sound
#print axioms sat_conflict
#print axioms empty_unsat
end HaarRup80
