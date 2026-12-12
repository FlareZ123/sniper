import Std
namespace CubicSignatures32

theorem endpoint_cases (d e f m : Int) (he : e=1 ∨ e=2) (hf : f=1 ∨ f=2)
    (h : m=d+(3*d-3)*e-(2*d-3)*f) :
    (e=1 ∧ f=1 ∧ m=2*d) ∨ (e=1 ∧ f=2 ∧ m=3) ∨
    (e=2 ∧ f=1 ∧ m=5*d-3) ∨ (e=2 ∧ f=2 ∧ m=3*d) := by
  rcases he with he|he <;> rcases hf with hf|hf <;> subst e <;> subst f <;> omega

theorem signature_separation (C X Y den : Int) (hp : 0<den)
    (hc : 9*den < 2*C) (hx : 3*den < 2*X) (hy : 2*Y <= 12*den) :
    Y-X < C := by omega

theorem branch_budget_forces_triple (d t k : Int) (hd : 0<d) (ht : 0<t)
    (hhalf : 2*t<=d) (hk : 3*t=d*k) : d=3*t := by
  have hkpos : 0<k := by
    by_cases hn : 0<k
    · exact hn
    · have hk0 : k<=0 := by omega
      have h := Int.mul_nonpos_of_nonneg_of_nonpos (show 0<=d by omega) hk0
      omega
  have hkle : k<=1 := by
    by_cases hn : k<=1
    · exact hn
    · have hh := Int.mul_le_mul_of_nonneg_left (show 2<=k by omega) (show 0<=d by omega)
      omega
  have h1 : k=1 := by omega
  subst k
  omega

theorem uniform_independent_jensen (b t : Int) (hb : 3<=b)
    (ht : 2*t<=b*(b-1)) :
    (b+1)*(t-b+1) <= (b-1)*(t-1) := by grind

theorem cubic_two_hidden (d q g : Int) (hd : 10<=d)
    (hq : q=3 ∨ q=5) (hg : g=1 ∨ g=3)
    (h : 2*d-3=q*g) : False := by
  rcases hq with hq|hq <;> rcases hg with hg|hg <;> subst q <;> subst g <;> omega

theorem five_matching_size (d r f m k : Int) (hd : d=10 ∨ d=11)
    (hr : 3<=r ∧ r<d) (hf : f=1 ∨ (f=2 ∧ r=3)) (hm : 0<m)
    (h : m*(2*r-3)=(7*d-6)*(2*r-3)-(2*d-3)*r*f)
    (hk : 5*m=d*k) : r=3 ∧ f=2 ∧ m=3*d ∧ k=15 := by
  have hrs : r=3 ∨ r=4 ∨ r=5 ∨ r=6 ∨ r=7 ∨ r=8 ∨ r=9 ∨ r=10 := by omega
  rcases hd with hd|hd <;> rcases hrs with h3|h4|h5|h6|h7|h8|h9|h10 <;>
    rcases hf with hf|⟨hf,hr3⟩ <;> subst d <;> subst r <;> subst f <;> simp_all <;> omega

end CubicSignatures32
#print axioms CubicSignatures32.endpoint_cases
#print axioms CubicSignatures32.signature_separation
#print axioms CubicSignatures32.branch_budget_forces_triple
#print axioms CubicSignatures32.uniform_independent_jensen
#print axioms CubicSignatures32.cubic_two_hidden
#print axioms CubicSignatures32.five_matching_size
