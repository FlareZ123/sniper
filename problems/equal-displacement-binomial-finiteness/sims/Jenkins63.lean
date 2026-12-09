import Std

namespace Jenkins63

/-- Coefficients through degree three of a formal power series over Q. -/
structure Jet where
  c0 : Rat
  c1 : Rat
  c2 : Rat
  c3 : Rat
  deriving DecidableEq, Repr

def mul (a b : Jet) : Jet :=
  ⟨a.c0*b.c0, a.c0*b.c1+a.c1*b.c0,
   a.c0*b.c2+a.c1*b.c1+a.c2*b.c0,
   a.c0*b.c3+a.c1*b.c2+a.c2*b.c1+a.c3*b.c0⟩

def one : Jet := ⟨1,0,0,0⟩
def lin (a : Rat) : Jet := ⟨1,a,0,0⟩
def quad (a b : Rat) : Jet := ⟨1,a,b,0⟩

-- The normalized pair is ((1+x+(b-r^2)x^2)^2-r^2*x^2).
def pair (b r : Rat) : Jet := ⟨1,2,1+2*b-3*r^2,2*(b-r^2)⟩

def modelL (n S b : Rat) : Jet :=
  ⟨1,n,n*b+n*(n-1)/2-3*S,
    n*(n-1)*b+n*(n-1)*(n-2)/6-(3*n-4)*S⟩

def momL (n : Rat) : Rat := n*(n^2-1)/24

def momR (n : Rat) : Rat := n*(n-1)*(2*n-1)/6

def beta (n : Rat) : Rat := -5*(n^2-1)/24

def modelR (n T : Rat) : Jet := ⟨1,n,-T,-n*T⟩

theorem pair_product (b r : Rat) :
    mul (quad 1 (b-r^2)) (quad 1 (b-r^2)) =
      ⟨1,2,1+2*b-2*r^2,2*(b-r^2)⟩ := by
  simp [mul,quad]
  grind

theorem combine (n m S T b : Rat) :
    mul (modelL n S b) (modelL m T b) = modelL (n+m) (S+T) b := by
  simp [mul,modelL]
  grind

theorem pair_model (b r : Rat) : pair b r = modelL 2 (r^2) b := by
  simp [pair,modelL]
  grind

theorem mom_step (n : Rat) : momL (n+2) = momL n + ((n+1)/2)^2 := by
  simp [momL]
  grind

-- Recursion adds the two extreme centered roots when t increases by two.
def leftJet (b : Rat) : Nat → Jet
  | 0 => one
  | 1 => quad 1 b
  | n+2 => mul (leftJet b n) (pair b (((n : Rat)+1)/2))

theorem leftJet_model (b : Rat) (n : Nat) :
    leftJet b n = modelL (n : Rat) (momL n) b := by
  match n with
  | 0 => simp [leftJet,one,modelL,momL]; grind
  | 1 => simp [leftJet,quad,modelL,momL]; grind
  | n+2 =>
    rw [leftJet, leftJet_model b n, pair_model, combine]
    have h : ((n+2 : Nat) : Rat) = (n : Rat)+2 := by simp
    rw [h, mom_step]

-- Product of (1-j^2*x^2) for 1 <= j <= n.
def rightInterior : Nat → Jet
  | 0 => one
  | n+1 => mul (rightInterior n) (quad 0 (-((n : Rat)+1)^2))

def sumSquares (n : Rat) : Rat := n*(n+1)*(2*n+1)/6

theorem squares_step (n : Rat) : sumSquares (n+1) = sumSquares n+(n+1)^2 := by
  simp [sumSquares]; grind

theorem rightInterior_model (n : Nat) :
    rightInterior n = ⟨1,0,-sumSquares n,0⟩ := by
  induction n with
  | zero => simp [rightInterior,one,sumSquares]; grind
  | succ n ih =>
    rw [rightInterior,ih]
    have h : ((n+1 : Nat) : Rat) = (n : Rat)+1 := by simp
    rw [h,squares_step]
    simp [mul,quad]; grind

def rightJet (n : Nat) : Jet := mul (lin ((n : Rat)+1)) (rightInterior n)

theorem rightJet_model (n : Nat) : rightJet n = modelR ((n : Rat)+1) (momR ((n : Rat)+1)) := by
  rw [rightJet,rightInterior_model]
  simp [mul,lin,modelR,momR,sumSquares]
  grind

theorem main_cancellation (t : Rat) :
    (modelL t (momL t) (beta t)).c2 = (modelR t (momR t)).c2 ∧
    (modelL t (momL t) (beta t)).c3 - (modelR t (momR t)).c3 = momL t := by
  simp [modelL,modelR,momL,momR,beta]
  grind

theorem shifted_c2 (t d : Rat) :
    (modelL t (momL t) (beta t+d)).c2 - (modelR t (momR t)).c2 = t*d := by
  simp [modelL,modelR,momL,momR,beta]; grind

theorem shifted_c3 (t d : Rat) :
    (modelL t (momL t) (beta t+d)).c3 - (modelR t (momR t)).c3 =
      momL t+t*(t-1)*d := by
  simp [modelL,modelR,momL,momR,beta]; grind

-- Integer lattice variables: U=AB with A=n-(t-1)/2 and B=k+(t+1)/2.
-- q is 24*U0, p is 24*U. No integer can be strictly between q and q-1.
def q (t z : Int) : Int := 24*z*z+24*z-5*(t*t-1)
def p (t n k : Int) : Int := 6*(2*n-t+1)*(2*k+t+1)

theorem basic_lattice_gap (p q : Int) : ¬ (q-1 < p ∧ p < q) := by omega
theorem negative_lattice_gap (p q : Int) : ¬ (q < p ∧ p < q+1) := by omega

-- Actual parity of the scaled lattice is stronger than the unit gap:
-- if t is odd, q-p is divisible by 4; if t is even, it is 3 mod 4.
theorem parity_even (t z n k : Int) (h : t % 2 = 0) :
    (q t z - p t n k) % 4 = 3 := by
  have ht : t = 2*(t/2) := by omega
  rw [ht]
  simp [q,p]
  -- The ring expression is four times an integer plus three.
  have he : 24*z*z+24*z-5*(2*(t/2)*(2*(t/2))-1)-
      6*(2*n-2*(t/2)+1)*(2*k+2*(t/2)+1) =
    4*(6*z*z+6*z-5*(t/2)*(t/2)-
       6*(n-t/2)*(k+t/2)-3*(n-t/2)-3*(k+t/2)-1)+3 := by grind
  omega

theorem parity_odd (t z n k : Int) (h : t % 2 = 1) :
    (q t z - p t n k) % 4 = 0 := by
  have ht : t = 2*(t/2)+1 := by omega
  rw [ht]
  simp [q,p]
  have he : 24*z*z+24*z-5*((2*(t/2)+1)*(2*(t/2)+1)-1)-
      6*(2*n-(2*(t/2)+1)+1)*(2*k+(2*(t/2)+1)+1) =
    4*(6*z*z+6*z-5*(t/2)*(t/2)-5*(t/2)-6*(n-t/2)*(k+t/2+1)) := by grind
  omega

theorem stronger_positive_gap (t z n k : Int) :
    ¬ (q t z - 3 < p t n k ∧ p t n k < q t z) := by
  intro h
  have ht : t % 2 = 0 ∨ t % 2 = 1 := by omega
  rcases ht with h0|h1
  · have hh := parity_even t z n k h0; omega
  · have hh := parity_odd t z n k h1; omega

-- Direct polynomial source bridge (not merely a conjectured surrogate).
def rise (x : Rat) : Nat → Rat
  | 0 => 1
  | m+1 => rise x m * (x+(m : Rat))

theorem rise_shift (x : Rat) (m : Nat) : rise x (m+1) = x*rise (x+1) m := by
  induction m with
  | zero => simp [rise]; grind
  | succ m ih =>
    rw [rise,ih,rise]
    simp
    grind

def centered (t : Nat) (a : Rat) : Rat := rise (a-((t : Rat)-1)/2) t

theorem centered_step (t : Nat) (a : Rat) :
  centered (t+2) a = centered t a * (a^2-(((t : Rat)+1)/2)^2) := by
  unfold centered
  rw [rise, rise_shift]
  have h : a-(((t+2 : Nat) : Rat)-1)/2+1 = a-((t : Rat)-1)/2 := by simp; grind
  rw [h]
  simp
  grind

def leftProd (u z : Rat) : Nat → Rat
  | 0 => 1
  | 1 => u
  | t+2 => leftProd u z t *
      ((u-(((t : Rat)+1)/2)^2)^2-(((t : Rat)+1)/2)^2*z^2)

theorem left_centered (t : Nat) (a b : Rat) :
  centered t a * centered t b = leftProd (a*b) (a-b) t := by
  match t with
  | 0 => simp [centered,rise,leftProd]
  | 1 => simp [centered,rise,leftProd]; grind
  | t+2 =>
    rw [centered_step,centered_step,leftProd,←left_centered t a b]
    grind

def rightProd (z : Rat) : Nat → Rat
  | 0 => 1
  | m+1 => rightProd z m * (z^2-((m : Rat)+1)^2)

theorem right_centered (m : Nat) (z : Rat) :
  rise (z-(m : Rat)) (2*(m+1)) = z*(z+(m : Rat)+1)*rightProd z m := by
  induction m with
  | zero => simp [rise,rightProd]; grind
  | succ m ih =>
    have he : 2*(m+1+1) = 2*(m+1)+2 := by omega
    rw [he,rise,rise_shift]
    have hh : z-((m+1 : Nat) : Rat)+1 = z-(m : Rat) := by simp; grind
    rw [hh,ih,rightProd]
    simp
    grind

-- The literal original product equation for integer (n,k) is represented
-- by the same rational polynomial, since Int -> Rat is injective.
def sourceEq (t : Nat) (n k : Rat) : Prop :=
  rise (n-(t : Rat)+1) t * rise (k+1) t =
  rise (n-k-2*(t : Rat)+1) (2*t)

theorem exact_source_bridge (m : Nat) (n k : Rat) :
  sourceEq (m+1) n k ↔
    let t : Rat := (m : Rat)+1
    let a := n-(t-1)/2
    let b := k+(t+1)/2
    let z := n-k-t
    leftProd (a*b) z (m+1) = z*(z+t)*rightProd z m := by
  dsimp
  unfold sourceEq
  have hA : n-(((m+1 : Nat) : Rat)-1)/2 - (((m+1 : Nat) : Rat)-1)/2 =
    n-((m+1 : Nat) : Rat)+1 := by grind
  have hB : k+(((m+1 : Nat) : Rat)+1)/2 - (((m+1 : Nat) : Rat)-1)/2 = k+1 := by grind
  have hZ : n-(((m+1 : Nat) : Rat)-1)/2-(k+(((m+1 : Nat) : Rat)+1)/2) =
    n-k-((m+1 : Nat) : Rat) := by grind
  have hR : n-k-((m+1 : Nat) : Rat)-(m : Rat) = n-k-2*((m+1 : Nat) : Rat)+1 := by simp; grind
  rw [←hA,←hB,←hR,←centered,←centered,left_centered,hZ,right_centered]
  simp
  grind

#print axioms exact_source_bridge
#print axioms combine
#print axioms leftJet_model
#print axioms rightJet_model
#print axioms main_cancellation
#print axioms shifted_c2
#print axioms shifted_c3
#print axioms stronger_positive_gap
end Jenkins63
