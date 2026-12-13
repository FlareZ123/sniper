import Std
namespace OdakeFour19

def ej (n a : Rat) := 4*n*(n+a)
def ew (n b : Rat) := n*(n+b-1)
def el (n : Rat) := 4*n

theorem laguerrePair (n k : Rat) :
  el (n+k)-el n + (el (n-k)-el n) = 0 ∧
  (el (n+k)-el n)*(el (n-k)-el n) = -16*k^2 := by
  unfold el; grind

theorem jacobiPair (n k a : Rat) :
  ej (n+k) a-ej n a+(ej (n-k) a-ej n a)=8*k^2 ∧
  (ej (n+k) a-ej n a)*(ej (n-k) a-ej n a)=16*k^2*(k^2-ej n a-a^2) := by
  unfold ej; grind

theorem wilsonPair (n k b : Rat) :
  ew (n+k) b-ew n b+(ew (n-k) b-ew n b)=2*k^2 ∧
  (ew (n+k) b-ew n b)*(ew (n-k) b-ew n b)=k^2*(k^2-4*ew n b-(b-1)^2) := by
  unfold ew; grind

def up (u v r s : Rat) := (s-1)*u+(r-1)*v
def down (u v r s : Rat) := (r-1)*u+(s-1)*v

theorem askeyWilsonPair (u v r s : Rat) (h : r*s=1) :
  up u v r s+down u v r s=(r+s-2)*(u+v) ∧
  up u v r s*down u v r s=(r+s-2)*((r+s+2)*(u*v)-(u+v)^2) := by
  unfold up down; grind

theorem jacobiCollision :
  ej (-1) 3-ej 0 3 = ej (-2) 3-ej 0 3 ∧
  ej (-1) 3-ej 0 3 = -8 := by
  unfold ej; grind

theorem jacobiSeparation (n : Rat) (hn : n ≥ 2) :
  ej (n+2) 3-ej n 3 > ej (n+1) 3-ej n 3 ∧
  ej (n+1) 3-ej n 3 > 0 ∧
  0 > ej (n-1) 3-ej n 3 ∧
  ej (n-1) 3-ej n 3 > ej (n-2) 3-ej n 3 := by
  unfold ej; grind

theorem oddOrderImpossible (m : Nat) (v : Int) (h : (m:Int)=2*v) : m%2=0 := by omega

theorem jacobiDifference (k s : Rat) :
  (4*(k+1)^2-4*(k+1)*s)-(4*k^2-4*k*s)=4*(2*k+1-s) := by grind

theorem awDifference (u v r s q qi : Rat) (h : q*qi=1) :
  down u v (q*r) (qi*s)-down u v r s=(1-q)*(qi*s*v-r*u) := by
  unfold down; grind

#print axioms laguerrePair
#print axioms jacobiPair
#print axioms wilsonPair
#print axioms askeyWilsonPair
#print axioms jacobiCollision
#print axioms jacobiSeparation
#print axioms oddOrderImpossible
#print axioms jacobiDifference
#print axioms awDifference
end OdakeFour19
