import Lean
set_option maxHeartbeats 1500000

-- A64 product partition: large/small global mass sphere deletion,
-- then cap remaining same-center partner count by eta Ai Aj.
theorem cospherical_energy_exponents :
  let e : Rat := 27/11
  let r : Rat := 5/11+1/1000
  let h : Rat := 3/11+1/1000
  let lam : Rat := 1/200
  let delta : Rat := 1/25
  let l := 2-6*h-lam
  delta-3*lam > 0 /\
  1-3*h+lam < l /\
  33/14+delta+3*lam < e-1/10000 /\
  6/5+delta+3*lam < e-1/10000 /\
  e-(39/44)*(delta-3*lam) < e-1/10000 /\
  (3+5*h+(6/13)*r+(12/13)*l)/2 < e-1/10000 /\
  (3+5*h+(2/3)*(r+l))/2 < e-1/10000 /\
  (3+5*h+r)/2 < e-1/10000 := by grind

-- Any two equal-radius spheres through a triple of noncollinear
-- points have centers on the common perpendicular line; after choosing
-- a base point, the remaining equation is a genuine quadratic.
theorem sphere_center_root (x y b c : Rat)
    (hx : x*x+b*x+c=0) (hy : y*y+b*y+c=0) (hxy : x != y) :
    x+y+b=0 := by
  have h : (x-y)*(x+y+b)=0 := by grind
  rcases Rat.mul_eq_zero.mp h with h | h <;> grind

#print axioms cospherical_energy_exponents
#print axioms sphere_center_root
