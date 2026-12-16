import Std

namespace SignedCubeFive77

def wt (x : Nat) : Nat := (List.range 5).countP (fun i => x.testBit i)

theorem hamming_bound_five :
    ((List.range 31).map (fun i =>
      let w := wt (i+1)
      if w ≤ 3 then 3-w else w-3)).sum = 27 := by decide

theorem zero_five (w : Int) (lo : -9 ≤ w) (hi : w ≤ 9)
    (even : w % 2 = 0) (res : (w+1) % 5 = 0) :
    w = 4 ∨ w = -6 := by omega

theorem zero_seven (w : Int) (lo : -9 ≤ w) (hi : w ≤ 9)
    (even : w % 2 = 0) (res : (w+1) % 7 = 0) :
    w = 6 ∨ w = -8 := by omega

theorem zero_eleven (w : Int) (lo : -9 ≤ w) (hi : w ≤ 9)
    (even : w % 2 = 0) (res : (w+1) % 11 = 0) :
    False := by omega

theorem zero_thirteen (w : Int) (lo : -9 ≤ w) (hi : w ≤ 9)
    (even : w % 2 = 0) (res : (w+1) % 13 = 0) :
    False := by omega

def singleMark (t u : Nat) : Nat := if t = 1 ∧ u = 0 then 1 else 0

theorem class_cost (t u : Nat) (h : 0 < t+u) :
    t + t%2 ≤ 2*(t+u-1) + 2*singleMark t u := by
  unfold singleMark
  split
  · omega
  · omega

def marks (xs : List (Nat × Nat)) : Nat := (xs.map Prod.fst).sum
def odds (xs : List (Nat × Nat)) : Nat := (xs.map (fun x => x.1%2)).sum
def cost (xs : List (Nat × Nat)) : Nat := (xs.map (fun x => x.1+x.2-1)).sum
def singles (xs : List (Nat × Nat)) : Nat :=
  (xs.map (fun x => singleMark x.1 x.2)).sum

theorem total_cost (xs : List (Nat × Nat))
    (h : ∀ x ∈ xs, 0 < x.1+x.2) :
    marks xs + odds xs ≤ 2*cost xs + 2*singles xs := by
  induction xs with
  | nil => simp [marks, odds, cost, singles]
  | cons a xs ih =>
    have ha : 0 < a.1+a.2 := h a (by simp)
    have hxs : ∀ x ∈ xs, 0 < x.1+x.2 := by
      intro x hx
      exact h x (by simp [hx])
    have h1 := class_cost a.1 a.2 ha
    have h2 := ih hxs
    simp [marks, odds, cost, singles] at h2 ⊢
    omega

theorem grouped_aligned_conflict (xs : List (Nat × Nat))
    (h : ∀ x ∈ xs, 0 < x.1+x.2)
    (hm : marks xs = 6) (ho : 4 ≤ odds xs)
    (hc : cost xs ≤ 3) (hs : singles xs ≤ 1) : False := by
  have hh := total_cost xs h
  omega

#print axioms hamming_bound_five
#print axioms zero_five
#print axioms zero_seven
#print axioms zero_eleven
#print axioms zero_thirteen
#print axioms class_cost
#print axioms total_cost
#print axioms grouped_aligned_conflict

end SignedCubeFive77
