import Std
set_option maxRecDepth 20000
set_option maxHeartbeats 0

/- Exact finite/algebraic cores of the near-half nonnegative k-sum theorem.
   Probability, Fourier smoothing and the variance identities are in prose. -/
namespace NearHalf56

/-- The two-negative witness has total sum zero. Its k-sum with j of the
    two negative entries is 2*k-n*j, hence nonnegative iff j=0. -/
theorem witness_sign (n k j : Nat) (hn : 2*k < n) (hj : j ≤ 2) :
    (0 ≤ (2 : Int)*(k : Int) - (n : Int)*(j : Int)) ↔ j=0 := by
  have h : j=0 ∨ j=1 ∨ j=2 := by omega
  rcases h with h | h | h <;> subst j <;> simp <;> omega

def contained (a b : Nat) : Bool := (a &&& b) == a
def family (m : Nat) : List Nat := (List.range 8).filter (fun i => m.testBit i)
def isAntichain (xs : List Nat) : Bool :=
  xs.all (fun a => xs.all (fun b => a == b || (!(contained a b) && !(contained b a))))

/-- All 256 families in the three-cube: every antichain has at most three members. -/
theorem antichain3 : (List.range 256).all (fun m =>
    !isAntichain (family m) || (family m).length ≤ 3) = true := by decide

/-- If all avoiding sets except B are good, and the two one-entry classes
    together more than replace B, a minimizing family has B=0. -/
theorem repair_count (W B G1 G2 G12 : Nat) (hB : B ≤ W)
    (h : 1000*(G1+G2) ≥ 1881*B)
    (hmin : W-B+G1+G2+G12 ≤ W) :
    B=0 ∧ G1=0 ∧ G2=0 ∧ G12=0 := by omega

/-- Unreduced positive-denominator fractions for closed arithmetic checks.
    Equality and inequalities below are cross-multiplied; no numerical oracle. -/
structure Fr where
  num : Int
  den : Int
instance (n : Nat) : OfNat Fr n := ⟨⟨Int.ofNat n,1⟩⟩
instance : Add Fr := ⟨fun x y => ⟨x.num*y.den+y.num*x.den,x.den*y.den⟩⟩
instance : Sub Fr := ⟨fun x y => ⟨x.num*y.den-y.num*x.den,x.den*y.den⟩⟩
instance : Mul Fr := ⟨fun x y => ⟨x.num*y.num,x.den*y.den⟩⟩
instance : Div Fr := ⟨fun x y => ⟨x.num*y.den,x.den*y.num⟩⟩
instance : HPow Fr Nat Fr := ⟨fun x n => ⟨x.num^n,x.den^n⟩⟩
instance : LT Fr := ⟨fun x y => x.num*y.den < y.num*x.den⟩
instance (x y : Fr) : Decidable (x < y) := Int.decLt _ _
def eqFr (x y : Fr) : Prop := x.num*y.den = y.num*x.den
instance (x y : Fr) : Decidable (eqFr x y) := Int.decEq _ _

def n0 : Fr := 100000000
def delta : Fr := 1/1000000
def h : Fr := 1/200
def a : Fr := 3/1250
def b : Fr := 1/20
def E0 : Fr := 1/10

theorem shift_bad : delta*n0/(n0-1)/(a*a) < (7/40 : Fr) := by decide

theorem three_head_bad : 3*delta+12/(h*h*(n0-1)) < (1/200 : Fr) := by decide

theorem three_head_gain : (41/50 : Fr)*(5/16) > 2501/10000 := by decide

theorem antichain_interval : 2*a < h := by decide

theorem tail_bad : delta/(E0/8) + (1/(n0-1))/((E0/16)*(E0/16)) +
    2*delta+1/(n0-1) < (1/200 : Fr) := by decide

theorem head_energy_error : 4*h < E0/4 := by decide

theorem gauss_central : b*b/(E0/2+b*b) < (219/1000 : Fr)^2 := by decide

theorem gauss_exp_factor : 1/(1-a*a/(2*b*b)) < (501/500 : Fr) := by decide

theorem gauss_concentration : (219/1000+1/100000 : Fr)*(501/500) < 11/50 := by decide

theorem tail_gain : (41/50 : Fr)*(39/100) > 2501/10000 := by decide

theorem pattern_lower : ((1-delta)/2)^2-1/(n0-1) > (2499/10000 : Fr) := by decide

theorem pattern_upper : ((1+delta)/2)^2 < (2501/10000 : Fr) := by decide

theorem residual_p_close : (delta*n0/2+1)/(n0-2) < (1/1000 : Fr) := by decide

theorem inclusion_error : 6/(n0-5) < (1/1000000 : Fr) := by decide

theorem moment_p4_negative : (249/1000 : Fr)*(1-6*(249/1000))+26/1000000 < 0 := by decide

theorem moment_s4_upper : (3/16 : Fr)+12/1000000 < 19/100 := by decide

theorem moment_positive : (249/1000 : Fr)^2/(4*(19/100)) > 2/25 := by decide

theorem variance_upper : (1/4 : Fr)*(n0-2)/(n0-3) < 251/1000 := by decide

theorem gap_bad : ((251/1000)*E0)/((6/25 : Fr)^2) < 11/25 := by decide

theorem gap_gain : (2 : Fr)*(2499/10000)*(14/25) > 2501/10000 := by decide

theorem absolute_sum : 2*(1-E0)-(1/2 : Fr)^2 > (31/25 : Fr)^2 := by decide

theorem sign_main_bad : ((251/1000)*E0)/((3/5 : Fr)^2) < 7/100 := by decide

theorem sign_gain : (2499/10000 : Fr)*(93/100+2/25) > 2501/10000 := by decide

theorem subset_ratio : (((1-delta)/2)-1/n0)/((1+delta)/2) > (99/100 : Fr) := by decide

theorem repair_mean : (99/100 : Fr)*(31/25) > 6/5 := by decide

theorem repair_bad : eqFr (((2 : Fr)*(1/100)*E0)/((1/5 : Fr)^2)) (1/20) := by decide

theorem repair_gain : eqFr ((2 : Fr)*(19/20)*(99/100)) (1881/1000) := by decide

#print axioms witness_sign
#print axioms antichain3
#print axioms repair_count
#print axioms shift_bad
#print axioms three_head_bad
#print axioms three_head_gain
#print axioms antichain_interval
#print axioms tail_bad
#print axioms head_energy_error
#print axioms gauss_central
#print axioms gauss_exp_factor
#print axioms gauss_concentration
#print axioms tail_gain
#print axioms pattern_lower
#print axioms pattern_upper
#print axioms residual_p_close
#print axioms inclusion_error
#print axioms moment_p4_negative
#print axioms moment_s4_upper
#print axioms moment_positive
#print axioms variance_upper
#print axioms gap_bad
#print axioms gap_gain
#print axioms absolute_sum
#print axioms sign_main_bad
#print axioms sign_gain
#print axioms subset_ratio
#print axioms repair_mean
#print axioms repair_bad
#print axioms repair_gain
end NearHalf56
