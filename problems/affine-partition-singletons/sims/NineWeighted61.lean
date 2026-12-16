import Std

namespace NineWeighted61
set_option maxHeartbeats 5000000

theorem line1 (a b c d f : Nat)
    (h : (1+a+2*b+3*c+4*d+5*f)%9=5) :
    3 <= a+2*b+2*c+3*d+f := by
  by_cases hn : 3 <= a+2*b+2*c+3*d+f
  · exact hn
  · exfalso
    have hw : 1+a+2*b+3*c+4*d+5*f <= 11 := by omega
    have hh : 1+a+2*b+3*c+4*d+5*f = 5 := by omega
    omega

theorem line2 (a b c d f : Nat)
    (h : (2+a+2*b+3*c+4*d+5*f)%9=5) :
    5 <= 2*a+3*b+5*c+2*d+f := by
  by_cases hn : 5 <= 2*a+3*b+5*c+2*d+f
  · exact hn
  · exfalso
    have hw : 2+a+2*b+3*c+4*d+5*f <= 22 := by omega
    have hh : 2+a+2*b+3*c+4*d+5*f = 5 ∨ 2+a+2*b+3*c+4*d+5*f = 14 := by omega
    have C : c=0 := by omega
    have F : f=0 ∨ f=1 ∨ f=2 ∨ f=3 ∨ f=4 := by omega
    rcases F with hf|hf|hf|hf|hf <;> rcases hh with hh|hh <;> omega

theorem line3 (a b c d f : Nat)
    (h : (3+a+2*b+3*c+4*d+5*f)%9=5) :
    4 <= 2*a+4*b+2*c+d+f := by
  by_cases hn : 4 <= 2*a+4*b+2*c+d+f
  · exact hn
  · exfalso
    have hw : 3+a+2*b+3*c+4*d+5*f <= 18 := by omega
    have hh : 3+a+2*b+3*c+4*d+5*f = 5 ∨ 3+a+2*b+3*c+4*d+5*f = 14 := by omega
    have B : b=0 := by omega
    have F : f=0 ∨ f=1 ∨ f=2 ∨ f=3 := by omega
    have C : c=0 ∨ c=1 := by omega
    rcases C with hc|hc <;> rcases F with hf|hf|hf|hf <;> rcases hh with hh|hh <;> omega

theorem excess (e J a b c d f K : Nat)
    (he : 5 <= e) (hJ : J <= 6)
    (hW : a+2*b+3*c+4*d+5*f=50+9*e)
    (hD : 4*a+6*b+6*c+4*d+18*K+36*e=180+9*J)
    (h1 : a>0 -> 31 <= a+2*b+2*c+3*d+f)
    (h2 : b>0 -> 53 <= 2*a+3*b+5*c+2*d+f)
    (h3 : c>0 -> 42 <= 2*a+4*b+2*c+d+f)
    (isolated : a>0 -> 88 <= 8*(a+b+c+d)+f)
    (someIntermediate : a+b+c+d>0)
    (hJeven : J%2=0) : False := by
  have E : e=5 ∨ e=6 := by omega
  have Jcases : J=0 ∨ J=2 ∨ J=4 ∨ J=6 := by omega
  rcases E with he5|he6 <;> subst e <;>
    rcases Jcases with hj0|hj2|hj4|hj6 <;> subst J <;>
    by_cases ha : a=0 <;> by_cases hb : b=0 <;> by_cases hc : c=0 <;>
    simp_all <;> omega

theorem residual_budget (m J e : Nat) (hm : 1 <= m) (hm' : m <= 4)
    (hJ : J <= 6) (h : (9-m)*e <= m*(m-1)+J) :
    e <= 3 ∧ m+10*e+9*m < 91 := by
  have cases : m=1 ∨ m=2 ∨ m=3 ∨ m=4 := by omega
  rcases cases with h1|h2|h3|h4 <;> subst m <;> simp_all <;> omega

theorem partner (e J n2 n3 : Nat) (he : e<=4) (hJ : J<=6)
    (h2 : 8 <= n3+e) (h3 : 7 <= n2+e)
    (hD : 24*n2+60*n3+36*e <= 180+9*J) : False := by omega

theorem extreme_small (e f : Nat) (he : e<=4) (hW : 5*f=50+9*e) : e=0 ∧ f=10 := by omega

theorem extreme_large (e f J : Nat) (he : 5<=e) (hJ : J<=6)
    (hW : 5*f=50+9*e) (hD : 36*e<=180+9*J) : e=5 ∧ f=19 := by omega

theorem projection_budget (forbidden : Nat) (h : 8*forbidden <= 8*44+44*43) : forbidden<=280 := by omega

theorem projection_collision (forbidden : Nat) (h : forbidden<=280) :
    990 < 2*(820-forbidden) := by omega

#print axioms line1
#print axioms line2
#print axioms line3
#print axioms excess
#print axioms residual_budget
#print axioms partner
#print axioms extreme_small
#print axioms extreme_large
#print axioms projection_budget
#print axioms projection_collision
end NineWeighted61
