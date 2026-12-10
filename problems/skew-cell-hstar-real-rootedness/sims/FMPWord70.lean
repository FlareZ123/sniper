import Std

namespace FMPWord70

/-! Literal row-major cell order for the two-row skew diagram
  (s+c,b)/(c). Indices within each row are one-based. -/

def BottomReady (s c a j : Nat) : Prop :=
  ∀ i : Nat, 1 ≤ i → i ≤ s → i + c ≤ j → i ≤ a

theorem bottom_ready_iff (s c a j : Nat) (hj : j ≤ s+c) :
    BottomReady s c a j ↔ j ≤ a+c := by
  constructor
  · intro h
    by_cases hn : j ≤ a+c
    · exact hn
    · have hi : 1 ≤ a+1 := by omega
      have hs : a+1 ≤ s := by omega
      have hc : a+1+c ≤ j := by omega
      have h' := h (a+1) hi hs hc
      omega
  · intro h i _ _ hij
    omega

-- All natural row-major labels in the top row precede the bottom row.
theorem row_label_order (s i j : Nat) (hi : i ≤ s) (hj : 1 ≤ j) :
    i < s+j := by omega

-- Each A-after-B contributes one descent. Pack all coefficients in base B.
-- A pair records polynomials of paths ending in A (incl. empty), B.
def Step := Nat × Nat

def appendA (B : Nat) (p : Step) : Nat := p.1 + B*p.2

def appendB (p : Step) : Nat := p.1+p.2

def makeCell (B c a b : Nat) (left up : Step) : Step :=
  if a=0 && b=0 then (1,0)
  else if b > a+c then (0,0)
  else (if a=0 then 0 else appendA B up, if b=0 then 0 else appendB left)

-- Row-by-row exact prefix-path recurrence. The previous row is a-1;
-- within the current row the previous element is b-1.
def makeRow (B c a bMax : Nat) (prev : Array Step) : Array Step :=
  (List.range (bMax+1)).foldl (fun row b =>
    row.push (makeCell B c a b (row.getD (b-1) (0,0)) (prev.getD b (0,0)))) #[]

def packed (B s b c : Nat) : Nat :=
  let row := (List.range (s+1)).foldl (fun prev a => makeRow B c a b prev) #[]
  let p := row.getD b (0,0)
  p.1+p.2

def base : Nat := 2^90

def wordH : List Int := (List.range 90).map (fun k => ((packed base 45 44 6 / base^k) % base : Nat))

-- Independent factorial binomial computation, used only for a comparison.
def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def choose (n k : Nat) : Int :=
  if k≤n then (fac n / (fac k * fac (n-k)) : Nat) else 0

def formula : List Int := (List.range 90).map fun k =>
  choose 45 k * choose 44 k - (if k=0 then 0 else choose 50 (k-1)*choose 39 (k+1))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem word_coefficients : wordH = formula := by decide

-- Avoid any dependency on the formula in the finite jet/sign certificate.
structure Jet where
  v : Int
  u : Int
  w : Int
  deriving DecidableEq, Repr

def reversedJet (a : List Int) : Jet :=
  ⟨ (List.range 45).foldl (fun v (k : Nat) => v + a.getD k 0 * (-1)^(44-k) * 36^k) 0,
    (List.range 44).foldl (fun u (k : Nat) => u + (44-(k:Int))*a.getD k 0*(-1)^(43-k)*36^k) 0,
    (List.range 43).foldl (fun w (k : Nat) => w + (44-(k:Int))*(43-(k:Int))*a.getD k 0*(-1)^(42-k)*36^k) 0 ⟩

def defect (j : Jet) : Int := j.u*j.u-j.v*j.w

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem word_negative_defect : defect (reversedJet wordH) < 0 := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem word_degree : wordH.getD 44 0 = 45 ∧ wordH.getD 0 0 = 1 ∧
    (wordH.drop 45).all (· == 0) = true := by decide

#print axioms bottom_ready_iff
#print axioms row_label_order
#print axioms word_coefficients
#print axioms word_negative_defect
#print axioms word_degree

end FMPWord70
