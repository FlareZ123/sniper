import Std

namespace MixedMatchingRetract
def code (a b c d e : Nat) : Nat := ((((a*3+b)*3+c)*3+d)*3+e)
def adj (x y : Nat) : Bool :=
  (List.range 5).all fun j => (x / 3^j % 3) != (y / 3^j % 3)
def S : List Nat := [code 1 2 1 0 1,
  code 0 1 1 2 0,
  code 1 1 2 1 0,
  code 0 2 0 0 0,
  code 1 0 0 2 2,
  code 0 0 2 0 2,
  code 1 0 2 2 0,
  code 0 0 2 1 1,
  code 0 2 2 1 2,
  code 0 1 0 2 1,
  code 1 1 0 1 2,
  code 0 0 1 1 2,
  code 1 0 0 1 0,
  code 1 2 2 2 2,
  code 1 1 2 0 2]
def T : List Nat := [code 0 0 2 1 2,
  code 1 0 0 1 1,
  code 0 0 0 0 2,
  code 1 0 1 1 1,
  code 0 2 2 1 0,
  code 1 1 0 1 1,
  code 0 1 1 1 2,
  code 1 2 0 2 2,
  code 1 0 1 2 0,
  code 1 0 1 1 0,
  code 0 0 2 2 1,
  code 1 1 2 0 0,
  code 0 1 1 2 1,
  code 0 0 0 0 0,
  code 0 2 0 1 0]
set_option maxRecDepth 100000
set_option maxHeartbeats 0
theorem size_and_distinct : S.length = 15 ∧ T.length = 15 ∧
    (S ++ T).Nodup ∧ (S ++ T).all (· < 162) = true := by decide
theorem same_side : S.all (fun s => S.all (fun u => !(adj s u))) = true ∧
    T.all (fun t => T.all (fun u => !(adj t u))) = true := by decide
theorem cross_matching : (List.range 15).all (fun i => (List.range 15).all
    (fun j => adj S[i]! T[j]! == (i == j))) = true := by decide
theorem dominating : (List.range 162).all (fun x => S.contains x || S.any (adj x)) = true := by decide
#print axioms size_and_distinct
#print axioms same_side
#print axioms cross_matching
#print axioms dominating
end MixedMatchingRetract
