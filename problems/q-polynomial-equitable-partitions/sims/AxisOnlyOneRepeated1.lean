import Std

/-! Scalar arithmetic used by the one-repeated-primary axis-only theorem.
    No Fourier, filtration, graph, or novelty claim is formalized here. -/
namespace AxisOnlyOneRepeated1

theorem fullTrace (x y z : Int) (h : x+y=2*z) :
    x-y = -2*(y-z) := by omega

theorem fullSquare (P x y z : Int) (h : x+y=2*z)
    (hd : P ∣ x*y-z*z) : P ∣ (y-z)*(y-z) := by
  have he : x*y-z*z = -((y-z)*(y-z)) := by grind
  rw [he] at hd
  exact Int.dvd_neg.mp hd

theorem lineSquare (P x y z w v : Int)
    (h1 : x+y=z+w) (h2 : y+z=w+v)
    (d1 : P ∣ x*y-z*w) (d2 : P ∣ y*z-w*v) :
    P ∣ (z-x)*(z-x) := by
  have hw : w=y-(z-x) := by omega
  have hv : v=z+(z-x) := by omega
  have he : (y*z-w*v)-(x*y-z*w)=(z-x)*(z-x) := by grind
  have hd := Int.dvd_sub d2 d1
  rwa [he] at hd

private theorem sqNonneg (x : Int) : 0 <= x*x := by
  rcases Int.le_total 0 x with h | h
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos h h

theorem fullPairEnergy (x y : Int) :
    3*(x*x+2*y*y) >= 2*(x-y)*(x-y) := by
  have h := sqNonneg (x+2*y)
  have he : 3*(x*x+2*y*y)-2*(x-y)*(x-y)=(x+2*y)*(x+2*y) := by grind
  omega

theorem linePairEnergy (x y z w : Int) (h : y-w=z-x) :
    15*(x*x+2*y*y+4*z*z+4*w*w) >= 32*(z-x)*(z-x) := by
  have h1 := sqNonneg (x+4*z)
  have h2 := sqNonneg (y+2*w)
  have he : 15*(x*x+2*y*y+4*z*z+4*w*w)-32*(z-x)*(z-x) =
      3*((x+4*z)*(x+4*z))+10*((y+2*w)*(y+2*w)) := by grind
  omega

/-- The conservative totient bound suffices, even at even exponent. -/
theorem fullCoefficient (P t b2 : Nat) (hp : 0<P) (ht : 2*P<=3*t)
    (hb : b2<=P) : 3*b2<8*t := by omega

theorem lineCoefficient (P t b2 : Nat) (hp : 0<P) (ht : 2*P<=3*t)
    (hb : b2<=P) : 15*b2<32*t := by omega

#print axioms fullTrace
#print axioms fullSquare
#print axioms lineSquare
#print axioms fullPairEnergy
#print axioms linePairEnergy
#print axioms fullCoefficient
#print axioms lineCoefficient
end AxisOnlyOneRepeated1
