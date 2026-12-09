import Std
namespace MarkedPath
abbrev V := Bool × Bool
def add (a b : V) : V := (xor a.1 b.1, xor a.2 b.2)
def det (a b : V) : Bool := xor (a.1 && b.2) (a.2 && b.1)
def nz (a : V) : Bool := a.1 || a.2

theorem det_add_right (a b c : V) : det a (add b c) = xor (det a b) (det a c) := by
  rcases a with ⟨a1,a2⟩; rcases b with ⟨b1,b2⟩; rcases c with ⟨c1,c2⟩
  cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> cases c1 <;> cases c2 <;> decide

def moment (a b : Bool) : Bool :=
  xor (xor ((!b) && true) ((!a) && true)) true

theorem moment_rule (a b : Bool) : moment a b = (a == b) := by
  cases a <;> cases b <;> decide

theorem marked_nonzero (a b : V) : det a b = true → nz (add a b) = true := by
  rcases a with ⟨a1,a2⟩; rcases b with ⟨b1,b2⟩
  cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> decide

theorem marked_lc (a b : V) : det (add a b) b = det a b := by
  rcases a with ⟨a1,a2⟩; rcases b with ⟨b1,b2⟩
  cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> decide

theorem neighbor_lc (a b : V) : det a (add b a) = det a b := by
  rcases a with ⟨a1,a2⟩; rcases b with ⟨b1,b2⟩
  cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> decide

theorem involution (a b : V) : add (add a b) b = a := by
  rcases a with ⟨a1,a2⟩; rcases b with ⟨b1,b2⟩
  cases a1 <;> cases a2 <;> cases b1 <;> cases b2 <;> decide

#print axioms det_add_right
#print axioms moment_rule
#print axioms marked_nonzero
#print axioms marked_lc
#print axioms neighbor_lc
#print axioms involution
end MarkedPath
