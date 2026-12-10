import Std
namespace PairCapacity94

-- The proof is independent of the alphabet and of its additive structure.
-- In the concrete application Safe means all nonempty subset sums avoid
-- {0,S} union the forbidden binary-zero singleton sums.
variable {α : Type} [BEq α] [LawfulBEq α]

theorem sum_map_mono (d : List α) (f g : α → Nat)
    (h : ∀ a ∈ d, f a ≤ g a) : (d.map f).sum ≤ (d.map g).sum := by
  induction d with
  | nil => simp
  | cons a d ih =>
    simp only [List.map_cons, List.sum_cons]
    have ha := h a (by simp)
    have hd := ih (fun b hb => h b (by simp [hb]))
    omega

theorem count_step (a : α) (s d : List α) (ha : a ∈ d) :
    (d.map (fun x => s.count x)).sum + 1 ≤
      (d.map (fun x => (a :: s).count x)).sum := by
  induction d with
  | nil => simp at ha
  | cons b d ih =>
    simp only [List.map_cons, List.sum_cons]
    by_cases hab : a = b
    · subst b
      have hd := sum_map_mono d (fun x => s.count x)
        (fun x => (a :: s).count x) (fun x _ => List.count_le_count_cons)
      simp only [List.count_cons_self]
      omega
    · have hd : a ∈ d := (List.mem_cons.mp ha).resolve_left hab
      have h := ih hd
      simp only [List.count_cons_of_ne hab]
      omega

theorem covered_count (s d : List α) (h : ∀ a ∈ s, a ∈ d) :
    s.length ≤ (d.map (fun x => s.count x)).sum := by
  induction s with
  | nil => simp
  | cons a s ih =>
    have ha := h a (by simp)
    have hs := ih (fun x hx => h x (by simp [hx]))
    have ht := count_step a s d ha
    simp only [List.length_cons]
    omega

theorem capacity_sound (safe : List α → Prop)
    (mono : ∀ {p q : List α}, List.Sublist p q → safe q → safe p)
    (p s d : List α) (cap : α → Nat)
    (cover : ∀ a ∈ s, a ∈ d)
    (blocked : ∀ a ∈ d, ¬ safe (p ++ List.replicate (cap a + 1) a))
    (good : safe (p ++ s)) : s.length ≤ (d.map cap).sum := by
  have hcount : ∀ a ∈ d, s.count a ≤ cap a := by
    intro a ha
    by_cases h : s.count a ≤ cap a
    · exact h
    have hle : cap a + 1 ≤ s.count a := by omega
    have hr : List.Sublist (List.replicate (cap a + 1) a) s := List.replicate_sublist_iff.mpr hle
    have hp : List.Sublist (p ++ List.replicate (cap a + 1) a) (p ++ s) :=
      List.Sublist.append (List.Sublist.refl p) hr
    exact False.elim (blocked a ha (mono hp good))
  exact Nat.le_trans (covered_count s d cover)
    (sum_map_mono d (fun x => s.count x) cap hcount)

-- Fixed-copy caps from the exponent-five obstruction, or any separate
-- already-established necessary count cap, are equally valid.
theorem mixed_capacity_sound (safe : List α → Prop)
    (mono : ∀ {p q : List α}, List.Sublist p q → safe q → safe p)
    (p s d : List α) (cap : α → Nat)
    (cover : ∀ a ∈ s, a ∈ d)
    (blocked : ∀ a ∈ d, s.count a ≤ cap a ∨
      ¬ safe (p ++ List.replicate (cap a + 1) a))
    (good : safe (p ++ s)) : s.length ≤ (d.map cap).sum := by
  have hcount : ∀ a ∈ d, s.count a ≤ cap a := by
    intro a ha
    rcases blocked a ha with h | h
    · exact h
    · by_cases hc : s.count a ≤ cap a
      · exact hc
      have hle : cap a + 1 ≤ s.count a := by omega
      have hr : List.Sublist (List.replicate (cap a + 1) a) s := List.replicate_sublist_iff.mpr hle
      exact False.elim (h (mono (List.Sublist.append (List.Sublist.refl p) hr) good))
  exact Nat.le_trans (covered_count s d cover)
    (sum_map_mono d (fun x => s.count x) cap hcount)

abbrev F := Fin 5
abbrev V := F × F × F × F
def zero : V := (0,0,0,0)
def add (x y : V) : V := (x.1+y.1,x.2.1+y.2.1,x.2.2.1+y.2.2.1,x.2.2.2+y.2.2.2)
def total : List V → V
  | [] => zero
  | a::l => add a (total l)
def Safe (bad : V → Prop) (l : List V) : Prop :=
  ∀ s, List.Sublist s l → s ≠ [] → ¬ bad (total s)
theorem safe_sublist (bad : V → Prop) {p q : List V} (h : List.Sublist p q)
    (hq : Safe bad q) : Safe bad p := by
  intro s hs hn
  exact hq s (hs.trans h) hn

theorem five_scalar : ∀ x : F, x+(x+(x+(x+x)))=0 := by decide

theorem five_copies (a : V) : total (List.replicate 5 a) = zero := by
  rcases a with ⟨a,b,c,d⟩
  simp [List.replicate, total, add, zero, five_scalar]

theorem count_le_four (bad : V → Prop) (p : List V) (a : V)
    (hzero : bad zero) (h : Safe bad p) : p.count a ≤ 4 := by
  by_cases hn : p.count a ≤ 4
  · exact hn
  have hr : List.Sublist (List.replicate 5 a) p := List.replicate_sublist_iff.mpr (by omega)
  have hf := h _ hr (by simp)
  rw [five_copies] at hf
  exact False.elim (hf hzero)

#print axioms capacity_sound
#print axioms mixed_capacity_sound
#print axioms safe_sublist
#print axioms count_le_four
end PairCapacity94
