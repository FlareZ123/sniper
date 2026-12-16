import Std

set_option maxHeartbeats 0

-- The two polynomial inequalities used for positivity of the inverse Hadamard transform.
theorem even_bound (N : Int) (h : N >= 141) :
    3 * (44*N+4) <= (N-4)*(N-4) := by
  have h0 : 0 <= (N-140)*N := Int.mul_nonneg (by omega) (by omega)
  grind

theorem odd_bound (N : Int) (h : N >= 170) :
    3 * (52*N-8) <= (N-6)*(N-6) := by
  have h0 : 0 <= (N-168)*N := Int.mul_nonneg (by omega) (by omega)
  grind

theorem hadamard (N x y z : Int) :
  (N+x+y+z)*(N+x+y+z)+(N+x-y-z)*(N+x-y-z)+
  (N-x+y-z)*(N-x+y-z)+(N-x-y+z)*(N-x-y+z) =
  4*(N*N+x*x+y*y+z*z) := by grind

theorem sum_bound (x y z : Int) :
    (x+y+z)*(x+y+z) <= 3*(x*x+y*y+z*z) := by
  have h1 : 0 <= (x-y)*(x-y) := by simpa [Int.pow_succ] using Int.sq_nonneg _
  have h2 : 0 <= (y-z)*(y-z) := by simpa [Int.pow_succ] using Int.sq_nonneg _
  have h3 : 0 <= (x-z)*(x-z) := by simpa [Int.pow_succ] using Int.sq_nonneg _
  grind

theorem even_gap (N : Int) :
    (11*N*N+24*N+40)-(11*(N-2)*(N-2)+24*(N-2)+40)=44*N+4 := by grind

theorem odd_gap1 (N : Int) :
    (9*N*N+22*N+30)-(9*(N-1)*(N-1)+20*(N-1)+37)=20*N+4 := by grind

theorem odd_gap3 (N : Int) :
    (9*N*N+20*N+37)-(9*(N-3)*(N-3)+22*(N-3)+30)=52*N-8 := by grind

-- Finite residue tables; integer polynomial residues depend only on inputs mod 8.
theorem mod8even : ∀ N C : Fin 8,
    N.val % 2 = 1 → C.val % 2 = 0 →
    (11*N.val*N.val+24*N.val+40+8-(4*C.val)%8)%8=3 := by decide +kernel

theorem mod8oddN : ∀ N C : Fin 8,
    C.val % 2 = 1 → N.val % 4 = C.val % 4 →
    (9*N.val*N.val+22*N.val+30+8-(2*C.val)%8)%8=3 := by decide +kernel

theorem mod8evenN : ∀ N C : Fin 8,
    C.val % 2 = 1 → (N.val+1)%4 = C.val%4 →
    (9*N.val*N.val+20*N.val+37+8-(2*C.val)%8)%8=3 := by decide +kernel

#print axioms even_bound
#print axioms odd_bound
#print axioms hadamard
#print axioms sum_bound
#print axioms even_gap
#print axioms odd_gap1
#print axioms odd_gap3
#print axioms mod8even
#print axioms mod8oddN
#print axioms mod8evenN
