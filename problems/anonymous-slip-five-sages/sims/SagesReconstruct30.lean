import Std

namespace SagesReconstruct30
-- Local first-swap differences isolate the rectangle in a fixed-middle table.
theorem tripleRectangle (K xad xbd xae xbe d1 d2 : Int)
    (h1 : d1 = K + xbd - xad) (h2 : d2 = K + xbe - xae) :
    xad - xbd - xae + xbe = d2 - d1 := by omega

-- Rectangle identity at a zero-gauge inner edge.
theorem gaugeInner (x a b c r : Int)
    (h : r = x - a - b + c) (ha : a = 0) (hb : b = 0) (hc : c = 0) : x = r := by omega

-- The one missing corner is recovered from already determined edges.
theorem gaugeCorner (x a b c r : Int) (h : r = x - a - b + c) : x = r+a+b-c := by omega

-- Every off-diagonal table can be changed by row/column potentials without
-- changing any rectangle, over the integers (the written proof uses only group laws).
theorem rectangleGaugeInvariant (x y z w ra rb ca cb : Int) :
    (x-ra-ca) - (y-rb-ca) - (z-ra-cb) + (w-rb-cb) = x-y-z+w := by omega

-- Edge list stores (A_ab,B_ab). The overlapping triple sum is
-- sum over consecutive edge pairs of A of first + B of second.
def shifted : List (Int × Int) → Int
  | a :: b :: xs => a.1 + b.2 + shifted (b::xs)
  | _ => 0

def middleLast : List (Int × Int) → Int
  | [] => 0
  | [a] => a.2
  | a::b::xs => a.1+a.2+middleLast (b::xs)

-- Endpoint-plus-interior decomposition for every nontrivial edge list.
theorem shiftedDecomposition (a b : Int × Int) (xs : List (Int × Int)) :
    shifted (a::b::xs) = a.1+middleLast (b::xs) := by
  induction xs generalizing a b with
  | nil => simp [shifted, middleLast]
  | cons c xs ih =>
    change a.1 + b.2 + shifted (b::c::xs) = a.1 + (b.1+b.2+middleLast (c::xs))
    rw [ih b c]
    omega

-- If the interior edge table is U_a+W_b, omit exactly the endpoint
-- coordinates from the total row and column sums. The omitted terms can
-- be absorbed into the first and last ordered-pair weights.
theorem absorbEndpoint (F G T ua ud ue wa wb we mid : Int)
    (h : mid = T-ua-ud-ue-wa-wb-we) :
    F+mid+G = (F-ua-wa-wb+T)+(G-ud-ue-we) := by omega

-- Tree propagation along an endpoint graph edge recovers the unknown
-- endpoint potential, once the other endpoint is known up to gauge.
theorem endpointPropagate (f g h shift known : Int)
    (h1 : h = f+g) (h2 : known = f+shift) : h-known = g-shift := by omega

-- Abstract pointwise projection: a reconstructed value equals the original
-- on the image; residuals then vanish on every original local-weight sum.
theorem residualZero (h p : Int) (eq : p=h) : h-p=0 := by omega

#print axioms tripleRectangle
#print axioms gaugeInner
#print axioms gaugeCorner
#print axioms rectangleGaugeInvariant
#print axioms shiftedDecomposition
#print axioms absorbEndpoint
#print axioms endpointPropagate
#print axioms residualZero
end SagesReconstruct30
