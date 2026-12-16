import Lean
set_option warningAsError true

-- Q is twice the component charge; D, beta and A are integer counts.
theorem purePositive (Q D beta A C : Int)
    (hQ : Q >= 1) (_hD : D >= 1) (hb : beta >= 0) (hA : A >= 0)
    (charge : Q = 2*D + 4*beta - 4 + A)
    (bound : C <= 12*D + 10*beta - 10 + 2*A) : C <= 16*Q := by
  omega

theorem noPurePositive (Q D beta A C : Int)
    (hQ : Q >= 1) (_hD : D >= 1) (hb : beta >= 0) (hA : A >= 0)
    (charge : Q = 2*D + 4*beta - 4 + A)
    (bound : C <= 16*D + 10*beta - 10 + 2*A) : C <= 24*Q := by
  omega

theorem pureZero (D beta A C : Int)
    (_hD : D >= 1) (hb : beta >= 0) (hA : A >= 0)
    (charge : 0 = 2*D + 4*beta - 4 + A)
    (bound : C <= 12*D + 10*beta - 10 + 2*A) : C <= 14 := by
  omega

theorem noPureZero (D beta A C : Int)
    (_hD : D >= 1) (hb : beta >= 0) (hA : A >= 0)
    (charge : 0 = 2*D + 4*beta - 4 + A)
    (bound : C <= 16*D + 10*beta - 10 + 2*A) : C <= 22 := by
  omega

theorem portBound (H D p A F B : Int)
    (hH : H >= 0) (_hD : D >= 0) (hp : p >= 0) (hA : A >= 0)
    (charge : 2*p = 2*D + 4*F - 4*H + A)
    (port : B <= 3*H + D - 2*F - A) : B <= 2*(H+D) := by
  omega

theorem compress (H D p A F B t n' P : Int)
    (hH : H >= 0) (_hD : D >= 0) (hp : p >= 0) (hA : A >= 0)
    (charge : 2*p = 2*D + 4*F - 4*H + A)
    (port : B <= 3*H + D - 2*F - A)
    (pack : 3*t <= B+8) (size : n' = 2*(H+D)-p+6*t)
    (core : H+D <= 32*(P+1)+14) : n' <= 192*P+292 := by
  omega

theorem onset (P : Int) (hp : P >= 0) :
    96*P+238 < 192*P+292 ∧ 64*P+277 < 192*P+292 := by
  omega

theorem residueCutoffs :
    ([0,15,10,13,4,15,14,17,8,7,10,9] : List Nat).map (fun p => 192*p+292) =
    [292,3172,2212,2788,1060,3172,2980,3556,1828,1636,2212,2020] := by decide

#print axioms purePositive
#print axioms noPurePositive
#print axioms pureZero
#print axioms noPureZero
#print axioms portBound
#print axioms compress
#print axioms onset
#print axioms residueCutoffs
