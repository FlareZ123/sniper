import Std

/- Exact local trajectory enumeration and integer support bounds for the
   forbidden-rectangle certificate. This does not formalize the graph-level
   clique-prefix averaging identity or execute the entire Python certificate. -/
namespace GoldenForbiddenRect8

def successors (old cap drop : Nat) (ok : Nat → Bool) : List Nat :=
  (List.range (cap + 1)).filter (fun d => decide (d ≤ old ∧ old ≤ d + drop) && ok d)

theorem mem_successors {old cap drop d : Nat} {ok : Nat → Bool} :
    d ∈ successors old cap drop ok ↔
    d ≤ cap ∧ d ≤ old ∧ old ≤ d + drop ∧ ok d = true := by
  simp [successors, Nat.lt_succ_iff, and_assoc]

def tails (next : Nat → Nat → List Nat) : Nat → Nat → Nat → List (List Nat)
  | 0, _, _ => [[]]
  | n+1, t, d => (next t d).flatMap fun e =>
      (tails next n (t+1) e).map fun p => e :: p

def LegalTail (next : Nat → Nat → List Nat) (t d : Nat) : List Nat → Prop
  | [] => True
  | e :: p => e ∈ next t d ∧ LegalTail next (t+1) e p

theorem legalTail_mem (next : Nat → Nat → List Nat) (t d : Nat) (p : List Nat)
    (h : LegalTail next t d p) : p ∈ tails next p.length t d := by
  induction p generalizing t d with
  | nil => simp [tails]
  | cons e p ih =>
    obtain ⟨he,hp⟩ := h
    simp only [List.length_cons, tails, List.mem_flatMap, List.mem_map]
    exact ⟨e, he, p, ih (t+1) e hp, rfl⟩

def maximum : List Int → Option Int
  | [] => none
  | a::xs => match maximum xs with
    | none => some a
    | some b => some (max a b)

theorem maximum_dom (x : Int) (xs : List Int) (hx : x ∈ xs) :
    ∃ m, maximum xs = some m ∧ x ≤ m := by
  induction xs with
  | nil => simp at hx
  | cons a xs ih =>
    rcases List.mem_cons.mp hx with h | h
    · subst x
      cases hm : maximum xs with
      | none => exact ⟨a, by simp [maximum, hm], by omega⟩
      | some b => exact ⟨max a b, by simp [maximum, hm], by omega⟩
    · obtain ⟨b,hb,hxb⟩ := ih h
      exact ⟨max a b, by simp [maximum, hb], by omega⟩

theorem trajectory_score_bound (next : Nat → Nat → List Nat) (t d : Nat)
    (p : List Nat) (score : List Nat → Int) (h : LegalTail next t d p) :
    ∃ m, maximum ((tails next p.length t d).map score) = some m ∧ score p ≤ m := by
  apply maximum_dom
  exact List.mem_map.mpr ⟨p,legalTail_mem next t d p h,rfl⟩

theorem sum_support_bound {α : Type} (xs : List α) (f g : α → Int)
    (h : ∀ x ∈ xs, f x ≤ g x) : (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : f x ≤ g x := h x (by simp)
    have ht : (xs.map f).sum ≤ (xs.map g).sum := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem negative_average_impossible (scores : List Int) (hne : scores ≠ [])
    (h : ∀ x ∈ scores, x < 0) : scores.sum < 0 := by
  induction scores with
  | nil => contradiction
  | cons a xs ih =>
    have ha := h a (by simp)
    cases xs with
    | nil => simpa using ha
    | cons b ys =>
      have ht : (b::ys).sum < 0 := ih (by simp) (fun x hx => h x (by simp [hx]))
      simp only [List.sum_cons] at *
      omega

end GoldenForbiddenRect8
#print axioms GoldenForbiddenRect8.mem_successors
#print axioms GoldenForbiddenRect8.legalTail_mem
#print axioms GoldenForbiddenRect8.maximum_dom
#print axioms GoldenForbiddenRect8.trajectory_score_bound
#print axioms GoldenForbiddenRect8.sum_support_bound
#print axioms GoldenForbiddenRect8.negative_average_impossible
