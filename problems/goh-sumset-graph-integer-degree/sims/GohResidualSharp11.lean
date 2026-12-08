import Std

namespace GohResidualSharp11
set_option maxHeartbeats 5000000
set_option maxRecDepth 100000

theorem sq_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact Int.mul_nonneg hx hx
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem large_diff_poly (b c s : Int) (hb : 13 ≤ b) (hc : 0 < c)
    (hs : 2*b+c-1 ≤ s) : 48*b*c < 4*s*s+5*s*c := by
  have hw : 0 ≤ 13*s-25*b-13*c := by omega
  have hz : 0 ≤ 4*(13*s+25*b+13*c)+65*c := by omega
  have hp := Int.mul_nonneg hw hz
  have hsq := sq_nonneg (5000*b-3887*c)
  have hcc := Int.mul_pos hc hc
  have hidentity :
      10000*(2500*b*b-3887*b*c+1521*c*c) =
        (5000*b-3887*c)*(5000*b-3887*c)+101231*c*c := by grind
  have hidentity2 :
      169*(4*s*s+5*s*c-48*b*c) =
        2500*b*b-3887*b*c+1521*c*c+
        (13*s-25*b-13*c)*(4*(13*s+25*b+13*c)+65*c) := by grind
  grind

theorem large_diff_bound (b c s t q : Int) (hb : 13 ≤ b) (hc : 0 < c)
    (ht : 0 ≤ t) (hk : 2*b+c-1 ≤ s) (htc : t ≤ c)
    (hdiff : 8*t ≤ 4*(q-s)+3*c) : 12*b*t < q*s := by
  have hs : 0 < s := by omega
  have hp := large_diff_poly b c s hb hc hk
  have hq := Int.mul_le_mul_of_nonneg_right hdiff (Int.le_of_lt hs)
  by_cases h : 12*b ≤ 2*s
  · have hm := Int.mul_le_mul_of_nonneg_right h ht
    have hpos : 0 < 4*s-3*c := by omega
    have hh := Int.mul_pos hpos hs
    grind
  · have ha : 0 ≤ 12*b-2*s := by omega
    have hm := Int.mul_le_mul_of_nonneg_left htc ha
    grind

theorem small_index_poly (b c s : Int) (hb : 8 ≤ b) (hc : 0 < c)
    (hk : 2*b+c-1 ≤ s) : 96*b*c < s*(36*b+8*c) := by
  have hw : 0 ≤ 8*s-15*b-8*c := by omega
  have hz : 0 ≤ 36*b+8*c := by omega
  have hp := Int.mul_nonneg hw hz
  have hsq := sq_nonneg (3*b-c)
  have hcc := Int.mul_pos hc hc
  have hidentity :
      8*(s*(36*b+8*c)-96*b*c) =
        60*(3*b-c)*(3*b-c)+4*c*c+(8*s-15*b-8*c)*(36*b+8*c) := by grind
  grind

theorem small_index_bound (b c s t q : Int) (hb : 8 ≤ b) (hc : 0 < c)
    (ht : 0 ≤ t) (hk : 2*b+c-1 ≤ s) (htq : s+t ≤ q)
    (hq : 3*q < 8*c) : 12*b*t < q*s := by
  have hs : 0 < s := by omega
  have hp := small_index_poly b c s hb hc hk
  have hm := Int.mul_le_mul_of_nonneg_left (show t ≤ q-s by omega) (show 0 ≤ 12*b by omega)
  by_cases h : 12*b ≤ s
  · have hh := Int.mul_le_mul_of_nonneg_right h ht
    have hpos := Int.mul_pos hs hs
    have hqs := Int.mul_le_mul_of_nonneg_right htq (Int.le_of_lt hs)
    grind
  · have ha : 0 < 12*b-s := by omega
    have hh := Int.mul_lt_mul_of_pos_right hq ha
    grind

-- Pure scalar index-four rigidity (including quotient-self allowed pairs).
theorem index_four_profile (j b c s t : Int) (hj : 1 ≤ j) (hb : 1 ≤ b)
    (hc : 1 ≤ c) (hcj : c ≤ j) (ht : 0 ≤ t) (htc : t ≤ c)
    (hk : 2*b+c-1 ≤ s) (htq : s+t ≤ 4*j)
    (hr : j*s ≤ 3*b*t) : c=j ∧ t=j ∧ j-1 ≤ b ∧ b ≤ j := by
  have h0 := Int.mul_le_mul_of_nonneg_left htc (show 0 ≤ 3*b by omega)
  have h1 := Int.mul_le_mul_of_nonneg_left hk (show 0 ≤ j by omega)
  have hbase : 0 ≤ b*(3*c-2*j)-j*(c-1) := by grind
  by_cases hfar : 2*j-c+1 ≤ b
  · let k := j-c+1
    let w := b-(2*j-c+1)
    have hkpos : 0 < k := by dsimp [k]; omega
    have hw : 0 ≤ w := by dsimp [w]; omega
    have hbkw : b=j+k+w := by dsimp [k,w]; omega
    have hq : t ≤ j-k-2*w := by dsimp [k,w]; omega
    have hs : 3*j+k+2*w ≤ s := by dsimp [k,w]; omega
    have htbound := Int.mul_le_mul_of_nonneg_left hq (show 0 ≤ 3*b by omega)
    have hsbound := Int.mul_le_mul_of_nonneg_left hs (show 0 ≤ j by omega)
    have hkk := Int.mul_pos hkpos hkpos
    have hjk := Int.mul_pos (show 0 < j by omega) hkpos
    have hwj := Int.mul_nonneg hw (show 0 ≤ j by omega)
    have hwk := Int.mul_nonneg hw (Int.le_of_lt hkpos)
    have hww := sq_nonneg w
    have he :
        3*(j+k+w)*(j-k-2*w)-j*(3*j+k+2*w) =
        -3*k*k-j*k-5*j*w-9*k*w-6*w*w := by grind
    grind
  · have hnear : b ≤ 2*j-c := by omega
    by_cases hclt : c < j
    · have hcoef : 0 < 3*c-2*j := by
        apply Classical.byContradiction
        intro hn
        have hn' : 3*c-2*j ≤ 0 := by omega
        have hx := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ b by omega) hn'
        have hy := Int.mul_nonneg (show 0 ≤ j by omega) (show 0 ≤ c-1 by omega)
        by_cases hcone : c=1
        · have hh : 3*c-2*j < 0 := by omega
          have hp := Int.mul_neg_of_pos_of_neg (show 0 < b by omega) hh
          grind
        · have hp := Int.mul_pos (show 0 < j by omega) (show 0 < c-1 by omega)
          grind
      have hm := Int.mul_le_mul_of_nonneg_right hnear (Int.le_of_lt hcoef)
      have hkk := Int.mul_pos (show 0 < j-c by omega) (show 0 < j-c by omega)
      have hjk := Int.mul_nonneg (show 0 ≤ j by omega) (show 0 ≤ j-c-1 by omega)
      have he :
          (2*j-c)*(3*c-2*j)-j*(c-1) =
          -3*(j-c)*(j-c)-j*(j-c-1) := by grind
      grind
    · have hceq : c=j := by omega
      have hbj : b ≤ j := by omega
      have hblow : j-1 ≤ b := by
        apply Classical.byContradiction
        intro hn
        have hp := Int.mul_pos (show 0 < j by omega) (show 0 < j-1-b by omega)
        rw [hceq] at hbase
        have he : b*(3*j-2*j)-j*(j-1) = -(j*(j-1-b)) := by grind
        rw [he] at hbase
        omega
      have hteq : t=j := by
        apply Classical.byContradiction
        intro hn
        have htl : t ≤ j-1 := by omega
        have hm := Int.mul_le_mul_of_nonneg_left htl (show 0 ≤ 3*b by omega)
        have hprod := Int.mul_nonneg (show 0 ≤ j-b by omega) (show 0 ≤ j by omega)
        have hb3 : j < 3*b := by omega
        grind
      exact ⟨hceq,hteq,hblow,hbj⟩

-- A smaller quotient cannot have q >= 6c in a potential 1/12 profile.
theorem quotient_lt_six_c (b c s t q : Int) (hb : 1 ≤ b) (hc : 2 ≤ c)
    (hk : 2*b+c-1 ≤ s) (htc : t ≤ c) (hr : q*s ≤ 12*b*t) : q < 6*c := by
  apply Classical.byContradiction
  intro hn
  have hq : 6*c ≤ q := by omega
  have hm := Int.mul_le_mul_of_nonneg_right hq (show 0 ≤ s by omega)
  have ht := Int.mul_le_mul_of_nonneg_left htc (show 0 ≤ 12*b by omega)
  have hp := Int.mul_pos (show 0 < 6*c by omega) (show 0 < s-2*b by omega)
  grind

def divisors (q : Nat) : List Nat :=
  (List.range' 1 q).filter (fun j => q % j == 0)
def lowerCC (q c : Nat) : Nat :=
  (divisors q).foldl (fun lo j => min lo ((2*((c+j-1)/j)-1)*j)) q
def powerTwo (q : Nat) : Bool := q &&& (q-1) == 0

-- With a nontrivial difference set, the overlap count gives
-- 2t <= u + floor(c(c-1)/(L-1)).
def degreeUpper (q c u : Nat) : Nat :=
  let L := lowerCC q c
  let t := min (min c u) (if L > u then c-1 else c)
  if L ≤ 1 then t else min t ((u+c*(c-1)/(L-1))/2)

abbrev Profile := Nat × Nat × Nat × Nat × Nat

def smallProfiles : List Profile :=
  (List.range' 1 12).flatMap fun b =>
    (List.range' 3 (12*b-2)).flatMap fun q =>
      if q%3 == 0 || q%5 == 0 || q%7 == 0 || powerTwo q then [] else
      (List.range' 1 q).filterMap fun c =>
        let s := 2*b+c-1
        if s < q && 12*b*min c (q-s) ≥ q*s then
          let t := degreeUpper q c (q-s)
          if 12*b*t ≥ q*s then some (q,b,c,s,t) else none
        else none

theorem small_profile_table : smallProfiles =
    [(11,2,3,6,3),(13,3,3,8,3),(44,10,11,30,11),
     (44,11,11,32,11),(52,12,13,36,13)] := by decide

-- Literal prime-quotient enumeration: translate and scale B to contain 0 and 1.
def choose : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, x::xs => (choose k xs).map (x::·) ++ choose (k+1) xs

def sumset (q : Nat) (B C : List Nat) : List Nat :=
  ((B.flatMap fun x => C.map fun y => (x+y)%q).eraseDups)

def noFull (q b c s : Nat) : Bool :=
  (choose (b-2) (List.range' 2 (q-2))).all fun B' =>
    let B := 0::1::B'
    (choose c ((List.range q).filter fun x => !B.contains x)).all fun C =>
      let S := sumset q B (B++C)
      S.length != s || (sumset q C C).any S.contains

theorem prime_eleven : noFull 11 2 3 6 = true := by decide
theorem prime_thirteen : noFull 13 3 3 8 = true := by decide

#print axioms large_diff_poly
#print axioms large_diff_bound
#print axioms small_index_poly
#print axioms small_index_bound
#print axioms index_four_profile
#print axioms quotient_lt_six_c
#print axioms small_profile_table
#print axioms prime_eleven
#print axioms prime_thirteen
end GohResidualSharp11
