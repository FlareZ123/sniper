import Std

namespace WidthEight116

theorem fourth_remainder (y z s : Int) (hs : s*s=1) :
    y^4 - (s*(1-2*z)*y+z^2-z) =
      (y^2-s*y+z)*(y^2+s*y+1-z) := by grind

theorem sixth_remainder (y z s : Int) (hs : s*s=1) :
    y^6 - (s*(z-1)*(3*z-1)*y-z*(z^2-3*z+1)) =
      (y^2-s*y+z)*(y^4+s*y^3+(1-z)*y^2+s*(1-2*z)*y+z^2-3*z+1) := by grind

theorem eighth_remainder (y z s : Int) (hs : s*s=1) :
    y^8 - (-s*(2*z-1)*(2*z^2-4*z+1)*y+z*(z^3-6*z^2+5*z-1)) =
      (y^2-s*y+z)*(y^6+s*y^5+(1-z)*y^4+s*(1-2*z)*y^3+
        (z^2-3*z+1)*y^2+s*(3*z^2-4*z+1)*y-z^3+6*z^2-5*z+1) := by grind

theorem cube_remainder (x z : Int) :
    x^3-z^3=(x-z)*(x^2+x*z+z^2) := by grind

theorem nearer_right_gap (a b qfar qnear src h W : Int)
    (hW : W=b-a) (ha : a≤src) (hb : qfar≤b)
    (hsep : qnear+h≤qfar) : qnear-src≤W-h := by omega

theorem nearer_left_gap (a b qfar qnear src h W : Int)
    (hW : W=b-a) (ha : a≤qfar) (hb : src≤b)
    (hsep : qfar+h≤qnear) : src-qnear≤W-h := by omega

theorem short_gap_sum (W h H L T : Int)
    (hgap : H≤W-h) (hlo : L≤h) (hhi : T<H) : L+T<W := by omega

#print axioms fourth_remainder
#print axioms sixth_remainder
#print axioms eighth_remainder
#print axioms cube_remainder
#print axioms nearer_right_gap
#print axioms nearer_left_gap
#print axioms short_gap_sum
end WidthEight116
