import Std

set_option maxHeartbeats 600000
namespace OrthantBit10

-- A rational direction in an unfolded Euclidean quadrant.
structure V2 where
  x : Rat
  y : Rat

def det (u v : V2) : Rat := u.x*v.y-u.y*v.x

def coeffA (u v w : V2) : Rat := det v w / det u w

def coeffB (u v w : V2) : Rat := det u v / det u w

-- Cramer's rule, including the actual coordinate bridge.
theorem coeff_coordinates (u v w : V2) (h : det u w ≠ 0) :
    coeffA u v w*u.x + coeffB u v w*w.x = v.x ∧
    coeffA u v w*u.y + coeffB u v w*w.y = v.y := by
  have ha : coeffA u v w * det u w = det v w := by
    unfold coeffA
    exact Rat.div_mul_cancel h
  have hb : coeffB u v w * det u w = det u v := by
    unfold coeffB
    exact Rat.div_mul_cancel h
  constructor
  · have hh : (coeffA u v w*u.x + coeffB u v w*w.x-v.x)*det u w = 0 := by
      unfold det at *
      grind
    have hor : (coeffA u v w*u.x + coeffB u v w*w.x-v.x)=0 ∨ det u w=0 := by
      grind
    rcases hor with hz | hz
    · grind
    · exact False.elim (h hz)
  · have hh : (coeffA u v w*u.y + coeffB u v w*w.y-v.y)*det u w = 0 := by
      unfold det at *
      grind
    have hor : (coeffA u v w*u.y + coeffB u v w*w.y-v.y)=0 ∨ det u w=0 := by
      grind
    rcases hor with hz | hz
    · grind
    · exact False.elim (h hz)

-- If a line is given by lx*x+ly*y=1, its value on each rational
-- direction vector is precisely the reciprocal radial scale.
theorem reciprocal_update (u v w : V2) (lx ly : Rat) (h : det u w ≠ 0)
    (zu zv zw : Rat)
    (hu : lx*u.x+ly*u.y=zu)
    (hv : lx*v.x+ly*v.y=zv)
    (hw : lx*w.x+ly*w.y=zw) :
    zv = coeffA u v w*zu + coeffB u v w*zw := by
  obtain ⟨hx,hy⟩ := coeff_coordinates u v w h
  grind

-- A denominator scale: multiplication by d lands in the integer lattice.
def OnGrid (d z : Rat) : Prop := ∃ n : Int, z*d = (n : Rat)

theorem grid_retained (d s z : Rat) (hd : ∃ n : Int, d=(n : Rat))
    (hz : OnGrid s z) : OnGrid (s*d) z := by
  obtain ⟨k,hk⟩ := hd
  obtain ⟨n,hn⟩ := hz
  refine ⟨n*k,?_⟩
  rw [Rat.intCast_mul]
  grind

theorem grid_update (d s a b x y : Rat) (ha : OnGrid d a) (hb : OnGrid d b)
    (hx : OnGrid s x) (hy : OnGrid s y) :
    OnGrid (s*d) (a*x+b*y) := by
  obtain ⟨aa,haa⟩ := ha
  obtain ⟨bb,hbb⟩ := hb
  obtain ⟨xx,hxx⟩ := hx
  obtain ⟨yy,hyy⟩ := hy
  refine ⟨aa*xx+bb*yy,?_⟩
  rw [Rat.intCast_add,Rat.intCast_mul,Rat.intCast_mul]
  grind

-- A recurrence permits only retained values and two-term fixed-table
-- linear updates; min/max pruning simply chooses a generated value.
inductive Generated (D : Rat) : Nat → Rat → Prop where
  | initial {z} : OnGrid D z → Generated D 0 z
  | retain {k z} : Generated D k z → Generated D (k+1) z
  | update {k a b x y} : OnGrid D a → OnGrid D b →
      Generated D k x → Generated D k y → Generated D (k+1) (a*x+b*y)

/-- Every intermediate value, regardless of how pruning chose it, lies on
    a common denominator grid with exponent linear in the round number. -/
theorem all_round_grids (D : Rat) (hd : ∃ n : Int, D=(n : Rat))
    {k : Nat} {z : Rat} (h : Generated D k z) : OnGrid (D^(k+1)) z := by
  induction h with
  | initial hz => simpa [Rat.pow_succ] using hz
  | retain hz ih =>
      rw [Rat.pow_succ]
      exact grid_retained D _ _ hd ih
  | update ha hb hx hy ihx ihy =>
      rw [Rat.pow_succ]
      exact grid_update D _ _ _ _ _ ha hb ihx ihy

-- Coefficient bound B and positive inputs provide a magnitude bound.
-- The analytic bit-length argument then combines this with all_round_grids.
theorem positive_update_bound (B M a b x y : Rat)
    (hB : 0 ≤ B) (hM : 0 ≤ M)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (haB : a ≤ B) (hbB : b ≤ B) (hxM : x ≤ M) (hyM : y ≤ M) :
    0 ≤ a*x+b*y ∧ a*x+b*y ≤ 2*B*M := by
  have hp := Rat.mul_nonneg ha hx
  have hq := Rat.mul_nonneg hb hy
  have h1 := Rat.mul_le_mul_of_nonneg_right haB hx
  have h2 := Rat.mul_le_mul_of_nonneg_left hxM hB
  have h3 := Rat.mul_le_mul_of_nonneg_right hbB hy
  have h4 := Rat.mul_le_mul_of_nonneg_left hyM hB
  grind

inductive PositiveGenerated (B M : Rat) : Nat → Rat → Prop where
  | initial {z} : 0 ≤ z → z ≤ M → PositiveGenerated B M 0 z
  | retain {k z} : PositiveGenerated B M k z → PositiveGenerated B M (k+1) z
  | update {k a b x y} : 0 ≤ a → a ≤ B → 0 ≤ b → b ≤ B →
      PositiveGenerated B M k x → PositiveGenerated B M k y →
      PositiveGenerated B M (k+1) (a*x+b*y)

theorem all_round_magnitudes (B M : Rat) (hB : 1 ≤ B) (hM : 0 ≤ M)
    {k : Nat} {z : Rat} (h : PositiveGenerated B M k z) :
    0 ≤ z ∧ z ≤ (2*B)^k*M := by
  induction h with
  | initial hz hm => simpa using And.intro hz hm
  | retain hz ih =>
      rw [Rat.pow_succ]
      have hn := Rat.le_trans ih.1 ih.2
      have hm := Rat.mul_le_mul_of_nonneg_right (show (1:Rat) ≤ 2*B by grind) hn
      constructor
      · exact ih.1
      · grind
  | update ha haB hb hbB hx hy ihx ihy =>
      rw [Rat.pow_succ]
      have hn := Rat.le_trans ihx.1 ihx.2
      have hbound := positive_update_bound B _ _ _ _ _ (by grind) hn ha hb ihx.1 ihy.1 haB hbB ihx.2 ihy.2
      constructor
      · exact hbound.1
      · grind

#print axioms coeff_coordinates
#print axioms reciprocal_update
#print axioms grid_retained
#print axioms grid_update
#print axioms all_round_grids
#print axioms positive_update_bound
#print axioms all_round_magnitudes

end OrthantBit10
