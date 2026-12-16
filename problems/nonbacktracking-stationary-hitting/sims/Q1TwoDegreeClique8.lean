import Std

namespace TwoDegreeClique8

def poly (p u r : Rat) : Rat :=
  p^4*r+3*p^3*r^2*u-5*p^3*r+2*p^2*r^3*u^2+p^2*r^2*u^2-7*p^2*r^2*u-p^2*r*u+6*p^2*r+p^2*u+p*r^3*u^3-p*r^2*u^2-2*p*r*u-2*p*u+2*p+r^2*u^3-2*r*u^2+2*u

def f0 (P U : Rat) := P^4+3*P^3*U+6*P^3+3*P^2*U^2+17*P^2*U+14*P^2+P*U^3+14*P*U^2+29*P*U+14*P+3*U^3+17*U^2+15*U+5
def f1 (P U : Rat) := P^4+6*P^3*U+9*P^3+8*P^2*U^2+37*P^2*U+29*P^2+3*P*U^3+39*P*U^2+79*P*U+39*P+8*U^3+50*U^2+60*U+18
def f2 (P U : Rat) := 3*P^3*U+3*P^3+7*P^2*U^2+25*P^2*U+18*P^2+3*P*U^3+36*P*U^2+71*P*U+38*P+7*U^3+47*U^2+69*U+29
def f3 (P U : Rat) := 2*P^2*U^2+4*P^2*U+2*P^2+P*U^3+11*P*U^2+19*P*U+9*P+2*U^3+14*U^2+22*U+10

set_option maxHeartbeats 1000000 in
theorem shifted (P U R : Rat) : poly (P+2) (U+1) (R+1) = f0 P U + R*f1 P U + R^2*f2 P U + R^3*f3 P U := by
  unfold poly f0 f1 f2 f3
  grind

-- All shifted coefficients are nonnegative, with a strictly positive constant.
set_option maxHeartbeats 1000000 in
theorem pos_f0 (P U : Rat) (hP : 0 <= P) (hU : 0 <= U) : 0 < f0 P U := by
  have h : 0 <= (P^4+3*P^3*U+6*P^3+3*P^2*U^2+17*P^2*U+14*P^2+P*U^3+14*P*U^2+29*P*U+14*P+3*U^3+17*U^2+15*U) := (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.pow_nonneg (n:=4) hP) (Rat.mul_nonneg (Rat.mul_nonneg (by decide : 0 <= (3:Rat)) (Rat.pow_nonneg (n:=3) hP)) hU)) (Rat.mul_nonneg (by decide : 0 <= (6:Rat)) (Rat.pow_nonneg (n:=3) hP))) (Rat.mul_nonneg (Rat.mul_nonneg (by decide : 0 <= (3:Rat)) (Rat.pow_nonneg (n:=2) hP)) (Rat.pow_nonneg (n:=2) hU))) (Rat.mul_nonneg (Rat.mul_nonneg (by decide : 0 <= (17:Rat)) (Rat.pow_nonneg (n:=2) hP)) hU)) (Rat.mul_nonneg (by decide : 0 <= (14:Rat)) (Rat.pow_nonneg (n:=2) hP))) (Rat.mul_nonneg hP (Rat.pow_nonneg (n:=3) hU))) (Rat.mul_nonneg (Rat.mul_nonneg (by decide : 0 <= (14:Rat)) hP) (Rat.pow_nonneg (n:=2) hU))) (Rat.mul_nonneg (Rat.mul_nonneg (by decide : 0 <= (29:Rat)) hP) hU)) (Rat.mul_nonneg (by decide : 0 <= (14:Rat)) hP)) (Rat.mul_nonneg (by decide : 0 <= (3:Rat)) (Rat.pow_nonneg (n:=3) hU))) (Rat.mul_nonneg (by decide : 0 <= (17:Rat)) (Rat.pow_nonneg (n:=2) hU))) (Rat.mul_nonneg (by decide : 0 <= (15:Rat)) hU))
  unfold f0
  grind
set_option maxHeartbeats 1000000 in
theorem pos_f1 (P U : Rat) (hP : 0 <= P) (hU : 0 <= U) : 0 < f1 P U := by
  have h : 0 <= (P^4+6*P^3*U+9*P^3+8*P^2*U^2+37*P^2*U+29*P^2+3*P*U^3+39*P*U^2+79*P*U+39*P+8*U^3+50*U^2+60*U) := (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.pow_nonneg (n:=4) hP) (Rat.mul_nonneg (Rat.mul_nonneg (by decide : 0 <= (6:Rat)) (Rat.pow_nonneg (n:=3) hP)) hU)) (Rat.mul_nonneg (by decide : 0 <= (9:Rat)) (Rat.pow_nonneg (n:=3) hP))) (Rat.mul_nonneg (Rat.mul_nonneg (by decide : 0 <= (8:Rat)) (Rat.pow_nonneg (n:=2) hP)) (Rat.pow_nonneg (n:=2) hU))) (Rat.mul_nonneg (Rat.mul_nonneg (by decide : 0 <= (37:Rat)) (Rat.pow_nonneg (n:=2) hP)) hU)) (Rat.mul_nonneg (by decide : 0 <= (29:Rat)) (Rat.pow_nonneg (n:=2) hP))) (Rat.mul_nonneg (Rat.mul_nonneg (by decide : 0 <= (3:Rat)) hP) (Rat.pow_nonneg (n:=3) hU))) (Rat.mul_nonneg (Rat.mul_nonneg (by decide : 0 <= (39:Rat)) hP) (Rat.pow_nonneg (n:=2) hU))) (Rat.mul_nonneg (Rat.mul_nonneg (by decide : 0 <= (79:Rat)) hP) hU)) (Rat.mul_nonneg (by decide : 0 <= (39:Rat)) hP)) (Rat.mul_nonneg (by decide : 0 <= (8:Rat)) (Rat.pow_nonneg (n:=3) hU))) (Rat.mul_nonneg (by decide : 0 <= (50:Rat)) (Rat.pow_nonneg (n:=2) hU))) (Rat.mul_nonneg (by decide : 0 <= (60:Rat)) hU))
  unfold f1
  grind
set_option maxHeartbeats 1000000 in
theorem pos_f2 (P U : Rat) (hP : 0 <= P) (hU : 0 <= U) : 0 < f2 P U := by
  have h : 0 <= (3*P^3*U+3*P^3+7*P^2*U^2+25*P^2*U+18*P^2+3*P*U^3+36*P*U^2+71*P*U+38*P+7*U^3+47*U^2+69*U) := (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide : 0 <= (3:Rat)) (Rat.pow_nonneg (n:=3) hP)) hU) (Rat.mul_nonneg (by decide : 0 <= (3:Rat)) (Rat.pow_nonneg (n:=3) hP))) (Rat.mul_nonneg (Rat.mul_nonneg (by decide : 0 <= (7:Rat)) (Rat.pow_nonneg (n:=2) hP)) (Rat.pow_nonneg (n:=2) hU))) (Rat.mul_nonneg (Rat.mul_nonneg (by decide : 0 <= (25:Rat)) (Rat.pow_nonneg (n:=2) hP)) hU)) (Rat.mul_nonneg (by decide : 0 <= (18:Rat)) (Rat.pow_nonneg (n:=2) hP))) (Rat.mul_nonneg (Rat.mul_nonneg (by decide : 0 <= (3:Rat)) hP) (Rat.pow_nonneg (n:=3) hU))) (Rat.mul_nonneg (Rat.mul_nonneg (by decide : 0 <= (36:Rat)) hP) (Rat.pow_nonneg (n:=2) hU))) (Rat.mul_nonneg (Rat.mul_nonneg (by decide : 0 <= (71:Rat)) hP) hU)) (Rat.mul_nonneg (by decide : 0 <= (38:Rat)) hP)) (Rat.mul_nonneg (by decide : 0 <= (7:Rat)) (Rat.pow_nonneg (n:=3) hU))) (Rat.mul_nonneg (by decide : 0 <= (47:Rat)) (Rat.pow_nonneg (n:=2) hU))) (Rat.mul_nonneg (by decide : 0 <= (69:Rat)) hU))
  unfold f2
  grind
set_option maxHeartbeats 1000000 in
theorem pos_f3 (P U : Rat) (hP : 0 <= P) (hU : 0 <= U) : 0 < f3 P U := by
  have h : 0 <= (2*P^2*U^2+4*P^2*U+2*P^2+P*U^3+11*P*U^2+19*P*U+9*P+2*U^3+14*U^2+22*U) := (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.add_nonneg (Rat.mul_nonneg (Rat.mul_nonneg (by decide : 0 <= (2:Rat)) (Rat.pow_nonneg (n:=2) hP)) (Rat.pow_nonneg (n:=2) hU)) (Rat.mul_nonneg (Rat.mul_nonneg (by decide : 0 <= (4:Rat)) (Rat.pow_nonneg (n:=2) hP)) hU)) (Rat.mul_nonneg (by decide : 0 <= (2:Rat)) (Rat.pow_nonneg (n:=2) hP))) (Rat.mul_nonneg hP (Rat.pow_nonneg (n:=3) hU))) (Rat.mul_nonneg (Rat.mul_nonneg (by decide : 0 <= (11:Rat)) hP) (Rat.pow_nonneg (n:=2) hU))) (Rat.mul_nonneg (Rat.mul_nonneg (by decide : 0 <= (19:Rat)) hP) hU)) (Rat.mul_nonneg (by decide : 0 <= (9:Rat)) hP)) (Rat.mul_nonneg (by decide : 0 <= (2:Rat)) (Rat.pow_nonneg (n:=3) hU))) (Rat.mul_nonneg (by decide : 0 <= (14:Rat)) (Rat.pow_nonneg (n:=2) hU))) (Rat.mul_nonneg (by decide : 0 <= (22:Rat)) hU))
  unfold f3
  grind
  
#print axioms shifted
#print axioms pos_f0
#print axioms pos_f1
#print axioms pos_f2
#print axioms pos_f3

theorem positive (p u r : Rat) (hp : 2 <= p) (hu : 1 <= u) (hr : 1 <= r) : 0 < poly p u r := by
  have hP : 0 <= p-2 := by grind
  have hU : 0 <= u-1 := by grind
  have hR : 0 <= r-1 := by grind
  have h0 := pos_f0 (p-2) (u-1) hP hU
  have h1 := pos_f1 (p-2) (u-1) hP hU
  have h2 := pos_f2 (p-2) (u-1) hP hU
  have h3 := pos_f3 (p-2) (u-1) hP hU
  have h1' := Rat.mul_nonneg hR (Rat.le_of_lt h1)
  have h2' := Rat.mul_nonneg (Rat.pow_nonneg (n:=2) hR) (Rat.le_of_lt h2)
  have h3' := Rat.mul_nonneg (Rat.pow_nonneg (n:=3) hR) (Rat.le_of_lt h3)
  have h := shifted (p-2) (u-1) (r-1)
  have heq : p-2+2=p := by grind
  have heq2 : u-1+1=u := by grind
  have heq3 : r-1+1=r := by grind
  rw [heq,heq2,heq3] at h
  grind
#print axioms positive
end TwoDegreeClique8
