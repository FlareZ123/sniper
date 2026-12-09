import Std

namespace UnitSlackThree12

abbrev Row := Nat × Nat × Bool

def bit (m i : Nat) : Nat := (m / 2^i) % 2

def rowWeight (weights : List Nat) (m : Nat) : Nat :=
  ((List.range weights.length).map fun i => bit m i * weights[i]!).sum

def colSize (rows : List Row) (i : Nat) : Nat :=
  (rows.map fun r => bit r.1 i * r.2.1).sum

def certificate (k b f : Nat) (weights : List Nat) (rows : List Row) : Prop :=
  (∀ w ∈ weights, 0 < w) ∧
  (∀ r ∈ rows, rowWeight weights r.1 = f + if r.2.2 then 1 else 0) ∧
  (rows.map fun r => r.2.1).sum = b ∧
  (rows.map fun r => if r.2.2 then r.2.1 else 0).sum = 1 ∧
  (∀ i ∈ List.range weights.length, colSize rows i = k)

-- If row multiplicities are zero, omit those rows. This does not affect the certificate.
-- k=3, r=1, f=3a-1.
theorem k3r1 (a : Nat) (ha : 2 ≤ a) :
  certificate 3 4 (3*a-1) [a,a,a,a-1]
    [(14,1,false),(13,1,false),(11,1,false),(7,1,true)] := by
  simp [certificate, rowWeight, colSize, bit, List.range, List.range.loop] <;> omega

-- k=3, r=2, f=3u+1.
theorem k3r2 (u : Nat) (hu : 1 ≤ u) :
  certificate 3 5 (3*u+1) [2*u+1,u,u,u+1]
    [(14,2,false),(5,1,false),(3,1,false),(9,1,true)] := by
  simp [certificate, rowWeight, colSize, bit, List.range, List.range.loop] <;> omega

-- f=3, a=1; k=3r+1.
theorem f3a1 (r : Nat) (hr : 1 ≤ r) :
  certificate (3*r+1) (4*r+1) 3 [1,1,1,1]
    [(14,r,false),(13,r,false),(11,r,false),(7,r,false),(15,1,true)] := by
  simp [certificate, rowWeight, colSize, bit, List.range, List.range.loop] <;> omega

-- f=3, a=2; r=2t+1, k=3t+2.
theorem f3a2 (t : Nat) (ht : 1 ≤ t) :
  certificate (3*t+2) (5*t+3) 3 [2,1,1,1]
    [(14,2*t+1,false),(9,t,false),(5,t,false),(3,t+1,false),(13,1,true)] := by
  simp [certificate, rowWeight, colSize, bit, List.range, List.range.loop] <;> omega

-- f=4, k=4r+1; two-block residual.
theorem f4 (r : Nat) (hr : 1 ≤ r) :
  certificate (4*r+1) (9*r+2) 4 [2,1,1,2,3]
    [(7,r+1,false),(9,3*r,false),(14,r,false),(18,2*r,false),(20,2*r,false),(24,1,true)] := by
  simp [certificate, rowWeight, colSize, bit, List.range, List.range.loop] <;> omega

-- k=4, r=1, f=4a-1; two-block residual.
theorem k4r1 (a : Nat) (ha : 2 ≤ a) :
  certificate 4 9 (4*a-1) [2*a-1,a,a,2*a,3*a-1]
    [(7,1,false),(9,3,false),(18,2,false),(20,2,false),(14,1,true)] := by
  simp [certificate, rowWeight, colSize, bit, List.range, List.range.loop] <;> omega

#print axioms k3r1
#print axioms k3r2
#print axioms f3a1
#print axioms f3a2
#print axioms f4
#print axioms k4r1

end UnitSlackThree12
