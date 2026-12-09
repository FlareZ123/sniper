import Std

/-! Exact final arithmetic of the GF(11) slice variance obstruction.
The profile enumeration and finite-field geometric proof are separate. -/
namespace SliceProfiles83

theorem six_one (n : Nat) (h1 : 10*n = 110) (h2 : 30*n = 110 ∨ 30*n = 198) : False := by
  omega

theorem six_two (n : Nat) (h1 : 10*n = 110) (h2 : 10*n = 198 ∨ 30*n = 198) : False := by
  omega

theorem seven_one (a b c d : Nat)
    (h0 : 24*a+10*b+0*c+10*d=110)
    (h1 : 16*a+10*b+10*c+30*d=110)
    (h2 : 10*a+16*b+30*c+10*d=110)
    (h3 : 12*a+12*b+10*c+10*d=110)
    (h4 : 16*a+10*b+10*c+30*d=110)
    (h5 : 10*a+16*b+30*c+10*d=110)
    (h6 : 10*a+24*b+10*c+0*d=110) : False := by omega

theorem seven_two (a b c d : Nat)
    (h0 : 12*a+12*b+10*c+10*d=110)
    (h1 : 10*a+16*b+30*c+10*d=110)
    (h2 : 12*a+12*b+10*c+10*d=110)
    (h3 : 10*a+24*b+10*c+0*d=110)
    (h4 : 10*a+16*b+30*c+10*d=110)
    (h5 : 16*a+10*b+10*c+30*d=110)
    (h6 : 24*a+10*b+0*c+10*d=110) : False := by omega

theorem seven_three (a b c d : Nat)
    (h0 : 12*a+12*b+10*c+10*d=110)
    (h1 : 16*a+10*b+10*c+30*d=110)
    (h2 : 10*a+16*b+30*c+10*d=110)
    (h3 : 10*a+16*b+30*c+10*d=110)
    (h4 : 16*a+10*b+10*c+30*d=110)
    (h5 : 12*a+12*b+10*c+10*d=110)
    (h6 : 10*a+24*b+10*c+0*d=110) : False := by omega

#print axioms six_one
#print axioms six_two
#print axioms seven_one
#print axioms seven_two
#print axioms seven_three
end SliceProfiles83
