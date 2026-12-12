import Std

set_option autoImplicit false
set_option maxRecDepth 8192
set_option maxHeartbeats 4000000

namespace PairRank113

/-- The integer threshold in the literal BGGH inequality. -/
def F (m : Nat) : Nat := 1 + (m+1)^2/4

def pairs : List Nat → Nat
  | [] => 0
  | n :: ns => n/2 + pairs ns

def mass : List Nat → Nat
  | [] => 0
  | n :: ns => n + mass ns

/-- Partitioning a finite set into fibers loses at most one unmatched point per fiber. -/
theorem pair_count (ns : List Nat) : mass ns ≤ 2*pairs ns + ns.length := by
  induction ns with
  | nil => simp [mass, pairs]
  | cons n ns ih =>
    simp [mass, pairs, Nat.mul_add] at *
    omega

theorem enough_pairs (ns : List Nat) (Q d : Nat)
    (hq : ns.length ≤ Q) (hd : 2*d + Q ≤ mass ns) : d ≤ pairs ns := by
  have h := pair_count ns
  omega

/-- Balanced orientation of k copies of an unoriented difference. -/
theorem signed_cap (k M T r e : Nat)
    (h : (k+1)*M < T*r) (hre : r ≤ e) :
    2*((k+1)/2)*M < T*e := by
  have hk : 2*((k+1)/2) ≤ k+1 := by omega
  exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right M hk)
    (Nat.lt_of_lt_of_le h (Nat.mul_le_mul_left T hre))

/-- Aperiodicity gives the exclusion threshold F(m) even when F(m)>M. -/
def target (M m : Nat) : Nat := min M (F m)

/-- Conservative exact finite-row lower bounds for the only exceptional balanced
    kernels, p=11 or p=13 and |G|=p^4. All division is natural-number division. -/
def ceilDiv (a b : Nat) : Nat := (a+b-1)/b

def pairBudget (X m : Nat) : Nat := min (m/5) ((m-X)/2)
def multiplicity (p m : Nat) : Nat := target (p^4) m * p / (2*p^4)
def residual (p m : Nat) : Nat := m - 2*pairBudget (p^2) m - (2*p-1)
def supportBound (d L : Nat) : Nat := ceilDiv (4*L+d*d+2*L*d) (4*L)
def projectionBound (X c : Nat) : Nat := min X (ceilDiv (4*X+3*c*c+2*X*c) (4*X))

def validRow (p m : Nat) : Bool :=
  if 2*F m ≤ p^4+1 then true else
    decide (0 < multiplicity p m ∧ 0 < residual p m ∧
      target (p^4) m ≤
        supportBound (pairBudget (p^2) m) (multiplicity p m) *
        projectionBound (p^2) (residual p m))

theorem rows11 : (List.range (2*11^2)).all (validRow 11) = true := by decide

theorem rows13 : (List.range (2*13^2)).all (validRow 13) = true := by decide

theorem row11 (m : Nat) (hm : m < 2*11^2) : validRow 11 m = true :=
  List.all_eq_true.mp rows11 m (List.mem_range.mpr hm)

theorem row13 (m : Nat) (hm : m < 2*13^2) : validRow 13 m = true :=
  List.all_eq_true.mp rows13 m (List.mem_range.mpr hm)

/-- The arithmetic threshold really is the original source inequality. -/
theorem literal_threshold (m n : Nat) : F m ≤ n ↔ m*(m+2)+4 ≤ 4*n := by
  have hsq : (m+1)^2 = m*(m+2)+1 := by grind
  have hr : (m*(m+2))%4 = 0 ∨ (m*(m+2))%4 = 3 := by
    have hc : m%4=0 ∨ m%4=1 ∨ m%4=2 ∨ m%4=3 := by omega
    rw [Nat.mul_mod, Nat.add_mod]
    rcases hc with h|h|h|h <;> simp [h]
  rw [F, hsq]
  omega

/-- Finite cyclic subset sums, preserving the empty sum. -/
def cyclicSums (M : Nat) : List Nat → List Nat
  | [] => [0]
  | x :: xs => let z := cyclicSums M xs; z ++ z.map (fun y => (x+y)%M)

def ex25 : List Nat := cyclicSums 25 [1,6,11,16]
def stated25 : List Nat := [0,1,2,3,6,7,8,9,11,12,16,17,18,22,23]

def setEqOn (M : Nat) (a b : List Nat) : Bool :=
  (List.range M).all (fun x => a.contains x == b.contains x)

theorem ex25_support : setEqOn 25 ex25 stated25 = true := by decide

theorem ex25_periods : (List.range 25).all (fun t =>
    setEqOn 25 ex25 (ex25.map (fun x => (x+t)%25)) == (t == 0)) = true := by decide

theorem ex25_projection : setEqOn 5 (ex25.map (fun x => x%5)) (List.range 5) = true := by decide

/-- Exact rational scalar comparisons used in the analytic bounds. They are
    cross-multiplied to retain an elementary kernel certificate. -/
theorem constants :
    (7*121+5)^2 < 2*(5*121)^2-50 ∧
    7*11 > 5*4+5*11 ∧
    (7*11*363 - 5*2*363 - 5*20*11)*25 > 29*(5*11*363) ∧
    3*29^2 > 4*25^2 ∧
    29*11 > 25*12 ∧
    3*47^2+47*100 > 100^2 ∧
    3*588^2 > 1000^2 ∧
    3*578^2 > 1000^2 ∧
    3*56^2+14*100 > 100^2 ∧
    3*532^2+3*532*100 > 1000^2+8000 ∧
    6*532^2 > 1000^2 ∧
    26*99^2 > 500^2 ∧
    11*2137^2 > 10000^2/2 ∧
    11*17^2*20+3*17*80 > 80^2*10 ∧
    11*197^2+197*500 > 1000^2/2 ∧
    136719*100 > 27*501760 := by decide

end PairRank113

#print axioms PairRank113.pair_count
#print axioms PairRank113.enough_pairs
#print axioms PairRank113.signed_cap
#print axioms PairRank113.rows11
#print axioms PairRank113.rows13
#print axioms PairRank113.constants
#print axioms PairRank113.row11
#print axioms PairRank113.row13
#print axioms PairRank113.literal_threshold
#print axioms PairRank113.ex25_support
#print axioms PairRank113.ex25_periods
#print axioms PairRank113.ex25_projection
