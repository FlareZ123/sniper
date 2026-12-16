import Std

/-! Small exact certificate for the local five-dimensional coherence lemma.
The manuscript proves the passage to the scalar conditions analytically. -/
namespace Spread38
abbrev Points := List Nat

def xor (x y : Nat) : Nat := x ^^^ y
def x3 (x y z : Nat) : Nat := xor (xor x y) z
def E : Points := [0,1,2,3]
def GL : List Points := [[0,1,2,3],[0,1,3,2],[0,2,1,3],[0,2,3,1],[0,3,1,2],[0,3,2,1]]
def ev (L : Points) (a : Nat) : Nat := L[a]?.getD 0
def inLine (a b : Nat) : Bool := a == 0 || a == b

-- H6 is contained in H3+H5, modulo <(u,v,w)>.
def contained (u v w : Nat) (L : Points) (t : Nat) : Bool :=
  E.all fun c => inLine (x3 c (ev L c) t) (x3 u v w)

-- If u+v+w != 0, the sums K3+K5, K3+K6, K5+K6
-- must all have dimension 4; the latter two cannot meet nontrivially.
def directions (u v w : Nat) (L : Points) : Bool :=
  x3 u v w == 0 ||
    (!(ev L (xor u v) == w) && !(ev L v == xor u w))

-- Each quotient point has exactly two representatives (a,b,c).
-- H7 must lie in all three affine sums. At least eight representatives.
def representatives (u v w : Nat) (L : Points) (t : Nat) : Nat :=
  (E.flatMap fun a => E.flatMap fun b => E.filter fun c =>
    inLine (xor a b) (xor u v) && inLine (xor a c) (xor u w) &&
    inLine (x3 c (ev L b) t) (xor w (ev L v))).length

def test (u v w : Nat) : Bool := GL.all fun L => E.all fun t =>
  (L == [0,1,2,3] && t == 0) ||
  !(contained u v w L t && directions u v w L && representatives u v w L t >= 8)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem dim5_coherence_certificate :
  ([1,2,3] : List Nat).all (fun u => [1,2,3].all (fun v => [1,2,3].all (fun w => test u v w))) = true := by decide

#print axioms dim5_coherence_certificate
end Spread38
