import Std

namespace WeightedV104

def Concave (f : Nat → Int) : Prop :=
  ∀ n : Nat, f n + f (n+2) ≤ 2*f (n+1)

def Convex (f : Nat → Int) : Prop :=
  ∀ n : Nat, 2*f (n+1) ≤ f n + f (n+2)

theorem concave_min (f g : Nat → Int) (hf : Concave f) (hg : Concave g) :
    Concave (fun n => min (f n) (g n)) := by
  intro n
  dsimp
  have hf' := hf n
  have hg' := hg n
  have h0f := Int.min_le_left (f n) (g n)
  have h0g := Int.min_le_right (f n) (g n)
  have h2f := Int.min_le_left (f (n+2)) (g (n+2))
  have h2g := Int.min_le_right (f (n+2)) (g (n+2))
  rcases Int.le_total (f (n+1)) (g (n+1)) with h | h
  · rw [Int.min_eq_left h]; omega
  · rw [Int.min_eq_right h]; omega

theorem concave_add (f g : Nat → Int) (hf : Concave f) (hg : Concave g) :
    Concave (fun n => f n + g n) := by
  intro n; dsimp; have := hf n; have := hg n; omega

theorem concave_cap (c : Int) : Concave (fun n => min ((n : Int)) c) := by
  apply concave_min
  · intro n; dsimp; omega
  · intro n; dsimp; omega

theorem concave_affine : Concave (fun n => 2 * (n : Int) + 1) := by
  intro n; dsimp; omega

theorem mixed_convex (W : Nat → Int) (D : Int) (h : Concave W) :
    Convex (fun n => 2*(n : Int)+1+D-W n) := by
  intro n; dsimp; have := h n; omega

-- A one-vertex extension raises both cardinality bounds by at most one.
def bound (t a m leaves : Int) : Int := max (t+(a+2)/2) (t+m+1) + leaves

theorem bound_extension (t a m m' leaves d : Int)
    (hm : m' ≤ m+1) (hd : 1 ≤ d) :
    bound t (a+1) m' (leaves-d) ≤ bound t a m leaves := by
  unfold bound
  have h1 := Int.le_max_left (t+(a+2)/2) (t+m+1)
  have h2 := Int.le_max_right (t+(a+2)/2) (t+m+1)
  rcases Int.le_total (t+(a+1+2)/2) (t+m'+1) with h | h
  · rw [Int.max_eq_right h]; omega
  · rw [Int.max_eq_left h]; omega

theorem full_cap_bound (t m leaves : Int) (hm : m ≤ t) :
    bound t (2*t+1) m leaves = 2*t+1+leaves := by
  unfold bound
  have h : t+m+1 ≤ t+(2*t+1+2)/2 := by omega
  rw [Int.max_eq_left h]; omega

theorem full_part_bound (t a leaves : Int) (ha : a ≤ 2*t+1) :
    bound t a t leaves = 2*t+1+leaves := by
  unfold bound
  have h : t+(a+2)/2 ≤ t+t+1 := by omega
  rw [Int.max_eq_right h]; omega

theorem small_part_dominated (t r a d saved : Int)
    (ha : t+1 ≤ a) (hs : a-r ≤ saved) :
    2*t+1+d-saved ≤ r+t+d := by omega

theorem slope_mono (f : Nat → Int) (h : Convex f) (a d : Nat) :
    f (a+1) - f a ≤ f (a+d+1) - f (a+d) := by
  induction d with
  | zero => simp
  | succ d ih =>
    have h' := h (a+d)
    change f (a+1) - f a ≤ f (a+d+2) - f (a+d+1)
    omega

theorem slope_mono_le (f : Nat → Int) (h : Convex f) (a b : Nat) (hab : a ≤ b) :
    f (a+1)-f a ≤ f (b+1)-f b := by
  have he : a+(b-a)=b := by omega
  have hh := slope_mono f h a (b-a)
  rw [he] at hh
  exact hh

def profile (B : Int) (f : Nat → Int) (n : Nat) : Int := min ((n : Int)+B) (f n)

theorem drop_mixed (B : Int) (f : Nat → Int) (n : Nat)
    (hd : profile B f (n+1) < profile B f n) :
    f (n+1) < f n ∧ f (n+1) < ((n+1 : Nat) : Int)+B := by
  unfold profile at hd
  have hL := Int.min_le_left ((n : Int)+B) (f n)
  have hF := Int.min_le_right ((n : Int)+B) (f n)
  rcases Int.le_total (((n+1 : Nat) : Int)+B) (f (n+1)) with h | h
  · rw [Int.min_eq_left h] at hd; omega
  · rw [Int.min_eq_right h] at hd; omega

theorem nonincrease_until (f : Nat → Int) (h : Convex f) (a d b : Nat)
    (hab : a+d ≤ b) (hb : f (b+1) < f b) : f (a+d) ≤ f a := by
  induction d with
  | zero => simp
  | succ d ih =>
    have h0 : a+d ≤ b := by omega
    have h1 := ih h0
    have h2 := slope_mono_le f h (a+d) b h0
    change f (a+d+1) ≤ f a
    omega

theorem no_separated_drops (B : Int) (f : Nat → Int) (h : Convex f)
    (a j b : Nat) (haj : a < j) (hjb : j < b)
    (ha : profile B f (a+1) < profile B f a)
    (hb : profile B f (b+1) < profile B f b) :
    profile B f (j+1) ≤ profile B f j := by
  have hA := drop_mixed B f a ha
  have hB := drop_mixed B f b hb
  have h0 : a+1+(j-(a+1))=j := by omega
  have h1 := nonincrease_until f h (a+1) (j-(a+1)) b (by omega) hB.1
  rw [h0] at h1
  have h2 := slope_mono_le f h j b (by omega)
  have h3 : f j ≤ (j : Int)+B := by omega
  have h4 : f (j+1) ≤ ((j+1 : Nat) : Int)+B := by omega
  unfold profile
  rw [Int.min_eq_right h3, Int.min_eq_right h4]
  omega

theorem two_peaks_impossible (B : Int) (f : Nat → Int) (h : Convex f)
    (a b : Nat) (hab : a < b)
    (ha : profile B f (a+1) < profile B f a)
    (hb : profile B f (b+1) < profile B f b)
    (hup : profile B f (b-1) < profile B f b) : False := by
  by_cases he : b=a+1
  · have he' : b-1=a := by omega
    rw [he', he] at hup
    omega
  · have hj : a < b-1 := by omega
    have hk : b-1 < b := by omega
    have h' := no_separated_drops B f h a (b-1) b hj hk ha hb
    have he' : b-1+1=b := by omega
    rw [he'] at h'
    omega

#print axioms concave_min
#print axioms concave_add
#print axioms concave_cap
#print axioms concave_affine
#print axioms mixed_convex
#print axioms bound_extension
#print axioms full_cap_bound
#print axioms full_part_bound
#print axioms small_part_dominated
#print axioms slope_mono
#print axioms slope_mono_le
#print axioms drop_mixed
#print axioms nonincrease_until
#print axioms no_separated_drops
#print axioms two_peaks_impossible

end WeightedV104
