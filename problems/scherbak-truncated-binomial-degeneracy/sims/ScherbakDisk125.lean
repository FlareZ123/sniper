import Std

namespace ScherbakDisk125

-- Ascending coefficient polynomials with integer coefficients.
abbrev Poly := List Int

def add : Poly -> Poly -> Poly
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => (a + b) :: add p q

def neg (p : Poly) : Poly := p.map (fun x => -x)
def sub (p q : Poly) : Poly := add p (neg q)
def scale (a : Int) (p : Poly) : Poly := p.map (fun x => a*x)
def mul : Poly -> Poly -> Poly
  | [], _ => []
  | a :: p, q => add (scale a q) (0 :: mul p q)

def eval (x : Int) : Poly -> Int
  | [] => 0
  | a :: p => a + x * eval x p

theorem eval_add (x : Int) (p q : Poly) : eval x (add p q) = eval x p + eval x q := by
  induction p generalizing q with
  | nil => simp [add, eval]
  | cons a p ih =>
    cases q with
    | nil => simp [add, eval]
    | cons b q =>
      simp [add, eval, ih, Int.mul_add]
      omega

theorem eval_neg (x : Int) (p : Poly) : eval x (neg p) = -eval x p := by
  induction p with
  | nil => simp [neg, eval]
  | cons a p ih =>
    change eval x ((-a) :: neg p) = -eval x (a :: p)
    simp [eval, ih, Int.mul_neg]
    omega

theorem eval_sub (x : Int) (p q : Poly) : eval x (sub p q) = eval x p - eval x q := by
  simp [sub, eval_add, eval_neg, Int.sub_eq_add_neg]

theorem eval_scale (x a : Int) (p : Poly) : eval x (scale a p) = a * eval x p := by
  induction p with
  | nil => simp [scale, eval]
  | cons b p ih =>
    change eval x ((a*b) :: scale a p) = a * eval x (b :: p)
    simp [eval, ih, Int.mul_add, Int.mul_left_comm]

theorem eval_mul (x : Int) (p q : Poly) : eval x (mul p q) = eval x p * eval x q := by
  induction p with
  | nil => simp [mul, eval]
  | cons a p ih =>
    simp [mul, eval, eval_add, eval_scale, ih, Int.add_mul, Int.mul_assoc]

def nn : Poly -> Bool
  | [] => true
  | a :: p => decide (0 <= a) && nn p

def pos : Poly -> Bool
  | [] => false
  | a :: p => decide (0 < a) && nn p

theorem eval_nn (x : Int) (hx : 0 <= x) (p : Poly) (hp : nn p = true) : 0 <= eval x p := by
  induction p with
  | nil => simp [eval]
  | cons a p ih =>
    simp [nn] at hp
    exact Int.add_nonneg hp.1 (Int.mul_nonneg hx (ih hp.2))

theorem eval_pos (x : Int) (hx : 0 <= x) (p : Poly) (hp : pos p = true) : 0 < eval x p := by
  cases p with
  | nil => simp [pos] at hp
  | cons a p =>
    simp [pos] at hp
    have h := Int.mul_nonneg hx (eval_nn x hx p hp.2)
    simp [eval]
    omega

-- p is a descending list of coefficient-polynomials.  The Schur transform
-- (a p(y) - c y^m p(1/y))/y discards the zero constant coefficient.
def schur (p : List Poly) : List Poly :=
  let a := p.headD []
  let c := p.getLastD []
  ((p.zip p.reverse).map (fun (u,v) => sub (mul a u) (mul c v))).take (p.length - 1)

def margins : Nat -> List Poly -> List Poly
  | 0, _ => []
  | k+1, p =>
    let a := p.headD []
    let c := p.getLastD []
    sub a c :: add a c :: margins k (schur p)

-- n = b+1+H, H >= 0.  Positive multiples of P_b(n*y/2).
def p4 : List Poly := [[75,30,3],[150,60,6],[114,49,5],[36,18,2]]
def p5 : List Poly := [[1080,540,90,5],[2160,1080,180,10],[1800,960,170,10],
  [784,476,94,6],[168,122,28,2]]
def p6 : List Poly := [[108045,61740,13230,1260,45],[216090,123480,26460,2520,90],
  [185220,110250,24570,2430,90],[88200,57540,13980,1500,60],
  [24960,18832,5228,632,28],[3840,3488,1144,160,8]]

-- Pin the initial lists to their factored forms, not just numerical samples.
theorem initial4 (H : Int) : p4.map (eval H) =
    let n := H+5
    [3*n^2, 6*n^2, (n+1)*(5*n-6), 2*(n-2)*(n+1)] := by
  simp [p4, eval]
  grind

theorem initial5 (H : Int) : p5.map (eval H) =
    let n := H+6
    [5*n^3, 10*n^3, 10*n^2*(n-1), 2*(n-2)*(n+1)*(3*n-4), 2*(n-3)*(n-2)*(n+1)] := by
  simp [p5, eval]
  grind

theorem initial6 (H : Int) : p6.map (eval H) =
    let n := H+7
    [45*n^4, 90*n^4, 90*n^3*(n-1), 60*n^2*(n-2)*(n-1),
      4*(n-3)*(n-2)*(n+1)*(7*n-10), 8*(n-4)*(n-3)*(n-2)*(n+1)] := by
  simp [p6, eval]
  grind

-- These explicit lists are checked against the factored initial coefficients
-- by the independent Python coefficient certificate. No floating point used.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem schur4_coefficients : (margins 3 p4).all pos = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem schur5_coefficients : (margins 4 p5).all pos = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem schur6_coefficients : (margins 5 p6).all pos = true := by decide

theorem all_margins_positive (x : Int) (hx : 0 <= x) (p : List Poly) (k : Nat)
    (hc : (margins k p).all pos = true) :
    forall q, q ∈ margins k p -> 0 < eval x q := by
  intro q hq
  exact eval_pos x hx q ((List.all_eq_true.mp hc) q hq)

-- Cubic inequalities after b=4+k and n=b+h; h is allowed to be zero.
-- The analytic application has h>1. Positive denominators are cleared.
theorem cubic_at_trial (k h : Int) (hk : 0 <= k) (hh : 0 <= h) :
  let b := k+4
  let n := b+h
  let D := (b+1)*(b+2)
  0 < 2*D*h^2 - 2*D*b*n*h + D*b^2*n*(n-1) - 2*b^2*h*(h-1) - b^4*(n+1)*n := by
  dsimp
  have he : 2*(k+4+1)*(k+4+2)*h^2 - 2*((k+4+1)*(k+4+2))*(k+4)*(k+4+h)*h + ((k+4+1)*(k+4+2))*(k+4)^2*(k+4+h)*(k+4+h-1) - 2*(k+4)^2*h*(h-1) - (k+4)^4*(k+4+h+1)*(k+4+h) = (k^3+8*k^2+18*k+12)*h^2+(2*k^4+27*k^3+128*k^2+240*k+128)*h+k^5+19*k^4+142*k^3+520*k^2+928*k+640 := by grind
  have hk2 : 0 <= k*k := Int.mul_nonneg hk hk
  have hk3 : 0 <= k*k*k := Int.mul_nonneg hk2 hk
  have hk4 : 0 <= k*k*k*k := Int.mul_nonneg hk3 hk
  have hk5 : 0 <= k*k*k*k*k := Int.mul_nonneg hk4 hk
  have ha : 0 <= k^3+8*k^2+18*k+12 := by grind
  have hb : 0 <= 2*k^4+27*k^3+128*k^2+240*k+128 := by grind
  have hc : 0 < k^5+19*k^4+142*k^3+520*k^2+928*k+640 := by grind
  have hd := Int.mul_nonneg ha (Int.mul_nonneg hh hh)
  have he2 := Int.mul_nonneg hb hh
  grind

theorem cubic_modulus_margin (k h : Int) (hk : 0 <= k) (hh : 0 <= h) :
  let b := k+4
  let n := b+h
  let D := (b+1)*(b+2)
  0 < 2*D*b^2*n*(n-1)-4*b^2*h*(h-1)-4*D*b*n*h+4*D*h^2-D*b^2*n^2 := by
  dsimp
  have he : 2*((k+4+1)*(k+4+2))*(k+4)^2*(k+4+h)*(k+4+h-1)-4*(k+4)^2*h*(h-1)-4*((k+4+1)*(k+4+2))*(k+4)*(k+4+h)*h+4*((k+4+1)*(k+4+2))*h^2-((k+4+1)*(k+4+2))*(k+4)^2*(k+4+h)^2 = (k^4+15*k^3+74*k^2+132*k+56)*h^2+(2*k^5+40*k^4+306*k^3+1104*k^2+1824*k+1024)*h+k^6+25*k^5+256*k^4+1372*k^3+4048*k^2+6208*k+3840 := by grind
  have hk2 : 0 <= k*k := Int.mul_nonneg hk hk
  have hk3 : 0 <= k*k*k := Int.mul_nonneg hk2 hk
  have hk4 : 0 <= k*k*k*k := Int.mul_nonneg hk3 hk
  have hk5 : 0 <= k*k*k*k*k := Int.mul_nonneg hk4 hk
  have hk6 : 0 <= k*k*k*k*k*k := Int.mul_nonneg hk5 hk
  have ha : 0 <= k^4+15*k^3+74*k^2+132*k+56 := by grind
  have hb : 0 <= 2*k^5+40*k^4+306*k^3+1104*k^2+1824*k+1024 := by grind
  have hc : 0 < k^6+25*k^5+256*k^4+1372*k^3+4048*k^2+6208*k+3840 := by grind
  have hd := Int.mul_nonneg ha (Int.mul_nonneg hh hh)
  have he2 := Int.mul_nonneg hb hh
  grind

-- The exact Rouché-free numerical margin for the binomial tail.
theorem tail_margin : 68 * 65536 < 945 * 6561 := by decide

#print axioms eval_add
#print axioms eval_neg
#print axioms eval_sub
#print axioms eval_scale
#print axioms eval_mul
#print axioms eval_nn
#print axioms eval_pos
#print axioms initial4
#print axioms initial5
#print axioms initial6
#print axioms cubic_at_trial
#print axioms cubic_modulus_margin
#print axioms schur4_coefficients
#print axioms schur5_coefficients
#print axioms schur6_coefficients
#print axioms all_margins_positive
#print axioms tail_margin

end ScherbakDisk125
