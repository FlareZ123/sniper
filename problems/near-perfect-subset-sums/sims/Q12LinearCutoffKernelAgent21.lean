import Std
namespace Q12A21Linear

-- Exact comparison recurrence, q_0=1, q_1=R; n is the current index.
def step (R n : Nat) (a b : Int) : Int := ((R+n:Nat):Int)*b-2*(R:Int)*(n:Int)*a

def qIter (R : Nat) : Nat → Nat → Int → Int → Int
  | 0, _, _, b => b
  | k+1, n, a, b => qIter R k (n+1) b (step R n a b)

def posLoop (R : Nat) : Nat → Nat → Int → Int → Bool
  | 0, _, _, b => decide (0<b)
  | k+1, n, a, b => decide (0<b) && posLoop R k (n+1) b (step R n a b)

theorem posLoop_sound (R k n : Nat) (a b : Int) (H : posLoop R k n a b = true)
    (j : Nat) (hj : j≤k) : 0<qIter R j n a b := by
  induction k generalizing n a b j with
  | zero =>
    have e : j=0 := by omega
    simpa [e,posLoop,qIter] using H
  | succ k ih =>
    simp only [posLoop,Bool.and_eq_true,decide_eq_true_eq] at H
    cases j with
    | zero => simpa [qIter] using H.1
    | succ j => exact ih _ _ _ H.2 j (by omega)

def comparisonPositive (R r : Nat) : Prop := 0<R ∧ ∀ j, j<r → 0<qIter R j 1 1 (R:Int)

def fall (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => n*fall (n-1) k

def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def binom (n k : Nat) : Nat := fall n k / fact k

-- At m0=71r, u=r-1, all three upper-bound alternatives are exact
-- integer inequalities, equivalent to the corresponding rational bounds.
def alternatives (r R : Nat) : Prop :=
  let u := r-1
  let m := 71*r
  let C := binom m u
  m≥R*R+3 ∨ 2*C>5*binom (R+u-1) u ^ 2 ∨
    2*C*4^(2*u)*1000^(2*R)>5*37^(2*u)*1071^(2*R)

instance (r R : Nat) : Decidable (alternatives r R) := by
  unfold alternatives
  infer_instance

-- A single explicit witness formula, no search or monotonicity assumption.
def witness (r : Nat) : Nat := max 2 (583*(r-1)/100-4*Nat.sqrt r-1)

def valid (r : Nat) : Bool :=
  let R := witness r
  decide (0<R) && posLoop R (r-1) 1 1 (R:Int) && decide (alternatives r R)

theorem witness_sound {r : Nat} (H : valid r = true) :
    comparisonPositive (witness r) r ∧ alternatives r (witness r) := by
  unfold valid at H
  simp only [Bool.and_eq_true,decide_eq_true_eq] at H
  exact ⟨⟨H.1.1,fun j hj => posLoop_sound _ _ _ _ _ H.1.2 j (by omega)⟩,H.2⟩

def RowOK (lo hi : Nat) : Prop := ∀ r, lo≤r → r<hi → valid r = true

theorem row_single {n : Nat} (H : valid n=true) : RowOK n (n+1) := by
  intro r lo hi
  have e : r=n := by omega
  simpa [e] using H

theorem row_join {lo mid hi : Nat} (a : RowOK lo mid) (b : RowOK mid hi) : RowOK lo hi := by
  intro r hlo hhi
  by_cases H : r<mid
  · exact a r hlo H
  · exact b r (by omega) hhi

-- Rational endpoints for log(a/b) via the atanh series, a>=b>0.
-- Their real-variable interpretation is justified in the proof text.
def z (a b : Nat) : Rat := ((a-b:Nat):Rat) / ((a+b:Nat):Rat)
def L (a b : Nat) : Rat :=
  2*((List.range 8).map (fun k => (z a b)^(2*k+1) / ((2*k+1:Nat):Rat))).sum
def U (a b : Nat) : Rat := L a b+2*(z a b)^17/(17*(1-(z a b)^2))

set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 10000

theorem log_gap : 4*L 2 1+L 71 64+70*L 71 70-2*U 17 10-2-
    (583:Rat)/50*(5/12)+(583:Rat)/50*L 17 12>1/100 := by decide +kernel
-- e < sum_{k=0}^6 1/k! + 1/(6*6!) = 11743/4320 < 87/32.
theorem e_upper : (11743:Rat)/4320<87/32 := by decide +kernel
theorem cauchy_bounds : (17:Rat)/5*(87/32)<37/4 ∧
    ((87:Rat)/32)^5*((12:Rat)/17)^12<((1071:Rat)/1000)^12 := by decide +kernel
-- At u=500, 4e^4/(5sqrt(500)) > 4(8/3)^4/(5*23)>1.
theorem tail_bound : 4*8^4>5*23*3^4 ∧ 23^2>500 ∧
    (1:Rat)+1+1/2+1/6+1/24>8/3 := by decide +kernel
-- lambda = 3+2sqrt(2) < 583/100.
theorem lambda_bound : 283^2>8*100^2 := by decide

#print axioms posLoop_sound
#print axioms witness_sound
#print axioms log_gap
#print axioms cauchy_bounds
#print axioms tail_bound
end Q12A21Linear
