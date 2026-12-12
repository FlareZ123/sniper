import Std
namespace OddCyclicAlignment30

-- The two exceptional factor ratios at the prime 3.
theorem tau_three_step (a : Nat) (ha : 1 <= a) : (a+2)^2 <= 3*(a+1)^2 := by
  obtain ⟨x,hx⟩ : ∃ x : Nat, a=1+x := ⟨a-1,by omega⟩
  subst a
  grind

theorem theta_three_step (a : Nat) (ha : 1 <= a) : (3+4*(a+1))^2 <= 3*(3+4*a)^2 := by
  obtain ⟨x,hx⟩ : ∃ x : Nat, a=1+x := ⟨a-1,by omega⟩
  subst a
  grind

theorem theta_three (a : Nat) (ha : 1 <= a) : (3+4*a)^2 <= 49*3^(a-1) := by
  induction a with
  | zero => omega
  | succ a ih =>
    by_cases h : a=0
    · subst a; decide
    · have hpos : 1<=a := by omega
      have h := theta_three_step a hpos
      have hpow : a+1-1=(a-1)+1 := by omega
      rw [hpow,Nat.pow_succ]
      have hi := ih hpos
      have hi3 := Nat.mul_le_mul_right 3 hi
      grind

theorem tau_three (a : Nat) (ha : 1 <= a) : (a+1)^2 <= 4*3^(a-1) := by
  induction a with
  | zero => omega
  | succ a ih =>
    by_cases h : a=0
    · subst a; decide
    · have hpos : 1<=a := by omega
      have h := tau_three_step a hpos
      have hpow : a+1-1=(a-1)+1 := by omega
      rw [hpow,Nat.pow_succ]
      have hi := ih hpos
      have hi3 := Nat.mul_le_mul_right 3 hi
      grind

-- Squared rational bounds avoiding formal real square roots.
theorem ramanujan_constants :
    49*400 < 729*27 ∧ 25<27 ∧ 31^2<36*27 ∧ 100<49*3 := by
  decide

-- m>=49: strict quadratic and cubic product margins.
theorem low_binomial (m : Nat) (hm : 49 <= m) :
    4*(m-2)*(m-3)>3*m^2 := by
  obtain ⟨x,hx⟩ : ∃ x : Nat, m=49+x := ⟨m-49,by omega⟩
  subst m
  have h1 : 49+x-2=47+x := by omega
  have h2 : 49+x-3=46+x := by omega
  rw [h1,h2]
  grind

theorem middle_binomial (m : Nat) (hm : 49 <= m) :
    4*(m-2)*(m-3)*(m-4)>3*m^3 := by
  obtain ⟨x,hx⟩ : ∃ x : Nat, m=49+x := ⟨m-49,by omega⟩
  subst m
  have h1 : 49+x-2=47+x := by omega
  have h2 : 49+x-3=46+x := by omega
  have h3 : 49+x-4=45+x := by omega
  rw [h1,h2,h3]
  grind

theorem first_high_constant : 2401*32 > 7*10368 := by decide

theorem digit_high_constant (m : Nat) (hm : 51 <= m) :
    80*m^2 > 1152*(m+1) := by
  obtain ⟨x,hx⟩ : ∃ x : Nat, m=51+x := ⟨m-51,by omega⟩
  subst m
  grind

theorem threshold_implies_linear (p : Nat) (hp : 3<=p) :
    (16*p)^3 <= 1600*p^4 := by
  have h : 4096 <= 1600*p := by omega
  have h' := Nat.mul_le_mul_right (p^3) h
  grind

-- Exact p=3, q=27 terminal fibers.
def triangle (t e : Nat) : Nat :=
  ((List.range 17).filter (fun j => (j+1)%3 != 0 && (t+27-((j+1)*e)%27)%27<=17-(j+1))).length

theorem terminal_triangles :
    [triangle 4 5,triangle 4 14,triangle 4 23]=[4,3,5] ∧
    [triangle 13 5,triangle 13 14,triangle 13 23]=[5,3,4] ∧
    [triangle 22 5,triangle 22 14,triangle 22 23]=[3,6,3] := by decide

def countIndices (f d : Nat) : Nat :=
  ((List.range 26).filter (fun j => (j+1)%3 != 0 && f*d*(j+1)<=44)).length

theorem terminal_error :
    6*countIndices 1 5+30*countIndices 1 25+3*countIndices 3 1+
    18*countIndices 3 5+9*countIndices 9 1+27*countIndices 27 1=186 := by decide

-- Stationary hinge sum algebra: the linear slope cancellation.
theorem hinge_slope_gap (A B h L : Int) :
    (-L*A+(h-L)*B)-(-(L+1)*A+(h-L-1)*B)=A+B := by grind

theorem hinge_stationary_sum (A B h J : Int)
    (hstat : A*J=B*(h-J)) :
    A*J*(J+1)+B*(h-J)*(h-J-1)=h*(A*J) := by
  have h1 : B*(h-J)*(h-J-1)=(A*J)*(h-J-1) := by rw [← hstat]
  rw [h1]
  grind

theorem stationary_u (p h s D J delta : Int)
    (hstat : h*s=(D-1)*J) :
    p*h*s+p*J+delta=p*D*J+delta := by
  calc
    p*h*s+p*J+delta = p*(h*s)+p*J+delta := by grind
    _ = p*((D-1)*J)+p*J+delta := by rw [hstat]
    _ = p*D*J+delta := by grind

theorem hinge_stationary_negative (p h C D H : Int)
    (hp : 0<p) (hh : 0<h) (hC : 0<C) (hD : 1<D)
    (eq : 2*(D-1)*H = -(p*h*h*C*D)) : H<0 := by
  have hd : 0<D := by omega
  have hl : 0<2*(D-1) := by omega
  have hph : 0<p*h := Int.mul_pos hp hh
  have hphh : 0<p*h*h := Int.mul_pos hph hh
  have hphhc : 0<p*h*h*C := Int.mul_pos hphh hC
  have hright : 0<p*h*h*C*D := Int.mul_pos hphhc hd
  by_cases hn : H < 0
  · exact hn
  · have hn' : 0<=H := by omega
    have hnon := Int.mul_nonneg (show 0<=2*(D-1) by omega) hn'
    omega

-- The square-divisor truncation argument is independent of the scalar's size bound.
theorem scalar_truncation (p d P k : Nat) (hpd : p<=d) (hd : d*d<=P-1)
    (hk : k<2*p*d) : k<2*P := by
  have h1 := Nat.mul_le_mul_right d hpd
  have h2 := Nat.mul_le_mul_left 2 h1
  have h3 := Nat.mul_le_mul_left 2 hd
  grind

#print axioms tau_three_step
#print axioms theta_three_step
#print axioms theta_three
#print axioms tau_three
#print axioms ramanujan_constants
#print axioms low_binomial
#print axioms middle_binomial
#print axioms first_high_constant
#print axioms digit_high_constant
#print axioms threshold_implies_linear
#print axioms terminal_triangles
#print axioms terminal_error
#print axioms hinge_slope_gap
#print axioms hinge_stationary_sum
#print axioms stationary_u
#print axioms hinge_stationary_negative
#print axioms scalar_truncation
end OddCyclicAlignment30
