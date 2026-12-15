import Std

namespace HalfBoundary141

theorem factor_residues : ∀ a b : Fin 8,
    a*b = 7 → a+b = 0 := by decide

theorem sign_residues : ∀ t a u : Fin 4,
    (t = 1 ∨ t = 3) → (a = 1 ∨ a = 3) → a+u=0 →
      (t+u=0 ↔ t*a=1) := by decide

theorem determinant_trace (a c d : Int) :
    (a+d)^2+(2*c-(a-d))*(2*c+(a-d)) = 4*(a*d+c^2) := by
  grind

theorem halving_norm (v a b : Int) :
    (2*v+a)^2+a*(4*(b-v)-a)=4*(v^2+a*b) := by
  grind

theorem halving_cone (v a b : Int) :
    (0 < 2*v+a ∧ a < 4*(b-v)-a) ↔
    (0 < 2*v+a ∧ 2*v+a < 2*b) := by omega

theorem halving_sign (v a : Int) (ha : a%2=1) :
    ((2*v+a)%4 ≠ a%4) ↔ v%2=1 := by omega

theorem signed_degree_parity (p n : Int) :
    (p-n)%2 = (p+n)%2 := by omega

theorem boundary_cancellation (k e rP v rA : Int)
    (hk : k%2=0) (hP : rP=k-1-2*e)
    (hv : (2*v)%4=(2+2*e+k*(k-1))%4)
    (hA : rA=rP+2*v) : rA%4=1 := by
  have hsq : k+k*(k-1)=k*k := by grind
  have hk2 : k*k%4=0 := by
    have h : k=2*(k/2) := by omega
    have h' : k*k=4*((k/2)*(k/2)) := by grind
    omega
  omega

theorem mod8_bridge (p b S J S2 : Int)
    (hS : S=2*(p+b)) (hJ : J=p-b) (hodd : S%4=2)
    (hdefect : (S2-S)%8=(2*(J-1))%8) :
    S2%8=2+4*(b%2) := by omega

#print axioms factor_residues
#print axioms sign_residues
#print axioms determinant_trace
#print axioms halving_norm
#print axioms halving_cone
#print axioms halving_sign
#print axioms signed_degree_parity
#print axioms boundary_cancellation
#print axioms mod8_bridge

end HalfBoundary141
