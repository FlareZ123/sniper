import Std

namespace FanRectangle14

def pos (x : Int) : Int := max 0 x

def dist (l u x : Int) : Int := max (max 0 (l-x)) (x-u)

def gap (l u L U : Int) : Int := max (max 0 (l-U)) (L-u)

def leftLo (_q na nc alpha s pb : Int) : Int :=
  max (max 0 (alpha-na)) (max (s-nc) (alpha+s-pb))

def leftHi (q alpha s : Int) : Int := min (min q alpha) s

/-- Triple occupancy on the shared oriented triangle, with 00 unrestricted. -/
theorem triple_bounds (q na nc alpha s pb z : Int) :
    leftLo q na nc alpha s pb <= z ∧ z <= leftHi q alpha s ↔
    0 <= z ∧ z <= q ∧ 0 <= alpha-z ∧ alpha-z <= na ∧
    0 <= s-z ∧ s-z <= nc ∧ 0 <= pb-alpha-s+z := by
  unfold leftLo leftHi
  omega

/-- Independent marginal interval for the missing interface second moment. -/
theorem marginal (q na nc alpha s pb : Int)
    (hq : 0 <= q) (ha : 0 <= na) (hc : 0 <= nc)
    (hs : 0 <= s ∧ s <= q+nc ∧ s <= pb) :
    leftLo q na nc alpha s pb <= leftHi q alpha s ↔
    max 0 (s-nc) <= alpha ∧
    alpha <= min (min (q+na) pb) (min (s+na) (pb+q-s)) := by
  unfold leftLo leftHi
  omega

/-- Coupling two Boolean split flags on N labels gives exactly the integer
    Fréchet interval, with explicit nonnegative four-cell occupancies. -/
theorem coupling (N l r t : Int) :
    max 0 (l+r-N) <= t ∧ t <= min l r ↔
    0 <= t ∧ 0 <= l-t ∧ 0 <= r-t ∧ 0 <= N-l-r+t := by
  omega

theorem coupling_min (N l r : Int)
    (hl : 0 <= l ∧ l <= N) (hr : 0 <= r ∧ r <= N) :
    0 <= max 0 (l+r-N) ∧
    0 <= l-max 0 (l+r-N) ∧
    0 <= r-max 0 (l+r-N) ∧
    0 <= N-l-r+max 0 (l+r-N) := by omega

/-- All feasible difference values have a largest simultaneous sum. -/
theorem maximal_pair (LB UB LD UD delta : Int)
    (hb : LB <= UB) (hd : LD <= UD)
    (hdelta : LB-UD <= delta ∧ delta <= UB-LD) :
    let z := min UB (UD+delta)
    let w := z-delta
    LB <= z ∧ z <= UB ∧ LD <= w ∧ w <= UD ∧
    z-w=delta ∧ z+w=min (2*UB-delta) (2*UD+delta) := by
  dsimp
  omega

theorem sum_bound (UB UD z w : Int) (hz : z <= UB) (hw : w <= UD) :
    z+w <= min (2*UB-(z-w)) (2*UD+(z-w)) := by omega

/-- Two opposed positive parts are a constant plus distance to an interval. -/
theorem g_decomp (a b delta : Int) :
    pos (delta-a) + pos (b-delta) =
      pos (b-a) + dist (min a b) (max a b) delta := by
  unfold pos dist
  omega

/-- The third positive part at the largest sum is also an interval distance. -/
theorem h_decomp (q UB UD delta : Int) :
    pos (q-min (2*UB-delta) (2*UD+delta)) =
      pos (q-UB-UD) +
      dist (UB-UD-pos (UB+UD-q)) (UB-UD+pos (UB+UD-q)) delta := by
  unfold pos dist
  omega

/-- On I, projecting to the nonempty intersection I∩H loses no optimality. -/
theorem gap_lower (l u il iu hl hu delta : Int)
    (hg : l <= u) (hh : hl <= hu) (_hi : il <= iu)
    (hj : max il hl <= min iu hu)
    (hdelta : il <= delta ∧ delta <= iu) :
    gap l u (max il hl) (min iu hu) <= dist l u delta + dist hl hu delta := by
  unfold gap dist
  omega

theorem gap_attain (l u il iu hl hu : Int)
    (hg : l <= u) (hh : hl <= hu) (_hi : il <= iu)
    (hj : max il hl <= min iu hu) :
    let jl := max il hl
    let ju := min iu hu
    let delta := max jl (min ju l)
    il <= delta ∧ delta <= iu ∧ hl <= delta ∧ delta <= hu ∧
      dist l u delta + dist hl hu delta = gap l u jl ju := by
  dsimp
  unfold dist gap
  omega

def fanThrough (q a b z w : Int) : Int :=
  pos (z-w-a) + pos (b-z+w) + pos (q-z-w)

def fanMinimum (q a b LB UB LD UD : Int) : Int :=
  let C := UB-UD
  let k := pos (UB+UD-q)
  pos (b-a) + pos (q-UB-UD) +
    gap (min a b) (max a b) (max (LB-UD) (C-k)) (min (UB-LD) (C+k))

theorem fan_min_lower (q a b LB UB LD UD z w : Int)
    (hz : LB <= z ∧ z <= UB) (hw : LD <= w ∧ w <= UD) :
    fanMinimum q a b LB UB LD UD <= fanThrough q a b z w := by
  have hd : LB-UD <= z-w ∧ z-w <= UB-LD := by omega
  have hg := g_decomp a b (z-w)
  have hh := h_decomp q UB UD (z-w)
  have hs := sum_bound UB UD z w hz.2 hw.2
  have hk : 0 <= pos (UB+UD-q) := by unfold pos; omega
  have hgap := gap_lower (min a b) (max a b)
    (LB-UD) (UB-LD) (UB-UD-pos (UB+UD-q)) (UB-UD+pos (UB+UD-q)) (z-w)
    (by omega) (by omega) (by omega) (by omega) hd
  have hp : pos (q-min (2*UB-(z-w)) (2*UD+(z-w))) <= pos (q-z-w) := by
    unfold pos
    omega
  have harg : pos (b-z+w) = pos (b-(z-w)) := by congr 1; omega
  unfold fanMinimum fanThrough
  dsimp
  omega

theorem fan_min_attain (q a b LB UB LD UD : Int)
    (hb : LB <= UB) (hd : LD <= UD) :
    ∃ z w : Int, LB <= z ∧ z <= UB ∧ LD <= w ∧ w <= UD ∧
      fanThrough q a b z w = fanMinimum q a b LB UB LD UD := by
  let C := UB-UD
  let k := pos (UB+UD-q)
  have hk : 0 <= k := by dsimp [k]; unfold pos; omega
  let il := LB-UD
  let iu := UB-LD
  let hl := C-k
  let hu := C+k
  have hj : max il hl <= min iu hu := by dsimp [il,iu,hl,hu,C]; omega
  let delta := max (max il hl) (min (min iu hu) (min a b))
  have hga := gap_attain (min a b) (max a b) il iu hl hu
    (by omega) (by dsimp [hl,hu]; omega) (by dsimp [il,iu]; omega) hj
  change il <= delta ∧ delta <= iu ∧ hl <= delta ∧ delta <= hu ∧
    dist (min a b) (max a b) delta + dist hl hu delta =
      gap (min a b) (max a b) (max il hl) (min iu hu) at hga
  let z := min UB (UD+delta)
  let w := z-delta
  have hpair := maximal_pair LB UB LD UD delta hb hd (by
    exact ⟨hga.1,hga.2.1⟩)
  change LB <= z ∧ z <= UB ∧ LD <= w ∧ w <= UD ∧ z-w=delta ∧
    z+w=min (2*UB-delta) (2*UD+delta) at hpair
  refine ⟨z,w,hpair.1,hpair.2.1,hpair.2.2.1,hpair.2.2.2.1,?_⟩
  have hg := g_decomp a b delta
  have hh := h_decomp q UB UD delta
  change pos (q-min (2*UB-delta) (2*UD+delta)) =
    pos (q-UB-UD)+dist hl hu delta at hh
  have he : pos (z-w-a) = pos (delta-a) := by rw [hpair.2.2.2.2.1]
  have he' : pos (b-z+w) = pos (b-delta) := by
    congr 1
    omega
  have he'' : pos (q-z-w) = pos (q-min (2*UB-delta) (2*UD+delta)) := by
    congr 1
    omega
  unfold fanThrough
  rw [he,he',he'']
  unfold fanMinimum
  change pos (delta-a)+pos (b-delta)+pos (q-min (2*UB-delta) (2*UD+delta)) =
    pos (b-a)+pos (q-UB-UD)+gap (min a b) (max a b) (max il hl) (min iu hu)
  omega

#print axioms triple_bounds
#print axioms marginal
#print axioms coupling
#print axioms coupling_min
#print axioms maximal_pair
#print axioms sum_bound
#print axioms g_decomp
#print axioms h_decomp
#print axioms gap_lower
#print axioms gap_attain
#print axioms fan_min_lower
#print axioms fan_min_attain

end FanRectangle14
