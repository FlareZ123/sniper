import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def primeCandidate (p : Nat) : Bool :=
  p >= 3 && p % 2 == 1 && (List.range 32).all (fun d => d < 3 || d >= p || p % d != 0)

def smallNonWieferich : Bool :=
  (List.range 1000).all (fun p => !primeCandidate p || 2^(p-1) % (p*p) != 1)

theorem no_small_wieferich : smallNonWieferich = true := by decide +kernel
#print axioms no_small_wieferich
