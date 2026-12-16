import Std

/- Abstract soundness of conditional shared-word upper bounds. The state
   transition is a list of children, preserving path multiplicity. -/
namespace HierarchicalCaps3
variable {S A : Type}

abbrev Dist (S : Type) := List (S × Nat)

def weighted (D : Dist S) (f : S → Nat) : Nat :=
  D.foldr (fun p t => p.2 * f p.1 + t) 0

def next (T : S → A → List S) (D : Dist S) (a : A) : Dist S :=
  D.flatMap (fun p => (T p.1 a).map (fun s => (s,p.2)))

def count (T : S → A → List S) (terminal : S → Nat) : S → List A → Nat
  | s, [] => terminal s
  | s, a :: w => ((T s a).map (fun t => count T terminal t w)).sum

def eval (T : S → A → List S) (terminal : S → Nat)
    (D : Dist S) (w : List A) : Nat := weighted D (fun s => count T terminal s w)

theorem weighted_mono (D : Dist S) (f g : S → Nat)
    (H : ∀ s, f s ≤ g s) : weighted D f ≤ weighted D g := by
  induction D with
  | nil => simp [weighted]
  | cons p tail ih =>
    simp only [weighted, List.foldr_cons] at *
    exact Nat.add_le_add (Nat.mul_le_mul_left p.2 (H p.1)) ih

theorem weighted_append (D E : Dist S) (f : S → Nat) :
    weighted (D ++ E) f = weighted D f + weighted E f := by
  induction D with
  | nil => simp [weighted]
  | cons p t ih => simp only [List.cons_append, weighted, List.foldr_cons] at *; rw [ih, Nat.add_assoc]

theorem weighted_map_children (l : List S) (m : Nat) (f : S → Nat) :
    weighted (l.map (fun s => (s,m))) f = m * (l.map f).sum := by
  induction l with
  | nil => simp [weighted]
  | cons s t ih =>
    simp only [List.map_cons, weighted, List.foldr_cons, List.sum_cons] at *
    rw [ih, Nat.mul_add]

theorem weighted_next (T : S → A → List S) (D : Dist S) (a : A) (f : S → Nat) :
    weighted (next T D a) f = weighted D (fun s => ((T s a).map f).sum) := by
  induction D with
  | nil => simp [next, weighted]
  | cons p t ih =>
    change weighted (((T p.1 a).map (fun s => (s,p.2))) ++ next T t a) f = _
    rw [weighted_append, weighted_map_children, ih]
    rfl

theorem eval_step (T : S → A → List S) (terminal : S → Nat)
    (D : Dist S) (a : A) (w : List A) :
    eval T terminal D (a::w) = eval T terminal (next T D a) w := by
  unfold eval
  rw [weighted_next]
  rfl

-- A finite palette of actions, all of which may be shared by every state.
def maxOver (P : List A) (f : A → Nat) : Nat := (P.map f).foldr max 0

theorem maxOver_ge (P : List A) (f : A → Nat) (a : A) (ha : a ∈ P) :
    f a ≤ maxOver P f := by
  induction P with
  | nil => simp at ha
  | cons b tail ih =>
    simp only [List.mem_cons] at ha
    simp only [maxOver,List.map_cons,List.foldr_cons] at *
    rcases ha with h | h
    · subst b; exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih h) (Nat.le_max_right _ _)

-- B bounds arbitrary suffixes; C bounds suffixes with prescribed first action.
def hierarchy (T : S → A → List S) (P : List A) (B : S → Nat)
    (C : S → A → Nat) : Nat → Dist S → Nat
  | 0, D => weighted D B
  | r+1, D => maxOver P (fun a => min (weighted D (fun s => C s a))
      (hierarchy T P B C r (next T D a)))

theorem hierarchy_sound (T : S → A → List S) (terminal : S → Nat)
    (P : List A) (B : S → Nat) (C : S → A → Nat)
    (hB : ∀ s w, count T terminal s w ≤ B s)
    (hC : ∀ s a w, count T terminal s (a::w) ≤ C s a)
    (r : Nat) (D : Dist S) (w : List A)
    (hr : r ≤ w.length) (hP : ∀ a ∈ w, a ∈ P) :
    eval T terminal D w ≤ hierarchy T P B C r D := by
  induction r generalizing D w with
  | zero => exact weighted_mono D _ _ (fun s => hB s w)
  | succ r ih =>
    cases w with
    | nil => simp at hr
    | cons a t =>
      have ha : a ∈ P := hP a (by simp)
      have ht : ∀ b ∈ t, b ∈ P := fun b hb => hP b (by simp [hb])
      have hlen : r ≤ t.length := by simpa using hr
      have h1 : eval T terminal D (a::t) ≤ weighted D (fun s => C s a) :=
        weighted_mono D _ _ (fun s => hC s a t)
      have h2 : eval T terminal D (a::t) ≤ hierarchy T P B C r (next T D a) := by
        rw [eval_step]; exact ih _ _ hlen ht
      change eval T terminal D (a::t) ≤ maxOver P (fun a => min (weighted D (fun s => C s a)) (hierarchy T P B C r (next T D a)))
      exact Nat.le_trans (Nat.le_min.mpr ⟨h1,h2⟩)
        (maxOver_ge P (fun b => min (weighted D (fun s => C s b)) (hierarchy T P B C r (next T D b))) a ha)

-- Fully processed children can be replaced by any certified upper bounds.
theorem branch_prune_sound (P : List A) (f g : A → Nat)
    (h : ∀ a ∈ P, f a ≤ g a) (a : A) (ha : a ∈ P) :
    f a ≤ maxOver P g := Nat.le_trans (h a ha) (maxOver_ge P g a ha)

-- A tighter upper for the same node is always sound, even with incumbent pruning.
theorem tighten (x b c : Nat) (hb : x ≤ b) (hc : x ≤ c) : x ≤ min b c :=
  Nat.le_min.mpr ⟨hb,hc⟩

-- Exact normalized weight scaling; integer division of a certified bound is safe.
def scale (D : Dist S) (k : Nat) : Dist S := D.map (fun p => (p.1,k*p.2))

theorem weighted_scale (D : Dist S) (k : Nat) (f : S → Nat) :
    weighted (scale D k) f = k * weighted D f := by
  induction D with
  | nil => simp [weighted,scale]
  | cons p t ih =>
    simp only [scale,List.map_cons,weighted,List.foldr_cons] at *
    rw [ih, Nat.mul_add, Nat.mul_assoc]

theorem normalized_bound (x k b : Nat) (hk : 0 < k) (h : k*x ≤ b) : x ≤ b/k := by
  apply (Nat.le_div_iff_mul_le hk).2
  simpa [Nat.mul_comm] using h

#print axioms weighted_mono
#print axioms weighted_append
#print axioms weighted_map_children
#print axioms weighted_next
#print axioms eval_step
#print axioms maxOver_ge
#print axioms hierarchy_sound
#print axioms branch_prune_sound
#print axioms tighten
#print axioms weighted_scale
#print axioms normalized_bound
end HierarchicalCaps3
