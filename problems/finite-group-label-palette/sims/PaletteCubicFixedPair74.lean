import Std.Tactic

namespace PaletteCubicFixedPair74

-- a,b: free originals on the two active shores; c,w: center and
-- its mixed-B neighbor in Z; j: number of its two same-B neighbors.
def D (a b c w j : Nat) : Nat :=
  let p := w+j
  c*(3-p)+(p+b)*(3-a-c)+a*(3-p-b)

def slack (a b c w j : Nat) : Nat :=
  if c=w then max 2 ((D a b c w j+1)/2)
  else max 1 (D a b c w j/2)

def score (a b c w j : Nat) : Int :=
  (slack a b c w j : Int) + 2*(a+b : Nat) - (c : Nat) - 3*(w : Nat) - 2*(j : Nat) + (2*c*w : Nat)

def small : Bool :=
  ([(0,0),(1,0),(0,1)] : List (Nat × Nat)).all fun (a,b) =>
    (List.range 2).all fun c => (List.range 2).all fun w =>
      (List.range 3).all fun j => score a b c w j >= -3

theorem small_pass : small = true := by decide

theorem large_pass (a b c w j : Nat) (hab : 2 <= a+b)
    (hc : c <= 1) (hw : w <= 1) (hj : j <= 2) :
    score a b c w j >= -3 := by
  have hs : 1 <= slack a b c w j := by
    unfold slack
    split <;> omega
  unfold score
  have hcw : 0 <= 2*c*w := Nat.zero_le _
  omega

theorem full_pass (f : Nat) (hf : 2 <= f) :
    (2*f : Int) - 8 + 2 >= -2 := by omega

def sign (t : Bool) : Int := if t then 1 else -1
def weight (b : Bool) (s : Int) : Int := ((if b then 4 else 0)+s)%8

-- The fixed negative pair has center incidence t, other incidence -t.
-- Orient the center so its B is opposite the rigid path's residue.
theorem fixed_negative_route (b t : Bool) :
    weight b (2*sign t) != weight (!b) (2*sign t) ∧
    weight (!b) (2*sign t) != weight (!b) (-2*sign t) := by
  cases b <;> cases t <;> decide

-- The surviving positive pair has common actual incidence e.
theorem positive_route (b beta t bit : Bool) :
    weight b (2*sign t) != weight beta (2*sign bit) ∨
    weight (!b) (2*sign t) != weight beta (2*sign bit) := by
  cases b <;> cases beta <;> cases t <;> cases bit <;> decide

-- Same-B neighbor target -2*sigma*t, arbitrary virtual residue and bit.
theorem same_B_route (b beta neg t bit : Bool) :
    let sigma : Int := if neg then -1 else 1
    weight b (2*sign t) != weight beta (2*sign bit) ∨
    weight b (-2*sigma*sign t) != weight beta (2*sigma*sign bit) := by
  cases b <;> cases beta <;> cases neg <;> cases t <;> cases bit <;> decide

-- Positive internal credit lost by a nonadverse center costs at least two;
-- lost by a nonadverse other pin costs six. The net credit remains valid.
theorem credit_loss (c w : Bool) :
    (if c then 2 else 0 : Int) + (if w then 6 else 0) >=
      (if c || w then 2 else 0) := by
  cases c <;> cases w <;> decide

#print axioms small_pass
#print axioms large_pass
#print axioms full_pass
#print axioms fixed_negative_route
#print axioms positive_route
#print axioms same_B_route
#print axioms credit_loss
end PaletteCubicFixedPair74
