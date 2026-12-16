import Std

namespace NormAllCount41

-- A and B here are normalized long and short increments in the two
-- opposite sides of the central parallelogram, not triangle vertices.
def lowerCut (m i : Nat) (B : Rat) : Rat := if i = m then 1 else (i : Rat)*B

def upperCut (i : Nat) (A B : Rat) : Rat := if i = 0 then 0 else ((i-1 : Nat) : Rat)*B+A

-- Full endpoint, cross-difference, and strict width certificate for all
-- m strips. The geometric proof uses these exact sequences on two sides.
theorem all_cut_geometry (m : Nat) (A B : Rat) (hm : 2 ≤ m)
    (hB : 0 < B) (hAB : B ≤ A) (hs : ((m-1 : Nat) : Rat)*B+A=1) :
    lowerCut m 0 B=0 ∧ lowerCut m m B=1 ∧ upperCut 0 A B=0 ∧
    upperCut m A B=1 ∧
    ∀ i : Nat, i<m →
      0 < lowerCut m (i+1) B-lowerCut m i B ∧
      lowerCut m (i+1) B-lowerCut m i B ≤ A ∧
      0 < upperCut (i+1) A B-upperCut i A B ∧
      upperCut (i+1) A B-upperCut i A B ≤ A ∧
      upperCut (i+1) A B-lowerCut m i B=A ∧
      -B ≤ upperCut i A B-lowerCut m (i+1) B ∧
      upperCut i A B-lowerCut m (i+1) B ≤ A := by
  have hm0 : m ≠ 0 := by omega
  have hA : 0 < A := by grind
  refine ⟨by simp [lowerCut,Ne.symm hm0],by simp [lowerCut],by simp [upperCut],by simp [upperCut,hm0,hs],?_⟩
  intro i hi
  have hin : i ≠ m := by omega
  have hip : i+1 ≠ 0 := by omega
  have hcancel : i+1-1=i := by omega
  by_cases hlast : i+1=m
  · have him : m-1=i := by omega
    have hi0 : i ≠ 0 := by omega
    have hiprev : (i-1)+1=i := by omega
    have hcast : ((i : Nat) : Rat) = ((i-1 : Nat) : Rat)+1 := by
      rw [← hiprev] at ⊢
      simp
    simp only [lowerCut,upperCut,hin,hlast,hi0,hm0,ite_false,ite_true]
    rw [him]
    rw [him] at hs
    rw [hcast] at hs ⊢
    grind
  · by_cases hfirst : i=0
    · subst i
      simp [lowerCut,upperCut,Ne.symm hm0,hlast]
      grind
    · have hprev : (i-1)+1=i := by omega
      have hcast : ((i : Nat) : Rat) = ((i-1 : Nat) : Rat)+1 := by
        rw [← hprev] at ⊢
        simp
      simp only [lowerCut,upperCut,hin,hlast,hfirst,hip,ite_false,hcancel]
      push_cast
      grind

-- Extremal cross-difference bounds: if x0<=x1 and y0<=y1, all
-- differences between a point of each of the two opposite sides lie
-- between y0-x1 and y1-x0.
theorem cross_interval (x0 x1 y0 y1 x y A B : Rat)
    (hx : x0≤x ∧ x≤x1) (hy : y0≤y ∧ y≤y1)
    (hl : -B≤y0-x1) (hr : y1-x0=A) : -B≤y-x ∧ y-x≤A := by grind

-- For a cut joining the two sides, position at height z interpolates
-- linearly. Positivity of both endpoint increments guarantees strict
-- order at every intermediate height, hence no crossing of cuts.
theorem interpolation_order (x0 x1 y0 y1 z : Rat)
    (hx : x0<x1) (hy : y0<y1) (hz0 : 0≤z) (hz1 : z≤1) :
    (1-z)*x0+z*y0 < (1-z)*x1+z*y1 := by
  by_cases hz : z=0
  · subst z; grind
  · have hp := Rat.mul_pos (show 0<z by grind) (show 0<y1-y0 by grind)
    have hn := Rat.mul_nonneg (show 0≤1-z by grind) (show 0≤x1-x0 by grind)
    grind

-- A genuine four-corner strip with bases at heights 0 and 1:
-- all consecutive determinant turns are positive.
def det (ax ay bx by_ : Rat) : Rat := ax*by_-ay*bx

theorem strict_turns (x0 x1 y0 y1 : Rat) (hx : x0<x1) (hy : y0<y1) :
    0 < det (x1-x0) 0 (y1-x1) 1 ∧
    0 < det (y1-x1) 1 (y0-y1) 0 ∧
    0 < det (y0-y1) 0 (x0-y0) (-1) ∧
    0 < det (x0-y0) (-1) (x1-x0) 0 := by
  unfold det
  grind

-- A finite family of successive intervals from f 0 to f m covers
-- every intermediate point, irrespective of how the sequence is found.
theorem interval_cover (f : Nat → Rat) (m : Nat) (x : Rat)
    (hm : 0<m) (h0 : f 0≤x) (hn : x≤f m) :
    ∃ i : Nat, i<m ∧ f i≤x ∧ x≤f (i+1) := by
  induction m with
  | zero => omega
  | succ n ih =>
    by_cases hz : n=0
    · subst n; exact ⟨0,by omega,h0,hn⟩
    · by_cases h : x≤f n
      · obtain ⟨i,hi,hl,hr⟩ := ih (by omega) h
        exact ⟨i,by omega,hl,hr⟩
      · exact ⟨n,by omega,by grind,hn⟩

theorem finite_order (f : Nat → Rat) (m : Nat)
    (hstep : ∀ i, i<m → f i<f (i+1)) (i j : Nat)
    (hij : i≤j) (hjm : j≤m) : f i≤f j := by
  induction j with
  | zero =>
    have he : i=0 := by omega
    subst i; grind
  | succ j ih =>
    by_cases he : i=j+1
    · subst i; grind
    · have h1 := ih (by omega) (by omega)
      have h2 := hstep j (by omega)
      grind

-- Complete rational slice partition: each point in the parallelogram
-- (affine unit-square coordinates) belongs to some closed strip;
-- distinct open strip interiors do not intersect.
def atHeight (m i : Nat) (A B z : Rat) : Rat :=
    (1-z)*lowerCut m i B+z*upperCut i A B

theorem slice_partition (m : Nat) (A B x z : Rat) (hm : 2≤m)
    (hB : 0<B) (hAB : B≤A) (hs : ((m-1 : Nat) : Rat)*B+A=1)
    (hx : 0≤x ∧ x≤1) (hz : 0≤z ∧ z≤1) :
    (∃ i : Nat, i<m ∧ atHeight m i A B z≤x ∧ x≤atHeight m (i+1) A B z) ∧
    (∀ i j : Nat, i<j → j<m → ¬(atHeight m i A B z<x ∧ x<atHeight m (i+1) A B z ∧
       atHeight m j A B z<x ∧ x<atHeight m (j+1) A B z)) := by
  obtain ⟨h0,h1,h2,h3,hcuts⟩ := all_cut_geometry m A B hm hB hAB hs
  let f := fun i => atHeight m i A B z
  have hf0 : f 0=0 := by
    dsimp [f,atHeight]
    rw [h0,h2]
    grind
  have hf1 : f m=1 := by
    dsimp [f,atHeight]
    rw [h1,h3]
    grind
  have hstep : ∀ i, i<m → f i<f (i+1) := by
    intro i hi
    obtain ⟨hl,_,hu,_,_,_,_⟩ := hcuts i hi
    exact interpolation_order _ _ _ _ _ (by grind) (by grind) hz.1 hz.2
  constructor
  · exact interval_cover f m x (by omega) (by grind) (by grind)
  · intro i j hij hj hbad
    have hb := finite_order f m hstep (i+1) j (by omega) (by omega)
    change atHeight m (i+1) A B z≤atHeight m j A B z at hb
    grind

-- Balanced outer A/B diameter, normalized D=1. The geometric inequality
-- for A from its homothetic envelope gives p<=q, and its radial segment
-- gives q^2 <= (1-q)*p. The four-piece first root implies
-- 1-q <= q+p/2, hence q>=2/5, p>=4/15, s>=2/3.
theorem root_window (p q : Rat) (hp : 0<p) (_hq : 0<q) (hpq : p≤q)
    (hroot : 1-q≤q+p/2) (hrad : q*q≤(1-q)*p) :
    2/5≤q ∧ 4/15≤p ∧ 2/3≤p+q := by
  have hq4 : 2/5≤q := by grind
  have hqq := Rat.mul_nonneg (show 0≤q-2/5 by grind) (show 0≤q+2/5 by grind)
  have hp4 : 4/15≤p := by
    by_cases h : 4/15≤p
    · exact h
    · have h1 := Rat.mul_nonneg (show 0≤q-2/5 by grind) (show 0≤p by grind)
      grind
  exact ⟨hq4,hp4,by grind⟩

-- Throughout the root window s>=77/120, the radial lower bound
-- p(1+s)>=s^2 forces p>=1/4.
theorem window_p_lower (p s : Rat) (hs : 77/120≤s)
    (hrad : s*s≤p*(1+s)) : 1/4≤p := by
  have hsquare := Rat.mul_nonneg (show 0≤s-77/120 by grind) (show 0≤s+77/120-1/4 by grind)
  by_cases h : 1/4≤p
  · exact h
  · have hp := Rat.mul_pos (show 0<1/4-p by grind) (show 0<1+s by grind)
    grind

-- Balanced intercepts increase individually with s. If p2<=p1 and
-- q1<q2, A(p1,q1) is contained in A(p2,q2): the exact barycentric
-- radial inequality follows by multiplying positive p,q.
def outerA (p q x y : Rat) : Prop := 0≤x ∧ 0≤y ∧ x+y≤1 ∧ p≤x ∧ p*y≤q*x

theorem outerA_nested (p1 p2 q1 q2 x y : Rat) (hp : p2≤p1)
    (hq : q1≤q2) (h : outerA p1 q1 x y) : outerA p2 q2 x y := by
  rcases h with ⟨hx,hy,hxy,hpx,hline⟩
  have h1 := Rat.mul_nonneg (show 0≤p1-p2 by grind) hy
  have h2 := Rat.mul_nonneg (show 0≤q2-q1 by grind) hx
  exact ⟨hx,hy,hxy,by grind,by grind⟩

-- Tilt at A=15/16: from f(0)+p/4<=f(1/2), convexity extrapolation
-- gives a gap >=7p/32, hence >=7/120 at the first four-piece root.
theorem tilt_gap (p f0 fhalf ftilt : Rat) (hp : 4/15≤p)
    (hgap : f0+p/4≤fhalf)
    (hconv : fhalf≤(7/15)*f0+(8/15)*ftilt) : 7/120≤ftilt-fhalf := by grind

-- On the window of length 1/40 the 2-Lipschitz bound loses <=1/20,
-- leaving positive margin 1/120. The h slope >=1/12 gives length 1/480.
theorem quantitative_window (g0 g delta : Rat) (hg : 7/120≤g0)
    (hdelta : 0≤delta ∧ delta≤1/40) (hlip : g0-g≤2*delta) : 1/120≤g := by grind

theorem diameter_interval (a b : Rat) (hslope : 1/480≤b-a) :
    a+1/480≤b := by grind

end NormAllCount41

#print axioms NormAllCount41.all_cut_geometry
#print axioms NormAllCount41.cross_interval
#print axioms NormAllCount41.interpolation_order
#print axioms NormAllCount41.strict_turns
#print axioms NormAllCount41.interval_cover
#print axioms NormAllCount41.finite_order
#print axioms NormAllCount41.slice_partition
#print axioms NormAllCount41.root_window
#print axioms NormAllCount41.window_p_lower
#print axioms NormAllCount41.outerA_nested
#print axioms NormAllCount41.tilt_gap
#print axioms NormAllCount41.quantitative_window
#print axioms NormAllCount41.diameter_interval
