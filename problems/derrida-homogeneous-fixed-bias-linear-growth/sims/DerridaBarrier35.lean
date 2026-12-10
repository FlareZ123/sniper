import Std

/-! Independent scalar and comparison checks for the translating/contracting CDF
barrier. Rational algebra; the accompanying manuscript gives the real and
probabilistic arguments. No numerical approximation or native_decide. -/
namespace Derrida35

theorem cdf_identity (p h dp dm : Rat) :
    p*(h*h-dp)+(1-p)*(2*h-h*h+dm) =
      h-(2*p-1)*h*(1-h)-p*dp+(1-p)*dm := by grind

theorem majority_cut (h delta : Rat) (hh0 : 0 <= h) (hh : h <= 3/4)
    (hd : 0 <= delta) : (delta/8)*h <= (delta/2)*h*(1-h) := by
  have h1 : (1/4:Rat) <= 1-h := by grind
  have h2 : 0 <= (delta/2)*h := Rat.mul_nonneg (by grind) hh0
  have hp := Rat.mul_le_mul_of_nonneg_left h1 h2
  grind

theorem plus_cut (h rho b : Rat) (hh : 3/4 <= h) (hr : rho <= 1/2)
    (hb : 0 <= b) : b*h/12 <= b*(h-rho)*(h-rho) := by
  have h1 : h/3 <= h-rho := by grind
  have h2 : (1/4:Rat) <= h-rho := by grind
  have h3 : 0 <= h-rho := by grind
  have h4 : 0 <= h/3 := by grind
  have hs1 := Rat.mul_le_mul_of_nonneg_right h1 h3
  have hs2 := Rat.mul_le_mul_of_nonneg_left h2 h4
  have hs : h/12 <= (h-rho)*(h-rho) := by grind
  have hs3 := Rat.mul_le_mul_of_nonneg_left hs hb
  grind

theorem low_contract (h delta m o : Rat) (hh0 : 0 <= h) (hh : h <= 3/4)
    (hd : 0 <= delta) (hm : m <= delta/8)
    (ho : o <= h-(delta/2)*h*(1-h)) : o <= (1-m)*h := by
  have h1 := majority_cut h delta hh0 hh hd
  have h2 := Rat.mul_le_mul_of_nonneg_right hm hh0
  grind

theorem high_contract (h rho b m o : Rat) (hh : 3/4 <= h)
    (hr : rho <= 1/2) (hb : 0 <= b) (hm : m <= b/12)
    (ho : o <= h-b*(h-rho)*(h-rho)) : o <= (1-m)*h := by
  have h1 := plus_cut h rho b hh hr hb
  have hh0 : 0 <= h := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_right hm hh0
  grind

theorem cap_contract (rho b m o : Rat) (hr : rho <= 1/2)
    (hb : 0 <= b) (hm : m <= b/12)
    (ho : o <= 1-b*(1-rho)*(1-rho)) : o <= 1-m := by
  have h := plus_cut 1 rho b (by grind) hr hb
  grind

theorem mixed_shift (q rho H Hnew : Rat) (hq0 : 0 <= q) (hq1 : q <= 1)
    (hr0 : 0 <= rho) (hr1 : rho <= 1) (hH : 0 <= H)
    (hnew : q*H <= Hnew) :
    q*(rho+(1-rho)*H) <= q*rho+(1-q*rho)*Hnew := by
  have h1 : q*rho <= rho := by
    have hp := Rat.mul_le_mul_of_nonneg_right hq1 hr0
    grind
  have h2 : 0 <= 1-q*rho := by grind
  have h3 : 0 <= q*H := Rat.mul_nonneg hq0 hH
  have h4 : 1-rho <= 1-q*rho := by grind
  have hp1 := Rat.mul_le_mul_of_nonneg_left hnew h2
  have hp2 := Rat.mul_le_mul_of_nonneg_right h4 h3
  grind

theorem moment_reaction (R I L delta : Rat) (hd : 0 <= delta)
    (hi : (R-L)/4 <= I) :
    R-delta*I <= (1-delta/4)*R+delta*L/4 := by
  have h := Rat.mul_le_mul_of_nonneg_left hi hd
  grind

-- A comparison induction for a general state space; the one-step barrier
-- is allowed to change with time, in particular its artificial atom shrinks.
theorem comparison {S : Type} (leq : S -> S -> Prop) (T : S -> S)
    (F B : Nat -> S) (trans : forall a b c, leq a b -> leq b c -> leq a c)
    (mono : forall a b, leq a b -> leq (T a) (T b))
    (init : leq (F 0) (B 0)) (step : forall n, F (n+1) = T (F n))
    (barrier : forall n, leq (T (B n)) (B (n+1))) :
    forall n, leq (F n) (B n) := by
  intro n
  induction n with
  | zero => exact init
  | succ n ih =>
    rw [step n]
    exact trans _ _ _ (mono _ _ ih) (barrier n)

#print axioms cdf_identity
#print axioms majority_cut
#print axioms plus_cut
#print axioms low_contract
#print axioms high_contract
#print axioms cap_contract
#print axioms mixed_shift
#print axioms moment_reaction
#print axioms comparison
end Derrida35
