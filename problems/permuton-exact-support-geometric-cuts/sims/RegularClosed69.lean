import Std

namespace RegularClosed69

-- A saturated cover forces its double-covered part to have zero mass.
theorem saturatedDoubleStrip (onlyK onlyL both neither total : Nat)
    (hTotal : total = onlyK+onlyL+both+neither)
    (hCover : neither = 0)
    (hSaturated : onlyK+both + (onlyL+both) = total) : both = 0 := by omega

-- Any two distinct balanced components have mass bounded below under cap.
-- Integer-scaled form: m*S <= H*m*m forces S <= H*m when m>0.
theorem capSeparation (m scale H : Nat) (hm : 0 < m)
    (h : m*scale <= H*m*m) : scale <= H*m := by
  have h' : m*scale <= m*(H*m) := by simpa [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc] using h
  exact Nat.le_of_mul_le_mul_left h' hm

-- Small dyadic approximation errors leave separated indicators separated.
theorem projectedSeparation (dist err1 err2 proj gap : Nat)
    (hGap : 8*gap <= dist) (hErr1 : err1 <= gap) (hErr2 : err2 <= gap)
    (hTriangle : dist <= err1+proj+err2) : 6*gap <= proj := by omega

-- A finite band missing less than the section lower bound must hit.
theorem bandHit (sect missed hit bound : Nat)
    (hSection : bound <= sect) (hMiss : missed < bound)
    (hSplit : sect <= missed+hit) : 0 < hit := by omega

-- Both macro reservoirs leave a uniform lower bound on both block masses.
theorem twoReservoirs (a k quarter : Nat) (hA : quarter <= a)
    (hK : quarter <= k) : quarter <= min a k := Nat.le_min.mpr ⟨hA,hK⟩

#print axioms saturatedDoubleStrip
#print axioms capSeparation
#print axioms projectedSeparation
#print axioms bandHit
#print axioms twoReservoirs

end RegularClosed69
