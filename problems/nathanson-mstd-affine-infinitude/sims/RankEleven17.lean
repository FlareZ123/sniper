import Std
namespace RankEleven17

def choose2 (n : Nat) : Nat := n*(n-1)/2

def minPairs (n d t : Nat) : Nat :=
  let q := (choose2 n-t)/(d-t)
  let r := (choose2 n-t)%(d-t)
  (d-t-r)*choose2 q+r*choose2 (q+1)

def maxPairs (n d : Nat) : Nat := 2*(choose2 (n+1)-2*d-2)

theorem eleven_rank3_gap : (List.range 33).all (fun d =>
  if 10 ≤ d ∧ d ≤ 32 then maxPairs 11 d + 6 ≤ minPairs 11 d 3 else true) = true := by decide

def p11 : List (Int × Int) := [(1,0),(1,1),(2,1),(0,2),(1,2),(2,3),(0,4),(2,5),(0,6),(1,6),(1,7)]
def pairPoints (f : (Int × Int) → (Int × Int) → (Int × Int)) :=
  (p11.flatMap (fun a => p11.map (f a))).eraseDups

theorem eleven_planar_counts : p11.eraseDups.length = 11 ∧
  (pairPoints (fun a b => (a.1+b.1,a.2+b.2))).length = 48 ∧
  (pairPoints (fun a b => (a.1-b.1,a.2-b.2))).length = 47 := by decide

#print axioms eleven_rank3_gap
#print axioms eleven_planar_counts
end RankEleven17
