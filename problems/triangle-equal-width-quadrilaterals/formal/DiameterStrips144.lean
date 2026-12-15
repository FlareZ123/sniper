import Lean

namespace DiameterStrips144

-- A, B and C represent ||a||^2, ||b||^2 and a dot b.
-- This is rational scalar algebra, not a formal real-plane IVT theorem.
def sq (A B C x y : Rat) : Rat := A*x*x + 2*C*x*y + B*y*y

theorem cross_max (A B C w r : Rat) (hA : 0 < A) (hC : 0 < C)
    (hr0 : -w <= r) (hr1 : r <= w) : sq A B C r 1 <= sq A B C w 1 := by
  have h1 : 0 <= w-r := by grind
  have h2 : 0 <= w+r := by grind
  have h3a := Rat.mul_nonneg (a := A) (b := w+r) (by grind) h2
  have h3 : 0 <= A*(w+r)+2*C := by grind
  have h4 : 0 <= (w-r)*(A*(w+r)+2*C) := Rat.mul_nonneg h1 h3
  have eq : sq A B C w 1 - sq A B C r 1 = (w-r)*(A*(w+r)+2*C) := by
    unfold sq
    grind
  grind

theorem horizontal_lt (A B C w r : Rat) (hA : 0 < A) (hB : 0 < B)
    (hC : 0 < C) (hw : 0 < w) (hr0 : -w <= r) (hr1 : r <= w) :
    sq A B C r 0 < sq A B C w 1 := by
  have h1 : 0 <= w-r := by grind
  have h2 : 0 <= w+r := by grind
  have h3 := Rat.mul_nonneg h1 h2
  have h4 := Rat.mul_nonneg (a := A) (b := (w-r)*(w+r)) (by grind) h3
  have h5 := Rat.mul_pos (a := C) (b := w) hC hw
  have eq : sq A B C w 1 - sq A B C r 0 = A*((w-r)*(w+r))+2*(C*w)+B := by
    unfold sq
    grind
  grind

theorem forward_strict (A B C w r : Rat) (hA : 0 < A) (hC : 0 < C)
    (hr0 : 0 <= r) (hr1 : r < w) : sq A B C r 1 < sq A B C w 1 := by
  have h1 : 0 < w-r := by grind
  have h2 : 0 <= w+r := by grind
  have h3a := Rat.mul_nonneg (a := A) (b := w+r) (by grind) h2
  have h3 : 0 < A*(w+r)+2*C := by grind
  have h4 := Rat.mul_pos h1 h3
  have eq : sq A B C w 1 - sq A B C r 1 = (w-r)*(A*(w+r)+2*C) := by
    unfold sq
    grind
  grind

-- m = k+2 strips; l=(1-w)/(k+1), with 0<l<=w<1.
def bottom (k : Nat) (l : Rat) (j : Nat) : Rat :=
  if j <= k+1 then (j : Rat)*l else 1

def top (w l : Rat) (j : Nat) : Rat :=
  if j = 0 then 0 else ((j-1 : Nat) : Rat)*l+w

-- For strip j, the two horizontal side lengths are positive and <=w,
-- the forward diagonal has horizontal displacement w, and all other
-- bottom-to-top displacements lie in [-w,w].
def GoodCell (w x0 x1 y0 y1 : Rat) : Prop :=
  0 < x1-x0 ∧ x1-x0 <= w ∧ 0 < y1-y0 ∧ y1-y0 <= w ∧
  y1-x0 = w ∧
  -w <= y0-x1 ∧ y0-x1 <= w ∧
  -w <= y0-x0 ∧ y0-x0 <= w ∧
  -w <= y1-x1 ∧ y1-x1 <= w

theorem first_cell (l w : Rat) (hl : 0 < l) (hlw : l <= w) :
    GoodCell w 0 l 0 w := by
  unfold GoodCell
  grind

theorem middle_cell (l w z : Rat) (hl : 0 < l) (hlw : l <= w) :
    GoodCell w z (z+l) (z-l+w) (z+w) := by
  unfold GoodCell
  grind

theorem last_cell (l w : Rat) (hl : 0 < l) (hlw : l <= w) :
    GoodCell w (1-w) 1 (1-l) 1 := by
  unfold GoodCell
  grind

theorem boundaries (k : Nat) (w l : Rat) (h : ((k+1 : Nat) : Rat)*l+w=1) :
    bottom k l 0 = 0 ∧ top w l 0 = 0 ∧
    bottom k l (k+2) = 1 ∧ top w l (k+2) = 1 := by
  have h1 : 0 <= k+1 := Nat.zero_le _
  have h2 : ¬k+2 <= k+1 := by omega
  have h3 : k+2 ≠ 0 := by omega
  have h4 : k+2-1 = k+1 := by omega
  simp only [bottom,top,ite_eq_left h1,ite_eq_right h2,ite_eq_right h3,h4]
  grind

theorem indexed_cell (k j : Nat) (w l : Rat) (hl : 0 < l) (hlw : l <= w)
    (h : ((k+1 : Nat) : Rat)*l+w=1) (hj : j < k+2) :
    GoodCell w (bottom k l j) (bottom k l (j+1)) (top w l j) (top w l (j+1)) := by
  by_cases hz : j = 0
  · subst j
    have hb : 1 <= k+1 := by omega
    simp [bottom,top,hb]
    unfold GoodCell
    grind
  · by_cases he : j = k+1
    · subst j
      have hb : ¬k+1+1 <= k+1 := by omega
      have ht : k+1 ≠ 0 := by omega
      have ht' : k+1+1 ≠ 0 := by omega
      have hsub : k+1-1 = k := by omega
      have hsub' : k+1+1-1 = k+1 := by omega
      have hleft : ((k+1 : Nat) : Rat)*l = 1-w := by grind
      have hright : (k : Rat)*l+w = 1-l := by
        simp [Rat.natCast_add] at h
        grind
      simp only [bottom,top,ite_eq_left (Nat.le_refl (k+1)),ite_eq_right hb,ite_eq_right ht,ite_eq_right ht',hsub,hsub',hleft,hright]
      have heq : 1-w+w=1 := by grind
      rw [heq]
      exact last_cell l w hl hlw
    · have hbj : j <= k+1 := by omega
      have hbj' : j+1 <= k+1 := by omega
      have ht' : j+1 ≠ 0 := by omega
      have hsub : j+1-1 = j := by omega
      have hj' : j-1+1 = j := by omega
      have hcast : ((j-1 : Nat) : Rat) = (j : Rat)-1 := by
        have hh := congrArg (fun z : Nat => (z : Rat)) hj'
        simp [Rat.natCast_add] at hh
        grind
      have hbottom : ((j+1 : Nat) : Rat)*l = (j : Rat)*l+l := by
        simp [Rat.natCast_add]
        grind
      have htop : ((j-1 : Nat) : Rat)*l+w = (j : Rat)*l-l+w := by
        rw [hcast]
        grind
      simp only [bottom,top,ite_eq_left hbj,ite_eq_left hbj',ite_eq_right hz,ite_eq_right ht',hsub,hbottom,htop]
      exact middle_cell l w ((j : Rat)*l) hl hlw

-- Every pair of distinct vertices of the cell is accounted for.
theorem cell_diameter (A B C w x0 x1 y0 y1 : Rat) (hA : 0 < A)
    (hB : 0 < B) (hC : 0 < C) (h : GoodCell w x0 x1 y0 y1) :
    sq A B C (y1-x0) 1 = sq A B C w 1 ∧
    sq A B C (x1-x0) 0 < sq A B C w 1 ∧
    sq A B C (y1-y0) 0 < sq A B C w 1 ∧
    sq A B C (y0-x1) 1 <= sq A B C w 1 ∧
    sq A B C (y0-x0) 1 <= sq A B C w 1 ∧
    sq A B C (y1-x1) 1 <= sq A B C w 1 := by
  rcases h with ⟨hb0,hb1,ht0,ht1,hf,hbck0,hbck1,hl0,hl1,hr0,hr1⟩
  have hw : 0 < w := by grind
  exact ⟨by rw [hf], horizontal_lt A B C w (x1-x0) hA hB hC hw (by grind) hb1,
    horizontal_lt A B C w (y1-y0) hA hB hC hw (by grind) ht1,
    cross_max A B C w (y0-x1) hA hC hbck0 hbck1,
    cross_max A B C w (y0-x0) hA hC hl0 hl1,
    cross_max A B C w (y1-x1) hA hC hr0 hr1⟩

-- Affine cross-section separation between consecutive boundary segments.
theorem slice_width (x0 x1 y0 y1 t : Rat) (hx : x0 < x1) (hy : y0 < y1)
    (ht0 : 0 <= t) (ht1 : t <= 1) :
    (1-t)*x0+t*y0 < (1-t)*x1+t*y1 := by
  have hdx : 0 < x1-x0 := by grind
  have hdy : 0 < y1-y0 := by grind
  by_cases h : t=0
  · subst t
    grind
  · have ht : 0 < t := by grind
    have hp := Rat.mul_pos ht hdy
    have hn := Rat.mul_nonneg (a := 1-t) (b := x1-x0) (by grind) (by grind)
    have he : (1-t)*x1+t*y1-((1-t)*x0+t*y0) = (1-t)*(x1-x0)+t*(y1-y0) := by grind
    grind

#print axioms cross_max
#print axioms horizontal_lt
#print axioms forward_strict
#print axioms indexed_cell
#print axioms boundaries
#print axioms cell_diameter
#print axioms slice_width

end DiameterStrips144
