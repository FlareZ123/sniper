import Std
namespace PeckOuter68
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev Code := List Nat × (Nat × Nat)
def code : List Code := [
  ([0, 0], (1, 3)),
  ([0, 1], (1, 2)),
  ([1, 1], (3, 3)),
  ([1, 2], (2, 1)),
  ([1, 3], (2, 3)),
  ([2, 0], (1, 1)),
  ([2, 2], (3, 1)),
  ([2, 3], (2, 2)),
  ([3, 3], (3, 2)),
  ([0, 2, 0], (3, 1)),
  ([0, 2, 2], (4, 1)),
  ([0, 3, 0], (1, 3)),
  ([0, 3, 1], (3, 4)),
  ([0, 3, 2], (2, 3)),
  ([0, 3, 3], (2, 2)),
  ([1, 0, 2], (2, 1)),
  ([2, 1, 2], (3, 3)),
  ([2, 1, 3], (2, 4)),
  ([3, 0, 0], (1, 4)),
  ([3, 0, 1], (4, 2)),
  ([3, 0, 3], (3, 2)),
  ([3, 1, 0], (1, 1)),
  ([3, 2, 1], (1, 2)),
  ([3, 2, 2], (4, 4)),
  ([3, 2, 3], (4, 3)),
  ([0, 2, 1, 3], (4, 2)),
  ([0, 2, 3, 2], (2, 4)),
  ([0, 2, 3, 3], (2, 2)),
  ([1, 0, 0, 0], (5, 4)),
  ([1, 0, 1, 0], (4, 1)),
  ([1, 0, 1, 1], (5, 2)),
  ([1, 0, 3, 0], (1, 1)),
  ([1, 0, 3, 1], (3, 3)),
  ([2, 1, 0, 0], (4, 5)),
  ([2, 1, 0, 1], (1, 4)),
  ([2, 1, 0, 2], (3, 1)),
  ([2, 1, 0, 3], (3, 2)),
  ([2, 1, 1, 0], (5, 3)),
  ([2, 1, 1, 1], (4, 4)),
  ([2, 1, 1, 2], (2, 1)),
  ([2, 1, 1, 3], (3, 4)),
  ([3, 0, 2, 2], (5, 5)),
  ([3, 1, 1, 1], (4, 3)),
  ([3, 1, 1, 3], (3, 5)),
  ([3, 1, 2, 1], (1, 2)),
  ([3, 1, 2, 2], (2, 5)),
  ([3, 1, 2, 3], (2, 3)),
  ([3, 1, 3, 1], (1, 3)),
  ([3, 1, 3, 2], (5, 1)),
  ([3, 2, 0, 0], (1, 5)),
  ([0, 2, 1, 0, 0], (6, 1)),
  ([0, 2, 1, 1, 0], (5, 4)),
  ([0, 2, 1, 1, 1], (1, 2)),
  ([0, 2, 1, 1, 2], (4, 1)),
  ([0, 2, 1, 1, 3], (4, 5)),
  ([0, 2, 1, 2, 1], (5, 2)),
  ([0, 2, 1, 2, 2], (4, 4)),
  ([0, 2, 3, 0, 3], (4, 2)),
  ([0, 2, 3, 1, 0], (1, 1)),
  ([1, 0, 0, 1, 1], (5, 3)),
  ([1, 0, 0, 2, 2], (6, 4)),
  ([1, 0, 0, 2, 3], (6, 2)),
  ([1, 0, 0, 3, 0], (5, 1)),
  ([1, 0, 0, 3, 2], (2, 4)),
  ([1, 0, 0, 3, 3], (2, 6)),
  ([1, 0, 1, 2, 3], (6, 3)),
  ([1, 0, 1, 3, 1], (3, 3)),
  ([1, 0, 3, 2, 1], (1, 3)),
  ([1, 0, 3, 3, 0], (3, 4)),
  ([3, 0, 2, 0, 0], (1, 5)),
  ([3, 0, 2, 0, 2], (5, 6)),
  ([3, 1, 1, 0, 0], (4, 6)),
  ([3, 1, 1, 0, 1], (6, 5)),
  ([3, 1, 1, 0, 2], (3, 1)),
  ([3, 1, 1, 0, 3], (2, 3)),
  ([3, 1, 2, 0, 0], (1, 6)),
  ([3, 1, 3, 0, 2], (3, 6)),
  ([3, 1, 3, 0, 3], (2, 2)),
  ([3, 1, 3, 3, 3], (3, 2)),
  ([3, 2, 0, 1, 1], (6, 6)),
  ([3, 2, 0, 1, 2], (2, 5)),
  ([3, 2, 0, 2, 0], (5, 5)),
  ([3, 2, 0, 2, 2], (2, 1)),
  ([3, 2, 0, 2, 3], (4, 3)),
  ([3, 2, 0, 3, 0], (1, 4)),
  ([3, 2, 0, 3, 2], (3, 5))]
def valid (c : Code) : Bool :=
  let p := c.1
  let (a,b) := c.2
  let x := [0,1] ++ p.map (fun d => d / 2)
  let y := [0,1] ++ p.map (fun d => d % 2)
  p.all (fun d => d < 4) && (0 < a && a ≤ p.length+1) &&
    (0 < b && b ≤ p.length+1) &&
    x[a-1]? == x.getLast? && y[b-1]? == y.getLast?
def pref (p q : List Nat) : Bool := q.take p.length == p
def cover (t : Nat) : Bool :=
  (List.range (t+1)).all fun a => (List.range (t+1)).all fun b =>
    code.any fun c => c.1.length == t && c.2 == (a+1,b+1)
theorem table_valid : code.all valid = true := by decide
theorem table_count : code.length = 86 := by decide
theorem table_prefix_free : code.all (fun c => code.all (fun d => c == d || !pref c.1 d.1)) = true := by decide
theorem table_cover : ([2,3,4,5] : List Nat).all cover = true := by decide
theorem unused_base : 4^5 - (9*4^3+16*4^2+25*4+36) = 56 := by decide
theorem label_pool_square {a : Nat} (ha : 3≤a) :
  4*a*a+(a+1)*(a+1) ≤ a*a*a*a := by
  have h1 : a+1 ≤ 2*a := by omega
  have h2 : (a+1)*(a+1) ≤ 4*(a*a) := calc
    _ ≤ (2*a)*(2*a) := Nat.mul_le_mul h1 h1
    _ = _ := by simp [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm]
  have h3 : 8 ≤ a*a := by
    have h := Nat.mul_le_mul ha ha
    omega
  have h4 : 8*(a*a) ≤ (a*a)*(a*a) := Nat.mul_le_mul_right (a*a) h3
  calc
    _ = 4*(a*a)+(a+1)*(a+1) := by rw [Nat.mul_assoc]
    _ ≤ 4*(a*a)+4*(a*a) := Nat.add_le_add_left h2 _
    _ = 8*(a*a) := by omega
    _ ≤ (a*a)*(a*a) := h4
    _ = _ := by simp [Nat.mul_assoc]
#print axioms table_valid
#print axioms table_count
#print axioms table_prefix_free
#print axioms table_cover
#print axioms unused_base
#print axioms label_pool_square
end PeckOuter68
