import Std

-- The radical comparison reduces, for positive square roots, to 8 < 9.
theorem square_certificate : (2 : Nat)^2 * 2 < 3^2 := by decide

-- (sqrt 2 + 1)^2 < 6 follows from 2 sqrt 2 < 3.
-- An independent integer-edge census for the three five-vertex trees.
def edgesBroom : List (Nat × Nat) := [(0,1),(0,2),(0,3),(3,4)]
def incident (e f : Nat × Nat) : Bool :=
  e != f && (e.1 == f.1 || e.1 == f.2 || e.2 == f.1 || e.2 == f.2)
def degLine (es : List (Nat × Nat)) (e : Nat × Nat) : Nat :=
  (es.filter (incident e)).length

def edgeProducts (es : List (Nat × Nat)) : List Nat :=
  (es.zipIdx.flatMap fun (e,i) =>
    ((es.drop (i+1)).filter (incident e)).map fun f => degLine es e * degLine es f)

theorem broom_products : edgeProducts edgesBroom = [4,6,6,3] := by decide

theorem spider_products : edgeProducts [(0,1),(1,2),(0,3),(3,4)] = [2,4,2] := by decide

theorem star_products : edgeProducts [(0,1),(0,2),(0,3),(0,4)] = [9,9,9,9,9,9] := by decide

#print axioms square_certificate
#print axioms broom_products
#print axioms spider_products
#print axioms star_products
