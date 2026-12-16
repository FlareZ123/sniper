import Std
namespace MidpointPell72

def midpoint (p m l : Int) : Int :=
  (p+1)*(m-1)*(m-2)-4*l*((2*p+1)*m-2*(p+1)-2*p*l)
def F (p m t : Int) : Int :=
  2*(t^2-p-1)+m*((p+2)*(p+1)-(4*p+2)*t)+p*(p+1)*m^2
def U (p m t : Int) : Int := 4*t-m*(4*p+2)
def V (p m : Int) : Int := 4-m*(p+2)

theorem midpoint_identity (p m l : Int) :
    F p m (2*p*l+p+1) = p*midpoint p m l := by
  simp [F,midpoint]; grind

theorem norm_identity (p m t : Int) :
    (U p m t)^2-(p+1)*(V p m)^2 = 8*F p m t-m^2*p^2*(p-3) := by
  simp [U,V,F]; grind

theorem product_identity (c u v a b : Int) :
    (u*b-v*a)*(u*b+v*a) = (u^2-c*v^2)*b^2-v^2*(a^2-c*b^2) := by grind

theorem coefficient_identity (c u v a b : Int) :
    (u*a-v*c*b)*b = a*(u*b-v*a)+v*(a^2-c*b^2) := by grind

theorem norm_multiply (c u v a b : Int) :
    (u*a-v*c*b)^2-c*(u*b-v*a)^2 = (u^2-c*v^2)*(a^2-c*b^2) := by grind

def AB (p : Int) : Nat → Int × Int
  | 0 => (1,0)
  | n+1 => let (a,b) := AB p n; (a+(p+1)*b,a+b)

theorem step_norm (p a b : Int) :
    (a+(p+1)*b)^2-(p+1)*(a+b)^2 = -p*(a^2-(p+1)*b^2) := by grind

theorem AB_norm (p : Int) (n : Nat) :
    (AB p n).1^2-(p+1)*(AB p n).2^2 = (-p)^n := by
  induction n with
  | zero => simp [AB]
  | succ n ih =>
    change ((AB p n).1+(p+1)*(AB p n).2)^2-(p+1)*((AB p n).1+(AB p n).2)^2 = (-p)^(n+1)
    rw [step_norm, ih, Int.pow_succ]
    grind

theorem step_diff (p a b : Int) :
    (a+(p+1)*b)-(a+b)=p*b := by grind

theorem step_sum (p a b : Int) :
    (a+(p+1)*b)+(a+b)=2*(a+b)+p*b := by grind

theorem AB_sum (p : Int) (n : Nat) :
    ∃ z : Int, (AB p n).1+(AB p n).2 = 2^n+p*z := by
  induction n with
  | zero => exact ⟨0, by simp [AB]⟩
  | succ n ih =>
    obtain ⟨z,hz⟩ := ih
    refine ⟨2*z+(AB p n).2, ?_⟩
    simp only [AB, Int.pow_succ]
    rw [step_sum, hz]
    grind

theorem AB_d_residue (p d : Int) (n : Nat) (hc : ∃ c : Int, p+1=d*c) :
    ∃ z : Int, (AB p n).1 = 1+d*z := by
  obtain ⟨c,hc⟩ := hc
  induction n with
  | zero => exact ⟨0, by simp [AB]⟩
  | succ n ih =>
    obtain ⟨z,hz⟩ := ih
    refine ⟨z+c*(AB p n).2, ?_⟩
    simp only [AB]
    rw [hc,hz]
    grind

theorem two_step_A (p a b : Int) :
    (a+(p+1)*b)+(p+1)*(a+b) = (p+2)*a+2*(p+1)*b := by grind

theorem two_step_B (p a b : Int) :
    (a+(p+1)*b)+(a+b)=2*a+(p+2)*b := by grind

theorem even_step_residue (p : Int) (r : Nat) (hp : ∃ z : Int, p+1=2*z) :
    ∃ z : Int, (AB p (2*r)).1 = (p+2)^r+4*z := by
  obtain ⟨c,hc⟩ := hp
  induction r with
  | zero => exact ⟨0, by simp [AB]⟩
  | succ r ih =>
    obtain ⟨z,hz⟩ := ih
    have he : 2*(r+1)=(2*r+1)+1 := by omega
    refine ⟨(p+2)*z+c*(AB p (2*r)).2, ?_⟩
    rw [he]
    simp only [AB, Int.pow_succ]
    rw [two_step_A,hz,hc]
    grind

theorem lower_gap (d f : Int) (hd : d >= 3) (hf : f >= d)
    (hres : ∃ k : Int, f-d=2*k*d-4) :
    3*(f-d) >= 2*d := by
  obtain ⟨k,hk⟩ := hres
  have hkpos : k >= 1 := by
    by_cases h : k >= 1
    · exact h
    · have hk0 : k <= 0 := by omega
      have hm : (2*k)*d <= 0 := Int.mul_nonpos_of_nonpos_of_nonneg (by omega) (by omega)
      omega
  have hm : (k-1)*d >= 0 := Int.mul_nonneg (by omega) (by omega)
  have he : 2*k*d = 2*d+2*((k-1)*d) := by grind
  omega

theorem lower_gap_mod_four (d f : Int) (hd : d >= 3) (hf : f >= d)
    (hres : ∃ k : Int, f-d=4*k*d-4) :
    3*(f-d) >= 8*d := by
  obtain ⟨k,hk⟩ := hres
  have hkpos : k >= 1 := by
    by_cases h : k >= 1
    · exact h
    · have hk0 : k <= 0 := by omega
      have hm : (4*k)*d <= 0 := Int.mul_nonpos_of_nonpos_of_nonneg (by omega) (by omega)
      omega
  have hm : (k-1)*d >= 0 := Int.mul_nonneg (by omega) (by omega)
  have he : 4*k*d = 4*d+4*((k-1)*d) := by grind
  omega

theorem norm_gap (c d x y : Int) (hd : d >= 3) (hc : c >= 2*d^2)
    (hy : y > 0) (hn : x^2-c*y^2 = -d^2*(c-4)) : y >= d := by
  by_cases h : y >= d
  · exact h
  · have hsmall : y <= d-1 := by omega
    have hs : (d-1-y)*(d-1+y) >= 0 := Int.mul_nonneg (by omega) (by omega)
    have he : (d-1-y)*(d-1+y) = (d-1)^2-y^2 := by grind
    have hdif : d^2-y^2 >= 5 := by
      have hx : (d-1)^2 = d^2-2*d+1 := by grind
      omega
    have hd2 : d^2>0 := by
      have := Int.mul_pos (show d>0 by omega) (show d>0 by omega)
      grind
    have hcpos : c>0 := by omega
    have hx2 : x^2 >= 0 := by
      by_cases hx : x>=0
      · have := Int.mul_nonneg hx hx
        grind
      · have := Int.mul_nonneg (show -x>=0 by omega) (show -x>=0 by omega)
        grind
    have hprod : c*(d^2-y^2-5)>=0 := Int.mul_nonneg (by omega) (by omega)
    have hprod2 : c*(d^2-y^2-5)=c*(d^2-y^2)-5*c := by grind
    have heq : x^2+c*(d^2-y^2)=4*d^2 := by grind
    omega

-- Exact cross-multiplied margins of the analytic table.
theorem table_margins :
    3*6007 < 2*9108 ∧ 3*32089 < 2*48510 ∧
    3*61654733 < 2*92511276 ∧ 3*311 < 8*125 ∧
    3*1909 < 8*722 ∧ 3*5279162407 < 8*1981375000 := by decide

#print axioms midpoint_identity
#print axioms norm_identity
#print axioms product_identity
#print axioms coefficient_identity
#print axioms norm_multiply
#print axioms AB_norm
#print axioms AB_sum
#print axioms AB_d_residue
#print axioms even_step_residue
#print axioms lower_gap
#print axioms lower_gap_mod_four
#print axioms norm_gap
#print axioms table_margins
end MidpointPell72
