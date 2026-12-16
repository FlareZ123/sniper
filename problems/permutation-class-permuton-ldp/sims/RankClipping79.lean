import Std

namespace RankClipping79

/-- The clamped inverse interval map. -/
def clip (L x : Int) : Int := max 0 (min L x)

theorem clip_lipschitz (L x y d : Int) (hd : 0 ≤ d)
    (hxy : x ≤ y+d) (hyx : y ≤ x+d) :
    clip L x ≤ clip L y+d ∧ clip L y ≤ clip L x+d := by
  unfold clip
  omega

/-- A fixed point of the perturbed clamped inverse stays close to the base inverse. -/
theorem clipped_fixed_point (L x t t₀ b d : Int)
    (hd : 0 ≤ d) (hb : -d ≤ b ∧ b ≤ d)
    (ht : t = clip L (x-b)) (h₀ : t₀ = clip L x) :
    t ≤ t₀+d ∧ t₀ ≤ t+d := by
  rw [ht, h₀]
  apply clip_lipschitz L (x-b) x d hd <;> omega

/-- Replacing the perturbation at the true cutoff by its value at the base
cutoff costs at most their difference, in rescaled inverse units. -/
theorem clipped_linearization (L x t tHat b b₀ d : Int)
    (hd : 0 ≤ d) (hb : -d ≤ b-b₀ ∧ b-b₀ ≤ d)
    (ht : t = clip L (x-b)) (hHat : tHat = clip L (x-b₀)) :
    t ≤ tHat+d ∧ tHat ≤ t+d := by
  rw [ht, hHat]
  apply clip_lipschitz L (x-b) (x-b₀) d hd <;> omega

/-- The exact one-sided changes at clipping boundaries. -/
theorem clip_lower_boundary (L d : Int) (hL : 0 ≤ L) (hd : d ≤ L) :
    clip L d - clip L 0 = max 0 d := by
  unfold clip
  omega

theorem clip_upper_boundary (L d : Int) (hL : 0 ≤ L) (hd : -L ≤ d) :
    clip L (L+d) - clip L L = min 0 d := by
  unfold clip
  omega

theorem clip_interior (L x d : Int) (hx : 0 ≤ x ∧ x ≤ L)
    (hd : 0 ≤ x+d ∧ x+d ≤ L) :
    clip L (x+d) - clip L x = d := by
  unfold clip
  omega

def overlap (l u : Int) : Int := max 0 (u-l)

theorem overlap_lipschitz (l u l' u' d : Int) (_hd : 0 ≤ d)
    (hl : -d ≤ l-l' ∧ l-l' ≤ d) (hu : -d ≤ u-u' ∧ u-u' ≤ d) :
    overlap l u ≤ overlap l' u'+2*d ∧
    overlap l' u' ≤ overlap l u+2*d := by
  unfold overlap
  omega

theorem overlap_touching (t a b : Int) :
    overlap (t+a) (t+b) - overlap t t = max 0 (b-a) := by
  unfold overlap
  omega

/-- For an increasing run, the selected left letters among a prefix of values
are exactly the first k left letters in that prefix, capped at its size. -/
def leftCount : List Bool → Nat
  | [] => 0
  | false :: xs => 1 + leftCount xs
  | true :: xs => leftCount xs

def capLeft : Nat → List Bool → Nat
  | _, [] => 0
  | k, true :: xs => capLeft k xs
  | 0, false :: _ => 0
  | k+1, false :: xs => 1 + capLeft k xs

theorem capLeft_eq_min (w : List Bool) (k : Nat) :
    capLeft k w = min k (leftCount w) := by
  induction w generalizing k with
  | nil => simp [capLeft, leftCount]
  | cons b xs ih =>
    cases b with
    | false =>
      cases k with
      | zero => simp [capLeft]
      | succ k => simp only [capLeft, leftCount, ih]; omega
    | true => simp [capLeft, leftCount, ih]

#print axioms clip_lipschitz
#print axioms clipped_fixed_point
#print axioms clipped_linearization
#print axioms clip_lower_boundary
#print axioms clip_upper_boundary
#print axioms clip_interior
#print axioms overlap_lipschitz
#print axioms overlap_touching
#print axioms capLeft_eq_min

end RankClipping79
