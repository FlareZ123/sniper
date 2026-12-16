import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

def W (L : Nat) : Nat := (L*(L+1)+3)/4+1
def bounds : List (Nat × Nat) := [(4,1889),(5,1820),(6,1743),(7,1676),(8,1627)]

theorem rootBrackets : (bounds.all fun p =>
  let L := p.1; let A := p.2; let B := 1000
  decide ((A-B)*A^(L-1) < W L*B^L ∧ W L*B^L < (A+1-B)*(A+1)^(L-1))) = true := by decide
#print axioms rootBrackets

theorem secondLagCost : (bounds.all fun p =>
  decide (p.2^(p.1-2) > (W p.1-3)*1000^(p.1-2))) = true := by decide
#print axioms secondLagCost

theorem smallEndpoint : ((bounds.drop 1).all fun p =>
  decide (4*W p.1*1000 < p.1*(p.1-1)*p.2)) = true := by decide
#print axioms smallEndpoint

theorem upperSeed : 24*5^9 < 3*8^8 := by decide
#print axioms upperSeed

theorem upperRatio (L : Int) (hL : L ≥ 9) :
  5*((L+1)*(L+2)+6) ≤ 8*(L*(L+1)+4) := by
  have h := Int.mul_nonneg (a := L) (b := 3*L-7) (by omega) (by omega)
  have h' := Int.mul_le_mul_of_nonneg_left (show 8 ≤ 3*L-7 by omega) (show 0 ≤ L by omega)
  grind
#print axioms upperRatio

theorem lowerRatio (L : Int) (hL : L ≥ 9) :
  L*(L+1)+6 < L*(L-1)+3*L := by grind
#print axioms lowerRatio

theorem earlyConstants :
  83*183 < 2*100^2 ∧
  83*183^2 < 3*100^3 ∧
  3*8 < 5^2 ∧
  677*1677^2 < 2*1000^3 ∧
  1744*(744*1744^2-1000^3) < 3*1000^4 ∧
  1821^2*(821*1821^2-1000^3) < 1000^5+3*1821*1000^4 := by decide
#print axioms earlyConstants

theorem thirdLagTwo :
  2*1820^2+1820*1000+1000^2 > 9*1000^2 ∧
  2*1820^2+3*1000^2 > 9*1000^2 ∧
  2*1743^3+1743^2*1000+1000^3 > 12*1000^3 ∧
  2*1743^3+1743*1000^2+1000^3 > 12*1000^3 := by decide
#print axioms thirdLagTwo

theorem fourthLengthConstants :
  3*1889+1000 > 6*1000 ∧
  2*1889+3*1000 > 6*1000 ∧
  1889+5*1000 > 6*1000 := by decide
#print axioms fourthLengthConstants

def hterms (c : List Nat) : Nat → List Nat
  | 0 => [1]
  | n+1 =>
    let hs := hterms c n
    let next := (if n+1 < c.length then 1 else 0) + (List.zipWith Nat.mul c hs.reverse).sum
    hs ++ [next]
def gapsAux : List Nat → Nat → List Int
  | [], _ => []
  | x :: xs, s => ((1 : Int) + s - x) :: gapsAux xs (s+x)
def gaps (c : List Nat) (n : Nat) : List Int := gapsAux (hterms c n) 0

theorem lengthFourExceptions : gaps [1,0,0,5] 6 = [0,0,1,3,2,1,5] ∧
    gaps [1,0,1,4] 6 = [0,0,1,2,1,1,6] := by decide
#print axioms lengthFourExceptions

theorem thirdLagTwoEarly : gaps [1,0,2,0,1] 5 = [0,0,1,1,2,6] ∧
    gaps [1,0,2,0,2] 5 = [0,0,1,1,2,5] ∧
    gaps [1,0,2,0,0,1] 5 = [0,0,1,1,2,6] := by decide
#print axioms thirdLagTwoEarly

theorem lossBound (xs : List (Nat × Int))
    (h : ∀ p ∈ xs, -2 ≤ p.2) :
    -2 * ((xs.map Prod.fst).sum : Int) ≤ (xs.map fun p => (p.1 : Int)*p.2).sum := by
  induction xs with
  | nil => simp
  | cons p xs ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    have hm := Int.mul_le_mul_of_nonneg_left hp (show 0 ≤ (p.1 : Int) by omega)
    simp only [List.map_cons, List.sum_cons]
    grind
#print axioms lossBound

theorem cumulativeStep (q b : Int) (hq : q ≥ 0) (hb : b ≥ 1) : q+b-1 ≥ 0 := by omega
#print axioms cumulativeStep

theorem cumulativeHeal (q b c : Int) (hq : q ≥ 0) (hb : b ≥ 2) (hc : c ≥ 0) : q+b-1+c-1 ≥ 0 := by omega
#print axioms cumulativeHeal

theorem lateGapPositive (base cost N L : Int) (hbase : base ≥ 2*N+L)
    (hcost : cost ≤ 2*N) (hL : L ≥ 1) : base-cost ≥ 1 := by omega
#print axioms lateGapPositive
