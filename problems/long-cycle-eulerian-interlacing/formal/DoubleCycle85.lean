import Std

/-! Scoped kernel certificates for bounded cycle multiplicities at most two.
The real-analytic Eulerian interlacing theorem itself is proved in the manuscript,
not asserted as a Lean theorem here. These declarations check the combinatorial
model, the exact exceptional polynomial, coefficient-envelope propagation, and
the new cancellation-refined exterior inequality over rational numbers. -/
namespace DoubleCycle85
set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- The smaller adjacent mass improves from sqrt(p) to O(p) at an alternating zero.
theorem smallerNeighbor (c d p D : Rat)
    (hc : 0 ≤ c) (hcd : c ≤ d) (hD : 0 < D)
    (hs : D ≤ c+d) (hp : c*d ≤ p) : c ≤ 2*p/D := by
  have hd : D ≤ 2*d := by grind
  have hm := Rat.mul_le_mul_of_nonneg_left hd hc
  have hcp : c*D ≤ 2*p := by grind
  by_cases h : c ≤ 2*p/D
  · exact h
  · have hh : 2*p/D < c := Rat.not_le.mp h
    have hh2 := Rat.mul_lt_mul_of_pos_right hh hD
    rw [Rat.div_mul_cancel (Rat.ne_of_gt hD)] at hh2
    grind

-- In the analytic argument D=1-r^2, and opp is total mass of parity opposite
-- the mode, normalized by mode mass. The geometric tail gives opp <= (c+d)/D.
theorem alternatingNeighbor (c d p D opp : Rat)
    (hc : 0 ≤ c) (hcd : c ≤ d) (hD : 0 < D)
    (hopp : 1 ≤ opp) (htail : opp ≤ (c+d)/D) (hp : c*d ≤ p) : c ≤ 2*p/D := by
  have h := Rat.mul_le_mul_of_nonneg_right (Rat.le_trans hopp htail) (Rat.le_of_lt hD)
  rw [Rat.div_mul_cancel (Rat.ne_of_gt hD)] at h
  have hs : D ≤ c+d := by grind
  exact smallerNeighbor c d p D hc hcd hD hs hp

-- General orientation step: the mode dominates all adverse mass.
theorem orientedPositive (W l u v a b c : Rat) (hW : 0 < W)
    (hm : u+v < l) (ha : l*W ≤ a) (hb : -u*W ≤ b)
    (hc : -v*W ≤ c) : 0 < a+b+c := by
  have h := Rat.mul_lt_mul_of_pos_right hm hW
  grind

theorem largeModeMargin :
    let r : Rat := 7/100
    let c := (2/25)/(1-r*r)
    let L := (r*(1+r*r)+r*r*(4-2*r*r))/((1-r*r)*(1-r*r))
    c < 1/10 ∧ 4/5 - (14/5)*c - 3*L > 1/25 := by decide +kernel

theorem centralMargin : (12 : Rat)*((9/8)*(38/1000)+1/1000) < 97/100 := by decide +kernel

-- Coefficientwise absolute-value convolution, the invariant underlying the
-- max-DP. For each fixed d, the upper coefficients may come from different
-- types: only pointwise domination, not simultaneous attainability, is used.
theorem absSumBound (is : List Nat) (f : Nat → Int) (g : Nat → Nat)
    (h : ∀ i ∈ is, (f i).natAbs ≤ g i) :
    ((is.map f).sum).natAbs ≤ (is.map g).sum := by
  induction is with
  | nil => simp
  | cons i is ih =>
    have h1 := h i (by simp)
    have ht : ∀ j ∈ is, (f j).natAbs ≤ g j := by
      intro j hj
      exact h j (by simp [hj])
    have h2 := ih ht
    simp only [List.map_cons, List.sum_cons]
    exact Nat.le_trans (Int.natAbs_add_le _ _) (Nat.add_le_add h1 h2)

def conv (f g : Nat → Int) (d : Nat) : Int :=
  ((List.range (d+1)).map fun i => f i * g (d-i)).sum

def nconv (F G : Nat → Nat) (d : Nat) : Nat :=
  ((List.range (d+1)).map fun i => F i * G (d-i)).sum

theorem convEnvelope (f g : Nat → Int) (F G : Nat → Nat)
    (hf : ∀ i, (f i).natAbs ≤ F i) (hg : ∀ i, (g i).natAbs ≤ G i) (d : Nat) :
    (conv f g d).natAbs ≤ nconv F G d := by
  unfold conv nconv
  apply absSumBound
  intro i _
  rw [Int.natAbs_mul]
  exact Nat.mul_le_mul (hf i) (hg (d-i))

-- If the multiplicity at the current length is 0,1,2, selecting the maximum
-- of the three envelopes is sound, including the two-factor convolution.
theorem multiplicityStep (f g h : Nat → Int) (F G H : Nat → Nat)
    (hf : ∀ i, (f i).natAbs ≤ F i) (hg : ∀ i, (g i).natAbs ≤ G i)
    (hh : ∀ i, (h i).natAbs ≤ H i) (d : Nat) (k : Nat) (hk : k ≤ 2) :
    (if k=0 then (f d).natAbs else if k=1 then (conv f g d).natAbs
      else (conv f h d).natAbs) ≤ max (F d) (max (nconv F G d) (nconv F H d)) := by
  by_cases h0 : k=0
  · simp [h0]
    exact Nat.le_trans (hf d) (Nat.le_max_left _ _)
  · by_cases h1 : k=1
    · simp [h1]
      exact Nat.le_trans (convEnvelope f g F G hf hg d) (Nat.le_trans (Nat.le_max_left _ _) (Nat.le_max_right _ _))
    · have h2 : k=2 := by omega
      simp [h2]
      exact Nat.le_trans (convEnvelope f h F H hf hh d) (Nat.le_trans (Nat.le_max_right _ _) (Nat.le_max_right _ _))

-- Efficient literal permutation enumeration: all bounded distinct tuples.
def permsAux (n : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | m+1 => (List.range n).flatMap fun a =>
      ((permsAux n m).filter fun p => !(p.contains a)).map (List.cons a)

theorem memPermsAux {n m : Nat} {p : List Nat} :
    p ∈ permsAux n m ↔ p.length = m ∧ (∀ a ∈ p, a < n) ∧ p.Nodup := by
  induction m generalizing p with
  | zero => cases p <;> simp [permsAux]
  | succ m ih =>
    cases p with
    | nil => simp [permsAux]
    | cons a p => simp [permsAux, ih, List.nodup_cons, and_assoc, and_left_comm, and_comm]

private theorem nodupBlocks (prefixes : List Nat) (tails : Nat → List (List Nat))
    (hp : prefixes.Nodup) (ht : ∀ a, (tails a).Nodup) :
    (prefixes.flatMap fun a => (tails a).map (List.cons a)).Nodup := by
  induction prefixes with
  | nil => simp
  | cons a rest ih =>
    obtain ⟨ha, hr⟩ := List.nodup_cons.mp hp
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨?_, ih hr, ?_⟩
    · exact List.Pairwise.map (List.cons a) (by intro x y h e; exact h (List.cons.inj e).2) (ht a)
    · intro x hx y hy e
      obtain ⟨tx, _, ex⟩ := List.mem_map.mp hx
      obtain ⟨b, hb, hyb⟩ := List.mem_flatMap.mp hy
      obtain ⟨ty, _, ey⟩ := List.mem_map.mp hyb
      have hab : a=b := (List.cons.inj (ex.trans (e.trans ey.symm))).1
      exact ha (hab ▸ hb)

theorem nodupPermsAux (n m : Nat) : (permsAux n m).Nodup := by
  induction m with
  | zero => simp [permsAux]
  | succ m ih =>
    exact nodupBlocks (List.range n) (fun a => (permsAux n m).filter fun p => !(p.contains a))
      List.nodup_range (fun _ => List.Nodup.sublist List.filter_sublist ih)

def permutations (n : Nat) := permsAux n n

theorem memPermutations {n : Nat} {p : List Nat} :
    p ∈ permutations n ↔ p.length=n ∧ (∀ a ∈ p, a<n) ∧ p.Nodup := memPermsAux

theorem nodupPermutations (n : Nat) : (permutations n).Nodup := nodupPermsAux n n

def iter (p : List Nat) (i : Nat) : Nat → Nat
  | 0 => i
  | j+1 => p[(iter p i j)]?.getD p.length

-- A vertex has minimal positive return time j. For a permutation it lies on
-- a j-cycle. Each j-cycle contributes j vertices to periodCount.
def exactPeriod (p : List Nat) (i j : Nat) : Bool :=
  (j>0) && (iter p i j == i) && (List.range (j-1)).all fun k => iter p i (k+1) != i

theorem exactPeriodLiteral (p : List Nat) (i j : Nat) :
    exactPeriod p i j = true ↔ 0<j ∧ iter p i j=i ∧ ∀ k<j-1, iter p i (k+1)≠i := by
  simp [exactPeriod, and_assoc]

def periodCount (n : Nat) (p : List Nat) (j : Nat) : Nat :=
  (List.range n).countP fun i => exactPeriod p i j

def boundedDouble (n : Nat) (p : List Nat) : Bool :=
  (periodCount n p 1 == 0) && (periodCount n p 2 == 0) &&
  (List.range n).all fun j => periodCount n p (j+1) <= 2*(j+1)

theorem boundedDoubleLiteral (n : Nat) (p : List Nat) :
    boundedDouble n p = true ↔ periodCount n p 1=0 ∧ periodCount n p 2=0 ∧
      ∀ j<n, periodCount n p (j+1) ≤ 2*(j+1) := by
  simp [boundedDouble, and_assoc]

def allThree (n : Nat) (p : List Nat) : Bool :=
  (List.range n).all fun i => exactPeriod p i 3

theorem allThreeLiteral (n : Nat) (p : List Nat) :
    allThree n p = true ↔ ∀ i<n, exactPeriod p i 3=true := by simp [allThree]

def descents : List Nat → Nat
  | a::b::t => (if a>b then 1 else 0)+descents (b::t)
  | _ => 0

def row (n : Nat) (f : List Nat → Bool) : List Nat :=
  let ps := (permutations n).filter f
  (List.range n).map fun d => (ps.filter fun p => descents p == d).length

-- The unique forbidden repeated type (3,3) has t*(3+15t+21t^2+t^3).
theorem repeatedThreeRow : row 6 (allThree 6) = [0,3,15,21,1,0] := by decide +kernel

theorem repeatedThreeDiscriminant :
    (21 : Int)^2*15^2 - 4*15^3 - 4*21^3*3 - 27*3^2 + 18*21*15*3 < 0 := by decide +kernel

-- Weak exception and small literal family checks.
theorem smallRows : row 3 (boundedDouble 3)=[0,2,0] ∧
    row 4 (boundedDouble 4)=[0,3,3,0] ∧ row 5 (boundedDouble 5)=[0,6,12,6,0] := by decide +kernel

#print axioms smallerNeighbor
#print axioms alternatingNeighbor
#print axioms orientedPositive
#print axioms largeModeMargin
#print axioms centralMargin
#print axioms absSumBound
#print axioms convEnvelope
#print axioms multiplicityStep
#print axioms memPermutations
#print axioms nodupPermutations
#print axioms exactPeriodLiteral
#print axioms boundedDoubleLiteral
#print axioms allThreeLiteral
#print axioms repeatedThreeRow
#print axioms repeatedThreeDiscriminant
#print axioms smallRows
end DoubleCycle85
