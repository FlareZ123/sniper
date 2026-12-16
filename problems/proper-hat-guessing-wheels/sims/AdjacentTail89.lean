import Std
namespace AdjacentTail89
theorem twoStepDistinct (r L F : Nat) (h : 6*(r-1) ≤ L+F+r) (hf : F≤r) (hr : 2≤r) : 4*r≤L+6 := by omega
theorem twoStepEqual (r L F : Nat) (h : 7*(r-1) ≤ L+F+r) (hf : F≤r) (hr : 2≤r) : 5*r≤L+7 := by omega
theorem tripleEqualityEndpoint (L F : Nat) (h : 11≤L+F) (hf : F≤3) (hp : L≤6) : False := by omega
theorem fourHubCommonEndpoint (L F : Nat) (h : 14≤L+F) (hf : F≤4) (hp : L≤8) : False := by omega
theorem externalSingletonShortage (s n : Nat) (h : n=2+s) (hinj : n≤s) : False := by omega
theorem lowFirst (p q r : Nat) (hp : p≤1) (hq : q≤r) (h : 6≤p+q+r) : 3≤r := by omega
theorem orderedTail (t first3 rest : Nat) (ht : 3≤t) (hf : 6≤first3) (hr : 3*(t-3)≤rest) : 3*t≤first3+rest+3 := by omega
theorem allAtLeastTwo (t nTwo other : Nat) (h : t=nTwo+other) (hn : nTwo≤3) : 3*t≤2*nTwo+3*other+3 := by omega
theorem globalBudget (tSum positive budget : Nat) (ht : 168≤tSum) (hp : 1≤positive) (hl : 3*tSum+positive≤budget+4*56) (hu : budget≤280) : False := by omega
theorem positiveLarge (tSum : Nat) (ht : 168≤tSum) (hsmall : tSum≤2*56) : False := by omega
end AdjacentTail89
