import Std
namespace CompositeZero27
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- The maximal scalar equation is quadratic in M.
theorem quadratic (E a phi h u M : Int) :
  2*a*(M-1)*(M-2)-phi*h*((E+2*u)*M-4*u-2*E*h) =
  2*a*M*M-(6*a+phi*h*(E+2*u))*M+4*a+4*phi*h*u+2*phi*E*h*h := by grind

-- Multiplying by E and putting w=E*h+u exposes the hinge discrepancy.
theorem discrepancy_identity (E a phi h u M : Int) :
  E*(2*a*(M-1)*(M-2)-phi*h*((E+2*u)*M-4*u-2*E*h)) =
  (2*E*a-phi*u*u)*(M-1)*(M-2)+
  phi*(u*u*M*M+M*(E*u-u*u-(E+2*u)*(E*h+u))+2*(E*h+u)*(E*h+u)) := by grind

-- Dividing the D=0 equation at a centered size by the deletion prime.
theorem centered_zero_discrepancy (E u d L j : Int) :
  u*u*(d*L)*(d*L)+(d*L)*(E*u-u*u-(E+2*u)*(d*j))+2*(d*j)*(d*j) =
  d*(L*u*(E-u)+d*(L*L*u*u-L*(E+2*u)*j+2*j*j)) := by grind

theorem centered_discrepancy_mod (E u phi D d L j : Int) :
  D*(d*L-1)*(d*L-2)+phi*(u*u*(d*L)*(d*L)+(d*L)*(E*u-u*u-(E+2*u)*(d*j))+2*(d*j)*(d*j)) =
  2*D+d*(D*(d*L*L-3*L)+phi*(L*u*(E-u)+d*(L*L*u*u-L*(E+2*u)*j+2*j*j))) := by grind

-- a=b+D and D>=2 imply a/(Db)<=3/2, used for the uniform gap.
theorem ratio_gap (b D : Int) (hb : 1 <= b) (hD : 2 <= D) :
  4*(b+D)*(b+D) <= 9*D*D*b*b := by
  have h0 := Int.mul_nonneg (show 0 <= 3*D-2 by omega) (show 0 <= b-1 by omega)
  have h1 : 2*(b+D) <= 3*D*b := by grind
  have h2 : 0 <= 2*(b+D) := by omega
  have h3 := Int.mul_le_mul_of_nonneg_right h1 h2
  have h4 := Int.mul_le_mul_of_nonneg_left h1 (show 0 <= 3*D*b by exact Int.mul_nonneg (by omega) (by omega))
  grind

theorem large_mass (E M : Int) (hE : 25 <= E) (hM : 2*E*E+3 <= M) :
  90*E*E*E < M*M := by
  have h0 : 0 <= E*E := Int.mul_nonneg (by omega) (by omega)
  have h1 : 0 <= E*E*E := Int.mul_nonneg h0 (by omega)
  have h2 : 0 < E*E*E := Int.mul_pos (Int.mul_pos (by omega) (by omega)) (by omega)
  have h3 : 90 < 4*E := by omega
  have h4 := Int.mul_lt_mul_of_pos_right h3 h2
  have h5 : 2*E*E <= M := by omega
  have h5a : 0 <= 2*E*E := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have h5b : 0 <= M := by omega
  have h6 := Int.mul_le_mul_of_nonneg_right h5 h5a
  have h7 := Int.mul_le_mul_of_nonneg_left h5 h5b
  grind

theorem cutoff_growth (h : Int) (hh : 3 <= h) : (h+1)^3 < 4*h^3 := by
  have h0 := Int.mul_nonneg (show 0 <= h-3 by omega) (show 0 <= h-3 by omega)
  have h1 := Int.mul_nonneg h0 (show 0 <= h-3 by omega)
  grind

-- Strict lower-hinge difference for any two factors (not necessarily prime).
theorem hinge_gap_identity (p q b a : Int) :
  (p-1)*(q*b+a)*(q*b+a-1)-(p*q-1)*(2*b*(q*b+a)-q*b*(b+1)) =
  (p-1)*a*(a-1)+(q-1)*b*(q*(p-b)-2*a) := by grind
theorem hinge_gap (p q b a : Int) (hp : 3 <= p) (hq : 3 <= q)
    (ha : 0 <= a ∧ a < q) (hb : 1 <= b) (hpb : b <= p-2) :
    0 < (p-1)*a*(a-1)+(q-1)*b*(q*(p-b)-2*a) := by
  have h1 : 0 <= a*(a-1) := by
    by_cases hz : a=0
    · simp [hz]
    · exact Int.mul_nonneg (by omega) (by omega)
  have h2 := Int.mul_nonneg (show 0 <= p-1 by omega) h1
  have h3 : q*2 <= q*(p-b) := Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
  have h4 : 0 < q*(p-b)-2*a := by omega
  have h5 : 0 < (q-1)*b := Int.mul_pos (by omega) (by omega)
  have h6 := Int.mul_pos h5 h4
  grind

def C (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => C n k * (n-k)/(k+1)

def sg (l : Nat) : Int := if l%2=0 then 1 else -1

def hinge (e g u : Nat) : Nat × Nat × Nat :=
  (List.range e).foldl (fun (a,b,c) s =>
    if Nat.gcd s e == g then (a+(u-s),b+(s-u),c+1) else (a,b,c)) (0,0,0)

def scalar (n e k g : Nat) : Int :=
  let m := n/e
  let l := k/e
  let u := k%e+1
  let (a,b,c) := hinge e g u
  let Z : Int := (m-2:Int)*((a:Int)*(m-l-1)+(b:Int)*l) - (e:Int)*c*l*(m-l-1)
  sg l * (C (m-3) (l-1):Int)*Z / ((l:Int)*(m-l-1))

def residual (E M k p np : Nat) : Int :=
  scalar (E*M) (E/p) k 1 + (np-1:Int)*scalar (E*M) E k p

-- The 3 exact residual rows after the C++ finite screen through E<=10000.
theorem row65 : residual 65 17 305 5 5 % 1000000007 = 792168363 := by decide

theorem row533 : residual 533 91 594 13 169 % 1000000007 = 588732043 := by decide

theorem row3971 : residual 3971 363 96557 11 1331 % 1000000007 = 908282870 := by decide

#print axioms quadratic
#print axioms discrepancy_identity
#print axioms centered_zero_discrepancy
#print axioms centered_discrepancy_mod
#print axioms ratio_gap
#print axioms large_mass
#print axioms cutoff_growth
#print axioms hinge_gap_identity
#print axioms hinge_gap
#print axioms row65
#print axioms row533
#print axioms row3971
end CompositeZero27
