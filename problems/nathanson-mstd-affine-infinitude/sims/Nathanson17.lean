import Std
namespace Nathanson17
def H : List Int := [0,2,3,4,7,11,12,14]
def pairs (f : Int → Int → Int) (A B : List Int) : List Int :=
  (A.flatMap (fun a => B.map (f a))).eraseDups
def fringes : List (List Int × List Int) :=
  [([0,2,3],[11,12,14]), ([11,12,14],[0,2,3,4]),
   ([0,2,3,7],[7,11,12,14]), ([7,11,12,14],[0,2,3,4,7]),
   ([0,2,3,7,11],[3,7,11,12,14]), ([3,7,11,12,14],[0,2,3,4,7,11]),
   ([0,2,3,7,11,12],[2,3,7,11,12,14]), ([2,3,7,11,12,14],[0,2,3,4,7,11,12])]
def fringeData (LR : List Int × List Int) : Nat × Nat × Nat :=
  let (L,R) := LR
  (L.length+R.length,
   (pairs (·+·) L L).length+(pairs (·+·) L H).length+(pairs (·+·) H R).length+(pairs (·+·) R R).length,
   2*((pairs (·-·) H L ++ pairs (·-·) R H).eraseDups.length+(pairs (·-·) R L).length))
theorem baseCounts : (pairs (·+·) H H).length = 26 ∧ (pairs (·-·) H H).length = 25 := by decide
theorem fringeCounts : fringes.map fringeData =
  [(6,44,44),(7,48,48),(8,58,58),(9,61,60),(10,72,72),(11,75,74),(12,86,86),(13,89,88)] := by decide
def c2 (n : Nat) : Nat := n*(n-1)/2
def minPairs (n d t : Nat) : Nat :=
  let q := (c2 n - t)/(d-t)
  let r := (c2 n - t)%(d-t)
  (d-t-r)*c2 q+r*c2 (q+1)
def maxPairs (n d : Nat) : Nat := 2*(c2 (n+1)-2*d-2)
theorem n9_noncollinear_nice : (List.range 22).all (fun d =>
  if 8 ≤ d ∧ d ≤ 21 then maxPairs 9 d < minPairs 9 d 2 else true) = true := by decide
theorem n10_noncollinear_nice : (List.range 27).all (fun d =>
  if 9 ≤ d ∧ d ≤ 26 then maxPairs 10 d < minPairs 10 d 2 else true) = true := by decide
theorem n10_even_collinear_nice : (List.range 27).all (fun d =>
  if 9 ≤ d ∧ d ≤ 26 then maxPairs 10 d < minPairs 10 d 1 else true) = true := by decide
theorem n10_one_nice_impossible : (List.range 27).all (fun d =>
  if 9 ≤ d ∧ d ≤ 26 then maxPairs 10 d + 2 < minPairs 10 d 2 else true) = true := by decide

def P11 : List (Int × Int) := [(1,0),(1,1),(2,1),(0,2),(1,2),(2,3),(0,4),(2,5),(0,6),(1,6),(1,7)]
def pairPoints (f : (Int × Int) → (Int × Int) → (Int × Int)) :=
  (P11.flatMap (fun a => P11.map (f a))).eraseDups

theorem witness11_counts : P11.eraseDups.length = 11 ∧
  (pairPoints (fun a b => (a.1+b.1,a.2+b.2))).length = 48 ∧
  (pairPoints (fun a b => (a.1-b.1,a.2-b.2))).length = 47 := by decide

#print axioms n10_one_nice_impossible
#print axioms witness11_counts
#print axioms baseCounts
#print axioms fringeCounts
#print axioms n9_noncollinear_nice
#print axioms n10_noncollinear_nice
#print axioms n10_even_collinear_nice
end Nathanson17
