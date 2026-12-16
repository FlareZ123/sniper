import Std

namespace FiveLetterInsertion
abbrev Letter := Fin 5
abbrev Word := List Letter

def Square6 (w : Word) : Prop :=
  ∃ l t r : Word, t ≠ [] ∧ t.length ≤ 6 ∧ w = l ++ t ++ t ++ r

def Lost : Nat → Word → Prop
  | 0, w => Square6 w
  | n+1, w => Square6 w ∨ ∃ l r : Word, w = l ++ r ∧ ∀ a : Letter, Lost n (l ++ [a] ++ r)

theorem square_lost (n : Nat) (l t r : Word) (hne : t ≠ []) (hlen : t.length ≤ 6) :
    Lost n (l ++ t ++ t ++ r) := by
  cases n with
  | zero => exact ⟨l,t,r,hne,hlen,rfl⟩
  | succ n => exact Or.inl ⟨l,t,r,hne,hlen,rfl⟩

theorem lost_succ {n : Nat} {w : Word} (h : Lost n w) : Lost (n+1) w := by
  induction n generalizing w with
  | zero => exact Or.inl h
  | succ n ih =>
    rcases h with hs | ⟨l,r,he,hb⟩
    · exact Or.inl hs
    · exact Or.inr ⟨l,r,he,fun a => ih (hb a)⟩

theorem lost_le {n m : Nat} {w : Word} (hle : n ≤ m) (h : Lost n w) : Lost m w := by
  induction m with
  | zero =>
    have he : n = 0 := by omega
    subst n
    exact h
  | succ m ih =>
    by_cases hn : n ≤ m
    · exact lost_succ (ih hn)
    · have he : n = m+1 := by omega
      subst n
      exact h

theorem square_context {w : Word} (l r : Word) (h : Square6 w) : Square6 (l ++ w ++ r) := by
  obtain ⟨p,t,s,hne,hlen,rfl⟩ := h
  exact ⟨l++p,t,s++r,hne,hlen,by simp [List.append_assoc]⟩

theorem lost_context {n : Nat} {w : Word} (l r : Word) (h : Lost n w) :
    Lost n (l ++ w ++ r) := by
  induction n generalizing w l r with
  | zero => exact square_context l r h
  | succ n ih =>
    rcases h with hs | ⟨p,s,rfl,hb⟩
    · exact Or.inl (square_context l r hs)
    · right
      refine ⟨l++p,s++r,by simp [List.append_assoc],?_⟩
      intro a
      simpa only [List.append_assoc] using ih l r (hb a)

theorem square_map (f : Letter → Letter) {w : Word} (h : Square6 w) : Square6 (w.map f) := by
  obtain ⟨l,t,r,hne,hlen,rfl⟩ := h
  refine ⟨l.map f,t.map f,r.map f,?_,?_,?_⟩
  · intro hm
    apply hne
    cases t with
    | nil => rfl
    | cons x xs => simp at hm
  · simpa using hlen
  · simp [List.map_append]

theorem lost_map {n : Nat} {w : Word} (f : Letter → Letter)
    (hs : ∀ a : Letter, ∃ b : Letter, f b = a) (h : Lost n w) : Lost n (w.map f) := by
  induction n generalizing w with
  | zero => exact square_map f h
  | succ n ih =>
    rcases h with hsq | ⟨l,r,rfl,hb⟩
    · exact Or.inl (square_map f hsq)
    · right
      refine ⟨l.map f,r.map f,by simp,?_⟩
      intro a
      obtain ⟨b,hb'⟩ := hs a
      simpa [List.map_append,hb'] using ih (hb b)

theorem square_reverse {w : Word} (h : Square6 w) : Square6 w.reverse := by
  obtain ⟨l,t,r,hne,hlen,rfl⟩ := h
  refine ⟨r.reverse,t.reverse,l.reverse,?_,?_,?_⟩
  · intro ht
    have he := congrArg List.reverse ht
    apply hne
    simpa using he
  · simpa using hlen
  · simp [List.reverse_append,List.append_assoc]

theorem lost_reverse {n : Nat} {w : Word} (h : Lost n w) : Lost n w.reverse := by
  induction n generalizing w with
  | zero => exact square_reverse h
  | succ n ih =>
    rcases h with hs | ⟨l,r,rfl,hb⟩
    · exact Or.inl (square_reverse hs)
    · right
      refine ⟨r.reverse,l.reverse,by simp [List.reverse_append],?_⟩
      intro a
      simpa [List.reverse_append,List.append_assoc] using ih (hb a)

def table (a b c d e : Letter) (x : Letter) : Letter :=
  if x = 0 then a else if x = 1 then b else if x = 2 then c else if x = 3 then d else e

theorem step5 {n : Nat} (l r : Word)
    (h0 : Lost n (l ++ [0] ++ r))
    (h1 : Lost n (l ++ [1] ++ r))
    (h2 : Lost n (l ++ [2] ++ r))
    (h3 : Lost n (l ++ [3] ++ r))
    (h4 : Lost n (l ++ [4] ++ r)) : Lost (n+1) (l ++ r) := by
  right
  refine ⟨l,r,rfl,?_⟩
  intro a
  have ha : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 := by
    have hh : ∀ x : Letter, x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 ∨ x = 4 := by decide
    exact hh a
  rcases ha with rfl | rfl | rfl | rfl | rfl <;> assumption

-- A complete squarefree insertion tree supplies such a predicate, with
-- every word squarefree and with one child at each of its length+1 gaps.
def SquareFree (w : Word) : Prop :=
  ¬ ∃ l t r : Word, t ≠ [] ∧ w = l ++ t ++ t ++ r

def InsertionClosed (P : Word → Prop) : Prop :=
  (∀ w, P w → SquareFree w) ∧
  (∀ l r, P (l ++ r) → ∃ a : Letter, P (l ++ [a] ++ r))

theorem lost_excludes_closed {n : Nat} {w : Word} {P : Word → Prop}
    (hc : InsertionClosed P) (hl : Lost n w) : ¬ P w := by
  induction n generalizing w with
  | zero =>
    intro hp
    obtain ⟨l,t,r,hn,_,he⟩ := hl
    exact hc.1 w hp ⟨l,t,r,hn,he⟩
  | succ n ih =>
    intro hp
    rcases hl with hsq | ⟨l,r,rfl,hb⟩
    · obtain ⟨l,t,r,hn,_,he⟩ := hsq
      exact hc.1 w hp ⟨l,t,r,hn,he⟩
    · obtain ⟨a,ha⟩ := hc.2 l r hp
      exact ih (hb a) ha

end FiveLetterInsertion
