import Std
namespace Valuation19
set_option maxHeartbeats 10000000
variable {K : Type} [Lean.Grind.CommRing K]

-- All valuations used in the paper have discrete value group after a finite
-- algebraic extension. Rescale their base so the magnitudes lie in Rat.
structure NormData (K : Type) [Lean.Grind.CommRing K] where
  n : K → Rat
  zero : n 0 = 0
  one : n 1 = 1
  nonneg : ∀ x, 0 ≤ n x
  neg : ∀ x, n (-x) = n x
  mul : ∀ x y, n (x*y) = n x*n y
  add_le : ∀ x y, n (x+y) ≤ max (n x) (n y)

variable (v : NormData K)
local notation "N" => v.n

theorem sub_le (x y : K) : N (x-y) ≤ max (N x) (N y) := by
  have h : x-y=x+(-y) := by grind
  rw [h]
  simpa only [v.neg] using v.add_le x (-y)

theorem sub_eq_of_lt (x y : K) (h : N y < N x) : N (x-y) = N x := by
  have h1 := sub_le v x y
  have h2 := v.add_le (x-y) y
  have hx : x-y+y=x := by grind
  rw [hx] at h2
  grind

structure Point (K : Type) where
  x : K
  y : K

def det (a b c : Point K) : K := (b.x-a.x)*(c.y-a.y)-(b.y-a.y)*(c.x-a.x)

def colorA (p : Point K) : Prop := N p.x < 1 ∧ N p.y < 1
def colorB (p : Point K) : Prop := 1 ≤ N p.x ∧ N p.y ≤ N p.x
def colorC (p : Point K) : Prop := 1 ≤ N p.y ∧ N p.x < N p.y

theorem determinant (a b c : Point K) (ha : colorA v a) (hb : colorB v b) (hc : colorC v c) : N (det a b c) = N b.x*N c.y := by
  rcases ha with ⟨hax,hay⟩
  rcases hb with ⟨hbx,hby⟩
  rcases hc with ⟨hcy,hcx⟩
  have bx : N (b.x-a.x) = N b.x := sub_eq_of_lt v b.x a.x (by grind)
  have cy : N (c.y-a.y) = N c.y := sub_eq_of_lt v c.y a.y (by grind)
  have by' : N (b.y-a.y) ≤ N b.x := by have h := sub_le v b.y a.y; grind
  have cx' : N (c.x-a.x) < N c.y := by have h := sub_le v c.x a.x; grind
  have hb' := v.nonneg (b.y-a.y)
  have hc' := v.nonneg (c.x-a.x)
  have hbc : N ((b.y-a.y)*(c.x-a.x)) < N ((b.x-a.x)*(c.y-a.y)) := by
    rw [v.mul,v.mul,bx,cy]
    have h1 := Rat.mul_le_mul_of_nonneg_right by' hc'
    have h2 := Rat.mul_lt_mul_of_pos_left cx' (show 0 < N b.x by grind)
    grind
  unfold det
  rw [sub_eq_of_lt v _ _ hbc, v.mul, bx, cy]

theorem determinant_nonzero (a b c : Point K) (ha : colorA v a) (hb : colorB v b) (hc : colorC v c) : det a b c ≠ 0 := by
  have h := determinant v a b c ha hb hc
  intro hz
  rw [hz,v.zero] at h
  rcases hb with ⟨hbx,_⟩
  rcases hc with ⟨hcy,_⟩
  have hp := Rat.mul_pos (show 0 < N b.x by grind) (show 0 < N c.y by grind)
  grind

-- A Euclidean length represented by a square root of the squared coordinate
-- differences has magnitude at most their maximum, even with cancellation.
theorem length_bound (x y l : K) (M : Rat) (hM : 0 ≤ M) (hx : N x ≤ M) (hy : N y ≤ M) (h : l*l=x*x+y*y) : N l ≤ M := by
  have h' := congrArg N h
  have hsum := v.add_le (x*x) (y*y)
  rw [v.mul,v.mul] at hsum
  rw [v.mul] at h'
  have hn := v.nonneg l
  have hnx := v.nonneg x
  have hny := v.nonneg y
  have hx2 : N x*N x ≤ M*M := by
    have h1 := Rat.mul_le_mul_of_nonneg_right hx hnx
    have h2 := Rat.mul_le_mul_of_nonneg_left hx hM
    grind
  have hy2 : N y*N y ≤ M*M := by
    have h1 := Rat.mul_le_mul_of_nonneg_right hy hny
    have h2 := Rat.mul_le_mul_of_nonneg_left hy hM
    grind
  apply Classical.byContradiction
  intro ht
  have hlt : M < N l := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right (show M ≤ N l by grind) hM
  have h2 := Rat.mul_lt_mul_of_pos_left hlt (show 0 < N l by grind)
  grind

-- Scalar conclusion also applies after a unit affine coordinate change.
theorem width_bound (a b c : Point K) (ha : colorA v a) (hb : colorB v b) (hc : colorC v c)
    (w l : K) (hl : N l ≤ max (N b.x) (N c.y)) (hw : det a b c=w*l ∨ det a b c= -(w*l)) : 1 ≤ N w := by
  have h := determinant v a b c ha hb hc
  have hw' : N (det a b c)=N w*N l := by rcases hw with he|he <;> rw [he] <;> simp only [v.neg,v.mul]
  rw [hw'] at h
  have hn := v.nonneg w
  have hnl := v.nonneg l
  rcases hb with ⟨hbx,_⟩
  rcases hc with ⟨hcy,_⟩
  apply Classical.byContradiction
  intro ht
  have hlt : N w < 1 := by grind
  have hM : 0 < max (N b.x) (N c.y) := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hl hn
  have h2 := Rat.mul_lt_mul_of_pos_right hlt hM
  have hx := Rat.mul_le_mul_of_nonneg_right hbx (v.nonneg c.y)
  have hy := Rat.mul_le_mul_of_nonneg_left hcy (v.nonneg b.x)
  grind

-- All original coordinate differences are bounded by M in a tricolored tile.
def inBox (M : Rat) (p : Point K) : Prop := N p.x ≤ M ∧ N p.y ≤ M

theorem box_three (a b c : Point K) (ha : colorA v a) (hb : colorB v b) (hc : colorC v c) :
    let M := max (N b.x) (N c.y)
    inBox v M a ∧ inBox v M b ∧ inBox v M c := by
  rcases ha with ⟨hax,hay⟩
  rcases hb with ⟨hbx,hby⟩
  rcases hc with ⟨hcy,hcx⟩
  simp only [inBox]
  grind

def lengthOf (p q : Point K) (l : K) : Prop := l*l=(p.x-q.x)*(p.x-q.x)+(p.y-q.y)*(p.y-q.y)

theorem edge_length_bound (p q : Point K) (l : K) (M : Rat) (hM : 0 ≤ M) (hp : inBox v M p) (hq : inBox v M q) (hl : lengthOf p q l) : N l ≤ M := by
  rcases hp with ⟨hpx,hpy⟩
  rcases hq with ⟨hqx,hqy⟩
  have hx := sub_le v p.x q.x
  have hy := sub_le v p.y q.y
  apply length_bound v (p.x-q.x) (p.y-q.y) l M hM (by grind) (by grind)
  exact hl

-- The selected length may be any of the three Euclidean side lengths.
theorem selected_side_width (a b c : Point K) (ha : colorA v a) (hb : colorB v b) (hc : colorC v c)
    (w l : K) (hl : lengthOf a b l ∨ lengthOf b c l ∨ lengthOf c a l)
    (hw : det a b c=w*l ∨ det a b c= -(w*l)) : 1 ≤ N w := by
  have hM : 0 ≤ max (N b.x) (N c.y) := by have h := v.nonneg b.x; grind
  obtain ⟨ha', hb', hc'⟩ := box_three v a b c ha hb hc
  apply width_bound v a b c ha hb hc w l _ hw
  rcases hl with h|h|h
  · exact edge_length_bound v a b l _ hM ha' hb' h
  · exact edge_length_bound v b c l _ hM hb' hc' h
  · exact edge_length_bound v c a l _ hM hc' ha' h

-- Perimeter in place of a selected side, for the companion inradius theorem.
theorem inradius (a b c : Point K) (ha : colorA v a) (hb : colorB v b) (hc : colorC v c)
    (r lab lbc lca : K) (hab : lengthOf a b lab) (hbc : lengthOf b c lbc) (hca : lengthOf c a lca)
    (hr : det a b c=r*(lab+lbc+lca) ∨ det a b c= -(r*(lab+lbc+lca))) : 1 ≤ N r := by
  have hM : 0 ≤ max (N b.x) (N c.y) := by have h := v.nonneg b.x; grind
  obtain ⟨ha', hb', hc'⟩ := box_three v a b c ha hb hc
  have h1 := edge_length_bound v a b lab _ hM ha' hb' hab
  have h2 := edge_length_bound v b c lbc _ hM hb' hc' hbc
  have h3 := edge_length_bound v c a lca _ hM hc' ha' hca
  have h4 := v.add_le lab lbc
  have h5 := v.add_le (lab+lbc) lca
  exact width_bound v a b c ha hb hc r _ (by grind) hr

-- Linear maps with unit-bounded coefficients and unit determinant preserve
-- the valuation estimate; no Euclidean isometry is presumed here.
def linear (a b c d : K) (p : Point K) : Point K := ⟨a*p.x+b*p.y,c*p.x+d*p.y⟩

theorem linear_det (a b c d : K) (p q r : Point K) :
  det (linear a b c d p) (linear a b c d q) (linear a b c d r)=(a*d-b*c)*det p q r := by
  unfold det linear
  dsimp
  grind

theorem linear_box (a b c d : K) (M : Rat) (p : Point K)
    (ha : N a ≤ 1) (hb : N b ≤ 1) (hc : N c ≤ 1) (hd : N d ≤ 1) (hp : inBox v M p) :
    inBox v M (linear a b c d p) := by
  rcases hp with ⟨hx,hy⟩
  have h1 := Rat.mul_le_mul_of_nonneg_right ha (v.nonneg p.x)
  have h2 := Rat.mul_le_mul_of_nonneg_right hb (v.nonneg p.y)
  have h3 := Rat.mul_le_mul_of_nonneg_right hc (v.nonneg p.x)
  have h4 := Rat.mul_le_mul_of_nonneg_right hd (v.nonneg p.y)
  have h5 := v.add_le (a*p.x) (b*p.y)
  have h6 := v.add_le (c*p.x) (d*p.y)
  rw [v.mul,v.mul] at h5 h6
  simp only [inBox,linear]
  grind

-- Magnitudes of determinants and coordinates control an arbitrary selected
-- side after the inverse corner-normalization (translation cancels).
theorem affine_selected_side_width (a b c d : K) (p q r : Point K)
    (ha : N a ≤ 1) (hb : N b ≤ 1) (hc : N c ≤ 1) (hd : N d ≤ 1) (hunit : N (a*d-b*c)=1)
    (hp : colorA v p) (hq : colorB v q) (hr : colorC v r)
    (w l : K) (hl : lengthOf (linear a b c d p) (linear a b c d q) l ∨
      lengthOf (linear a b c d q) (linear a b c d r) l ∨
      lengthOf (linear a b c d r) (linear a b c d p) l)
    (hw : det (linear a b c d p) (linear a b c d q) (linear a b c d r)=w*l ∨
      det (linear a b c d p) (linear a b c d q) (linear a b c d r)= -(w*l)) : 1 ≤ N w := by
  obtain ⟨hp',hq',hr'⟩ := box_three v p q r hp hq hr
  have hM : 0 ≤ max (N q.x) (N r.y) := by have h := v.nonneg q.x; grind
  have hp'' := linear_box v a b c d _ p ha hb hc hd hp'
  have hq'' := linear_box v a b c d _ q ha hb hc hd hq'
  have hr'' := linear_box v a b c d _ r ha hb hc hd hr'
  have hlen : N l ≤ max (N q.x) (N r.y) := by
    rcases hl with h|h|h
    · exact edge_length_bound v _ _ l _ hM hp'' hq'' h
    · exact edge_length_bound v _ _ l _ hM hq'' hr'' h
    · exact edge_length_bound v _ _ l _ hM hr'' hp'' h
  have hdet := determinant v p q r hp hq hr
  have hlinear : N (det (linear a b c d p) (linear a b c d q) (linear a b c d r)) = N (det p q r) := by
    rw [linear_det,v.mul,hunit]; grind
  have hprod : N (det p q r)=N (w*l) := by
    rw [← hlinear]
    rcases hw with he|he <;> rw [he] <;> simp only [v.neg]
  rw [v.mul] at hprod
  rw [hprod] at hdet
  rcases hq with ⟨hqx,_⟩
  rcases hr with ⟨hry,_⟩
  apply Classical.byContradiction
  intro ht
  have hlt : N w < 1 := by grind
  have hn := v.nonneg w
  have hM' : 0 < max (N q.x) (N r.y) := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_left hlen hn
  have h2 := Rat.mul_lt_mul_of_pos_right hlt hM'
  have hx := Rat.mul_le_mul_of_nonneg_right hqx (v.nonneg r.y)
  have hy := Rat.mul_le_mul_of_nonneg_left hry (v.nonneg q.x)
  grind

#print axioms determinant
#print axioms determinant_nonzero
#print axioms length_bound
#print axioms width_bound
#print axioms selected_side_width
#print axioms inradius
#print axioms affine_selected_side_width
end Valuation19
