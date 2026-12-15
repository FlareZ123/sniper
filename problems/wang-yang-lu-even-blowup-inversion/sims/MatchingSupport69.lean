import Lean

/-!
The diagonal restrictions on W = span(e_i+e_j, e_i+e_k) are the three
rank-one forms (1,1), (0,1), and (1,0) in Sym_2(F_2). Thus every symmetric
2-by-2 form is cancellable by choosing a subset of the three coordinates.
-/

def xor2 (a b : Bool) : Bool := a != b

def diagonal11 (d_i d_j : Bool) : Bool := xor2 d_i d_j
def diagonal22 (d_i d_k : Bool) : Bool := xor2 d_i d_k
def diagonal12 (d_i : Bool) : Bool := d_i

theorem diagonal_cancel_2x2 (a b c : Bool) :
    ∃ d_i d_j d_k : Bool,
      xor2 a (diagonal11 d_i d_j) = false ∧
      xor2 b (diagonal22 d_i d_k) = false ∧
      xor2 c (diagonal12 d_i) = false := by
  refine ⟨c, xor2 a c, xor2 b c, ?_, ?_, ?_⟩
  · cases a <;> cases c <;> simp [diagonal11, xor2]
  · cases b <;> cases c <;> simp [diagonal22, xor2]
  · simp [diagonal12, xor2]

#print axioms diagonal_cancel_2x2
