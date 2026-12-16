import Std

namespace OnePort62

abbrev Color := Fin 3
abbrev State := Color × Color

def next (c : Color) : Color := c + 1
def prev (c : Color) : Color := c + 2

def states : List State :=
  (List.finRange 3).flatMap fun a => (List.finRange 3).map fun b => (a,b)

def step (s t : State) : Bool :=
  s.1 != t.1 && s.2 != t.2 && (next t.1 == s.2 || next t.1 == t.2)

def reach : Nat → State → State → Bool
  | 0, s, t => s == t
  | n+1, s, t => states.any fun u => reach n s u && step u t

theorem states_complete (s : State) : s ∈ states := by
  rcases s with ⟨a,b⟩
  exact List.mem_flatMap.mpr ⟨a,List.mem_finRange a,List.mem_map.mpr ⟨b,List.mem_finRange b,rfl⟩⟩

theorem all_three_aux : ∀ a b c : Color, reach 3 (a,a) (b,c) = true := by decide

theorem all_three (a : Color) (t : State) : reach 3 (a,a) t = true := all_three_aux a t.1 t.2

theorem predecessor_aux : ∀ b c : Color, states.any (fun u => step u (b,c)) = true := by decide

theorem predecessor (t : State) : states.any (fun u => step u t) = true := predecessor_aux t.1 t.2

theorem all_long (n : Nat) (a : Color) (t : State) : reach (n+3) (a,a) t = true := by
  induction n generalizing t with
  | zero => exact all_three a t
  | succ n ih =>
    change (states.any fun u => reach (n+3) (a,a) u && step u t) = true
    rw [List.any_eq_true]
    have hp := predecessor t
    rw [List.any_eq_true] at hp
    obtain ⟨u,hu,hs⟩ := hp
    exact ⟨u,hu,by simp [ih u,hs]⟩

def closes (n : Nat) (a b : Color) : Bool :=
  states.any fun t => reach n (a,a) t && (t.1 != b && t.2 == b)

theorem closes_two_ports : ∀ a b : Color, a ≠ b → closes 1 a b = true := by decide

theorem closes_three_edges : ∀ a b : Color, closes 2 a b = true := by decide

theorem closes_long (n : Nat) (a b : Color) : closes (n+3) a b = true := by
  unfold closes
  rw [List.any_eq_true]
  refine ⟨(next b,b), states_complete _, ?_⟩
  have h : ∀ b : Color, next b ≠ b := by decide
  change (reach (n+3) (a,a) (next b,b) && (next b != b && b == b)) = true
  simp [all_long n a, h b]

inductive Walk : Nat → State → State → Prop where
  | nil (s : State) : Walk 0 s s
  | snoc {n : Nat} {s u t : State} : Walk n s u → step u t = true → Walk (n+1) s t

theorem reach_sound (n : Nat) (s t : State) (h : reach n s t = true) : Walk n s t := by
  induction n generalizing t with
  | zero =>
    have he : s = t := by simpa [reach] using h
    subst t
    exact Walk.nil s
  | succ n ih =>
    change (states.any fun u => reach n s u && step u t) = true at h
    rw [List.any_eq_true] at h
    obtain ⟨u,_,hu⟩ := h
    have h' := Bool.and_eq_true_iff.mp hu
    exact Walk.snoc (ih u h'.1) h'.2

theorem closed_walk (n : Nat) (a b : Color) (h : closes n a b = true) :
    ∃ t : State, Walk n (a,a) t ∧ t.1 ≠ b ∧ t.2 = b := by
  unfold closes at h
  rw [List.any_eq_true] at h
  obtain ⟨t,_,ht⟩ := h
  have h' := Bool.and_eq_true_iff.mp ht
  have he := Bool.and_eq_true_iff.mp h'.2
  exact ⟨t,reach_sound n (a,a) t h'.1,by simpa using he.1,by simpa using he.2⟩

theorem shared_marker : ∀ a b : Color, a ≠ b →
    (next a = prev b ∧ next a ≠ a ∧ next a ≠ b) ∨
    (prev a = next b ∧ prev a ≠ a ∧ prev a ≠ b) := by decide

def Profile := Color → Nat

def target (b : Color) (P : Profile) : Prop :=
  P (next b) = 1 ∧ (P (prev b) = 0 ∨ P (prev b) = 2)

def unitSep (P Q : Profile) : Prop := ∃ c : Color,
  P c + 1 = Q c ∨ Q c + 1 = P c

theorem targets_separate (a b : Color) (P Q : Profile) (hne : a ≠ b)
    (hp : target a P) (hq : target b Q) : unitSep P Q := by
  rcases shared_marker a b hne with h | h
  · refine ⟨next a, ?_⟩
    rw [hp.1, h.1]
    rcases hq.2 with hq | hq <;> simp [hq]
  · refine ⟨prev a, ?_⟩
    rw [h.1,hq.1, ← h.1]
    rcases hp.2 with hp | hp <;> simp [hp]

def addColor (P : Profile) (c : Color) : Profile := fun i => P i + if i = c then 1 else 0

theorem distinct_next_prev : ∀ b : Color, next b ≠ prev b ∧ b ≠ next b ∧ b ≠ prev b := by decide

theorem bulk_preserves (b : Color) (P : Profile) (h : target b P) : target b (addColor P b) := by
  have hd := distinct_next_prev b
  unfold target addColor
  simpa [target,Ne.symm hd.2.1,Ne.symm hd.2.2] using h

theorem one_private_port (b : Color) (P : Profile)
    (hf : P (next b) = 1) (hg : P (prev b) = 0 ∨ P (prev b) = 1) :
    ∃ c : Color, c ≠ next b ∧ target b (addColor P c) := by
  have hd := distinct_next_prev b
  rcases hg with h | h
  · refine ⟨b, hd.2.1, ?_⟩
    simp [target,addColor,Ne.symm hd.2.1,Ne.symm hd.2.2,hf,h]
  · refine ⟨prev b,Ne.symm hd.1,?_⟩
    simp [target,addColor,hd.1,hf,h]

theorem fixed_marker_separates (b : Color) (P Q : Profile)
    (hp : target b P) (hq : Q (next b) = 0) : unitSep P Q := by
  exact ⟨next b, Or.inr (by simp [hp.1,hq])⟩

#print axioms all_long
#print axioms closes_two_ports
#print axioms closes_three_edges
#print axioms closes_long
#print axioms reach_sound
#print axioms closed_walk
#print axioms targets_separate
#print axioms bulk_preserves
#print axioms one_private_port
#print axioms fixed_marker_separates

end OnePort62
