import Std

/-! Exact rational translation and tile arithmetic for the Radon tiling theorem.
The real-analytic edge inverse, compactness of irrational rotations, and
Fourier inversion are proved in prose; these checks concern the interval logic. -/
namespace PlankTiling27

def ShiftClosed (E : Rat → Prop) (W h : Rat) : Prop :=
  ∀ x, E x → (0 ≤ x+h → x+h ≤ W → E (x+h)) ∧
               (0 ≤ x-h → x-h ≤ W → E (x-h))

def Adjacent (E : Rat → Prop) (x y : Rat) : Prop :=
  E x ∧ E y ∧ x < y ∧ ∀ z, x < z → z < y → ¬ E z

-- A legal shift of a whole consecutive-endpoint tile is again a whole tile.
-- The inverse translation prevents the appearance of an internal endpoint.
theorem shiftAdjacent (E : Rat → Prop) (W h x y : Rat)
    (hc : ShiftClosed E W h) (hadj : Adjacent E x y)
    (h0 : 0 ≤ x) (hh : 0 ≤ h) (hy : y+h ≤ W) :
    Adjacent E (x+h) (y+h) := by
  rcases hadj with ⟨hxE, hyE, hxy, hgap⟩
  refine ⟨(hc x hxE).1 (by grind) (by grind),
    (hc y hyE).1 (by grind) hy, by grind, ?_⟩
  intro z hxz hzy hzE
  have hz0 : 0 ≤ z-h := by grind
  have hzW : z-h ≤ W := by grind
  exact hgap (z-h) (by grind) (by grind) ((hc z hzE).2 hz0 hzW)

theorem slabSeams (E : Rat → Prop) (W h : Rat)
    (hc : ShiftClosed E W h) (h0 : E 0) (hW : E W)
    (hh : 0 ≤ h) (hW' : h ≤ W) : E h ∧ E (W-h) := by
  have ha := (hc 0 h0).1 (by grind) (by grind)
  have heq : (0 : Rat) + h = h := by grind
  rw [heq] at ha
  exact ⟨ha, (hc W hW).2 (by grind) (by grind)⟩

theorem sameLength (x y h : Rat) : (y+h)-(x+h)=y-x := by grind

theorem outerDiskSupport (a l W : Rat)
    (_hl : 0 < l) (hL : -W/2 ≤ a-l/2) (hR : a+l/2 ≤ W/2) :
    l/2+a ≤ W/2 ∧ l/2-a ≤ W/2 := by grind

-- A and B centers in the alternating moving-width partition.
def A (n j h : Rat) : Rat := -(n*h)/2+j*h
def B (n j h : Rat) : Rat := -(n*h)/2+(j+1/2)*h

theorem leftEndpoint (n h d : Rat) : A n 0 h-d/2 = -(n*h+d)/2 := by
  unfold A
  grind

theorem rightEndpoint (n h d : Rat) : A n n h+d/2 = (n*h+d)/2 := by
  unfold A
  grind

theorem seamAB (n j h d : Rat) : A n j h+d/2 = B n j h-(h-d)/2 := by
  unfold A B
  grind

theorem seamBA (n j h d : Rat) : B n j h+(h-d)/2 = A n (j+1) h-d/2 := by
  unfold A B
  grind

theorem reflectA (n j h : Rat) : A n (n-j) h = -A n j h := by
  unfold A
  grind

theorem reflectB (n j h : Rat) : B n (n-1-j) h = -B n j h := by
  unfold B
  grind

theorem periodA (n j h : Rat) : A n (j+1) h = A n j h+h := by
  unfold A
  grind

theorem periodB (n j h : Rat) : B n (j+1) h = B n j h+h := by
  unfold B
  grind

#print axioms shiftAdjacent
#print axioms slabSeams
#print axioms sameLength
#print axioms outerDiskSupport
#print axioms leftEndpoint
#print axioms rightEndpoint
#print axioms seamAB
#print axioms seamBA
#print axioms reflectA
#print axioms reflectB
#print axioms periodA
#print axioms periodB
end PlankTiling27
