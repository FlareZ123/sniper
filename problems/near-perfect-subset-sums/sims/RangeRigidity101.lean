import Std

namespace RangeRigidity101

-- A shifted g-window of the padded sorted integer values.
def window (v : Int → Int) (p : Int) : Nat → Int
  | 0 => 0
  | n+1 => v (p+1) + window v (p+1) n

theorem window_shift (v : Int → Int) (g : Nat) (p : Int) :
    window v (p+1) g-window v p g = v (p+(g:Int)+1)-v (p+1) := by
  induction g generalizing p with
  | zero => simp [window]
  | succ g ih =>
    rw [window,window]
    have h := ih (p+1)
    have he : p+1+(g:Int)+1=p+(↑(g+1):Int)+1 := by omega
    rw [←he]
    omega

def gap (v : Int → Int) (g : Nat) (p : Int) : Int :=
  window v p g-window v (p-(g:Int)) g

theorem gap_shift (v : Int → Int) (g : Nat) (p : Int) :
    gap v g (p+1)-gap v g p =
      v (p+(g:Int)+1)+v (p-(g:Int)+1)-2*v (p+1) := by
  unfold gap
  have h1 := window_shift v g p
  have h2 := window_shift v g (p-(g:Int))
  have he : p+1-(g:Int)=p-(g:Int)+1 := by omega
  rw [he]
  have he2 : p-(g:Int)+(g:Int)+1=p+1 := by omega
  rw [he2] at h2
  omega

theorem gap_convex_tie (v : Int → Int) (g : Nat) (p : Int)
    (mono : ∀ i j, i≤j → v i≤v j) (htie : v (p+1)=v (p+2)) :
    gap v g (p+1)-gap v g p ≤ gap v g (p+2)-gap v g (p+1) := by
  have h1 := gap_shift v g p
  have h2 := gap_shift v g (p+1)
  have h3 := mono (p+(g:Int)+1) (p+1+(g:Int)+1) (by omega)
  have h4 := mono (p-(g:Int)+1) (p+1-(g:Int)+1) (by omega)
  have he : p+1+1=p+2 := by omega
  rw [he] at h2
  omega

theorem flat_gap_propagates_tie (v : Int → Int) (g : Nat) (p : Int)
    (mono : ∀ i j, i≤j → v i≤v j) (htie : v p=v (p+1))
    (hflat : gap v g p-gap v g (p-1)=gap v g (p+1)-gap v g p) :
    v (p-(g:Int))=v (p-(g:Int)+1) ∧ v (p+(g:Int))=v (p+(g:Int)+1) := by
  have h1 := gap_shift v g (p-1)
  have h2 := gap_shift v g p
  have he1 : p-1+1=p := by omega
  have he2 : p-1+(g:Int)+1=p+(g:Int) := by omega
  have he3 : p-1-(g:Int)+1=p-(g:Int) := by omega
  rw [he1,he2,he3] at h1
  have h3 := mono (p-(g:Int)) (p-(g:Int)+1) (by omega)
  have h4 := mono (p+(g:Int)) (p+(g:Int)+1) (by omega)
  omega

-- Discrete concavity on a finite interval: endpoint nonnegativity forces
-- nonnegativity everywhere, without real division or interpolation.
def concave (H : Nat → Int) (l r : Nat) : Prop :=
  ∀ i, l≤i → i+2≤r → H (i+2)-H (i+1)≤H (i+1)-H i

theorem forward_drop (H : Nat → Int) (l r p n : Nat)
    (hc : concave H l r) (hp : l≤p) (hr : p+n+1≤r)
    (hs : H (p+1)≤H p) : H (p+n+1)≤H (p+n) ∧ H (p+n+1)≤H p := by
  induction n with
  | zero => simpa using And.intro hs hs
  | succ n ih =>
    have h := ih (by omega)
    have h' := hc (p+n) (by omega) (by omega)
    have he1 : p+(n+1)+1=p+n+2 := by omega
    have he2 : p+(n+1)=p+n+1 := by omega
    rw [he1,he2]
    omega

theorem backward_drop (H : Nat → Int) (l r p n : Nat)
    (hc : concave H l r) (hp : l+n≤p) (hr : p+1≤r)
    (hs : H p≤H (p+1)) : H (p-n)≤H (p-n+1) ∧ H (p-n)≤H p := by
  induction n with
  | zero => simpa using And.intro hs (Int.le_refl (H p))
  | succ n ih =>
    have h := ih (by omega)
    have h' := hc (p-(n+1)) (by omega) (by omega)
    have he1 : p-(n+1)+1=p-n := by omega
    have he2 : p-(n+1)+2=p-n+1 := by omega
    rw [he1,he2] at h'
    rw [he1]
    omega

theorem concave_nonnegative (H : Nat → Int) (l r : Nat)
    (hc : concave H l r) (hl : 0≤H l) (hr : 0≤H r) :
    ∀ p, l≤p → p≤r → 0≤H p := by
  intro p hp hpr
  by_cases hpl : p=l
  · simpa [hpl] using hl
  by_cases hpe : p=r
  · simpa [hpe] using hr
  by_cases hstep : H (p+1)≤H p
  · have h := forward_drop H l r p (r-p-1) hc hp (by omega) hstep
    have he : p+(r-p-1)+1=r := by omega
    rw [he] at h
    omega
  · have h := backward_drop H l r p (p-l) hc (by omega) (by omega) (by omega)
    have he : p-(p-l)=l := by omega
    rw [he] at h
    omega

theorem concave_zero_neighbors (H : Nat → Int) (l r p : Nat)
    (hc : concave H l r) (hl : 0≤H l) (hr : 0≤H r)
    (hp1 : l<p) (hp2 : p<r) (hz : H p=0) : H (p-1)=0 ∧ H (p+1)=0 := by
  have h1 := concave_nonnegative H l r hc hl hr (p-1) (by omega) (by omega)
  have h2 := concave_nonnegative H l r hc hl hr (p+1) (by omega) (by omega)
  have h3 := hc (p-1) (by omega) (by omega)
  have he1 : p-1+1=p := by omega
  have he2 : p-1+2=p+1 := by omega
  rw [he1,he2] at h3
  omega

theorem convex_concave_touch (gm g0 gp cm c0 cp : Int)
    (hg : g0-gm≤gp-g0) (hc : cp-c0≤c0-cm)
    (hm : gm=cm) (h0 : g0=c0) (hp : gp=cp) : g0-gm=gp-g0 := by omega

-- Telescoping the g-block constraints and extracting equality of every
-- summand. The group-theoretic cut flux inequalities are analytic.
def total (C : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => total C n+C n

theorem telescope_bound (B C : Nat → Int) (n : Nat)
    (h : ∀ j, j<n → B (j+1)-B j≤C j) : B n-B 0≤total C n := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    have h1 := ih (fun j hj => h j (by omega))
    have h2 := h n (by omega)
    simp [total]
    omega

theorem telescope_saturated (B C : Nat → Int) (n : Nat)
    (h : ∀ j, j<n → B (j+1)-B j≤C j)
    (hs : B n-B 0=total C n) : ∀ j, j<n → B (j+1)-B j=C j := by
  induction n with
  | zero => intro j hj; omega
  | succ n ih =>
    have h1 := telescope_bound B C n (fun j hj => h j (by omega))
    have h2 := h n (by omega)
    simp [total] at hs
    have he : B n-B 0=total C n := by omega
    have hh := ih (fun j hj => h j (by omega)) he
    intro j hj
    by_cases hje : j=n
    · subst j; omega
    · exact hh j (by omega)

-- Common-neighbour uniqueness on an arbitrary path with endpoint loops.
def adjacent (k x y : Nat) : Prop :=
  x<k ∧ y<k ∧ (x+1=y ∨ y+1=x ∨ (x=y ∧ (x=0 ∨ x+1=k)))

def pair (k x u v : Nat) : Prop := adjacent k x u ∧ adjacent k x v ∧ u≠v

theorem common_neighbour (k x u v z : Nat) (hk : 3≤k)
    (h : pair k x u v) (hu : adjacent k u z) (hv : adjacent k v z) : z=x := by
  unfold pair adjacent at *
  omega

theorem commute_invariance {X : Type} (k : Nat) (hk : 3≤k)
    (a b : X → X) (c : X → Nat)
    (commute : ∀ x, a (b x)=b (a x))
    (h : ∀ x, pair k (c x) (c (a x)) (c (b x))) :
    ∀ x, c (a (b x))=c x := by
  intro x
  apply common_neighbour k (c x) (c (a x)) (c (b x)) _ hk (h x)
  · rw [commute x]
    exact (h (a x)).2.1
  · exact (h (b x)).1

-- Fractional weight at saturated block cuts would give an interior width
-- 1 followed by nondecreasing first differences; it cannot end at width 0.
theorem width_growth (D : Nat → Int) (n : Nat)
    (h0 : D 0=0) (h1 : D 1≥1)
    (hc : ∀ i, D (i+2)-D (i+1)≥D (i+1)-D i) :
    D (n+1)≥(n:Int)+1 ∧ D (n+1)-D n≥1 := by
  induction n with
  | zero => simp; omega
  | succ n ih =>
    have h := hc n
    have he : n+1+1=n+2 := by omega
    rw [he]
    push_cast
    omega

theorem five_girth (d g s0 s1 s3 s4 r : Nat)
    (h : d=4*g+s0+s1+s3+s4+r) (h1 : g≤r+s1) (_h3 : g≤r+s3) :
    5*g≤d := by omega

theorem five_girth_saturated (g s0 s1 s3 s4 r : Nat)
    (h : 5*g=4*g+s0+s1+s3+s4+r) (h1 : g≤r+s1) (h3 : g≤r+s3) :
    s0=0 ∧ s1=0 ∧ s3=0 ∧ s4=0 ∧ r=g := by omega

theorem five_girth_amplitude (M x : Int) (hM : 5≤M)
    (h1 : x≤3) (h2 : M-3≤x) : (M=5 ∧ (x=2 ∨ x=3)) ∨ (M=6 ∧ x=3) := by omega

theorem five_mid_ternary (x : Int) (hx : x=2 ∨ x=3) :
    -1≤2-x ∧ 2-x≤1 ∧ -1≤3-x ∧ 3-x≤1 ∧ -1≤2*x-5 ∧ 2*x-5≤1 := by omega

#print axioms window_shift
#print axioms gap_shift
#print axioms gap_convex_tie
#print axioms flat_gap_propagates_tie
#print axioms forward_drop
#print axioms backward_drop
#print axioms concave_nonnegative
#print axioms concave_zero_neighbors
#print axioms convex_concave_touch
#print axioms telescope_bound
#print axioms telescope_saturated
#print axioms common_neighbour
#print axioms commute_invariance
#print axioms width_growth
#print axioms five_girth
#print axioms five_girth_saturated
#print axioms five_girth_amplitude
#print axioms five_mid_ternary
end RangeRigidity101
