import Std
namespace HighTemplateAgent17

-- All arithmetic is over integers, so the signed representative of a
-- residue can be used without coercions. Nonnegativity is explicit.
theorem residual_down_budget (n k p q z d a v : Int)
    (hn : n = 3*k) (hcount : p+q+z=n)
    (hd : 3*d=p-q+4) (ha : a+v=d)
    (hv : 3*v <= q+2*z-2) : p-a <= 2*k-2 := by omega

theorem residual_up_budget (n k p q z d f u : Int)
    (hn : n=3*k) (hcount : p+q+z=n)
    (hd : 3*d=p-q+4) (hf : f+u = -d)
    (hu : 3*u <= p+2*z+2) : p+2*f+3*u <= 2*k-2 := by omega

theorem positive_column_budget (h g k p q z P N a : Int)
    (hn : g+h=3*k) (hcount : p+q+z=h)
    (hdef : 2 <= q+2*z) (hw : 2*P+N<=2*p+q)
    (hs : g+P-N-3*a = -4) : N+2*a <= 2*k+2 := by omega

theorem negative_column_budget (h g k p q z P N f : Int)
    (hn : g+h=3*k) (hcount : p+q+z=h)
    (hw : P+2*N<=2*h+2)
    (hs : -g+P-N+3*f = -4) : P+2*f<=2*k-2 := by omega

theorem template_row_budget (k l a f : Int)
    (ha : a<=l+1) (hf : f=a+k-2*l-2) :
    3*l+1-a+2*f<=2*k-2 := by omega

theorem positive_flip_range (g h R a : Int)
    (hg : g>=3*h+4) (hh : h>=0)
    (hR1 : -2*h<=R) (hR2 : R<=h)
    (ha : 3*a=g+R+4) : 0<=a ∧ a<=g := by omega

theorem negative_flip_range (g h R f : Int)
    (hg : g>=3*h+4) (hh : h>=0)
    (hR1 : -3*h<=R) (hR2 : R<=3*h)
    (hf : 3*f=g-4-R) : 0<=f ∧ f<=g := by omega

-- Column type z=0,1,2 modulo three. In the proof, choose v=t with
-- probability (3-r)/3 and v=t+1 with probability r/3. The a counts
-- below satisfy a+2v=H, and their expected numerator is p+2.
theorem count_case0 (u t : Int) (hu : 0<=u) (ht : 0<=t) :
    0<=u+1 ∧ u+1<=3*u+1 ∧ (u+1)+2*t=u+2*t+1 ∧
      3*(u+1)=(3*u+1)+2 := by omega

theorem count_case1 (u t : Int) (hu : 0<=u) (ht : 0<=t) :
    0<=u ∧ u+2<=3*u+2 ∧
    (u+2)+2*t=u+2*t+2 ∧ u+2*(t+1)=u+2*t+2 ∧
    2*(u+2)+u=(3*u+2)+2 := by omega

theorem count_case2 (u t : Int) (hu : 1<=u) (ht : 0<=t) :
    0<=u ∧ u+2<=3*u ∧
    (u+2)+2*t=u+2*t+2 ∧ u+2*(t+1)=u+2*t+2 ∧
    (u+2)+2*u=3*u+2 := by omega

#print axioms residual_down_budget
#print axioms residual_up_budget
#print axioms positive_column_budget
#print axioms negative_column_budget
#print axioms template_row_budget
#print axioms positive_flip_range
#print axioms negative_flip_range
#print axioms count_case0
#print axioms count_case1
#print axioms count_case2
end HighTemplateAgent17
