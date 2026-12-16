import Std

/- Arithmetic cores for the repeated-block resonance exclusion. Analytic
   remainders and rational polynomial lattice inference are written proofs. -/
namespace DesaiRepeatedResonanceAgent2

-- The leading combination, multiplied by 768.
theorem leading_combination :
    -(-1:Int)*(-3)*3+1*3*2 = -1*3 := by decide

-- The local saddle sum, multiplied by four.
theorem local_saddle_sum :
    6*(9:Int)*(-9)+5*(-9)^2+3*(-27) = -81*2 := by decide

theorem local_curvature_ratio (h0 B2 B3 epsilon : Int) :
    3*(h0+epsilon*B2)-(3*h0+epsilon*B3)=epsilon*(3*B2-B3) := by grind

theorem log_coeff_at_H (j e H K : Int) (h : H=e+1+2*K) :
    j*(3*j+1-2*(e+4)-4*K)=j*(3*j-5-2*H) := by grind

theorem residue_at_H_zero (d0 V S : Int) : d0-V*S+S*V=d0 := by grind

-- The first lattice equation forces a quadratic identity. This is the
-- cleared polynomial combination for its next-order residual.
theorem second_lattice_elimination (a b p q C H P S B d0 : Int)
    (hm : a*(B*P*S+a*H*H+b*H+C)=p*S) :
    a^3*B*P*d0+a^2*(a*q-p*b)*H*H
      = a*B*P*(a*a*d0-a*S*q+S*p*b)
          +(a*q-p*b)*(-a*b*H-a*C+p*S) := by grind

end DesaiRepeatedResonanceAgent2
#print axioms DesaiRepeatedResonanceAgent2.leading_combination
#print axioms DesaiRepeatedResonanceAgent2.local_saddle_sum
#print axioms DesaiRepeatedResonanceAgent2.local_curvature_ratio
#print axioms DesaiRepeatedResonanceAgent2.log_coeff_at_H
#print axioms DesaiRepeatedResonanceAgent2.residue_at_H_zero
#print axioms DesaiRepeatedResonanceAgent2.second_lattice_elimination
