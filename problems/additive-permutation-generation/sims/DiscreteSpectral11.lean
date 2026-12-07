import Lean

namespace DiscreteSpectral11

def sumN (n : Nat) (f : Int → Int) : Int :=
  match n with
  | 0 => 0
  | k+1 => sumN k f + f k

theorem sum_cubic (k : Nat) (a b c d : Int) :
    12 * sumN k (fun i => a+b*i+c*i*i+d*i*i*i) =
      12*a*(k:Int) + 6*b*(k:Int)*((k:Int)-1) +
      2*c*(k:Int)*((k:Int)-1)*(2*(k:Int)-1) +
      3*d*(k:Int)*(k:Int)*((k:Int)-1)*((k:Int)-1) := by
  induction k with
  | zero => simp [sumN]
  | succ k ih =>
    simp only [sumN, Int.natCast_succ]
    grind

def p0 (A B C D v : Int) : Int := A+B*v+C*v*v+D*v*v*v

def poly (A B C D E F v w : Int) : Int := p0 A B C D v + (E+F*v)*w

theorem row_first (x : Nat) (A B C D E F : Int) :
    12*sumN (x+1) (fun i => poly A B C D E F (x:Int) (i*((x:Int)-i))) =
    12*(p0 A B C D (x:Int))*((x:Int)+1) +
    6*((E+F*(x:Int))*(x:Int))*((x:Int)+1)*(x:Int) -
    2*(E+F*(x:Int))*((x:Int)+1)*(x:Int)*(2*(x:Int)+1) := by
  have h : (fun i => poly A B C D E F (x:Int) (i*((x:Int)-i))) =
      (fun i => p0 A B C D (x:Int)+((E+F*(x:Int))*(x:Int))*i+(-(E+F*(x:Int)))*i*i+0*i*i*i) := by
    funext i
    simp only [poly]
    grind
  rw [h, sum_cubic]
  simp only [Int.natCast_succ]
  grind

theorem row_second (m : Nat) (x A B C D E F : Int) :
    12*sumN m (fun i => poly A B C D E F (x+i+1) (x*(i+1))) =
    12*(p0 A B C D (x+1)+(E+F*(x+1))*x)*(m:Int) +
    6*(B+2*C*(x+1)+3*D*(x+1)*(x+1)+(E+F*(x+1))*x+F*x)*(m:Int)*((m:Int)-1) +
    2*(C+3*D*(x+1)+F*x)*(m:Int)*((m:Int)-1)*(2*(m:Int)-1) +
    3*D*(m:Int)*(m:Int)*((m:Int)-1)*((m:Int)-1) := by
  have h : (fun i => poly A B C D E F (x+i+1) (x*(i+1))) =
      (fun i => (p0 A B C D (x+1)+(E+F*(x+1))*x)+
       (B+2*C*(x+1)+3*D*(x+1)*(x+1)+(E+F*(x+1))*x+F*x)*i+
       (C+3*D*(x+1)+F*x)*i*i+D*i*i*i) := by
    funext i
    simp only [poly,p0]
    grind
  rw [h, sum_cubic]

def coeffA (r : Int) := 2*r*(r-1)*(r+1)*(r+2)
def coeffB (r : Int) := -2*(2*r+1)*(3*r*r+3*r-2)
def coeffC (r : Int) := 21*r*(r+1)
def coeffD (r : Int) := -6*(2*r+1)
def coeffE (r : Int) := -6*r*(r+1)
def coeffF (r : Int) := 6*(2*r+1)
def pScaled (r v w : Int) := poly (coeffA r) (coeffB r) (coeffC r) (coeffD r) (coeffE r) (coeffF r) v w

theorem row_zero (x m : Nat) :
    sumN (x+1) (fun i => pScaled ((x:Int)+(m:Int)) (x:Int) (i*((x:Int)-i))) +
    2*sumN m (fun i => pScaled ((x:Int)+(m:Int)) ((x:Int)+i+1) ((x:Int)*(i+1))) = 0 := by
  simp only [pScaled]
  have h1 := row_first x (coeffA ((x:Int)+(m:Int))) (coeffB ((x:Int)+(m:Int)))
      (coeffC ((x:Int)+(m:Int))) (coeffD ((x:Int)+(m:Int))) (coeffE ((x:Int)+(m:Int))) (coeffF ((x:Int)+(m:Int)))
  have h2 := row_second m (x:Int) (coeffA ((x:Int)+(m:Int))) (coeffB ((x:Int)+(m:Int)))
      (coeffC ((x:Int)+(m:Int))) (coeffD ((x:Int)+(m:Int))) (coeffE ((x:Int)+(m:Int))) (coeffF ((x:Int)+(m:Int)))
  simp only [coeffA,coeffB,coeffC,coeffD,coeffE,coeffF,p0] at h1 h2
  simp only [coeffA,coeffB,coeffC,coeffD,coeffE,coeffF]
  grind

def num (r v w : Int) := 12*(2*r+1)*r*(r+1)*v + pScaled r v w

def den (r : Int) := 12*(2*r+1)*r*r*(r+1)*(r+1)
def lin (r : Int) := 2*(2*r+1)*(3*r*(r+1)+2)

theorem row_v (x m : Nat) :
    sumN (x+1) (fun _ => (x:Int)) + 2*sumN m (fun i => (x:Int)+i+1) =
      ((x:Int)+(m:Int))*((x:Int)+(m:Int)+1) := by
  have h1 := sum_cubic (x+1) (x:Int) 0 0 0
  have h2 := sum_cubic m ((x:Int)+1) 1 0 0
  simp only [Int.natCast_succ] at h1
  have e1 : (fun i : Int => (x:Int)+0*i+0*i*i+0*i*i*i) = (fun _ : Int => (x:Int)) := by funext i; grind
  have e2 : (fun i : Int => ((x:Int)+1)+1*i+0*i*i+0*i*i*i) = (fun i : Int => (x:Int)+i+1) := by funext i; grind
  rw [e1] at h1
  rw [e2] at h2
  grind

theorem sumN_linear (k : Nat) (a b : Int) (f g : Int → Int) :
    sumN k (fun i => a*f i + b*g i) = a*sumN k f + b*sumN k g := by
  induction k with
  | zero => simp [sumN]
  | succ k ih => simp only [sumN]; grind

theorem row_num (x m : Nat) :
    sumN (x+1) (fun i => num ((x:Int)+(m:Int)) (x:Int) (i*((x:Int)-i))) +
    2*sumN m (fun i => num ((x:Int)+(m:Int)) ((x:Int)+i+1) ((x:Int)*(i+1))) =
      den ((x:Int)+(m:Int)) := by
  let r : Int := (x:Int)+(m:Int)
  have h1 := sumN_linear (x+1) (12*(2*r+1)*r*(r+1)) 1 (fun _ => (x:Int))
      (fun i => pScaled r (x:Int) (i*((x:Int)-i)))
  have h2 := sumN_linear m (12*(2*r+1)*r*(r+1)) 1 (fun i => (x:Int)+i+1)
      (fun i => pScaled r ((x:Int)+i+1) ((x:Int)*(i+1)))
  have e1 : (fun i => 12*(2*r+1)*r*(r+1)*(x:Int) + 1*pScaled r (x:Int) (i*((x:Int)-i))) =
      (fun i => num r (x:Int) (i*((x:Int)-i))) := by funext i; simp [num]
  have e2 : (fun i => 12*(2*r+1)*r*(r+1)*((x:Int)+i+1) + 1*pScaled r ((x:Int)+i+1) ((x:Int)*(i+1))) =
      (fun i => num r ((x:Int)+i+1) ((x:Int)*(i+1))) := by funext i; simp [num]
  rw [e1] at h1
  rw [e2] at h2
  have hz := row_zero x m
  have hv := row_v x m
  change sumN (x+1) (fun i => num r (x:Int) (i*((x:Int)-i))) +
    2*sumN m (fun i => num r ((x:Int)+i+1) ((x:Int)*(i+1))) = den r
  rw [h1,h2]
  simp only [den,r] at *
  grind

theorem num_expanded (r v w : Int) : num r v w =
    coeffA r + lin r*v+21*r*(r+1)*v*v-6*(2*r+1)*v*v*v+6*((2*r+1)*v-r*(r+1))*w := by
  simp only [num,pScaled,poly,p0,coeffA,coeffB,coeffC,coeffD,coeffE,coeffF,lin]
  grind

theorem lin_nonneg (r : Int) (hr : 0 ≤ r) : 0 ≤ lin r := by
  have h1 := Int.mul_nonneg hr (show 0 ≤ r+1 by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ (2*r+1) by omega) (show 0 ≤ 3*(r*(r+1))+2 by omega)
  simp only [lin]
  grind

theorem num_lower (r v w : Int) (hr : 2 ≤ r) (hv : 0 ≤ v) (hvr : v ≤ r)
    (hw : 0 ≤ w) (hvw : 4*w ≤ v*v) : 12*r*r*(r+1)*(r+1) ≤ 9*num r v w := by
  have hr0 : 0 ≤ r := by omega
  have hr1 : 0 ≤ r+1 := by omega
  have hn : 0 ≤ 2*r+1 := by omega
  have hR := Int.mul_nonneg hr0 hr1
  have hvv := Int.mul_nonneg hv hv
  have hd : 0 ≤ r-v := by omega
  have h0 := Int.mul_nonneg (lin_nonneg r hr0) hv
  have h1 := Int.mul_nonneg (Int.mul_nonneg hn hd) hvv
  have h2 := Int.mul_nonneg (show 0 ≤ 30*(r*r)+54*r by have := Int.mul_nonneg hr0 hr0; omega) hvv
  have h3 := Int.mul_nonneg hR (show 0 ≤ v*v-4*w by omega)
  have h4 := Int.mul_nonneg (Int.mul_nonneg hn hv) hw
  have identity : 4*(num r v w-coeffA r) =
      4*(lin r*v)+24*((2*r+1)*(r-v)*(v*v))+(30*(r*r)+54*r)*(v*v)+
      6*(r*(r+1)*(v*v-4*w))+24*((2*r+1)*v*w) := by
    rw [num_expanded]
    grind
  have ha : coeffA r ≤ num r v w := by grind
  have h5 := Int.mul_nonneg hR (Int.mul_nonneg (show 0 ≤ r-2 by omega) (show 0 ≤ r+3 by omega))
  have identity2 : 9*coeffA r-12*r*r*(r+1)*(r+1) = 6*(r*(r+1)*((r-2)*(r+3))) := by
    simp only [coeffA]
    grind
  omega

def lo (r v : Int) := 2*coeffA r + 2*lin r*v+42*r*(r+1)*v*v-12*(2*r+1)*v*v*v
def hi (r v : Int) := 2*coeffA r + 2*lin r*v+39*r*(r+1)*v*v-9*(2*r+1)*v*v*v

theorem lo_mono_endpoint (r v : Int) (hr : 0 ≤ r) (hv : 0 ≤ v) (hvr : v ≤ r) : lo r v ≤ lo r r := by
  have hd : 0 ≤ r-v := by omega
  have hn : 0 ≤ 2*r+1 := by omega
  have hs : 0 ≤ r+v := by omega
  have h0 := Int.mul_nonneg (lin_nonneg r hr) hd
  have h1 := Int.mul_nonneg (show 0 ≤ 12*(r*r)+48*r by have := Int.mul_nonneg hr hr; omega) hs
  have h2 := Int.mul_nonneg (Int.mul_nonneg hn hd) (show 0 ≤ r+2*v by omega)
  have h3 := Int.mul_nonneg hd (show 0 ≤ (12*(r*r)+48*r)*(r+v)+12*((2*r+1)*(r-v)*(r+2*v)) by omega)
  have h : 2*(lo r r-lo r v) = 4*(lin r*(r-v)) + (r-v)*((12*(r*r)+48*r)*(r+v)+12*((2*r+1)*(r-v)*(r+2*v))) := by
    simp only [lo]
    grind
  omega

theorem hi_mono_endpoint (r v : Int) (hr : 0 ≤ r) (hv : 0 ≤ v) (hvr : v ≤ r) : hi r v ≤ hi r r := by
  have hd : 0 ≤ r-v := by omega
  have hn : 0 ≤ 2*r+1 := by omega
  have hs : 0 ≤ r+v := by omega
  have h0 := Int.mul_nonneg (lin_nonneg r hr) hd
  have h1 := Int.mul_nonneg (show 0 ≤ 24*(r*r)+51*r by have := Int.mul_nonneg hr hr; omega) hs
  have h2 := Int.mul_nonneg (Int.mul_nonneg hn hd) (show 0 ≤ r+2*v by omega)
  have h3 := Int.mul_nonneg hd (show 0 ≤ (24*(r*r)+51*r)*(r+v)+9*((2*r+1)*(r-v)*(r+2*v)) by omega)
  have h : 2*(hi r r-hi r v) = 4*(lin r*(r-v)) + (r-v)*((24*(r*r)+51*r)*(r+v)+9*((2*r+1)*(r-v)*(r+2*v))) := by
    simp only [hi]
    grind
  omega

theorem num_upper (r v w : Int) (hr : 0 ≤ r) (hv : 0 ≤ v) (hvr : v ≤ r)
    (hw : 0 ≤ w) (hvw : 4*w ≤ v*v) : 2*num r v w ≤ 49*r*r*(r+1)*(r+1) := by
  have hrr := Int.mul_nonneg hr hr
  have h1 := Int.mul_nonneg hrr (show 0 ≤ 24*r+25 by omega)
  have h2 : 49*r*r*(r+1)*(r+1)-hi r r = (r*r)*(24*r+25) := by
    simp only [hi,coeffA,lin]
    grind
  have h3 := Int.mul_nonneg hrr hrr
  have h4 : hi r r-lo r r = 3*((r*r)*(r*r)) := by simp only [hi,lo]; grind
  have h5 : 2*num r v w ≤ hi r r := by
    by_cases h : 0 ≤ (2*r+1)*v-r*(r+1)
    · have h6 := Int.mul_nonneg h (show 0 ≤ v*v-4*w by omega)
      have h7 : hi r v-2*num r v w = 3*(((2*r+1)*v-r*(r+1))*(v*v-4*w)) := by rw [num_expanded]; simp only [hi]; grind
      have h8 := hi_mono_endpoint r v hr hv hvr
      omega
    · have h6 := Int.mul_nonneg (show 0 ≤ r*(r+1)-(2*r+1)*v by omega) hw
      have h7 : lo r v-2*num r v w = 12*((r*(r+1)-(2*r+1)*v)*w) := by rw [num_expanded]; simp only [lo]; grind
      have h8 := lo_mono_endpoint r v hr hv hvr
      omega
  omega

-- Determinant polynomials of the residual blocks.  The unbounded
-- linear-algebra decomposition is established in the accompanying manuscript.

theorem sum_tail (r : Int) (a : Nat) :
    2*sumN a (fun i => r-(a:Int)+1+i) = (a:Int)*(2*r+1-(a:Int)) := by
  have h := sum_cubic a (r-(a:Int)+1) 1 0 0
  have e : (fun i : Int => r-(a:Int)+1+1*i+0*i*i+0*i*i*i) =
      (fun i : Int => r-(a:Int)+1+i) := by funext i; grind
  rw [e] at h
  grind

theorem residual_S_char (r l : Int) :
    (2*r-l)*((r-1-l)*((2*r-l)*(3-l))-4*(r-2)*(3-l)-6*(r-2)*(r-1))
      -4*(2*r-l)*(3-l) = l*(l-(r+1))*(l-2*r)*(l-(2*r+1)) := by grind

theorem residual_T_char (r l : Int) :
    (2*r-l)*((r+2-l)*(2*r-l)-(r-2))-(2*r-l) =
      (r+1-l)*(2*r-l)*(2*r+1-l) := by grind

theorem even_rank_two_char (r l : Int) :
    l*l-3*(2*r+1)*l+6*r*(r+1) = l*l-(6*r+3)*l+6*r*(r+1) := by grind

theorem even_lower_square (r : Int) (hr : 2 ≤ r) :
    3*(2*r+1)*(2*r+1)+6 ≤ (4*r+1)*(4*r+1) := by
  have h := Int.mul_nonneg (show 0 ≤ r-2 by omega) (show 0 ≤ r+1 by omega)
  have he : (4*r+1)*(4*r+1)-(3*(2*r+1)*(2*r+1)+6)=4*((r-2)*(r+1)) := by grind
  omega

-- If l <= n/1500, the positive gap >= .497 n and the
-- minimum retained degree >= .498 n.  Using sqrt(6) < 5/2,
-- the edge correction is < 150 l/n^2, hence <= 1/(10n).
theorem correction_guard (n l : Int) (hn : 0 < n) (hl : 0 ≤ l) (h : 1500*l ≤ n) :
    497*n ≤ 1000*(n/2-4*l)+500 ∧
    498*n ≤ 1000*(n/2-2*l)+500 ∧ 1350*l < n := by omega

theorem correction_constant : 3*(2*497+5*1000)*1000*49 < 150*2*497*498*12 := by decide

#print axioms sum_cubic
#print axioms row_first
#print axioms row_second
#print axioms row_zero
#print axioms row_v
#print axioms row_num
#print axioms num_lower
#print axioms num_upper
#print axioms sum_tail
#print axioms residual_S_char
#print axioms residual_T_char
#print axioms even_lower_square
#print axioms correction_guard
#print axioms correction_constant

end DiscreteSpectral11
