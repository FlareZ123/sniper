import Std
namespace GohTwicePrime15

def V (p : Nat) := List.range (2*p)
def B (p b x : Nat) : Bool := x%p < b
def C (p l c x : Nat) : Bool := l ≤ x%p && x%p < l+c
def S (p b l c z : Nat) : Bool := (V p).any fun x => B p b x && (V p).any fun y => (B p b y || C p l c y) && (x+y)%(2*p)==z
def degree (p b l c x : Nat) : Nat := ((V p).filter fun y => C p l c y && x != y && !(S p b l c ((x+y)%(2*p)))).length

theorem witness58 : ((V 29).filter (B 29 4)).length=8 ∧ ((V 29).filter (C 29 9 6)).length=12 ∧
  ((V 29).filter (S 29 4 9 6)).length=32 ∧ ((V 29).filter fun x => B 29 4 x && C 29 9 6 x).length=0 ∧
  ((V 29).filter (C 29 9 6)).all (fun x => degree 29 4 9 6 x == 11)=true := by decide

theorem witness62 : ((V 31).filter (B 31 5)).length=10 ∧ ((V 31).filter (C 31 10 6)).length=12 ∧
  ((V 31).filter (S 31 5 10 6)).length=38 ∧ ((V 31).filter fun x => B 31 5 x && C 31 10 6 x).length=0 ∧
  ((V 31).filter (C 31 10 6)).all (fun x => degree 31 5 10 6 x == 11)=true := by decide

-- A core removal cannot delete a vertex of a fixed high-minimum-degree
-- induced subset. This numerical bridge is iterated by the complement DFS.
theorem core_safe (d degreeSub degreePool : Nat)
  (hsub : d≤degreeSub) (hmono : degreeSub≤degreePool) : d≤degreePool := by omega

-- Product inequality used to select an overlapping direction, with real
-- representation counts replaced by their caps at k.
theorem collision_product (x y k : Nat) : k*min k x + k*min k y ≤ x*y+k*k := by
  by_cases hx : k≤x
  · by_cases hy : k≤y
    · rw [Nat.min_eq_left hx,Nat.min_eq_left hy]
      have H : k*k≤x*y := Nat.mul_le_mul hx hy
      omega
    · have h : y≤k := by omega
      rw [Nat.min_eq_left hx,Nat.min_eq_right h]
      have H : k*y≤x*y := Nat.mul_le_mul_right y hx
      omega
  · have h : x≤k := by omega
    by_cases hy : k≤y
    · rw [Nat.min_eq_right h,Nat.min_eq_left hy]
      have H : k*x≤x*y := by rw [Nat.mul_comm k x]; exact Nat.mul_le_mul_left x hy
      omega
    · have h' : y≤k := by omega
      rw [Nat.min_eq_right h,Nat.min_eq_right h']
      have H : k*(k-y)≥x*(k-y) := Nat.mul_le_mul_right _ h
      have H1 : k*(k-y)+k*y=k*k := by rw [←Nat.mul_add]; congr 1; omega
      have H2 : x*(k-y)+x*y=x*k := by rw [←Nat.mul_add]; congr 1; omega
      rw [Nat.mul_comm x k] at H2
      omega

#print axioms witness58
#print axioms witness62
#print axioms core_safe
#print axioms collision_product
end GohTwicePrime15
