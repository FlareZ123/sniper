import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace PFRank3Low96

-- Ascending coefficient lists. Trailing zero coefficients are allowed.
abbrev Poly := List Int

def add : Poly → Poly → Poly
  | [], b => b
  | a, [] => a
  | a::as, b::bs => (a+b)::add as bs

def neg (a : Poly) : Poly := a.map (-·)
def sub (a b : Poly) : Poly := add a (neg b)
def scale (c : Int) (a : Poly) : Poly := a.map (c*·)

def mul : Poly → Poly → Poly
  | [], _ => []
  | a::as,b => add (scale a b) (0::mul as b)

def pow (a : Poly) : Nat → Poly
  | 0 => [1]
  | n+1 => mul a (pow a n)

def ev (x : Int) : Poly → Int
  | [] => 0
  | a::as => a+x*ev x as

-- Arithmetic connection between coefficient operations and their values.
theorem evAdd (x : Int) (a b : Poly) : ev x (add a b) = ev x a + ev x b := by
  induction a generalizing b with
  | nil => simp [add, ev]
  | cons a as ih =>
    cases b with
    | nil => simp [add, ev]
    | cons b bs => simp [add, ev, ih]; grind

theorem evScale (x c : Int) (a : Poly) : ev x (scale c a) = c*ev x a := by
  induction a with
  | nil => simp [ev,scale]
  | cons a as ih => change c*a+x*ev x (scale c as) = c*(a+x*ev x as); rw [ih]; grind

theorem evNeg (x : Int) (a : Poly) : ev x (neg a) = -ev x a := by
  induction a with
  | nil => simp [ev,neg]
  | cons a as ih => change -a+x*ev x (neg as) = -(a+x*ev x as); rw [ih]; grind

theorem evSub (x : Int) (a b : Poly) : ev x (sub a b) = ev x a - ev x b := by
  simp [sub, evAdd, evNeg]; grind

theorem evMul (x : Int) (a b : Poly) : ev x (mul a b) = ev x a * ev x b := by
  induction a with
  | nil => simp [mul,ev]
  | cons a as ih => simp [mul,ev,evAdd,evScale,ih]; grind

theorem evPow (x : Int) (a : Poly) (n : Nat) : ev x (pow a n) = (ev x a)^n := by
  induction n with
  | zero => simp [pow,ev]
  | succ n ih => simp [pow,evMul,ih,Int.pow_succ]; grind

-- Literal coefficient polynomials of the complete-symmetric recurrence.
def m1 : Poly := [1,1,1]
def m2 : Poly := [-1,2,2,3]
def m3 : Poly := [1,0,0,6]
def hneg : Poly := []
def h0 : Poly := [1]
def h1 : Poly := [1, 1, 1]
def h2 : Poly := [2, 0, 1, -1, 1]
def h3 : Poly := [4, 1, 0, -1, -4, -3, 1]
def h4 : Poly := [8, 0, 1, -6, 2, -5, -5, -5, 1]
def h5 : Poly := [16, 1, -2, -16, -12, 1, 4, 7, -2, -7, 1]
def h6 : Poly := [30, 0, 0, -33, -14, -33, 8, -6, 27, 27, 5, -9, 1]
def h7 : Poly := [59, -7, -13, -68, -28, -9, 13, 25, -20, -14, 27, 47, 16, -11, 1]
def h8 : Poly := [115, -18, -34, -162, -57, -63, 98, 57, 181, -8, -36, -109, -24, 59, 31, -13, 1]
def h9 : Poly := [224, -52, -81, -338, -90, -36, 144, 121, 60, 209, 125, 99, -77, -265, -138, 55, 50, -15, 1]
def h10 : Poly := [436, -126, -196, -722, -170, -35, 646, 347, 441, -365, -75, -364, 298, 342, 116, -376, -311, 27, 73, -17, 1]
def h11 : Poly := [848, -304, -430, -1482, -229, 10, 1225, 911, 837, 410, -391, -472, -1458, -791, 233, 989, 826, -288, -523, -33, 100, -19, 1]
def h12 : Poly := [1652, -702, -972, -3054, -205, 519, 3136, 1555, 1428, -1462, -126, -1296, 1506, -1052, -1338, -2293, -520, 1668, 2152, 169, -738, -133, 131, -21, 1]
def h13 : Poly := [3216, -1572, -2085, -6282, 29, 1561, 7248, 3907, 2879, -2070, -4437, -4572, -4107, 2545, 3509, 4377, -625, -4862, -3682, 1095, 3865, 1149, -904, -281, 166, -23, 1]
def trim : Poly → Poly
  | [] => []
  | a::as => match trim as with
    | [] => if a = 0 then [] else [a]
    | b::bs => a::b::bs

def hstep (a b c d e f : Poly) : Poly :=
  trim (sub (add (sub (add (sub (mul m1 a) (mul m2 b)) (mul m3 c)) (mul m2 d)) (mul m1 e)) f)
theorem rec1 : hstep h0 hneg hneg hneg hneg hneg = h1 := by decide
theorem rec2 : hstep h1 h0 hneg hneg hneg hneg = h2 := by decide
theorem rec3 : hstep h2 h1 h0 hneg hneg hneg = h3 := by decide
theorem rec4 : hstep h3 h2 h1 h0 hneg hneg = h4 := by decide
theorem rec5 : hstep h4 h3 h2 h1 h0 hneg = h5 := by decide
theorem rec6 : hstep h5 h4 h3 h2 h1 h0 = h6 := by decide
theorem rec7 : hstep h6 h5 h4 h3 h2 h1 = h7 := by decide
theorem rec8 : hstep h7 h6 h5 h4 h3 h2 = h8 := by decide
theorem rec9 : hstep h8 h7 h6 h5 h4 h3 = h9 := by decide
theorem rec10 : hstep h9 h8 h7 h6 h5 h4 = h10 := by decide
theorem rec11 : hstep h10 h9 h8 h7 h6 h5 = h11 := by decide
theorem rec12 : hstep h11 h10 h9 h8 h7 h6 = h12 := by decide
theorem rec13 : hstep h12 h11 h10 h9 h8 h7 = h13 := by decide
-- Actual solid determinant formulas from the h sequence; i=1,2,3.
def d2 (b c d : Poly) : Poly := trim (sub (pow c 2) (mul b d))
def d3 (a b c d e : Poly) : Poly := trim (sub (add (add (sub (pow c 3) (scale 2 (mul (mul b c) d))) (mul a (pow d 2))) (mul e (pow b 2))) (mul (mul a c) e))
def d1_2 : Poly := [-1, 2, 2, 3]
theorem dcheck1_2 : d2 h0 h1 h2 = d1_2 := by decide
def d1_3 : Poly := [1, 0, 0, 6]
theorem dcheck1_3 : d3 hneg h0 h1 h2 h3 = d1_3 := by decide
def d2_2 : Poly := [0, -5, -1, -4, 10, 6, 9]
theorem dcheck2_2 : d2 h1 h2 h3 = d2_2 := by decide
def d2_3 : Poly := [0, 4, 0, 10, -16, -12, 27]
theorem dcheck2_3 : d3 h0 h1 h2 h3 h4 = d2_3 := by decide
def d3_2 : Poly := [0, 8, -9, 12, -47, -15, 4, 33, 18, 27]
theorem dcheck3_2 : d2 h2 h3 h4 = d3_2 := by decide
def d3_3 : Poly := [0, 0, -9, -10, 39, 18, 128, -156, -126, 108]
theorem dcheck3_3 : d3 h1 h2 h3 h4 h5 = d3_3 := by decide
def d4_2 : Poly := [0, -20, 23, -14, 162, -34, -94, -229, -22, 48, 108, 54, 81]
theorem dcheck4_2 : d2 h3 h4 h5 = d4_2 := by decide
def d4_3 : Poly := [0, -16, 36, -8, 133, -222, -226, -42, 243, 1374, -882, -864, 405]
theorem dcheck4_3 : d3 h2 h3 h4 h5 h6 = d4_3 := by decide
def d5_2 : Poly := [16, 32, -93, -72, -360, 519, 336, 825, -543, -739, -812, -9, 252, 351, 162, 243]
theorem dcheck5_2 : d2 h4 h5 h6 = d5_2 := by decide
def d5_3 : Poly := [16, 8, 9, -198, -357, 342, 300, 2898, -1710, -2314, -4502, 810, 11457, -3456, -4860, 1458]
theorem dcheck5_3 : d3 h3 h4 h5 h6 h7 = d5_3 := by decide
def d6_2 : Poly := [-44, 53, 333, 51, 246, -2295, -159, -1503, 4122, 3200, 2122, -3510, -3264, -2763, 153, 1080, 1134, 486, 729]
theorem dcheck6_2 : d2 h5 h6 h7 = d6_2 := by decide
def d6_3 : Poly := [48, -36, -234, 330, 225, 2484, -3267, -4752, -5859, 1302, 34866, 2286, -7809, -59382, -11232, 78030, -7776, -24300, 5103]
theorem dcheck6_3 : d3 h4 h5 h6 h7 h8 = d6_3 := by decide
def d7_2 : Poly := [31, -286, -465, 813, 543, 5409, -3264, 663, -17634, -4102, 2422, 26472, 12786, 2175, -16176, -12573, -9072, 1026, 4212, 3645, 1458, 2187]
theorem dcheck7_2 : d2 h6 h7 h8 = d7_2 := by decide
def d7_3 : Poly := [23, 64, 288, 1212, -2091, -7272, -2190, 4392, 59463, -8876, -25270, -161838, -69873, 265914, 180459, 112590, -512109, -211410, 455058, 16524, -112266, 17496]
theorem dcheck7_3 : d3 h5 h6 h7 h8 h9 = d7_3 := by decide
def d8_2 : Poly := [9, 496, -169, -2105, -1495, -9270, 16378, 4498, 54577, -30651, -37943, -108505, 2617, 63139, 120577, 36681, -11256, -66312, -44910, -28971, 4860, 15552, 11664, 4374, 6561]
theorem dcheck8_2 : d2 h7 h8 h9 = d8_2 := by decide
def d8_3 : Poly := [-9, 424, -468, -2884, 121, 4962, 53222, -18858, -86760, -221112, -76601, 686052, 419627, 418218, -1872315, -1513572, 1022748, 2164680, 2327481, -3414582, -2137995, 2342034, 336798, -489888, 59049]
theorem dcheck8_3 : d3 h6 h7 h8 h9 h10 = d8_3 := by decide
def d9_2 : Poly := [36, -958, 1512, 2850, 5723, 12939, -62422, -17109, -112473, 238806, 133982, 270027, -307251, -411813, -453438, 198639, 410556, 466713, 79421, -103059, -254466, -152820, -90396, 20169, 55404, 37179, 13122, 19683]
theorem dcheck9_2 : d2 h8 h9 h10 = d9_2 := by decide
def d9_3 : Poly := [0, -720, -378, 4006, 25341, -7470, -99259, -164532, -60777, 1083660, 545463, 138744, -4133726, -3441630, 3411828, 7476564, 11713365, -12672882, -17364542, -4828230, 16023222, 25768422, -18378900, -16655706, 10808883, 2659392, -2047032, 196830]
theorem dcheck9_3 : d3 h7 h8 h9 h10 h11 = d9_3 := by decide
def d10_2 : Poly := [144, 2320, -5836, -8584, -14910, 18982, 194955, -25656, 59667, -947733, -74912, -268723, 1963223, 1210664, 645959, -2547084, -2361045, -1289220, 1526656, 1983781, 1657720, 69378, -561789, -935658, -502200, -276291, 78003, 192456, 118098, 39366, 59049]
theorem dcheck10_2 : d2 h9 h10 h11 = d10_2 := by decide
def d10_3 : Poly := [144, -880, 7524, -5488, -47716, -72228, 26436, 916512, 468288, -708990, -5386981, -5133294, 9933161, 16200060, 23437548, -38330388, -55057839, -26361432, 62074732, 155251998, -31562775, -133952142, -131761953, 76590090, 218162160, -77850882, -110468286, 44872866, 16376256, -8266860, 649539]
theorem dcheck10_3 : d3 h8 h9 h10 h11 h12 = d10_3 := by decide
def d11_3 : Poly := [1280, 384, -13536, -32640, 19672, 463872, 286218, -1076598, -4143645, -4319134, 15144123, 21642210, 25106277, -77060524, -118316892, -21073452, 189148599, 450336942, -102470043, -500952830, -770760441, 157855918, 1411890380, 447927576, -661099410, -1470232566, 100602891, 1553675904, -213269679, -652920102, 165258468, 88730964, -32476950, 2125764]
theorem dcheck11_3 : d3 h9 h10 h11 h12 h13 = d11_3 := by decide
-- Homogeneous substitution for degree len(p)-1: V^d p(N/V).
-- For x>=0 the shifts use V=10; for the terminal bounded interval
-- N=95+110x, V=10+10x. The multiplier is always strictly positive.
def hom (N V : Poly) : Poly → Poly
  | [] => []
  | [a] => [a]
  | a::b::bs => add (scale a (pow V (bs.length+1))) (mul N (hom N V (b::bs)))

def shifted (L : Int) (p : Poly) : Poly := hom [L,1] [10] p

def pos (p : Poly) : Bool := p.headD 0 > 0 && p.all (0 ≤ ·)
def negAll (p : Poly) : Bool := p.headD 0 < 0 && p.all (· ≤ 0)
def signs (p : Poly) (L U : Int) : Bool :=
  ev 0 (hom [L] [10] p) < 0 && 0 < ev 0 (hom [U] [10] p)

theorem base1_1 : pos (shifted 20 h1) = true := by decide
theorem base1_2 : pos (shifted 20 d1_2) = true := by decide
theorem base1_3 : pos (shifted 20 d1_3) = true := by decide
theorem base2_1 : pos (shifted 20 h2) = true := by decide
theorem base2_2 : pos (shifted 20 d2_2) = true := by decide
theorem base2_3 : pos (shifted 20 d2_3) = true := by decide
theorem trans3 : signs h3 40 41 = true := by decide
theorem pos3_2 : pos (shifted 40 d3_2) = true := by decide
theorem pos3_3 : pos (shifted 40 d3_3) = true := by decide
theorem trans4 : signs h4 59 60 = true := by decide
theorem pos4_2 : pos (shifted 59 d4_2) = true := by decide
theorem pos4_3 : pos (shifted 59 d4_3) = true := by decide
theorem trans5 : signs h5 71 72 = true := by decide
theorem pos5_2 : pos (shifted 71 d5_2) = true := by decide
theorem pos5_3 : pos (shifted 71 d5_3) = true := by decide
theorem trans6 : signs h6 78 79 = true := by decide
theorem pos6_2 : pos (shifted 78 d6_2) = true := by decide
theorem pos6_3 : pos (shifted 78 d6_3) = true := by decide
theorem trans7 : signs h7 83 84 = true := by decide
theorem pos7_2 : pos (shifted 83 d7_2) = true := by decide
theorem pos7_3 : pos (shifted 83 d7_3) = true := by decide
theorem trans8 : signs h8 87 88 = true := by decide
theorem pos8_2 : pos (shifted 87 d8_2) = true := by decide
theorem pos8_3 : pos (shifted 87 d8_3) = true := by decide
theorem trans9 : signs h9 89 90 = true := by decide
theorem pos9_2 : pos (shifted 89 d9_2) = true := by decide
theorem pos9_3 : pos (shifted 89 d9_3) = true := by decide
theorem trans10 : signs d10_3 95 96 = true := by decide
theorem pos10_1 : pos (shifted 95 h10) = true := by decide
theorem pos10_2 : pos (shifted 95 d10_2) = true := by decide
theorem stop11 : negAll (hom [95,110] [10,10] d11_3) = true := by decide

theorem stop11endpoint : ev 0 (hom [110] [10] d11_3) < 0 := by decide

-- Rational semantics, proved for arbitrary coefficient lists and arguments.
-- The same polynomial ring identities apply over R.
def evQ (x : Rat) : Poly → Rat
  | [] => 0
  | a::as => (a : Rat)+x*evQ x as

theorem evQAdd (x : Rat) (a b : Poly) : evQ x (add a b) = evQ x a + evQ x b := by
  induction a generalizing b with
  | nil => simp [add,evQ]; grind
  | cons a as ih =>
    cases b with
    | nil => simp [add,evQ]; grind
    | cons b bs => simp [add,evQ,ih,Rat.intCast_add]; grind

theorem evQScale (x : Rat) (c : Int) (a : Poly) : evQ x (scale c a) = (c : Rat)*evQ x a := by
  induction a with
  | nil => simp [scale,evQ]
  | cons a as ih =>
    change ((c*a : Int) : Rat)+x*evQ x (scale c as) = (c : Rat)*((a : Rat)+x*evQ x as)
    rw [Rat.intCast_mul, ih]; grind

theorem evQNeg (x : Rat) (a : Poly) : evQ x (neg a) = -evQ x a := by
  induction a with
  | nil => simp [neg,evQ]
  | cons a as ih =>
    change ((-a : Int) : Rat)+x*evQ x (neg as) = -((a : Rat)+x*evQ x as)
    rw [Rat.intCast_neg, ih]; grind

theorem evQSub (x : Rat) (a b : Poly) : evQ x (sub a b) = evQ x a - evQ x b := by
  simp [sub,evQAdd,evQNeg]; grind

theorem evQMul (x : Rat) (a b : Poly) : evQ x (mul a b) = evQ x a * evQ x b := by
  induction a with
  | nil => simp [mul,evQ]
  | cons a as ih => simp [mul,evQ,evQAdd,evQScale,ih]; grind

theorem evQPow (x : Rat) (a : Poly) (n : Nat) : evQ x (pow a n) = (evQ x a)^n := by
  induction n with
  | zero => simp [pow,evQ]; grind
  | succ n ih => simp [pow,evQMul,ih,Rat.pow_succ]; grind

theorem evQTrim (x : Rat) (p : Poly) : evQ x (trim p) = evQ x p := by
  induction p with
  | nil => rfl
  | cons a as ih =>
    unfold trim
    cases ht : trim as with
    | nil =>
      rw [ht] at ih
      change 0 = evQ x as at ih
      change evQ x (if a = 0 then [] else [a]) = (a : Rat)+x*evQ x as
      rw [← ih]
      split <;> simp_all [evQ] <;> grind
    | cons b bs =>
      rw [ht] at ih
      change (a : Rat)+x*evQ x (b::bs) = (a : Rat)+x*evQ x as
      rw [ih]

theorem evQHom (x : Rat) (N V p : Poly) (hv : evQ x V ≠ 0) :
  evQ x (hom N V p) = (evQ x V)^(p.length-1) * evQ (evQ x N / evQ x V) p := by
  induction p with
  | nil => simp [hom,evQ]
  | cons a as ih =>
    cases as with
    | nil => simp [hom,evQ]
    | cons b bs =>
      simp only [hom,evQAdd,evQScale,evQPow,evQMul,ih,List.length_cons,Nat.succ_sub_one]
      simp only [evQ]
      rw [Rat.pow_succ]
      have hc := Rat.div_mul_cancel (a := evQ x N) hv
      grind

theorem evQNonneg (x : Rat) (p : Poly) (hx : 0 ≤ x) (hp : ∀ a ∈ p, 0 ≤ a) : 0 ≤ evQ x p := by
  induction p with
  | nil => simp [evQ]
  | cons a as ih =>
    have ha : 0 ≤ (a : Rat) := Rat.intCast_nonneg.mpr (hp a (by simp))
    have hb : ∀ b ∈ as, 0 ≤ b := by intro b hb; exact hp b (by simp [hb])
    exact Rat.add_nonneg ha (Rat.mul_nonneg hx (ih hb))

theorem evQPos (x : Rat) (p : Poly) (hx : 0 ≤ x) (hp : pos p = true) : 0 < evQ x p := by
  cases p with
  | nil => simp [pos] at hp
  | cons a as =>
    simp [pos] at hp
    have ha : 0 < a := hp.1
    have hb : ∀ b ∈ as, 0 ≤ b := hp.2.2
    have h0 := Rat.intCast_pos.mpr ha
    have h1 := Rat.mul_nonneg hx (evQNonneg x as hx hb)
    change 0 < (a : Rat)+x*evQ x as
    grind

-- A one-change coefficient sequence has at most one positive root. The
-- comparison is stronger: if p(x)>=0 and y>x>0, then p(y)>0.
theorem evQAppend (x : Rat) (a b : Poly) :
    evQ x (a++b) = evQ x a + x^a.length * evQ x b := by
  induction a with
  | nil => simp [evQ]; grind
  | cons a as ih =>
    simp [evQ,ih,Rat.pow_succ]; grind

theorem powGeOne (r : Rat) (hr : 1 ≤ r) (n : Nat) : 1 ≤ r^n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hn : 0 ≤ r := by grind
    have hh := Rat.mul_le_mul_of_nonneg_right ih hn
    rw [Rat.pow_succ]
    grind

theorem powGtOne (r : Rat) (hr : 1 < r) (n : Nat) : 1 < r^(n+1) := by
  have hh := Rat.mul_le_mul_of_nonneg_right (powGeOne r (Rat.le_of_lt hr) n) (show 0 ≤ r by grind)
  rw [Rat.pow_succ]
  grind

theorem evQMonoNonneg (x y : Rat) (p : Poly) (hx : 0 ≤ x) (hxy : x ≤ y)
    (hp : ∀ a ∈ p, 0 ≤ a) : evQ x p ≤ evQ y p := by
  induction p with
  | nil => simp [evQ]
  | cons a as ih =>
    have hb : ∀ b ∈ as, 0 ≤ b := by intro b hb; exact hp b (by simp [hb])
    have hn := evQNonneg x as hx hb
    have hy : 0 ≤ y := by grind
    have hh := Rat.mul_le_mul_of_nonneg_right hxy hn
    have hj := Rat.mul_le_mul_of_nonneg_left (ih hb) hy
    simp only [evQ]
    grind

theorem evQNegPrefix (x r : Rat) (n : Poly) (hx : 0 < x) (hr : 1 < r)
    (hn : ∀ a ∈ n, a ≤ 0) : r^n.length * evQ x n ≤ evQ (r*x) n := by
  induction n with
  | nil => simp [evQ]
  | cons a as ih =>
    have haI : a ≤ 0 := hn a (by simp)
    have haN : 0 ≤ (-(a : Rat)) := by
      rw [← Rat.intCast_neg]; exact Rat.intCast_nonneg.mpr (by omega)
    have htail : ∀ b ∈ as, b ≤ 0 := by intro b hb; exact hn b (by simp [hb])
    have hrx : 0 ≤ r*x := Rat.mul_nonneg (by grind) (by grind)
    have h1 := Rat.mul_le_mul_of_nonneg_left (ih htail) hrx
    have h2 := Rat.mul_nonneg (show 0 ≤ r^(as.length+1)-1 by have := powGeOne r (Rat.le_of_lt hr) (as.length+1); grind) haN
    simp only [List.length_cons, evQ, Rat.pow_succ] at *
    grind

theorem evQNegPrefixStrict (x r : Rat) (a : Int) (as : Poly) (hx : 0 < x) (hr : 1 < r)
    (ha : a < 0) (hn : ∀ b ∈ as, b ≤ 0) :
    r^(as.length+1)*evQ x (a::as) < evQ (r*x) (a::as) := by
  have haP : 0 < (-(a : Rat)) := by
    rw [← Rat.intCast_neg]; exact Rat.intCast_pos.mpr (by omega)
  have hrx : 0 ≤ r*x := Rat.mul_nonneg (by grind) (by grind)
  have h1 := Rat.mul_le_mul_of_nonneg_left (evQNegPrefix x r as hx hr hn) hrx
  have h2 := Rat.mul_pos (show 0 < r^(as.length+1)-1 by have := powGtOne r hr as.length; grind) haP
  simp only [evQ,Rat.pow_succ] at *
  grind

theorem mulPowQ (a b : Rat) (n : Nat) : (a*b)^n = a^n*b^n := by
  induction n with
  | zero => simp
  | succ n ih => rw [Rat.pow_succ, ih, Rat.pow_succ, Rat.pow_succ]; grind

theorem oneChangeStrict (x y : Rat) (a : Int) (as p : Poly) (hx : 0 < x) (hxy : x < y)
    (ha : a < 0) (hn : ∀ b ∈ as, b ≤ 0) (hp : ∀ c ∈ p, 0 ≤ c)
    (hval : 0 ≤ evQ x ((a::as)++p)) : 0 < evQ y ((a::as)++p) := by
  let r := y/x
  have hr : 1 < r := (Rat.lt_div_iff hx).2 (by grind)
  have hy : y = r*x := (Rat.div_mul_cancel (a := y) (Rat.ne_of_gt hx)).symm
  have hneg := evQNegPrefixStrict x r a as hx hr ha hn
  have hpos := evQMonoNonneg x y p (Rat.le_of_lt hx) (Rat.le_of_lt hxy) hp
  have hpow : 0 < y^(as.length+1) := Rat.pow_pos (by grind)
  have h1 := Rat.mul_le_mul_of_nonneg_left hpos (Rat.le_of_lt hpow)
  have hpoweq : y^(as.length+1) = r^(as.length+1)*x^(as.length+1) := by
    rw [hy, mulPowQ]
  rw [← hy] at hneg
  rw [evQAppend] at hval ⊢
  simp only [List.length_cons] at hval ⊢
  have h2 := Rat.mul_nonneg (Rat.le_of_lt (Rat.pow_pos (n := as.length+1) (show 0 < r by grind))) hval
  have h3 : y^(as.length+1)*evQ x p = r^(as.length+1)*(x^(as.length+1)*evQ x p) := by rw [hpoweq]; grind
  rw [h3] at h1
  rw [Rat.mul_add] at h2
  have hl := (Rat.add_lt_add_right (c := r^(as.length+1)*(x^(as.length+1)*evQ x p))).mpr hneg
  have hh := (Rat.add_le_add_left (c := evQ y (a::as))).mpr h1
  clear hn hp hval hxy hx hpos hneg h1 hpow h3 hpoweq hy hr
  grind

-- Connect the exact sign-block certificates to the general crossing lemma.
def splitCheck (p : Poly) (k : Nat) : Bool :=
  p.headD 0 < 0 && (p.take k).all (· ≤ 0) && (p.drop k).all (0 ≤ ·) && (p.drop k).headD 0 > 0

theorem splitSound (p : Poly) (k : Nat) (hk : 0 < k) (hc : splitCheck p k = true)
    (x y : Rat) (hx : 0 < x) (hxy : x < y) (hv : 0 ≤ evQ x p) : 0 < evQ y p := by
  cases p with
  | nil => simp [splitCheck] at hc
  | cons a as =>
    obtain ⟨j,rfl⟩ : ∃ j, k=j+1 := ⟨k-1,by omega⟩
    simp [splitCheck] at hc
    have he : (a::as.take j)++as.drop j = a::as := by simp
    rw [← he] at hv ⊢
    exact oneChangeStrict x y a (as.take j) (as.drop j) hx hxy hc.1.1.1 hc.1.1.2.2 hc.1.2 hv

theorem split3 : splitCheck (shifted 20 h3) 3 = true := by decide
theorem split4 : splitCheck (shifted 40 h4) 3 = true := by decide
theorem split5 : splitCheck (shifted 59 h5) 2 = true := by decide
theorem split6 : splitCheck (shifted 71 h6) 2 = true := by decide
theorem split7 : splitCheck (shifted 78 h7) 2 = true := by decide
theorem split8 : splitCheck (shifted 83 h8) 1 = true := by decide
theorem split9 : splitCheck (shifted 87 h9) 1 = true := by decide
theorem split10 : splitCheck (shifted 89 d10_3) 3 = true := by decide

#print axioms evAdd
#print axioms evScale
#print axioms evNeg
#print axioms evSub
#print axioms evMul
#print axioms evPow
#print axioms rec1
#print axioms rec2
#print axioms rec3
#print axioms rec4
#print axioms rec5
#print axioms rec6
#print axioms rec7
#print axioms rec8
#print axioms rec9
#print axioms rec10
#print axioms rec11
#print axioms rec12
#print axioms rec13
#print axioms dcheck1_2
#print axioms dcheck1_3
#print axioms dcheck2_2
#print axioms dcheck2_3
#print axioms dcheck3_2
#print axioms dcheck3_3
#print axioms dcheck4_2
#print axioms dcheck4_3
#print axioms dcheck5_2
#print axioms dcheck5_3
#print axioms dcheck6_2
#print axioms dcheck6_3
#print axioms dcheck7_2
#print axioms dcheck7_3
#print axioms dcheck8_2
#print axioms dcheck8_3
#print axioms dcheck9_2
#print axioms dcheck9_3
#print axioms dcheck10_2
#print axioms dcheck10_3
#print axioms dcheck11_3
#print axioms base1_1
#print axioms base1_2
#print axioms base1_3
#print axioms base2_1
#print axioms base2_2
#print axioms base2_3
#print axioms trans3
#print axioms pos3_2
#print axioms pos3_3
#print axioms trans4
#print axioms pos4_2
#print axioms pos4_3
#print axioms trans5
#print axioms pos5_2
#print axioms pos5_3
#print axioms trans6
#print axioms pos6_2
#print axioms pos6_3
#print axioms trans7
#print axioms pos7_2
#print axioms pos7_3
#print axioms trans8
#print axioms pos8_2
#print axioms pos8_3
#print axioms trans9
#print axioms pos9_2
#print axioms pos9_3
#print axioms trans10
#print axioms pos10_1
#print axioms pos10_2
#print axioms stop11
#print axioms stop11endpoint


#print axioms evQAdd
#print axioms evQScale
#print axioms evQNeg
#print axioms evQSub
#print axioms evQMul
#print axioms evQPow
#print axioms evQTrim
#print axioms evQHom
#print axioms evQNonneg
#print axioms evQPos


#print axioms evQAppend
#print axioms powGeOne
#print axioms powGtOne
#print axioms evQMonoNonneg
#print axioms evQNegPrefix
#print axioms evQNegPrefixStrict
#print axioms mulPowQ
#print axioms oneChangeStrict


#print axioms splitSound
#print axioms split3
#print axioms split4
#print axioms split5
#print axioms split6
#print axioms split7
#print axioms split8
#print axioms split9
#print axioms split10

end PFRank3Low96
