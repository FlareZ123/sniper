import ScherbakDisk125

namespace ScherbakGapThree125
open ScherbakDisk125

-- Bivariate polynomial, outer degree in k and inner degree in H.
abbrev BP := List Poly

def badd : BP -> BP -> BP
  | [], q => q
  | p, [] => p
  | a::p, b::q => add a b :: badd p q

def bneg (p : BP) : BP := p.map neg
def bsub (p q : BP) : BP := badd p (bneg q)
def bscale (a : Poly) (p : BP) : BP := p.map (mul a)
def bmul : BP -> BP -> BP
  | [], _ => []
  | a::p, q => badd (bscale a q) ([] :: bmul p q)

def beval (k H : Int) : BP -> Int
  | [] => 0
  | a::p => eval H a + k * beval k H p

theorem beval_add (k H : Int) (p q : BP) :
    beval k H (badd p q) = beval k H p + beval k H q := by
  induction p generalizing q with
  | nil => simp [badd, beval]
  | cons a p ih =>
    cases q with
    | nil => simp [badd, beval]
    | cons b q =>
      simp [badd, beval, eval_add, ih, Int.mul_add]
      omega

theorem beval_neg (k H : Int) (p : BP) :
    beval k H (bneg p) = -beval k H p := by
  induction p with
  | nil => simp [bneg, beval]
  | cons a p ih =>
    change beval k H (neg a :: bneg p) = -beval k H (a :: p)
    simp [beval, eval_neg, ih, Int.mul_neg]
    omega

theorem beval_sub (k H : Int) (p q : BP) :
    beval k H (bsub p q) = beval k H p - beval k H q := by
  simp [bsub, beval_add, beval_neg, Int.sub_eq_add_neg]

theorem beval_scale (k H : Int) (a : Poly) (p : BP) :
    beval k H (bscale a p) = eval H a * beval k H p := by
  induction p with
  | nil => simp [bscale, beval]
  | cons b p ih =>
    change beval k H (mul a b :: bscale a p) = eval H a * beval k H (b :: p)
    simp [beval, eval_mul, ih, Int.mul_add, Int.mul_left_comm]

theorem beval_mul (k H : Int) (p q : BP) :
    beval k H (bmul p q) = beval k H p * beval k H q := by
  induction p with
  | nil => simp [bmul, beval]
  | cons a p ih =>
    simp [bmul, beval, beval_add, beval_scale, ih, eval, Int.add_mul, Int.mul_assoc]

def bn (a : Int) : BP := [[a]]
instance : OfNat BP n where ofNat := bn n
instance : Add BP where add := badd
instance : Sub BP where sub := bsub
instance : Mul BP where mul := bmul
instance : Neg BP where neg := bneg

def K : BP := [[], [1]]
def HH : BP := [[0, 1]]
def power (p : BP) : Nat -> BP
  | 0 => 1
  | j+1 => p * power p j
instance : HPow BP Nat BP where hPow := power

theorem beval_num (k H a : Int) : beval k H (bn a) = a := by simp [beval, bn, eval]
theorem beval_K (k H : Int) : beval k H K = k := by simp [K, beval, eval]
theorem beval_HH (k H : Int) : beval k H HH = H := by simp [HH, beval, eval]
theorem beval_power (k H : Int) (p : BP) (j : Nat) :
    beval k H (power p j) = (beval k H p)^j := by
  induction j with
  | zero =>
    change beval k H (bn 1) = (beval k H p)^0
    rw [beval_num, Int.pow_zero]
  | succ j ih =>
    change beval k H (bmul p (power p j)) = (beval k H p)^(j+1)
    rw [beval_mul, ih, Int.pow_succ, Int.mul_comm]

def bnn : BP -> Bool
  | [] => true
  | a::p => nn a && bnn p

def bpos (p : BP) : Bool := pos (p.headD []) && bnn p

def positiveSome : Poly -> Bool
  | [] => false
  | a::p => decide (0 < a) || positiveSome p

def bposY (p : BP) : Bool := positiveSome (p.headD []) && bnn p

theorem eval_pos_some (x : Int) (hx : 0 < x) (p : Poly)
    (hn : nn p = true) (hp : positiveSome p = true) : 0 < eval x p := by
  induction p with
  | nil => simp [positiveSome] at hp
  | cons a p ih =>
    simp [positiveSome] at hp
    simp [nn] at hn
    have hnn := Int.mul_nonneg (Int.le_of_lt hx) (eval_nn x (Int.le_of_lt hx) p hn.2)
    rcases hp with h | h
    · simp [eval]
      omega
    · have hpos := Int.mul_pos hx (ih hn.2 h)
      simp [eval]
      omega

theorem beval_nn (k H : Int) (hk : 0 <= k) (hH : 0 <= H) (p : BP)
    (hp : bnn p = true) : 0 <= beval k H p := by
  induction p with
  | nil => simp [beval]
  | cons a p ih =>
    simp [bnn] at hp
    exact Int.add_nonneg (eval_nn H hH a hp.1) (Int.mul_nonneg hk (ih hp.2))

theorem beval_pos (k H : Int) (hk : 0 <= k) (hH : 0 <= H) (p : BP)
    (hp : bpos p = true) : 0 < beval k H p := by
  cases p with
  | nil => simp [bpos, pos] at hp
  | cons a p =>
    simp [bpos, bnn] at hp
    have hn := Int.mul_nonneg hk (beval_nn k H hk hH p hp.2.2)
    have ha := eval_pos H hH a hp.1
    simp [beval]
    omega

theorem beval_posY (k H : Int) (hk : 0 <= k) (hH : 0 < H) (p : BP)
    (hp : bposY p = true) : 0 < beval k H p := by
  cases p with
  | nil => simp [bposY, positiveSome] at hp
  | cons a p =>
    simp [bposY, bnn] at hp
    have hH' := Int.le_of_lt hH
    have hn := Int.mul_nonneg hk (beval_nn k H hk hH' p hp.2.2)
    have ha := eval_pos_some H hH a hp.2.1 hp.1
    simp [beval]
    omega

-- Literal 2 Delta K_3 coefficient expressions, cleared positive scale.
def quartic (b h : BP) : List BP :=
  let n := b+h
  let D := (b+1)*(b+2)*(b+3)
  [2*D,2*D*n,D*n*(n-1),h*((b+2)*(b+3)*n*(n-1)-2*(h-1)*(h-2)),
   n*h*(h-1)*((b+3)*(n-1)-2*(h-2))]

def scale4 (q : List BP) (u v : BP) : List BP :=
  (q.zipIdx).map (fun (c,i) => c * u^(4-i) * v^i)

def boundary (q : List BP) (flip : Bool) : List BP :=
  match q with
  | [A,B,C,D,E] =>
    let J := (B-D)*(E*B-A*D)+(C-A-E)*(A-E)^2
    [if flip then E-A else A-E, A-B+C-D+E, A+B+C+D+E, J]
  | _ => []

def upper : List BP := boundary (scale4 (quartic (K+4) (HH+2)) (K+HH+6) 2) false
def lower : List BP := boundary (scale4 (quartic (K+5) (HH+2)) (HH+4) (K+6)) true
def lower4 : List BP := boundary (scale4 (quartic 4 (HH+2)) (HH+4) 4) true

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem upper_coefficients : upper.all bpos = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem lower_coefficients : lower.all bpos = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem lower4_coefficients : lower4.all bposY = true := by decide

theorem upper_positive (k H : Int) (hk : 0 <= k) (hH : 0 <= H) (p : BP) (hp : p ∈ upper) :
    0 < beval k H p := beval_pos k H hk hH p ((List.all_eq_true.mp upper_coefficients) p hp)
theorem lower_positive (k H : Int) (hk : 0 <= k) (hH : 0 <= H) (p : BP) (hp : p ∈ lower) :
    0 < beval k H p := beval_pos k H hk hH p ((List.all_eq_true.mp lower_coefficients) p hp)
theorem lower4_positive (k H : Int) (hk : 0 <= k) (hH : 0 < H) (p : BP) (hp : p ∈ lower4) :
    0 < beval k H p := beval_posY k H hk hH p ((List.all_eq_true.mp lower4_coefficients) p hp)

-- Four exact base counts by reciprocal Schur recursion.
def baseCount (fuel : Nat) (p : List Int) : Option Nat :=
  match fuel, p with
  | _, [] => none
  | _, [_] => if p.headD 0 != 0 then some 0 else none
  | 0, _ => none
  | fuel+1, _ =>
    let a := p.headD 0
    let c := p.getLastD 0
    if a.natAbs < c.natAbs then
      (baseCount fuel p.reverse).map (fun n => p.length-1-n)
    else if a.natAbs > c.natAbs then
      (baseCount fuel (((p.zip p.reverse).map (fun (u,v) => a*u-c*v)).take (p.length-1))).map (·+1)
    else none

theorem count_upper4 : baseCount 10 [1008420,2016840,1728720,295680,26880] = some 2 := by decide
theorem count_lower4 : baseCount 10 [262500,1470000,3528000,1689600,430080] = some 2 := by decide
theorem count_upper5 : baseCount 10 [172032,344064,301056,37584,2592] = some 2 := by decide
theorem count_lower5 : baseCount 10 [420000,4032000,16934400,10147680,3359232] = some 2 := by decide

-- The b=4 first difference reciprocal at radius (n-2)/4. n=H+6.
def p4low : List Poly :=
  let n : Poly := [6,1]
  let n2 := mul n n
  let n3 := mul n n2
  let nm2 := sub n [2]
  let np1 := add n [1]
  [scale 16 (mul (mul nm2 np1) n3),
   scale 4 (mul (mul (mul np1 (sub (scale 5 n) [6])) nm2) n2),
   scale 12 (mul n3 (mul nm2 nm2)),
   scale 3 (mul n2 (mul nm2 (mul nm2 nm2)))]
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem p4low_coefficients : (margins 3 p4low).all pos = true := by decide

theorem p4low_positive (H : Int) (hH : 0 <= H) (p : Poly) (hp : p ∈ margins 3 p4low) :
    0 < eval H p := eval_pos H hH p ((List.all_eq_true.mp p4low_coefficients) p hp)

#print axioms beval_add
#print axioms beval_neg
#print axioms beval_sub
#print axioms beval_mul
#print axioms beval_power
#print axioms beval_nn
#print axioms beval_pos
#print axioms beval_posY
#print axioms upper_coefficients
#print axioms lower_coefficients
#print axioms lower4_coefficients
#print axioms upper_positive
#print axioms lower_positive
#print axioms lower4_positive
#print axioms count_upper4
#print axioms count_lower4
#print axioms count_upper5
#print axioms count_lower5
#print axioms p4low_coefficients
#print axioms p4low_positive
end ScherbakGapThree125
