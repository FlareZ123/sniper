import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Agent71

def prodNumDen (L N k : Nat) : Nat × Nat :=
  (List.range k).foldl (fun (p : Nat × Nat) j =>
    (p.1 * (L+j+1), p.2 * (N+1-L-j))) (1,1)

def tailOK (L N : Nat) : Bool :=
  let k := (N+1)/2-L
  let p := prodNumDen L N k
  decide (11 * (N-2*L+1) * p.1 < p.2)

def smallOK (L : Nat) : Bool :=
  let N := 6*L+10
  let p := prodNumDen L N 2
  tailOK L N && decide (11*p.1 < p.2)

def largeBaseOK (L : Nat) : Bool :=
  let N := 3*L+4
  let k := (N+1)/2-L
  let p := prodNumDen L N k
  decide (6*(L+1)*(L+5)*p.1 < p.2)

theorem base50 : largeBaseOK 50 = true := by decide
theorem base51 : largeBaseOK 51 = true := by decide
theorem allSmall : ((List.range 48).all fun j => smallOK (j+2)) = true := by decide

theorem geometric : 11 * 77^4 * 8^2 < 10 * 100^4 * 5^2 := by decide

theorem b3lt (L : Nat) : 4*(L+1)*(L+3) < (2*L+5)*(2*L+3) := by grind

theorem b4lt (L : Nat) (h : 50 ≤ L) : 15*(L+3)*(L+4) < 4*(2*L+5)*(2*L+3) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  grind

-- Cross-multiplied exceptional gap bound at N=3L+9.
theorem exceptional (L : Nat) (h : 2 ≤ L) :
  (L+1) * ((L+1)*(L+2)*(2*L+8) + 6*(L+1)*(L+2)*(L+3))
  + (2*L+10)*(2*L+9)*(2*L+8)
  < (L+1)*(2*L+10)*(2*L+9)*(2*L+8) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  grind

#print axioms base50
#print axioms base51
#print axioms allSmall
#print axioms geometric
#print axioms b3lt
#print axioms b4lt
#print axioms exceptional
end Agent71
