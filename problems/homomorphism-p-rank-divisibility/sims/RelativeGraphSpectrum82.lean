import Lean

theorem rankOneCorrection (b c a s m : Int) :
    b * s * c + b * a * (m-c) = b * (s*c + a*(m-c)) := by grind

theorem cyclicResidual (d e x h : Int) (hd : d * e = 0)
    (hx : x - 1 = d * h) : (x - 1) * e = 0 := by
  calc
    (x - 1) * e = (d * h) * e := by rw [hx]
    _ = (d * e) * h := by grind
    _ = 0 := by rw [hd]; simp

theorem exclusiveRecombine (xk x s m : Int) :
    (xk-1-(x-1)*s)*m+(x-1)*s*m=(xk-1)*m := by grind

#print axioms rankOneCorrection
#print axioms cyclicResidual
#print axioms exclusiveRecombine
