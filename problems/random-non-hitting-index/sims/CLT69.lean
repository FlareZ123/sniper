import Std
open Lean.Grind

namespace Agent69.CLT

-- A column incidence pattern of four degenerate kernels is a mask on four
-- row labels. With at least three labels in each of two masks, at least
-- two labels are common. We check the literal 16 masks, not a surrogate.
def bit (m : Fin 16) (i : Nat) : Nat := if m.val.testBit i then 1 else 0

def size (m : Fin 16) : Nat := bit m 0 + bit m 1 + bit m 2 + bit m 3

def inter (m n : Fin 16) : Nat :=
  bit m 0 * bit n 0 + bit m 1 * bit n 1 + bit m 2 * bit n 2 + bit m 3 * bit n 3

theorem tripleIntersection : forall (m n : Fin 16),
    3 <= size m -> 3 <= size n -> 2 <= inter m n := by decide

-- All column costs are at least 1 for four distinct lines. For a selected
-- subset of size s from d occurrences, the cost is d-1 if s=0 or s=1;
-- it is d-s+1 if s>=2 (two or more distinct lines).
def cost (d s : Nat) : Nat := if s <= 1 then d - 1 else d - s + 1

theorem columnPositive (d s : Nat) (hd : 2 <= d) (_hs : s <= d) :
    1 <= cost d s := by unfold cost; split <;> omega

theorem lowCostFull (d s : Nat) (hd : 3 <= d) (hs : s <= d)
    (hc : cost d s = 1) : s = d := by
  unfold cost at hc; split at hc <;> omega

-- Every mask has size at most four, and the total appearances across four
-- orders r>=3 are at least twelve. With only three columns all are full.
theorem threeColumns (d1 d2 d3 : Nat) (h1 : d1 <= 4) (h2 : d2 <= 4)
    (h3 : d3 <= 4) (h : 12 <= d1+d2+d3) :
    d1=4 /\ d2=4 /\ d3=4 := by omega

theorem threeCosts (c1 c2 c3 : Nat) (h1 : 1 <= c1) (h2 : 1 <= c2)
    (h3 : 1 <= c3) (h : c1+c2+c3 <= 4) :
    (c1=1 /\ c2=1) \/ (c1=1 /\ c3=1) \/ (c2=1 /\ c3=1) := by omega

-- With four columns and low total cost, all four costs are one.
theorem fourCosts (c1 c2 c3 c4 : Nat) (h1 : 1 <= c1) (h2 : 1 <= c2)
    (h3 : 1 <= c3) (h4 : 1 <= c4) (h : c1+c2+c3+c4 <= 4) :
    c1=1 /\ c2=1 /\ c3=1 /\ c4=1 := by omega

-- Four columns with twelve or more occurrences require at least two
-- triple-or-higher columns. Their masks share a pair of line labels.
theorem fourColumns (d1 d2 d3 d4 : Nat) (h1 : d1 <= 4) (h2 : d2 <= 4)
    (h3 : d3 <= 4) (h4 : d4 <= 4) (h : 12 <= d1+d2+d3+d4) :
    (3 <= d1 /\ 3 <= d2) \/ (3 <= d1 /\ 3 <= d3) \/ (3 <= d1 /\ 3 <= d4) \/
    (3 <= d2 /\ 3 <= d3) \/ (3 <= d2 /\ 3 <= d4) \/ (3 <= d3 /\ 3 <= d4) := by omega

-- Point model: concurrency of s distinct projective lines saves s-2
-- powers in the line-tuple count. In the only potentially bad three- and
-- four-column cases, the saved exponent suffices to make the total <=3.
theorem threePointExponent (costSum : Nat) (hc : 3 <= costSum) :
    8 - (costSum+2) <= 3 := by omega

theorem fourPointExponent (costSum : Nat) (hc : 4 <= costSum) :
    8 - (costSum+1) <= 3 := by omega

theorem generalDefect (m c : Nat) (_hm : m <= 4)
    (h : (m=1) \/ (m=2 /\ 1<=c) \/ (m=3 /\ 3<=c) \/ (m=4 /\ 5<=c)) :
    2*m-c <= 3 := by omega

-- The fixed-collision-pair conditioning argument: a selected duplicated
-- slot contributes either a surviving marked variable or a p-factor.
theorem markedDefect (b c retained : Nat) (hr : retained <= c)
    (h : 1 <= b+2*c) : 1 <= b+retained+2*(c-retained) := by omega

theorem constantMarkedCase (r c : Nat) (h : r=2*c) (hr : 3 <= r) :
    2 <= c := by omega


-- The entire dangerous three-column graph case: the explicit geometric
-- premise says that fully selected distinct column masks cannot share a
-- pair of line labels. This follows from two distinct rows agreeing at
-- at most one column of the orthogonal array.
theorem sizeLeFour : forall m : Fin 16, size m <= 4 := by decide

theorem graphThree (m1 m2 m3 : Fin 16) (s1 s2 s3 : Nat)
    (h1 : 2 <= size m1) (h2 : 2 <= size m2) (h3 : 2 <= size m3)
    (hs1 : s1 <= size m1) (hs2 : s2 <= size m2) (hs3 : s3 <= size m3)
    (total : 12 <= size m1+size m2+size m3)
    (legal12 : s1=size m1 -> s2=size m2 -> inter m1 m2 < 2)
    (legal13 : s1=size m1 -> s3=size m3 -> inter m1 m3 < 2)
    (legal23 : s2=size m2 -> s3=size m3 -> inter m2 m3 < 2) :
    5 <= cost (size m1) s1 + cost (size m2) s2 + cost (size m3) s3 := by
  have hd := threeColumns (size m1) (size m2) (size m3)
    (sizeLeFour m1) (sizeLeFour m2) (sizeLeFour m3) total
  by_cases hc : cost (size m1) s1 + cost (size m2) s2 + cost (size m3) s3 <= 4
  . have hh := threeCosts _ _ _ (columnPositive _ _ h1 hs1)
      (columnPositive _ _ h2 hs2) (columnPositive _ _ h3 hs3) hc
    rcases hh with hh | hh | hh
    . have hf1 := lowCostFull _ _ (by omega : 3 <= size m1) hs1 hh.1
      have hf2 := lowCostFull _ _ (by omega : 3 <= size m2) hs2 hh.2
      have ha := legal12 hf1 hf2
      have hb := tripleIntersection m1 m2 (by omega) (by omega)
      omega
    . have hf1 := lowCostFull _ _ (by omega : 3 <= size m1) hs1 hh.1
      have hf3 := lowCostFull _ _ (by omega : 3 <= size m3) hs3 hh.2
      have ha := legal13 hf1 hf3
      have hb := tripleIntersection m1 m3 (by omega) (by omega)
      omega
    . have hf2 := lowCostFull _ _ (by omega : 3 <= size m2) hs2 hh.1
      have hf3 := lowCostFull _ _ (by omega : 3 <= size m3) hs3 hh.2
      have ha := legal23 hf2 hf3
      have hb := tripleIntersection m2 m3 (by omega) (by omega)
      omega
  . omega

-- A helper treats any two high columns in the four-column case.
theorem highPairImpossible (m n : Fin 16) (s t : Nat)
    (hs : s <= size m) (ht : t <= size n)
    (hc : cost (size m) s = 1) (hd : cost (size n) t = 1)
    (hm : 3 <= size m) (hn : 3 <= size n)
    (legal : s=size m -> t=size n -> inter m n < 2) : False := by
  have hf := lowCostFull _ _ hm hs hc
  have hg := lowCostFull _ _ hn ht hd
  have ha := legal hf hg
  have hb := tripleIntersection m n hm hn
  omega

theorem graphFour (m1 m2 m3 m4 : Fin 16) (s1 s2 s3 s4 : Nat)
    (h1 : 2 <= size m1) (h2 : 2 <= size m2) (h3 : 2 <= size m3) (h4 : 2 <= size m4)
    (hs1 : s1 <= size m1) (hs2 : s2 <= size m2) (hs3 : s3 <= size m3) (hs4 : s4 <= size m4)
    (total : 12 <= size m1+size m2+size m3+size m4)
    (legal12 : s1=size m1 -> s2=size m2 -> inter m1 m2 < 2)
    (legal13 : s1=size m1 -> s3=size m3 -> inter m1 m3 < 2)
    (legal14 : s1=size m1 -> s4=size m4 -> inter m1 m4 < 2)
    (legal23 : s2=size m2 -> s3=size m3 -> inter m2 m3 < 2)
    (legal24 : s2=size m2 -> s4=size m4 -> inter m2 m4 < 2)
    (legal34 : s3=size m3 -> s4=size m4 -> inter m3 m4 < 2) :
    5 <= cost (size m1) s1 + cost (size m2) s2 + cost (size m3) s3 + cost (size m4) s4 := by
  by_cases hc : cost (size m1) s1 + cost (size m2) s2 + cost (size m3) s3 + cost (size m4) s4 <= 4
  . obtain ⟨c1, c2, c3, c4⟩ := fourCosts _ _ _ _ (columnPositive _ _ h1 hs1)
      (columnPositive _ _ h2 hs2) (columnPositive _ _ h3 hs3) (columnPositive _ _ h4 hs4) hc
    have hd := fourColumns (size m1) (size m2) (size m3) (size m4)
      (sizeLeFour m1) (sizeLeFour m2) (sizeLeFour m3) (sizeLeFour m4) total
    rcases hd with hh | hh | hh | hh | hh | hh
    . exact False.elim (highPairImpossible m1 m2 s1 s2 hs1 hs2 c1 c2 hh.1 hh.2 legal12)
    . exact False.elim (highPairImpossible m1 m3 s1 s3 hs1 hs3 c1 c3 hh.1 hh.2 legal13)
    . exact False.elim (highPairImpossible m1 m4 s1 s4 hs1 hs4 c1 c4 hh.1 hh.2 legal14)
    . exact False.elim (highPairImpossible m2 m3 s2 s3 hs2 hs3 c2 c3 hh.1 hh.2 legal23)
    . exact False.elim (highPairImpossible m2 m4 s2 s4 hs2 hs4 c2 c4 hh.1 hh.2 legal24)
    . exact False.elim (highPairImpossible m3 m4 s3 s4 hs3 hs4 c3 c4 hh.1 hh.2 legal34)
  . omega

-- General line equality partition: zero cost requires every incidence
-- to be selected and within one equality class. A singleton class in
-- a column of size at least two consequently forces positive cost.
def partitionCost (d s : Nat) (cross : Bool) : Nat :=
  if s <= 1 then d - 1 else d - s + (if cross then 1 else 0)

theorem zeroCost (d s : Nat) (cross : Bool) (hd : 2 <= d) (hs : s <= d)
    (hc : partitionCost d s cross = 0) : s=d /\ cross=false := by
  cases cross
  . refine ⟨?_, rfl⟩
    simp [partitionCost] at hc
    split at hc <;> omega
  . simp [partitionCost] at hc
    split at hc <;> omega

theorem singletonCost (d s : Nat) (cross : Bool) (hd : 2 <= d) (hs : s <= d)
    (single : s=d -> cross=true) : 1 <= partitionCost d s cross := by
  by_cases hc : partitionCost d s cross = 0
  . obtain ⟨he, hn⟩ := zeroCost d s cross hd hs hc
    simp [hn] at single
    exact False.elim (single he)
  . omega

#print axioms graphThree
#print axioms graphFour
#print axioms zeroCost
#print axioms singletonCost
#print axioms tripleIntersection
#print axioms columnPositive
#print axioms lowCostFull
#print axioms threeColumns
#print axioms threeCosts
#print axioms fourCosts
#print axioms fourColumns
#print axioms threePointExponent
#print axioms fourPointExponent
#print axioms generalDefect
#print axioms markedDefect
#print axioms constantMarkedCase

end Agent69.CLT
