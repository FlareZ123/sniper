import Std
open Lean.Grind Std
namespace IndepKernel111
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Pure recurrence with four adjacent binomial coefficients for each
-- of the two large parallel classes. No arrays, loops, or native_decide.
structure State where
  b0 : Nat
  b1 : Nat
  b2 : Nat
  b3 : Nat
  c0 : Nat
  c1 : Nat
  c2 : Nat
  c3 : Nat
  scale : Int
  val : Int
  der : Int
  second : Int
  deriving DecidableEq

def init : State := ⟨1,0,0,0,1,0,0,0,1,1,0,0⟩

def coeff (j b0 b1 b2 b3 c0 c1 c2 c3 : Nat) : Nat :=
  b0*c0 +
  (if j>=1 then 3*(b0*c1+b1*c0) else 0) +
  (if j>=2 then 3*(b0*c2+b1*c1+b2*c0) else 0) +
  (if j>=3 then b0*c3+b1*c2+b2*c1+b3*c0 else 0) +
  (if j>=2 then 3*b1*c1 else 0) +
  (if j>=3 then 3*(b1*c2+b2*c1) else 0) +
  (if j>=4 then b1*c3+b2*c2+b3*c1 else 0)

def step (j : Nat) (s : State) : State :=
  match s with
  | ⟨b0,b1,b2,_b3,c0,c1,c2,_c3,scale,val,der,second⟩ =>
    let b := b0*(562-j)/j
    let c := c0*(601-j)/j
    let h := coeff j b b0 b1 b2 c c0 c1 c2
    let sc := scale*318096
    ⟨b,b0,b1,b2,c,c0,c1,c2,sc,(-481)*val+Int.ofNat h*sc,(-481)*der+val,(-481)*second+2*der⟩

def run : Nat → State
  | 0 => init
  | j+1 => step (j+1) (run j)

-- Binomial recurrence. Its ordinary combinatorial identification follows
-- from C(N,j+1)=C(N,j)(N-j)/(j+1), with zero outside [0,N].
def chooseRec (N : Nat) : Nat → Nat
  | 0 => 1
  | j+1 => chooseRec N j*(N-j)/(j+1)

def lag (N j k : Nat) : Nat := if k≤j then chooseRec N (j-k) else 0

theorem lag_zero (N j : Nat) : lag N j 0=chooseRec N j := by simp [lag]

theorem lag_shift (N j k : Nat) : lag N (j+1) (k+1)=lag N j k := by
  simp [lag, Nat.succ_le_succ_iff, Nat.succ_sub_succ_eq_sub]

theorem chooseRec_succ (N j : Nat) : chooseRec N (j+1)=chooseRec N j*(N-j)/(j+1) := rfl

-- The projections of the update are separate equations so that the
-- induction never unfolds a closed large numeral computation.
theorem step_b0 (j : Nat) (s : State) : (step j s).b0=s.b0*(562-j)/j := by cases s; rfl
theorem step_b1 (j : Nat) (s : State) : (step j s).b1=s.b0 := by cases s; rfl
theorem step_b2 (j : Nat) (s : State) : (step j s).b2=s.b1 := by cases s; rfl
theorem step_b3 (j : Nat) (s : State) : (step j s).b3=s.b2 := by cases s; rfl
theorem step_c0 (j : Nat) (s : State) : (step j s).c0=s.c0*(601-j)/j := by cases s; rfl
theorem step_c1 (j : Nat) (s : State) : (step j s).c1=s.c0 := by cases s; rfl
theorem step_c2 (j : Nat) (s : State) : (step j s).c2=s.c1 := by cases s; rfl
theorem step_c3 (j : Nat) (s : State) : (step j s).c3=s.c2 := by cases s; rfl

theorem binomial_invariant (j : Nat) :
  (run j).b0=lag 561 j 0 ∧ (run j).b1=lag 561 j 1 ∧
  (run j).b2=lag 561 j 2 ∧ (run j).b3=lag 561 j 3 ∧
  (run j).c0=lag 600 j 0 ∧ (run j).c1=lag 600 j 1 ∧
  (run j).c2=lag 600 j 2 ∧ (run j).c3=lag 600 j 3 := by
  induction j with
  | zero => decide
  | succ j ih =>
    rcases ih with ⟨hb0,hb1,hb2,_hb3,hc0,hc1,hc2,_hc3⟩
    simp only [run, step_b0,step_b1,step_b2,step_b3,step_c0,step_c1,step_c2,step_c3,
      hb0,hb1,hb2,hc0,hc1,hc2]
    rw [show 562-(j+1)=561-j by omega, show 601-(j+1)=600-j by omega]
    simp only [lag_zero,chooseRec_succ,lag_shift]
    simp

-- Fixed a=3 coefficient from the 2j-subset formula, with epsilon
-- denoting use of the slack coordinate and k the number in class A.
-- delta=j-ell: epsilon<=delta<=k and k+epsilon<=j.
def smallChoose (k : Nat) : Nat := chooseRec 3 k

def summand (j eps k delta : Nat) : Nat :=
  if k+eps≤j ∧ eps≤delta ∧ delta≤k then
    smallChoose k * lag 561 j delta * lag 600 j (k+eps-delta)
  else 0

def subsetCoeff (j : Nat) : Nat :=
  (((List.range 2).flatMap fun eps =>
    (List.range 4).flatMap fun k =>
      (List.range 4).map fun delta => summand j eps k delta)).sum

def hstar (j : Nat) : Nat := coeff j
  (lag 561 j 0) (lag 561 j 1) (lag 561 j 2) (lag 561 j 3)
  (lag 600 j 0) (lag 600 j 1) (lag 600 j 2) (lag 600 j 3)

-- Explicit expansion of the 16 admissible terms, including small-j
-- boundary cases. This is purely symbolic arithmetic, not a search.
theorem subsetCoeff_eq (j : Nat) : subsetCoeff j=hstar j := by
  simp [subsetCoeff, summand, hstar, coeff, smallChoose, chooseRec, List.range_succ]
  <;> grind

def coeffState (j : Nat) (s : State) : Nat := coeff j s.b0 s.b1 s.b2 s.b3 s.c0 s.c1 s.c2 s.c3

theorem coefficient_invariant (j : Nat) : coeffState j (run j)=subsetCoeff j := by
  rcases binomial_invariant j with ⟨hb0,hb1,hb2,hb3,hc0,hc1,hc2,hc3⟩
  rw [subsetCoeff_eq]
  simp [coeffState,hstar,hb0,hb1,hb2,hb3,hc0,hc1,hc2,hc3]

-- All coefficients after 564 vanish: B has 561 elements and delta<=3.
theorem chooseRec_zero_gt (N k : Nat) (h : N<k) : chooseRec N k=0 := by
  induction k with
  | zero => omega
  | succ k ih =>
    rw [chooseRec_succ]
    by_cases hk : N<k
    · simp [ih hk]
    · have he : N=k := by omega
      simp [he]

theorem lag_zero_gt (N j k : Nat) (h : N+k<j) : lag N j k=0 := by
  have hk : k≤j := by omega
  simp [lag,hk,chooseRec_zero_gt N (j-k) (by omega)]

theorem support_upper (j : Nat) (hj : 564<j) : subsetCoeff j=0 := by
  rw [subsetCoeff_eq]
  simp [hstar,coeff,lag_zero_gt 561 j 0 (by omega),lag_zero_gt 561 j 1 (by omega),
    lag_zero_gt 561 j 2 (by omega),lag_zero_gt 561 j 3 (by omega)]

theorem constant_coeff : subsetCoeff 0=1 := by decide

theorem first_coeff : subsetCoeff 1=340083 := by decide

theorem leading_coeff : subsetCoeff 564=154278020159555327732501953305232285288099477163116660878900 := by
  rw [←coefficient_invariant 564]
  decide

-- Simultaneous Horner evaluation for the reversed polynomial and its
-- first two derivatives at p/q=-481/318096, scaled by q^j,q^(j-1),q^(j-2).
-- The product rule for xP+h gives these recurrences exactly.
def scaledHorner : Nat → Int × Int × Int
  | 0 => (1,0,0)
  | j+1 =>
    let (a,b,c) := scaledHorner j
    ((-481)*a+Int.ofNat (subsetCoeff (j+1))*318096^(j+1),(-481)*b+a,(-481)*c+2*b)

theorem step_scale (j : Nat) (s : State) : (step j s).scale=s.scale*318096 := by cases s; rfl

theorem scale_invariant (j : Nat) : (run j).scale=318096^j := by
  induction j with
  | zero => rfl
  | succ j ih => simp [run,step_scale,ih,Int.pow_succ]

theorem step_val (j : Nat) (s : State) : (step j s).val=
    (-481)*s.val+Int.ofNat (coeffState j (step j s))*(step j s).scale := by cases s; rfl

theorem step_der (j : Nat) (s : State) : (step j s).der=(-481)*s.der+s.val := by cases s; rfl

theorem step_second (j : Nat) (s : State) : (step j s).second=(-481)*s.second+2*s.der := by cases s; rfl

theorem horner_invariant (j : Nat) :
    ((run j).val,(run j).der,(run j).second)=scaledHorner j := by
  induction j with
  | zero => rfl
  | succ j ih =>
    rw [scaledHorner, ← ih]
    simp only [Prod.mk.injEq]
    have hc := coefficient_invariant (j+1)
    have hs := scale_invariant (j+1)
    rw [run] at hc hs ⊢
    rw [step_val,step_der,step_second,hc,hs]
    exact ⟨rfl,rfl,rfl⟩

-- The complete degree-564 integer witness: kernel-only reduction.
-- No custom axioms, sorry, native_decide, or precomputed unproved literals.
theorem final : (run 564).der^2 < (run 564).val*(run 564).second := by decide

theorem exact_laguerre_violation :
    (scaledHorner 564).2.1^2 < (scaledHorner 564).1*(scaledHorner 564).2.2 := by
  rw [←horner_invariant 564]
  exact final

#print axioms binomial_invariant
#print axioms subsetCoeff_eq
#print axioms coefficient_invariant
#print axioms support_upper
#print axioms constant_coeff
#print axioms first_coeff
#print axioms leading_coeff
#print axioms scale_invariant
#print axioms horner_invariant
#print axioms final
#print axioms exact_laguerre_violation
end IndepKernel111
