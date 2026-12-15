import Lean

/- A finite-horizon defense certificate, interpreted on actual positions.
   The relation repr can be an affine change of coordinates, not equality.
   The terminal premise is a direct safety fact, not a search heuristic. -/
namespace AffineDefense36

structure Arena (S : Type) where
  bad : S → Prop
  maker : S → Prop
  step : S → S → Prop

def Safe {S : Type} (G : Arena S) : Nat → S → Prop
  | 0, s => ¬ G.bad s
  | n+1, s => ¬ G.bad s ∧
      (G.maker s → ∀ t, G.step s t → Safe G n t) ∧
      (¬ G.maker s → (∃ t, G.step s t ∧ Safe G n t) ∨ (∀ t, ¬ G.step s t))

structure Certificate {S C : Type} (G : Arena S) where
  repr : S → C → Prop
  certified : C → Prop
  terminal : C → Prop
  safeNow : ∀ s c, repr s c → certified c → ¬ G.bad s
  safeTerminal : ∀ s c, repr s c → certified c → terminal c → ∀ n, Safe G n s
  makerEdges : ∀ s c, repr s c → certified c → ¬ terminal c → G.maker s →
    ∀ t, G.step s t → ∃ d, certified d ∧ repr t d
  breakerEdge : ∀ s c, repr s c → certified c → ¬ terminal c → ¬ G.maker s →
    ∃ t d, G.step s t ∧ certified d ∧ repr t d

theorem certificate_sound {S C : Type} (G : Arena S) (K : Certificate (C := C) G)
    (n : Nat) (s : S) (c : C) (hc : K.certified c) (hr : K.repr s c) : Safe G n s := by
  induction n generalizing s c with
  | zero => exact K.safeNow s c hr hc
  | succ n ih =>
    by_cases ht : K.terminal c
    · exact K.safeTerminal s c hr hc ht (n+1)
    · refine ⟨K.safeNow s c hr hc, ?_, ?_⟩
      · intro hm t hstep
        obtain ⟨d, hd, hrd⟩ := K.makerEdges s c hr hc ht hm t hstep
        exact ih t d hd hrd
      · intro hb
        obtain ⟨t, d, hstep, hd, hrd⟩ := K.breakerEdge s c hr hc ht hb
        exact Or.inl ⟨t, hstep, ih t d hd hrd⟩

/- A numerical terminal condition is stable under every legal step, not just
   the selected defensive replies. Need counts additional Maker claims. -/
structure TerminalBudget {S F : Type} (G : Arena S) where
  blocked : S → F → Prop
  need : S → F → Nat
  rem : S → Nat
  bad_iff : ∀ s, G.bad s ↔ ∃ f, ¬ blocked s f ∧ need s f = 0
  stableBlock : ∀ s t, G.step s t → ∀ f, blocked s f → blocked t f
  makerBudget : ∀ s t, G.step s t → G.maker s → rem t + 1 = rem s
  breakerBudget : ∀ s t, G.step s t → ¬ G.maker s → rem t = rem s
  makerNeed : ∀ s t, G.step s t → G.maker s → ∀ f, need s f ≤ need t f + 1
  breakerNeed : ∀ s t, G.step s t → ¬ G.maker s → ∀ f, need s f ≤ need t f
  hasStep : ∀ s, (∃ t, G.step s t) ∨ (∀ t, ¬ G.step s t)

def Dead {S F : Type} {G : Arena S} (B : TerminalBudget (F := F) G) (s : S) : Prop :=
  ∀ f, ¬ B.blocked s f → B.rem s < B.need s f

theorem dead_no_win {S F : Type} {G : Arena S} (B : TerminalBudget (F := F) G)
    (s : S) (h : Dead B s) : ¬ G.bad s := by
  intro hw
  obtain ⟨f, hf, hz⟩ := (B.bad_iff s).mp hw
  have hh := h f hf
  omega

theorem dead_preserved {S F : Type} {G : Arena S} (B : TerminalBudget (F := F) G)
    (s t : S) (h : Dead B s) (hs : G.step s t) : Dead B t := by
  intro f hf
  have hb : ¬ B.blocked s f := fun hbs => hf (B.stableBlock s t hs f hbs)
  have hd := h f hb
  by_cases hm : G.maker s
  · have h1 := B.makerBudget s t hs hm
    have h2 := B.makerNeed s t hs hm f
    omega
  · have h1 := B.breakerBudget s t hs hm
    have h2 := B.breakerNeed s t hs hm f
    omega

theorem dead_safe {S F : Type} {G : Arena S} (B : TerminalBudget (F := F) G)
    (n : Nat) (s : S) (h : Dead B s) : Safe G n s := by
  induction n generalizing s with
  | zero => exact dead_no_win B s h
  | succ n ih =>
    refine ⟨dead_no_win B s h, ?_, ?_⟩
    · intro _ t ht
      exact ih t (dead_preserved B s t h ht)
    · intro _
      cases B.hasStep s with
      | inl he =>
        obtain ⟨t, ht⟩ := he
        exact Or.inl ⟨t, ht, ih t (dead_preserved B s t h ht)⟩
      | inr hn => exact Or.inr hn

/- An eight-point plane-free set in F_2^5 gives a 7-column binary code.
   Independent codewords x,y,x+y have sum of weights at most 14. -/
theorem three_words_obstruction (a b c : Nat)
    (ha : 5 ≤ a) (hb : 5 ≤ b) (hc : 5 ≤ c) (h : a+b+c ≤ 14) : False := by omega

theorem difference_pigeonhole (pairs directions cap : Nat)
    (hp : pairs = 465) (hd : directions = 63) (hc : cap ≤ 7)
    (h : pairs ≤ directions * cap) : False := by
  subst pairs
  subst directions
  omega

/- Concrete positional-game model: distinct points, disjoint ownership,
   alternating play, and exactly one legal claim per move. The winning
   family is a predicate on duplicate-free lists (the geometric choice is
   all affine 3-flats of Fin 32). This instantiates the terminal argument,
   rather than postulating the budget axioms for the actual game. -/
structure Position (P : Type) (cap : Nat) where
  a : List P
  b : List P
  aNodup : a.Nodup
  bNodup : b.Nodup
  disjoint : ∀ p, p ∈ a → p ∉ b
  aCap : a.length ≤ cap
  bCap : b.length ≤ cap
  turn : a.length = b.length ∨ a.length = b.length+1

abbrev EdgeSet (P : Type) := { xs : List P // xs.Nodup }

def makerTurn {P : Type} {cap : Nat} (s : Position P cap) : Prop :=
  s.a.length = s.b.length

inductive Legal {P : Type} {cap : Nat} : Position P cap → Position P cap → Prop
  | maker {s t : Position P cap} {p : P} : makerTurn s → p ∉ s.a → p ∉ s.b →
      t.a = p :: s.a → t.b = s.b → Legal s t
  | breaker {s t : Position P cap} {p : P} : ¬ makerTurn s → p ∉ s.a → p ∉ s.b →
      t.a = s.a → t.b = p :: s.b → Legal s t

def won {P : Type} {cap : Nat} (family : EdgeSet P → Prop) (s : Position P cap) : Prop :=
  ∃ f, family f ∧ ∀ p ∈ f.val, p ∈ s.a

def concreteArena {P : Type} {cap : Nat} (family : EdgeSet P → Prop) : Arena (Position P cap) :=
  ⟨won family, makerTurn, Legal⟩

def missing {P : Type} [DecidableEq P] (owned xs : List P) : Nat :=
  (xs.filter fun p => decide (p ∉ owned)).length

theorem missing_zero {P : Type} [DecidableEq P] (a xs : List P) :
    missing a xs = 0 ↔ ∀ p ∈ xs, p ∈ a := by
  simp [missing, List.length_eq_zero_iff, List.filter_eq_nil_iff]

theorem missing_unchanged {P : Type} [DecidableEq P] (a xs : List P) (p : P)
    (hp : p ∉ xs) : missing (p::a) xs = missing a xs := by
  unfold missing
  congr 1
  apply List.filter_congr
  intro x hx
  have hxp : x ≠ p := by intro h; exact hp (h ▸ hx)
  simp [hxp]

theorem missing_step {P : Type} [DecidableEq P] (a xs : List P) (p : P)
    (hn : xs.Nodup) : missing a xs ≤ missing (p::a) xs + 1 := by
  induction xs with
  | nil => simp [missing]
  | cons x xs ih =>
    have ht := List.nodup_cons.mp hn
    by_cases h : x = p
    · subst x
      have he := missing_unchanged a xs p ht.1
      by_cases hp : p ∈ a
      · simp [missing, hp] at he ⊢
        omega
      · simp [missing, hp] at he ⊢
        omega
    · have htail := ih ht.2
      by_cases hx : x ∈ a
      · simp [missing, hx, h] at htail ⊢
        omega
      · simp [missing, hx, h] at htail ⊢
        omega

def concreteBudget {P : Type} [DecidableEq P] {cap : Nat} (family : EdgeSet P → Prop) :
    TerminalBudget (F := {f : EdgeSet P // family f}) (concreteArena (cap := cap) family) where
  blocked s f := ∃ p ∈ f.val.val, p ∈ s.b
  need s f := missing s.a f.val.val
  rem s := cap-s.a.length
  bad_iff s := by
    change won family s ↔ _
    constructor
    · rintro ⟨f, hf, hall⟩
      refine ⟨⟨f,hf⟩, ?_, (missing_zero _ _).mpr hall⟩
      rintro ⟨p,hp,hb⟩
      exact s.disjoint p (hall p hp) hb
    · rintro ⟨f, _, hz⟩
      exact ⟨f.val,f.property,(missing_zero _ _).mp hz⟩
  stableBlock s t h f hb := by
    obtain ⟨p,hp,hm⟩ := hb
    cases h with
    | maker _ _ _ _ htb => exact ⟨p,hp,htb.symm ▸ hm⟩
    | breaker _ _ _ _ htb => exact ⟨p,hp,htb.symm ▸ List.mem_cons_of_mem _ hm⟩
  makerBudget s t h hm := by
    change makerTurn s at hm
    cases h with
    | maker _ _ _ hta _ =>
      have hc := t.aCap
      rw [hta, List.length_cons] at hc
      rw [hta, List.length_cons]
      omega
    | breaker hnot _ _ _ _ => exact False.elim (hnot hm)
  breakerBudget s t h hb := by
    change ¬ makerTurn s at hb
    cases h with
    | maker hm _ _ _ _ => exact False.elim (hb hm)
    | breaker _ _ _ hta _ => rw [hta]
  makerNeed s t h hm f := by
    change makerTurn s at hm
    cases h with
    | maker _ _ _ hta _ =>
      rw [hta]
      exact missing_step _ _ _ f.val.property
    | breaker hnot _ _ _ _ => exact False.elim (hnot hm)
  breakerNeed s t h hb f := by
    change ¬ makerTurn s at hb
    cases h with
    | maker hm _ _ _ _ => exact False.elim (hb hm)
    | breaker _ _ _ hta _ => rw [hta]; exact Nat.le_refl _
  hasStep s := by
    classical
    by_cases h : ∃ t, Legal s t
    · exact Or.inl h
    · exact Or.inr (fun t ht => h ⟨t,ht⟩)

/-- On the actual finite-point game, if every unblocked winning set needs
    more additional Maker claims than the available cap, the position is
    defensible at every horizon. -/
theorem concrete_terminal {P : Type} [DecidableEq P] {cap : Nat}
    (family : EdgeSet P → Prop) (s : Position P cap) (n : Nat)
    (h : ∀ f, family f → (∀ p ∈ f.val, p ∉ s.b) → cap-s.a.length < missing s.a f.val) :
    Safe (concreteArena family) n s := by
  apply dead_safe (concreteBudget family) n s
  intro f hf
  apply h f.val f.property
  intro p hp hb
  exact hf ⟨p,hp,hb⟩

#print axioms certificate_sound
#print axioms dead_no_win
#print axioms dead_preserved
#print axioms dead_safe
#print axioms three_words_obstruction
#print axioms difference_pigeonhole
#print axioms concrete_terminal
end AffineDefense36
