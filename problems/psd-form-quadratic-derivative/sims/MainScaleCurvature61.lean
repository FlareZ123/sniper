import Std
namespace MainScaleCurvature61
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- The zero-sum row linearization of the main/main high-atom ratios.
theorem ratio_linearization (x k ell : Rat)
    (h : 16*ell+x*(1-k)=0) : ell = -x*(1-k)/16 := by grind

-- Mean-zero diagonal weights on eight leaves give this exact sum of squares.
theorem eight_pair_variance (a b c d e f g h : Rat)
    (hz : a+b+c+d+e+f+g+h=0) :
    (a-b)^2+(a-c)^2+(a-d)^2+(a-e)^2+(a-f)^2+(a-g)^2+(a-h)^2+
    (b-c)^2+(b-d)^2+(b-e)^2+(b-f)^2+(b-g)^2+(b-h)^2+
    (c-d)^2+(c-e)^2+(c-f)^2+(c-g)^2+(c-h)^2+
    (d-e)^2+(d-f)^2+(d-g)^2+(d-h)^2+
    (e-f)^2+(e-g)^2+(e-h)^2+(f-g)^2+(f-h)^2+(g-h)^2 =
    8*(a*a+b*b+c*c+d*d+e*e+f*f+g*g+h*h) := by grind

-- Stationarity cancels the leading unknown multiplier.
theorem stationary_cancel (l lp vvp invE ag L : Rat)
    (hs : 8-32*l*lp-2*invE*vvp=0)
    (ha : ag = -2*l)
    (hL : L=16*ag*lp-2*invE*vvp) : L = -8 := by grind

-- The dual coefficient equals the maximized primal rare variance.
theorem matching (base k l t ag G L V H : Rat)
    (ha : ag = -2*l) (hg : G = -2*t)
    (hl : L = -8) (hv : V+k*L=16*ag*l+G)
    (hh : H=16*l*l+t) : base+V+H=base+8*k-16*l*l-t := by grind

-- Closed rational curvature at the central-augmented isolated-axis endpoint.
def Qheavy (k : Rat) : Rat :=
    30+8*k-16*(-(16/15)*(1-k)/16)^2-
    (30*(1-k)^2+2*(8/15-30*(13/15))*(1-k)*(-k)+30*(13/15)^2*k^2)

theorem heavy_formula (k : Rat) : Qheavy k=(-376*k*k+3872*k-16)/225 := by
  unfold Qheavy
  grind

theorem heavy_vertex (k : Rat) :
    Qheavy k=31184/705-(376/225)*(k-242/47)^2 := by
  rw [heavy_formula]
  grind

theorem heavy_shift : -(31184/705 : Rat)/30 = -15592/10575 := by grind

#print axioms ratio_linearization
#print axioms eight_pair_variance
#print axioms stationary_cancel
#print axioms matching
#print axioms heavy_formula
#print axioms heavy_vertex
#print axioms heavy_shift
end MainScaleCurvature61
