import Std

namespace MomentCurve3

-- Rational arithmetic for the 5+1 secant block. The six constraints are
-- the residual 2x3 X variables after the I,R,R^2 equations eliminate Y.
-- p,q are the two nonzero weights of the secant in the first two nodes.
theorem secant_block (a b c d e f p q : Rat)
    (hp : p != 0) (hq : q != 0)
    (h1 : a-b-3*e-6*f = 0)
    (h2 : -a+b+6*c+3*d = 0)
    (h3 : 8*c-8*d-12*e-6*f = 0)
    (h4 : 3*a+6*b+12*e+6*f = 0)
    (h5 : p*(2*a+b)+q*(c+2*d) = 0)
    (h6 : q*(c+2*d) = 0) :
    a=0 /\ b=0 /\ c=0 /\ d=0 /\ e=0 /\ f=0 := by
  have hcd : c+2*d=0 := by grind
  have hab : 2*a+b=0 := by grind
  grind

-- Exact secant weights when both points survive the quotient. We work in
-- Q[omega] = Q[T]/(T^2+T+1); these identities hold in characteristic zero.
abbrev Z := Rat × Rat

def mul (x y : Z) : Z := (x.1*y.1-x.2*y.2, x.1*y.2+x.2*y.1-x.2*y.2)
def rot (x : Z) : Z := (-x.2, x.1-x.2)
def conj (x : Z) : Z := (x.1-x.2, -x.2)
def enc (a b : Rat) : Z := (2*a+b, a+2*b)
def dec (z : Z) : Z := ((2*z.1-z.2)/3, (2*z.2-z.1)/3)

def powrot (j : Fin 3) (z : Z) : Z := if j.val=0 then z else if j.val=1 then rot z else rot (rot z)

theorem rot_mul_left (x y : Z) : rot (mul x y)=mul (rot x) y := by
  cases x; cases y; simp [rot,mul]; constructor <;> grind

theorem rot_mul_right (x y : Z) : rot (mul x y)=mul x (rot y) := by
  cases x; cases y; simp [rot,mul]; constructor <;> grind

theorem conj_mul (x y : Z) : conj (mul x y)=mul (conj x) (conj y) := by
  cases x; cases y; simp [conj,mul]; constructor <;> grind

theorem rot_order_three (x : Z) : rot (rot (rot x))=x := by
  cases x; simp [rot]; constructor <;> grind

theorem conjugate_involution (x : Z) : conj (conj x)=x := by
  cases x; simp [conj]; grind

theorem centered_rot (a b : Rat) : rot (enc a b)=enc (-a-b) a := by
  simp [rot,enc]; constructor <;> grind

theorem centered_conj (a b : Rat) : conj (enc a b)=enc a (-a-b) := by
  simp [conj,enc]; constructor <;> grind

theorem decode_encode (a b : Rat) : dec (enc a b)=(a,b) := by
  simp [dec,enc]; constructor <;> grind

theorem encode_decode (z : Z) : enc (dec z).1 (dec z).2=z := by
  cases z; simp [dec,enc]; constructor <;> grind

theorem powrot_mul_left (j : Fin 3) (x y : Z) :
    powrot j (mul x y)=mul (powrot j x) y := by
  unfold powrot; split <;> try rfl
  split <;> simp only [rot_mul_left]

theorem powrot_mul_right (j : Fin 3) (x y : Z) :
    powrot j (mul x y)=mul x (powrot j y) := by
  unfold powrot; split <;> try rfl
  split <;> simp only [rot_mul_right]

-- If the factor on the appropriate side lies on its prescribed line, the
-- reconstructed centered triples are related by exactly that S3 element.
theorem even_collision (j : Fin 3) (u v : Z)
    (h : conj v=powrot j v) : mul u (conj v)=powrot j (mul u v) := by
  rw [h,powrot_mul_right]

theorem odd_collision (j : Fin 3) (u v : Z)
    (h : u=powrot j (conj u)) : mul u (conj v)=powrot j (conj (mul u v)) := by
  rw [conj_mul,powrot_mul_left,← h]

-- Degree and multiplicity arithmetic for the universal moment-curve lower
-- construction. Each group uses 2r+1 linear conditions on 2r+2 unknowns;
-- no fixed phase can hold globally, because at least r+1 nodes lie outside
-- any one chosen line, exceeding the root bound r.
theorem line_conditions_budget (r : Nat) (hr : 1 <= r) :
    r+r+1 = 2*r+1 /\ r <= r /\ 1 <= r /\ 2*r+1 < 2*(r+1) := by omega

theorem fixed_phase_too_many_roots (r m : Nat) (hm : m <= r) :
    r < 2*r+1-m := by omega

theorem split_degree_budget (k : Nat) (hk : 3 <= k) :
    1 <= k-2 /\ 1+(k-2)=k-1 /\ 3+(2*(k-2)+1)=2*k := by omega

theorem worst_case_node_budget (k : Nat) (hk : 3 <= k) :
    3+3*(k-2)=3*(k-1) := by omega

-- Lagrange coordinates of t=3 and 4 relative to the 0,1,2 evaluations.
def eval (t : Rat) : Rat × Rat × Rat := (1,t,t*t)
def comb (x y z : Rat) : Rat × Rat × Rat := (x+y+z,y+2*z,y+4*z)
theorem five_moment_nodes : comb 1 (-3) 3=eval 3 /\ comb 3 (-8) 6=eval 4 := by simp [comb,eval] <;> grind

#print axioms secant_block
#print axioms rot_mul_left
#print axioms rot_mul_right
#print axioms conj_mul
#print axioms rot_order_three
#print axioms conjugate_involution
#print axioms centered_rot
#print axioms centered_conj
#print axioms decode_encode
#print axioms encode_decode
#print axioms powrot_mul_left
#print axioms powrot_mul_right
#print axioms even_collision
#print axioms odd_collision
#print axioms line_conditions_budget
#print axioms fixed_phase_too_many_roots
#print axioms split_degree_budget
#print axioms worst_case_node_budget
#print axioms five_moment_nodes

end MomentCurve3
