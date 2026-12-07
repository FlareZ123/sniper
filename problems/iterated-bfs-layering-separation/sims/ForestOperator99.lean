import Std

namespace ForestOperator99

set_option linter.unusedSectionVars false

variable {V : Type} [DecidableEq V]

/-- Finite neighbor lists for a simple undirected graph. No global finite vertex
    list is needed for the walk recurrence. -/
structure LocalGraph (V : Type) where
  adj : V → List V
  nodup : ∀ v, (adj v).Nodup
  symm : ∀ v u, u ∈ adj v → v ∈ adj u
  loopless : ∀ v, v ∉ adj v

def total (L : List V) (f : V → Nat) : Nat := (L.map f).sum

/-- Split the sum into the one specified list member and the other members. -/
theorem total_remove_one (L : List V) (hn : L.Nodup) (u : V) (hu : u ∈ L)
    (f : V → Nat) : total (L.filter (fun x => x != u)) f + f u = total L f := by
  induction L with
  | nil => simp at hu
  | cons x L ih =>
    have h := List.nodup_cons.mp hn
    by_cases he : x = u
    · subst x
      have hf : L.filter (fun x => x != u) = L := by
        apply List.filter_eq_self.mpr
        intro y hy
        simp
        exact fun e => h.1 (e ▸ hy)
      simp [total, hf]
      omega
    · have hmem : u ∈ L := by
        rcases List.mem_cons.mp hu with e | e
        · exact False.elim (he e.symm)
        · exact e
      have hi := ih h.2 hmem
      simp [total, he] at hi ⊢
      omega

/-- Sum of terms indexed by a list plus its pointwise companion. -/
theorem total_add (L : List V) (f g : V → Nat) :
    total L (fun x => f x + g x) = total L f + total L g := by
  induction L with
  | nil => rfl
  | cons x L ih =>
    simp [total] at ih ⊢
    omega

theorem total_const (L : List V) (c : Nat) :
    total L (fun _ => c) = L.length * c := by
  induction L with
  | nil => simp [total]
  | cons x L ih => simp [total] at ih ⊢; rw [ih, Nat.add_mul]; omega

theorem total_congr (L : List V) (f g : V → Nat)
    (h : ∀ x ∈ L, f x = g x) : total L f = total L g := by
  induction L with
  | nil => rfl
  | cons x L ih =>
    have hx := h x (by simp)
    have hl := ih (fun y hy => h y (by simp [hy]))
    simp [total] at hl ⊢
    rw [hx, hl]

/-- Each ordered distinct choice of excluded neighbor removes exactly one
    term. This is the degree-minus-one coefficient of the Ihara recurrence. -/
theorem total_exclusions (L : List V) (hn : L.Nodup) (f : V → Nat) :
    total L (fun u => total (L.filter (fun x => x != u)) f)
      = (L.length - 1) * total L f := by
  have h := total_congr L
    (fun u => total (L.filter (fun x => x != u)) f + f u)
    (fun _ => total L f) (fun u hu => total_remove_one L hn u hu f)
  rw [total_add, total_const] at h
  cases L with
  | nil => rfl
  | cons x L =>
    simp only [List.length_cons, Nat.add_sub_cancel] at h ⊢
    rw [Nat.add_mul, Nat.one_mul] at h
    omega

def allowed (prev : Option V) (u : V) : Bool :=
  match prev with
  | none => true
  | some x => u != x

/-- Count actual nonbacktracking walks from v to w with a possibly forbidden
    first step prev. Recursion allows repeated nonconsecutive vertices. -/
def count (G : LocalGraph V) (prev : Option V) (v w : V) : Nat → Nat
  | 0 => if v = w then 1 else 0
  | n+1 => total ((G.adj v).filter (allowed prev))
      (fun u => count G (some v) u w n)

def W (G : LocalGraph V) (v w : V) (n : Nat) : Nat := count G none v w n

theorem W_zero (G : LocalGraph V) (v w : V) : W G v w 0 = if v = w then 1 else 0 := rfl

theorem W_succ (G : LocalGraph V) (v w : V) (n : Nat) :
    W G v w (n+1) = total (G.adj v) (fun u => count G (some v) u w n) := by
  unfold W
  rw [count]
  change total ((G.adj v).filter (fun _ => true)) _ = _
  have hf : (G.adj v).filter (fun _ => true) = G.adj v := by
    apply List.filter_eq_self.mpr
    intro x hx
    rfl
  rw [hf]

theorem count_some_succ (G : LocalGraph V) (v u w : V) (n : Nat) :
    count G (some u) v w (n+1) = total ((G.adj v).filter (fun x => x != u))
      (fun x => count G (some v) x w n) := by
  rfl

theorem split_first (G : LocalGraph V) (v u w : V) (n : Nat) (hu : u ∈ G.adj v) :
    count G (some u) v w (n+1) + count G (some v) u w n = W G v w (n+1) := by
  rw [count_some_succ, W_succ]
  exact total_remove_one (G.adj v) (G.nodup v) u hu _

/-- Exact first-step recurrence for all lengths at least three. -/
theorem ihara_recurrence (G : LocalGraph V) (v w : V) (n : Nat) :
    W G v w (n+3) + ((G.adj v).length - 1) * W G v w (n+1) =
      total (G.adj v) (fun u => W G u w (n+2)) := by
  have h := total_congr (G.adj v)
    (fun u => count G (some v) u w (n+2) + count G (some u) v w (n+1))
    (fun u => W G u w (n+2))
    (fun u hu => split_first G u v w (n+1) (G.symm v u hu))
  rw [total_add, ← W_succ] at h
  have h2 := total_congr (G.adj v)
    (fun u => count G (some u) v w (n+1))
    (fun u => total ((G.adj v).filter (fun x => x != u))
      (fun x => count G (some v) x w n))
    (fun u _ => count_some_succ G v u w n)
  rw [h2, total_exclusions _ (G.nodup v), ← W_succ] at h
  exact h

/-- Length two uses degree instead of degree minus one, because the reversed
    walk then ends at the starting vertex. -/
theorem ihara_two (G : LocalGraph V) (v w : V) :
    W G v w 2 + (G.adj v).length * W G v w 0 =
      total (G.adj v) (fun u => W G u w 1) := by
  have h := total_congr (G.adj v)
    (fun u => count G (some v) u w 1 + count G (some u) v w 0)
    (fun u => W G u w 1)
    (fun u hu => split_first G u v w 0 (G.symm v u hu))
  rw [total_add, ← W_succ] at h
  have h2 := total_congr (G.adj v) (fun u => count G (some u) v w 0)
    (fun _ => W G v w 0) (fun _ _ => rfl)
  rw [h2, total_const] at h
  exact h

#print axioms total_remove_one
#print axioms total_exclusions
#print axioms ihara_recurrence
#print axioms ihara_two
end ForestOperator99
