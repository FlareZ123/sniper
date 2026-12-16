import Std

namespace Flag40

-- The exact binary rank-two/rank-three/rank-four coset moment.
theorem coset_moment (a b c w : Nat)
    (h1 : a + b + c = 8) (h2 : 3*a + b + w = 15) :
    2*a + w = 7+c := by omega

theorem coset_parity (a b c w : Nat)
    (h1 : a+b+c=8) (h2 : 3*a+b+w=15) :
    c % 2 + w % 2 = 1 := by omega

theorem four_bound (a k o c : Nat)
    (h1 : 2*a + 8*(15-k) = 105+c)
    (h2 : c+o >= 15) (h3 : o=0 ∨ o=8)
    (h4 : a<=15) (h5 : k<=15) :
    k<=4 ∧ 4*k<=a+4 := by omega

theorem zero_sum_bound (a k c : Nat)
    (h1 : 2*a + 8*(15-k) = 105+c)
    (h2 : c>=15) (h3 : a<=15) (h4 : k<=15) :
    k<=3 ∧ 4*k<=a := by omega

theorem four_case (a c : Nat)
    (h1 : 2*a+88=105+c) (h2 : c>=7) (h3 : a<=15) :
    12<=a ∧ 7<=c ∧ c<=13 := by omega

#print axioms coset_moment
#print axioms coset_parity
#print axioms four_bound
#print axioms zero_sum_bound
#print axioms four_case
end Flag40
