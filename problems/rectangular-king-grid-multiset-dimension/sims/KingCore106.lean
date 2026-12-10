import Std

namespace KingCore106

def iabs (x : Int) : Int := max x (-x)

def dist (x y a b : Int) : Int := max ((iabs (x-a))) ((iabs (y-b)))

-- If the horizontal coordinate is far enough, two rows cannot be separated.
theorem blind (x y Y a b L : Int) (hy : 0 ≤ y ∧ y ≤ L)
    (hY : 0 ≤ Y ∧ Y ≤ L) (hb : 0 ≤ b ∧ b ≤ L)
    (h : L ≤ (iabs (x-a))) : dist x y a b = dist x Y a b := by
  unfold dist iabs at *
  omega

-- A horizontal threshold at least H is blind within [L-H,H].
theorem bandBlind (x y Y a b L H : Int)
    (hy : L-H ≤ y ∧ y ≤ H) (hY : L-H ≤ Y ∧ Y ≤ H)
    (hb : 0 ≤ b ∧ b ≤ L) (h : H ≤ (iabs (x-a))) :
    dist x y a b = dist x Y a b := by
  unfold dist iabs at *
  omega

-- Sufficient local adjacent-row equality, precisely the zero-change condition.
theorem zeroAdjacent (x y a b : Int)
    (h : max (y+1-b) (b-y) ≤ (iabs (x-a))) :
    dist x y a b = dist x (y+1) a b := by
  have hh := Int.max_le.mp h
  have h1 : iabs (y-b) ≤ iabs (x-a) := by
    apply Int.max_le.mpr
    omega
  have h2 : iabs (y+1-b) ≤ iabs (x-a) := by
    apply Int.max_le.mpr
    omega
  unfold dist
  rw [Int.max_eq_left h1, Int.max_eq_left h2]

-- Explicit counterexample to the printed A6 adjacent-blind inequality.
theorem oldAdjacentFalse :
    max (1-0 : Int) (0-1+1) ≤ iabs (1-0) ∧
    dist 1 1 0 0 ≠ dist 1 2 0 0 := by decide

-- Sufficient adjacent-row exchange for two marks: exact half-integer encoding.
theorem swapAdjacent (x y a c b d : Int)
    (hord : b < d) (hy : 2*y = b+d-1)
    (ha : 2*(iabs (x-a)) ≤ d-b-1) (hc : 2*(iabs (x-c)) ≤ d-b-1) :
    dist x y a b = dist x (y+1) c d ∧
    dist x y c d = dist x (y+1) a b := by
  unfold dist iabs at *
  omega

-- Equal horizontal thresholds: the two own rows have swapped profiles.
theorem midpointSwap (x a c b d : Int) (h : 2*x = a+c) :
    dist x b a b = dist x d c d ∧ dist x b c d = dist x d a b := by
  unfold dist iabs at *
  omega

-- General two-mark symmetric-row exchange, allowing equal mark rows.
theorem symmetricSwap (x a c b d y Y : Int) (h : 2*x = a+c)
    (hs : y+Y=b+d) :
    dist x y a b = dist x Y c d ∧ dist x y c d = dist x Y a b := by
  unfold dist iabs at *
  omega

-- Exact integer unary rounding and elimination.
theorem roundPos (z R : Int) : 2*z ≤ R ↔ z ≤ R/2 := by omega
theorem roundNeg (z R : Int) : -2*z ≤ R ↔ -z ≤ R/2 := by omega

theorem eliminateTwo (l₁ l₂ u₁ u₂ : Int) :
    (∃ z : Int, l₁ ≤ z ∧ l₂ ≤ z ∧ z ≤ u₁ ∧ z ≤ u₂) ↔
    l₁ ≤ u₁ ∧ l₁ ≤ u₂ ∧ l₂ ≤ u₁ ∧ l₂ ≤ u₂ := by
  constructor
  · rintro ⟨z,h₁,h₂,h₃,h₄⟩
    omega
  · intro h
    exact ⟨max l₁ l₂, by omega⟩

-- Generic arbitrary finite nonempty family: proof uses max lower and min upper.
theorem finiteElimination (ls us : List Int) :
    (∃ z : Int, (∀ l ∈ ls, l ≤ z) ∧ (∀ u ∈ us, z ≤ u)) ↔
      (∀ l ∈ ls, ∀ u ∈ us, l ≤ u) := by
  constructor
  · rintro ⟨z,hl,hu⟩ l hml u hmu
    exact Int.le_trans (hl l hml) (hu u hmu)
  · intro h
    induction ls with
    | nil =>
      induction us with
      | nil => exact ⟨0, by simp⟩
      | cons u us ih =>
        obtain ⟨z,_,hz⟩ := ih (by simp)
        refine ⟨min z u, by simp, ?_⟩
        intro v hv
        simp at hv
        rcases hv with rfl | hv
        · omega
        · have := hz v hv
          omega
    | cons l ls ih =>
      have hr : ∀ a ∈ ls, ∀ b ∈ us, a ≤ b := by
        intro a ha b hb
        exact h a (by simp [ha]) b hb
      obtain ⟨z,hz,hu⟩ := ih hr
      refine ⟨max l z, ?_, ?_⟩
      · intro a ha
        simp at ha
        rcases ha with rfl | ha
        · omega
        · have := hz a ha
          omega
      · intro u hm
        have hl := h l (by simp) u hm
        have hzu := hu u hm
        omega

-- The three central rows of an even-L strip are invisible except to extremes
-- at horizontal threshold r; this is the arithmetic source of the capacity cut.
theorem centralTriple (r a b x : Int) (hr : 2 ≤ r)
    (hb : 0 ≤ b ∧ b ≤ 2*r) (hd : r ≤ (iabs (x-a))) :
    dist x r a b = (iabs (x-a)) ∧
    (dist x (r-1) a b ≠ (iabs (x-a)) ↔ b=2*r ∧ (iabs (x-a))=r) ∧
    (dist x (r+1) a b ≠ (iabs (x-a)) ↔ b=0 ∧ (iabs (x-a))=r) := by
  unfold dist iabs at *
  omega

-- Defect inequality from the odd-height duplicate-column counting proof.
theorem oddDefect (r E e O ell a b D : Int)
    (_hr : 2 ≤ r) (_hE : 0 ≤ E) (_he : 0 ≤ e ∧ e ≤ 2 ∧ e ≤ E)
    (hell : ell ≤ 2*E-e) (hpay : a+b ≤ O+(r-1)*e)
    (hD : D = (2*r-1)*E+O-ell-a-b) :
    (2*r-3)*E-(r-2)*e ≤ D := by
  simp only [Int.sub_mul] at hD hpay ⊢
  omega

#print axioms blind
#print axioms bandBlind
#print axioms zeroAdjacent
#print axioms oldAdjacentFalse
#print axioms swapAdjacent
#print axioms midpointSwap
#print axioms symmetricSwap
#print axioms roundPos
#print axioms roundNeg
#print axioms eliminateTwo
#print axioms finiteElimination
#print axioms centralTriple
#print axioms oddDefect
end KingCore106
