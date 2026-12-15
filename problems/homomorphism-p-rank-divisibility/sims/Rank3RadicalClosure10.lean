import Std
namespace Rank3RadicalClosure10

def block03 (a b c : Int) : List (List Int) :=
  [[0,0,a,0,b,-c], [0,a,0,b,-c,0]]
def block12 (a b c : Int) : List (List Int) :=
  [[-b,c,0,0,0,0,0], [0,0,0,0,-a,0,-b], [0,0,0,-a,0,-b,c],
   [0,0,-a,0,0,c,0], [0,-a,0,-b,c,0,0], [-a,0,-b,c,0,0,0]]
def minor (m : List (List Int)) (rs cs : List Nat) : List (List Int) :=
  rs.map (fun r => cs.map (fun c => m[r]![c]!))
def det : Nat → List (List Int) → Int
  | 0, _ => 1
  | n+1, m => (List.range (n+1)).foldl (fun acc j =>
      acc + (if j%2=0 then 1 else -1) * m[0]![j]! *
        det n (m.drop 1 |>.map (fun r => r.take j ++ r.drop (j+1)))) 0

def ccols (a b : Int) : List Nat := if a ≠ 0 then [1,2] else if b ≠ 0 then [3,4] else [4,5]
def drows (a b : Int) : List Nat := if a ≠ 0 then [1,2,3,4,5] else if b ≠ 0 then [0,1,2,4,5] else [0,2,3,4,5]
def dcols (a b : Int) : List Nat := if a ≠ 0 then [0,1,2,3,4] else if b ≠ 0 then [0,2,3,5,6] else [1,3,4,5,6]

theorem high_minor03 : ∀ a b c : Fin 3, (a.val+b.val+c.val ≠ 0) →
  det 2 (minor (block03 a.val b.val c.val) [0,1] (ccols a.val b.val)) % 3 ≠ 0 := by decide

theorem high_minor12 : ∀ a b c : Fin 3, (a.val+b.val+c.val ≠ 0) →
  det 5 (minor (block12 a.val b.val c.val) (drows a.val b.val) (dcols a.val b.val)) % 3 ≠ 0 := by decide

theorem high_exponent (t : Nat) : t^2 + 6*(t+7)+2 < (t+6)^2+9 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega

theorem low_exponent (l : Nat) : l^2+2*l+7 < (l+1)^2+9 := by
  simp [Nat.pow_succ,Nat.add_mul,Nat.mul_add] <;> omega

theorem exponent_square (l j : Nat) : l^2+2*l*j+j^2 = (l+j)^2 := by
  simp only [Nat.pow_succ,Nat.pow_zero,Nat.one_mul,Nat.mul_add,Nat.add_mul]
  rw [Nat.mul_assoc 2 l j, Nat.mul_comm j l]
  omega

theorem low_rank_square (l j : Nat) (hj : 2 ≤ j) : (l+2)^2 ≤ (l+j)^2 := by
  exact Nat.pow_le_pow_left (by omega) 2

#print axioms high_minor03
#print axioms high_minor12
#print axioms high_exponent
#print axioms low_exponent
#print axioms exponent_square
#print axioms low_rank_square
end Rank3RadicalClosure10
