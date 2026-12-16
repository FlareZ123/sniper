import GameCore
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace C4Game

def Distinct4 (a b c d : V) : Prop := a≠b ∧ a≠c ∧ a≠d ∧ b≠c ∧ b≠d ∧ c≠d

def LiteralFree (g : Graph) : Prop := ∀ a b c d, Distinct4 a b c d → ¬ (g a b = true ∧ g b c = true ∧ g c d = true ∧ g d a = true)

theorem c4_exact (g : Graph) (hs : Simple g) : C4Free g ↔ LiteralFree g := by
  constructor
  · intro h a b c d hd he
    exact h a b c d hd.2.1 hd.2.2.2.2.1 he.1 he.2.1 he.2.2.1 he.2.2.2
  · intro h a b c d hac hbd hab hbc hcd hda
    have noLoop (x y : V) (he : g x y = true) : x≠y := by
      intro hxy; subst y; rw [hs.1 x] at he; contradiction
    exact h a b c d ⟨noLoop a b hab,hac,Ne.symm (noLoop d a hda),noLoop b c hbc,hbd,noLoop c d hcd⟩ ⟨hab,hbc,hcd,hda⟩

def LiteralLegal (g : Graph) (a b : V) : Prop := a≠b ∧ g a b = false ∧ LiteralFree (add g a b)

theorem legal_exact (g : Graph) (a b : V) (hs : Simple g) (hf : C4Free g) : Legal g a b ↔ LiteralLegal g a b := by
  rw [source_legal g a b hs hf]
  constructor
  · rintro ⟨hne,hn,hc⟩; exact ⟨hne,hn,(c4_exact _ (simple_add g a b hs hne)).mp hc⟩
  · rintro ⟨hne,hn,hc⟩; exact ⟨hne,hn,(c4_exact _ (simple_add g a b hs hne)).mpr hc⟩

def LiteralValue : Nat → Graph → Nat → Prop
  | 0,g,n => n=0 ∧ ∀ a b, ¬ LiteralLegal g a b
  | f+1,g,n => (∀ a b, LiteralLegal g a b → ∃ k, LiteralValue f (add g a b) k ∧ k≠n) ∧
               (∀ k, k<n → ∃ a b, LiteralLegal g a b ∧ LiteralValue f (add g a b) k)

def LiteralGrundy (g : Graph) (n : Nat) : Prop := ∃ f, LiteralValue f g n

theorem value_exact (f : Nat) (g : Graph) (n : Nat) (hs : Simple g) (hf : C4Free g) : HasValue f g n ↔ LiteralValue f g n := by
  induction f generalizing g n with
  | zero =>
    change (n=0 ∧ ∀ a b, ¬ Legal g a b) ↔ (n=0 ∧ ∀ a b, ¬ LiteralLegal g a b)
    simp [legal_exact g _ _ hs hf]
  | succ f ih =>
    have successor (a b : V) (hl : Legal g a b) (k : Nat) : HasValue f (add g a b) k ↔ LiteralValue f (add g a b) k :=
      ih _ _ (simple_add g a b hs hl.1) ((source_legal g a b hs hf).mp hl).2.2
    constructor
    · intro h
      constructor
      · intro a b hl
        have hl' := (legal_exact g a b hs hf).mpr hl
        obtain ⟨k,hk,hkn⟩ := h.1 a b hl'
        exact ⟨k,(successor a b hl' k).mp hk,hkn⟩
      · intro k hk
        obtain ⟨a,b,hl,hv⟩ := h.2 k hk
        exact ⟨a,b,(legal_exact g a b hs hf).mp hl,(successor a b hl k).mp hv⟩
    · intro h
      constructor
      · intro a b hl
        have hl' := (legal_exact g a b hs hf).mp hl
        obtain ⟨k,hk,hkn⟩ := h.1 a b hl'
        exact ⟨k,(successor a b hl k).mpr hk,hkn⟩
      · intro k hk
        obtain ⟨a,b,hl,hv⟩ := h.2 k hk
        have hl' := (legal_exact g a b hs hf).mpr hl
        exact ⟨a,b,hl',(successor a b hl' k).mpr hv⟩

def empty : Graph := fun _ _ => false

theorem empty_simple : Simple empty := ⟨fun _ => rfl,fun _ _ => rfl⟩
theorem empty_free : C4Free empty := by intro a b c d _ _ h; contradiction

theorem literal_unique (n m : Nat) (h : LiteralGrundy empty n) (h' : LiteralGrundy empty m) : n=m := by
  obtain ⟨f,h⟩ := h
  obtain ⟨f',h'⟩ := h'
  exact value_unique f f' empty n m ((value_exact f empty n empty_simple empty_free).mpr h) ((value_exact f' empty m empty_simple empty_free).mpr h')

end C4Game
