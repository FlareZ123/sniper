import Std

namespace PrincipalMergerPartitions8

/-- Canonically labelled set partitions, encoded as restricted-growth strings. -/
def extendParts (ps : List (List Nat)) : List (List Nat) :=
  ps.flatMap fun p =>
    let m := p.foldl max 0
    (List.range (m + 2)).map fun c => p ++ [c]

def parts : Nat → List (List Nat)
  | 0 => [[]]
  | 1 => [[0]]
  | n+1 => extendParts (parts n)

def pairMatches (p : List Nat) (a b c d : Nat) : Bool :=
  let ac := p.getD a 99 == p.getD c 99 && p.getD b 99 == p.getD d 99
  let ad := p.getD a 99 == p.getD d 99 && p.getD b 99 == p.getD c 99
  ac || ad

def axisRole (p : List Nat) (sigma : Nat) (absent : Bool) : Bool :=
  let same := fun i j : Nat => p.getD i 99 == p.getD j 99
  if absent then
    pairMatches p 0 sigma 2 3 &&
      (sigma == 1 || same 1 2) && (same 1 2 || same 3 sigma)
  else pairMatches p 0 sigma 1 2

def candidates (sigma j : Nat) (absent : Bool) : List (List Nat) :=
  (parts 5).filter fun p =>
    p.getD 0 99 == p.getD j 99 &&
    p.foldl max 0 > 0 && p.foldl max 0 < 4 &&
    axisRole p sigma absent

theorem part_count : (parts 5).length = 52 := by decide

theorem c_s1_j2_P : candidates 1 2 false =
  [[0,0,0,0,1],[0,0,0,1,0],[0,0,0,1,1],[0,0,0,1,2],
   [0,1,0,0,0],[0,1,0,0,1],[0,1,0,0,2],[0,1,0,1,0],
   [0,1,0,1,1],[0,1,0,1,2],[0,1,0,2,0],[0,1,0,2,1],
   [0,1,0,2,2],[0,1,0,2,3]] := by decide

theorem c_s1_j2_A : candidates 1 2 true =
  [[0,0,0,0,1],[0,1,0,1,0],[0,1,0,1,1],[0,1,0,1,2]] := by decide

theorem c_s1_j3_P : candidates 1 3 false =
  [[0,0,0,0,1],[0,1,0,0,0],[0,1,0,0,1],[0,1,0,0,2]] := by decide

theorem c_s1_j3_A : candidates 1 3 true =
  [[0,0,0,0,1],[0,1,1,0,0],[0,1,1,0,1],[0,1,1,0,2]] := by decide

theorem c_s1_j4_P : candidates 1 4 false =
  [[0,0,0,1,0],[0,1,0,0,0],[0,1,0,1,0],[0,1,0,2,0]] := by decide

theorem c_s1_j4_A : candidates 1 4 true =
  [[0,1,0,1,0],[0,1,1,0,0]] := by decide

theorem c_s2_j1_P : candidates 2 1 false =
  [[0,0,0,0,1],[0,0,0,1,0],[0,0,0,1,1],[0,0,0,1,2],
   [0,0,1,0,0],[0,0,1,0,1],[0,0,1,0,2],[0,0,1,1,0],
   [0,0,1,1,1],[0,0,1,1,2],[0,0,1,2,0],[0,0,1,2,1],
   [0,0,1,2,2],[0,0,1,2,3]] := by decide

theorem c_s2_j1_A : candidates 2 1 true =
  [[0,0,0,0,1]] := by decide

theorem c_s2_j3_P : candidates 2 3 false =
  [[0,0,0,0,1],[0,0,1,0,0],[0,0,1,0,1],[0,0,1,0,2]] := by decide

theorem c_s2_j3_A : candidates 2 3 true =
  [[0,0,0,0,1],[0,1,1,0,0],[0,1,1,0,1],[0,1,1,0,2]] := by decide

theorem c_s2_j4_P : candidates 2 4 false =
  [[0,0,0,1,0],[0,0,1,0,0],[0,0,1,1,0],[0,0,1,2,0]] := by decide

theorem c_s2_j4_A : candidates 2 4 true =
  [[0,1,1,0,0]] := by decide

#print axioms part_count
#print axioms c_s1_j2_P
#print axioms c_s1_j2_A
#print axioms c_s1_j3_P
#print axioms c_s1_j3_A
#print axioms c_s1_j4_P
#print axioms c_s1_j4_A
#print axioms c_s2_j1_P
#print axioms c_s2_j1_A
#print axioms c_s2_j3_P
#print axioms c_s2_j3_A
#print axioms c_s2_j4_P
#print axioms c_s2_j4_A

end PrincipalMergerPartitions8
