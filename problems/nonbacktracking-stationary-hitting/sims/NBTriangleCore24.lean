import Lean

/- Scalar algebra for the finite Huffman-core and oscillatory constant theorem.
   Graph, Huffman, limiting, and exhaustive Python arguments remain separate. -/
namespace NBTriangleCore24

def g (m t : Rat) := (2*t+1)*m-(2*t*t+2*t+1)
def T (m w : Rat) := m*(w*w-9)-(2*w^3+w-57)/3
def f (x : Rat) := 2*x*(1-x)

theorem midpoint (m a : Rat) :
    g m a = 2*(a+1/2)*(m-a-1/2)-1/2 := by grind [g]

theorem terminal_base (m : Rat) : T m 3 = 0 := by grind [T]

theorem terminal_increment (m w : Rat) : T m (w+1)-T m w=g m w := by
  grind [T,g]

theorem slope_lower (m t : Rat) (hm : 8 <= m) (ht : 4*t <= m) :
    m/2 <= g m (t+1)-g m t := by grind [g]

theorem slope_upper (m t : Rat) (ht : 0 <= t) (hm : t+2 <= m) :
    -2*m <= g m (t+1)-g m t ∧ g m (t+1)-g m t <= 2*m := by
  grind [g]

theorem penalty_difference (d : Rat) :
    (d-2)*(d-3)*(d-1)-(d-3)*(d-4)*d=d*(d-1)-6 := by grind

theorem penalty_at_least (d : Rat) (h : 4 <= d) :
    d*(d-1) <= 2*(d*(d-1)-6) := by
  have h1 := Rat.mul_nonneg (show 0 <= d-4 by grind) (show 0 <= d+3 by grind)
  grind

theorem pair_cost_bound (p : Rat) (_hp : 0 <= p) (h : p <= 1/23) :
    f p <= 44/529 := by
  have h1 := Rat.mul_nonneg (show 0 <= 1/23-p by grind) (show 0 <= 1-1/23-p by grind)
  grind [f]

theorem split_margin : (1:Rat)/12-44/529 = 1/6348 := by grind

theorem phase_rational_separation :
    (10:Rat)/9+20143/8448-161/72-6/5=2507/42240 := by grind

theorem log_bound_integer : (3:Nat)^5 < 2^8 := by decide

theorem square_level (b u : Rat) : (b+u)^2-b^2=2*b*u+u*u := by grind

#print axioms midpoint
#print axioms terminal_base
#print axioms terminal_increment
#print axioms slope_lower
#print axioms slope_upper
#print axioms penalty_difference
#print axioms penalty_at_least
#print axioms pair_cost_bound
#print axioms split_margin
#print axioms phase_rational_separation
#print axioms log_bound_integer
#print axioms square_level
end NBTriangleCore24
