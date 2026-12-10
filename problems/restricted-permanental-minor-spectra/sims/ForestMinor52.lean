import Std

namespace ForestMinor52

-- Elementary inequality needed for the centroid bound.  No subtraction in
-- the conclusion, so the statement is exact also for small natural numbers.
theorem mul_ge_sum_minus_one (x y : Nat) (hx : 1 <= x) (hy : 1 <= y) :
    x + y <= x * y + 1 := by
  obtain ⟨a, ha⟩ := Nat.exists_eq_add_of_le hx
  obtain ⟨b, hb⟩ := Nat.exists_eq_add_of_le hy
  rw [ha, hb]
  simp [Nat.add_mul, Nat.mul_add]
  omega

theorem cut_permanent_bound (a b c d : Nat) (ha : 1 <= a)
    (hr : 2 <= a+b) (hc : 2 <= a+c)
    (hrsmall : a+b <= c+d) (hcsmall : a+c <= b+d) :
    a+b+c+d <= a*d+b*c+2 := by
  have hd : 1 <= d := by omega
  by_cases hb : 1 <= b
  · by_cases hc' : 1 <= c
    · have h1 := mul_ge_sum_minus_one a d ha hd
      have h2 := mul_ge_sum_minus_one b c hb hc'
      omega
    · have hcz : c = 0 := by omega
      have ha2 : 2 <= a := by omega
      have hd' : a+b <= d := by omega
      have h := Nat.mul_le_mul_right d ha2
      omega
  · have hbz : b = 0 := by omega
    have ha2 : 2 <= a := by omega
    have hd' : a+c <= d := by omega
    have h := Nat.mul_le_mul_right d ha2
    omega

-- For a cut of a tree with t vertices on one side, its internal degree
-- sum is 2(t-1) and the unique external edge contributes one.  A minimum
-- total degree of three then forces at least t+1 channels.
theorem subtree_channels (t w : Nat) (ht : 1 <= t)
    (h : 3*t <= 2*t-1+w) : t+1 <= w := by omega

-- Counting high degrees, forests, and paired subdivisions in rank one.
theorem rank_one_pairfree_order (n h P M : Nat)
    (hn : n+1 = h) (hh : h+4 <= 2*P) (hP : P <= M+2) :
    n+1 <= 2*M := by omega

#print axioms mul_ge_sum_minus_one
#print axioms cut_permanent_bound
#print axioms subtree_channels
#print axioms rank_one_pairfree_order
end ForestMinor52

namespace ForestMinor52

-- If the cut sides have common mass a and one channel in their
-- intersection, the split permanent is b + (a-1)(a-2).
theorem leaf_pair_excludes_large_a (a b : Nat) (ha : 2 <= a)
    (h : b+a*a+2 <= b+3*a) : a = 2 := by
  by_cases hn : a = 2
  · exact hn
  · have ha3 : 3 <= a := by omega
    have hm := Nat.mul_le_mul_right a ha3
    omega

def countMatching (A : Nat → Nat → Bool) (fuel : Nat) (rs cs : List Nat) : Nat :=
  match fuel with
  | 0 => if rs.isEmpty && cs.isEmpty then 1 else 0
  | k+1 => match rs with
    | [] => if cs.isEmpty then 1 else 0
    | i::rt => (cs.map fun j => if A i j then countMatching A k rt (cs.erase j) else 0).sum
termination_by structural fuel

def minor (n : Nat) (A : Nat → Nat → Bool) (i j : Nat) : Nat :=
  countMatching A n ((List.range n).erase i) ((List.range n).erase j)

def allMinors (n : Nat) (A : Nat → Nat → Bool) : List Nat :=
  (List.range n).flatMap fun i => (List.range n).map fun j => minor n A i j

def exactSpectrum (n : Nat) (A : Nat → Nat → Bool) (S : List Nat) : Bool :=
  let ms := allMinors n A
  ms.all (fun v => S.contains v) && S.all (fun v => ms.contains v)

def contractible (n : Nat) (A : Nat → Nat → Bool) (i j : Nat) : Bool :=
  let rs := (List.range n).filter (fun x => A x j)
  let cs := (List.range n).filter (fun y => A i y)
  A i j && rs.length == 2 && cs.length == 2 &&
    (rs.any fun x => x != i && (cs.any fun y => y != j && !A x y))

def noncontractible (n : Nat) (A : Nat → Nat → Bool) : Bool :=
  (List.range n).all fun i => (List.range n).all fun j => !contractible n A i j

def fromRows (rows : List (List Nat)) (i j : Nat) : Bool :=
  (rows[i]?.getD []).contains j

-- Two high rows, three high columns; row forest one edge, column
-- forest a two-leaf star; every leaf cross-channel plus center bridge.
def example123 : Nat → Nat → Bool := fromRows [[1,2,3],[0,1,2,3],[0,1],[0,2]]

-- Two three-leaf stars.  The high-high submatrix on the leaves is
-- J_3-I_3; the centers have no direct channels.
def example124 : Nat → Nat → Bool := fromRows
  [[4,5,6],[2,3,4],[1,3,5],[1,2,6],[0,1],[0,2],[0,3]]

set_option maxHeartbeats 0 in
theorem example123_exact : exactSpectrum 4 example123 [1,2,3] = true ∧
    noncontractible 4 example123 = true := by decide

set_option maxHeartbeats 0 in
theorem example124_exact : exactSpectrum 7 example124 [1,2,4] = true ∧
    noncontractible 7 example124 = true := by decide

#print axioms leaf_pair_excludes_large_a
#print axioms example123_exact
#print axioms example124_exact
end ForestMinor52
