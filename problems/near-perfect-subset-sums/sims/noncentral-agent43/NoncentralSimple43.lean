import Std
namespace NoncentralSimple43
set_option maxRecDepth 1000000
set_option maxHeartbeats 0

/-- Falling factorial. -/
def falling (n : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => falling n k * (n-k)

def binom (n k : Nat) : Nat := falling n k / falling k k

-- Every prime divisor of q<=70 is in this list. The arithmetic domain
-- and this exhaustive prime list are checked below.
def primes : List Nat := [2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67]

def valuation (p m r b : Nat) : Nat → Nat
  | 0 => 0
  | fuel+1 =>
    if m<p then 0 else
    let m' := m/p
    let r' := r/p
    let b' := b/p
    (m'-r'-b') + valuation p m' r' b' fuel

def vBin (m r p : Nat) : Nat := valuation p m r (m-r) 13

def supported (m r : Nat) : List (Nat × Nat) :=
  (primes.filter (fun p => (m/(r+1))%p==0)).map (fun p => (p,vBin m r p))

def torsion (m r : Nat) : Nat :=
  ((supported m r).map (fun pv => pv.1^pv.2)).foldl (·*·) 1

/-- Only the first five factorial factors are needed: every omitted
    factor (m-i+1)/i is >=1 in the mathematical domain. -/
def firstMatching (m r : Nat) : Prop :=
  let t := m%(r+1)
  let k := min 5 (r-t)
  (t+1)*falling (m-t) k ≤ (r+1)*torsion m r*falling (t+k) k

def hasTorsion (m r : Nat) : Prop := (supported m r).any (fun pv => pv.2>0) = true

def edgeCap (m r : Nat) : Nat :=
  if (supported m r).any (fun pv => pv.1!=3 && pv.2>0) then 2 else 3

/-- Cross-multiplied balanced-colour deficit inequality, using the
    monotone terms alpha_1 and alpha_2 only. The inequality is written
    without integer subtraction or division by rational numbers. -/
def deficitWith (m r e : Nat) : Prop :=
  let t := m%(r+1)
  let s := m/2
  let D := r/2+1
  let M := m*(m-1)
  let A1 := (D-1)*r*(m-r)
  let B1 := s*(m-s)
  let A2 := (D-2)*r*(r-1)*(m-r)*(m-r-1)
  let B2 := s*(s-1)*(m-s)*(m-s-1)
  (D*M*B2 + e*B1*A2)*(r+1) ≤
    (e*A1*B2 + M*A2)*(r+1) + (r-t)*(r+1+2*t)*M*B2

def deficit (m r : Nat) : Prop := deficitWith m r (edgeCap m r)

def omegaTable : List Nat := [0,0,1,1,1,1,2,1,1,1,2,1,2,1,2,2,1,1,2,1,2,2,2,1,2,1,2,1,2,1,3,1,1,2,2,2,2,1,2,2,2,1,3,1,2,2,2,1,2,1,2,2,2,1,2,2,2,2,2,1,3,1,2,2,1,2,3,1,2,2,3]
def omegaQ (q : Nat) : Nat := omegaTable.getD q 0

/-- Coarse prefix matching: T_q <= m^omega(q) by Legendre. This
    rejects most points without evaluating any valuations. -/
def coarseMatching (m r : Nat) : Prop :=
  let t := m%(r+1)
  let k := min 8 (r-t)
  (t+1)*falling (m-t) k ≤ (r+1)*m^(omegaQ (m/(r+1)))*falling (t+k) k

/-- It is enough to use just the (r+2)-layer. K is the ceiling of
    C(m,r+2)/C(m,r). -/
def packing (m r : Nat) : Prop :=
  let w := r+2
  let den := (r+1)*w
  let K := ((m-r)*(m-r-1)+den-1)/den
  let b := K*w/m
  let u := K*w%m
  (3*(r+1) ≤ m ∨ K ≤ 2) ∧
  K*w*w ≤ m*(r+1+K) ∧
  m*b*(b-1)+2*b*u ≤ K*(K-1)

def Necessary (m r : Nat) : Prop := packing m r ∧ deficitWith m r 3 ∧ coarseMatching m r ∧ hasTorsion m r ∧ firstMatching m r ∧ deficit m r

instance (m r : Nat) : Decidable (hasTorsion m r) := by unfold hasTorsion; infer_instance
instance (m r : Nat) : Decidable (firstMatching m r) := by unfold firstMatching; infer_instance
instance (m r e : Nat) : Decidable (deficitWith m r e) := by unfold deficitWith; infer_instance
instance (m r : Nat) : Decidable (deficit m r) := by unfold deficit; infer_instance
instance (m r : Nat) : Decidable (coarseMatching m r) := by unfold coarseMatching; infer_instance
instance (m r : Nat) : Decidable (packing m r) := by unfold packing; infer_instance
instance (m r : Nat) : Decidable (Necessary m r) := by unfold Necessary; infer_instance

/-- At each row, test the nonsaturated range. A true entry asserts either
    the hypotheses fail or the point is the unique surviving pair. -/
def entry (m r : Nat) : Bool :=
  if m < 2*r+2 then true else
  if m%(r+1)=r then true else
  if Necessary m r then m==245 && r==7 else true

def row (r : Nat) : Bool := (List.range (71*r)).all (fun m => entry m r)

theorem row_sound (r m : Nat) (hrow : row r = true)
    (hlo : 2*r+2 ≤ m) (hhi : m < 71*r) (ht : m%(r+1) ≠ r)
    (h : Necessary m r) : m=245 ∧ r=7 := by
  have hh := List.all_eq_true.mp hrow m (List.mem_range.mpr hhi)
  simpa [entry,Nat.not_lt.mpr hlo,ht,h] using hh

-- A factorial-scaled Krawtchouk polynomial at m=245. This arithmetic
-- uses the actual parity count B rather than an unrestricted real x.
def signedP (x : Int) : Nat → Int
  | 0 => 1
  | 1 => x
  | k+2 => x*signedP x (k+1) - (Int.ofNat (k+1))*(245-Int.ofNat k)*signedP x k

theorem evenOrderResidual : binom 245 7 % 2 = 0 := by decide

def residualSigns : Bool := (List.range 246).all (fun b => signedP (245-2*(Int.ofNat b)) 7 != 0)

theorem residualSigns_true : residualSigns = true := by decide

theorem residual_sign_obstruction (b : Nat) (hb : b≤245) :
    signedP (245-2*(Int.ofNat b)) 7 ≠ 0 := by
  have h := List.all_eq_true.mp residualSigns_true b (List.mem_range.mpr (by omega))
  simpa using h

-- Mathematical primes in the small quotient range, with every divisor
-- from 2 through p-1 tested. A prime in the usual number-theoretic sense
-- satisfies this predicate, and the complete finite implication is checked.
def primeTest (p : Nat) : Bool :=
  (2 ≤ p) && (List.range p).all (fun d => d<2 || p%d != 0)

def primeListComplete : Bool := (List.range 71).all (fun p => primeTest p == primes.contains p)

theorem primeListComplete_true : primeListComplete = true := by decide

theorem prime_list_exact (p : Nat) (hp : p ≤ 70) : primeTest p = primes.contains p := by
  have h := List.all_eq_true.mp primeListComplete_true p (List.mem_range.mpr (by omega))
  simpa using h

def omegaTableCorrect : Bool := (List.range 70).all (fun n =>
  omegaQ (n+1) == (primes.filter (fun p => (n+1)%p==0)).length)
theorem omegaTableCorrect_true : omegaTableCorrect = true := by decide

theorem omega_table_exact (q : Nat) (hq : 0<q) (hq' : q≤70) :
    omegaQ q = (primes.filter (fun p => q%p==0)).length := by
  have h := List.all_eq_true.mp omegaTableCorrect_true (q-1) (List.mem_range.mpr (by omega))
  have he : q-1+1=q := by omega
  simpa [he] using h

theorem quotient_bound (m r : Nat) (hm : m < 71*r) : m/(r+1) ≤ 70 := by
  have h : m/(r+1) < 71 := (Nat.div_lt_iff_lt_mul (by omega)).2 (by omega)
  omega

theorem valuation_fuel_bound (m r : Nat) (hm : m < 71*r) (hr : r≤67) : m < 2^13 := by omega

#print axioms prime_list_exact
#print axioms omega_table_exact
#print axioms quotient_bound
#print axioms valuation_fuel_bound
#print axioms row_sound
#print axioms residual_sign_obstruction

end NoncentralSimple43
