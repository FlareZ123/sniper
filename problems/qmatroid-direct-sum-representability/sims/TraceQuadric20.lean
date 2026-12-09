import Std

/- The cancellation at the two evaluation-kernel vectors.  This is the
   integral polynomial identity used in the biform argument; the field and
   algebraic-geometric bridges are in the manuscript. -/
theorem evaluationCancellation (u0 u1 v0 v1 a0 a1 b0 b1 : Int) :
    u1*v1*(u0*b0-a0*v0) - u1*v0*(u0*b1-a0*v1)
    - u0*v1*(u1*b0-a1*v0) + u0*v0*(u1*b1-a1*v1) = 0 := by
  grind

-- Cardinality formulas for the two possible pointless biform types.
def i2 (q : Nat) := q*(q-1)/2
def disjointSublines (q : Nat) := q*(q-1)*(q-2)/2
def normBiforms (q : Nat) := disjointSublines q * q*(q*q-1)/2
def pointless22 (q : Nat) := i2 q * i2 q + normBiforms q

theorem pointlessSmall : (List.range 4).map (fun n => pointless22 (n+2)) = [1,45,396,1900] := by decide

theorem quinaryTraceCounts : 806*36 = 29016 ∧ 156*31 = 4836 ∧
    2*36-4*5 = 52 ∧ (5^3-5)/3 = 40 ∧ 40*40 = 1600 := by decide

#print axioms evaluationCancellation
#print axioms pointlessSmall
#print axioms quinaryTraceCounts
