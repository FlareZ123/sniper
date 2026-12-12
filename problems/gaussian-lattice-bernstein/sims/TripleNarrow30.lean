import Lean
open Lean Elab Tactic

def A0 (D u w : Int) := -2*u*D-4*w
def A1 (D v : Int) := D*(3*D+2*v)
def A2 (D u w : Int) := -3*u*D^2-2*w*D
def shiftedU (u t : Int) := u-3*t
def shiftedV (u v t : Int) := v-2*u*t+3*t^2
def shiftedW (u v w t : Int) := w-v*t+u*t^2-t^3
def B0 (E u v w t : Int) := A0 E (shiftedU u t) (shiftedW u v w t)
def B1 (E u v w t : Int) := t * B0 E u v w t + A1 E (shiftedV u v t)
def B2 (E u v w t : Int) := t^2 * B0 E u v w t + 2*t*A1 E (shiftedV u v t) + A2 E (shiftedU u t) (shiftedW u v w t)
def P (D E u v w t : Int) := A1 D v * B2 E u v w t - A2 D u w * B1 E u v w t
def Q (D E u v w t : Int) := A1 D v * (-(shiftedU u t)*E-2*shiftedW u v w t) - (-u*D-2*w)*B1 E u v w t

theorem pair_sum_product (a b c : Int) : (a+b)*(a+c)*(b+c) = (a+b+c)*(a*b+a*c+b*c)-a*b*c := by grind

theorem P_constant (D E u v w : Int) : P D E u v w 0 = -6*D*E*(D-E)*(w-u*v) := by simp [P,B2,B1,B0,A0,A1,A2,shiftedU,shiftedV,shiftedW]; grind

theorem Q_constant (D E u v w : Int) : Q D E u v w 0 = -(D-E)*(3*D*E*u+(6*(D+E)+4*v)*w) := by simp [Q,B1,B0,A0,A1,shiftedU,shiftedV,shiftedW]; grind

theorem Q_double (D E u v w t : Int) : 2*Q D E u v w t = A1 D v * B0 E u v w t - A0 D u w * B1 E u v w t := by simp [Q,B0,A0]; grind

def C0half (E u v t : Int) := 3*E+2*v-2*u*t+2*t^2
def C1 (E u v w t : Int) := B0 E u v w t + 2*E*(-2*u+3*t)
def C2 (E u v w t : Int) := t*B0 E u v w t + 2*A1 E (shiftedV u v t) + 9*E^2 + 2*E*(v-u*t+t^2)
def PU (D E u v w t : Int) := A1 D v * C2 E u v w t - A2 D u w * C1 E u v w t
def QU (D E u v w t : Int) := A1 D v * C0half E u v t - (-u*D-2*w)*C1 E u v w t

theorem P_diff (D E u v w t : Int) : P D E u v w t - P D E u v w 0 = t*PU D E u v w t := by
  simp [P,PU,C1,C2,B0,B1,B2,A0,A1,A2,shiftedU,shiftedV,shiftedW]; grind

theorem Q_diff (D E u v w t : Int) : Q D E u v w t - Q D E u v w 0 = t*QU D E u v w t := by
  simp [Q,QU,C0half,C1,B0,B1,A0,A1,shiftedU,shiftedV,shiftedW]; grind

theorem A1_odd (D v : Int) (hD : D % 2 = 1) : A1 D v % 2 = 1 := by
  simp [A1, Int.mul_emod, Int.add_emod, hD]
theorem B0_even (E u v w t : Int) : B0 E u v w t % 2 = 0 := by
  simp [B0, A0, Int.mul_emod, Int.sub_emod]
theorem C1_even (E u v w t : Int) : C1 E u v w t % 2 = 0 := by
  simp [C1, Int.add_emod, Int.mul_emod, B0_even]
theorem C2_odd (E u v w t : Int) (hE : E % 2 = 1) : C2 E u v w t % 2 = 1 := by
  have h : E^2 = E*E := by grind
  simp [C2, Int.add_emod, Int.mul_emod, B0_even, h, hE]
theorem C0half_odd (E u v t : Int) (hE : E % 2 = 1) : C0half E u v t % 2 = 1 := by
  simp [C0half, Int.add_emod, Int.sub_emod, Int.mul_emod, hE]
theorem PU_odd (D E u v w t : Int) (hD : D % 2 = 1) (hE : E % 2 = 1) : PU D E u v w t % 2 = 1 := by
  simp [PU, Int.sub_emod, Int.mul_emod, A1_odd D v hD, C1_even, C2_odd E u v w t hE]
theorem QU_odd (D E u v w t : Int) (hD : D % 2 = 1) (hE : E % 2 = 1) : QU D E u v w t % 2 = 1 := by
  simp [QU, Int.sub_emod, Int.mul_emod, A1_odd D v hD, C1_even, C0half_odd E u v t hE]

#print axioms pair_sum_product
#print axioms P_constant
#print axioms Q_constant
#print axioms Q_double
#print axioms P_diff
#print axioms Q_diff
#print axioms PU_odd
#print axioms QU_odd
