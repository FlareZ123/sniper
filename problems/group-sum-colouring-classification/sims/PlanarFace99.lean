import Std

namespace PlanarFace99

-- A face boundary is a word in the two bipartition signs. The grammar
-- records deletion of adjacent opposite pairs and adjacent equal triples.
def sign (b : Bool) : Int := if b then 1 else -1

def surplus : List Bool -> Int
  | [] => 0
  | b :: w => sign b + surplus w

@[simp] theorem surplus_nil : surplus [] = 0 := rfl
@[simp] theorem surplus_cons (b : Bool) (w : List Bool) :
    surplus (b :: w) = sign b + surplus w := rfl

@[simp] theorem surplus_append (l r : List Bool) :
    surplus (l ++ r) = surplus l + surplus r := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih, Int.add_assoc]

@[simp] theorem opposite_cancel (a b : Bool) (h : a ≠ b) :
    sign a + sign b = 0 := by
  cases a <;> cases b <;> simp_all [sign]

theorem triple_multiple (a : Bool) :
    (sign a + sign a + sign a) % 3 = 0 := by
  cases a <;> decide

inductive Fillable : List Bool -> Prop where
  | nil : Fillable []
  | pair (l r : List Bool) (a b : Bool) (hab : a ≠ b)
      (rest : Fillable (l ++ r)) : Fillable (l ++ (a :: b :: r))
  | triple (l r : List Bool) (a : Bool)
      (rest : Fillable (l ++ r)) : Fillable (l ++ (a :: a :: a :: r))

-- Unless a word is empty, a singleton, or a two-letter constant word,
-- it contains a contiguous opposite pair or a contiguous equal triple.
theorem local_reduction (w : List Bool) :
    w = [] \/ (∃ a, w = [a]) \/ (∃ a, w = [a,a]) \/
      (∃ l r a b, a ≠ b /\ w = l ++ (a :: b :: r)) \/
      (∃ l r a, w = l ++ (a :: a :: a :: r)) := by
  cases w with
  | nil => exact Or.inl rfl
  | cons a t =>
    cases t with
    | nil => exact Or.inr (Or.inl ⟨a,rfl⟩)
    | cons b t =>
      by_cases hab : a = b
      · subst b
        cases t with
        | nil => exact Or.inr (Or.inr (Or.inl ⟨a,rfl⟩))
        | cons c r =>
          by_cases hac : a = c
          · subst c
            exact Or.inr (Or.inr (Or.inr (Or.inr ⟨[],r,a,rfl⟩)))
          · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨[a],r,a,c,hac,rfl⟩)))
      · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨[],t,a,b,hab,rfl⟩)))

-- The exact face-filling criterion. The topology is the usual adjacent
-- deletion drawing in a disc, not a premise of this arithmetic theorem.
theorem fillable_iff (w : List Bool) : Fillable w <-> surplus w % 3 = 0 := by
  constructor
  · intro h
    induction h with
    | nil => decide
    | pair l r a b hab rest ih =>
      have hc := opposite_cancel a b hab
      simp only [surplus_append, surplus_cons] at ih ⊢
      omega
    | triple l r a rest ih =>
      cases a <;> simp only [surplus_append, surplus_cons, sign, Bool.false_eq_true, ite_false, ite_true] at ih ⊢ <;> omega
  · intro h
    induction w using (measure List.length).wf.induction with
    | h w ih =>
      rcases local_reduction w with h0 | h1 | h2 | hp | ht
      · subst w; exact Fillable.nil
      · obtain ⟨a, ha⟩ := h1
        subst w
        cases a <;> simp [surplus, sign] at h
      · obtain ⟨a, ha⟩ := h2
        subst w
        cases a <;> simp [surplus, sign] at h
      · obtain ⟨l,r,a,b,hab,he⟩ := hp
        subst w
        apply Fillable.pair l r a b hab
        apply ih (l ++ r)
        · change (l ++ r).length < _
          simp
          omega
        · have hc := opposite_cancel a b hab
          simp only [surplus_append, surplus_cons] at h ⊢
          omega
      · obtain ⟨l,r,a,he⟩ := ht
        subst w
        apply Fillable.triple l r a
        apply ih (l ++ r)
        · change (l ++ r).length < _
          simp
          omega
        · cases a <;> simp only [surplus_append, surplus_cons, sign, Bool.false_eq_true, ite_false, ite_true] at h ⊢ <;> omega

-- A dual-tree edge with one movable stub of each sign can correct any
-- child-face residue while preserving total signed surplus.
theorem face_adjust (child parent : Int) :
    exists d : Int, -1 <= d /\ d <= 1 /\
      (child + d) % 3 = 0 /\ (child + d) + (parent - d) = child + parent := by
  by_cases h0 : child % 3 = 0
  · exact ⟨0, by omega, by omega, by omega, by omega⟩
  by_cases h1 : child % 3 = 1
  · exact ⟨-1, by omega, by omega, by omega, by omega⟩
  · exact ⟨1, by omega, by omega, by omega, by omega⟩

theorem global_deficit (black white edges : Nat)
    (hb : edges <= 3*black) (hw : edges <= 3*white) :
    ((3*black-edges : Nat) : Int) - ((3*white-edges : Nat) : Int) =
      3 * ((black : Int) - (white : Int)) := by omega

theorem root_divisibility (root others total : Int)
    (h : root + others = total) (ho : others % 3 = 0) (ht : total % 3 = 0) :
    root % 3 = 0 := by omega

-- Exact branch-order arithmetic: m <= 3n/2; stretch at most 42 per edge.
theorem stretched_bound (n m : Nat) (h : 2*m <= 3*n) :
    n + 42*m <= 64*n := by omega

-- A connected stretched graph has at most n+2 missing stubs. Each pair
-- uses one free wire, each triple three free wires and one dummy vertex.
theorem completion_bound (n m pairs triples : Nat)
    (hconn : n <= m+1) (hdef : 2*m <= 3*n)
    (hgroups : 2*pairs+3*triples = 3*n-2*m) :
    2049*n + 62*(pairs+3*triples) + triples <= 2112*n+126 := by omega

#print axioms surplus_append
#print axioms fillable_iff
#print axioms face_adjust
#print axioms global_deficit
#print axioms root_divisibility
#print axioms stretched_bound
#print axioms completion_bound
end PlanarFace99
