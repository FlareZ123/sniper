import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace BohemianAsymptotic46

-- Transfer matrix [[z+1,1],[1,1]] acting on the first column;
-- coefficients indexed by Int so the shift by one is literal.
def uv (n : Nat) (k : Int) : Nat × Nat :=
  match n with
  | 0 => (if k = 0 then 1 else 0, 0)
  | n+1 => ((uv n (k-1)).1 + (uv n k).1 + (uv n k).2,
            (uv n k).1 + (uv n k).2)

def U (n : Nat) (k : Int) : Nat := (uv n k).1
def V (n : Nat) (k : Int) : Nat := (uv n k).2

theorem v_sum (n : Nat) (k : Int) : V n k = ((List.range n).map (fun i => U i k)).sum := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change U n k + V n k = ((List.range (n+1)).map (fun i => U i k)).sum
    rw [ih, List.range_succ, List.map_append, List.sum_append]
    simp [Nat.add_comm]

theorem u_recurrence (n : Nat) (k : Int) :
  U (n+1) k = U n (k-1) + ((List.range (n+1)).map (fun i => U i k)).sum := by
  change U n (k-1) + U n k + V n k = U n (k-1) + ((List.range (n+1)).map (fun i => U i k)).sum
  rw [← v_sum, show V (n+1) k = U n k + V n k from rfl]
  omega

theorem sum_abs_bound (l : List Nat) (f : Nat → Int) (g : Nat → Nat)
    (h : ∀ i ∈ l, (f i).natAbs ≤ g i) :
    (l.map f).sum.natAbs ≤ (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons, List.sum_cons]
    have ha := h a (by simp)
    have hl := ih (fun i hi => h i (by simp [hi]))
    have ht := Int.natAbs_add_le (f a) (l.map f).sum
    omega

-- Signed coefficient recurrence of ANY population-bounded Hessenberg matrix.
-- w(n,i) = -h_(i+1,n+1) times the subdiagonal product, hence |w| <= 1.
-- This is a universal recurrence theorem; the determinant expansion itself is
-- proved in the accompanying manuscript, not assumed as a Lean matrix library.
theorem coefficient_majorization
    (p : Nat → Int → Int) (w : Nat → Nat → Int)
    (base : ∀ k, p 0 k = if k = 0 then 1 else 0)
    (weight : ∀ n i, (w n i).natAbs ≤ 1)
    (recurrence : ∀ n k, p (n+1) k = p n (k-1) +
      ((List.range (n+1)).map (fun i => w n i * p i k)).sum) :
    ∀ n k, (p n k).natAbs ≤ U n k := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro k
    cases n with
    | zero => rw [base]; by_cases h : k = 0 <;> simp [U, uv, h]
    | succ n =>
      rw [recurrence, u_recurrence]
      have hn := ih n (by omega) (k-1)
      have hs := sum_abs_bound (List.range (n+1)) (fun i => w n i * p i k) (fun i => U i k) (by
        intro i hi
        rw [Int.natAbs_mul]
        have hw := weight n i
        have hp := ih i (List.mem_range.mp hi) k
        calc
          (w n i).natAbs * (p i k).natAbs ≤ 1 * (p i k).natAbs := Nat.mul_le_mul_right _ hw
          _ ≤ U i k := by simpa using hp)
      have ht := Int.natAbs_add_le (p n (k-1)) ((List.range (n+1)).map (fun i => w n i * p i k)).sum
      omega

-- Exact arithmetic in Q[s]/(s^2-5). All checks below use kernel reduction.
abbrev Q5 := Rat × Rat
def qa (x y : Q5) : Q5 := (x.1 + y.1, x.2 + y.2)
def qneg (x : Q5) : Q5 := (-x.1, -x.2)
def qs (x y : Q5) : Q5 := qa x (qneg y)
def qm (x y : Q5) : Q5 := (x.1*y.1+5*x.2*y.2,x.1*y.2+x.2*y.1)
def qscale (r : Rat) (x : Q5) : Q5 := (r*x.1,r*x.2)
def qi (x : Q5) : Q5 := qscale (1/(x.1*x.1-5*x.2*x.2)) (x.1,-x.2)
def qd (x y : Q5) : Q5 := qm x (qi y)
def qr (x : Rat) : Q5 := (x,0)

-- Truncated ordinary Taylor series through order four in s=log z.
-- Rather than differentiate radicals, solve lambda^2-(e^s+2)lambda+e^s=0
-- coefficient by coefficient; lambda_0=(3+sqrt5)/2 makes the linear pivot sqrt5.
def coeff (x : List Q5) (k : Nat) : Q5 := x[k]?.getD (0,0)
def conv (x y : List Q5) (k : Nat) : Q5 :=
  (List.range (k+1)).foldl (fun a i => qa a (qm (coeff x i) (coeff y (k-i)))) (0,0)
def expJet : List Q5 := [(1,0),(1,0),(1/2,0),(1/6,0),(1/24,0)]
def traceJet : List Q5 := [(3,0),(1,0),(1/2,0),(1/6,0),(1/24,0)]
def lambdaJet : List Q5 :=
  (List.range' 1 4).foldl (fun a j => a ++ [qd (qa (qs (conv traceJet a j) (conv a a j)) (qneg (coeff expJet j))) (0,1)]) [(3/2,1/2)]

theorem eigenjet : (List.range 5).all (fun k =>
    qs (qa (conv lambdaJet lambdaJet k) (coeff expJet k)) (conv traceJet lambdaJet k) == (0,0)) = true := by decide +kernel

-- Series for alpha=(lambda-1)/(2lambda-e^s-2).
def numerator : List Q5 := (qs (coeff lambdaJet 0) (1,0)) :: lambdaJet.drop 1
def denominator : List Q5 := (List.range 5).map (fun k => qs (qscale 2 (coeff lambdaJet k)) (coeff traceJet k))
def quotientJet (a b : List Q5) (order : Nat) : List Q5 :=
  (List.range (order+1)).foldl (fun c j => c ++ [qd (qs (coeff a j) (conv b c j)) (coeff b 0)]) []
def alphaJet : List Q5 := quotientJet numerator denominator 4

theorem amplitudejet : (List.range 5).all (fun k => conv alphaJet denominator k == coeff numerator k) = true := by decide +kernel

-- Derivatives of log f(s) are coefficients of f'(s)/f(s), times factorial.
def logDerivatives (a : List Q5) : List Q5 :=
  let derivative := (List.range 4).map (fun k => qscale (Rat.ofInt (Int.ofNat (k+1))) (coeff a (k+1)))
  let b := quotientJet derivative a 3
  [coeff b 0, coeff b 1, qscale 2 (coeff b 2), qscale 6 (coeff b 3)]

theorem cumulants : logDerivatives lambdaJet = [(1/2,-1/10),(0,3/25),(0,11/125),(0,-3/125)] := by decide +kernel

theorem amplitude_cumulants : (logDerivatives alphaJet).take 2 = [(-1/5,1/5),(-8/25,4/25)] := by decide +kernel

def mu : Q5 := (1/2,-1/10)
def variance : Q5 := (0,3/25)
def k3 : Q5 := (0,11/125)
def k4 : Q5 := (0,-3/125)
def b1 : Q5 := (-1/5,1/5)
def b2 : Q5 := (-8/25,4/25)
def modeShift : Q5 := qs b1 (qd k3 (qscale 2 variance))
def correction : Q5 := qs (qs (qd k4 (qscale 8 (qm variance variance))) (qd b2 (qscale 2 variance))) (qd (qm k3 k3) (qscale 12 (qm (qm variance variance) variance)))

theorem mode_shift_exact : modeShift = (-17/30,1/5) := by decide +kernel
theorem correction_exact : correction = (-2/3,487/3240) := by decide +kernel

-- Finite check of the coefficient transfer, including Fibonacci total.
def row (n : Nat) : List Nat := (List.range (n+1)).map (fun k => U n (Int.ofNat k))
theorem first_rows : (List.range 9).map row =
  [[1],[1,1],[2,2,1],[4,5,3,1],[8,12,9,4,1],[16,28,25,14,5,1],
    [32,64,66,44,20,6,1],[64,144,168,129,70,27,7,1],
    [128,320,416,360,225,104,35,8,1]] := by decide +kernel

#print axioms v_sum
#print axioms u_recurrence
#print axioms coefficient_majorization
#print axioms eigenjet
#print axioms amplitudejet
#print axioms cumulants
#print axioms amplitude_cumulants
#print axioms mode_shift_exact
#print axioms correction_exact
#print axioms first_rows
end BohemianAsymptotic46
