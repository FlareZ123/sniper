import Std

namespace SecondGap

-- Types 0..3 are the cycle vertices. Types 4..7 are the private
-- clique vertices on edges 01,12,23,30. The entries concern DISTINCT
-- vertices, even when they have the same type.
def distTable : Array (Array Nat) := #[
  #[1,1,2,1,1,2,2,1],
  #[1,1,1,2,1,1,2,2],
  #[2,1,1,1,2,1,1,2],
  #[1,2,1,1,2,2,1,1],
  #[1,1,2,2,1,2,3,2],
  #[2,1,1,2,2,1,2,3],
  #[2,2,1,1,3,2,1,2],
  #[1,2,2,1,2,3,2,1]]

def d (i j : Nat) : Nat := (distTable[i]?.getD #[])[j]?.getD 0

def count (r s t v i : Nat) : Nat :=
  if i < 4 then 1 else if i = 4 then r else if i = 5 then s
  else if i = 6 then t else if i = 7 then v else 0

def rootDist (full : Bool) (i : Nat) : Nat :=
  if !full && i == 4 then 2 else d 4 i

def remaining (r s t v j i : Nat) : Nat :=
  count r s t v i - (if i = j then 1 else 0)

def sum8 (f : Nat → Nat) : Nat :=
  f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7

-- This partitions good edges for a pair (new vertex, target) into
-- the edge between them, edges incident only to one, and edges
-- incident to neither. A remaining edge within a single type cannot
-- be good because both distinguished vertices see equal distances.
def good (full : Bool) (r s t v j : Nat) : Nat :=
  (if rootDist full j = 1 then 1 else 0) +
  sum8 (fun i => if rootDist full i = 1 ∧ d j i < rootDist full j
                  then remaining r s t v j i else 0) +
  sum8 (fun i => if d j i = 1 ∧ rootDist full i < rootDist full j
                  then remaining r s t v j i else 0) +
  sum8 (fun i => sum8 (fun k =>
    if i < k ∧ d i k = 1 ∧
      ((rootDist full i < rootDist full k ∧ d j k < d j i) ∨
       (rootDist full k < rootDist full i ∧ d j i < d j k))
    then remaining r s t v j i * remaining r s t v j k else 0))

def extra (full : Bool) (j : Nat) : Nat :=
  if j = 2 ∨ j = 3 then 1 else if j = 6 then 3
  else if !full && j == 4 then 2 else 0

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem per_target (full : Bool) (r s t v j : Nat) (hj : j < 8)
    (present : 0 < count r s t v j) :
    good full r s t v j = rootDist full j + extra full j := by
  have h : j=0 ∨ j=1 ∨ j=2 ∨ j=3 ∨ j=4 ∨ j=5 ∨ j=6 ∨ j=7 := by omega
  rcases h with h|h|h|h|h|h|h|h <;> subst j <;> cases full <;>
    simp [good, sum8, rootDist, d, distTable, remaining, count, extra] at * <;> omega

def croot (full : Bool) (r s t v : Nat) : Nat :=
  sum8 (fun j => count r s t v j * (good full r s t v j - rootDist full j))

theorem contribution_formula (full : Bool) (r s t v : Nat) :
    croot full r s t v = 2 + 3*t + (if full then 0 else 2*r) := by
  have h (j : Nat) (hj : j < 8) :
      count r s t v j * (good full r s t v j - rootDist full j) =
      count r s t v j * extra full j := by
    by_cases hz : count r s t v j = 0
    · simp [hz]
    · rw [per_target full r s t v j hj (by omega)]
      simp
  simp only [croot, sum8]
  rw [h 0 (by decide), h 1 (by decide), h 2 (by decide), h 3 (by decide),
      h 4 (by decide), h 5 (by decide), h 6 (by decide), h 7 (by decide)]
  cases full <;> simp [count, extra] <;> omega

-- An attachment to a proper subset of a clique has at least
-- 2(q-1)m extras from the m omitted vertices and at least two
-- more from the cycle. This forces q=2,m=1 at gain four.
theorem proper_no_three (q m c : Nat) (hq : 2 ≤ q) (hm : 1 ≤ m)
    (hc : 2*(q-1)*m + 2 ≤ c) : c ≠ 3 := by
  have h : q-1 ≤ (q-1)*m := by
    have := Nat.mul_le_mul_left (q-1) hm
    simpa using this
  rw [Nat.mul_assoc] at hc
  omega

theorem proper_four (q m : Nat) (hq : 2 ≤ q) (hm : 1 ≤ m)
    (hc : 2*(q-1)*m + 2 ≤ 4) : q = 2 ∧ m = 1 := by
  have h1 : q-1 ≤ (q-1)*m := by
    have := Nat.mul_le_mul_left (q-1) hm
    simpa using this
  have h2 : m ≤ (q-1)*m := by
    have := Nat.mul_le_mul_right m (show 1 ≤ q-1 by omega)
    simpa using this
  rw [Nat.mul_assoc] at hc
  omega

theorem full_clique_no_three_four (r s t v : Nat) :
    croot true r s t v ≠ 3 ∧ croot true r s t v ≠ 4 := by
  rw [contribution_formula]
  simp
  omega

theorem endpoints_four (r s t v : Nat) :
    croot false r s t v = 4 ↔ r=1 ∧ t=0 := by
  rw [contribution_formula]
  simp
  omega

-- The strengthened two-side bound. A,B are the two cone sizes
-- without their apexes. The analytic good-edge proof yields two
-- further excess charges if both are >1. For a nonclique connected
-- side its cone contributes at least 2, and at least 2*size-4 by
-- the 2017 BKLPS lower bound. If the crossing endpoint is not
-- universal in its side, a further two charges are available.
theorem two_side_no_one (A B eX eY slack : Nat) (ha : 1 ≤ A) (hb : 1 ≤ B)
    (hx : eX = 0 ∨ 2 ≤ eX) (hy : eY = 0 ∨ 2 ≤ eY)
    (h : (A-1)*(B-1)+eX+eY+(if 1 < A ∧ 1 < B then 2 else 0) ≤ slack)
    (heq : A=1 ∨ B=1 → eX=eY → eX=0 → slack=0) : slack ≠ 1 := by
  by_cases hab : 1 < A ∧ 1 < B
  · simp [hab] at h; omega
  · simp [hab] at h
    by_cases hx0 : eX=0 <;> by_cases hy0 : eY=0
    · have hsmall : A=1 ∨ B=1 := by omega
      have := heq hsmall (by omega) hx0
      omega
    all_goals omega

-- Excess 2 can only come from a single noncomplete side of order 3,
-- with universal crossing endpoint, once the graph side condition
-- and BKLPS cone bound have been established analytically.
theorem two_side_two (A B eX eY hX hY : Nat) (ha : 1 ≤ A) (hb : 1 ≤ B)
    (hx : eX=0 ∨ 2 ≤ eX) (hy : eY=0 ∨ 2 ≤ eY)
    (hxsize : eX≠0 → 2*A-4 ≤ eX) (hysize : eY≠0 → 2*B-4 ≤ eY)
    (hxmin : eX≠0 → 3≤A) (hymin : eY≠0 → 3≤B)
    (h : (A-1)*(B-1)+eX+eY+2*(hX+hY)+(if 1<A ∧ 1<B then 2 else 0) ≤ 2)
    (hzero : A=1 ∨ B=1 → eX=eY → eX=0 → False) :
    (A=1 ∧ B=3 ∧ eX=0 ∧ eY=2 ∧ hY=0) ∨
    (B=1 ∧ A=3 ∧ eY=0 ∧ eX=2 ∧ hX=0) := by
  by_cases hab : 1<A ∧ 1<B
  · have hprod : 1 ≤ (A-1)*(B-1) := by
      have hp := Nat.mul_le_mul (show 1≤A-1 by omega) (show 1≤B-1 by omega)
      simpa using hp
    simp [hab] at h; omega
  · simp [hab] at h
    have hsmall : A=1 ∨ B=1 := by omega
    by_cases hx0 : eX=0 <;> by_cases hy0 : eY=0
    · exact False.elim (hzero hsmall (by omega) hx0)
    · have := hysize hy0; have := hymin hy0; omega
    · have := hxsize hx0; have := hxmin hx0; omega
    · omega

-- Semantic distance theorem for the quotient table. All cycle types
-- occur once in the intended graph; private types may have any size.
-- An actual vertex may share a type with another, so the diagonal
-- of qdist is the distinct-vertex distance, not zero.
def qdist (full : Bool) (i j : Fin 9) : Nat :=
  if i.val = 8 then (if j.val = 8 then 1 else rootDist full j.val)
  else if j.val = 8 then rootDist full i.val else d i.val j.val

def cyc (i : Fin 4) : Fin 9 := ⟨i.val, by omega⟩

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem qdist_bounds : ∀ (full : Bool) (i j : Fin 9),
    1 ≤ qdist full i j ∧ qdist full i j ≤ 3 := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem qdist_symm : ∀ (full : Bool) (i j : Fin 9),
    qdist full i j = qdist full j i := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem qdist_triangle : ∀ (full : Bool) (i j k : Fin 9),
    qdist full i k ≤ qdist full i j + qdist full j k := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem qdist_two : ∀ (full : Bool) (i j : Fin 9), qdist full i j = 2 →
    ∃ c : Fin 4, i ≠ cyc c ∧ cyc c ≠ j ∧
      qdist full i (cyc c)=1 ∧ qdist full (cyc c) j=1 := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem qdist_three : ∀ (full : Bool) (i j : Fin 9), qdist full i j = 3 →
    ∃ c e : Fin 4, i ≠ cyc c ∧ cyc c ≠ cyc e ∧ cyc e ≠ j ∧
      qdist full i (cyc c)=1 ∧ qdist full (cyc c) (cyc e)=1 ∧
      qdist full (cyc e) j=1 := by decide

-- A graph with these type-based edges on any vertex type V. The only
-- assumption required for attaining its distances is that all four
-- original cycle vertices exist (labelled by their cycle types).
def dist {V : Type} [DecidableEq V] (full : Bool) (lab : V → Fin 9)
    (a b : V) : Nat := if a=b then 0 else qdist full (lab a) (lab b)

inductive Walk {V : Type} (adj : V → V → Prop) : V → V → Nat → Prop where
  | nil (a : V) : Walk adj a a 0
  | cons {a b c : V} {k : Nat} : adj a b → Walk adj b c k → Walk adj a c (k+1)

def Adj {V : Type} [DecidableEq V] (full : Bool) (lab : V → Fin 9)
    (a b : V) : Prop := dist full lab a b = 1

theorem dist_symm {V : Type} [DecidableEq V] (full : Bool) (lab : V → Fin 9)
    (a b : V) : dist full lab a b = dist full lab b a := by
  by_cases h : a=b
  · subst b; rfl
  · simp [dist, h, Ne.symm h, qdist_symm full (lab a) (lab b)]

theorem dist_triangle {V : Type} [DecidableEq V] (full : Bool) (lab : V → Fin 9)
    (a b c : V) : dist full lab a c ≤ dist full lab a b + dist full lab b c := by
  by_cases hab : a=b
  · subst b; simp [dist]
  · by_cases hbc : b=c
    · subst c; simp [dist]
    · by_cases hac : a=c
      · simp [dist, hac]
      · simpa [dist, hab, hbc, hac] using qdist_triangle full (lab a) (lab b) (lab c)

theorem walk_lower {V : Type} [DecidableEq V] (full : Bool) (lab : V → Fin 9)
    {a b : V} {k : Nat} (h : Walk (Adj full lab) a b k) : dist full lab a b ≤ k := by
  induction h with
  | nil a => simp [dist]
  | @cons a b c k h1 h2 ih =>
    have ht := dist_triangle full lab a b c
    unfold Adj at h1
    omega

theorem walk_attained {V : Type} [DecidableEq V] (full : Bool) (lab : V → Fin 9)
    (cv : Fin 4 → V) (hl : ∀ i, lab (cv i)=cyc i) (a b : V) :
    Walk (Adj full lab) a b (dist full lab a b) := by
  by_cases hab : a=b
  · subst b; simpa [dist] using (Walk.nil (adj:=Adj full lab) a)
  · have hb := qdist_bounds full (lab a) (lab b)
    have hd : dist full lab a b = qdist full (lab a) (lab b) := by simp [dist, hab]
    have h : qdist full (lab a) (lab b)=1 ∨ qdist full (lab a) (lab b)=2 ∨
        qdist full (lab a) (lab b)=3 := by omega
    rcases h with h|h|h
    · rw [hd,h]
      exact Walk.cons (show Adj full lab a b from hd.trans h) (Walk.nil b)
    · obtain ⟨i,hi,hj,di,dj⟩ := qdist_two full (lab a) (lab b) h
      have hai : a ≠ cv i := by intro hh; exact hi ((congrArg lab hh).trans (hl i))
      have hib : cv i ≠ b := by intro hh; exact hj ((hl i).symm.trans (congrArg lab hh))
      have ai : Adj full lab a (cv i) := by simpa [Adj, dist, hai, hl i] using di
      have ib : Adj full lab (cv i) b := by simpa [Adj, dist, hib, hl i] using dj
      rw [hd,h]
      exact Walk.cons ai (Walk.cons ib (Walk.nil b))
    · obtain ⟨i,j,hi,hij,hj,di,dij,dj⟩ := qdist_three full (lab a) (lab b) h
      have hai : a ≠ cv i := by intro hh; exact hi ((congrArg lab hh).trans (hl i))
      have hij' : cv i ≠ cv j := by
        intro hh; exact hij ((hl i).symm.trans ((congrArg lab hh).trans (hl j)))
      have hjb : cv j ≠ b := by intro hh; exact hj ((hl j).symm.trans (congrArg lab hh))
      have ai : Adj full lab a (cv i) := by simpa [Adj, dist, hai, hl i] using di
      have ij : Adj full lab (cv i) (cv j) := by simpa [Adj, dist, hij', hl i, hl j] using dij
      have jb : Adj full lab (cv j) b := by simpa [Adj, dist, hjb, hl j] using dj
      rw [hd,h]
      exact Walk.cons ai (Walk.cons ij (Walk.cons jb (Walk.nil b)))

-- Thus the table is exactly the shortest-walk length, not an arbitrary
-- assigned weight. This theorem is independent of the multiplicities.
theorem true_distance {V : Type} [DecidableEq V] (full : Bool) (lab : V → Fin 9)
    (cv : Fin 4 → V) (hl : ∀ i, lab (cv i)=cyc i) (a b : V) :
    Walk (Adj full lab) a b (dist full lab a b) ∧
      ∀ k, Walk (Adj full lab) a b k → dist full lab a b ≤ k :=
  ⟨walk_attained full lab cv hl a b, fun _ h => walk_lower full lab h⟩

#print axioms true_distance
#print axioms per_target
#print axioms contribution_formula
#print axioms proper_no_three
#print axioms proper_four
#print axioms full_clique_no_three_four
#print axioms endpoints_four
#print axioms two_side_no_one
#print axioms two_side_two

end SecondGap
