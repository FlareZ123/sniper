import Std
namespace QMLR46
set_option maxRecDepth 8192
set_option maxHeartbeats 0

-- Carry-free Kronecker evaluation of a bivariate polynomial and its
-- formal first derivative in u=q-2.  Every encoded recurrence operation
-- is exact natural-number arithmetic.  See the manuscript for the
-- degree and coefficient-sum bounds that guarantee no carries.
abbrev AD := Nat × Nat

def adAdd (a b : AD) : AD := (a.1+b.1,a.2+b.2)
def adMul (a b : AD) : AD := (a.1*b.1,a.2*b.1+a.1*b.2)
def adQPow (q d : Nat) : AD := (q^d, d*q^(d-1))
def zero : AD := (0,0)
def one : AD := (1,0)

def step (q e d : Nat) (p h : Array AD) : Array AD :=
  let x := adQPow q (d-1)
  let a := adMul (e-1,0) x
  let b := if d≤1 then zero else
    adMul (x.1-1,x.2) (adAdd one (adMul (e,0) (adQPow q (d-2))))
  (Array.range (2*d+1)).map fun i =>
    let t0 := p[i]?.getD zero
    let t1 := if i=0 then zero else adMul a (p[i-1]?.getD zero)
    let t2 := if i<2 then zero else p[i-2]?.getD zero
    let t3 := if i<2 then zero else adMul b (h[i-2]?.getD zero)
    adAdd (adAdd t0 t1) (adAdd t2 t3)

def rank (q e d : Nat) : Array AD :=
  ((List.range d).foldl (fun (p,h) i => (step q e (i+1) p h,p)) (#[one],#[])).1

-- Compute positive-product coefficient dominance via digits.  Degree
-- in u <= d(d-1) and in v <=2d; the chosen base is bigger than the
-- sum of coefficients in either product (checked again at q=e=3).
def finiteCheck (d k : Nat) : Bool :=
  let bits := 2*d*(d+1)+16
  let stride := d*(d-1)+1
  let count := stride*(2*d+1)
  let base := 2^bits
  let q := base+2
  let e := 2^(bits*stride)+2
  let a := (rank q e d)[d+k]?.getD zero
  let b := (rank q e d)[d+k+1]?.getD zero
  let aa := (rank 3 3 d)[d+k]?.getD zero
  let bb := (rank 3 3 d)[d+k+1]?.getD zero
  let left := a.2*b.1
  let right := a.1*b.2
  -- Every product digit is below half; the repeated high-bit mask
  -- then makes each subtraction independent, with no carry or borrow.
  let half := base / 2
  let mask := half*((base^count-1)/(base-1))
  aa.2*bb.1 < half && aa.1*bb.2 < half &&
    right % base < left % base &&
    Nat.land (left+mask-right) mask == mask

def cases : List (Nat × Nat) := (List.range 15).flatMap fun i =>
  let d := i+1
  if d<2 then [] else (List.range (min d 3)).filterMap fun k =>
    if d-k≤13 then some (d,k) else none


theorem finite_all : (cases.all fun (d,k) => finiteCheck d k) = true := by decide +kernel
#print axioms finite_all

theorem finite_case_count : cases.length = 38 := by decide +kernel

theorem finite_scope (d k : Nat) (hd : 2 ≤ d) (hk : k < d) (hk2 : k ≤ 2) (ht : d-k ≤ 13) : finiteCheck d k = true := by
  have hmem : (d,k) ∈ cases := by
    unfold cases
    apply List.mem_flatMap.mpr
    refine ⟨d-1, List.mem_range.mpr (by omega), ?_⟩
    have h : d-1+1=d := by omega
    rw [h, if_neg (by omega : ¬d<2)]
    apply List.mem_filterMap.mpr
    refine ⟨k, List.mem_range.mpr (Nat.lt_min.mpr ⟨hk,by omega⟩), ?_⟩
    simp [ht]
  exact List.all_eq_true.mp finite_all (d,k) hmem

#print axioms finite_case_count
#print axioms finite_scope

-- Exact rational interval checks for the unbounded part.
def rhoTable : List (Int × Int) :=
  [(0,0),(500,2000),(500,1334),(749,1334),(803,1144),
   (903,1110),(933,1051),(967,1035),(978,1017),(989,1012),
   (993,1006),(996,1004),(997,1003)]
def logTable : List (Int × Int) :=
  [(0,0),(-1000,-1000),(-667,667),(-811,382),(-486,464),
   (-410,260),(-233,216),(-167,120),(-93,85),(-61,47),
   (-34,31),(-22,18),(-12,12),(-8,7),(-5,5)]
def ratPair (p : Int × Int) : Rat × Rat := ((p.1 : Rat)/1000,(p.2 : Rat)/1000)
def rhoBounds (j : Nat) : Rat × Rat := ratPair (rhoTable[min j 12]?.getD (0,0))
def logBounds (j : Nat) : Rat × Rat := ratPair (logTable[min j 14]?.getD (0,0))
def rhoStep (j : Nat) (p : Rat × Rat) : Rat × Rat :=
  ((1-(1/2 : Rat)^j)/max 1 ((1+p.2)/2), 1/min 1 ((1+p.1)/2))
def within (x p : Rat × Rat) : Bool := p.1≤x.1 && x.1≤x.2 && x.2≤p.2

def rhoRows : Bool :=
  (List.range 12).all (fun i => within (rhoStep (i+1) (rhoBounds i)) (rhoBounds (i+1)))
def rhoInvariant (j : Nat) : Bool := within (rhoStep (j+1) (rhoBounds j)) (rhoBounds j)
def cBound (j : Nat) : Rat := let u := (rhoBounds j).2; u/(1+u)
def mBound (j : Nat) : Rat := (j : Rat)/((2 : Rat)^j-1)
def logStep (j : Nat) (p : Rat × Rat) : Rat × Rat :=
  (-mBound j-cBound (j-1)*max 0 p.2, cBound (j-1)*max 0 (-p.1))
def logRows : Bool :=
  (List.range 13).all (fun i => within (logStep (i+2) (logBounds (i+1))) (logBounds (i+2)))
def logInvariant (j : Nat) : Bool :=
  let p:=logBounds j
  let b:=max (-p.1) p.2
  mBound (j+1)+cBound j*b≤b

theorem rho_intervals : rhoRows = true := by decide +kernel
theorem rho_invariants : rhoInvariant 10 = true ∧ rhoInvariant 12 = true := by decide +kernel
theorem log_intervals : logRows = true := by decide +kernel
theorem log_invariants : logInvariant 10 = true ∧ logInvariant 12 = true ∧ logInvariant 14 = true := by decide +kernel

def u10 : Rat := 1006/1000
def l12 : Rat := 997/1000
def u12 : Rat := 1003/1000
def b10 : Rat := 34/1000
def b12 : Rat := 12/1000
def b14 : Rat := 5/1000
def centralA : Rat :=
  (2+2*b12)*u12^2 + u10^4*(2/9+(1/9)*(2+4/3+4*b10)) +
  (4/3 : Rat)^3*(18/441)/(1-(4/3)*(14/9)/225)
def tail1 : Rat := u10^4/21 + (4/3 : Rat)^3/(21*105)/(1-(4/3)/225)
def centralMargin (qlo qhi : Rat) : Rat :=
  let w := (1/4)/(1-qhi)^2
  let c := qlo/(1+qlo)
  99/100-(14/5)*w/(1+(99/100)*w)+(19/10)*w*c/(1+(11/10)*w*c)

theorem central_constants :
  centralA < 14/5 ∧ 99/100 < l12^2 ∧
  u12^2+tail1 < 11/10 ∧ 19/10 < (2-2*b12)*l12^2 ∧ b14 < 1/100 := by decide +kernel
theorem central_decreasing : (19/10 : Rat)/3 < (14/5)/(1+99/100)^2 := by decide +kernel
theorem central_four_intervals :
  0 < centralMargin 0 (1/4) ∧ 0 < centralMargin (1/4) (3/8) ∧
  0 < centralMargin (3/8) (9/20) ∧ 0 < centralMargin (9/20) (1/2) := by decide +kernel

def outerTail : Rat := (4/3 : Rat)^3*21/(3*21*105)/(1-(4/3)*(32/21)/225)
def innerBudget : Rat := (3+2*b12)*(u12^2/3)/(1+u12^2/3)+u10^4/63*(8+4*b10)+outerTail
def largeKBudget : Rat := (1+4/3)*(4/45)/(1+4/45)+(4/3 : Rat)^2*12/(15*93)+outerTail

theorem inner_budget : innerBudget < 19/20 := by decide +kernel
theorem large_k_budget : largeKBudget < 1/3 := by decide +kernel

-- A generic nonnegative polynomial evaluation lemma over exact rationals.
-- The carry-free encoding and its coefficient interpretation are proved in
-- the manuscript; this checks the sign semantics of a constant-plus-tail
-- polynomial without any assumption about the number of terms.
abbrev Monom := Nat × Nat × Nat
def evalTail (u v : Rat) : List Monom → Rat
  | [] => 0
  | (i,j,c)::xs => (c : Rat)*u^i*v^j + evalTail u v xs

theorem evalTail_nonneg (u v : Rat) (hu : 0≤u) (hv : 0≤v) (p : List Monom) :
    0≤evalTail u v p := by
  induction p with
  | nil => simp [evalTail]
  | cons m xs ih =>
    rcases m with ⟨i,j,c⟩
    simp only [evalTail]
    exact Rat.add_nonneg (Rat.mul_nonneg (Rat.mul_nonneg Rat.natCast_nonneg (Rat.pow_nonneg hu)) (Rat.pow_nonneg hv)) ih

theorem positive_constant_polynomial (u v c : Rat) (hu : 0≤u) (hv : 0≤v) (hc : 0<c) (p : List Monom) :
    0<c+evalTail u v p := by
  have h : c ≤ c+evalTail u v p := by
    have := (Rat.add_le_add_left (c:=c)).2 (evalTail_nonneg u v hu hv p)
    rwa [Rat.add_zero] at this
  exact Std.lt_of_lt_of_le hc h

#print axioms rho_intervals
#print axioms rho_invariants
#print axioms log_intervals
#print axioms log_invariants
#print axioms central_constants
#print axioms central_decreasing
#print axioms central_four_intervals
#print axioms inner_budget
#print axioms large_k_budget
#print axioms evalTail_nonneg
#print axioms positive_constant_polynomial
end QMLR46
