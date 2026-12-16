import Std

/- Exact algebraic certificate for the explicit two- and three-function
counterexamples to Hermoso-Alcazar's multiple-pole impossibility claim.
All identities over rationals are symbolic, not finite-point tests.
Ordinary differentiation and the general n construction are proved in the manuscript. -/

def Q (x : Rat) : Rat := x*x-1
def P (x : Rat) : Rat := 3*x^5-10*x^3+15*x
def Pd (x : Rat) : Rat := 15*x^4-30*x^2+15

theorem pd_is_qsquare (x : Rat) : Pd x = 15 * (Q x)^2 := by
  unfold Pd Q
  grind

theorem two_jet_wronskian (q dq p dp : Rat) (hn : q ≠ 0) :
  (1/q)*((dp*q-p*dq)/(q*q)) - (p/q)*(-dq/(q*q)) = dp/(q*q) := by
  grind

theorem two_example (x : Rat) (hn : Q x ≠ 0) :
  (1/Q x)*((Pd x*Q x-P x*(2*x))/(Q x*Q x)) -
  (P x/Q x)*(-(2*x)/(Q x*Q x)) = 15 := by
  rw [two_jet_wronskian _ _ _ _ hn, pd_is_qsquare]
  grind

def T (x : Rat) : Rat := 5*x^8-28*x^6+70*x^4-140*x^2+280
def Td (x : Rat) : Rat := 40*x^7-168*x^5+280*x^3-280*x
def Tdd (x : Rat) : Rat := 280*x^6-840*x^4+840*x^2-280

def det3 (a b c d e f g h i : Rat) : Rat :=
  a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

theorem three_jet_scaling (h hd hdd v w wd wdd : Rat) :
  det3 h (h*v) (h*w)
       hd (hd*v+h) (hd*w+h*wd)
       hdd (hdd*v+2*hd) (hdd*w+2*hd*wd+h*wdd)
  = h^3*wdd := by
  unfold det3
  grind

theorem tdd_is_qcube (x : Rat) : Tdd x = 280*(Q x)^3 := by
  unfold Tdd Q
  grind

theorem three_example (x hd hdd : Rat) (hn : Q x ≠ 0) :
  let h := 1/Q x
  let v := x+2
  det3 h (h*v) (h*T x)
       hd (hd*v+h) (hd*T x+h*Td x)
       hdd (hdd*v+2*hd) (hdd*T x+2*hd*Td x+h*Tdd x) = 280 := by
  dsimp only
  rw [three_jet_scaling, tdd_is_qcube]
  grind

theorem poles_two : Q 1 = 0 ∧ Q (-1) = 0 ∧ P 1 = 8 ∧ P (-1) = -8 := by unfold Q P; grind

theorem poles_three : (1:Rat)+2 ≠ 0 ∧ (-1:Rat)+2 ≠ 0 ∧ T 1 = 187 ∧ T (-1) = 187 := by unfold T; grind

#print axioms pd_is_qsquare
#print axioms two_jet_wronskian
#print axioms two_example
#print axioms three_jet_scaling
#print axioms tdd_is_qcube
#print axioms three_example
#print axioms poles_two
#print axioms poles_three
