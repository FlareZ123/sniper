import Std
set_option autoImplicit false
namespace Q1TwinGadget82

-- The denominator-minus-numerator inequality, cleared by d*(k+r-1).
def gap (k r d : Int) : Int :=
  k*(k-2)*(k+2*r-1)*d*d +
  ((k+r-1)*(r*r+1-k*(k+r-1)))*d + (k+r-1)*(k+r-1)

theorem gap_shift (k r d : Int) :
    gap k r d =
      k*(k-2)*(k+2*r-1)*(d-1)*(d-1) +
      ((k-3)*(k-3)*(k-3) + (2*r+5)*(k-3)*(k-3) +
       (6*r+7)*(k-3) + r*r*(r-1)+r+2)*(d-1) + r*(r-1)*(r+1) := by
  unfold gap
  grind

theorem gap_pos (k r d : Int) (hk : 3 <= k) (hr : 2 <= r) (hd : 1 <= d) :
    0 < gap k r d := by
  rw [gap_shift]
  have h1 : 0 <= k*(k-2)*(k+2*r-1)*(d-1)*(d-1) := by
    apply Int.mul_nonneg
    apply Int.mul_nonneg
    apply Int.mul_nonneg
    apply Int.mul_nonneg <;> omega
    omega
    omega
    omega
  have hy : 0 <= k-3 := by omega
  have hz : 0 <= r*r*(r-1) := by
    exact Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have h2a : 0 <= (k-3)*(k-3)*(k-3) := Int.mul_nonneg (Int.mul_nonneg hy hy) hy
  have h2b : 0 <= (2*r+5)*(k-3)*(k-3) := Int.mul_nonneg (Int.mul_nonneg (by omega) hy) hy
  have h2c : 0 <= (6*r+7)*(k-3) := Int.mul_nonneg (by omega) hy
  have h2 : 0 <= ((k-3)*(k-3)*(k-3) + (2*r+5)*(k-3)*(k-3) +
       (6*r+7)*(k-3) + r*r*(r-1)+r+2)*(d-1) := Int.mul_nonneg (by omega) (by omega)
  have h3 : 0 < r*(r-1)*(r+1) := Int.mul_pos (Int.mul_pos (by omega) (by omega)) (by omega)
  omega

theorem two_clique_exclusion (r d N : Int) (hr : 2 <= r) (hd : 1 <= d)
    (hN : r <= N)
    (heq : N*d*(r-1)*(2*r+1)=r*(r+1)*(d*r-1)) :
    r=2 ∧ N=2 ∧ d=3 := by
  have hpos : 0 < d*(r-1)*(2*r+1) := Int.mul_pos (Int.mul_pos (by omega) (by omega)) (by omega)
  have hle : r*(d*(r-1)*(2*r+1)) <= N*(d*(r-1)*(2*r+1)) :=
    Int.mul_le_mul_of_nonneg_right hN (Int.le_of_lt hpos)
  have hbound : d*(r*r-2*r-1)+(r+1) <= 0 := by
    have h' : r*(d*(r-1)*(2*r+1)) <= r*((r+1)*(d*r-1)) := by grind
    have h'' : d*(r-1)*(2*r+1) <= (r+1)*(d*r-1) := by
      exact (Int.mul_le_mul_left (by omega : 0<r)).mp h'
    grind
  have hr2 : r=2 := by
    by_cases h : r=2
    · exact h
    have hr3 : 3 <= r := by omega
    have hp : 0 <= r*(r-3) := Int.mul_nonneg (by omega) (by omega)
    have hp' : 0 < r*r-2*r-1 := by
      have hh : r*r-2*r-1 = r*(r-3)+r-1 := by grind
      omega
    have hh := Int.mul_pos (by omega : 0<d) hp'
    omega
  subst r
  have heq' : 5*N*d=12*d-6 := by grind
  have hN2 : N=2 := by
    by_cases h : N=2
    · exact h
    have hn3 : 3 <= N := by omega
    have h' := Int.mul_le_mul_of_nonneg_right hn3 (by omega : 0<=5*d)
    grind
  subst N
  have hd3 : d=3 := by grind
  exact ⟨rfl,rfl,hd3⟩

-- Direct first-hit equations for the exceptional graph, target a low-degree vertex.
theorem direct_return (A B C D E F H : Rat)
    (hA : 5*A=5+D+4*F) (hB : B=1+C) (hC : 5*C=5+4*F)
    (hD : 2*D=2+C) (hE : 5*E=5+D+3*F)
    (hF : 2*F=2+H+E) (hH : H=1+E) : A=9 ∧ B=9 := by
  grind

theorem exceptional_leverages :
    (2*(3:Rat)/(2*3+2*2) = 2/3-1/15) ∧
    ((7-3*(3:Rat)/5)/12 = 1/6+1/3-1/15) := by grind

#print axioms gap_shift
#print axioms gap_pos
#print axioms two_clique_exclusion
#print axioms direct_return
#print axioms exceptional_leverages
end Q1TwinGadget82
