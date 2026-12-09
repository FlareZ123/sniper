import Std

/-! Independent degree-11 arithmetic and witness for binary rank-one sums.
The large negative census is a separate exhaustive C++ certificate.
Every theorem here uses ordinary kernel reduction, not native_decide. -/
namespace Agent48Overlap11

set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- A normalization is selected by the least exponent of the product of all
-- nonzero vectors.  Multiplication by 31 is injective modulo 2047.
theorem exponent_injective (x y : Nat) (hx : x < 2047) (hy : y < 2047)
    (h : (31*x)%2047 = (31*y)%2047) : x = y := by omega

theorem min_product_criterion (s t : Nat) (hs : s < 2047)
    (ht : 0 < t) (ht' : t < 2047) :
    s < (s+2047-t)%2047 ↔ s < t := by omega

theorem min_product_not_equal (s t : Nat) (hs : s < 2047)
    (ht : 0 < t) (ht' : t < 2047) :
    (s+2047-t)%2047 ≠ s := by omega

-- The total comparison count, after the simultaneous Frobenius and
-- unordered-pair reductions, includes all eleven phases on the diagonal.
theorem count_checks : 11 * 157607 * 157608 / 2 = 136620682308 := by decide

theorem exact_ratio_count (k : Nat) : 6*k = 54 ↔ k = 9 := by omega

theorem partial_pruning (a b c d e f t : Nat) (h : a+b+c+d+e+f ≤ t) :
    a+b ≤ t ∧ a+b+c ≤ t ∧ a+b+c+d ≤ t ∧ a+b+c+d+e ≤ t := by omega

-- A direct, small-field multiplication in the literal polynomial basis.
-- The fuel is the number of bits in the multiplier.  On the field domain
-- (inputs < 2^m) this is exactly shift/XOR multiplication modulo the monic f.
def mulStep (q f : Nat) (a : Nat) : Nat :=
  let b := a <<< 1
  if q ≤ b then b ^^^ f else b

def mulLoop (q f : Nat) : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, c => c
  | k+1, a, b, c =>
    mulLoop q f k (mulStep q f a) (b >>> 1) (if b % 2 = 1 then c ^^^ a else c)

def mul (m f a b : Nat) : Nat := mulLoop (2^m) f m a b 0

def powLoop (m f : Nat) : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, r => r
  | k+1, a, e, r =>
    powLoop m f k (mul m f a a) (e >>> 1) (if e % 2 = 1 then mul m f r a else r)

def powf (m f a e : Nat) : Nat := powLoop m f m a e 1

def inverse (m f a : Nat) : Nat := powf m f a (2^m-2)

def span (basis : List Nat) : List Nat :=
  basis.foldl (fun s a => s ++ s.map (fun x => x ^^^ a)) [0]

def nz (basis : List Nat) : List Nat := (span basis).filter (· != 0)

-- Encode a finite set as an arbitrary-precision binary mask.  No hashes or
-- approximate tests enter the computation; membership is literal testBit.
def mask (xs : List Nat) : Nat := xs.foldl (fun s a => s ||| (1 <<< a)) 0

def maskCount (bound s : Nat) : Nat := (List.range bound).countP (fun i => s.testBit i)

def ratioMask (m f : Nat) (basis : List Nat) : Nat :=
  let xs := nz basis
  mask (xs.flatMap fun b =>
    let ib := inverse m f b
    xs.map fun a => mul m f a ib)

def productMask (m f : Nat) (a b : List Nat) : Nat :=
  mask ((nz a).flatMap fun x => (nz b).map fun y => mul m f x y)

def validBasis (m : Nat) (b : List Nat) : Bool :=
  ((span b).all (· < 2^m)) && ((span b).eraseDups.length == 2^b.length)

def polyRem : Nat → Nat → Nat → Nat
  | 0, a, _ => a
  | k+1, a, b =>
    if a = 0 || a.log2 < b.log2 then a
    else polyRem k (a ^^^ (b <<< (a.log2-b.log2))) b

def trialIrred (m f : Nat) : Bool :=
  (List.range (m/2)).all fun i =>
    let d := i+1
    (List.range (2^d)).all fun j => polyRem (m+1) f (2^d+j) != 0

def A : List Nat := [1,258,740,104,1808]
def B : List Nat := [1,274,2004,904,608]
def F : Nat := 2071

def commonNontrivial : Nat := (ratioMask 11 F A &&& ratioMask 11 F B) &&& ((2^2048-1) ^^^ 2)

def expected : List Nat := [78,79,168,169,258,259,314,315,446,447,456,457,
  488,489,512,513,642,643,652,653,756,757,798,799,872,873,962,963,998,999,
  1020,1021,1172,1173,1178,1179,1222,1223,1480,1481,1570,1571,1620,1621,
  1678,1679,1734,1735,1966,1967,1968,1969,2044,2045]

theorem modulus11_irreducible_trial : trialIrred 11 F = true := by decide +kernel

theorem modulus13_irreducible_trial : trialIrred 13 8219 = true := by decide +kernel

theorem literal_basis11 : validBasis 11 A = true ∧ validBasis 11 B = true := by decide +kernel

-- A proof that the computed inverses really are inverse products on the
-- literal witness; the irreducibility trial and field interpretation are
-- separate from the finite arithmetic.
theorem literal_inverses11 :
  ((nz A ++ nz B).all fun a => mul 11 F a (inverse 11 F a) == 1) = true := by decide +kernel

theorem literal_ratio_sizes : maskCount 2048 (ratioMask 11 F A) = 511 ∧
    maskCount 2048 (ratioMask 11 F B) = 511 := by decide +kernel

theorem literal_exact_intersection : commonNontrivial = mask expected := by decide +kernel

theorem literal_54 : maskCount 2048 commonNontrivial = 54 := by decide +kernel

theorem literal_products_866 : maskCount 2048 (productMask 11 F A B) = 866 := by decide +kernel

-- The two positive-degree witnesses of the original author, independently
-- encoded and checked as actual products, rather than quotient masks.
def C : List Nat := [1,2,4,8,16]
def D : List Nat := [1,884,5447,3754,4291]

theorem degree13_literal : validBasis 13 C = true ∧ validBasis 13 D = true ∧
    maskCount 8192 (productMask 13 8219 C D) = 961 := by decide +kernel

-- Polynomial (unreduced) multiplication has a degree bound 13 for this pair.
-- Use a modulus of degree 14 only as a transparent no-reduction implementation:
-- the basis degree bounds give no monomial of degree >=14 in any product.
def E : List Nat := [1,32,74,406,642]
def rawPolyMul : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, c => c
  | k+1, a, b, c => rawPolyMul k (a <<< 1) (b >>> 1) (if b%2=1 then c ^^^ a else c)
def rawProducts (a b : List Nat) : List Nat :=
  (nz a).flatMap fun x => (nz b).map fun y => rawPolyMul 14 x y 0

theorem polynomial_literal : validBasis 14 C = true ∧ validBasis 14 E = true ∧
    ((rawProducts C E).all (· < 16384)) = true ∧
    maskCount 16384 (mask (rawProducts C E)) = 961 := by decide +kernel

-- An independent literal witness for the minimum number of unordered
-- collisions.
def W : List Nat := [1,1058,580,808,592]
def Z : List Nat := [1,1218,516,1144,1792]
-- Four threshold masks are updated simultaneously: bit x of mask k is
-- set iff at least k copies of x have been processed.  The fourth being
-- empty proves the largest fibre is at most three, and C(r,2) then equals
-- 1_{r>=2} + 2*1_{r>=3}.
def frequencyMasks (xs : List Nat) : Nat × Nat × Nat × Nat :=
  xs.foldl (fun (a,b,c,d) x =>
    let t := 1 <<< x
    (a ||| t, b ||| (a &&& t), c ||| (b &&& t), d ||| (c &&& t))) (0,0,0,0)

def productList (m f : Nat) (a b : List Nat) : List Nat :=
  (nz a).flatMap fun x => (nz b).map fun y => mul m f x y

theorem weighted_basis : validBasis 11 W = true ∧ validBasis 11 Z = true := by decide +kernel

theorem weighted_literal_78 :
    let (_,b,c,d) := frequencyMasks (productList 11 F W Z)
    d = 0 ∧ maskCount 2048 b = 74 ∧ maskCount 2048 c = 2 ∧
      maskCount 2048 b + 2*maskCount 2048 c = 78 := by decide +kernel

#print axioms weighted_basis
#print axioms weighted_literal_78

#print axioms exponent_injective
#print axioms min_product_criterion
#print axioms min_product_not_equal
#print axioms count_checks
#print axioms exact_ratio_count
#print axioms partial_pruning
#print axioms modulus11_irreducible_trial
#print axioms modulus13_irreducible_trial
#print axioms literal_basis11
#print axioms literal_inverses11
#print axioms literal_ratio_sizes
#print axioms literal_exact_intersection
#print axioms literal_54
#print axioms literal_products_866
#print axioms degree13_literal
#print axioms polynomial_literal
end Agent48Overlap11
