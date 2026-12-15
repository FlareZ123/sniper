import Std
/-! Integer scalar core of the hexagonal concentration bound.
The lattice model, geometry, and short-bad bridge are proved analytically. -/
namespace HexagonalCore63
theorem covering_radius (p a b : Int) (hp : p >= 1) (ha : 0 <= a) (hb : 0 <= b)
    (ha2 : 2*a <= p) (hb2 : 2*b <= p) :
    3*(a+b) <= 2*p ∨ 3*(p-a) <= 2*p ∨ 3*(p-b) <= 2*p := by omega
theorem second_rep (p d a b : Int) (ha : 0 <= a) (hb : 0 <= b)
    (hr : 2*d <= a+b) : p-a <= p-d ∨ p-b <= p-d := by omega
theorem cone_budget (p d di dj T m a b : Int)
    (hd : 1 <= d) (hp : 4*d <= p) (hi : 1 <= di) (hj : 1 <= dj)
    (hid : di <= d) (hjd : dj <= d)
    (hTi : di <= T) (hTj : dj <= T) (hT : T <= 3*d-2)
    (ha : 0 <= a) (hb : 0 <= b) (hs : a+b=T) (hm : 2*m <= T) :
    0 <= p-T ∧ p-T <= p-di ∧ p-T <= p-dj ∧ a <= p-d ∧ b <= p-d ∧
    (m+p-T+b <= p ∨ m+p-T+a <= p) := by omega
theorem edge_max_bound (a b : Int) (ha : a >= 1) (hb : b >= 1) :
    max a b - 1 <= a+b-2 := by omega
theorem sum_deficits (a b c d e f E : Int)
    (ha : a>=1) (hb : b>=1) (hc : c>=1) (hd : d>=1) (he : e>=1) (hf : f>=1)
    (hE : 2*E <= max a b-1 + (max b c-1) + (max c d-1) +
                    (max d e-1) + (max e f-1) + (max f a-1)) :
    E <= a+b+c+d+e+f-6 := by
  have h1 := edge_max_bound a b ha hb
  have h2 := edge_max_bound b c hb hc
  have h3 := edge_max_bound c d hc hd
  have h4 := edge_max_bound d e hd he
  have h5 := edge_max_bound e f he hf
  have h6 := edge_max_bound f a hf ha
  omega
#print axioms covering_radius
#print axioms second_rep
#print axioms cone_budget
#print axioms edge_max_bound
#print axioms sum_deficits
end HexagonalCore63
