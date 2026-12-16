import Std

set_option warningAsError true

namespace FullereneReturn78

-- beta = 10*pi/3, c = 2*pi/beta = 3/5. Use exact integer
-- cross multiplication instead of invoking an analytic number approximation.
theorem odd_single : (3 : Int) * 20 = 5 * 4 * 3 := by decide

theorem odd_total : (12 : Int) * 3 * 5 = 20 * 9 := by decide

-- (c - c^{-1})/12 = (3/5 - 5/3)/12 = -4/45.
theorem even_single : ((3:Int)*3 - 5*5)*45 = (-4)*12*5*3 := by decide

theorem even_total : (12 : Int) * (-4) * 15 = 45 * (-16) := by decide

-- Sector count and sheet parity: the base has alpha = 5*pi/3, its
-- connected twofold cone cover beta = 10*pi/3.
theorem cover_angle : (2 : Nat)*5 = 10 := by decide

-- A trace summand with color pairing. In the deck-twisted odd-time trace
-- the color conjugation flips the deck sign, canceling the time minus.
theorem untwisted_even_pair (a : Int) : a+a=2*a := by omega

theorem twisted_odd_pair (a : Int) : a-(-a)=2*a := by omega

-- Finite pentagon contribution: twelve times five roots and two oriented
-- length-five loops, each probability 3^{-5}, is 40/81.
theorem fixed_five : (12 : Nat)*5*2*81 = 40*3^5 := by decide

#print axioms odd_single
#print axioms odd_total
#print axioms even_single
#print axioms even_total
#print axioms cover_angle
#print axioms untwisted_even_pair
#print axioms twisted_odd_pair
#print axioms fixed_five
end FullereneReturn78
