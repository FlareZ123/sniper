import Std
namespace RichLine100

theorem rich_implies_pairing_budget (h M : Int) (hh : 3 <= h) (hm : 7*h <= 2*M) :
    10*h+2 <= 3*M := by omega

theorem pair_capacity (p M l k : Int) (hp : 1 <= p)
    (hl : l=M-(p-1)) (hk : k=p-l) (hm : M<=2*p-2)
    (hb : 2*p<=3*l) : 1<=k ∧ 2*k<=l ∧ 2*k<=M := by omega

theorem large_antipodal_class (p M l k H : Int)
    (hl : l=M-(p-1)) (hk : k=p-l) (hH : M-H<k) :
    2*M-2*p+2<=H := by omega

theorem both_half_heavy (h M H a b : Int) (hm : 7*h<=2*M)
    (hH : 2*M-4*h<=H) (hab : H=a+b) (ha : a<=2*h) (hb : b<=2*h) :
    h<=a ∧ h<=b := by omega

theorem sharp_example (h : Int) (hh : 3<=h) :
    3*h-1+(h+1)/2=(7*h-1)/2 ∧
    h-1+2*((h+1)/2)<=2*h ∧ (h+1)/2<h ∧
    (7*h-1)/2 < (7*h+1)/2 := by omega

theorem unit_height (h M n u : Int)
    (hn : M-2*h<=n) (hw : u+2*(n-u)<=2*h) : 2*M-6*h<=u := by omega

#print axioms rich_implies_pairing_budget
#print axioms pair_capacity
#print axioms large_antipodal_class
#print axioms both_half_heavy
#print axioms sharp_example
#print axioms unit_height
end RichLine100
