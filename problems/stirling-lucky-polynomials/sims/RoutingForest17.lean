import Std
namespace RoutingForest17
def sumN (xs : List Nat) : Nat := xs.foldr (· + ·) 0
theorem sumMul (xs : List Nat) (k : Nat) :
    sumN (xs.map (· * k)) = sumN xs * k := by
  induction xs with
  | nil => simp [sumN]
  | cons x xs ih => simp [sumN] at ih ⊢; rw [ih, Nat.add_mul]
theorem mergeTotal (L R : List Nat) (l r : Nat) :
    sumN (L.map (· * r)) + sumN (R.map (· * l)) =
      sumN L * r + sumN R * l := by rw [sumMul, sumMul]
theorem positiveMerge (x y : Nat) : x*y > 0 ↔ x>0 ∧ y>0 := by
  constructor
  · intro h
    constructor
    · cases x with
      | zero => simp at h
      | succ k => omega
    · cases y with
      | zero => simp at h
      | succ k => omega
  · intro h; exact Nat.mul_pos h.1 h.2
theorem endpointObstruction (u v d bP bQ : Nat)
    (huv : v<u) (hp : bP=u+d) (hq : bQ=v+d) (hle : bP<=bQ) : False := by omega
theorem repairBinary (delta hit : Nat) (hd : delta<=1) (_hh : hit<=1)
    (h : delta+hit=1) (hno : delta=0 → hit=0) : delta=1 ∧ hit=0 := by omega
theorem doubleDeficit (qP qQ hP hQ : Nat) (h : qP+2=qQ)
    (hp : hP<=qP) (hq : hQ<=1) : qP-hP < qQ-hQ := by omega
theorem closeNotZero (q q' Q : Nat) (hp : q+1=Q) (hq : q'+1=Q)
    (hpos : q>0) : q'>0 := by omega
theorem eraseThree (B : Nat) : B - min B 3 = B-3 := by omega
#print axioms sumMul
#print axioms mergeTotal
#print axioms positiveMerge
#print axioms endpointObstruction
#print axioms repairBinary
#print axioms doubleDeficit
#print axioms closeNotZero
#print axioms eraseThree
end RoutingForest17
