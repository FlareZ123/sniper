import Std
namespace MerinoWelshA22

/-! Independent arithmetic certificate. The correspondence between the
matroid construction, coefficient digit extraction, and probability bounds
is proved in the accompanying manuscript, not formalized here. -/

theorem generic_rank (a b m d r s h ell : Int)
    (hr : r = m+s) (hd : d = b-m+ell-h)
    (hn : a+b=2*r) :
    r-h-max 0 (d-s)=min (r-h) (a-ell) := by omega

theorem generic_connectivity (a b r lA lB hA hB : Int)
    (hn : a+b=2*r) :
    min (a-lA) (r-hB)+min (b-lB) (r-hA)-r =
      min (min (r-lA-lB) (r-hA-hB)) (min (a-lA-hA) (b-lB-hB)) := by omega

-- q=2 complement probability lower bound: product j=1..12 (1-2^-j)
-- times the lower bound 1-sum_{j>=13}2^-j = 1-2^-12.
def complementNum : Nat := (List.range 12).foldl
  (fun a i => a * ((2:Nat)^(i+1)-1)) (2^12-1)
def complementDen : Nat := 2^(78+12)

theorem complement_bound : 2887 * complementDen < 10000 * complementNum := by
  decide +kernel

-- The exact central coefficient of (3+12z+19z²+12z³+3z⁴)^m is
-- extracted as an integer digit. All coefficients are nonnegative and
-- their total 49^m is strictly less than 2^(6*m) for m>0; no carries.
-- The coefficient equals sum of squares of coefficients of
-- (1+3z+3z²)^m because the quartic is P(z) z² P(1/z).
def admissible (m : Nat) : Nat :=
  let b := (1:Nat) <<< (6*m)
  let v := 3+12*b+19*b*b+12*b*b*b+3*b*b*b*b
  ((v^m) >>> (12*m*m)) % b

set_option maxRecDepth 10000
set_option maxHeartbeats 0
example : admissible 2 = 667 := by decide +kernel

-- Union-bound proof in review gives bad probability <2^-400, at
-- m=237 or 238. Here the exact integer inequalities certify that
-- expected good bases exceed the specified multiples of 48^m.
theorem original_ratio :
  991 * ((2*2^400 - 7) * admissible 238) >
    1000 * 7 * 2^400 * 48^238 := by decide +kernel
theorem improved_ratio :
  999 * ((2887*2^400 - 10000) * admissible 237) >
    1000 * 10000 * 2^400 * 48^237 := by decide +kernel
theorem stronger_old_ratio :
  981 * ((2887*2^400 - 10000) * admissible 238) >
    1000 * 10000 * 2^400 * 48^238 := by decide +kernel

-- Verify conservative exponents for the elementary union-bound partition.
-- With s>=474, n<=1428, and a=min partition side, t=floor(L(a)/2).
-- For a=2..4 use t>=1; 5..9 use t>=2; 10..236 use t>=a/4
-- and s-a>=237; 237 or greater use t>=79.
theorem small_t (s a : Nat) (hs : 474 <= s) (ha : 2 <= a) (hb : a <= 4) :
    1 <= min s (a-a/3)/2 := by omega
theorem medium_t (s a : Nat) (hs : 474 <= s) (ha : 5 <= a) (hb : a <= 9) :
    2 <= min s (a-a/3)/2 := by omega
theorem linear_t (s a : Nat) (hs : 474 <= s) (ha : 10 <= a) (hb : a <= 236) :
    a <= 4*(min s (a-a/3)/2) := by omega
theorem large_t (s a : Nat) (hs : 474 <= s) (ha : 237 <= a) :
    79 <= min s (a-a/3)/2 := by omega

-- Bounds for the five disjoint groups (girth, a=2..4, a=5..9,
-- a=10..236, a>=237) each < 2^-410; 5*2^-410 <2^-400.
example : 2*(2^11+3*2^22) * 2^410 < (2:Nat)^474 := by decide +kernel
example : 3*8*2^44 * 2^410 < (2:Nat)^(474-3) := by decide +kernel
example : 5*8*2^99 * 2^410 < (2:Nat)^(2*(474-9)) := by decide +kernel
-- geometric series ratio <=2^-48, and first term <= 2^-480
example : 16*2^410 < (2:Nat)^480 := by decide +kernel
example : 8*2^1428*2^410 < (2:Nat)^(79*79) := by decide +kernel
example : 5 * 2^400 < (2:Nat)^410 := by decide +kernel

#print axioms generic_rank
#print axioms generic_connectivity
#print axioms complement_bound
#print axioms original_ratio
#print axioms improved_ratio
#print axioms stronger_old_ratio
#print axioms small_t
#print axioms medium_t
#print axioms linear_t
#print axioms large_t
end MerinoWelshA22
