import Lean

namespace RadicalSquareZero4

abbrev Row := Int × Int × Int

/-- After isolating a_n from the conjugated recurrence at n+6,
    row (h,a,c) represents q^(a*n+c) a_(n+h), up to a polynomial in q
    with nonnegative exponents. The list includes the left-hand term. -/
def rows : List Row := [
 (6,-3,-8), (6,-2,-2), (5,-2,-3), (4,-2,-3), (4,-1,1),
 (3,-1,1), (2,-1,-1), (2,0,1), (1,0,0), (0,1,0),
 (-1,1,0), (-2,2,-3), (-3,2,-4), (-4,3,-8), (-5,3,-8),
 (-6,4,-12), (-7,4,-16), (-8,5,-23), (-10,6,-33),
 (-12,7,-45), (-14,8,-59)]

/-- Seven times the exponent gain for the sharp barrier 2n(n-1)/7. -/
def gain7 (n : Int) (r : Row) : Int :=
  (7*r.2.1+4*r.1)*n+7*r.2.2+2*r.1*r.1-2*r.1

/-- Four times the exponent gain for the coarse barrier n²/4. -/
def gain4 (n : Int) (r : Row) : Int :=
  (4*r.2.1+2*r.1)*n+4*r.2.2+r.1*r.1

theorem gain7_identity (n h a c : Int) :
  gain7 n (h,a,c) = 7*(a*n+c)+2*(n+h)*(n+h-1)-2*n*(n-1) := by
  unfold gain7; grind

theorem gain4_identity (n h a c : Int) :
  gain4 n (h,a,c) = 4*(a*n+c)+(n+h)*(n+h)-n*n := by
  unfold gain4; grind

/-- All valid recurrence terms have a positive sharp gain, except
    the one backward shift by seven with unit leading coefficient. -/
theorem row_gain (n : Int) (r : Row) (hr : r ∈ rows)
    (hn : 4 ≤ n) (hj : 0 ≤ n+r.1) :
    0 ≤ gain7 n r ∧ (gain7 n r = 0 → r = (-7,4,-16)) ∧
    (0 < r.1 → 0 ≤ gain4 n r) := by
  simp [rows] at hr
  rcases hr with h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h|h <;>
    subst r <;> simp [gain7, gain4] at * <;> omega

/-- A direct kernel-check of the finite conjugation coefficient table. -/
abbrev Term := Int × Int × Int × Int

def original : List Term := [
 (0,1,0,1), (1,1,-1,1), (2,1,-1,-1), (2,2,-3,-1), (2,2,-2,-1),
 (3,2,-3,1), (4,2,-5,1), (4,3,-7,1), (5,3,-9,-1), (5,3,-8,-1), (6,3,-10,1)]

/-- Expand ∏_{i=-d}^{-1}(1-q^i L) as signed monomials (power L, exponent q, coefficient). -/
def expandFactors : Nat → List Term
  | 0 => [(0,0,0,1)]
  | d+1 => let ts := expandFactors d
           ts ++ ts.map (fun (j,e,z,s) => (j+1,e-(Int.ofNat (d+1)),z,-s))

def expandTerm (t : Term) : List Term :=
  let (k,a,c,s) := t
  (expandFactors (4*a-2*k).toNat).map fun (j,e,_,u) =>
    (k+4*j,a+2*j,c-2*j*k-4*j*j-j+e,s*u)

def raw : List Term := original.flatMap expandTerm

def table : List Term := [
 (0,1,0,1),(1,1,-1,1),(2,1,-1,-1),(2,2,-3,-1),(2,2,-2,-1),
 (3,2,-3,1),(4,2,-5,1),(4,3,-9,-1),(4,3,-8,-1),(4,3,-6,-1),
 (5,3,-10,-1),(5,3,-9,-2),(5,3,-8,-1),(6,3,-10,1),
 (6,4,-16,1),(6,4,-15,2),(6,4,-14,2),(6,4,-13,2),(6,4,-12,1),
 (7,4,-16,-1),(7,4,-15,-1),(8,5,-25,1),(8,5,-23,1),
 (9,5,-26,2),(9,5,-25,2),(9,5,-24,1),
 (10,6,-36,-1),(10,6,-35,-2),(10,6,-34,-3),(10,6,-33,-3),(10,6,-32,-2),(10,6,-31,-1),
 (11,6,-36,1),(12,7,-46,1),(12,7,-44,1),(13,7,-50,-1),(13,7,-49,-1),
 (14,8,-63,1),(14,8,-62,2),(14,8,-61,2),(14,8,-60,2),(14,8,-59,1),
 (16,9,-79,-1),(16,9,-77,-1),(16,9,-76,-1),(18,10,-97,-1),(18,10,-96,-1),(20,11,-117,1)]

def coefficient (ts : List Term) (t : Term) : Int :=
  ((ts.filter fun u => u.1 == t.1 && u.2.1 == t.2.1 && u.2.2.1 == t.2.2.1).map
    (fun u => u.2.2.2)).sum

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem conjugation_table :
    (raw ++ table).all (fun t => coefficient raw t == coefficient table t) = true := by decide

/-- Every non-isolated monomial maps to one listed conservative row. -/
def belongs (t : Term) : Bool :=
  let (k,a,c,_) := t
  if (k,a,c) == (6,3,-10) then true else
    rows.any fun (h,b,z) => (h == 6-k) && (b == a-3) && decide (z ≤ 6*(a-3)+c+10)

theorem row_coverage : table.all belongs = true := by decide

/-- Algebraic exponent identity for conjugation: L R = q^(2k-4a) R L. -/
theorem commute_exponent (n k a c : Int) :
  (2*n-5)+a*(n-4)+c = a*n+c+2*(n-k)-5+(2*k-4*a) := by grind

/-- A purely discrete finite-descent lemma. C is a coercive witness (its
    sublevel sets are bounded). A bad step does not increase C or D,
    and strictly decreases D or, on a tie, the natural index. -/
theorem no_bad (D C : Nat → Int)
    (hco : ∀ M : Int, ∃ N : Nat, ∀ n : Nat, N ≤ n → M < C n)
    (hstep : ∀ n : Nat, D n < 0 → ∃ j : Nat,
      D j ≤ D n ∧ C j ≤ C n ∧ (D j < D n ∨ j < n)) :
    ∀ n : Nat, 0 ≤ D n := by
  intro n
  by_cases hn : 0 ≤ D n
  · exact hn
  have hn' : D n < 0 := by omega
  obtain ⟨N,hN⟩ := hco (C n)
  have bound : ∀ k : Nat, C k ≤ C n → k < N := by
    intro k hk
    by_cases hh : k < N
    · exact hh
    have := hN k (by omega)
    omega
  have lower : ∀ M : Nat, ∃ B : Int, ∀ k : Nat, k < M → B ≤ D k := by
    intro M
    induction M with
    | zero => exact ⟨0,fun k h => by omega⟩
    | succ M ih =>
      obtain ⟨B,hB⟩ := ih
      refine ⟨min B (D M),?_⟩
      intro k hk
      by_cases he : k = M
      · subst k; exact Int.min_le_right B (D M)
      · exact Int.le_trans (Int.min_le_left B (D M)) (hB k (by omega))
  obtain ⟨B,hB⟩ := lower N
  have impossible : ∀ t : Nat, ∀ k : Nat, C k ≤ C n → D k < 0 →
      (D k-B).toNat = t → False := by
    intro t
    induction t using Nat.strongRecOn with
    | ind t iht =>
      intro k
      induction k using Nat.strongRecOn with
      | ind k ihk =>
        intro hk hd ht
        obtain ⟨j,hjd,hjc,hstrict⟩ := hstep k hd
        have hjc' : C j ≤ C n := by omega
        have hjB := hB j (bound j hjc')
        have hkB := hB k (bound k hk)
        have hjneg : D j < 0 := by omega
        have he1 := Int.toNat_sub_of_le hjB
        have he2 := Int.toNat_sub_of_le hkB
        by_cases hlt : D j < D k
        · have hjt : (D j-B).toNat < t := by omega
          exact iht _ hjt j hjc' hjneg rfl
        · have hjk : j < k := by omega
          have hjt : (D j-B).toNat = t := by omega
          exact ihk j hjk hjc' hjneg hjt
  exact False.elim (impossible _ n (Int.le_refl _) hn' rfl)

/-- The gap between sharp and coarse barriers, scaled by 28. -/
theorem barrier_gap_monotone (n j : Int) (hn : 4 ≤ n) (hj : n ≤ j) :
    0 ≤ (j*j-8*j)-(n*n-8*n) := by
  have h := Int.mul_nonneg (show 0 ≤ j-n by omega) (show 0 ≤ j+n-8 by omega)
  have he : (j*j-8*j)-(n*n-8*n) = (j-n)*(j+n-8) := by grind
  omega

/-- The arithmetic and finite-descent part of the sharp valuation theorem.
    V is the p-valuation of the normalized count, and v=v_p(q).
    `ultra` is the minimum-term consequence of the exact rational recurrence.
    The algebraic counting and q-series derivation are in the manuscript. -/
theorem sharp_barrier (V : Nat → Int) (v : Int) (hv : 0 < v)
    (base : ∀ n : Nat, n < 4 → 2*v*(n:Int)*((n:Int)-1) ≤ 7*V n)
    (co : ∀ M : Int, ∃ N : Nat, ∀ n : Nat, N ≤ n → M < 4*V n-v*(n:Int)*(n:Int))
    (ultra : ∀ n : Nat, 4 ≤ n → ∃ r : Row, ∃ j : Nat, r ∈ rows ∧
      (j:Int) = (n:Int)+r.1 ∧ V j + v*(r.2.1*(n:Int)+r.2.2) ≤ V n) :
    ∀ n : Nat, 2*v*(n:Int)*((n:Int)-1) ≤ 7*V n := by
  let D (n : Nat) : Int := 7*V n-2*v*(n:Int)*((n:Int)-1)
  let C (n : Nat) : Int := 4*V n-v*(n:Int)*(n:Int)
  have hco : ∀ M : Int, ∃ N : Nat, ∀ n : Nat, N ≤ n → M < C n := co
  have step : ∀ n : Nat, D n < 0 → ∃ j : Nat,
      D j ≤ D n ∧ C j ≤ C n ∧ (D j < D n ∨ j < n) := by
    intro n hn
    have hn4 : 4 ≤ n := by
      by_cases h : n < 4
      · have hb := base n h
        dsimp [D] at hn
        omega
      · omega
    obtain ⟨r,j,hr,hj,hu⟩ := ultra n hn4
    obtain ⟨hgain,hzero,hgain4⟩ := row_gain (n:Int) r hr (by omega) (by omega)
    rcases r with ⟨h,a,c⟩
    simp at hj hu
    have hex := gain7_identity (n:Int) h a c
    have hg := Int.mul_nonneg (Int.le_of_lt hv) hgain
    have hg' := Int.mul_le_mul_of_nonneg_right hu (show 0 ≤ (7:Int) by decide)
    have he : D j-D n + v*gain7 (n:Int) (h,a,c) = 7*(V j-V n+v*(a*(n:Int)+c)) := by
      dsimp [D]
      rw [hex,←hj]
      grind
    have hD : D j ≤ D n := by
      have hp : V j-V n+v*(a*(n:Int)+c) ≤ 0 := by omega
      omega
    have hjbad : D j < 0 := by omega
    have hj4 : 4 ≤ j := by
      by_cases h : j < 4
      · have hb := base j h
        dsimp [D] at hjbad
        omega
      · omega
    have hC : C j ≤ C n := by
      by_cases hf : n < j
      · have hg4 := hgain4 (by omega)
        have hg4' := Int.mul_nonneg (Int.le_of_lt hv) hg4
        have hex4 := gain4_identity (n:Int) h a c
        have he4 : C j-C n + v*gain4 (n:Int) (h,a,c) = 4*(V j-V n+v*(a*(n:Int)+c)) := by
          dsimp [C]
          rw [hex4,←hj]
          grind
        omega
      · have hgap := barrier_gap_monotone (j:Int) (n:Int) (by omega) (by omega)
        have hgap' := Int.mul_nonneg (Int.le_of_lt hv) hgap
        have he' : 7*(C n-C j)-4*(D n-D j) = v*((n:Int)*(n:Int)-8*(n:Int)-((j:Int)*(j:Int)-8*(j:Int))) := by
          dsimp [C,D]
          grind
        omega
    refine ⟨j,hD,hC,?_⟩
    by_cases hz : gain7 (n:Int) (h,a,c) = 0
    · have hrow := hzero hz
      have hh : h = -7 := congrArg Prod.fst hrow
      right; omega
    · have hp := Int.mul_pos hv (show 0 < gain7 (n:Int) (h,a,c) by omega)
      left; omega
  intro n
  have h := no_bad D C hco step n
  dsimp [D] at h
  omega

/-- The claimed exponent of the two-loop radical-square-zero count. -/
def e (n : Int) : Int := n*n/4-n/4

def correction (n : Int) : Int := if n%4 < 2 then 0 else 2

theorem e_identity (n : Int) : 4*e n = n*n-n+correction n := by
  have hn : n = 4*(n/4)+n%4 := by omega
  have hs : n*n = 4*(4*(n/4)*(n/4)+2*(n/4)*(n%4))+(n%4)*(n%4) := by
    -- Substitute the decomposition only into the left-hand side.
    calc
      n*n = (4*(n/4)+n%4)*(4*(n/4)+n%4) := congrArg (fun z : Int => z*z) hn
      _ = _ := by grind
  have hdiv : n*n/4 = 4*(n/4)*(n/4)+2*(n/4)*(n%4)+((n%4)*(n%4))/4 := by
    rw [hs, Int.add_ediv_of_dvd_left (show 4 ∣ 4*(4*(n/4)*(n/4)+2*(n/4)*(n%4)) from ⟨_,rfl⟩)]
    rw [Int.mul_ediv_cancel_left _ (by decide : (4:Int) ≠ 0)]
  have hr : n%4 = 0 ∨ n%4 = 1 ∨ n%4 = 2 ∨ n%4 = 3 := by omega
  rcases hr with h|h|h|h <;> simp [e,correction,hs,h] <;> omega

/-- Exact, signed recurrence rows for B after moving q^n b_n to the left. -/
def bRows : List Term := original.tail

theorem b_gain (n : Int) (t : Term) (ht : t ∈ bRows) (hn : 1 ≤ n) (hk : t.1 ≤ n) :
  let (k,a,c,_s) := t
  let gain := a*n+c+e (n-k)-e n
  0 ≤ gain ∧ (gain=0 ↔
    (n=1 ∧ k=1) ∨ (n=2 ∧ (k=1 ∨ (k=2 ∧ (a=1 ∨ c= -3)))) ∨ (n=3 ∧ k=2 ∧ a=1) ∨
    (4 ≤ n ∧ k=4 ∧ a=2) ∨
    (6 ≤ n ∧ 2 ≤ n%4 ∧ ((k=2 ∧ a=1) ∨ k=6))) := by
  have he := e_identity n
  have he' := e_identity (n-t.1)
  have hpoly (k : Int) : (n-k)*(n-k) = n*n-2*k*n+k*k := by grind
  rw [hpoly] at he'
  simp [bRows,original] at ht
  rcases ht with h|h|h|h|h|h|h|h|h|h <;>
    subst t <;> simp [correction] at * <;>
    (split at he <;> split at he' <;> omega)

#print axioms row_gain
#print axioms conjugation_table
#print axioms row_coverage
#print axioms no_bad
#print axioms barrier_gap_monotone
#print axioms sharp_barrier
#print axioms e_identity
#print axioms b_gain
end RadicalSquareZero4
