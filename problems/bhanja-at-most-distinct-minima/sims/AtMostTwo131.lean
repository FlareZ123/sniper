import Std

namespace AtMostTwo131

def hit (n h : Nat) (A : List Nat) (g : Nat) : Bool :=
  A.any fun a => A.any fun b => (List.range (h+1)).any fun i =>
    (i*a + (h-i)*b) % n == g

def hit2 (p h : Nat) (A : List (Nat × Nat)) (g : Nat × Nat) : Bool :=
  A.any fun a => A.any fun b => (List.range (h+1)).any fun i =>
    ((i*a.1 + (h-i)*b.1) % p, (i*a.2 + (h-i)*b.2) % p) == g

theorem c6 : hit 6 4 [0,1,3,4] 5 = false := by decide
theorem c8 : hit 8 3 [1,3,4,5,7] 0 = false := by decide
theorem c9 : hit 9 3 [0,1,2,4] 7 = false := by decide
theorem c11 : hit 11 4 [0,1,2,4] 9 = false := by decide
theorem c15 : hit 15 3 [0,1,2,5,7,10,12] 8 = false := by decide
theorem c3sq : hit2 3 4 [(0,0),(1,0),(2,0),(0,1)] (1,1) = false := by decide
theorem c25 : hit 25 3 [1,4,5,6,9,11,14,16,19,20,21,24] 0 = false := by decide
theorem c55 : hit 55 3 [1,2,4,5,7,8,9,10,11,13,14,16,17,18,20,26,28,31,32,34,36,40,43,44,49,52] 0 = false := by decide

theorem oddThree (j : Nat) (hj : 3 ≤ j) (ho : j % 2 = 1) :
    j ≤ 3*(2*j/5)+1 := by omega

theorem four (j : Nat) (hj : 3 ≤ j) : j ≤ 4*(j/3)+1 := by omega

theorem halfThree (j : Nat) (hj : 5 ≤ j) (h9 : j ≠ 9) :
    j ≤ 2*(3*(j/5)+1) := by omega

#print axioms c6
#print axioms c8
#print axioms c9
#print axioms c11
#print axioms c15
#print axioms c3sq
#print axioms c25
#print axioms c55
#print axioms oddThree
#print axioms four
#print axioms halfThree
end AtMostTwo131
