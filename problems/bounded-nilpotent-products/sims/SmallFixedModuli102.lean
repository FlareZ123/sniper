import Std

/-! Literal coefficient certificates for small mixed-modulus square-zero triples.
    Products are ordinary integer polynomials reduced modulo a monic polynomial,
    then coefficientwise modulo n. No axioms beyond Lean/Std. -/

namespace SmallFixedModuli102

abbrev Poly := List Int

def coeff (f : Poly) (i : Nat) : Int := f[i]?.getD 0

def add (f g : Poly) : Poly :=
  (List.range (max f.length g.length)).map (fun i => coeff f i + coeff g i)

def scale (c : Int) (f : Poly) : Poly := f.map (c * ·)

def mul (f g : Poly) : Poly :=
  (List.range (f.length + g.length - 1)).map fun i =>
    ((List.range (i + 1)).map (fun j => coeff f j * coeff g (i-j))).foldl (· + ·) 0

def shift (i : Nat) (f : Poly) : Poly := List.replicate i 0 ++ f

/-- Eliminate degree `j` using a monic divisor of degree `m`. -/
def eliminate (f divisor : Poly) (m j : Nat) : Poly :=
  if j < m then f
  else add f (scale (-(coeff f j)) (shift (j-m) divisor))

/-- Descending long division; only coefficients of degree below divisor retained. -/
def remMonic (f divisor : Poly) : Poly :=
  let m := divisor.length - 1
  let r := ((List.range f.length).reverse).foldl
    (fun g j => eliminate g divisor m j) f
  (List.range m).map (coeff r)

def qrem (n : Int) (f divisor : Poly) : Poly :=
  (remMonic f divisor).map (· % n)

def zeroMod (n : Int) (f divisor : Poly) : Bool :=
  (qrem n f divisor).all (· == 0)

def sepMod (n : Int) (f g divisor : Poly) : Bool :=
  qrem n f divisor != qrem n g divisor

def tripleCert (n : Int) (f g h divisor : Poly) (i : Nat) (w : Int) : Prop :=
  divisor.getLast? = some 1 ∧
  zeroMod n (mul f f) divisor = true ∧
  zeroMod n (mul g g) divisor = true ∧
  zeroMod n (mul h h) divisor = true ∧
  sepMod n f g divisor = true ∧
  sepMod n f h divisor = true ∧
  sepMod n g h divisor = true ∧
  coeff (qrem n (mul (mul f g) h) divisor) i = w ∧
  w ≠ 0

-- p=3, E=4, tau=3/2 in Z/81, using small signed representatives.
def f81 : Poly := [18,0,42,0,1]
def g81 : Poly := add (shift 1 f81) (shift 3 [3])
def div81 : Poly := mul f81 f81

theorem ternary_E4 : tripleCert 81 f81 g81 [9] div81 7 27 := by unfold tripleCert; decide

-- p=2, E=6,7: reverse 1+2T-4T^2+16T^3.
def fBin : Poly := [16,0,-4,0,2,0,1]
def gBin : Poly := add (shift 1 fBin) (shift 5 [4])
def divBin : Poly := mul fBin fBin

theorem binary_E6 : tripleCert 64 fBin gBin [8] divBin 11 32 := by unfold tripleCert; decide
theorem binary_E7 : tripleCert 128 fBin gBin [16] divBin 11 64 := by unfold tripleCert; decide

-- The elementary local-chain upper bound: among d+E-1 factors, any term
-- with j choices from the p-part has x-exponent >=d or p-exponent >=E.
theorem chain_exponent_bound (d E j : Nat) (h : j ≤ d+E-1)
    (hd : 1 ≤ d) (he : 1 ≤ E) :
    d ≤ d+E-1-j ∨ E ≤ j := by omega

-- At E=d+1 and t=2d-1, the sole term surviving the two separate
-- exponent restrictions has x-exponent d-1 and p-exponent d.
theorem unique_border_term (d j : Nat) (hd : 2 ≤ d) (hj : j ≤ 2*d-1)
    (hx : 2*d-1-j < d) (hp : j < d+1) :
    j=d ∧ 2*d-1-j=d-1 := by omega

theorem odd_prime_margin (E : Nat) (h : 4 ≤ E) : (E+1)/2+1 < E := by omega
theorem binary_margin (E : Nat) (h : 6 ≤ E) : (E+1)/2+2 < E := by omega

-- A self-contained arithmetic formulation of the chain-ring valuation step.
-- If x b_i^d vanishes for all b_i in a chain ring, taking the least order
-- gives x times any d-fold product zero. This lemma is the two-factor case.
theorem order_mix_two (a b c L : Nat) (hb : L ≤ a+2*b)
    (hc : L ≤ a+2*c) : L ≤ a+b+c := by omega

theorem low_order_square (b x L : Nat) (hx : L ≤ 2*x)
    (he : L ≤ 2*b ∨ 2*b = b+x) : L ≤ 2*b := by omega

#print axioms ternary_E4
#print axioms binary_E6
#print axioms binary_E7
#print axioms chain_exponent_bound
#print axioms unique_border_term
#print axioms odd_prime_margin
#print axioms binary_margin
#print axioms order_mix_two
#print axioms low_order_square

end SmallFixedModuli102
