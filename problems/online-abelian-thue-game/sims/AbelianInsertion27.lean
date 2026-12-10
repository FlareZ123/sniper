import Std

namespace AbelianInsertion27
abbrev Word (q : Nat) := List (Fin q)

def Square (q p : Nat) (w : Word q) : Prop :=
  ∃ l t u r : Word q, t ≠ [] ∧ t.length ≤ p ∧ t.Perm u ∧ w = l ++ t ++ u ++ r

def Lost (q p : Nat) : Nat → Word q → Prop
  | 0, w => Square q p w
  | n+1, w => Square q p w ∨ ∃ l r : Word q, w = l ++ r ∧ ∀ a : Fin q, Lost q p n (l ++ [a] ++ r)

theorem square_lost {q p : Nat} (n : Nat) (l t u r : Word q) (hne : t ≠ []) (hlen : t.length ≤ p) (hperm : t.Perm u) :
    Lost q p n (l ++ t ++ u ++ r) := by
  cases n with
  | zero => exact ⟨l,t,u,r,hne,hlen,hperm,rfl⟩
  | succ n => exact Or.inl ⟨l,t,u,r,hne,hlen,hperm,rfl⟩

theorem lost_succ {q p n : Nat} {w : Word q} (h : Lost q p n w) : Lost q p (n+1) w := by
  induction n generalizing w with
  | zero => exact Or.inl h
  | succ n ih =>
    rcases h with hs | ⟨l,r,he,hb⟩
    · exact Or.inl hs
    · exact Or.inr ⟨l,r,he,fun a => ih (hb a)⟩

theorem lost_le {q p n m : Nat} {w : Word q} (hle : n ≤ m) (h : Lost q p n w) : Lost q p m w := by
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

theorem square_context {q p : Nat} {w : Word q} (l r : Word q) (h : Square q p w) : Square q p (l ++ w ++ r) := by
  obtain ⟨a,t,u,b,hne,hlen,hperm,rfl⟩ := h
  exact ⟨l++a,t,u,b++r,hne,hlen,hperm,by simp [List.append_assoc]⟩

theorem lost_context {q p n : Nat} {w : Word q} (l r : Word q) (h : Lost q p n w) :
    Lost q p n (l ++ w ++ r) := by
  induction n generalizing w l r with
  | zero => exact square_context l r h
  | succ n ih =>
    rcases h with hs | ⟨a,b,rfl,hb⟩
    · exact Or.inl (square_context l r hs)
    · right
      refine ⟨l++a,b++r,by simp [List.append_assoc],?_⟩
      intro x
      simpa only [List.append_assoc] using ih l r (hb x)

theorem square_map {q p : Nat} (f : Fin q → Fin q) {w : Word q} (h : Square q p w) : Square q p (w.map f) := by
  obtain ⟨l,t,u,r,hne,hlen,hperm,rfl⟩ := h
  refine ⟨l.map f,t.map f,u.map f,r.map f,?_,?_,hperm.map f,?_⟩
  · intro hm
    apply hne
    cases t with
    | nil => rfl
    | cons x xs => simp at hm
  · simpa using hlen
  · simp [List.map_append]

theorem lost_map {q p n : Nat} {w : Word q} (f : Fin q → Fin q)
    (hs : ∀ a : Fin q, ∃ b : Fin q, f b = a) (h : Lost q p n w) : Lost q p n (w.map f) := by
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

theorem square_reverse {q p : Nat} {w : Word q} (h : Square q p w) : Square q p w.reverse := by
  obtain ⟨l,t,u,r,hne,hlen,hperm,rfl⟩ := h
  refine ⟨r.reverse,u.reverse,t.reverse,l.reverse,?_,?_,?_,?_⟩
  · intro hu
    have he : u = [] := by simpa using congrArg List.reverse hu
    exact hne ((he ▸ hperm).eq_nil)
  · simpa [← hperm.length_eq] using hlen
  · exact (List.reverse_perm u).trans (hperm.symm.trans (List.reverse_perm t).symm)
  · simp [List.reverse_append,List.append_assoc]

theorem lost_reverse {q p n : Nat} {w : Word q} (h : Lost q p n w) : Lost q p n w.reverse := by
  induction n generalizing w with
  | zero => exact square_reverse h
  | succ n ih =>
    rcases h with hsq | ⟨l,r,rfl,hb⟩
    · exact Or.inl (square_reverse hsq)
    · right
      refine ⟨r.reverse,l.reverse,by simp [List.reverse_append],?_⟩
      intro a
      simpa [List.reverse_append,List.append_assoc] using ih (hb a)

theorem step {q p n : Nat} (l r : Word q) (h : ∀ a : Fin q, Lost q p n (l ++ [a] ++ r)) :
    Lost q p (n+1) (l ++ r) := Or.inr ⟨l,r,rfl,h⟩

def InsertionClosed {q : Nat} (p : Nat) (P : Word q → Prop) : Prop :=
  (∀ w, P w → ¬ Square q p w) ∧
  (∀ l r, P (l ++ r) → ∃ a : Fin q, P (l ++ [a] ++ r))

theorem lost_excludes_closed {q p n : Nat} {w : Word q} {P : Word q → Prop}
    (hc : InsertionClosed p P) (hl : Lost q p n w) : ¬ P w := by
  induction n generalizing w with
  | zero => exact fun hp => hc.1 w hp hl
  | succ n ih =>
    intro hp
    rcases hl with hsq | ⟨l,r,rfl,hb⟩
    · exact hc.1 w hp hsq
    · obtain ⟨a,ha⟩ := hc.2 l r hp
      exact ih (hb a) ha

theorem lost_singleton {q p n : Nat} (z a : Fin q) (h : Lost q p n [z]) : Lost q p n [a] := by
  have hs : ∀ b : Fin q, ∃ c : Fin q, (if c = z then a else if c = a then z else c) = b := by
    intro b
    by_cases h : b = a
    · subst b; exact ⟨z, by simp⟩
    · by_cases h0 : b = z
      · subst b; refine ⟨a, ?_⟩; simp [show a ≠ z from Ne.symm h]
      · exact ⟨b, by simp [h,h0]⟩
  simpa using lost_map (fun c => if c = z then a else if c = a then z else c) hs h

end AbelianInsertion27
