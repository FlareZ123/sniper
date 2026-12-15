import Std

namespace ScherbakA2Finite125

-- The elementary cleared margins in the large-c analytic reduction.
theorem c25 (b c : Int) (hb : 4 <= b) (hc : 5*(b+1) <= c) : 25 <= c := by omega

theorem xbound (b c : Int) (hb : 4 <= b) (hc : 5*(b+1) <= c) :
    4*(b+1)*(c-1) < c*(c-b+1) := by
  have h1 : 0 < c := by omega
  have h2 : 0 < b+1 := by omega
  have h3 : 2 <= c-b+1-4*(b+1) := by omega
  have h4 : 0 <= c*(c-b+1-4*(b+1)) := Int.mul_nonneg (by omega) (by omega)
  have he : c*(c-b+1)-4*(b+1)*(c-1) = c*(c-b+1-4*(b+1))+4*(b+1) := by grind
  omega

theorem correction_margin (c : Int) (hc : 25 <= c) :
    4*c^2+24*c+96 < 6*c^2 := by
  have h : 0 <= c-25 := by omega
  have hs : 0 <= (c-25)^2 := by
    rw [show (c-25)^2=(c-25)*(c-25) by grind]
    exact Int.mul_nonneg h h
  have he : 6*c^2-(4*c^2+24*c+96) = 2*(c-25)^2+76*(c-25)+554 := by grind
  omega
theorem exponential_margin : 2*(11:Nat)^25 < 12^25 := by decide

-- The exact identity K_2=L*M*(L+M), a unit for any prime p>c.
theorem K2_identity (b c : Int) :
    (b-2)*(c*(c-1)-b*(b-1))-(c-b)*(b*(b-1)-2) =
      (b-2)*(c-b)*(c-2) := by grind

-- Numerator of the difference of the two zero-cluster ratios.
theorem zero_ratio_identity (b c r : Int) :
    (b-2)*(c-r)-(c-b)*(r-2) = (c-2)*(b-r) := by grind

-- In the primitive cubic extension, (A+B*u)(A+B*u^2)
-- equals A^2-A*B+B^2 after u+u^2=-1, u^3=1.
theorem cubic_norm (a b u v : Int) (h1 : u+v = -1) (h2 : u*v=1) :
    (a+b*u)*(a+b*v)=a^2-a*b+b^2 := by grind

-- Number of index pairs: c=b+4,...,5(b+1)-1, b=4,...,63.
theorem pair_count : ((List.range 60).map (fun i => 4*(i+4)+1)).foldl (·+·) 0 = 8100 := by decide

#print axioms c25
#print axioms xbound
#print axioms correction_margin
#print axioms exponential_margin
#print axioms K2_identity
#print axioms zero_ratio_identity
#print axioms cubic_norm
#print axioms pair_count
end ScherbakA2Finite125
