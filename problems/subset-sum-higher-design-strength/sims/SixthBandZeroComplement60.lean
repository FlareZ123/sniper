import Std.Tactic

def smallVec (p r t y : Nat) : Nat :=
  ((List.range 6).filter fun z => ((t + p * (z+1) * y - (z+1)*y) % p) <= r).length

def centered (p r : Nat) : Nat := if r % 2 == 0 then r/2 else (r+p)/2

def constantVec (p r : Nat) : Bool :=
  (List.range (p-1)).all fun y => smallVec p r (centered p r) (y+1) == smallVec p r (centered p r) 1

theorem no59 : (List.range 56).all (fun r => !constantVec 59 (r+1)) = true := by decide

def unitMass (p r q : Nat) : Nat :=
  ((List.range ((6*p+r)/q)).filter fun v => ((v+1)*q)%p != 0).foldl (fun s v => s+(6*p+r+1-(v+1)*q)) 0

theorem two13 : ((List.range 10).flatMap fun r => ([7,11].filter fun q => (unitMass 13 (r+1) q)%13 == 0).map fun q => (r+1,q)) = [(2,7),(4,11)] := by decide

def raw (p r t q z : Nat) : Nat :=
  (List.range ((6*p+r)/q)).foldl (fun s v =>
    let i := (v+1)*q
    let j := (t+p*i*z-i*z)%p
    if i%p != 0 && j <= 6*p+r-i then s + 1 + (6*p+r-i-j)/p else s) 0

theorem firstWitness : raw 13 2 1 7 0 = 37 ∧ raw 13 2 1 7 2 = 32 := by decide
theorem secondWitness : raw 13 4 2 11 0 = 23 ∧ raw 13 4 2 11 2 = 22 := by decide
theorem harmonicFirst : (60/1+60/2+60/3+60/4+60/5+60/6 : Nat) = 147 := by decide
theorem harmonicSecond : (3600/1+3600/4+3600/9+3600/16+3600/25+3600/36 : Nat) = 7*13*59 := by decide

#print axioms no59
#print axioms two13
#print axioms firstWitness
#print axioms secondWitness
#print axioms harmonicFirst
#print axioms harmonicSecond
