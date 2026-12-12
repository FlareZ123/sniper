import Std

/-! Exact integer gates for the quarter-budget and 8192 rank-one reduction.
The manuscript supplies finite-group, Fourier, and elementary real-log arguments. -/
namespace RankOne8192_107
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 1024
set_option linter.unusedVariables false

theorem quarter_log_gate (k : Nat) : 288*(13+k) <= 2^(12+k) := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [show 12+(k+1)=12+k+1 by omega, Nat.pow_succ]
    calc
      288*(13+(k+1)) <= 2*(288*(13+k)) := by omega
      _ <= 2*2^(12+k) := Nat.mul_le_mul_left _ ih
      _ = 2^(12+k)*2 := by ac_rfl

theorem dyadic_gates (k : Nat) :
    512*(14+k) <= 2^(13+k) ∧
    126*(2*(14+k)+2) <= 2^(13+k) ∧
    81*(46*(14+k)+161) <= 8*2^(13+k) ∧
    12000*(14+k) < 21*2^(13+k) := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [show 13+(k+1)=13+k+1 by omega, Nat.pow_succ]
    rcases ih with ⟨h1,h2,h3,h4⟩
    refine ⟨?_,?_,?_,?_⟩
    · calc
        512*(14+(k+1)) <= 2*(512*(14+k)) := by omega
        _ <= 2*2^(13+k) := Nat.mul_le_mul_left _ h1
        _ = 2^(13+k)*2 := by ac_rfl
    · calc
        126*(2*(14+(k+1))+2) <= 2*(126*(2*(14+k)+2)) := by omega
        _ <= 2*2^(13+k) := Nat.mul_le_mul_left _ h2
        _ = 2^(13+k)*2 := by ac_rfl
    · calc
        81*(46*(14+(k+1))+161) <= 2*(81*(46*(14+k)+161)) := by omega
        _ <= 2*(8*2^(13+k)) := Nat.mul_le_mul_left _ h3
        _ = 8*(2^(13+k)*2) := by ac_rfl
    · calc
        12000*(14+(k+1)) <= 2*(12000*(14+k)) := by omega
        _ < 2*(21*2^(13+k)) := Nat.mul_lt_mul_of_pos_left h4 (by decide)
        _ = 21*(2^(13+k)*2) := by ac_rfl

theorem trim_cost (h n d : Int) (hh : 0 <= h) (hd : 2*d <= h) (hd2 : h <= 2*d+1)
    (hn : d < n) : n-d <= 2*n-h := by omega

theorem origin_small (m a : Int) (hm : 4096 <= m) (ha : 0 <= a) (hsq : a*a <= m) : 64*a <= m := by
  by_cases h : 64*a <= m
  · exact h
  · have p := Int.mul_pos (show 0 < 64*a-m by omega) (show 0 < 64*a+m by omega)
    have q := Int.mul_nonneg (show 0 <= m-4096 by omega) (show 0 <= m by omega)
    grind

theorem origin_large (m a : Int) (hm : 4096 <= m) (ha : 0 <= a) (hsq : a*a <= 4*m) : 32*a <= m := by
  by_cases h : 32*a <= m
  · exact h
  · have p := Int.mul_pos (show 0 < 32*a-m by omega) (show 0 < 32*a+m by omega)
    have q := Int.mul_nonneg (show 0 <= m-4096 by omega) (show 0 <= m by omega)
    grind

theorem quarter_small_payment (m a d B c : Int) (hm : 4096 <= m)
    (ha : 64*a <= m) (hd : 48*d <= m) (hb : 4*B <= m)
    (hc : m-a-d-B <= c) : m*m+2*m+5 < 2*c*c := by
  have h : 57*m <= 80*c := by omega
  have p := Int.mul_nonneg (show 0 <= 80*c-57*m by omega) (show 0 <= 80*c+57*m by omega)
  have q := Int.mul_nonneg (show 0 <= m-1000 by omega) (show 0 <= m by omega)
  grind

theorem quarter_large_payment (m h a d B c : Int) (hm : 4096 <= m)
    (hh : m <= 4*h) (ha : 32*a <= m) (hd : 48*d <= m)
    (hb : 4*B <= m) (hc : m-a-d-B <= c) :
    m*m+2*m+5 < 2*c*c+2*h*c := by
  have hc' : 2*m <= 3*c := by omega
  have p := Int.mul_nonneg (show 0 <= 3*c-2*m by omega) (show 0 <= 3*c+2*m by omega)
  have q := Int.mul_nonneg (show 0 <= 4*h-m by omega) (show 0 <= c by omega)
  have r := Int.mul_nonneg (show 0 <= 3*c-2*m by omega) (show 0 <= m by omega)
  have t := Int.mul_nonneg (show 0 <= m-100 by omega) (show 0 <= m by omega)
  grind

theorem early_growth_constant : (437:Nat)^5 > 16*250^5 := by decide

theorem early_overlap (m x z a : Int) (hm : 8192 <= m) (hz : 0 <= z)
    (hx : 125*m <= 126*x) (hzm : 4*z <= m)
    (ha : x*a >= z*(x-z)) : 250*a >= 187*z := by
  by_cases h : 250*a >= 187*z
  · exact h
  · have xp : 0 < x := by omega
    have p := Int.mul_pos (show 0 < 187*z-250*a by omega) xp
    have q := Int.mul_nonneg (show 0 <= 63*x-250*z by omega) hz
    grind

theorem budget_baseline (m n F M : Int) (hm : 8192 <= m)
    (hF : 4*F <= m*m+2*m+5)
    (hn : 2*n*n <= 8*F-4*M+27*m+162) :
    4*M-32*m <= 2*(m*m-n*n) := by grind

-- T is the singleton payment, t=2*T.
theorem near_bootstrap (m D G t : Int) (hm : 8192 <= m) (hD : 13 <= D)
    (hgate : 512*D <= m) (hG0 : 0 <= G) (hG : G <= 2*m)
    (hpay : 20*m*t <= 2*m*(23*D-21)*G+20*G*G+215*m*m)
    (hquarter : m*m-20*m+64 <= 32*t) : False := by
  have p := Int.mul_nonneg (show 0 <= 2*m-G by omega) (show 0 <= G+2*m by omega)
  have q := Int.mul_nonneg (show 0 <= 2*m-G by omega) (show 0 <= 23*D-21 by omega)
  have q' := Int.mul_nonneg q (show 0 <= m by omega)
  have h1 : 20*m*t <= (92*D+211)*m*m := by grind
  have h2 : 20*t <= (92*D+211)*m := by
    by_cases h : 20*t <= (92*D+211)*m
    · exact h
    · have r := Int.mul_pos (show 0 < 20*t-(92*D+211)*m by omega) (show 0 < m by omega)
      grind
  have r := Int.mul_nonneg (show 0 <= m-512*D by omega) (show 0 <= m by omega)
  have s := Int.mul_pos (show 0 < 2560*D-736*D-1688-100 by omega) (show 0 < m by omega)
  grind

theorem near_refined (m D G t u : Int) (hm : 8192 <= m) (hD : 13 <= D)
    (hG0 : 0 <= G) (hG : 4*G <= 5*m)
    (hpay : 20*m*t <= 2*m*(23*D-21)*G+20*G*G+215*m*m)
    (hfull : 4*u*u-3*m <= 8*t) : 8*u*u <= (46*D+161)*m := by
  have p := Int.mul_nonneg (show 0 <= 5*m-4*G by omega) (show 0 <= 5*m+4*G by omega)
  have q := Int.mul_nonneg (show 0 <= 5*m-4*G by omega) (show 0 <= 23*D-21 by omega)
  have q' := Int.mul_nonneg q (show 0 <= m by omega)
  have h1 : 80*m*t <= (230*D+775)*m*m := by grind
  have h2 : 80*t <= (230*D+775)*m := by
    by_cases h : 80*t <= (230*D+775)*m
    · exact h
    · have r := Int.mul_pos (show 0 < 80*t-(230*D+775)*m by omega) (show 0 < m by omega)
      grind
  grind

theorem near_ratio (m D u : Int) (hm : 0 < m) (hu : 0 <= u)
    (hnear : 8*u*u <= (46*D+161)*m)
    (hgate : 81*(46*D+161) <= 8*m) : 9*u <= m := by
  by_cases h : 9*u <= m
  · exact h
  · have p := Int.mul_pos (show 0 < 9*u-m by omega) (show 0 < 9*u+m by omega)
    have q := Int.mul_nonneg (show 0 <= 8*m-81*(46*D+161) by omega) (show 0 <= m by omega)
    grind

theorem spectral_constants :
    (26:Nat)^2 > 3*15^2 ∧
    (253*8192+60)*2250 < 7*8192*(10*8192) ∧
    3*2250 < 7*8194 := by decide

theorem arc_gate (m D s a c : Int) (hs : 21*m <= 100*s)
    (ha : a=2*s+1) (hc : c=20*D) (hm : 12000*D < 21*m) : 12*c < a := by omega

theorem arc_extension (a a0 c z : Int) (hc : 0 <= c) (ha : 12*c < a)
    (hgood : 7*a <= 9*a0) (hz : 3*a0-c <= z) : 9*a < 4*z := by omega

theorem three_fibers (a c x y w z : Int) (hc : 0 <= c) (ha : 12*c < a)
    (he : a=2*x+y) (hw1 : 2*x<=w) (hw2 : 2*y<=w)
    (hz : 6*x+2*y+w-5*c <= z) : 9*a < 4*z := by omega

theorem proper_pair (x y h c z : Int) (h1 : h<=z)
    (h2 : 2*(x+y)-2*c-h<=z) : x+y-c<=z := by omega

theorem subgroup_gap (a c h k : Int) (hc : 0 <= c) (ha : 12*c < a)
    (hh : 0 <= h) (hk : 3 <= k) (hcap : 2*a-c <= k*h) :
    5*a < 4*(k-1)*h := by
  have p := Int.mul_nonneg (show 0 <= k-3 by omega) hh
  grind

theorem paired_ratio (m s u v p : Int) (hm : 0 <= m) (hu : 9*u<=m)
    (hv : 2*v<=u+1) (hs : 21*m+300<=100*s) (hp : s-v<=p) :
    147*s <= 200*p := by omega

theorem ambient_room (s p n b bc : Int) (hs : 0 <= s)
    (hp : 147*s<=200*p) (hn : (s+p)*(s+p)<=4*n)
    (hb : s*s<=4*b) (hc : p*p<=2*bc) (hbc : b+bc<=n) :
    120409*s*s<=160000*n ∧ s*s<=4*(n-b) := by
  have p0 := Int.mul_nonneg (show 0 <= 200*p-147*s by omega) (show 0 <= 200*p+147*s by omega)
  have p1 := Int.mul_nonneg (show 0 <= 200*(s+p)-347*s by omega) (show 0 <= 200*(s+p)+347*s by omega)
  have s2 := Int.mul_nonneg hs hs
  constructor
  · grind
  · have hh : s*s<=2*p*p := by grind
    grind

theorem no_wrap (s j u n : Int) (hs : 1000 <= s)
    (hj : 4*j <= 5*s+4) (hu : 2*u <= 2*s*j-s*(s-1))
    (hn : 120409*s*s <= 160000*n) : u<n := by
  have p := Int.mul_nonneg (show 0 <= 5*s+4-4*j by omega) (show 0 <= s by omega)
  have q := Int.mul_pos (show 0 < s-600 by omega) (show 0 < s by omega)
  grind

theorem boundary_increment (s g b a : Int) (hs : 1476 <= s)
    (glo : 9*s-4 <= 4*g) (ghi : 4*g <= 9*s)
    (hb : s*s <= 4*b) (ha : 0 <= a) (pay : g*b <= a*(2*b+4*g)) :
    10*s <= 9*a := by
  by_cases h : 10*s <= 9*a
  · exact h
  · have h1 : 40 < g-2*a := by omega
    have sp : 0 < s := by omega
    have bp : 0 < b := by
      have := Int.mul_pos sp sp
      omega
    have p := Int.mul_pos (show 0 < g-2*a-40 by omega) bp
    have gp : 0 < g := by omega
    have q := Int.mul_pos (show 0 < 10*s-9*a by omega) gp
    have r := Int.mul_nonneg (show 0 <= 9*s-4*g by omega) (show 0 <= s by omega)
    grind

theorem descent_endpoint (m r s : Int) (hm : 8192 <= m) (hr : 0 <= r)
    (hrhi : 100*r <= 21*m+400) (hs : m-1 <= 2*s) :
    2*s*(s+1)>11*r*r+2*r := by
  have p := Int.mul_nonneg (show 0 <= 21*m+400-100*r by omega) (show 0 <= 21*m+400+100*r by omega)
  have q := Int.mul_nonneg (show 0 <= 2*s+1-m by omega) (show 0 <= 2*s+1+m by omega)
  have t := Int.mul_nonneg (show 0 <= m-2000 by omega) (show 0 <= m by omega)
  grind

#print axioms quarter_log_gate
#print axioms dyadic_gates
#print axioms trim_cost
#print axioms origin_small
#print axioms origin_large
#print axioms quarter_small_payment
#print axioms quarter_large_payment
#print axioms early_growth_constant
#print axioms early_overlap
#print axioms budget_baseline
#print axioms near_bootstrap
#print axioms near_refined
#print axioms near_ratio
#print axioms spectral_constants
#print axioms arc_gate
#print axioms arc_extension
#print axioms three_fibers
#print axioms proper_pair
#print axioms subgroup_gap
#print axioms paired_ratio
#print axioms ambient_room
#print axioms no_wrap
#print axioms boundary_increment
#print axioms descent_endpoint
end RankOne8192_107
