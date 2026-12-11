import Std

namespace GohMixedTerminal37

-- Terminal partition and the mixed-correlation cap force all C points to
-- belong to Y.  Additive formulations avoid hidden natural subtraction.
theorem fullTerminal
    (b c t g h l w p r f y cap : Nat)
    (hg : c = t + g) (hb : b = p + l + w)
    (hl : l <= h + 1) (hw : w <= h)
    (hy : c = r + f + y) (ht : t <= y)
    (hrev : 0 < f -> p <= g)
    (hcc : 0 < r -> p <= cap)
    (gapg : 2*h + 1 + g < b)
    (gapcap : 2*h + 1 + cap < b) :
    r = 0 /\ f = 0 /\ y = c := by
  have hp : b <= p + 2*h + 1 := by omega
  have hf : f = 0 := by
    by_cases hn : f = 0
    · exact hn
    · have hh := hrev (by omega)
      omega
  have hr : r = 0 := by
    by_cases hn : r = 0
    · exact hn
    · have hh := hcc (by omega)
      omega
  omega

theorem fullTerminalW
    (s b c t g h w : Nat)
    (hs : s = b+c+t+h) (hc : c=t+g)
    (hw : w+g<=h) : w+b+2*c<=s := by omega

-- The elementary near-period radius after Y=C, even if the shift does
-- not yet avoid mixed differences.
theorem fullTerminalRadius (c w h overlap rC : Nat)
    (h1 : c+w <= overlap+h) (h2 : overlap <= rC+w) :
    c <= rC+h := by omega

-- In the high-correlation subcase, the W intersection vanishes.
theorem fullTerminalRadiusStrong (c w h overlap rC : Nat)
    (h1 : c+w <= overlap+h) (h2 : overlap <= rC) :
    c+w <= rC+h := by omega

-- Exact algebra behind the mixed-direction Dyson cap.
theorem capacityRearrange (k J p K e j : Int)
    (hpk : k <= p) (hj : j <= J)
    (hcap : k * (p+j-k) <= k*K + p*j + e) :
    (k-J)*(p-k) <= k*K+e := by
  have hn : 0 <= p-k := by omega
  have hh := Int.mul_le_mul_of_nonneg_right hj hn
  simp only [Int.mul_sub, Int.mul_add, Int.sub_mul] at hcap hh ⊢
  rw [Int.mul_comm k j] at hcap
  rw [Int.mul_comm p j] at hcap
  omega

-- The GW cap has the identical rearrangement, with the loss L instead
-- of k and no quadratic error.
theorem capacityGW (k J p K L j : Int)
    (hpk : k <= p) (hj : j <= J)
    (hcap : k * (p+j-L) <= k*K + p*j) :
    (k-J)*(p-k) <= k*(L+K-k) := by
  have hn : 0 <= p-k := by omega
  have hh := Int.mul_le_mul_of_nonneg_right hj hn
  simp only [Int.mul_sub, Int.mul_add, Int.sub_mul] at hcap hh ⊢
  rw [Int.mul_comm k j] at hcap
  rw [Int.mul_comm p j] at hcap
  omega

-- Nonnegative integer cross-product form of the pointwise weighted
-- packing test: the two nonzero contributions are bounded separately.
theorem weightedPiece (r m g cap d w l : Nat)
    (hr : r <= g) (hm : m <= cap)
    (hbudget : g*d+cap*w <= l*d) :
    r*d+m*w <= l*d := by
  have h1 := Nat.mul_le_mul_right d hr
  have h2 := Nat.mul_le_mul_right w hm
  omega

-- The heavy-fiber count inequality, with no division or rounding.
theorem heavyFiber (b r v j cap : Int)
    (h : b <= v*j+(r-v)*cap) : b-r*cap <= v*(j-cap) := by
  simp only [Int.sub_mul, Int.mul_sub] at h ⊢
  omega

-- The only admissible composite-odd-part orders below 500.  This is a
-- literal finite classification, separate from the additive proof.
def admissible (q : Nat) : Bool :=
  0 < q && q % 4 != 0 && Nat.gcd q 15015 == 1

def oddPart (q : Nat) : Nat := if q % 2 == 0 then q / 2 else q

def hasCompositeOddPart (q : Nat) : Bool :=
  let n := oddPart q
  (List.range n).any (fun d => 1 < d && n % d == 0)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem finiteOrders :
    (List.range 500).filter (fun q => admissible q && hasCompositeOddPart q) =
      [289,323,361,391,437,493] := by decide

end GohMixedTerminal37

#print axioms GohMixedTerminal37.fullTerminal
#print axioms GohMixedTerminal37.fullTerminalW
#print axioms GohMixedTerminal37.fullTerminalRadius
#print axioms GohMixedTerminal37.fullTerminalRadiusStrong
#print axioms GohMixedTerminal37.capacityRearrange
#print axioms GohMixedTerminal37.capacityGW
#print axioms GohMixedTerminal37.weightedPiece
#print axioms GohMixedTerminal37.heavyFiber
#print axioms GohMixedTerminal37.finiteOrders
