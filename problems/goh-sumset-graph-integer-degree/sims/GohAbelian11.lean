import Std

namespace GohAbelian11

def plus (a b : Nat) : Nat := a ^^^ b

def sumset (N : Nat) (A B : List Nat) : List Nat :=
  (List.range N).filter (fun x => A.any fun a => B.any fun b => plus a b == x)

def B4 : List Nat := [0,1,2,4]
def B5 : List Nat := [0,1,2,4,8]
def extra (N : Nat) (B : List Nat) (c : Nat) : List Nat :=
  (sumset N [c] B).filter (fun x => !(sumset N B B).contains x)

theorem simplex4_sums : sumset 8 B4 B4 = [0,1,2,3,4,5,6] := by decide

theorem simplex4_fill : ∀ c : Fin 8, c.val ∉ B4 →
    (sumset 8 (c.val :: B4) B4).length = 8 := by decide

theorem simplex5_sums : (sumset 16 B5 B5).length = 11 := by decide

theorem simplex5_extra : ∀ c : Fin 16, c.val ∉ B5 →
    2 ≤ (extra 16 B5 c.val).length := by decide

theorem simplex5_two_extras : ∀ c d : Fin 16, c.val ∉ B5 → d.val ∉ B5 → c ≠ d →
    14 ≤ (sumset 16 (c.val :: d.val :: B5) B5).length := by decide

theorem simplex6_sums : (sumset 32 [0,1,2,4,8,16] [0,1,2,4,8,16]).length = 16 := by decide

-- All numbers are cardinalities. t is the number of non-H cosets meeting C.
theorem m2_profile : ∀ n t : Fin 8, n.val ≤ 2*t.val →
    n.val-2 ≤ t.val+1 := by decide

theorem m3_profile : ∀ n d t : Fin 7, 0 < d.val → d.val < n.val →
    n.val ≤ 1+t.val*(n.val-d.val) →
    3*d.val ≤ max (3+n.val) (4+3*t.val) := by decide

theorem m4_subgroup_profile : ∀ n d t : Fin 6, 3 ≤ d.val → d.val < n.val →
    n.val ≤ t.val*(n.val-d.val) → 4*d.val ≤ 4+4*t.val := by decide

theorem m4_simplex_inside : ∀ n d t : Fin 6, 3 ≤ d.val → d.val < n.val →
    n.val ≤ (t.val+1)*(n.val-d.val) → 4*d.val ≤ 8+4*t.val := by decide

theorem m4_simplex_outside : ∀ n d t : Fin 6, 3 ≤ d.val → d.val < n.val →
    n.val ≤ t.val*(n.val-d.val+1) → 4*d.val ≤ 7+4*t.val := by decide

-- Literal 10-point witness in the elementary abelian group of order 16.
def B : List Nat := [8,9]
def C : List Nat := List.range 8
def S : List Nat := sumset 16 (B++C) B
def neighbors (c : Nat) : List Nat :=
  C.filter (fun y => y != c && !(S.contains (plus c y)))

theorem witness_disjoint : ∀ c : Fin 8, c.val ∉ B := by decide

theorem witness_S : S = [0,1,8,9,10,11,12,13,14,15] := by decide

theorem witness_degree : ∀ c : Fin 8, (neighbors c.val).length = 6 := by decide

theorem witness_strict : ∀ c : Fin 8, S.length < B.length * (neighbors c.val).length := by decide

theorem witness_size : (B++C).length = 10 := by decide

-- Local ingredients for classifying all ten-point extremizers.
def B6 : List Nat := [0,1,2,4,8,16]

theorem simplex6_extra : ∀ c : Fin 32, c.val ∉ B6 →
    3 ≤ (extra 32 B6 c.val).length := by decide

theorem simplex4_translate_union : ∀ a b : Fin 8, a ≠ b →
    6 ≤ (sumset 8 [a.val,b.val] B4).length := by decide

theorem dense_three_translate : ∀ a b : Fin 4, a ≠ b →
    (sumset 4 [a.val,b.val] [0,1,2]).length = 4 := by decide

def high4 : List Nat := (List.range 16).filter (fun x => !(sumset 16 B5 B5).contains x)

theorem high4_sum_low : ∀ a b : Fin 16, a.val ∈ high4 → b.val ∈ high4 →
    plus a.val b.val ∈ sumset 16 B5 B5 := by decide

theorem ten_m2_profile : ∀ t d : Fin 9, 8 ≤ 2*t.val → d.val ≤ 6 →
    2*(t.val+1) < 2*d.val → t.val = 4 ∧ d.val = 6 := by decide

theorem ten_m4_subgroup : ∀ t d : Fin 7, 3 ≤ d.val → d.val < 6 →
    6 ≤ t.val*(6-d.val) → 4*d.val ≤ 4+4*t.val := by decide

theorem ten_m4_inside : ∀ t d : Fin 7, 3 ≤ d.val → d.val < 6 →
    6 ≤ (t.val+1)*(6-d.val) → 4*d.val ≤ 8+4*t.val := by decide

theorem ten_m4_outside : ∀ t d : Fin 7, 3 ≤ d.val → d.val < 6 →
    6 ≤ t.val*(6-d.val+1) → 7+4*t.val < 4*d.val →
    (t.val = 2 ∧ d.val = 4) ∨ (t.val = 3 ∧ d.val = 5) := by decide

#print axioms simplex6_extra
#print axioms simplex4_translate_union
#print axioms dense_three_translate
#print axioms high4_sum_low
#print axioms ten_m2_profile
#print axioms ten_m4_subgroup
#print axioms ten_m4_inside
#print axioms ten_m4_outside
#print axioms simplex4_sums
#print axioms simplex4_fill
#print axioms simplex5_sums
#print axioms simplex5_extra
#print axioms simplex5_two_extras
#print axioms simplex6_sums
#print axioms m2_profile
#print axioms m3_profile
#print axioms m4_subgroup_profile
#print axioms m4_simplex_inside
#print axioms m4_simplex_outside
#print axioms witness_disjoint
#print axioms witness_S
#print axioms witness_degree
#print axioms witness_strict
#print axioms witness_size
end GohAbelian11
