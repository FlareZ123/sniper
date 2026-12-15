import Std

/-! Adjacent LR determinant certificates for the height-four double-group map.
    Integer coefficients, no unproved hypotheses in the algebraic identities. -/
namespace HeightFourLC72
abbrev Seq := Int → Int

def det (p q : Seq) (i j : Int) : Int := p i * q j - p j * q i
def sh (p : Seq) (k : Int) : Seq := fun i => p (i-k)
def lc (p : Seq) := det p (sh p 1)
def low (u : Seq) : Seq := fun i => 4*u i+3*u (i-1)
def high (u : Seq) : Seq := fun i => u (i-1)+u (i-2)
def df (f u : Seq) : Seq := fun i => f i+3*f (i-1)+5*u (i-1)+10*u (i-2)+3*u (i-3)
def du (f u : Seq) : Seq := fun i => f i+u i+u (i-1)

theorem lower_identity (f u : Seq) :
  det (low (du f u)) (df f u) 0 1 =
    9*lc f 0 1 + 9*lc u (-2) (-1) + 21*lc u (-2) 0 +
    12*lc u (-2) 1 + 55*lc u (-1) 0 + 40*lc u (-1) 1 +
    20*lc u 0 1 + 9*det f (high u) (-1) 0 +
    15*det u f (-1) 0 + 9*det f (high u) (-1) 1 +
    12*det u f (-1) 1 + 3*det f (sh u 2) (-1) 1 +
    det (low u) f 0 1 + 28*det f (high u) 0 1 := by
  simp [det, low, high, lc, sh, df, du]
  grind

theorem upper_identity (f u : Seq) :
  det (df f u) (high (du f u)) 0 1 =
    3*lc f (-1) 0 + lc f (-1) 1 + lc f 0 1 +
    4*lc u (-2) (-1) + 2*lc u (-2) 0 +
    det (low u) f (-2) (-1) + 6*det u f (-2) (-1) +
    5*det u f (-2) 0 + 3*det u f (-1) 0 +
    det f (high u) (-1) 1 + det f (high u) 0 1 := by
  simp [det, low, high, lc, sh, df, du]
  grind

/-- The identities give the two output inequalities from the six LR hypotheses. -/
theorem band_step (f u : Seq)
    (hf : ∀ i j, i < j → 0 ≤ lc f i j)
    (hu : ∀ i j, i < j → 0 ≤ lc u i j)
    (hl : ∀ i j, i < j → 0 ≤ det (low u) f i j)
    (hh : ∀ i j, i < j → 0 ≤ det f (high u) i j)
    (huf : ∀ i j, i < j → 0 ≤ det u f i j)
    (hf2 : ∀ i j, i < j → 0 ≤ det f (sh u 2) i j) :
    0 ≤ det (low (du f u)) (df f u) 0 1 ∧
    0 ≤ det (df f u) (high (du f u)) 0 1 := by
  constructor
  · rw [lower_identity]
    have h1 := hf 0 1 (by decide)
    have h2 := hu (-2) (-1) (by decide)
    have h3 := hu (-2) 0 (by decide)
    have h4 := hu (-2) 1 (by decide)
    have h5 := hu (-1) 0 (by decide)
    have h6 := hu (-1) 1 (by decide)
    have h7 := hu 0 1 (by decide)
    have h8 := hh (-1) 0 (by decide)
    have h9 := huf (-1) 0 (by decide)
    have h10 := hh (-1) 1 (by decide)
    have h11 := huf (-1) 1 (by decide)
    have h12 := hf2 (-1) 1 (by decide)
    have h13 := hl 0 1 (by decide)
    have h14 := hh 0 1 (by decide)
    omega
  · rw [upper_identity]
    have h1 := hf (-1) 0 (by decide)
    have h2 := hf (-1) 1 (by decide)
    have h3 := hf 0 1 (by decide)
    have h4 := hu (-2) (-1) (by decide)
    have h5 := hu (-2) 0 (by decide)
    have h6 := hl (-2) (-1) (by decide)
    have h7 := huf (-2) (-1) (by decide)
    have h8 := huf (-2) 0 (by decide)
    have h9 := huf (-1) 0 (by decide)
    have h10 := hh (-1) 1 (by decide)
    have h11 := hh 0 1 (by decide)
    omega

#print axioms lower_identity
#print axioms upper_identity
#print axioms band_step
end HeightFourLC72
