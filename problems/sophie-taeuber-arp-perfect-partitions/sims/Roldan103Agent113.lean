import Lean

/-! Independent arithmetic and discrete packing proof for Roldan Q10.3.
    Euclidean realization of the three integer-grid rhombi is justified in prose. -/
namespace Roldan103Agent113

set_option maxHeartbeats 1000000

def tri : Nat → Nat
  | 0 => 0
  | k+1 => tri k + k

theorem tri_plus_le (k : Nat) : tri k + k ≤ k*k := by
  induction k with
  | zero => decide
  | succ k ih =>
    rw [tri]
    have he : (k+1)*(k+1) = k*k+2*k+1 := by grind
    omega

def base (n k : Nat) : Nat := (n - tri k)/k
def extra (n k : Nat) : Nat := (n - tri k)%k
def len (n k i : Nat) : Nat := base n k + i + if k - extra n k ≤ i then 1 else 0
def cut (n k i : Nat) : Nat := i*base n k + tri i + (i - (k-extra n k))

theorem base_equation (n k : Nat) (hn : k*k ≤ n) :
    k*base n k + tri k + extra n k = n := by
  have h := tri_plus_le k
  have h2 := Nat.div_add_mod (n-tri k) k
  change k*base n k + extra n k = n-tri k at h2
  omega

theorem extra_lt (n k : Nat) (hk : 0 < k) : extra n k < k := Nat.mod_lt _ hk

theorem len_strict (n k i j : Nat) (hij : i < j) : len n k i < len n k j := by
  unfold len
  split <;> split <;> omega

theorem len_scaled (n k i : Nat) (hk : 0 < k) (hn : k*k ≤ n) (hi : i < k) :
    n ≤ k*len n k i + k*k ∧ k*len n k i ≤ n+k*k := by
  have hb := base_equation n k hn
  have hr := extra_lt n k hk
  have ht := tri_plus_le k
  have hlo : base n k ≤ len n k i := by unfold len; omega
  have hhi : len n k i ≤ base n k+k := by unfold len; split <;> omega
  have hl := Nat.mul_le_mul_left k hlo
  have hu := Nat.mul_le_mul_left k hhi
  rw [Nat.mul_add] at hu
  omega

theorem len_pos (n k i : Nat) (hk : 0 < k) (hn : k*k < n) (hi : i < k) :
    0 < len n k i := by
  have h := (len_scaled n k i hk (Nat.le_of_lt hn) hi).1
  by_cases he : len n k i = 0
  · rw [he, Nat.mul_zero] at h
    omega
  · omega

theorem cut_zero (n k : Nat) : cut n k 0 = 0 := by simp [cut, tri]

theorem cut_end (n k : Nat) (hk : 0 < k) (hn : k*k ≤ n) : cut n k k = n := by
  have hb := base_equation n k hn
  have hr := extra_lt n k hk
  unfold cut
  omega

theorem cut_succ (n k i : Nat) : cut n k (i+1) = cut n k i + len n k i := by
  unfold cut len
  rw [tri, Nat.add_mul]
  simp only [Nat.one_mul]
  split <;> omega

theorem monotone_of_steps (f : Nat → Nat) (h : ∀ i, i<k → f i ≤ f (i+1)) :
    ∀ a b, a ≤ b → b ≤ k → f a ≤ f b := by
  intro a b hab hbk
  induction b with
  | zero =>
    have he : a=0 := by omega
    simp [he]
  | succ b ih =>
    by_cases he : a=b+1
    · simp [he]
    · exact Nat.le_trans (ih (by omega) (by omega)) (h b (by omega))

theorem cut_mono (n k a b : Nat) (hab : a ≤ b) (hbk : b ≤ k) : cut n k a ≤ cut n k b := by
  apply monotone_of_steps (k:=k) (cut n k) ?_ a b hab hbk
  intro i hi
  rw [cut_succ]
  omega

theorem interval_exists (f : Nat → Nat) (x : Nat) (h0 : f 0=0) (hk : x<f k) :
    ∃ i, i<k ∧ f i≤x ∧ x<f (i+1) := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h : x<f k
    · obtain ⟨i,hi,h1,h2⟩ := ih h
      exact ⟨i,by omega,h1,h2⟩
    · exact ⟨k,by omega,by omega,hk⟩

theorem cut_unique (n k x : Nat) (hk : 0<k) (hn : k*k≤n) (hx : x<n) :
    ∃ i, i<k ∧ cut n k i≤x ∧ x<cut n k (i+1) ∧
      ∀ j, j<k → cut n k j≤x → x<cut n k (j+1) → i=j := by
  have hx' : x<cut n k k := by rw [cut_end n k hk hn]; exact hx
  obtain ⟨i,hi,h1,h2⟩ := interval_exists (cut n k) x (cut_zero n k) hx'
  refine ⟨i,hi,h1,h2,?_⟩
  intro j hj h3 h4
  by_cases he : i=j
  · exact he
  · rcases Nat.lt_or_gt_of_ne he with hlt | hgt
    · have hm := cut_mono n k (i+1) j (by omega) (by omega)
      omega
    · have hm := cut_mono n k (j+1) i (by omega) (by omega)
      omega

-- A second normalization of the author's strip-band inequalities: use s=floor(n/p).
def stripCount (t j : Nat) : Nat := j*t^3
def width (n t j i : Nat) : Nat := len n (stripCount t j) i
def rows (n t j i : Nat) : Nat := width n t j i / t
def height (n t j i q : Nat) : Nat := len n (rows n t j i) q

theorem norm_band (n p j i : Nat) (hp : 0<p) (hj : 0<j)
    (hn : (j*p)*(j*p) ≤ n) (hi : i<j*p) :
    n/p ≤ j*len n (j*p) i + j*j*p ∧ j*len n (j*p) i ≤ n/p + j*j*p := by
  have h := len_scaled n (j*p) i (Nat.mul_pos hj hp) hn hi
  have hd := Nat.div_add_mod n p
  have hr := Nat.mod_lt n hp
  have hs : (n/p)*p ≤ n := by grind
  have htop : n < (n/p+1)*p := by
    rw [Nat.add_mul, Nat.one_mul]
    rw [Nat.mul_comm p (n/p)] at hd
    omega
  have hnorm1 : (j*p)*len n (j*p) i + (j*p)*(j*p) =
      (j*len n (j*p) i + j*j*p)*p := by grind
  have hnorm2 : (j*p)*len n (j*p) i = (j*len n (j*p) i)*p := by grind
  have hnorm3 : (j*p)*(j*p) = (j*j*p)*p := by grind
  constructor
  · apply Nat.le_of_mul_le_mul_right ?_ hp
    rw [← hnorm1]
    exact Nat.le_trans hs h.1
  · have hu : (j*len n (j*p) i)*p < (n/p+1+j*j*p)*p := by
      rw [← hnorm2, Nat.add_mul, ← hnorm3]
      omega
    have := Nat.lt_of_mul_lt_mul_right hu
    omega

theorem p_domain (n t j : Nat) (ht : 0<t) (hj : 1≤j ∧ j≤3) (hn : 100*t^6 ≤ n) :
    0<stripCount t j ∧ stripCount t j*stripCount t j < n := by
  have hp : 0<t^3 := Nat.pow_pos ht
  have hk : stripCount t j≤3*t^3 := Nat.mul_le_mul_right _ hj.2
  have hsq := Nat.mul_le_mul hk hk
  have hs : (3*t^3)*(3*t^3)=9*t^6 := by grind
  rw [hs] at hsq
  have ht6 : 0<t^6 := Nat.pow_pos ht
  exact ⟨Nat.mul_pos (by omega) hp, by omega⟩

theorem s_bounds (n t : Nat) (ht : 0<t) (hn : 100*t^6≤n ∧ n≤200*t^6) :
    100*t^3≤n/(t^3) ∧ n/(t^3)≤200*t^3 := by
  have hp : 0<t^3 := Nat.pow_pos ht
  have h1 : (100*t^3)*t^3=100*t^6 := by grind
  have h2 : (200*t^3)*t^3=200*t^6 := by grind
  constructor
  · apply (Nat.le_div_iff_mul_le hp).2
    rw [h1]; exact hn.1
  · apply Nat.le_of_mul_le_mul_right ?_ hp
    rw [h2]
    exact Nat.le_trans (by simpa [Nat.mul_comm] using Nat.mul_div_le n (t^3)) hn.2

theorem strip_band (n t j i : Nat) (ht : 0<t) (hj : 1≤j ∧ j≤3)
    (hn : 100*t^6≤n ∧ n≤200*t^6) (hi : i<stripCount t j) :
    n/t^3≤j*width n t j i + j*j*t^3 ∧ j*width n t j i≤n/t^3+j*j*t^3 :=
  norm_band n (t^3) j i (Nat.pow_pos ht) (by omega) (Nat.le_of_lt (p_domain n t j ht hj hn.1).2) hi

theorem width_bounds (n t j i : Nat) (ht : 0<t) (hj : 1≤j ∧ j≤3)
    (hn : 100*t^6≤n ∧ n≤200*t^6) (hi : i<stripCount t j) :
    30*t^3≤width n t j i ∧ width n t j i≤204*t^3 := by
  have h := strip_band n t j i ht hj hn hi
  have hs := s_bounds n t ht hn
  generalize hw : width n t j i = w at h ⊢
  rcases (show j=1 ∨ j=2 ∨ j=3 by omega) with rfl|rfl|rfl <;> simp at h <;> omega

theorem width_groups (n t j k i i' : Nat) (ht : 0<t) (hj : 1≤j) (hk : k≤3)
    (hjk : j<k) (hn : 100*t^6≤n ∧ n≤200*t^6)
    (hi : i<stripCount t j) (hi' : i'<stripCount t k) : width n t k i'<width n t j i := by
  have h := strip_band n t j i ht (by omega) hn hi
  have h' := strip_band n t k i' ht (by omega) hn hi'
  have hs := s_bounds n t ht hn
  have hp : 0<t^3 := Nat.pow_pos ht
  generalize h1 : width n t j i = w at h ⊢
  generalize h2 : width n t k i' = v at h' ⊢
  rcases (show (j=1∧k=2) ∨ (j=1∧k=3) ∨ (j=2∧k=3) by omega) with ⟨rfl,rfl⟩|⟨rfl,rfl⟩|⟨rfl,rfl⟩ <;> simp at h h' <;> omega

theorem row_bounds (n t j i : Nat) (ht : 0<t) (hj : 1≤j ∧ j≤3)
    (hn : 100*t^6≤n ∧ n≤200*t^6) (hi : i<stripCount t j) :
    30*t^2≤rows n t j i ∧ rows n t j i≤204*t^2 := by
  have hw := width_bounds n t j i ht hj hn hi
  unfold rows
  constructor
  · apply (Nat.le_div_iff_mul_le ht).2
    have he : 30*t^2*t=30*t^3 := by grind
    rw [he]; exact hw.1
  · apply Nat.le_of_mul_le_mul_right ?_ ht
    have he : 204*t^2*t=204*t^3 := by grind
    rw [he]
    exact Nat.le_trans (by simpa [Nat.mul_comm] using Nat.mul_div_le (width n t j i) t) hw.2

theorem row_domain (n t j i : Nat) (ht : 1000≤t) (hj : 1≤j ∧ j≤3)
    (hn : 100*t^6≤n ∧ n≤200*t^6) (hi : i<stripCount t j) :
    0<rows n t j i ∧ rows n t j i*rows n t j i<n := by
  have h := row_bounds n t j i (by omega) hj hn hi
  have hsq := Nat.mul_le_mul h.2 h.2
  have he : (204*t^2)*(204*t^2)=41616*t^4 := by grind
  rw [he] at hsq
  have hp2 : 0<t^2 := Nat.pow_pos (by omega)
  have hp4 : 0<t^4 := Nat.pow_pos (by omega)
  have hlarge := Nat.pow_le_pow_left ht 2
  have hlarge' : 41616 < 100*t^2 := by omega
  have hm := Nat.mul_lt_mul_of_pos_right hlarge' hp4
  have hm' : 100*t^2*t^4=100*t^6 := by grind
  rw [hm'] at hm
  exact ⟨by omega, by omega⟩

theorem height_bounds (n t j i q : Nat) (ht : 1000≤t) (hj : 1≤j ∧ j≤3)
    (hn : 100*t^6≤n ∧ n≤200*t^6) (hi : i<stripCount t j)
    (hq : q<rows n t j i) : 204*t^3<height n t j i q ∧ height n t j i q≤8*t^4 := by
  have hl := row_bounds n t j i (by omega) hj hn hi
  have hd := row_domain n t j i ht hj hn hi
  have hs := len_scaled n (rows n t j i) q hd.1 (Nat.le_of_lt hd.2) hq
  change n≤rows n t j i*height n t j i q+rows n t j i*rows n t j i ∧
    rows n t j i*height n t j i q≤n+rows n t j i*rows n t j i at hs
  generalize h1 : rows n t j i = l at hl hd hs
  generalize h2 : height n t j i q = h at hs ⊢
  have hp4 : 0<t^4 := Nat.pow_pos (by omega)
  have hp2 : 0<t^2 := Nat.pow_pos (by omega)
  have hsq := Nat.mul_le_mul hl.2 hl.2
  have he : (204*t^2)*(204*t^2)=41616*t^4 := by grind
  rw [he] at hsq
  have h1000 := Nat.mul_le_mul_right t ht
  have h1000' : 1000*t≤t^2 := by grind
  have h1000'' : 100000*t≤100*t^2 := by
    have hm := Nat.mul_le_mul_left 100 h1000'
    omega
  have hstrong : 41616*(t+1)<100*t^2 := by omega
  have hstrong' := Nat.mul_lt_mul_of_pos_right hstrong hp4
  have e1 : 41616*(t+1)*t^4=41616*t^5+41616*t^4 := by grind
  have e2 : 100*t^2*t^4=100*t^6 := by grind
  rw [e1,e2] at hstrong'
  have hlarge := Nat.pow_le_pow_left ht 2
  have hweak : 41616≤40*t^2 := by omega
  have hweak' := Nat.mul_le_mul_right (t^4) hweak
  have e3 : 40*t^2*t^4=40*t^6 := by grind
  rw [e3] at hweak'
  constructor
  · by_cases hh : h≤204*t^3
    · have hm := Nat.mul_le_mul hl.2 hh
      have e4 : (204*t^2)*(204*t^3)=41616*t^5 := by grind
      rw [e4] at hm
      omega
    · omega
  · by_cases hh : 8*t^4<h
    · have hmul := Nat.mul_lt_mul_of_pos_left hh (show 0<30*t^2 by omega)
      have hmul2 := Nat.mul_le_mul_right h hl.1
      have e4 : (30*t^2)*(8*t^4)=240*t^6 := by grind
      rw [e4] at hmul
      omega
    · omega

theorem area_bounds (n t j i q : Nat) (ht : 1000≤t) (hj : 1≤j ∧ j≤3)
    (hn : 100*t^6≤n ∧ n≤200*t^6) (hi : i<stripCount t j)
    (hq : q<rows n t j i) :
    n*t≤width n t j i*height n t j i q + 42000*t^5 ∧
    width n t j i*height n t j i q≤n*t+42000*t^5 := by
  have hl := row_bounds n t j i (by omega) hj hn hi
  have hd := row_domain n t j i ht hj hn hi
  have hh := height_bounds n t j i q ht hj hn hi hq
  have hs := len_scaled n (rows n t j i) q hd.1 (Nat.le_of_lt hd.2) hq
  change n≤rows n t j i*height n t j i q+rows n t j i*rows n t j i ∧
    rows n t j i*height n t j i q≤n+rows n t j i*rows n t j i at hs
  let r := width n t j i % t
  have hr : r<t := Nat.mod_lt _ (by omega)
  have hdiv : t*rows n t j i+r=width n t j i := Nat.div_add_mod _ _
  generalize h1 : rows n t j i = l at hl hd hs hdiv
  generalize h2 : height n t j i q = h at hh hs ⊢
  generalize h3 : width n t j i = w at hdiv ⊢
  have hsq := Nat.mul_le_mul hl.2 hl.2
  have he : (204*t^2)*(204*t^2)=41616*t^4 := by grind
  rw [he] at hsq
  have hlo := Nat.mul_le_mul_left t hs.1
  have hhi := Nat.mul_le_mul_left t hs.2
  rw [Nat.mul_add] at hlo hhi
  have hsq' := Nat.mul_le_mul_left t hsq
  have e1 : t*(41616*t^4)=41616*t^5 := by grind
  rw [e1] at hsq'
  have hrh := Nat.mul_le_mul (Nat.le_of_lt hr) hh.2
  have e2 : t*(8*t^4)=8*t^5 := by grind
  rw [e2] at hrh
  have e3 : w*h=t*(l*h)+r*h := by rw [←hdiv]; grind
  rw [e3]
  have e4 : t*n=n*t := Nat.mul_comm t n
  rw [e4] at hlo hhi
  omega

-- A concrete indexing of the finite packing, not just scalar inequalities.
def valid (n t j i q : Nat) : Prop :=
  (1≤j ∧ j≤3) ∧ i<stripCount t j ∧ q<rows n t j i
def x0 (n t j i : Nat) : Nat := cut n (stripCount t j) i
def y0 (n t j i q : Nat) : Nat := cut n (rows n t j i) q
def inside (n t j i q x y : Nat) : Prop :=
  x0 n t j i≤x ∧ x<x0 n t j i+width n t j i ∧
  y0 n t j i q≤y ∧ y<y0 n t j i q+height n t j i q

theorem inside_cuts (n t j i q x y : Nat) : inside n t j i q x y ↔
    cut n (stripCount t j) i≤x ∧ x<cut n (stripCount t j) (i+1) ∧
    cut n (rows n t j i) q≤y ∧ y<cut n (rows n t j i) (q+1) := by
  unfold inside x0 y0 width height
  rw [cut_succ n (stripCount t j) i, cut_succ n (rows n t j i) q]

theorem packed_unique (n t j x y : Nat) (ht : 1000≤t) (hj : 1≤j ∧ j≤3)
    (hn : 100*t^6≤n ∧ n≤200*t^6) (hx : x<n) (hy : y<n) :
    ∃ i q, valid n t j i q ∧ inside n t j i q x y ∧
      ∀ i' q', valid n t j i' q' → inside n t j i' q' x y → i=i' ∧ q=q' := by
  have hd := p_domain n t j (by omega) hj hn.1
  obtain ⟨i,hi,hx0,hx1,hu⟩ := cut_unique n (stripCount t j) x hd.1 (Nat.le_of_lt hd.2) hx
  have hr := row_domain n t j i ht hj hn hi
  obtain ⟨q,hq,hy0,hy1,hv⟩ := cut_unique n (rows n t j i) y hr.1 (Nat.le_of_lt hr.2) hy
  refine ⟨i,q,⟨hj,hi,hq⟩,(inside_cuts n t j i q x y).2 ⟨hx0,hx1,hy0,hy1⟩,?_⟩
  intro i' q' hv' hinside
  obtain ⟨hx0',hx1',hy0',hy1'⟩ := (inside_cuts n t j i' q' x y).1 hinside
  have he := hu i' hv'.2.1 hx0' hx1'
  subst i'
  exact ⟨rfl,hv q' hv'.2.2 hy0' hy1'⟩

theorem piece_bounds (n t j i q : Nat) (ht : 1000≤t)
    (hn : 100*t^6≤n ∧ n≤200*t^6) (hv : valid n t j i q) :
    0<width n t j i ∧ width n t j i<height n t j i q ∧
    x0 n t j i+width n t j i≤n ∧ y0 n t j i q+height n t j i q≤n := by
  have hw := width_bounds n t j i (by omega) hv.1 hn hv.2.1
  have hh := height_bounds n t j i q ht hv.1 hn hv.2.1 hv.2.2
  have hp := p_domain n t j (by omega) hv.1 hn.1
  have hr := row_domain n t j i ht hv.1 hn hv.2.1
  have hp3 : 0<t^3 := Nat.pow_pos (by omega)
  have hi := hv.2.1
  have hq := hv.2.2
  refine ⟨by omega,by omega,?_,?_⟩
  · unfold x0 width
    rw [←cut_succ]
    calc
      cut n (stripCount t j) (i+1) ≤ cut n (stripCount t j) (stripCount t j) := cut_mono _ _ _ _ (by omega) (by omega)
      _ = n := cut_end _ _ hp.1 (Nat.le_of_lt hp.2)
  · unfold y0 height
    rw [←cut_succ]
    calc
      cut n (rows n t j i) (q+1) ≤ cut n (rows n t j i) (rows n t j i) := cut_mono _ _ _ _ (by omega) (by omega)
      _ = n := cut_end _ _ hr.1 (Nat.le_of_lt hr.2)

theorem len_inj (n k i i' : Nat) (he : len n k i=len n k i') : i=i' := by
  by_cases h : i=i'
  · exact h
  · rcases Nat.lt_or_gt_of_ne h with hlt | hgt
    · have h' := len_strict n k i i' hlt
      omega
    · have h' := len_strict n k i' i hgt
      omega

theorem shape_injective (n t j i q k i' q' : Nat) (ht : 1000≤t)
    (hn : 100*t^6≤n ∧ n≤200*t^6) (hv : valid n t j i q) (hv' : valid n t k i' q')
    (he : width n t j i=width n t k i') (hf : height n t j i q=height n t k i' q') :
    j=k ∧ i=i' ∧ q=q' := by
  have hjk : j=k := by
    by_cases h : j=k
    · exact h
    · rcases Nat.lt_or_gt_of_ne h with hlt|hgt
      · have h' := width_groups n t j k i i' (by omega) hv.1.1 hv'.1.2 hlt hn hv.2.1 hv'.2.1
        omega
      · have h' := width_groups n t k j i' i (by omega) hv'.1.1 hv.1.2 hgt hn hv'.2.1 hv.2.1
        omega
  subst k
  have hii : i=i' := len_inj _ _ _ _ he
  subst i'
  exact ⟨rfl,rfl,len_inj _ _ _ _ hf⟩

def area (n t j i q : Nat) : Nat := 2*width n t j i*height n t j i q

theorem defect_bound (n t j i q k i' q' : Nat) (ht : 1000≤t)
    (hn : 100*t^6≤n ∧ n≤200*t^6) (hv : valid n t j i q) (hv' : valid n t k i' q') :
    area n t j i q ≤ area n t k i' q'+168000*t^5 := by
  have h := area_bounds n t j i q ht hv.1 hn hv.2.1 hv.2.2
  have h' := area_bounds n t k i' q' ht hv'.1 hn hv'.2.1 hv'.2.2
  unfold area
  have he : 2*width n t j i*height n t j i q=2*(width n t j i*height n t j i q) := by grind
  have he' : 2*width n t k i'*height n t k i' q'=2*(width n t k i'*height n t k i' q') := by grind
  rw [he,he']
  omega

theorem adjacent_windows (t : Nat) (ht : 1000≤t) : 100*(t+1)^6≤200*t^6 := by
  have h : 1000*(t+1)≤1001*t := by omega
  have hp := Nat.pow_le_pow_left h 6
  rw [Nat.mul_pow, Nat.mul_pow] at hp
  have hc : 1001^6≤2*1000^6 := by decide
  have hm := Nat.mul_le_mul_right (t^6) hc
  have he : (2*1000^6)*t^6=1000^6*(2*t^6) := by grind
  rw [he] at hm
  have hh := Nat.le_of_mul_le_mul_left (Nat.le_trans hp hm) (show 0<1000^6 by decide)
  have := Nat.mul_le_mul_left 100 hh
  omega

theorem window_cover (n : Nat) (hn : 100*1000^6≤n) :
    ∃ t, 1000≤t ∧ 100*t^6≤n ∧ n≤200*t^6 := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : 100*1000^6≤n
    · obtain ⟨t,ht,hl,hu⟩ := ih h
      by_cases hstay : n+1≤200*t^6
      · exact ⟨t,ht,by omega,hstay⟩
      · have hadj := adjacent_windows t ht
        have hp : t^6<(t+1)^6 := Nat.pow_lt_pow_left (by omega) (by decide)
        exact ⟨t+1,by omega,by omega,by omega⟩
    · exact ⟨1000,by decide,by omega,by omega⟩

theorem at_least_two (n t : Nat) (ht : 1000≤t)
    (hn : 100*t^6≤n ∧ n≤200*t^6) : valid n t 1 0 0 ∧ valid n t 2 0 0 := by
  constructor
  · have hp := p_domain n t 1 (by omega) (by decide) hn.1
    have hr := row_domain n t 1 0 ht (by decide) hn hp.1
    exact ⟨by decide,hp.1,hr.1⟩
  · have hp := p_domain n t 2 (by omega) (by decide) hn.1
    have hr := row_domain n t 2 0 ht (by decide) hn hp.1
    exact ⟨by decide,hp.1,hr.1⟩

-- Complete all-large-n discrete construction on three copies of [0,n)^2.
-- The numerical defect bound is in natural units (two triangles per cell).
-- The sixth-power bound expresses O(n^(5/6)) without real analysis.
theorem all_large_n (n : Nat) (hn : 100*1000^6≤n) :
    ∃ t, 1000≤t ∧ 100*t^6≤n ∧ n≤200*t^6 ∧
      (t^5)^6≤n^5 ∧
      (valid n t 1 0 0 ∧ valid n t 2 0 0) ∧
      (∀ j x y, (1≤j ∧ j≤3) → x<n → y<n →
        ∃ i q, valid n t j i q ∧ inside n t j i q x y ∧
          ∀ i' q', valid n t j i' q' → inside n t j i' q' x y → i=i' ∧ q=q') ∧
      (∀ j i q, valid n t j i q → 0<width n t j i ∧ width n t j i<height n t j i q ∧
        x0 n t j i+width n t j i≤n ∧ y0 n t j i q+height n t j i q≤n) ∧
      (∀ j i q k i' q', valid n t j i q → valid n t k i' q' →
        width n t j i=width n t k i' → height n t j i q=height n t k i' q' →
        j=k ∧ i=i' ∧ q=q') ∧
      (∀ j i q k i' q', valid n t j i q → valid n t k i' q' →
        area n t j i q≤area n t k i' q'+168000*t^5) := by
  obtain ⟨t,ht,hl,hu⟩ := window_cover n hn
  refine ⟨t,ht,hl,hu,?_,at_least_two n t ht ⟨hl,hu⟩,?_,?_,?_,?_⟩
  · have hp : t^6≤n := by omega
    have he : (t^5)^6=(t^6)^5 := by grind
    rw [he]
    exact Nat.pow_le_pow_left hp 5
  · intro j x y hj hx hy
    exact packed_unique n t j x y ht hj ⟨hl,hu⟩ hx hy
  · intro j i q hv
    exact piece_bounds n t j i q ht ⟨hl,hu⟩ hv
  · intro j i q k i' q' hv hv' he hf
    exact shape_injective n t j i q k i' q' ht ⟨hl,hu⟩ hv hv' he hf
  · intro j i q k i' q' hv hv'
    exact defect_bound n t j i q k i' q' ht ⟨hl,hu⟩ hv hv'

#print axioms len_scaled
#print axioms cut_end
#print axioms cut_unique
#print axioms width_groups
#print axioms height_bounds
#print axioms area_bounds
#print axioms packed_unique
#print axioms shape_injective
#print axioms defect_bound
#print axioms window_cover
#print axioms all_large_n
end Roldan103Agent113
