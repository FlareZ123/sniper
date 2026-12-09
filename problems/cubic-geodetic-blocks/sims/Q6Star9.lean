import Lean

namespace Q6Star9

-- Vertices: e=0, u_i=i+1, o_i=i+4 for i=0,1,2.
-- Edges 0,1,2 are inner; edges 3,4,5 are outer.
def ends (a : Fin 6) : Fin 7 × Fin 7 :=
  if a.val < 3 then (0, ⟨a.val+1, by omega⟩)
  else (⟨a.val-2, by omega⟩, ⟨a.val+1, by omega⟩)

def adj (a b : Fin 7) : Bool :=
  (a.val == 0 && b.val >= 1 && b.val <= 3) ||
  (b.val == 0 && a.val >= 1 && a.val <= 3) ||
  (a.val >= 1 && a.val <= 3 && b.val == a.val+3) ||
  (b.val >= 1 && b.val <= 3 && a.val == b.val+3)

def separate (a b : Fin 6) : Bool :=
  let (p,q) := ends a
  let (r,s) := ends b
  !(p == r || p == s || q == r || q == s ||
    adj p r || adj p s || adj q r || adj q s)

theorem induced_triple_outer : ∀ a b c : Fin 6,
    separate a b = true → separate a c = true → separate b c = true →
    3 <= a.val ∧ 3 <= b.val ∧ 3 <= c.val := by decide

theorem only_outer_triple : ∀ a b c : Fin 6,
    a.val < b.val → b.val < c.val → separate a b = true →
    separate a c = true → separate b c = true →
    a.val = 3 ∧ b.val = 4 ∧ c.val = 5 := by decide

-- Every simple three-edge path has center internal and one u endpoint.
def distinct4 (a b c d : Fin 7) : Bool :=
  !(a == b || a == c || a == d || b == c || b == d || c == d)
theorem triple_run_shape : ∀ a b c d : Fin 7,
    distinct4 a b c d = true → adj a b = true → adj b c = true →
    adj c d = true →
    ((1 <= a.val ∧ a.val <= 3 ∧ b.val = 0 ∧ 4 <= d.val) ∨
      (4 <= a.val ∧ c.val = 0 ∧ 1 <= d.val ∧ d.val <= 3)) := by decide

-- A leaf has a unique D neighbor.
theorem leaf_neighbor : ∀ a b : Fin 7, 4 <= a.val → adj a b = true →
    b.val + 3 = a.val := by decide

-- For O-O paths, total weight below 6 is possible only by one or two OO edges.
theorem short_OO (m k : Nat) (he : m % 2 = 0)
    (hpos : 0 < 3*m + 2*k) (hshort : 3*m + 2*k < 6) :
    m = 0 ∧ (k = 1 ∨ k = 2) := by omega

#print axioms induced_triple_outer
#print axioms only_outer_triple
#print axioms triple_run_shape
#print axioms leaf_neighbor
#print axioms short_OO
end Q6Star9
