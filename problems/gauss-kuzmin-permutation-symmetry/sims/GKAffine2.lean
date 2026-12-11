import Std

namespace GKAffine2

def den (a b c d : Int) : Int :=
  let q := a*b*c*d+a*b+a*d+c*d+1
  (q+b*c*d+b+d)*(q+a*b*c+a+c)
def cyc (a b c d : Int) : Int := den a b c d - den a c d b
def opp (a b c d : Int) : Int := den a b c d - den b a d c
def cross (a b c d : Int) : Int := den a b c d - den b d a c

-- A fifth forward difference extracts 5! times the leading degree-5 coefficient.
def fd5 (f : Int → Int) : Int := f 5 - 5*f 4 + 10*f 3 - 10*f 2 + 5*f 1 - f 0
-- A fourth forward difference extracts 4! times the leading degree-4 coefficient.
def fd4 (f : Int → Int) : Int := f 4 - 4*f 3 + 6*f 2 - 4*f 1 + f 0
set_option maxHeartbeats 10000000 in
theorem common_endpoint_top (k b c d : Int) :
  fd5 (fun t => cyc k (t*b) (t*c) (t*d)) =
    120*b*c*d*((k*k+k)*b*c-(2*k+1)*b*d+(-k*k+k+1)*c*d) := by
  simp only [fd5,cyc,den]
  grind
set_option maxHeartbeats 10000000 in
theorem common_interior_top (k a b d : Int) :
  fd5 (fun t => cyc (t*a) (t*b) k (t*d)) =
    120*k*a*b*d*(k*a*b+(2-k)*a*d-2*b*d) := by
  simp only [fd5,cyc,den]
  grind

theorem cyclic_relation_probe (t : Int) :
    cyc 0 (t+2) 0 t = -t*(t+2)*(t*t+4*t+5) := by
  simp [cyc,den]
  grind
theorem cyclic_relation_zero : cyc 1 3 0 1 = -36 := by decide
-- At t = -2, a = 2, c = 3, d = 3 (the polynomial identity is tested,
-- not an exceptional distinct-digit tuple).
theorem cyclic_relation_minus_two : cyc 2 5 3 3 = 144 := by decide

set_option maxHeartbeats 10000000 in
theorem cyclic_two_interior_obstruction (t : Int) :
    fd4 (fun a => cyc a 0 2 (a+t)) = 24 := by
  simp only [fd4,cyc,den]
  grind

-- Constant probes for two free digits (zero values test polynomial identities).
theorem cyclic_ab (c d : Int) : cyc 0 0 c d = c*d*(c*d+c+d+2) := by simp [cyc,den]; grind
theorem cyclic_ac (b d : Int) : cyc 0 b 0 d = -b*d*(b*d+b+d+3) := by simp [cyc,den]; grind
theorem cyclic_ad (b c : Int) : cyc 0 b c 0 = b*c := by simp [cyc,den]; grind
theorem cyclic_bc (a d : Int) : cyc a 0 0 d = a*d*(a*d+a+d+3) := by simp [cyc,den]; grind
theorem cyclic_bd (a c : Int) : cyc a 0 c 0 = -a*c*(a*c+a+c+3) := by simp [cyc,den]; grind
theorem cyclic_cd (a b : Int) : cyc a b 2 0 - 2*cyc a b 1 0 + cyc a b 0 0 = -2*a*(a+1) := by simp [cyc,den]; grind

theorem opp_ab (c d : Int) : opp 2 0 c d - 2*opp 1 0 c d + opp 0 0 c d = 2*d*(d+1) := by simp [opp,den]; grind
theorem opp_ac (b d : Int) : opp 1 b 0 d - opp (-1) b 0 d = 2*d*(d+2) := by simp [opp,den]; grind
theorem opp_ad (b c : Int) : opp 0 b c 0 = -b*c*(b*c+b+c+2) := by simp [opp,den]; grind
theorem opp_bc (a d : Int) : opp a 0 0 d = a*d*(a*d+a+d+2) := by simp [opp,den]; grind
theorem opp_bd (a c : Int) : opp a 1 c 0 - opp a (-1) c 0 = -2*c*(c+2) := by simp [opp,den]; grind
theorem opp_cd (a b : Int) : opp a b 2 0 - 2*opp a b 1 0 + opp a b 0 0 = -2*b*(b+1) := by simp [opp,den]; grind

theorem cross_ab (c d : Int) : cross 0 0 c d = c*d*(c*d+c+d+3) := by simp [cross,den]; grind
theorem cross_ac (b d : Int) : cross 0 b 0 d = -b*d*(b*d+b+d+3) := by simp [cross,den]; grind
theorem cross_ad (b c : Int) : cross 0 b c 0 = -b*c*(b*c+b+c+2) := by simp [cross,den]; grind
theorem cross_bc (a d : Int) : cross a 0 0 d = a*d*(a*d+a+d+2) := by simp [cross,den]; grind
theorem cross_bd (a c : Int) : cross a 0 c 0 = -a*c*(a*c+a+c+3) := by simp [cross,den]; grind
theorem cross_cd (a b : Int) : cross a b 0 0 = a*b*(a*b+a+b+3) := by simp [cross,den]; grind

-- The quadratic root identity is used by the exact search.
theorem quadratic_discriminant (a b c x : Int) (h : a*x*x+b*x+c=0) :
    (2*a*x+b)*(2*a*x+b) = b*b-4*a*c := by
  grind

end GKAffine2
