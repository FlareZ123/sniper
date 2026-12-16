import Std
namespace CzechSurplusFive45

def dot (a b : List Nat) : Nat := (List.zipWith (· * ·) a b).sum
def rows : List (List Nat) := [31,42,49,71,73,80,131,132].map fun m =>
  (List.range 8).map fun i => (m / (2^i)) % 2
def cols : List (List Nat) := (List.range 8).map fun i => rows.map fun r => r[i]!
def w : List Nat := [1,2,3,5,6,10,11,14]
def z : List Nat := [1,11,6,2,5,10,3,14]
def W (j : Nat) : List Nat := [0,0,0,0,0,j,j,j]
def Z : List (List Nat) := [
 [0,0,0,0,0,0,0,0], [0,0,1,0,1,0,1,1], [1,0,2,1,1,0,2,0],
 [1,1,2,2,1,0,3,0], [1,1,3,2,2,0,3,1], [1,1,4,2,3,0,3,2],
 [1,1,5,2,4,0,3,3], [1,1,6,2,5,0,3,4], [1,2,6,2,5,1,3,5],
 [1,3,6,2,5,2,3,6], [1,4,6,2,5,3,3,7], [1,5,6,2,5,4,3,8],
 [1,6,6,2,5,5,3,9], [1,7,6,2,5,6,3,10], [1,8,6,2,5,7,3,11],
 [1,9,6,2,5,8,3,12], [1,10,6,2,5,9,3,13]]

theorem primitive : w.sum = 52 ∧ z.sum = 52 ∧
    rows.map (fun r => dot r w) = List.replicate 8 17 ∧
    cols.map (fun c => dot c z) = List.replicate 8 17 := by decide

def weightCheck (j : Nat) : Bool :=
  (W j).length == 8 && (W j).sum == 3*j && rows.all (fun r => dot r (W j) ≤ j)
def stockCheck (j : Nat) : Bool :=
  let x := Z[j]!
  x.length == 8 && x.sum == 3*j+(if j=0 then 0 else 1) &&
  cols.all (fun c => j ≤ dot c x)
theorem weights : (List.range 17).all weightCheck = true := by decide
theorem stocks : (List.range 17).all stockCheck = true := by decide

-- Scaled excess incidence inequality forces q<5 at surplus <=5.
theorem irreducible_q_bound (q n d a : Nat) (ha : 0 < a)
    (hn : n ≤ q+5) (he : 2*q*d+2*a ≤ n*d) : q ≤ 4 := by
  by_cases h : q ≤ 4
  · exact h
  · have hq : n ≤ 2*q := by omega
    have hm := Nat.mul_le_mul_right d hq
    omega

-- Integer deficiency zero when the normalized excess is <1.
theorem full_matching (d E e M : Nat) (hE : E < d)
    (h : (e-M)*d ≤ E) : e ≤ M := by
  by_cases hlt : e ≤ M
  · exact hlt
  · have h1 : 1 ≤ e-M := by omega
    have hm := Nat.mul_le_mul_right d h1
    simp at hm
    omega

-- At q=4 the half-light lower bound forces at most five unfixed lights.
theorem five_free_lights (e H : Nat) (he : e ≤ 4)
    (hH : e=4 ∨ 2*(3-e)+1 ≤ H) : 9-e-H ≤ 5 := by omega

#print axioms primitive
#print axioms weights
#print axioms stocks
#print axioms irreducible_q_bound
#print axioms full_matching
#print axioms five_free_lights
end CzechSurplusFive45
