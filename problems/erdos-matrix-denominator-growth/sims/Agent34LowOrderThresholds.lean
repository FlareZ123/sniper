import Std

/-
Exact finite arithmetic in §§3,7 of Agent 36's all-order Erdős denominator
candidate. The formal theorem is deliberately scoped to the recurrence and
four cross-multiplied threshold inequalities; graph extremality and the
logarithmic bounds are separate mathematical obligations.

For state at length l:
  p = P_l, q = P_(l+1), f = F_l,
  g = sum_{j=0}^{l-1} F_j,
where P_0=0, P_1=1, P_(l+2)=a*P_(l+1)-P_l and F_l=sum_{j=1}^l P_j.
Thus F_(l-1)=f-p (also valid at l=0 with F_-1=0).
All recurrence arithmetic uses Int, so subtraction never truncates.
-/
namespace ErdosAgent34

set_option maxRecDepth 100000
set_option maxHeartbeats 10000000

structure State where
  p : Int
  q : Int
  f : Int
  g : Int
  deriving DecidableEq, Repr

def recurrence (a : Int) : Nat → State
  | 0 => ⟨0, 1, 0, 0⟩
  | l + 1 =>
      let s := recurrence a l
      ⟨s.q, a * s.q - s.p, s.f + s.q, s.g + s.f⟩

structure Arms where
  r : Nat
  s : Nat
  t : Nat
  deriving DecidableEq, Repr

def selectedArms : Nat → Arms
  | 5 => ⟨1,2,3⟩
  | 6 => ⟨1,2,5⟩
  | 7 => ⟨2,3,5⟩
  | 8 => ⟨3,4,5⟩
  | 9 => ⟨2,4,8⟩
  | 10 => ⟨3,6,7⟩
  | 11 => ⟨5,6,7⟩
  | 12 => ⟨4,5,11⟩
  | 13 => ⟨6,7,9⟩
  | 14 => ⟨7,8,9⟩
  | 15 => ⟨7,8,11⟩
  | 16 => ⟨8,9,11⟩
  | 17 => ⟨9,10,11⟩
  | _ => ⟨0,0,0⟩

def primitive (n : Nat) (u : Arms) : Prop :=
  0 < u.r ∧ u.r < u.s ∧ u.s < u.t ∧ u.r + u.s + u.t = 2*n-4 ∧
  Nat.gcd u.r (2*n-3) = 1 ∧ Nat.gcd u.s (2*n-3) = 1 ∧
  Nat.gcd u.t (2*n-3) = 1 ∧
  Nat.gcd (2*u.r+1) (2*u.s+1) = 1 ∧
  Nat.gcd (2*u.r+1) (2*u.t+1) = 1 ∧
  Nat.gcd (2*u.s+1) (2*u.t+1) = 1 ∧
  ¬ (n%2 = 1 ∧ u.r%3 = 2 ∧ u.s%3 = 2 ∧ u.t%3 = 2)

instance (n : Nat) (u : Arms) : Decidable (primitive n u) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _ ∧ _))

structure MixedData where
  d : Int
  t1 : Int
  t2 : Int
  t3 : Int
  h : Int
  deriving Repr

def mixedData (n : Nat) (u : Arms) : MixedData :=
  let a : Int := (n : Int) - 2
  let x := recurrence a u.r
  let y := recurrence a u.s
  let z := recurrence a u.t
  let z1 := x.p + x.q
  let z2 := y.p + y.q
  let z3 := z.p + z.q
  let b1 := x.f - (y.f-y.p) - (z.f-z.p)
  let b2 := y.f - (x.f-x.p) - (z.f-z.p)
  let b3 := z.f - (x.f-x.p) - (y.f-y.p)
  let d := z1*z2*z3 - x.p*z2*z3 - y.p*z1*z3 - z.p*z1*z2
  let t1 := b1*(z2*z3-y.p*z3-z.p*z2)+b2*y.p*z3+b3*z.p*z2
  let t2 := b2*(z1*z3-x.p*z3-z.p*z1)+b1*x.p*z3+b3*z.p*z1
  let t3 := b3*(z1*z2-x.p*z2-y.p*z1)+b1*x.p*z2+b2*y.p*z1
  let W := x.f*t1 + y.f*t2 + z.f*t3 - d*(x.g+y.g+z.g)
  ⟨d,t1,t2,t3,(a*(n : Int)+1)*d+a*W⟩

def expectedH : Nat → Int
  | 5 => 10226
  | 6 => 1499473
  | 7 => 331963304
  | 8 => 102265655713
  | 9 => 42019322791564
  | 10 => 22225570031550081
  | 11 => 14703574548719208626
  | 12 => 11896364997881746836481
  | 13 => 11556410363440061438891560
  | 14 => 13273435983856564048799809369
  | 15 => 17793533289076235002941930907696
  | 16 => 27531867299687674193481312641217665
  | 17 => 48699775873247154354100786013418212234
  | _ => 0

/-
With k=2n-3, kappa=(n-1)/n, omega=(n-2)/n, and
U=n^(2n-2)*kappa^(2k), these are respectively
  q > U/2,
  n*kappa^2 > 2,
  q > (n-1)^(2n-4),
  q > n^(2n-2)*kappa^(2n)*omega^(n-2).
For n>=5 all multiplied denominators n^(2n-4) and n^n are positive.
-/
def thresholds (n : Nat) (q : Int) : Prop :=
  2*q*(n : Int)^(2*n-4) > ((n : Int)-1)^(4*n-6) ∧
  ((n : Int)-1)^2 > 2*(n : Int) ∧
  q > ((n : Int)-1)^(2*n-4) ∧
  q*(n : Int)^n > ((n : Int)-1)^(2*n)*((n : Int)-2)^(n-2)

instance (n : Nat) (q : Int) : Decidable (thresholds n q) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

def witnessCheck (n : Nat) : Prop :=
  primitive n (selectedArms n) ∧
  let d := mixedData n (selectedArms n)
  d.h = expectedH n ∧
  Nat.gcd (Nat.gcd (Nat.gcd d.d.natAbs d.t1.natAbs) d.t2.natAbs) d.t3.natAbs = 1 ∧
  thresholds n d.h

instance (n : Nat) : Decidable (witnessCheck n) :=
  inferInstanceAs (Decidable (_ ∧ _ ∧ _ ∧ _))

-- Evaluated by the trusted kernel; no native_decide or custom axioms.
theorem finiteWitnessChecks : ∀ i : Fin 13, witnessCheck (i.val+5) := by decide

theorem everyLowOrderWitness (n : Nat) (hn : 5 ≤ n) (hn' : n ≤ 17) :
    witnessCheck n := by
  have h := finiteWitnessChecks ⟨n-5, by omega⟩
  have he : n-5+5=n := by omega
  simpa only [he] using h

theorem everyLowOrderThreshold (n : Nat) (hn : 5 ≤ n) (hn' : n ≤ 17) :
    thresholds n (mixedData n (selectedArms n)).h := by
  exact (everyLowOrderWitness n hn hn').2.2.2

#print axioms finiteWitnessChecks
#print axioms everyLowOrderWitness
#print axioms everyLowOrderThreshold
#print everyLowOrderThreshold

end ErdosAgent34
