import Std

/-! Core formalization: two fixed-point-free involutions admit a common
    sign assignment, pair cancellation, and a sharp triangle obstruction.
    Darts and the Euler circuit interpretation are in the manuscript. -/
namespace RotationDiscrepancy81

variable {D : Type}

def walk (step : Bool → D → D) : List Bool → D → D
  | [], x => x
  | b::w, x => walk step w (step b x)

theorem walk_append (step : Bool → D → D) (u v : List Bool) (x : D) :
    walk step (u ++ v) x = walk step v (walk step u x) := by
  induction u generalizing x with
  | nil => rfl
  | cons b u ih => simpa [walk] using ih (step b x)

theorem walk_reverse (step : Bool → D → D)
    (inv : ∀ b x, step b (step b x) = x) (w : List Bool) (x : D) :
    walk step w.reverse (walk step w x) = x := by
  induction w generalizing x with
  | nil => rfl
  | cons b w ih =>
    rw [List.reverse_cons, walk_append]
    simp [walk, ih, inv]

-- If a word has no adjacent repetition, an odd length forces its two ends equal.
def alternating : List Bool → Prop
  | [] => True
  | [_] => True
  | a::b::t => a ≠ b ∧ alternating (b::t)

theorem alternating_or_repeat (w : List Bool) :
    alternating w ∨ ∃ u v b, w = u ++ [b,b] ++ v := by
  induction w with
  | nil => exact Or.inl (by simp [alternating])
  | cons a t ih =>
    rcases ih with ha | ⟨u,v,b,h⟩
    · cases t with
      | nil => exact Or.inl (by simp [alternating])
      | cons c t =>
        by_cases h : a = c
        · subst c
          exact Or.inr ⟨[],t,a,rfl⟩
        · exact Or.inl ⟨h,ha⟩
    · exact Or.inr ⟨a::u,v,b,by simp [h]⟩

theorem alternating_ends (a b : Bool) (w : List Bool)
    (h : alternating (a :: (w ++ [b]))) :
    (a = b) ↔ w.length % 2 = 1 := by
  induction w generalizing a with
  | nil => simp [alternating] at h; simp [h]
  | cons c w ih =>
    have h1 : a ≠ c := h.1
    have h2 := (ih c h.2)
    cases a <;> cases b <;> cases c <;> simp_all <;> omega

theorem snoc_cases (w : List Bool) : w = [] ∨ ∃ v b, w = v ++ [b] := by
  induction w with
  | nil => exact Or.inl rfl
  | cons a t ih =>
    rcases ih with h | ⟨v,b,h⟩
    · exact Or.inr ⟨[],a,by simp [h]⟩
    · exact Or.inr ⟨a::v,b,by simp [h]⟩

theorem odd_walk_no_fix (step : Bool → D → D)
    (inv : ∀ b x, step b (step b x) = x)
    (free : ∀ b x, step b x ≠ x)
    (w : List Bool) (x : D) (odd : w.length % 2 = 1) : walk step w x ≠ x := by
  have main : ∀ (n : Nat) (w : List Bool) (x : D), w.length = n →
      w.length % 2 = 1 → walk step w x ≠ x := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro w x hn odd
      rcases alternating_or_repeat w with ha | ⟨u,v,b,he⟩
      · cases w with
        | nil => simp at odd
        | cons a t =>
          rcases snoc_cases t with ht | ⟨w,b,ht⟩
          · subst t
            simpa [walk] using free a x
          · subst t
            have hab : a = b := (alternating_ends a b w ha).2 (by simp at odd; omega)
            subst b
            intro h
            have hh : step a (walk step w (step a x)) = x := by
              simpa [walk, walk_append] using h
            have hh' : walk step w (step a x) = step a x := by
              have := congrArg (step a) hh
              simpa [inv] using this
            exact (ih w.length (by simp at hn; omega) w (step a x) rfl (by simp at odd; omega)) hh'
      · subst w
        have hd : walk step (u ++ [b,b] ++ v) x = walk step (u ++ v) x := by
          simp [walk_append, walk, inv]
        rw [hd]
        exact ih (u ++ v).length (by simp at hn ⊢; omega) (u ++ v) x rfl (by simp at odd ⊢; omega)
  exact main w.length w x rfl odd

-- Connectivity by arbitrary words is symmetric and transitive.
def Reach (step : Bool → D → D) (x y : D) : Prop := ∃ w, walk step w x = y

theorem reach_refl (step : Bool → D → D) (x : D) : Reach step x x := ⟨[],rfl⟩

theorem reach_symm (step : Bool → D → D) (inv : ∀ b x, step b (step b x) = x)
    {x y : D} (h : Reach step x y) : Reach step y x := by
  obtain ⟨w, rfl⟩ := h
  exact ⟨w.reverse, walk_reverse step inv w x⟩

theorem reach_trans (step : Bool → D → D) {x y z : D}
    (h : Reach step x y) (g : Reach step y z) : Reach step x z := by
  obtain ⟨u,rfl⟩ := h
  obtain ⟨v,rfl⟩ := g
  exact ⟨u++v, walk_append step u v x⟩

theorem walk_parity_unique (step : Bool → D → D)
    (inv : ∀ b x, step b (step b x) = x)
    (free : ∀ b x, step b x ≠ x)
    (u v : List Bool) (x : D) (same : walk step u x = walk step v x) :
    u.length % 2 = v.length % 2 := by
  by_cases h : u.length % 2 = v.length % 2
  · exact h
  · exfalso
    have odd : (u ++ v.reverse).length % 2 = 1 := by simp; omega
    apply odd_walk_no_fix step inv free (u ++ v.reverse) x odd
    rw [walk_append, same, walk_reverse step inv]

-- Choose one common representative for each connected component.
noncomputable def componentRoot (step : Bool → D → D) (x : D) : D :=
  Classical.choose (show ∃ r : D, Reach step x r from ⟨x, reach_refl step x⟩)

-- Choosing directly from the predicate (not from the displayed proof's witness)
-- ensures propositionally equal predicates produce equal representatives.
theorem componentRoot_eq (step : Bool → D → D)
    (inv : ∀ b x, step b (step b x) = x) {x y : D}
    (h : Reach step x y) : componentRoot step x = componentRoot step y := by
  unfold componentRoot
  have hp : (fun r => Reach step x r) = (fun r => Reach step y r) := by
    funext r
    apply propext
    exact ⟨fun g => reach_trans step (reach_symm step inv h) g, fun g => reach_trans step h g⟩
  -- dependent choice congruence, independent of proof arguments
  congr 1

noncomputable def representativeWalk (step : Bool → D → D) (x : D) : List Bool :=
  Classical.choose (Classical.choose_spec (show ∃ r : D, Reach step x r from ⟨x, reach_refl step x⟩))

theorem representativeWalk_spec (step : Bool → D → D) (x : D) :
    walk step (representativeWalk step x) x = componentRoot step x :=
  Classical.choose_spec (Classical.choose_spec (show ∃ r : D, Reach step x r from ⟨x, reach_refl step x⟩))

-- A common bipartition of the union of the two matchings.
theorem two_involutions_bipartite (step : Bool → D → D)
    (inv : ∀ b x, step b (step b x) = x)
    (free : ∀ b x, step b x ≠ x) :
    ∃ sign : D → Bool, ∀ b x, sign (step b x) = !sign x := by
  let sign (x : D) := (representativeWalk step x).length % 2 == 1
  refine ⟨sign, ?_⟩
  intro b x
  have hr : componentRoot step x = componentRoot step (step b x) :=
    componentRoot_eq step inv ⟨[b],rfl⟩
  have he : walk step (b::representativeWalk step (step b x)) x = walk step (representativeWalk step x) x := by
    simpa [walk, representativeWalk_spec] using hr.symm
  have hp := walk_parity_unique step inv free _ _ x he
  simp only [List.length_cons] at hp
  have ha : (representativeWalk step x).length % 2 = 0 ∨ (representativeWalk step x).length % 2 = 1 := by omega
  have hb : (representativeWalk step (step b x)).length % 2 = 0 ∨ (representativeWalk step (step b x)).length % 2 = 1 := by omega
  rcases ha with ha | ha <;> rcases hb with hb | hb <;> simp [sign,ha,hb] <;> omega

def pref (a : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => pref a n + a n

theorem prefix_even (a : Nat → Int) (h : ∀ k, a (2*k) + a (2*k+1) = 0)
    (n : Nat) : pref a (2*n) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [show 2*(n+1)=2*n+1+1 by omega, pref, pref, ih]
    have := h n
    omega

theorem prefix_bound (a : Nat → Int) (h : ∀ k, a (2*k) + a (2*k+1) = 0)
    (unit : ∀ k, -1 ≤ a k ∧ a k ≤ 1) (n : Nat) :
    -1 ≤ pref a n ∧ pref a n ≤ 1 := by
  let k := n/2
  have hn : n = 2*k ∨ n = 2*k+1 := by dsimp [k]; omega
  rcases hn with hn | hn
  · rw [hn, prefix_even a h]; omega
  · rw [hn, pref, prefix_even a h]; have := unit (2*k); omega

def segment (a : Nat → Int) (i : Nat) : Nat → Int
  | 0 => 0
  | l+1 => segment a i l + a (i+l)

theorem segment_prefix (a : Nat → Int) (i l : Nat) :
    segment a i l = pref a (i+l) - pref a i := by
  induction l with
  | zero => simp [segment]
  | succ l ih => simp [segment, pref, ih]; omega

theorem segment_bound (a : Nat → Int) (h : ∀ k, a (2*k) + a (2*k+1) = 0)
    (unit : ∀ k, -1 ≤ a k ∧ a k ≤ 1) (i l : Nat) :
    -2 ≤ segment a i l ∧ segment a i l ≤ 2 := by
  rw [segment_prefix]
  have := prefix_bound a h unit i
  have := prefix_bound a h unit (i+l)
  omega

theorem odd_triangle_phase (x y z : Bool) :
    ¬ (x = !y ∧ y = !z ∧ z = !x) := by cases x <;> cases y <;> cases z <;> decide

#print axioms two_involutions_bipartite
#print axioms segment_bound
#print axioms odd_triangle_phase

end RotationDiscrepancy81
