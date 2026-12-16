import Std

namespace C4BothShore85
variable {Q : Type} [DecidableEq Q]

-- A required world is precisely one with at least one retained view.
def keep (S : Q → Prop) (a c : Q) : Prop := S a ∨ S c ∨ a = c
def demand (S : Q → Prop) (a b c d : Q) : Prop :=
  S a ∨ S b ∨ S c ∨ S d ∨ a = c ∨ b = d

theorem keep_iff (S : Q → Prop) (a b c d : Q) :
    demand S a b c d ↔ keep S a c ∨ keep S b d := by
  unfold demand keep
  grind

-- On an eliminated shore, the selected bits are prescribed by U and W.
-- P,R are forced unselected demands, Z the still-uncovered diagonals.
def P (S : Q → Prop) (F : Q → Q → Prop) (W : Q → Prop) (a : Q) : Prop :=
  ¬ S a ∧ ∃ c, S c ∧ ¬ W c ∧ F a c
def R (S : Q → Prop) (F : Q → Q → Prop) (U : Q → Prop) (c : Q) : Prop :=
  ¬ S c ∧ ∃ a, S a ∧ ¬ U a ∧ F a c
def Z (S : Q → Prop) (F : Q → Q → Prop) (U W : Q → Prop) (a : Q) : Prop :=
  ¬ S a ∧ F a a ∧ ¬ P S F W a ∧ ¬ R S F U a

theorem local_projection (S : Q → Prop) (F : Q → Q → Prop)
    (U W A C : Q → Prop)
    (hA : ∀ a, S a → (A a ↔ U a)) (hC : ∀ a, S a → (C a ↔ W a)) :
    (∀ a c, F a c → keep S a c → A a ∨ C c) ↔
    ((∀ a c, F a c → S a → S c → U a ∨ W c) ∧
      (∀ a, P S F W a → A a) ∧ (∀ c, R S F U c → C c) ∧
      (∀ a, Z S F U W a → A a ∨ C a)) := by
  classical
  constructor
  · intro h
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro a c hf ha hc
      rcases h a c hf (Or.inl ha) with h1 | h2
      · exact Or.inl ((hA a ha).mp h1)
      · exact Or.inr ((hC c hc).mp h2)
    · rintro a ⟨ha,c,hc,hw,hf⟩
      exact (h a c hf (Or.inr (Or.inl hc))).resolve_right
        (fun h2 => hw ((hC c hc).mp h2))
    · rintro c ⟨hc,a,ha,hu,hf⟩
      exact (h a c hf (Or.inl ha)).resolve_left
        (fun h1 => hu ((hA a ha).mp h1))
    · rintro a ⟨_,hf,_,_⟩
      exact h a a hf (Or.inr (Or.inr rfl))
  · rintro ⟨hss,hp,hr,hz⟩ a c hf hk
    by_cases ha : S a
    · by_cases hc : S c
      · rcases hss a c hf ha hc with hu | hw
        · exact Or.inl ((hA a ha).mpr hu)
        · exact Or.inr ((hC c hc).mpr hw)
      · by_cases hu : U a
        · exact Or.inl ((hA a ha).mpr hu)
        · exact Or.inr (hr c ⟨hc,a,ha,hu,hf⟩)
    · by_cases hc : S c
      · by_cases hw : W c
        · exact Or.inr ((hC c hc).mpr hw)
        · exact Or.inl (hp a ⟨ha,c,hc,hw,hf⟩)
      · have he : a = c := (hk.resolve_left ha).resolve_left hc
        subst c
        by_cases hpa : P S F W a
        · exact Or.inl (hp a hpa)
        · by_cases hra : R S F U a
          · exact Or.inr (hr a hra)
          · exact hz a ⟨ha,hf,hpa,hra⟩

-- The actual literal witness, with each rule's neighbours in canonical
-- opposite-shore order. Bit k of a mask means guess colour k.
def masks : Array Nat := #[
10,136,18,18,10,10,20,24,72,129,129,68,129,9,129,24,
72,40,192,66,40,9,160,48,66,132,80,80,96,68,20,20,
66,36,34,6,34,6,6,36,10,12,3,66,3,5,5,20,
40,136,17,18,9,3,17,48,6,36,3,96,3,5,5,36,
24,20,72,20,72,132,12,20,136,68,40,68,12,68,12,68,
66,17,66,17,72,17,33,24,18,144,130,144,130,144,6,18,
130,132,130,132,136,132,33,36,10,5,130,5,136,65,3,12,
18,17,130,33,130,129,33,33,24,17,34,17,10,17,33,48,
20,12,144,144,132,132,130,20,80,40,80,48,40,192,48,96,
80,129,17,48,129,192,17,72,68,33,130,34,130,130,160,96,
68,36,66,96,68,68,36,96,20,5,17,18,9,10,17,72,
20,33,129,34,129,136,129,40,72,5,65,18,33,66,33,80,
136,192,136,130,130,20,10,10,160,192,192,192,96,192,160,40,
24,65,24,65,34,65,10,3,160,68,96,68,96,68,36,36,
40,33,34,33,34,3,6,3,72,65,72,65,66,5,12,3,
160,129,40,144,34,18,18,18,40,65,72,65,96,65,10,9]

def cols := List.range 8
def mask (i b d : Nat) : Nat := masks[i*64+b*8+d]!
def hit (i b d a : Nat) : Bool := (mask i b d).testBit a
def valid : Bool := (List.range 4).all fun i => cols.all fun b => cols.all fun d =>
  (cols.filter fun a => hit i b d a).length == 2 && !(hit i b d b) && !(hit i b d d)
def proper (a b c d : Nat) : Bool := a != b && a != d && c != b && c != d
def required (a b c d : Nat) : Bool := a==0 || b==0 || c==0 || d==0 || a==c || b==d
def win : Bool := cols.all fun a => cols.all fun b => cols.all fun c => cols.all fun d =>
  !(proper a b c d && required a b c d) ||
    hit 0 b d a || hit 1 a c b || hit 2 b d c || hit 3 a c d
def cost (i : Nat) : Nat := (cols.flatMap fun b => cols.filter fun d => hit i b d 0).length
def worldCount : Nat := (cols.flatMap fun a => cols.flatMap fun b => cols.flatMap fun c =>
  cols.filter fun d => proper a b c d && required a b c d).length

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem literal_witness : valid = true ∧ win = true ∧
    cost 0 = 18 ∧ cost 1 = 18 ∧ cost 2 = 17 ∧ cost 3 = 17 ∧ worldCount = 1568 := by decide

#print axioms keep_iff
#print axioms local_projection
#print axioms literal_witness
end C4BothShore85
