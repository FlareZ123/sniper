import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace A1Pauli

def p2 : List Int → Int
  | [] => 0
  | a::xs => a^2 + p2 xs

def p4 : List Int → Int
  | [] => 0
  | a::xs => a^4 + p4 xs

def p6 : List Int → Int
  | [] => 0
  | a::xs => a^6 + p6 xs

def cross (a : Int) : List Int → Int
  | [] => 0
  | b::xs => (a+b)^6 + (a-b)^6 + cross a xs

def pairs : List Int → Int
  | [] => 0
  | a::xs => cross a xs + pairs xs

theorem pair_binomial (a b : Int) :
  (a+b)^6 + (a-b)^6 = 2*(a^6+b^6) + 30*(a^4*b^2 + a^2*b^4) := by grind

theorem cross_formula (a : Int) (xs : List Int) :
  cross a xs = 2*(xs.length : Int)*a^6 + 2*p6 xs + 30*(a^4*p2 xs+a^2*p4 xs) := by
  induction xs with
  | nil => simp [cross,p2,p4,p6]
  | cons b xs ih =>
    simp only [cross,p2,p4,p6,List.length_cons,Int.natCast_succ]
    rw [pair_binomial, ih]
    grind

theorem pair_identity (xs : List Int) :
  30*p4 xs*p2 xs = 2*(16-(xs.length : Int))*p6 xs + pairs xs := by
  induction xs with
  | nil => simp [p2,p4,p6,pairs]
  | cons a xs ih =>
    simp only [p2,p4,p6,pairs,List.length_cons,Int.natCast_succ]
    rw [cross_formula]
    grind

def l2_0 (v0 v1 x0 x1 : Int) : Int :=
  v0*x0 + v1*x1

def l2_1 (v0 v1 x0 x1 : Int) : Int :=
  v1*x0 + (-v0)*x1

theorem frame2 (v0 v1 x0 x1 : Int) :
  p2 [l2_0 v0 v1 x0 x1, l2_1 v0 v1 x0 x1] = (v0^2 + v1^2)*(x0^2 + x1^2) := by
  simp only [p2, l2_0, l2_1]
  grind

theorem moment2 (v0 v1 x0 x1 : Int) :
  30*p4 [l2_0 v0 v1 x0 x1, l2_1 v0 v1 x0 x1]*(v0^2 + v1^2)*(x0^2 + x1^2) = 28*p6 [l2_0 v0 v1 x0 x1, l2_1 v0 v1 x0 x1] + pairs [l2_0 v0 v1 x0 x1, l2_1 v0 v1 x0 x1] := by
  have h := pair_identity [l2_0 v0 v1 x0 x1, l2_1 v0 v1 x0 x1]
  rw [frame2] at h
  simp only [List.length_cons,List.length_nil,Int.natCast_succ,Int.natCast_zero] at h
  grind

def l4_0 (v0 v1 v2 v3 x0 x1 x2 x3 : Int) : Int :=
  v0*x0 + v1*x1 + v2*x2 + v3*x3

def l4_1 (v0 v1 v2 v3 x0 x1 x2 x3 : Int) : Int :=
  v1*x0 + (-v0)*x1 + v3*x2 + (-v2)*x3

def l4_2 (v0 v1 v2 v3 x0 x1 x2 x3 : Int) : Int :=
  v3*x0 + v2*x1 + (-v1)*x2 + (-v0)*x3

def l4_3 (v0 v1 v2 v3 x0 x1 x2 x3 : Int) : Int :=
  v2*x0 + (-v3)*x1 + (-v0)*x2 + v1*x3

theorem frame4 (v0 v1 v2 v3 x0 x1 x2 x3 : Int) :
  p2 [l4_0 v0 v1 v2 v3 x0 x1 x2 x3, l4_1 v0 v1 v2 v3 x0 x1 x2 x3, l4_2 v0 v1 v2 v3 x0 x1 x2 x3, l4_3 v0 v1 v2 v3 x0 x1 x2 x3] = (v0^2 + v1^2 + v2^2 + v3^2)*(x0^2 + x1^2 + x2^2 + x3^2) := by
  simp only [p2, l4_0, l4_1, l4_2, l4_3]
  grind

theorem moment4 (v0 v1 v2 v3 x0 x1 x2 x3 : Int) :
  30*p4 [l4_0 v0 v1 v2 v3 x0 x1 x2 x3, l4_1 v0 v1 v2 v3 x0 x1 x2 x3, l4_2 v0 v1 v2 v3 x0 x1 x2 x3, l4_3 v0 v1 v2 v3 x0 x1 x2 x3]*(v0^2 + v1^2 + v2^2 + v3^2)*(x0^2 + x1^2 + x2^2 + x3^2) = 24*p6 [l4_0 v0 v1 v2 v3 x0 x1 x2 x3, l4_1 v0 v1 v2 v3 x0 x1 x2 x3, l4_2 v0 v1 v2 v3 x0 x1 x2 x3, l4_3 v0 v1 v2 v3 x0 x1 x2 x3] + pairs [l4_0 v0 v1 v2 v3 x0 x1 x2 x3, l4_1 v0 v1 v2 v3 x0 x1 x2 x3, l4_2 v0 v1 v2 v3 x0 x1 x2 x3, l4_3 v0 v1 v2 v3 x0 x1 x2 x3] := by
  have h := pair_identity [l4_0 v0 v1 v2 v3 x0 x1 x2 x3, l4_1 v0 v1 v2 v3 x0 x1 x2 x3, l4_2 v0 v1 v2 v3 x0 x1 x2 x3, l4_3 v0 v1 v2 v3 x0 x1 x2 x3]
  rw [frame4] at h
  simp only [List.length_cons,List.length_nil,Int.natCast_succ,Int.natCast_zero] at h
  grind

def l8_0 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  v0*x0 + v1*x1 + v2*x2 + v3*x3 + v4*x4 + v5*x5 + v6*x6 + v7*x7

def l8_1 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  v1*x0 + (-v0)*x1 + v3*x2 + (-v2)*x3 + v5*x4 + (-v4)*x5 + v7*x6 + (-v6)*x7

def l8_2 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  v3*x0 + v2*x1 + (-v1)*x2 + (-v0)*x3 + v7*x4 + v6*x5 + (-v5)*x6 + (-v4)*x7

def l8_3 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  v6*x0 + (-v7)*x1 + (-v4)*x2 + v5*x3 + v2*x4 + (-v3)*x5 + (-v0)*x6 + v1*x7

def l8_4 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  v7*x0 + v6*x1 + v5*x2 + v4*x3 + (-v3)*x4 + (-v2)*x5 + (-v1)*x6 + (-v0)*x7

def l8_5 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  v4*x0 + (-v5)*x1 + v6*x2 + (-v7)*x3 + (-v0)*x4 + v1*x5 + (-v2)*x6 + v3*x7

def l8_6 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  v5*x0 + v4*x1 + (-v7)*x2 + (-v6)*x3 + (-v1)*x4 + (-v0)*x5 + v3*x6 + v2*x7

def l8_7 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  v2*x0 + (-v3)*x1 + (-v0)*x2 + v1*x3 + (-v6)*x4 + v7*x5 + v4*x6 + (-v5)*x7

theorem frame8 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) :
  p2 [l8_0 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_1 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_2 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_3 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_4 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_5 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_6 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_7 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7] = (v0^2 + v1^2 + v2^2 + v3^2 + v4^2 + v5^2 + v6^2 + v7^2)*(x0^2 + x1^2 + x2^2 + x3^2 + x4^2 + x5^2 + x6^2 + x7^2) := by
  simp only [p2, l8_0, l8_1, l8_2, l8_3, l8_4, l8_5, l8_6, l8_7]
  grind

theorem moment8 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) :
  30*p4 [l8_0 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_1 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_2 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_3 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_4 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_5 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_6 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_7 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7]*(v0^2 + v1^2 + v2^2 + v3^2 + v4^2 + v5^2 + v6^2 + v7^2)*(x0^2 + x1^2 + x2^2 + x3^2 + x4^2 + x5^2 + x6^2 + x7^2) = 16*p6 [l8_0 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_1 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_2 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_3 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_4 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_5 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_6 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_7 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7] + pairs [l8_0 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_1 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_2 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_3 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_4 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_5 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_6 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_7 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7] := by
  have h := pair_identity [l8_0 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_1 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_2 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_3 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_4 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_5 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_6 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, l8_7 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7]
  rw [frame8] at h
  simp only [List.length_cons,List.length_nil,Int.natCast_succ,Int.natCast_zero] at h
  grind

#print axioms pair_identity
#print axioms frame2
#print axioms frame4
#print axioms frame8
#print axioms moment2
#print axioms moment4
#print axioms moment8

-- Phase averaging leaves a positive cubic in squared moduli.  The formula
-- covers real, complex and quaternionic lines (c = 15, 9, 6).
def ps1 : List Int → Int
  | [] => 0
  | a::xs => a + ps1 xs

def ps3 : List Int → Int
  | [] => 0
  | a::xs => a^3 + ps3 xs

def pcross (c a : Int) : List Int → Int
  | [] => 0
  | b::xs => a^3+b^3+c*(a^2*b+a*b^2)+pcross c a xs

def ppairs (c : Int) : List Int → Int
  | [] => 0
  | a::xs => pcross c a xs + ppairs c xs

theorem pcross_formula (c a : Int) (xs : List Int) :
  pcross c a xs = (xs.length : Int)*a^3 + ps3 xs + c*(a^2*ps1 xs+a*p2 xs) := by
  induction xs with
  | nil => simp [pcross,ps1,p2,ps3]
  | cons b xs ih =>
    simp only [pcross,ps1,p2,ps3,List.length_cons,Int.natCast_succ]
    rw [ih]
    grind

theorem phase_pair_identity (c : Int) (xs : List Int) :
  c*p2 xs*ps1 xs = (c+1-(xs.length : Int))*ps3 xs + ppairs c xs := by
  induction xs with
  | nil => simp [p2,ps1,ps3,ppairs]
  | cons a xs ih =>
    simp only [p2,ps1,ps3,ppairs,List.length_cons,Int.natCast_succ]
    rw [pcross_formula]
    grind

-- Exact averaging over a phase: odd scalar moments vanish, and the
-- second inner-product moment is AB/b.  The following is cleared of b.
theorem phase_coeff (b A B : Int) :
  b*(A+B)^3+12*(A+B)*A*B = b*(A^3+B^3)+(3*b+12)*(A^2*B+A*B^2) := by grind

-- Eisenstein integer coordinates: omega^2+omega+1=0. The squared
-- complex modulus is u^2-u*v+v^2, so the twirl is a polynomial identity
-- valid over arbitrary real coefficients as well.
def mulE (a b c d : Int) : Int × Int := (a*c-b*d,a*d+b*c-b*d)
def conjE (a b : Int) : Int × Int := (a-b,-b)
def normE (a b : Int) : Int := a^2-a*b+b^2
def omega (k : Nat) : Int × Int := if k%3=0 then (1,0) else if k%3=1 then (0,1) else (-1,-1)

def w3_0_0 (v0a v0b v1a v1b v2a v2b x0a x0b x1a x1b x2a x2b : Int) : Int :=
  let t0 := mulE (omega 0).1 (omega 0).2 v0a v0b
  let s0 := mulE (conjE t0.1 t0.2).1 (conjE t0.1 t0.2).2 x0a x0b
  let t1 := mulE (omega 0).1 (omega 0).2 v1a v1b
  let s1 := mulE (conjE t1.1 t1.2).1 (conjE t1.1 t1.2).2 x1a x1b
  let t2 := mulE (omega 0).1 (omega 0).2 v2a v2b
  let s2 := mulE (conjE t2.1 t2.2).1 (conjE t2.1 t2.2).2 x2a x2b
  normE (s0.1+s1.1+s2.1) (s0.2+s1.2+s2.2)

def w3_0_1 (v0a v0b v1a v1b v2a v2b x0a x0b x1a x1b x2a x2b : Int) : Int :=
  let t0 := mulE (omega 0).1 (omega 0).2 v0a v0b
  let s0 := mulE (conjE t0.1 t0.2).1 (conjE t0.1 t0.2).2 x0a x0b
  let t1 := mulE (omega 1).1 (omega 1).2 v1a v1b
  let s1 := mulE (conjE t1.1 t1.2).1 (conjE t1.1 t1.2).2 x1a x1b
  let t2 := mulE (omega 2).1 (omega 2).2 v2a v2b
  let s2 := mulE (conjE t2.1 t2.2).1 (conjE t2.1 t2.2).2 x2a x2b
  normE (s0.1+s1.1+s2.1) (s0.2+s1.2+s2.2)

def w3_0_2 (v0a v0b v1a v1b v2a v2b x0a x0b x1a x1b x2a x2b : Int) : Int :=
  let t0 := mulE (omega 0).1 (omega 0).2 v0a v0b
  let s0 := mulE (conjE t0.1 t0.2).1 (conjE t0.1 t0.2).2 x0a x0b
  let t1 := mulE (omega 2).1 (omega 2).2 v1a v1b
  let s1 := mulE (conjE t1.1 t1.2).1 (conjE t1.1 t1.2).2 x1a x1b
  let t2 := mulE (omega 4).1 (omega 4).2 v2a v2b
  let s2 := mulE (conjE t2.1 t2.2).1 (conjE t2.1 t2.2).2 x2a x2b
  normE (s0.1+s1.1+s2.1) (s0.2+s1.2+s2.2)

def w3_1_0 (v0a v0b v1a v1b v2a v2b x0a x0b x1a x1b x2a x2b : Int) : Int :=
  let t0 := mulE (omega 0).1 (omega 0).2 v2a v2b
  let s0 := mulE (conjE t0.1 t0.2).1 (conjE t0.1 t0.2).2 x0a x0b
  let t1 := mulE (omega 0).1 (omega 0).2 v0a v0b
  let s1 := mulE (conjE t1.1 t1.2).1 (conjE t1.1 t1.2).2 x1a x1b
  let t2 := mulE (omega 0).1 (omega 0).2 v1a v1b
  let s2 := mulE (conjE t2.1 t2.2).1 (conjE t2.1 t2.2).2 x2a x2b
  normE (s0.1+s1.1+s2.1) (s0.2+s1.2+s2.2)

def w3_1_1 (v0a v0b v1a v1b v2a v2b x0a x0b x1a x1b x2a x2b : Int) : Int :=
  let t0 := mulE (omega 2).1 (omega 2).2 v2a v2b
  let s0 := mulE (conjE t0.1 t0.2).1 (conjE t0.1 t0.2).2 x0a x0b
  let t1 := mulE (omega 0).1 (omega 0).2 v0a v0b
  let s1 := mulE (conjE t1.1 t1.2).1 (conjE t1.1 t1.2).2 x1a x1b
  let t2 := mulE (omega 1).1 (omega 1).2 v1a v1b
  let s2 := mulE (conjE t2.1 t2.2).1 (conjE t2.1 t2.2).2 x2a x2b
  normE (s0.1+s1.1+s2.1) (s0.2+s1.2+s2.2)

def w3_1_2 (v0a v0b v1a v1b v2a v2b x0a x0b x1a x1b x2a x2b : Int) : Int :=
  let t0 := mulE (omega 4).1 (omega 4).2 v2a v2b
  let s0 := mulE (conjE t0.1 t0.2).1 (conjE t0.1 t0.2).2 x0a x0b
  let t1 := mulE (omega 0).1 (omega 0).2 v0a v0b
  let s1 := mulE (conjE t1.1 t1.2).1 (conjE t1.1 t1.2).2 x1a x1b
  let t2 := mulE (omega 2).1 (omega 2).2 v1a v1b
  let s2 := mulE (conjE t2.1 t2.2).1 (conjE t2.1 t2.2).2 x2a x2b
  normE (s0.1+s1.1+s2.1) (s0.2+s1.2+s2.2)

def w3_2_0 (v0a v0b v1a v1b v2a v2b x0a x0b x1a x1b x2a x2b : Int) : Int :=
  let t0 := mulE (omega 0).1 (omega 0).2 v1a v1b
  let s0 := mulE (conjE t0.1 t0.2).1 (conjE t0.1 t0.2).2 x0a x0b
  let t1 := mulE (omega 0).1 (omega 0).2 v2a v2b
  let s1 := mulE (conjE t1.1 t1.2).1 (conjE t1.1 t1.2).2 x1a x1b
  let t2 := mulE (omega 0).1 (omega 0).2 v0a v0b
  let s2 := mulE (conjE t2.1 t2.2).1 (conjE t2.1 t2.2).2 x2a x2b
  normE (s0.1+s1.1+s2.1) (s0.2+s1.2+s2.2)

def w3_2_1 (v0a v0b v1a v1b v2a v2b x0a x0b x1a x1b x2a x2b : Int) : Int :=
  let t0 := mulE (omega 1).1 (omega 1).2 v1a v1b
  let s0 := mulE (conjE t0.1 t0.2).1 (conjE t0.1 t0.2).2 x0a x0b
  let t1 := mulE (omega 2).1 (omega 2).2 v2a v2b
  let s1 := mulE (conjE t1.1 t1.2).1 (conjE t1.1 t1.2).2 x1a x1b
  let t2 := mulE (omega 0).1 (omega 0).2 v0a v0b
  let s2 := mulE (conjE t2.1 t2.2).1 (conjE t2.1 t2.2).2 x2a x2b
  normE (s0.1+s1.1+s2.1) (s0.2+s1.2+s2.2)

def w3_2_2 (v0a v0b v1a v1b v2a v2b x0a x0b x1a x1b x2a x2b : Int) : Int :=
  let t0 := mulE (omega 2).1 (omega 2).2 v1a v1b
  let s0 := mulE (conjE t0.1 t0.2).1 (conjE t0.1 t0.2).2 x0a x0b
  let t1 := mulE (omega 4).1 (omega 4).2 v2a v2b
  let s1 := mulE (conjE t1.1 t1.2).1 (conjE t1.1 t1.2).2 x1a x1b
  let t2 := mulE (omega 0).1 (omega 0).2 v0a v0b
  let s2 := mulE (conjE t2.1 t2.2).1 (conjE t2.1 t2.2).2 x2a x2b
  normE (s0.1+s1.1+s2.1) (s0.2+s1.2+s2.2)

theorem weyl3_twirl (v0a v0b v1a v1b v2a v2b x0a x0b x1a x1b x2a x2b : Int) :
  ps1 [w3_0_0 v0a v0b v1a v1b v2a v2b x0a x0b x1a x1b x2a x2b, w3_0_1 v0a v0b v1a v1b v2a v2b x0a x0b x1a x1b x2a x2b, w3_0_2 v0a v0b v1a v1b v2a v2b x0a x0b x1a x1b x2a x2b, w3_1_0 v0a v0b v1a v1b v2a v2b x0a x0b x1a x1b x2a x2b, w3_1_1 v0a v0b v1a v1b v2a v2b x0a x0b x1a x1b x2a x2b, w3_1_2 v0a v0b v1a v1b v2a v2b x0a x0b x1a x1b x2a x2b, w3_2_0 v0a v0b v1a v1b v2a v2b x0a x0b x1a x1b x2a x2b, w3_2_1 v0a v0b v1a v1b v2a v2b x0a x0b x1a x1b x2a x2b, w3_2_2 v0a v0b v1a v1b v2a v2b x0a x0b x1a x1b x2a x2b] =
  3*(normE v0a v0b+normE v1a v1b+normE v2a v2b)*(normE x0a x0b+normE x1a x1b+normE x2a x2b) := by
  simp [ps1, w3_0_0, w3_0_1, w3_0_2, w3_1_0, w3_1_1, w3_1_2, w3_2_0, w3_2_1, w3_2_2, omega, mulE, conjE, normE]
  grind

def tw4_0_0 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  (v0*x0) + (v4*x4) + (v1*x1) + (v5*x5) + (v2*x2) + (v6*x6) + (v3*x3) + (v7*x7)

def tw4_0_1 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  (-v4*x0) + (v0*x4) + (v5*x1) + (-v1*x5) + (-v6*x2) + (v2*x6) + (v7*x3) + (-v3*x7)

def tw4_0_2 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  (v0*x0) + (v4*x4) + (v1*x1) + (v5*x5) + (-v2*x2) + (-v6*x6) + (-v3*x3) + (-v7*x7)

def tw4_0_3 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  (-v4*x0) + (v0*x4) + (v5*x1) + (-v1*x5) + (v6*x2) + (-v2*x6) + (-v7*x3) + (v3*x7)

def tw4_1_0 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  (-v5*x0) + (v1*x4) + (-v4*x1) + (v0*x5) + (-v7*x2) + (v3*x6) + (-v6*x3) + (v2*x7)

def tw4_1_1 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  (v1*x0) + (v5*x4) + (-v0*x1) + (-v4*x5) + (v3*x2) + (v7*x6) + (-v2*x3) + (-v6*x7)

def tw4_1_2 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  (-v5*x0) + (v1*x4) + (-v4*x1) + (v0*x5) + (v7*x2) + (-v3*x6) + (v6*x3) + (-v2*x7)

def tw4_1_3 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  (v1*x0) + (v5*x4) + (-v0*x1) + (-v4*x5) + (-v3*x2) + (-v7*x6) + (v2*x3) + (v6*x7)

def tw4_2_0 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  (v2*x0) + (v6*x4) + (v3*x1) + (v7*x5) + (v0*x2) + (v4*x6) + (v1*x3) + (v5*x7)

def tw4_2_1 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  (-v6*x0) + (v2*x4) + (v7*x1) + (-v3*x5) + (-v4*x2) + (v0*x6) + (v5*x3) + (-v1*x7)

def tw4_2_2 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  (v2*x0) + (v6*x4) + (v3*x1) + (v7*x5) + (-v0*x2) + (-v4*x6) + (-v1*x3) + (-v5*x7)

def tw4_2_3 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  (-v6*x0) + (v2*x4) + (v7*x1) + (-v3*x5) + (v4*x2) + (-v0*x6) + (-v5*x3) + (v1*x7)

def tw4_3_0 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  (-v7*x0) + (v3*x4) + (-v6*x1) + (v2*x5) + (-v5*x2) + (v1*x6) + (-v4*x3) + (v0*x7)

def tw4_3_1 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  (v3*x0) + (v7*x4) + (-v2*x1) + (-v6*x5) + (v1*x2) + (v5*x6) + (-v0*x3) + (-v4*x7)

def tw4_3_2 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  (-v7*x0) + (v3*x4) + (-v6*x1) + (v2*x5) + (v5*x2) + (-v1*x6) + (v4*x3) + (-v0*x7)

def tw4_3_3 (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) : Int :=
  (v3*x0) + (v7*x4) + (-v2*x1) + (-v6*x5) + (-v1*x2) + (-v5*x6) + (v0*x3) + (v4*x7)

theorem complex4_twirl (v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7 : Int) :
  p2 [tw4_0_0 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, tw4_0_1 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, tw4_0_2 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, tw4_0_3 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, tw4_1_0 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, tw4_1_1 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, tw4_1_2 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, tw4_1_3 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, tw4_2_0 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, tw4_2_1 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, tw4_2_2 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, tw4_2_3 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, tw4_3_0 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, tw4_3_1 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, tw4_3_2 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7, tw4_3_3 v0 v1 v2 v3 v4 v5 v6 v7 x0 x1 x2 x3 x4 x5 x6 x7] =
  2*(v0^2 + v1^2 + v2^2 + v3^2 + v4^2 + v5^2 + v6^2 + v7^2)*(x0^2 + x1^2 + x2^2 + x3^2 + x4^2 + x5^2 + x6^2 + x7^2) := by
  simp only [p2, tw4_0_0, tw4_0_1, tw4_0_2, tw4_0_3, tw4_1_0, tw4_1_1, tw4_1_2, tw4_1_3, tw4_2_0, tw4_2_1, tw4_2_2, tw4_2_3, tw4_3_0, tw4_3_1, tw4_3_2, tw4_3_3]
  grind

#print axioms phase_pair_identity
#print axioms phase_coeff
#print axioms weyl3_twirl
#print axioms complex4_twirl
end A1Pauli
