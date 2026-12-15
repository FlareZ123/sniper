import Std

namespace TriangularGap147

-- Arithmetic checks; algebraic and group arguments are in the manuscript.
def U24 (s t : Int) := 6*(s+1)*t*(t+1)-2*s*(s+1)*(s-1)
def M24 (t : Int) := 4*t*(t+1)*(t+2)

theorem u_increment (s t : Int) :
    U24 (s+1) t - U24 s t = 6*(t*(t+1)-s*(s+1)) := by
  unfold U24
  grind

theorem u_second_gap (t : Int) :
    M24 t - U24 (t-2) t = 12*(3*t-1) := by
  unfold U24 M24
  grind

theorem u_second_gap_sufficient (t : Int) (ht : 2 <= t) :
    U24 (t-2) t <= M24 t - 24*(t-1) := by
  have h := u_second_gap t
  omega

theorem full_tail_gap (t : Int) :
    t*(t+1)*(t+2) - (t-1)*t*(t+1) - 3*(t-1)*t - 6 = 6*(t-1) := by
  grind

theorem tail_bound (c s : Nat) (h : c <= s) : c*(c+1) <= c*(s+1) := by
  exact Nat.mul_le_mul_left c (by omega)

theorem triangular_index_cap (q : Nat) (h : 1 <= q) :
    2*(2*q+10) < (q+4)*(q+5) := by
  simp [Nat.add_mul, Nat.mul_add]
  omega

theorem budget_increment (q a : Nat) :
    (q+1)*(q+1)+6*(q+1)+a = q*q+6*q+a+(2*q+7) := by
  simp [Nat.add_mul, Nat.mul_add]
  omega

theorem cross_triangular_increment (t : Nat) (h : 1 <= t) :
    (t+1)+1 <= 2*t+1 := by omega

theorem same_triangle_increment (t u : Nat) (h : u < t) :
    (u+1)+(u+2) <= 2*t+1 := by omega

def T (t : Nat) := t*(t+1)/2
def C (t : Nat) := t*(t+1)*(t+2)/6
def ti (b : Nat) : Nat := (List.range (b+1)).foldl (fun t u => if T u <= b then u else t) 0
def M (b : Nat) : Nat := C (ti b)+T (b-T (ti b))

theorem small_macaulay : (List.range 13).map M =
    [0,1,2,4,5,7,10,11,13,16,20,21,23] := by decide

theorem base_budget_table :
    M 9 < 1+6+11 ∧ M 10 = 1+6+13 ∧ M 10 < 1+6+14 ∧
    M 11 < 1+6+16 ∧ M 12 < 1+6+18 ∧ M 12 < 4+12+13 := by decide

theorem triangular_actor_ten : C 4 - 4 + 1 = 17 ∧ M 9 < 18 := by decide

#print axioms u_increment
#print axioms u_second_gap
#print axioms u_second_gap_sufficient
#print axioms full_tail_gap
#print axioms tail_bound
#print axioms triangular_index_cap
#print axioms budget_increment
#print axioms cross_triangular_increment
#print axioms same_triangle_increment
#print axioms small_macaulay
#print axioms base_budget_table
#print axioms triangular_actor_ten
end TriangularGap147
