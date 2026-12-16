import Std

namespace OuyangPath11

theorem averaged_criterion (m n D L half : Int) (hm : 0 < m)
    (h : m*L ≤ 2*m*D+D*(n-D-1))
    (hc : D*(n-D-1) < m*(half+1)) : L ≤ 2*D+half := by
  have h1 : m*L < m*(2*D+half+1) := by
    rw [Int.mul_add, Int.mul_add, ← Int.mul_assoc, Int.mul_comm m 2]
    rw [Int.mul_add] at hc
    omega
  have := Int.lt_of_mul_lt_mul_left h1 (show 0 ≤ m by omega)
  omega

theorem combine_weights (m n D L e f inner : Int)
    (he : 2*e ≤ 2*m*D-D*(D-1))
    (hf : 2*f ≤ 2*m*D-D*(D-1))
    (hi : inner ≤ (n-2)*D)
    (hl : m*L ≤ e+f+inner) : m*L ≤ 2*m*D+D*(n-D-1) := by
  rw [Int.mul_sub] at he hf
  rw [Int.sub_mul] at hi
  rw [Int.mul_sub, Int.mul_sub]
  rw [Int.mul_comm n D] at hi
  omega

def bad : List (List Nat) := [
 [1,1,1,1,0,0,0,1,0,0,0,0],
 [1,1,0,0,0,1,1,0,0,0,0,0],
 [1,0,0,0,0,1,1,0,0,0,0,0],
 [0,0,0,0,1,0,0,0,1,0,0,0],
 [0,0,0,1,0,0,0,1,0,0,0,0],
 [0,0,1,0,0,0,0,0,0,1,0,0],
 [0,0,1,0,0,0,0,0,0,0,1,0],
 [0,1,0,0,0,0,0,0,0,1,0,0],
 [0,0,0,0,1,0,0,0,1,0,0,0],
 [0,0,0,0,0,1,0,0,1,0,0,1],
 [0,0,0,0,1,0,0,1,0,0,1,1],
 [0,0,0,1,0,0,1,0,0,1,1,1]]

def nextRow : List Nat → List Nat → Nat → List Nat
| [], _, _ => []
| _, [], _ => []
| x::xs, y::ys, left => let z := x + min y left; z :: nextRow xs ys z

def costs := bad.foldl (fun above row => nextRow row above 1000) (0 :: List.replicate 11 1000)

example : (List.range 12).all (fun j => (bad.map (fun row => row[j]!)).sum == 3) = true := by decide
example : costs.getLast! = 8 := by decide
#print axioms averaged_criterion
#print axioms combine_weights
end OuyangPath11
