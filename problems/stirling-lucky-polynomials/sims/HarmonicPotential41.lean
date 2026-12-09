import Std

namespace HarmonicPotential41

/-- Cross-multiplied exact telescoping of a weighted product law.
Each pair records the next scaled height and the scaled gap multiplicity. -/
def den (c d : Nat) : List (Nat × Nat) → Nat
  | [] => 1
  | (e,_)::xs => (d+c)*den c e xs

def prod (d : Nat) : List (Nat × Nat) → Nat
  | [] => 1
  | (e,_)::xs => d*prod e xs

def num (c d : Nat) : List (Nat × Nat) → Nat
  | [] => 0
  | (e,w)::xs => d*(w*den c e xs + num c e xs)

def finalHeight (d : Nat) : List (Nat × Nat) → Nat
  | [] => d
  | (e,_)::xs => finalHeight e xs

def valid (c d : Nat) : List (Nat × Nat) → Prop
  | [] => True
  | (e,w)::xs => w+e=d+c ∧ valid c e xs

/-- The suffix sum, plus the endpoint survival term, telescopes to the first height. -/
theorem suffix_telescopes (c d : Nat) (xs : List (Nat × Nat)) (hv : valid c d xs) :
    num c d xs + finalHeight d xs * prod d xs = d * den c d xs := by
  induction xs generalizing d with
  | nil => simp [num, finalHeight, prod, den]
  | cons x xs ih =>
    rcases x with ⟨e,w⟩
    rcases hv with ⟨he,hv⟩
    have ht := ih e hv
    simp only [num, finalHeight, prod, den]
    calc
      _ = d*(w*den c e xs + (num c e xs + finalHeight e xs*prod e xs)) := by
        simp only [Nat.mul_add]
        ac_rfl
      _ = d*(w*den c e xs + e*den c e xs) := by rw [ht]
      _ = d*((w+e)*den c e xs) := by rw [Nat.add_mul]
      _ = _ := by rw [he]

/-- Add the first gap, whose multiplicity does not include an extra zero-gap. -/
theorem full_telescopes (c d w a : Nat) (xs : List (Nat × Nat))
    (hv : valid c d xs) (ha : w+d=a) :
    w*den c d xs + num c d xs + finalHeight d xs*prod d xs = a*den c d xs := by
  have h := suffix_telescopes c d xs hv
  calc
    _ = w*den c d xs + (num c d xs + finalHeight d xs*prod d xs) := by rw [Nat.add_assoc]
    _ = w*den c d xs + d*den c d xs := by rw [h]
    _ = _ := by rw [← Nat.add_mul, ha]

theorem substochastic (c d w a : Nat) (xs : List (Nat × Nat))
    (hv : valid c d xs) (ha : w+d=a) :
    w*den c d xs + num c d xs ≤ a*den c d xs := by
  have h := full_telescopes c d w a xs hv ha
  omega

/-- The scaled heights obey exactly the relation required by the telescoping law. -/
theorem scaled_gap_relation (p q h prev next : Nat) (hstep : h + next = prev + 1) :
    q*(h+1) + (q*next+p) = (q*prev+p)+2*q := by
  rw [Nat.mul_add, Nat.mul_one]
  have he := congrArg (q * ·) hstep
  rw [Nat.mul_add, Nat.mul_add, Nat.mul_one] at he
  omega

theorem scaled_first_gap (p q h d a : Nat) (hbal : h+d=a) :
    q*h + (q*d+p) = q*a+p := by
  rw [← Nat.add_assoc, ← Nat.mul_add, hbal]

/-- Height update in A: when the inserted singleton is in the prefix, its zero and high cancel. -/
theorem a_height (r H : Nat) (h : H ≤ r) :
    r+1-(H+1) = r-H := by omega

theorem a_height_before (r : Nat) : r+1-0 = r+1 := by omega

/-- B adds two to heights between the consumed first high and the pair target,
    and preserves heights after the target, with the time index shifted by one. -/
theorem b_height_between (r H : Nat) (h1 : 0 < H) (h2 : H ≤ r) :
    r+1-(H-1) = r-H+2 := by omega

theorem b_height_after (r H : Nat) (h1 : 0 < H) (h2 : H ≤ r) :
    r+1-(H-1+2) = r-H := by omega

/-- Product of scaled affine terms at indices 1,...,n. -/
def affineProd (q p : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => affineProd q p n * (q*(n+1)+p)

/-- The old empty-prefix denominator times the new exceptional denominator
    equals the shifted-prefix denominator (A and B common factor). -/
theorem prefix_cancel (q p j : Nat) :
    affineProd q p j = (q*j+p)*affineProd q p (j-1) ∨ j=0 := by
  cases j with
  | zero => exact Or.inr rfl
  | succ j =>
    left
    simp only [affineProd, Nat.succ_sub_one]
    rw [Nat.mul_comm]

/-- Start positions of equal reserved lengths become ordinary distinct positions. -/
theorem spacing_forward (D i x y : Nat) (hD : 1 ≤ D)
    (hsp : x+D≤y) (hx : i*(D-1)≤x) :
    x-i*(D-1) < y-(i+1)*(D-1) := by
  rw [Nat.add_mul, Nat.one_mul]
  omega

theorem spacing_reverse (D i x y : Nat) (hD : 1 ≤ D) (hxy : x<y) :
    (x+i*(D-1))+D≤y+(i+1)*(D-1) := by
  rw [Nat.add_mul, Nat.one_mul]
  omega

#print axioms suffix_telescopes
#print axioms full_telescopes
#print axioms substochastic
#print axioms scaled_gap_relation
#print axioms scaled_first_gap
#print axioms a_height
#print axioms a_height_before
#print axioms b_height_between
#print axioms b_height_after
#print axioms prefix_cancel
#print axioms spacing_forward
#print axioms spacing_reverse

end HarmonicPotential41
