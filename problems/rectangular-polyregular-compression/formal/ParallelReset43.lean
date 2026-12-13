import Std

namespace ParallelReset43

/-- One middle-channel product, restricted to the outer-active alphabet.
    d is the surviving middle diagonal; b,e are the adjacent jumps;
    q is the two-jump plus direct 0->last contribution. -/
structure S where
  d : Int
  b : Int
  e : Int
  q : Int
  deriving DecidableEq, Repr

def mul (x y : S) : S :=
  ⟨x.d*y.d, x.b*y.d+y.b, x.e+x.d*y.e, x.q+y.q+x.b*y.e⟩

def one : S := ⟨1,0,0,0⟩

def pow (x : S) : Nat → S
  | 0 => one
  | n+1 => mul (pow x n) x

theorem mul_assoc (x y z : S) : mul (mul x y) z = mul x (mul y z) := by
  cases x; cases y; cases z
  simp [mul]
  grind

theorem left_one (x : S) : mul one x = x := by
  cases x; simp [mul,one]

theorem right_one (x : S) : mul x one = x := by
  cases x; simp [mul,one]

/-- Exact summary of a nonempty power of a reset-bearing word. -/
theorem reset_pow (x : S) (hx : x.d = 0) (n : Nat) :
    pow x (n+1) = ⟨0,x.b,x.e,(n+1:Nat)*x.q+n*x.b*x.e⟩ := by
  induction n with
  | zero => simp [pow,left_one]; cases x; simp_all
  | succ n ih =>
    rw [pow,ih]
    simp [mul,hx]
    grind

/-- Exact d,b,e of a power with no reset. -/
theorem core_pow_adjacent (x : S) (hx : x.d = 1) (n : Nat) :
    (pow x n).d=1 ∧ (pow x n).b=n*x.b ∧ (pow x n).e=n*x.e := by
  induction n with
  | zero => simp [pow,one]
  | succ n ih =>
    simp [pow,mul,hx,ih.1,ih.2.1,ih.2.2]
    grind

/-- Twice the two-jump value avoids division by 2. -/
theorem core_pow_quadratic (x : S) (hx : x.d=1) (n : Nat) :
    2*(pow x n).q=2*n*x.q+(n:Int)*((n:Int)-1)*x.b*x.e := by
  induction n with
  | zero => simp [pow,one]
  | succ n ih =>
    have hb := (core_pow_adjacent x hx n).2.1
    simp [pow,mul,hb]
    grind

/-- Five-factor product used for a buffered interchange. -/
def five (l u m v r : S) : S := mul (mul (mul (mul l u) m) v) r

/-- If every factor contains a reset, and all three buffers have equal
    left and right reset residues, the entire summary is unchanged. -/
theorem reset_buffer_swap (l u m v r : S)
    (hl:l.d=0) (hu:u.d=0) (hm:m.d=0) (hv:v.d=0) (hr:r.d=0)
    (hbl:l.b=m.b) (hbr:r.b=m.b) (hel:l.e=m.e) (her:r.e=m.e) :
    five l u m v r = five l v m u r := by
  cases l; cases u; cases m; cases v; cases r
  simp_all [five,mul]
  grind

/-- Reset-free swap: only the antisymmetric cross term survives. -/
theorem core_buffer_swap (l u m v r : S)
    (hl:l.d=1) (hu:u.d=1) (hm:m.d=1) (hv:v.d=1) (hr:r.d=1) :
    (five l u m v r).q-(five l v m u r).q =
       u.b*v.e-v.b*u.e + u.b*m.e-m.b*u.e + m.b*v.e-v.b*m.e := by
  simp [five,mul,hl,hu,hm,hv,hr]
  grind

/-- Mixed finite difference of the buffered swap polynomial. -/
theorem mixed_difference (r h k x y z : Int) :
    ((r+1)*(h*x+k*y)+h*k*z) - ((r+1)*(h*x)) - ((r+1)*(k*y)) + 0 = h*k*z := by
  grind

/-- Splitting at a marked boundary into strict-strict and endpoint pairs. -/
theorem boundary_split (d B₁ B₂ E₁ E₂ b e : Int) :
    d*(B₁+B₂)*(E₁+E₂)+b*(E₁+E₂)+(B₁+B₂)*e =
    d*B₁*E₁+d*B₁*E₂+d*B₂*E₁+d*B₂*E₂+b*E₁+b*E₂+B₁*e+B₂*e := by
  grind

/-- Two local quadratic populations give a nonzero fixed-sum curvature. -/
theorem local_curvature (p t u B E : Int) :
    B*E*((t+2*p)*(t+2*p)+u*u)
    -2*B*E*((t+p)*(t+p)+(u+p)*(u+p))
    +B*E*(t*t+(u+2*p)*(u+2*p)) = 4*p*p*B*E := by
  grind

/-- A common global quadratic term depends only on the sum of populations. -/
theorem global_curvature (p t u A : Int) :
    A*(t+2*p+u)*(t+2*p+u) - 2*A*(t+p+u+p)*(t+p+u+p)
    + A*(t+u+2*p)*(t+u+2*p)=0 := by
  grind

/-- One-sided affine terms vanish under the same comparison. -/
theorem affine_curvature (p t u a b c : Int) :
    (a*(t+2*p)+b*u+c) - 2*(a*(t+p)+b*(u+p)+c)
    +(a*t+b*(u+2*p)+c)=0 := by
  grind

theorem positive_channel (v rest : Nat) (hv : 0 < v) : 0 < v+rest := by omega

/-- Action on the row-plane chart y=t*x; the third row is free. -/
theorem AF_chart (x z t b d c e f : Int) :
    x*b+(t*x)*d = x*(b+t*d) ∧
    x*c+(t*x)*e+z*f = x*(c+t*e)+z*f := by
  grind

/-- Action on the chart z=p*x+q*y, when the first two diagonal bits are one. -/
theorem AD_chart (x y p q b c e f : Int) :
    x*c+y*e+(p*x+q*y)*f =
    (c+p*f-b*(e+q*f))*x + (e+q*f)*(x*b+y) := by
  grind

#print axioms mul_assoc
#print axioms left_one
#print axioms right_one
#print axioms reset_pow
#print axioms core_pow_adjacent
#print axioms core_pow_quadratic
#print axioms reset_buffer_swap
#print axioms core_buffer_swap
#print axioms mixed_difference
#print axioms boundary_split
#print axioms local_curvature
#print axioms global_curvature
#print axioms affine_curvature
#print axioms positive_channel
#print axioms AF_chart
#print axioms AD_chart
end ParallelReset43
