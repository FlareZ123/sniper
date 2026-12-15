import Std

def polyF (v w : Rat) : Rat := 4*v^2*w+12*v*w^2-4*v*w-v+8*w^3-4*w^2+2*w+1

def polyP (v : Rat) : Rat := 6*v^7-8*v^6+25*v^5-9*v^4+20*v^3+2*v^2-3*v-1

theorem shifted_positive_coefficients (x : Rat) :
  polyP (1+x) = 6*x^7+34*x^6+103*x^5+206*x^4+284*x^3+264*x^2+144*x+32 := by
  unfold polyP
  grind

theorem stability_polynomial (v w : Rat) (h : 2*w+1 != 0) :
  let b := (v-1/2+w)/(1/2+w)
  b*(1/4-v*w-w*w)+b*b*w*w-1/4 = -polyF v w/(2*(2*w+1)^2) := by
  have h2 : (1/2:Rat)+w != 0 := by grind
  dsimp
  unfold polyF
  grind

theorem boundary_polynomial (v : Rat) :
  let D := 4*v*(1+v*v)
  let N := v*v-1
  (4*v*v-4*v+2)*N*D^2+(12*v-4)*N^2*D+8*N^3+(1-v)*D^3
    = -8*(v-1)*polyP v := by
  dsimp
  unfold polyP
  grind

#print axioms shifted_positive_coefficients
#print axioms stability_polynomial
#print axioms boundary_polynomial
