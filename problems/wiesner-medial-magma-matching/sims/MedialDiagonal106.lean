import Std

namespace MedialDiagonal106

def choose2 (n : Nat) : Nat := n * (n - 1) / 2

def pairs (a : Nat) : List Nat :=
  (List.range (2*a)).flatMap fun w =>
    List.replicate (((List.range a).filter fun i => i < w-i && w-i < a && i ≤ w).length) w

def balanced (items : List Nat) (count colors : Nat) : Nat :=
  colors * ((items.take (count / colors)).sum) +
  (count % colors) * (items[count / colors]?.getD 0)

def loopCost (a m : Nat) : Nat := balanced (List.range a) a m

def pairCost (a m : Nat) : Nat := balanced (pairs a) (choose2 a) m

def splitCost (a m : Nat) : Nat := loopCost a m + pairCost a m

theorem split_values :
    splitCost 10 7 = 137 ∧ splitCost 11 7 = 188 ∧
    splitCost 11 6 = 203 ∧ splitCost 12 6 = 270 := by decide

theorem eighteen_split : loopCost 11 7 = 4 ∧ pairCost 11 7 = 184 := by decide

theorem pair_threshold :
    ((pairs 11).filter (· < 5)).length = 6 ∧
    ((pairs 11).filter (· < 5)).sum = 17 ∧
    ((pairs 11).filter (· = 5)).length = 3 := by decide

theorem local_profile (e : Fin 7) :
    45 ≤ choose2 (11 - e.val) + 3 * choose2 (e.val + 1) := by
  have h : ∀ i : Fin 7, 45 ≤ choose2 (11 - i.val) + 3 * choose2 (i.val + 1) := by decide
  exact h e

theorem local_equality (e : Fin 7) :
    choose2 (11 - e.val) + 3 * choose2 (e.val + 1) = 45 ↔ e.val = 2 := by
  have h : ∀ i : Fin 7, (choose2 (11 - i.val) + 3 * choose2 (i.val + 1) = 45 ↔ i.val = 2) := by decide
  exact h e

theorem sum_equality (es : List (Fin 7))
    (hlen : es.length = 7)
    (hM : (es.map (fun e => choose2 (11-e.val))).sum ≤ 252)
    (hP : (es.map (fun e => choose2 (e.val+1))).sum ≤ 21) :
    ∀ e ∈ es, e.val = 2 := by
  have aux : ∀ xs : List (Fin 7),
      45 * xs.length ≤ (xs.map (fun e => choose2 (11-e.val))).sum +
        3 * (xs.map (fun e => choose2 (e.val+1))).sum := by
    intro xs
    induction xs with
    | nil => simp
    | cons x xs ih =>
      have hx := local_profile x
      simp only [List.length_cons, List.map_cons, List.sum_cons]
      omega
  have rigid : ∀ xs : List (Fin 7),
      (xs.map (fun e => choose2 (11-e.val))).sum +
        3 * (xs.map (fun e => choose2 (e.val+1))).sum ≤ 45 * xs.length →
      ∀ e ∈ xs, e.val = 2 := by
    intro xs
    induction xs with
    | nil => simp
    | cons x xs ih =>
      intro h e he
      have hx := local_profile x
      have ht := aux xs
      simp only [List.length_cons, List.map_cons, List.sum_cons] at h
      have hex : choose2 (11-x.val) + 3 * choose2 (x.val+1) = 45 := by omega
      have htail : (xs.map (fun e => choose2 (11-e.val))).sum +
          3 * (xs.map (fun e => choose2 (e.val+1))).sum ≤ 45 * xs.length := by omega
      rcases List.mem_cons.mp he with he | he
      · subst e; exact (local_equality x).mp hex
      · exact ih htail e he
  apply rigid es
  omega

#print axioms split_values
#print axioms eighteen_split
#print axioms pair_threshold
#print axioms local_profile
#print axioms local_equality
#print axioms sum_equality
end MedialDiagonal106
