import Std

/-
Independent residual certificate for the fractional sum-integral critical
exponents. This file kernel-evaluates an explicit integer interval program.
It does NOT formalize real integrals, Taylor's theorem, or the uniqueness
theorem. Those analytic correspondence obligations are proved separately.

The arithmetic program uses 2^64 scaling, 48-term odds-coordinate beta moments,
and the degree-48 alternating Taylor polynomial for rational powers after
range reduction by 3/2. It has no floating arithmetic, log, exp, native_decide,
external oracle, or user axiom. Every primitive operation carries a Boolean
flag for its domain and ordered-interval checks.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace ResidualCertificate61

def scale : Int := 18446744073709551616
def powerTerms : Nat := 48
def integralTerms : Nat := 48
def binomialTail : Int := 32768

structure Interval where
  lo : Int
  hi : Int
  ok : Bool
  deriving DecidableEq, Repr

def ceilDiv (x y : Int) : Int := -((-x) / y)

def pack (lo hi : Int) (ok : Bool := true) : Interval :=
  ⟨lo, hi, ok && decide (lo ≤ hi)⟩

def guardI (x : Interval) (ok : Bool) : Interval :=
  { x with ok := x.ok && ok }

def zero : Interval := ⟨0, 0, true⟩
def one : Interval := ⟨scale, scale, true⟩

def addI (x y : Interval) : Interval :=
  pack (x.lo + y.lo) (x.hi + y.hi) (x.ok && y.ok)

def subI (x y : Interval) : Interval :=
  pack (x.lo - y.hi) (x.hi - y.lo) (x.ok && y.ok)

def mulI (x y : Interval) : Interval :=
  let a := x.lo * y.lo
  let b := x.lo * y.hi
  let c := x.hi * y.lo
  let d := x.hi * y.hi
  pack ((min (min a b) (min c d)) / scale)
    (ceilDiv (max (max a b) (max c d)) scale) (x.ok && y.ok)

def scaleI (x : Interval) (p q : Int) : Interval :=
  pack ((x.lo * p) / q) (ceilDiv (x.hi * p) q)
    (x.ok && decide (0 ≤ p ∧ 0 < q))

def reciprocal (x : Interval) : Interval :=
  pack ((scale * scale) / x.hi) (ceilDiv (scale * scale) x.lo)
    (x.ok && decide (0 < x.lo))

def addUpper (x : Interval) (bound : Int) : Interval :=
  pack x.lo (x.hi + bound) (x.ok && decide (0 ≤ bound))

def rational (p q : Int) : Interval :=
  pack ((p * scale) / q) (ceilDiv (p * scale) q) (decide (0 < q))

def binomialLoop (p q u v : Int) : Nat → Nat → Interval → Interval → Interval
  | 0, _, _, total => total
  | count + 1, k, term, total =>
    let total' := if k % 2 = 1 then addI total term else subI total term
    let ki : Int := Int.ofNat k
    let term' := scaleI term ((ki * q - p) * u) (q * (ki + 1) * v)
    binomialLoop p q u v count (k + 1) term' total'

def binomial (p q u v : Int) : Interval :=
  let term := rational (p * u) (q * v)
  let total := binomialLoop p q u v powerTerms 1 term one
  guardI (addUpper total binomialTail)
    (decide (0 < p ∧ p < q ∧ 0 ≤ u ∧ 2 * u ≤ v ∧ 0 < v))

def reduceBase : Nat → Int → Int → Nat → Int × Int × Nat × Bool
  | 0, u, v, k => (u, v, k, false)
  | fuel + 1, u, v, k =>
    if 2 * u < 3 * v then (u, v, k, true)
    else reduceBase fuel (2 * u) (3 * v) (k + 1)

def timesBase (base : Interval) : Nat → Interval → Interval
  | 0, value => value
  | count + 1, value => timesBase base count (mulI value base)

def power (p q : Int) (base : Interval) (u v : Int) : Interval :=
  let invert : Bool := decide (u < v)
  let (num, den) := if invert then (v, u) else (u, v)
  let (r, s, k, reduced) := reduceBase 65 num den 0
  let localValue := binomial p q (r - s) s
  let result := timesBase base k localValue
  let result' := if invert then reciprocal result else result
  guardI result' (reduced && decide (0 < u ∧ 0 < v ∧ k ≤ 64))

def integralLoop (p q u v : Int) : Nat → Nat → Interval → Interval → Interval × Interval
  | 0, _, term, total => (term, total)
  | count + 1, k, term, total =>
    let ki : Int := Int.ofNat k
    let total' := addI total term
    let term' := scaleI term ((ki + 1) * u * q) (v * (p + (ki + 1) * q))
    integralLoop p q u v count (k + 1) term' total'

def smallIntegral (p q : Int) (base : Interval) (u v : Int) : Interval :=
  let domain := decide (0 < p ∧ p < q ∧ 0 ≤ u ∧ 2 * u ≤ v ∧ 0 < v)
  if u = 0 then guardI zero domain
  else
    let term := rational q p
    let (last, total) := integralLoop p q u v integralTerms 0 term zero
    let total' := addUpper total (ceilDiv (last.hi * v) (v - u))
    let factor := scaleI (power p q base u (v - u)) (v - u) v
    guardI (mulI factor total') (domain && last.ok)

def endpoint (n m p q : Int) (base reflectedBase beta : Interval) : Interval :=
  if 2 * m ≤ n then smallIntegral p q base m n
  else subI beta (smallIntegral (q - p) q reflectedBase (n - m) n)

def differenceLoop (n p q : Int) (base reflectedBase beta : Interval) :
    Nat → Nat → Interval → Interval → Interval
  | 0, _, _, result => result
  | count + 1, m, previousWeight, result =>
    let mi : Int := Int.ofNat m
    let weight := reciprocal (power p q base (mi * (mi + 1)) 1)
    let fm := endpoint n mi p q base reflectedBase beta
    let result' := addI result (mulI (subI previousWeight weight) fm)
    differenceLoop n p q base reflectedBase beta count (m + 1) weight result'

def difference (n : Nat) (p q : Int) : Interval :=
  let ni : Int := Int.ofNat n
  let base := binomial p q 1 2
  let reflectedBase := binomial (q - p) q 1 2
  let beta := addI (smallIntegral p q base 1 2)
    (smallIntegral (q - p) q reflectedBase 1 2)
  let firstWeight := reciprocal (power p q base 2 1)
  let lastWeight := reciprocal (power p q base (ni * (ni - 1)) 1)
  let firstIntegral := smallIntegral p q base 1 ni
  let initial := subI (mulI lastWeight beta) (mulI (addI one firstWeight) firstIntegral)
  let result := differenceLoop ni p q base reflectedBase beta (n - 2) 2 firstWeight initial
  guardI result (decide (2 ≤ n ∧ n ≤ 60))

def rowCheck (n : Nat) (p q : Int) : Bool :=
  let dn := difference n p q
  let dnext := difference (n + 1) p q
  decide (2 ≤ n ∧ n < 60 ∧ 0 < q ∧ q < 2 * p ∧ 4 * p < 3 * q) &&
    dn.ok && dnext.ok && decide (dn.hi < 0 ∧ 0 < dnext.lo)

structure Row where
  n : Nat
  p : Int
  q : Int
  deriving DecidableEq, Repr

def rowsCertified : List Row → Prop
  | [] => True
  | row :: rest => rowCheck row.n row.p row.q = true ∧ rowsCertified rest

-- The exact frozen rational input and per-row kernel evaluations follow.

def separators : List Row := [
  ⟨2, 23184977, 40000000⟩,
  ⟨3, 35510409, 62500000⟩,
  ⟨4, 559997293, 1000000000⟩,
  ⟨5, 276993657, 500000000⟩,
  ⟨6, 274685837, 500000000⟩,
  ⟨7, 272850051, 500000000⟩,
  ⟨8, 271348729, 500000000⟩,
  ⟨9, 270093557, 500000000⟩,
  ⟨10, 269025269, 500000000⟩,
  ⟨11, 536205137, 1000000000⟩,
  ⟨12, 106918299, 200000000⟩,
  ⟨13, 533165709, 1000000000⟩,
  ⟨14, 265947291, 500000000⟩,
  ⟨15, 106150501, 200000000⟩,
  ⟨16, 105943877, 200000000⟩,
  ⟨17, 52877921, 100000000⟩,
  ⟨18, 527919051, 1000000000⟩,
  ⟨19, 65891043, 125000000⟩,
  ⟨20, 526398361, 1000000000⟩,
  ⟨21, 21028873, 40000000⟩,
  ⟨22, 262546307, 500000000⟩,
  ⟨23, 8195399, 15625000⟩,
  ⟨24, 261978079, 500000000⟩,
  ⟨25, 130860167, 250000000⟩,
  ⟨26, 522955767, 1000000000⟩,
  ⟨27, 522498589, 1000000000⟩,
  ⟨28, 8157291, 15625000⟩,
  ⟨29, 130414417, 250000000⟩,
  ⟨30, 521269777, 1000000000⟩,
  ⟨31, 20836049, 40000000⟩,
  ⟨32, 6506881, 12500000⟩,
  ⟨33, 520216169, 1000000000⟩,
  ⟨34, 259948533, 500000000⟩,
  ⟨35, 103918413, 200000000⟩,
  ⟨36, 129825043, 250000000⟩,
  ⟨37, 129755121, 250000000⟩,
  ⟨38, 259376093, 500000000⟩,
  ⟨39, 259247267, 500000000⟩,
  ⟨40, 518246851, 1000000000⟩,
  ⟨41, 518008517, 1000000000⟩,
  ⟨42, 517778967, 1000000000⟩,
  ⟨43, 6469471, 12500000⟩,
  ⟨44, 517344177, 1000000000⟩,
  ⟨45, 517138019, 1000000000⟩,
  ⟨46, 516938799, 1000000000⟩,
  ⟨47, 25837307, 50000000⟩,
  ⟨48, 258279847, 500000000⟩,
  ⟨49, 516379139, 1000000000⟩,
  ⟨50, 516204173, 1000000000⟩,
  ⟨51, 258017259, 500000000⟩,
  ⟨52, 515869913, 1000000000⟩,
  ⟨53, 128927529, 250000000⟩,
  ⟨54, 515554899, 1000000000⟩,
  ⟨55, 10308081, 20000000⟩,
  ⟨56, 51525737, 100000000⟩,
  ⟨57, 257557337, 500000000⟩,
  ⟨58, 102995157, 200000000⟩,
  ⟨59, 514840539, 1000000000⟩
]

theorem row_2 : rowCheck 2 23184977 40000000 = true := by decide

theorem row_3 : rowCheck 3 35510409 62500000 = true := by decide

theorem row_4 : rowCheck 4 559997293 1000000000 = true := by decide

theorem row_5 : rowCheck 5 276993657 500000000 = true := by decide

theorem row_6 : rowCheck 6 274685837 500000000 = true := by decide

theorem row_7 : rowCheck 7 272850051 500000000 = true := by decide

theorem row_8 : rowCheck 8 271348729 500000000 = true := by decide

theorem row_9 : rowCheck 9 270093557 500000000 = true := by decide

theorem row_10 : rowCheck 10 269025269 500000000 = true := by decide

theorem row_11 : rowCheck 11 536205137 1000000000 = true := by decide

theorem row_12 : rowCheck 12 106918299 200000000 = true := by decide

theorem row_13 : rowCheck 13 533165709 1000000000 = true := by decide

theorem row_14 : rowCheck 14 265947291 500000000 = true := by decide

theorem row_15 : rowCheck 15 106150501 200000000 = true := by decide

theorem row_16 : rowCheck 16 105943877 200000000 = true := by decide

theorem row_17 : rowCheck 17 52877921 100000000 = true := by decide

theorem row_18 : rowCheck 18 527919051 1000000000 = true := by decide

theorem row_19 : rowCheck 19 65891043 125000000 = true := by decide

theorem row_20 : rowCheck 20 526398361 1000000000 = true := by decide

theorem row_21 : rowCheck 21 21028873 40000000 = true := by decide

theorem row_22 : rowCheck 22 262546307 500000000 = true := by decide

theorem row_23 : rowCheck 23 8195399 15625000 = true := by decide

theorem row_24 : rowCheck 24 261978079 500000000 = true := by decide

theorem row_25 : rowCheck 25 130860167 250000000 = true := by decide

theorem row_26 : rowCheck 26 522955767 1000000000 = true := by decide

theorem row_27 : rowCheck 27 522498589 1000000000 = true := by decide

theorem row_28 : rowCheck 28 8157291 15625000 = true := by decide

theorem row_29 : rowCheck 29 130414417 250000000 = true := by decide

theorem row_30 : rowCheck 30 521269777 1000000000 = true := by decide

theorem row_31 : rowCheck 31 20836049 40000000 = true := by decide

theorem row_32 : rowCheck 32 6506881 12500000 = true := by decide

theorem row_33 : rowCheck 33 520216169 1000000000 = true := by decide

theorem row_34 : rowCheck 34 259948533 500000000 = true := by decide

theorem row_35 : rowCheck 35 103918413 200000000 = true := by decide

theorem row_36 : rowCheck 36 129825043 250000000 = true := by decide

theorem row_37 : rowCheck 37 129755121 250000000 = true := by decide

theorem row_38 : rowCheck 38 259376093 500000000 = true := by decide

theorem row_39 : rowCheck 39 259247267 500000000 = true := by decide

theorem row_40 : rowCheck 40 518246851 1000000000 = true := by decide

theorem row_41 : rowCheck 41 518008517 1000000000 = true := by decide

theorem row_42 : rowCheck 42 517778967 1000000000 = true := by decide

theorem row_43 : rowCheck 43 6469471 12500000 = true := by decide

theorem row_44 : rowCheck 44 517344177 1000000000 = true := by decide

theorem row_45 : rowCheck 45 517138019 1000000000 = true := by decide

theorem row_46 : rowCheck 46 516938799 1000000000 = true := by decide

theorem row_47 : rowCheck 47 25837307 50000000 = true := by decide

theorem row_48 : rowCheck 48 258279847 500000000 = true := by decide

theorem row_49 : rowCheck 49 516379139 1000000000 = true := by decide

theorem row_50 : rowCheck 50 516204173 1000000000 = true := by decide

theorem row_51 : rowCheck 51 258017259 500000000 = true := by decide

theorem row_52 : rowCheck 52 515869913 1000000000 = true := by decide

theorem row_53 : rowCheck 53 128927529 250000000 = true := by decide

theorem row_54 : rowCheck 54 515554899 1000000000 = true := by decide

theorem row_55 : rowCheck 55 10308081 20000000 = true := by decide

theorem row_56 : rowCheck 56 51525737 100000000 = true := by decide

theorem row_57 : rowCheck 57 257557337 500000000 = true := by decide

theorem row_58 : rowCheck 58 102995157 200000000 = true := by decide

theorem row_59 : rowCheck 59 514840539 1000000000 = true := by decide

theorem all_rows : rowsCertified separators :=
  And.intro row_2 (And.intro row_3 (And.intro row_4 (And.intro row_5 (And.intro row_6 (And.intro row_7 (And.intro row_8 (And.intro row_9 (And.intro row_10 (And.intro row_11 (And.intro row_12 (And.intro row_13 (And.intro row_14 (And.intro row_15 (And.intro row_16 (And.intro row_17 (And.intro row_18 (And.intro row_19 (And.intro row_20 (And.intro row_21 (And.intro row_22 (And.intro row_23 (And.intro row_24 (And.intro row_25 (And.intro row_26 (And.intro row_27 (And.intro row_28 (And.intro row_29 (And.intro row_30 (And.intro row_31 (And.intro row_32 (And.intro row_33 (And.intro row_34 (And.intro row_35 (And.intro row_36 (And.intro row_37 (And.intro row_38 (And.intro row_39 (And.intro row_40 (And.intro row_41 (And.intro row_42 (And.intro row_43 (And.intro row_44 (And.intro row_45 (And.intro row_46 (And.intro row_47 (And.intro row_48 (And.intro row_49 (And.intro row_50 (And.intro row_51 (And.intro row_52 (And.intro row_53 (And.intro row_54 (And.intro row_55 (And.intro row_56 (And.intro row_57 (And.intro row_58 (And.intro row_59 (True.intro))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem residual_indices : separators.map Row.n = (List.range 58).map (fun n => n + 2) := by decide

theorem parameters : scale = 2^64 ∧ powerTerms = 48 ∧ integralTerms = 48 ∧ binomialTail = (2^64 : Int) / 2^49 := by decide

end ResidualCertificate61
