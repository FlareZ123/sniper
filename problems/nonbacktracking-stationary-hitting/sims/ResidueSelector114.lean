import Std

namespace ConeSelector114
set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- All numbers are outward-rounded integers. The exact rational source
-- constants and rounding checks are in cone_cubic_all_selector114.py.
def checkProfile (n0 C hi lg t : Nat) : Bool :=
  let n := 248-n0
  let lo := C-hi
  if n > 23*lo+92*(hi-lg)+(if lg>0 then 218 else 0) ||
     n < 10*(C-lg)+93*lg ||
     2*t+44 < 248+2*C || 5*t < 2*n then true
  else
    let WH := min (272*(hi-lg)) (239*(hi-lg)+(n-10*lo-93*lg)/2)
    let slack := 2*t+44-248-2*C
    let s := 5*t-2*n
    let W := min (228*lo+WH) (190*lo+19*slack+WH)
    let L := 504593*t-3015*W
    let B1 := 12344*t+2208*min t ((n-t)/2)+min (3784*t) (3784*s+5675*n0)
    let B2 := 14038*t+min (6144*t) (2838*s)
    decide (L>0 ∧ L^4>1321220^2*B1*B2*1000^2)

def checkAt (n0 : Nat) : Bool :=
  (List.range ((44-n0)/3+1)).all fun C =>
    if C=0 then true else
      (List.range (min C (44-n0-3*C)+1)).all fun hi =>
        (List.range (hi+1)).all fun lg =>
          let n := 248-n0
          if n>23*(C-hi)+92*(hi-lg)+(if lg>0 then 218 else 0) ||
             n<10*(C-lg)+93*lg then true
          else
            (List.range (n/2)).all fun k => checkProfile n0 C hi lg (2*(k+1))

-- Split by inactive count to bound the maximum reduction depth.
theorem cert0 : checkAt 0 = true := by decide
theorem cert1 : checkAt 1 = true := by decide
theorem cert2 : checkAt 2 = true := by decide
theorem cert3 : checkAt 3 = true := by decide
theorem cert4 : checkAt 4 = true := by decide
theorem cert5 : checkAt 5 = true := by decide
theorem cert6 : checkAt 6 = true := by decide
theorem cert7 : checkAt 7 = true := by decide
theorem cert8 : checkAt 8 = true := by decide
theorem cert9 : checkAt 9 = true := by decide
theorem cert10 : checkAt 10 = true := by decide
theorem cert11 : checkAt 11 = true := by decide
theorem cert12 : checkAt 12 = true := by decide
theorem cert13 : checkAt 13 = true := by decide
theorem cert14 : checkAt 14 = true := by decide
theorem cert15 : checkAt 15 = true := by decide
theorem cert16 : checkAt 16 = true := by decide
theorem cert17 : checkAt 17 = true := by decide
theorem cert18 : checkAt 18 = true := by decide
theorem cert19 : checkAt 19 = true := by decide
theorem cert20 : checkAt 20 = true := by decide
theorem cert21 : checkAt 21 = true := by decide
theorem cert22 : checkAt 22 = true := by decide
theorem cert23 : checkAt 23 = true := by decide
theorem cert24 : checkAt 24 = true := by decide
theorem cert25 : checkAt 25 = true := by decide
theorem cert26 : checkAt 26 = true := by decide
theorem cert27 : checkAt 27 = true := by decide
theorem cert28 : checkAt 28 = true := by decide
theorem cert29 : checkAt 29 = true := by decide
theorem cert30 : checkAt 30 = true := by decide
theorem cert31 : checkAt 31 = true := by decide
theorem cert32 : checkAt 32 = true := by decide
theorem cert33 : checkAt 33 = true := by decide
theorem cert34 : checkAt 34 = true := by decide
theorem cert35 : checkAt 35 = true := by decide
theorem cert36 : checkAt 36 = true := by decide
theorem cert37 : checkAt 37 = true := by decide
theorem cert38 : checkAt 38 = true := by decide
theorem cert39 : checkAt 39 = true := by decide
theorem cert40 : checkAt 40 = true := by decide
theorem cert41 : checkAt 41 = true := by decide
theorem cert42 : checkAt 42 = true := by decide
theorem cert43 : checkAt 43 = true := by decide
theorem cert44 : checkAt 44 = true := by decide

-- Every n0 in the bounded profile set is covered by one kernel proof.
theorem allInactive (n0 : Nat) (h : n0 ≤ 44) : checkAt n0 = true := by
  have hh : n0=0 ∨ n0=1 ∨ n0=2 ∨ n0=3 ∨ n0=4 ∨ n0=5 ∨ n0=6 ∨ n0=7 ∨ n0=8 ∨ n0=9 ∨ n0=10 ∨ n0=11 ∨ n0=12 ∨ n0=13 ∨ n0=14 ∨ n0=15 ∨ n0=16 ∨ n0=17 ∨ n0=18 ∨ n0=19 ∨ n0=20 ∨ n0=21 ∨ n0=22 ∨ n0=23 ∨ n0=24 ∨ n0=25 ∨ n0=26 ∨ n0=27 ∨ n0=28 ∨ n0=29 ∨ n0=30 ∨ n0=31 ∨ n0=32 ∨ n0=33 ∨ n0=34 ∨ n0=35 ∨ n0=36 ∨ n0=37 ∨ n0=38 ∨ n0=39 ∨ n0=40 ∨ n0=41 ∨ n0=42 ∨ n0=43 ∨ n0=44 := by omega
  rcases hh with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7 | h8 | h9 | h10 | h11 | h12 | h13 | h14 | h15 | h16 | h17 | h18 | h19 | h20 | h21 | h22 | h23 | h24 | h25 | h26 | h27 | h28 | h29 | h30 | h31 | h32 | h33 | h34 | h35 | h36 | h37 | h38 | h39 | h40 | h41 | h42 | h43 | h44
  · simpa only [h0] using cert0
  · simpa only [h1] using cert1
  · simpa only [h2] using cert2
  · simpa only [h3] using cert3
  · simpa only [h4] using cert4
  · simpa only [h5] using cert5
  · simpa only [h6] using cert6
  · simpa only [h7] using cert7
  · simpa only [h8] using cert8
  · simpa only [h9] using cert9
  · simpa only [h10] using cert10
  · simpa only [h11] using cert11
  · simpa only [h12] using cert12
  · simpa only [h13] using cert13
  · simpa only [h14] using cert14
  · simpa only [h15] using cert15
  · simpa only [h16] using cert16
  · simpa only [h17] using cert17
  · simpa only [h18] using cert18
  · simpa only [h19] using cert19
  · simpa only [h20] using cert20
  · simpa only [h21] using cert21
  · simpa only [h22] using cert22
  · simpa only [h23] using cert23
  · simpa only [h24] using cert24
  · simpa only [h25] using cert25
  · simpa only [h26] using cert26
  · simpa only [h27] using cert27
  · simpa only [h28] using cert28
  · simpa only [h29] using cert29
  · simpa only [h30] using cert30
  · simpa only [h31] using cert31
  · simpa only [h32] using cert32
  · simpa only [h33] using cert33
  · simpa only [h34] using cert34
  · simpa only [h35] using cert35
  · simpa only [h36] using cert36
  · simpa only [h37] using cert37
  · simpa only [h38] using cert38
  · simpa only [h39] using cert39
  · simpa only [h40] using cert40
  · simpa only [h41] using cert41
  · simpa only [h42] using cert42
  · simpa only [h43] using cert43
  · simpa only [h44] using cert44

theorem profile_from_check (n0 C hi lg t : Nat)
    (hc : checkAt n0 = true)
    (hC : 0 < C) (hHi : hi ≤ C) (hLg : lg ≤ hi)
    (hbudget : n0+3*C+hi ≤ 44)
    (ht : 2 ≤ t) (htmax : t ≤ 248-n0) (hteven : t%2=0)
    (hmax : 248-n0 ≤ 23*(C-hi)+92*(hi-lg)+(if lg>0 then 218 else 0))
    (hmin : 10*(C-lg)+93*lg ≤ 248-n0)
    (hslack : 248+2*C ≤ 2*t+44) (hs : 2*(248-n0) ≤ 5*t) :
    let n := 248-n0
    let lo := C-hi
    let WH := min (272*(hi-lg)) (239*(hi-lg)+(n-10*lo-93*lg)/2)
    let slack := 2*t+44-248-2*C
    let s := 5*t-2*n
    let W := min (228*lo+WH) (190*lo+19*slack+WH)
    let L := 504593*t-3015*W
    let B1 := 12344*t+2208*min t ((n-t)/2)+min (3784*t) (3784*s+5675*n0)
    let B2 := 14038*t+min (6144*t) (2838*s)
    L>0 ∧ L^4>1321220^2*B1*B2*1000^2 := by
  unfold checkAt at hc
  have hmC : C ∈ List.range ((44-n0)/3+1) := List.mem_range.mpr (by omega)
  have H := List.all_eq_true.mp hc C hmC
  have hCne : C ≠ 0 := by omega
  simp only [hCne, ite_false] at H
  have hmHi : hi ∈ List.range (min C (44-n0-3*C)+1) := List.mem_range.mpr (by omega)
  have H2 := List.all_eq_true.mp H hi hmHi
  have H3 := List.all_eq_true.mp H2 lg (List.mem_range.mpr (by omega))
  simp only [show ¬ 248-n0 > 23*(C-hi)+92*(hi-lg)+(if lg>0 then 218 else 0) by omega,
    show ¬ 248-n0 < 10*(C-lg)+93*lg by omega, decide_false, Bool.false_or] at H3
  have hmK : t/2-1 ∈ List.range ((248-n0)/2) := List.mem_range.mpr (by omega)
  have H4 := List.all_eq_true.mp H3 (t/2-1) hmK
  have hT : 2*(t/2-1+1)=t := by omega
  rw [hT] at H4
  unfold checkProfile at H4
  simp only [show ¬ 248-n0 > 23*(C-hi)+92*(hi-lg)+(if lg>0 then 218 else 0) by omega,
    show ¬ 248-n0 < 10*(C-lg)+93*lg by omega,
    show ¬ 2*t+44 < 248+2*C by omega,
    show ¬ 5*t < 2*(248-n0) by omega,
    decide_false, Bool.false_or, Bool.false_eq_true, ite_false, decide_eq_true_eq] at H4
  exact H4

theorem allProfiles (n0 C hi lg t : Nat)
    (hC : 0 < C) (hHi : hi ≤ C) (hLg : lg ≤ hi)
    (hbudget : n0+3*C+hi ≤ 44)
    (ht : 2 ≤ t) (htmax : t ≤ 248-n0) (hteven : t%2=0)
    (hmax : 248-n0 ≤ 23*(C-hi)+92*(hi-lg)+(if lg>0 then 218 else 0))
    (hmin : 10*(C-lg)+93*lg ≤ 248-n0)
    (hslack : 248+2*C ≤ 2*t+44) (hs : 2*(248-n0) ≤ 5*t) :
    let n := 248-n0
    let lo := C-hi
    let WH := min (272*(hi-lg)) (239*(hi-lg)+(n-10*lo-93*lg)/2)
    let slack := 2*t+44-248-2*C
    let s := 5*t-2*n
    let W := min (228*lo+WH) (190*lo+19*slack+WH)
    let L := 504593*t-3015*W
    let B1 := 12344*t+2208*min t ((n-t)/2)+min (3784*t) (3784*s+5675*n0)
    let B2 := 14038*t+min (6144*t) (2838*s)
    L>0 ∧ L^4>1321220^2*B1*B2*1000^2 :=
  profile_from_check n0 C hi lg t (allInactive n0 (by omega)) hC hHi hLg hbudget ht htmax hteven hmax hmin hslack hs

#print axioms allProfiles
end ConeSelector114
