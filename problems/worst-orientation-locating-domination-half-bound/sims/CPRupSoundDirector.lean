import Std

namespace CPRup

abbrev Lit := Nat × Bool
abbrev Clause := List Lit
abbrev Assignment := Nat → Bool

def neg (l : Lit) : Lit := (l.1, !l.2)
def eval (a : Assignment) (l : Lit) : Prop := a l.1 = l.2
def Sat (a : Assignment) (c : Clause) : Prop := ∃ l, l ∈ c ∧ eval a l
def Models (a : Assignment) (f : List Clause) : Prop := ∀ c, c ∈ f → Sat a c
def Extends (a : Assignment) (p : List Lit) : Prop := ∀ l, l ∈ p → eval a l

theorem eval_neg (a : Assignment) (l : Lit) : eval a (neg l) ↔ ¬ eval a l := by
  rcases l with ⟨i,b⟩
  unfold eval neg
  simp only
  cases b <;> cases a i <;> decide

theorem conflict_sound (a : Assignment) (f : List Clause) (p c : List Lit)
    (hf : Models a f) (hp : Extends a p) (hc : c ∈ f)
    (hfalse : ∀ l, l ∈ c → neg l ∈ p) : False := by
  obtain ⟨l, hl, htrue⟩ := hf c hc
  exact ((eval_neg a l).mp (hp (neg l) (hfalse l hl))) htrue

theorem unit_sound (a : Assignment) (f : List Clause) (p c : List Lit) (pivot : Lit)
    (hf : Models a f) (hp : Extends a p) (hc : c ∈ f)
    (hunit : ∀ l, l ∈ c → l = pivot ∨ neg l ∈ p) : eval a pivot := by
  obtain ⟨l, hl, htrue⟩ := hf c hc
  rcases hunit l hl with heq | hfalse
  · simpa [heq] using htrue
  · exact False.elim (((eval_neg a l).mp (hp (neg l) hfalse)) htrue)

inductive Refutes (f : List Clause) : List Lit → Prop where
  | clash (p : List Lit) (l : Lit) (hl : l ∈ p) (hn : neg l ∈ p) : Refutes f p
  | conflict (p c : List Lit) (hc : c ∈ f)
      (hfalse : ∀ l, l ∈ c → neg l ∈ p) : Refutes f p
  | unit (p c : List Lit) (pivot : Lit) (hc : c ∈ f)
      (hunit : ∀ l, l ∈ c → l = pivot ∨ neg l ∈ p)
      (next : Refutes f (pivot :: p)) : Refutes f p

theorem refutes_sound (a : Assignment) (f : List Clause) (p : List Lit)
    (h : Refutes f p) : Models a f → Extends a p → False := by
  induction h with
  | clash p l hl hn =>
    intro _ hp
    exact ((eval_neg a l).mp (hp (neg l) hn)) (hp l hl)
  | conflict p c hc hfalse =>
    intro hf hp
    exact conflict_sound a f p c hf hp hc hfalse
  | unit p c pivot hc hunit next ih =>
    intro hf hp
    apply ih hf
    intro l hl
    rcases List.mem_cons.mp hl with he | hm
    · subst l
      exact unit_sound a f p c pivot hf hp hc hunit
    · exact hp l hm

theorem rup_sound (a : Assignment) (f : List Clause) (c : Clause)
    (hf : Models a f) (h : Refutes f (c.map neg)) : Sat a c := by
  classical
  by_cases hs : Sat a c
  · exact hs
  exfalso
  apply refutes_sound a f (c.map neg) h hf
  intro l hl
  obtain ⟨k, hk, hkl⟩ := List.mem_map.mp hl
  subst l
  apply (eval_neg a k).mpr
  intro ht
  exact hs ⟨k, hk, ht⟩

theorem add_preserves_models (a : Assignment) (f : List Clause) (c : Clause)
    (h : Refutes f (c.map neg)) : Models a f → Models a (c :: f) := by
  intro hf d hd
  rcases List.mem_cons.mp hd with he | hm
  · subst d; exact rup_sound a f c hf h
  · exact hf d hm

theorem deletion_preserves_models (a : Assignment) (f g : List Clause)
    (hsub : ∀ c, c ∈ g → c ∈ f) : Models a f → Models a g := by
  intro hf c hc; exact hf c (hsub c hc)

theorem empty_clause_unsat (a : Assignment) (f : List Clause)
    (h : ([] : Clause) ∈ f) : ¬ Models a f := by
  intro hf
  obtain ⟨l, hl, _⟩ := hf [] h
  simp at hl

#print axioms eval_neg
#print axioms conflict_sound
#print axioms unit_sound
#print axioms refutes_sound
#print axioms rup_sound
#print axioms add_preserves_models
#print axioms deletion_preserves_models
#print axioms empty_clause_unsat
end CPRup
