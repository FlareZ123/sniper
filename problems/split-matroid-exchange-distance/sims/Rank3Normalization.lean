import Std

universe u

abbrev Pred (alpha : Type u) := alpha -> Prop

def Sing {alpha : Type u} (a : alpha) : Pred alpha := fun x => x = a
def Pair {alpha : Type u} (a b : alpha) : Pred alpha := fun x => x = a \/ x = b
def pUnion {alpha : Type u} (A B : Pred alpha) : Pred alpha := fun x => A x \/ B x
def pInter {alpha : Type u} (A B : Pred alpha) : Pred alpha := fun x => A x /\ B x
def Subset {alpha : Type u} (A B : Pred alpha) : Prop := forall x, A x -> B x

/-- The rank consequences used by the rank-three constraint normalizer.
This deliberately records only the rank axioms needed by the branch rules;
it is not advertised as a full matroid structure. -/
structure RankThreeFacts (alpha : Type u) where
  rank : Pred alpha -> Nat
  mono : forall {A B : Pred alpha}, Subset A B -> rank A <= rank B
  submod : forall A B : Pred alpha, rank (pUnion A B) + rank (pInter A B) <= rank A + rank B
  singleton : forall x : alpha, rank (Sing x) = 1
  pair_le : forall x y : alpha, rank (Pair x y) <= 2

namespace RankThreeFacts

variable {alpha : Type u} (M : RankThreeFacts alpha)

/-- Two rank-at-most-two sets containing the same independent pair
have rank-at-most-two union. This is the geometric normalization rule. -/
theorem union_line_of_common_independent_pair
    {L1 L2 : Pred alpha} {a b : alpha}
    (hL1 : M.rank L1 <= 2) (hL2 : M.rank L2 <= 2)
    (ha1 : L1 a) (ha2 : L2 a)
    (hb1 : L1 b) (hb2 : L2 b)
    (hab : M.rank (Pair a b) = 2) :
    M.rank (pUnion L1 L2) <= 2 := by
  have hpair : Subset (Pair a b) (pInter L1 L2) := by
    intro x hx
    rcases hx with hxa | hxb
    · subst x
      exact ⟨ha1, ha2⟩
    · subst x
      exact ⟨hb1, hb2⟩
  have hmeet : 2 <= M.rank (pInter L1 L2) := by
    calc
      2 = M.rank (Pair a b) := hab.symm
      _ <= M.rank (pInter L1 L2) := M.mono hpair
  have hsub := M.submod L1 L2
  omega

/-- If x belongs to a rank-two flat and y is parallel to x, adjoining y
preserves rank at most two. This justifies saturating a line by forced
parallel classes. -/
theorem saturate_line_by_parallel
    {L : Pred alpha} {x y : alpha}
    (hL : M.rank L <= 2) (hx : L x)
    (hpar : M.rank (Pair x y) <= 1) :
    M.rank (pUnion L (Sing y)) <= 2 := by
  have hpair : Subset (Pair x y) (pUnion L (Sing y)) := by
    intro z hz
    rcases hz with hzx | hzy
    · subst z
      exact Or.inl hx
    · subst z
      exact Or.inr rfl
  have hsubset : Subset (Sing x) (pInter L (Pair x y)) := by
    intro z hz
    have hz' : z = x := hz
    subst z
    exact ⟨hx, Or.inl rfl⟩
  have hmeet : 1 <= M.rank (pInter L (Pair x y)) := by
    calc
      1 = M.rank (Sing x) := (M.singleton x).symm
      _ <= M.rank (pInter L (Pair x y)) := M.mono hsubset
  have hsub := M.submod L (Pair x y)
  have hEq : pUnion L (Pair x y) = pUnion L (Sing y) := by
    funext z
    apply propext
    constructor
    · intro h
      rcases h with hL' | hxy
      · exact Or.inl hL'
      · rcases hxy with rfl | rfl
        · exact Or.inl hx
        · exact Or.inr rfl
    · intro h
      rcases h with hL' | hy
      · exact Or.inl hL'
      · exact Or.inr (Or.inr hy)
  have hbound : M.rank (pUnion L (Pair x y)) <= 2 := by omega
  simpa [hEq] using hbound

/-- The union of two forced parallel classes has rank at most two. -/
theorem union_parallel_classes
    {C D : Pred alpha}
    (hC : M.rank C <= 1) (hD : M.rank D <= 1) :
    M.rank (pUnion C D) <= 2 := by
  have hsub := M.submod C D
  have hnonneg : 0 <= M.rank (pInter C D) := Nat.zero_le _
  omega

/-- A rank-three basis cannot be contained in a rank-two line. -/
theorem basis_not_in_line
    {B L : Pred alpha}
    (hB : M.rank B = 3) (hL : M.rank L <= 2)
    (hsub : Subset B L) : False := by
  have hB' : M.rank B <= 2 := Nat.le_trans (M.mono hsub) hL
  omega

/-- A rank-three basis cannot be contained in the union of two forced
parallel classes. This validates rejecting a constraint state when a
required basis becomes forbidden by at most two classes. -/
theorem basis_not_in_two_parallel_classes
    {B C D : Pred alpha}
    (hB : M.rank B = 3)
    (hC : M.rank C <= 1) (hD : M.rank D <= 1)
    (hsub : Subset B (pUnion C D)) : False := by
  have hB' : M.rank B <= 2 := Nat.le_trans (M.mono hsub) (M.union_parallel_classes hC hD)
  omega

/-- Exhaustive normalization dichotomy: two rank-two constraints sharing
two distinct points either force those points parallel (merge their classes)
or force the union of the two lines to have rank at most two. -/
theorem common_pair_line_branch
    {L1 L2 : Pred alpha} {a b : alpha}
    (hL1 : M.rank L1 <= 2) (hL2 : M.rank L2 <= 2)
    (ha1 : L1 a) (ha2 : L2 a)
    (hb1 : L1 b) (hb2 : L2 b)
    (_hab : a ≠ b) :
    M.rank (Pair a b) <= 1 \/ M.rank (pUnion L1 L2) <= 2 := by
  by_cases hpar : M.rank (Pair a b) <= 1
  · exact Or.inl hpar
  · have hpair : M.rank (Pair a b) = 2 := by
      have hle := M.pair_le a b
      omega
    exact Or.inr (M.union_line_of_common_independent_pair hL1 hL2 ha1 ha2 hb1 hb2 hpair)

/-- Any dependent triple is itself a valid rank-two line constraint. -/
theorem dependent_triple_is_line
    {T : Pred alpha} (hT : M.rank T <= 2) : M.rank T <= 2 := hT

end RankThreeFacts

/-- In a simple rank-three geometry, two rank-two constraints that share
an independent pair cannot have a second common point while their union
contains a rank-three triple. -/
theorem triangle_lines_unique_intersection
    {a b c x : alpha} {L0 L1 : Pred alpha}
    (htri : M.rank (pUnion (Sing a) (pUnion (Sing b) (Sing c))) = 3)
    (hL0 : M.rank L0 <= 2) (hL1 : M.rank L1 <= 2)
    (hb : L0 b) (hc0 : L0 c) (ha : L1 a) (hc1 : L1 c)
    (hx0 : L0 x) (hx1 : L1 x)
    (hpair : M.rank (Pair c x) = 2) : False := by
  have hline := M.union_line_of_common_independent_pair hL0 hL1 hc0 hc1 hx0 hx1 hpair
  have hsub : Subset (pUnion (Sing a) (pUnion (Sing b) (Sing c))) (pUnion L0 L1) := by
    intro z hz
    rcases hz with hza | hrest
    · subst z; exact Or.inr ha
    · rcases hrest with hzb | hzc
      · subst z; exact Or.inl hb
      · subst z; exact Or.inl hc0
  have hbound := M.mono hsub
  omega

/-- Hence, if two rank-two constraints both contain c and x and the
pair rank is two exactly when the points differ, their common point x
must be the specified vertex c. -/
theorem triangle_lines_intersection_is_vertex
    {a b c x : alpha} {L0 L1 : Pred alpha}
    (htri : M.rank (pUnion (Sing a) (pUnion (Sing b) (Sing c))) = 3)
    (hL0 : M.rank L0 <= 2) (hL1 : M.rank L1 <= 2)
    (hb : L0 b) (hc0 : L0 c) (ha : L1 a) (hc1 : L1 c)
    (hx0 : L0 x) (hx1 : L1 x)
    (hsimple : forall {u v : alpha}, u ≠ v -> M.rank (Pair u v) = 2) :
    x = c := by
  by_cases h : x = c
  · exact h
  · have hpair := hsimple h
    have heq : Pair c x = Pair x c := by
      funext z
      simp [Pair, or_comm]
    have hpair' : M.rank (Pair c x) = 2 := by rw [heq]; exact hpair
    exact False.elim (M.triangle_lines_unique_intersection htri hL0 hL1 hb hc0 ha hc1 hx0 hx1 hpair')
