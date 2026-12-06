import Std

namespace ScatteredCubic53

-- All operations are over Int, in increasing degree order.
abbrev Poly := List Int

def ev (x : Int) : Poly -> Int
  | [] => 0
  | a :: p => a + x * ev x p

def add : Poly -> Poly -> Poly
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => (a + b) :: add p q

def scale (a : Int) (p : Poly) : Poly := p.map (a * ·)
def sub (p q : Poly) : Poly := add p (scale (-1) q)
def mul : Poly -> Poly -> Poly
  | [], _ => []
  | a :: p, q => add (scale a q) (0 :: mul p q)
def pow (p : Poly) : Nat -> Poly
  | 0 => [1]
  | n+1 => mul p (pow p n)

theorem ev_add (x : Int) (p q : Poly) : ev x (add p q) = ev x p + ev x q := by
  induction p generalizing q with
  | nil => simp [add, ev]
  | cons a p ih =>
    cases q with
    | nil => simp [add, ev]
    | cons b q => simp [add, ev, ih, Int.mul_add]; omega

theorem ev_scale (x a : Int) (p : Poly) : ev x (scale a p) = a * ev x p := by
  induction p with
  | nil => simp [scale, ev]
  | cons b p ih =>
    simp [scale, ev, show ev x (List.map (a * ·) p) = a * ev x p from ih, Int.mul_add]
    rw [Int.mul_left_comm x a]

theorem ev_sub (x : Int) (p q : Poly) : ev x (sub p q) = ev x p - ev x q := by
  simp [sub, ev_add, ev_scale]; omega

theorem ev_mul (x : Int) (p q : Poly) : ev x (mul p q) = ev x p * ev x q := by
  induction p with
  | nil => simp [mul, ev]
  | cons a p ih =>
    simp [mul, ev_add, ev_scale, ev, ih, Int.add_mul, Int.mul_assoc]

theorem ev_pow (x : Int) (p : Poly) (n : Nat) : ev x (pow p n) = ev x p ^ n := by
  induction n with
  | zero => simp [pow, ev]
  | succ n ih => simp [pow, ev_mul, ih, Int.pow_succ, Int.mul_comm]

-- Expression syntax: evaluate directly in Int, or compute coefficients after q = 3 + x.
inductive Expr where
  | c (z : Int)
  | q
  | plus (a b : Expr)
  | minus (a b : Expr)
  | times (a b : Expr)
  | power (a : Expr) (n : Nat)
  deriving Inhabited

instance : OfNat Expr n where ofNat := .c n
instance : Add Expr where add := .plus
instance : Sub Expr where sub := .minus
instance : Mul Expr where mul := .times
instance : HPow Expr Nat Expr where hPow := .power

def value (q : Int) : Expr -> Int
  | .c a => a
  | .q => q
  | .plus a b => value q a + value q b
  | .minus a b => value q a - value q b
  | .times a b => value q a * value q b
  | .power a n => value q a ^ n

def coeff : Expr -> Poly
  | .c a => [a]
  | .q => [3, 1]
  | .plus a b => add (coeff a) (coeff b)
  | .minus a b => sub (coeff a) (coeff b)
  | .times a b => mul (coeff a) (coeff b)
  | .power a n => pow (coeff a) n

theorem ev_coeff (x : Int) (e : Expr) : ev x (coeff e) = value (x+3) e := by
  induction e with
  | c a => simp [coeff, ev, value]
  | q => simp [coeff, ev, value]; omega
  | plus a b ha hb => simp [coeff, value, ev_add, ha, hb]
  | minus a b ha hb => simp [coeff, value, ev_sub, ha, hb]
  | times a b ha hb => simp [coeff, value, ev_mul, ha, hb]
  | power a n ha => simp [coeff, value, ev_pow, ha]

def Q : Expr := .q

def exprProd (es : List Expr) : Expr := es.foldr (· * ·) 1

def pt (j : Nat) : Expr := exprProd ((List.range j).map (fun i => Q ^ (7-i) - 1))
def qt (j : Nat) : Expr := exprProd (((List.range (6-j)).map (fun i => Q ^ (15-j-i) - 1)))

def L : Expr := 1 + Q^5 + Q^10
def G : Expr := 1 + Q + 2*Q^2 + 2*Q^3 + 2*Q^4 + Q^5 + Q^6
def B : Expr := L*G
def T : Expr := 1+Q+Q^2+Q^3+Q^4
def H : Expr := 1+Q+Q^2+Q^3
def J : Expr := 1+Q+Q^2
def G42 : Expr := 1+Q+2*Q^2+Q^3+Q^4

def D : Expr := B*(B-G)
def R : Expr := B*(Q+1)*(H-1)
def S : Expr := B*(G-1)-R
def A : Expr := B*(L-1)*T*(Q-1)

def C3 : Expr := R*(J-2)
def C4 : Expr := R*J*(H-(Q+1))+S*(G42-2)+A
def C5 : Expr := R*(B-J-J*(H-(Q+1)))+S*H*(H-J)+D*H*H-(Q+1)*(2*D+A)
def C6 : Expr := B*(B-1)*(B-2)-C3-C4-C5

def N : Expr := 12*qt 0 - 12*B*pt 2*qt 2 + 5*(R*pt 3*qt 3+(D+S)*pt 4*qt 4) -
  (C3*pt 3*qt 3+C4*pt 4*qt 4+C5*pt 5*qt 5+C6*pt 6*qt 6)

def allNonneg (p : Poly) : Bool := p.all (fun a => a >= 0)

theorem ev_nonneg (x : Int) (hx : 0 <= x) (p : Poly) (hp : ∀ a ∈ p, 0 <= a) : 0 <= ev x p := by
  induction p with
  | nil => simp [ev]
  | cons a p ih =>
    simp only [List.mem_cons, forall_eq_or_imp] at hp
    have h := ih hp.2
    simp [ev]
    exact Int.add_nonneg hp.1 (Int.mul_nonneg hx h)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem coeff_nonneg : allNonneg (coeff N) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem constant_positive : (coeff N).headD 0 = 178132465780973511947637018427146240 := by decide

theorem uniform_positive (q : Int) (hq : 3 <= q) : 0 < value q N := by
  have h := ev_coeff (q-3) N
  have h' : q - 3 + 3 = q := by omega
  rw [h'] at h
  rw [← h]
  have hn : ∀ a ∈ coeff N, 0 <= a := by simpa [allNonneg] using coeff_nonneg
  have hc := constant_positive
  generalize he : coeff N = p at hn hc ⊢
  cases p with
  | nil => simp at hc
  | cons a p =>
    simp only [List.mem_cons, forall_eq_or_imp] at hn
    simp at hc
    simp [ev]
    have hp := ev_nonneg (q-3) (by omega) p hn.2
    have hm := Int.mul_nonneg (show 0 <= q-3 by omega) hp
    omega

-- Cubic minorant: denominator 12, f(n)=-(n-1)(n-3)(n-4)/12.
theorem cubic_minorant (n : Int) (hn : 1 <= n) :
    0 <= (n-1)*(n-3)*(n-4) := by
  by_cases h : n <= 3
  · have h1 : 0 <= n-1 := by omega
    have h2 : n-3 <= 0 := by omega
    have h3 : n-4 <= 0 := by omega
    have h23 := Int.mul_nonneg_of_nonpos_of_nonpos h2 h3
    rw [Int.mul_assoc]
    exact Int.mul_nonneg h1 h23
  · exact Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)

theorem cubic_expansion (n : Int) :
  72 - 72*n + 30*n*(n-1) - 6*n*(n-1)*(n-2) = -6*(n-1)*(n-3)*(n-4) := by
  grind

#print axioms coeff_nonneg
#print axioms uniform_positive
#print axioms cubic_minorant
#print axioms cubic_expansion
end ScatteredCubic53
