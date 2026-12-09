import Std

namespace PowerThreeSix59

-- Algebraic Newton factorization at the fourth offset; A odd is used analytically.
theorem newton_factor (A h : Int) :
    2*(1-2*A + ((A-3)*A*(A-1))/2 + h*A*(A-1)*(A+1) + 1)
      = (A*A-1)*(A-4+2*A*h) ∨
    (A-3)*A*(A-1) % 2 ≠ 0 := by
  by_cases hh : (A-3)*A*(A-1) % 2 = 0
  · left
    have he := Int.mul_ediv_add_emod ((A-3)*A*(A-1)) 2
    grind
  · exact Or.inr hh

-- If d is even, a derivative 1 modulo 4 and even Taylor remainder
-- force the doubled displacement to equal 2*d times an odd factor.
theorem doubling_odd_factor (d a b : Int) (hd : 2 ∣ d) :
    ∃ k : Int, k % 2 = 1 ∧
      d*(1+(1+4*a))+d*d*(2*b)=2*d*k := by
  obtain ⟨u,hu⟩ := hd
  refine ⟨1+2*a+d*b, ?_, ?_⟩
  · rw [hu]
    have he : 2*u*b = 2*(u*b) := by grind
    rw [he]
    omega
  · grind

-- Multiplicative encoding of the parity bit attached to each odd prime
-- factor of 3^v+1 in the final argument.  The analytic number-theoretic
-- argument supplies Good M q for each prime q and M=2^(nu2(v)+1).
def Good (M q : Int) : Prop :=
    (∃ a b : Int, q = 1+3*a ∧ q=1+2*M*b) ∨
    (∃ a b : Int, q = -1+3*a ∧ q=1+M+2*M*b)

theorem good_one (M : Int) : Good M 1 := by
  left; exact ⟨0,0,by simp,by simp⟩

theorem good_mul (M x y : Int) (hM : 2 ∣ M)
    (hx : Good M x) (hy : Good M y) : Good M (x*y) := by
  obtain ⟨w,hw⟩ := hM
  rcases hx with ⟨a,b,hxa,hxb⟩ | ⟨a,b,hxa,hxb⟩ <;>
    rcases hy with ⟨c,d,hya,hyb⟩ | ⟨c,d,hya,hyb⟩
  · left
    refine ⟨a+c+3*a*c,b+d+2*M*b*d,?_,?_⟩ <;> grind
  · right
    refine ⟨c-a+3*a*c,b+d+M*b+2*M*b*d,?_,?_⟩ <;> grind
  · right
    refine ⟨a-c+3*a*c,b+d+M*d+2*M*b*d,?_,?_⟩ <;> grind
  · left
    refine ⟨-a-c+3*a*c,1+w+b+d+M*b+M*d+2*M*b*d,?_,?_⟩ <;> grind

theorem good_prod (M : Int) (hM : 2 ∣ M) (qs : List Int)
    (hqs : ∀ q ∈ qs, Good M q) : Good M qs.prod := by
  induction qs with
  | nil => exact good_one M
  | cons q qs ih =>
    simp only [List.prod_cons]
    apply good_mul M q qs.prod hM
    · exact hqs q (by simp)
    · exact ih (fun x hx => hqs x (by simp [hx]))

theorem good_final_contradiction (M E : Int) (hM : 0 < M)
    (hE : Good M E) (h3 : E % 3 = 2) (h2 : E % (2*M) = 1) : False := by
  rcases hE with ⟨a,b,hEa,hEb⟩ | ⟨a,b,hEa,hEb⟩
  · omega
  · have hh := Int.mul_ediv_add_emod E (2*M)
    rw [h2] at hh
    have hz : M * (2*(E/(2*M))-2*b-1) = 0 := by grind
    rcases Int.mul_eq_zero.mp hz with h | h
    · omega
    · omega

#print axioms newton_factor
#print axioms doubling_odd_factor
#print axioms good_mul
#print axioms good_prod
#print axioms good_final_contradiction

end PowerThreeSix59
