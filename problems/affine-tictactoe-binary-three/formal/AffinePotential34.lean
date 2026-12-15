import Std
set_option warningAsError true
namespace AffinePotential34

variable {α : Type} [DecidableEq α]

def owned (a : List α) (x : α) : Bool := decide (x ∈ a)
def blocked (b f : List α) : Bool := f.any (owned b)
def weight (a b f : List α) : Nat :=
  if blocked b f then 0 else 2^(f.countP (owned a))
def potential (h : List (List α)) (a b : List α) : Nat :=
  (h.map (weight a b)).sum
def score (h : List (List α)) (a b : List α) (p : α) : Nat :=
  (h.map (fun f => if p ∈ f then weight a b f else 0)).sum

def uniform8 (h : List (List α)) : Prop := ∀ f ∈ h, f.Nodup ∧ f.length = 8
def disjoint (a b : List α) : Prop := ∀ x ∈ a, x ∉ b
def win (h : List (List α)) (a : List α) : Prop := ∃ f ∈ h, ∀ x ∈ f, x ∈ a

theorem count_owned_cons (f a : List α) (p : α) (hn : f.Nodup) (hp : p ∉ a) :
    f.countP (owned (p::a)) = f.countP (owned a) + (if p ∈ f then 1 else 0) := by
  induction f with
  | nil => simp
  | cons x xs ih =>
    have hx := (List.nodup_cons.mp hn).1
    have hn' := (List.nodup_cons.mp hn).2
    by_cases h : x = p
    · subst x
      simp [owned, hp, hx, ih hn']
    · have h' : p ≠ x := Ne.symm h
      have ho : owned (p::a) x = owned a x := by simp [owned, h]
      simp only [List.countP_cons, ho, List.mem_cons, h', false_or]
      rw [ih hn']
      omega

theorem blocked_cons (b f : List α) (p : α) :
    blocked (p::b) f = (decide (p ∈ f) || blocked b f) := by
  induction f with
  | nil => simp [blocked]
  | cons x xs ih =>
    by_cases h : x = p
    · subst x; simp [blocked, owned]
    · have h' : p ≠ x := Ne.symm h
      simp only [blocked, List.any_cons, owned, List.mem_cons, h, h', false_or]
      simp only [blocked] at ih
      rw [ih]
      cases (decide (x ∈ b)) <;> cases (decide (p ∈ xs)) <;> cases (xs.any fun x => decide (x ∈ b)) <;> rfl

theorem maker_weight (a b f : List α) (p : α) (hn : f.Nodup) (hp : p ∉ a) :
    weight (p::a) b f = weight a b f + (if p ∈ f then weight a b f else 0) := by
  simp only [weight]
  rw [count_owned_cons f a p hn hp]
  cases hb : blocked b f <;> by_cases hf : p ∈ f <;> simp [hf, Nat.pow_succ, Nat.mul_two]

theorem breaker_weight (a b f : List α) (p : α) :
    weight a (p::b) f + (if p ∈ f then weight a b f else 0) = weight a b f := by
  simp only [weight, blocked_cons]
  by_cases hf : p ∈ f <;> simp [hf]

theorem breaker_weight_le (a b f : List α) (p : α) :
    weight a (p::b) f ≤ weight a b f := by
  have h := breaker_weight a b f p
  omega

theorem maker_potential (h : List (List α)) (a b : List α) (p : α)
    (hu : uniform8 h) (hp : p ∉ a) :
    potential h (p::a) b = potential h a b + score h a b p := by
  induction h with
  | nil => simp [potential, score]
  | cons f fs ih =>
    have hnd := (hu f (by simp)).1
    have hu' : uniform8 fs := fun g hg => hu g (by simp [hg])
    simp only [potential, score, List.map_cons, List.sum_cons]
    rw [maker_weight a b f p hnd hp]
    have he := ih hu'
    simp only [potential, score] at he
    omega

theorem breaker_potential (h : List (List α)) (a b : List α) (p : α) :
    potential h a (p::b) + score h a b p = potential h a b := by
  induction h with
  | nil => simp [potential, score]
  | cons f fs ih =>
    have hf := breaker_weight a b f p
    simp only [potential, score, List.map_cons, List.sum_cons] at ih ⊢
    omega

theorem breaker_score_le (h : List (List α)) (a b : List α) (p q : α) :
    score h a (p::b) q ≤ score h a b q := by
  induction h with
  | nil => simp [score]
  | cons f fs ih =>
    have hf := breaker_weight_le a b f p
    simp only [score, List.map_cons, List.sum_cons] at ih ⊢
    by_cases hq : q ∈ f <;> simp [hq] <;> omega

theorem weight_le_potential (h : List (List α)) (a b f : List α) (hf : f ∈ h) :
    weight a b f ≤ potential h a b := by
  induction h with
  | nil => simp at hf
  | cons g gs ih =>
    simp only [List.mem_cons] at hf
    simp only [potential, List.map_cons, List.sum_cons]
    rcases hf with he | hm
    · subst g; omega
    · have h' := ih hm
      simp only [potential] at h'
      omega

theorem no_win_of_potential (h : List (List α)) (a b : List α)
    (hu : uniform8 h) (hd : disjoint a b) (hp : potential h a b < 256) : ¬win h a := by
  rintro ⟨f, hf, ha⟩
  have he : f.countP (owned a) = f.length := by
    apply List.countP_eq_length.mpr
    intro x hx
    simp [owned, ha x hx]
  have hb : blocked b f = false := by
    apply List.any_eq_false.mpr
    intro x hx
    simp [owned, hd x (ha x hx)]
  have hw : weight a b f = 256 := by
    simp [weight, hb, he, (hu f hf).2]
  have hle := weight_le_potential h a b f hf
  omega

-- The actual game state has distinct free points, no overlap with either
-- player's owned lists, and disjoint owned lists. Legal play removes p.
def good (free a b : List α) : Prop :=
  free.Nodup ∧ (∀ p ∈ free, p ∉ a ∧ p ∉ b) ∧ disjoint a b

theorem good_maker (free a b : List α) (p : α) (hg : good free a b) (hp : p ∈ free) :
    good (free.erase p) (p::a) b := by
  refine ⟨hg.1.erase _, ?_, ?_⟩
  · intro q hq
    have he := (List.Nodup.mem_erase_iff hg.1).mp hq
    have hv := hg.2.1 q he.2
    exact ⟨by simp [he.1, hv.1], hv.2⟩
  · intro q hq
    rcases List.mem_cons.mp hq with h | h
    · subst q; exact (hg.2.1 p hp).2
    · exact hg.2.2 q h

theorem good_breaker (free a b : List α) (p : α) (hg : good free a b) (hp : p ∈ free) :
    good (free.erase p) a (p::b) := by
  refine ⟨hg.1.erase _, ?_, ?_⟩
  · intro q hq
    have he := (List.Nodup.mem_erase_iff hg.1).mp hq
    have hv := hg.2.1 q he.2
    exact ⟨hv.1, by simp [he.1, hv.2]⟩
  · intro q hq
    have hne : q ≠ p := by
      intro he; subst q; exact (hg.2.1 p hp).1 hq
    simp [hne, hg.2.2 q hq]

-- Existence of a maximum score on every nonempty free list; the particular
-- tie-break does not matter to the potential-tail theorem.
omit [DecidableEq α] in
theorem exists_maximum (free : List α) (w : α → Nat) (hne : free ≠ []) :
    ∃ p ∈ free, ∀ q ∈ free, w q ≤ w p := by
  induction free with
  | nil => contradiction
  | cons x xs ih =>
    by_cases hz : xs = []
    · subst xs; exact ⟨x, by simp, by simp⟩
    · obtain ⟨p,hp,hm⟩ := ih hz
      by_cases hxp : w x ≤ w p
      · refine ⟨p, by simp [hp], ?_⟩
        intro q hq
        rcases List.mem_cons.mp hq with he | he
        · subst q; exact hxp
        · exact hm q he
      · refine ⟨x, by simp, ?_⟩
        intro q hq
        rcases List.mem_cons.mp hq with he | he
        · subst q; omega
        · have hh := hm q he; omega

-- Safe means: no Maker win now or at any later legal ply up to fuel;
-- Maker can choose every free point, Breaker every point of maximum score.
-- An actual game has fuel=free.length, because each legal move erases one.
def Safe (h : List (List α)) : Nat → Bool → List α → List α → List α → Prop
  | 0, _, _, a, _ => ¬win h a
  | n+1, maker, free, a, b => ¬win h a ∧
      (free = [] ∨ if maker then
        ∀ p ∈ free, Safe h n false (free.erase p) (p::a) b
      else
        (∃ p ∈ free, ∀ q ∈ free, score h a b q ≤ score h a b p) ∧
        ∀ p ∈ free, (∀ q ∈ free, score h a b q ≤ score h a b p) →
          Safe h n true (free.erase p) a (p::b))

-- The two clauses are proved together by induction on remaining plies.
-- They are the exact terminal tests used by the independent checker.
theorem potential_tail (h : List (List α)) (hu : uniform8 h) (n : Nat) :
    (∀ free a b, good free a b → potential h a b < 256 → Safe h n false free a b) ∧
    (∀ free a b, good free a b → potential h a b < 256 →
      (∀ p ∈ free, potential h a b + score h a b p < 256) → Safe h n true free a b) := by
  induction n with
  | zero =>
    constructor
    · intro free a b hg hp; exact no_win_of_potential h a b hu hg.2.2 hp
    · intro free a b hg hp _; exact no_win_of_potential h a b hu hg.2.2 hp
  | succ n ih =>
    constructor
    · intro free a b hg hp
      simp only [Safe, Bool.false_eq_true, ite_false]
      refine ⟨no_win_of_potential h a b hu hg.2.2 hp, ?_⟩
      by_cases he : free = []
      · exact Or.inl he
      · right
        refine ⟨exists_maximum free (score h a b) he, ?_⟩
        intro p hpf hm
        have hg' := good_breaker free a b p hg hpf
        have hpot := breaker_potential h a b p
        apply ih.2 _ _ _ hg' (by omega)
        intro q hq
        have hqf := List.mem_of_mem_erase hq
        have hscore := breaker_score_le h a b p q
        have hmax := hm q hqf
        omega
    · intro free a b hg hp hm
      simp only [Safe, ite_true]
      refine ⟨no_win_of_potential h a b hu hg.2.2 hp, Or.inr ?_⟩
      intro p hpf
      apply ih.1 _ _ _ (good_maker free a b p hg hpf)
      rw [maker_potential h a b p hu (hg.2.1 p hpf).1]
      exact hm p hpf

#print axioms count_owned_cons
#print axioms blocked_cons
#print axioms maker_weight
#print axioms breaker_weight
#print axioms maker_potential
#print axioms breaker_potential
#print axioms breaker_score_le
#print axioms no_win_of_potential
#print axioms good_maker
#print axioms good_breaker
#print axioms exists_maximum
#print axioms potential_tail
end AffinePotential34
