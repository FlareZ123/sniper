import Lean

namespace Q8ParityExcess

theorem coordinate_balance (M a b E : Int)
    (hm : M = a + b) (he : E = 8*a + b - 256)
    (hp : 2*a - b <= 3*E) : 18*a + 4*M >= 768 := by
  omega

theorem tail_min (z t : Int) (ht0 : 0 <= t) (ht1 : t <= 1)
    (h8 : 2*z + 9*t >= 18) : z + t >= 6 := by
  omega

theorem maximum_coverage (M c x y z t : Int)
    (hm : M = c+x+y+z+t) (ht0 : 0 <= t) (ht1 : t <= 1)
    (h4 : 6*x+5*y >= 252) (h8 : 2*z+9*t >= 18)
    (hp : y+z+t <= 3*(9*M-512-(c-2)-(8*c+3*x-72))) :
    c <= M-55 := by
  omega

theorem energy_floor (t : Nat) (ht : t <= 9) (ho : t % 2 = 1) :
    4*t + 2*(t*(t-1)+(9-t)*(8-t)) >= 84 := by
  have h : t = 1 ∨ t = 3 ∨ t = 5 ∨ t = 7 ∨ t = 9 := by omega
  rcases h with h | h | h | h | h <;> subst t <;> decide

theorem q62 (Q F tau : Int) (h : 8*Q = 636+F+16*tau)
    (hf : F >= 84) (ht : tau >= 0) : Q >= 90 := by
  omega

theorem q63 (Q F tau : Int) (h : 8*Q = 571+F+16*tau)
    (hf : F >= 45) (ht : tau >= 0) (hm : Q % 4 = 3) : Q >= 79 := by
  omega

theorem high_excess62 (n1 n2 n3 n4 n5 : Nat)
    (hE : n1+2*n2+3*n3+4*n4+5*n5 = 46)
    (hQ : n1+4*n2+9*n3+16*n4+25*n5 >= 90)
    (hp : 3*n1+5*n3+7*n5 >= 62) : n3+n4+n5 >= 2 := by
  omega

theorem hist61 (n1 n2 n3 n4 : Nat)
    (hE : n1+2*n2+3*n3+4*n4 = 37)
    (hQ : n1+4*n2+9*n3+16*n4 >= 105)
    (hp : 3*n1+5*n3 >= 61) :
    (n1=1 ∧ n2=0 ∧ n3=12 ∧ n4=0) ∨
    (n1=2 ∧ n2=1 ∧ n3=11 ∧ n4=0) := by
  have hs : n2+n4 <= 1 := by omega
  have h : (n2=0 ∧ n4=0) ∨ (n2=1 ∧ n4=0) ∨ (n2=0 ∧ n4=1) := by omega
  rcases h with h | h | h <;> omega

#print axioms coordinate_balance
#print axioms maximum_coverage
#print axioms energy_floor
#print axioms q62
#print axioms q63
#print axioms high_excess62
#print axioms hist61

end Q8ParityExcess
