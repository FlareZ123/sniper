import Std
namespace GohResidualBound11
set_option maxHeartbeats 5000000
set_option maxRecDepth 100000

theorem sq_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Int.mul_nonneg hx hx
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

-- The middle-density case L ≥ 5c/3 gives this strict 77/1000
-- bound for the continuous (s-c)t/(2sq) term.
theorem middle_bound (q s c t : Int) (hc : 0 < c) (hcs : c ≤ s)
    (ht : 0 ≤ t) (htc : t ≤ c) (hd : 10*t ≤ 5*(q-s)+3*c) :
    500*(s-c)*t < 77*s*q := by
  have hs : 0 < s := by omega
  have hsq := Int.mul_pos hs hs
  have hpoly := sq_nonneg (5000*c-1961*s)
  have he : 10000*(385*s*s-1961*s*c+2500*c*c) =
      (5000*c-1961*s)*(5000*c-1961*s)+4479*s*s := by grind
  have hp : 0 < 385*s*s-1961*s*c+2500*c*c := by grind
  have hmul := Int.mul_le_mul_of_nonneg_right hd (show 0 ≤ 77*s by omega)
  by_cases h : 0 ≤ 1730*s-2500*c
  · have hh := Int.mul_le_mul_of_nonneg_left htc h
    grind
  · have hh := Int.mul_nonpos_of_nonpos_of_nonneg (show 1730*s-2500*c ≤ 0 by omega) ht
    have hz := Int.mul_pos hs (show 0 < 385*s-231*c by omega)
    grind

-- The next density interval uses L ≥ 3c/2.
theorem upper_mid_bound (q s c t : Int) (hq : 0 < q) (hc : 0 ≤ c)
    (hcs : c ≤ s) (hcq : c ≤ q) (hlo : 3*q ≤ 10*c)
    (hd : 6*t ≤ 3*(q-s)+2*c) : 20*(s-c)*t ≤ 3*s*q := by
  have hprod := Int.mul_nonneg (show 0 ≤ 10*c-3*q by omega) (show 0 ≤ 147*q-10*c by omega)
  have hsq := sq_nonneg (60*s-21*q-50*c)
  have he : 120*(30*s*s-(21*q+50*c)*s+30*c*q+20*c*c) =
    (60*s-21*q-50*c)*(60*s-21*q-50*c)+(10*c-3*q)*(147*q-10*c) := by grind
  have hp : 0 ≤ 30*s*s-(21*q+50*c)*s+30*c*q+20*c*c := by grind
  have hm := Int.mul_le_mul_of_nonneg_right hd (show 0 ≤ 20*(s-c) by omega)
  grind

-- The interval c/q in [1/3,3/8] uses L ≥ 4c/3.
theorem upper_bound (q s c t : Int) (hq : 0 < q) (hc : 0 ≤ c)
    (hcs : c ≤ s) (hcq : c ≤ q) (hlo : q ≤ 3*c)
    (hd : 8*t ≤ 4*(q-s)+3*c) : 20*(s-c)*t ≤ 3*s*q := by
  have h1 := Int.mul_nonneg hc (show 0 ≤ q-c by omega)
  have h2 := Int.mul_nonneg (Int.le_of_lt hq) (show 0 ≤ 3*c-q by omega)
  have hq2 := Int.mul_pos hq hq
  have hdisc : 0 ≤ 620*c*q-25*c*c-196*q*q := by grind
  have hsq := sq_nonneg (40*s-14*q-35*c)
  have he : 80*(20*s*s-(14*q+35*c)*s+20*c*q+15*c*c) =
    (40*s-14*q-35*c)*(40*s-14*q-35*c)+620*c*q-25*c*c-196*q*q := by grind
  have hp : 0 ≤ 20*s*s-(14*q+35*c)*s+20*c*q+15*c*c := by grind
  have hm := Int.mul_le_mul_of_nonneg_right hd (show 0 ≤ 5*(s-c) by omega)
  grind

-- Large c uses just the complement bound t ≤ q-s.
theorem dense_bound (q s c t : Int) (hq : 0 < q) (hcq : c ≤ q)
    (hcs : c ≤ s) (hlo : 3*q ≤ 8*c) (hd : t ≤ q-s) :
    500*(s-c)*t < 77*s*q := by
  have h1 := Int.mul_nonneg (show 0 ≤ 8*c-3*q by omega) (show 0 ≤ q-c by omega)
  have h2 := Int.mul_nonneg (Int.le_of_lt hq) (show 0 ≤ 8*c-3*q by omega)
  have hq2 := Int.mul_pos hq hq
  have hdisc : 0 < 577000*c*q-250000*c*c-178929*q*q := by grind
  have hsq := sq_nonneg (1000*s-423*q-500*c)
  have he : 2000*(500*s*s-(423*q+500*c)*s+500*c*q) =
    (1000*s-423*q-500*c)*(1000*s-423*q-500*c)+577000*c*q-250000*c*c-178929*q*q := by grind
  have hp : 0 < 500*s*s-(423*q+500*c)*s+500*c*q := by grind
  have hm := Int.mul_le_mul_of_nonneg_right hd (show 0 ≤ 500*(s-c) by omega)
  grind

-- Small-c branch, with the pointwise upper bound attained at s=q-c.
theorem sparse_bound (q s c t : Int) (hq : 0 < q) (hc : 0 ≤ c)
    (hcs : c ≤ s) (hs : 0 < s) (ht : 0 ≤ t) (htc : t ≤ c)
    (hlo : 5*c ≤ q) (hd : t ≤ q-s) : 20*(s-c)*t ≤ 3*s*q := by
  have hqc : 0 < q-c := by omega
  have hpoly := Int.mul_nonneg (show 0 ≤ q-5*c by omega) (show 0 ≤ 6*q-16*c by omega)
  have hp : 20*c*(q-2*c) ≤ 3*q*(q-c) := by grind
  have hps := Int.mul_le_mul_of_nonneg_right hp (Int.le_of_lt hs)
  by_cases h : s ≤ q-c
  · have hm := Int.mul_le_mul_of_nonneg_right htc (show 0 ≤ s-c by omega)
    have hp2 := Int.mul_nonneg hc (show 0 ≤ q-c-s by omega)
    have hx : (s-c)*(q-c) ≤ s*(q-2*c) := by grind
    have hy := Int.mul_le_mul_of_nonneg_right hx hc
    have hz := Int.mul_le_mul_of_nonneg_right hm (Int.le_of_lt hqc)
    have hbound : (q-c)*(20*(s-c)*t) ≤ (q-c)*(3*s*q) := by grind
    exact Int.le_of_mul_le_mul_left hbound hqc
  · have ha : 0 ≤ s-(q-c) := by omega
    have hq2 := Int.mul_pos hq hq
    have hj := Int.mul_nonneg (show 0 ≤ q-5*c by omega) (Int.le_of_lt hq)
    have hjs := Int.mul_nonneg (show 0 ≤ s-(q-c) by omega) (Int.le_of_lt hqc)
    have hcc := sq_nonneg c
    have hcoeff : 0 ≤ (q-c)*s-c*q := by grind
    have hp3 := Int.mul_nonneg ha hcoeff
    have he : c*(q-2*c)*s-(s-c)*(q-s)*(q-c) =
        (s-(q-c))*((q-c)*s-c*q) := by grind
    have hm := Int.mul_le_mul_of_nonneg_right hd (show 0 ≤ s-c by omega)
    have hz := Int.mul_le_mul_of_nonneg_right hm (Int.le_of_lt hqc)
    have hbound : (q-c)*(20*(s-c)*t) ≤ (q-c)*(3*s*q) := by grind
    exact Int.le_of_mul_le_mul_left hbound hqc

theorem lift_bound (q b c s t : Int) (hq : 500 ≤ q) (hb : 1 ≤ b)
    (hc : 1 ≤ c) (hk : 2*b+c-1 ≤ s) (ht : 0 ≤ t) (htc : t ≤ c)
    (hcont : 500*(s-c)*t < 77*s*q) : 64*b*t < 5*s*q := by
  have hs : 0 < s := by omega
  have hm := Int.mul_le_mul_of_nonneg_right hk ht
  have hqs := Int.mul_le_mul_of_nonneg_right hq (Int.le_of_lt hs)
  have hprod := Int.mul_pos hs (show 0 < q by omega)
  grind

-- Exact bounded profile table. Divisors are computed once per q, and L once per c.
def divisors (q : Nat) : List Nat := (List.range' 1 q).filter (fun j => q % j == 0)
def lowerCC (q c : Nat) (ds : List Nat) : Nat :=
  ds.foldl (fun lo j => min lo ((2*((c+j-1)/j)-1)*j)) q
abbrev Profile := Nat × Nat × Nat × Nat × Nat

def profilesAt (q : Nat) : List Profile :=
  if q%3 == 0 || q%5 == 0 || q%7 == 0 || q%4 == 0 then [] else
  let ds := divisors q
  (List.range' 1 (q-2)).flatMap fun c =>
    let L := lowerCC q c ds
    (List.range' 1 ((q-c)/2)).filterMap fun b =>
      let s := 2*b+c-1
      let u := q-s
      let t := min (min c u) (if L > u then c-1 else c)
      if 64*b*t < 5*q*s then none else
      let t := if L ≤ 1 then t else min t ((u+c*(c-1)/(L-1))/2)
      if 64*b*t ≥ 5*q*s then some (q,b,c,s,t) else none

def profiles (lo hi : Nat) : List Profile :=
  (List.range' lo (hi-lo)).flatMap profilesAt

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
theorem table_low : profiles 3 100 =
  [(11,2,3,6,3),(13,3,3,8,3),(17,3,4,9,4),(19,3,5,10,5)] := by decide

#print axioms lift_bound
#print axioms table_low
#print axioms middle_bound
#print axioms upper_mid_bound
#print axioms upper_bound
#print axioms dense_bound
#print axioms sparse_bound
end GohResidualBound11
