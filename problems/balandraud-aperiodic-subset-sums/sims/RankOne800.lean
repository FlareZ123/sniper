import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 1000

def F (m : Nat) := 1+(m+1)^2/4
def D (h : Nat) := (List.range 16).find? (fun k => h<=2^k) |>.getD 16
def J (h : Nat) := D h+D (D h)
def acap (h : Nat) := ((List.range 32).find? (fun k => 4*h-5<k*k) |>.getD 32)-2
def r (h : Nat) := (List.range 32).find? (fun k => F k>=h) |>.getD 32
def ncap (h : Nat) := min (h-1) (min (h/2+2*(J h-1)) (3*r h-2))

theorem small_bins : (List.range 63).all (fun i => let h:=2*i+3; let n:=ncap h; let a:=acap h;
  (2*n-h<=29) && (4*n-2*h<=58) && ((4*n-2*h)+(4*a+2-h)<=67)) = true := by decide
#print axioms small_bins

theorem large_odd : (List.range 8).all (fun i => let h:=129+2*i;3*r h-2<=h/2) = true := by decide
#print axioms large_odd

theorem energy_c202 : (1000:Nat)*2*202^2*111^2 >=459*(202*203)*(202*203+111^2) := by decide
#print axioms energy_c202

theorem energy_c210 : (2500:Nat)*100 >=39*6363 := by decide
#print axioms energy_c210

theorem energy_base202 : (202:Nat)*9731^202*10000^2*1000000 < 2*9462^2*458999*10000^202 := by decide
#print axioms energy_base202

theorem energy_base210 : (210:Nat)*9731^210*10000^2*1000000 < 2*9462^2*389999*10000^210 := by decide
#print axioms energy_base210

theorem bad_mass : (1000000:Nat)*202^2*3^202<4^202 := by decide
#print axioms bad_mass

theorem energy_step (s : Int) (hs : 202<=s) : 9731*(s+1)<10000*s := by omega
#print axioms energy_step

theorem bad_step (s : Int) (hs : 202<=s) : 3*(s+1)^2<=4*s^2 := by
  have h : 0 <= (s-202)*s := Int.mul_nonneg (by omega) (by omega)
  grind
#print axioms bad_step

theorem arc_constants : (21651:Nat)^2>=3*12500^2 ∧ (10:Nat)^2>=2*7^2 ∧ 4*2004*100>=239*3349 ∧ 3*(10000-269*7)*100>=239*10000 := by decide
#print axioms arc_constants

theorem small_lift (a h n : Int) (ha : 0 <= a) (hh : 2*a+2 <= h)
    (ha2 : a*a+2*a+8 <= 4*h) (hn : a+4 <= n) :
    n*n <= (n-a)^2+h*(n-a)+2*h := by
  have h6 : a*a+8*a <= 6*h := by
    by_cases q : a <= 6
    · have hq : 0 <= (6-a)*(a+2) := Int.mul_nonneg (by omega) (by omega)
      grind
    · have hq : 0 <= (a-4)*(a-6) := Int.mul_nonneg (by omega) (by omega)
      grind
  have hp : 0 <= (h-2*a)*(n-a-4) := Int.mul_nonneg (by omega) (by omega)
  grind
#print axioms small_lift
