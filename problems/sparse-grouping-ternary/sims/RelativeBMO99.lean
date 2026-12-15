import Std

namespace RelativeBMO99

-- All numbers are exact rationals. The binary tree represents a dyadic
-- subdivision of a finite interval; each child has at least one third of
-- the parent's number of entries.
inductive Tree where
  | leaf (x : Rat)
  | fork (l r : Tree)
  deriving Repr

namespace Tree

def weight : Tree → Rat
  | leaf _ => 1
  | fork l r => l.weight + r.weight

def total : Tree → Rat
  | leaf x => x
  | fork l r => l.total + r.total

def mean (t : Tree) : Rat := t.total / t.weight

def dev : Tree → Rat → Rat
  | leaf x, u => (x-u).abs
  | fork l r, u => l.dev u + r.dev u

def sqdev : Tree → Rat → Rat
  | leaf x, u => (x-u)^2
  | fork l r, u => l.sqdev u + r.sqdev u

def regular : Tree → Prop
  | leaf x => 0 < x
  | fork l r => l.regular ∧ r.regular ∧ l.weight+r.weight ≤ 3*l.weight ∧ l.weight+r.weight ≤ 3*r.weight

def oscillation (a : Rat) : Tree → Prop
  | leaf _ => True
  | fork l r =>
      (fork l r).dev (fork l r).mean ≤ a*(fork l r).weight*(fork l r).mean ∧
      oscillation a l ∧ oscillation a r

def bound (a : Rat) (t : Tree) : Prop := t.sqdev t.mean ≤ 64*a^2*t.weight*t.mean^2

def bounded (a : Rat) : Tree → Prop
  | leaf x => bound a (leaf x)
  | fork l r => bound a (fork l r) ∧ bounded a l ∧ bounded a r

theorem nn_mul {x y : Rat} (hx : 0 ≤ x) (hy : 0 ≤ y) : 0 ≤ x*y := by
  have h := Rat.mul_le_mul_of_nonneg_left hy hx
  simpa using h

theorem sqnn (x : Rat) : 0 ≤ x^2 := by
  by_cases hx : 0 ≤ x
  · simpa [Rat.pow_succ] using nn_mul hx hx
  · have hn : 0 ≤ -x := by grind
    have h := nn_mul hn hn
    grind [Rat.pow_succ]

theorem square_mono {x y : Rat} (hx : 0 ≤ x) (hxy : x ≤ y) : x^2 ≤ y^2 := by
  have hy : 0 ≤ y := Rat.le_trans hx hxy
  have h1 := Rat.mul_le_mul_of_nonneg_right hxy hx
  have h2 := Rat.mul_le_mul_of_nonneg_left hxy hy
  grind [Rat.pow_succ]

theorem abs_bounds (x : Rat) : -x.abs ≤ x ∧ x ≤ x.abs := by
  by_cases hx : 0 ≤ x
  · rw [Rat.abs_of_nonneg hx]; grind
  · have h : x ≤ 0 := by grind
    rw [Rat.abs_of_nonpos h]; grind

theorem abs_le_of_bounds {x b : Rat} (hl : -b ≤ x) (hu : x ≤ b) : x.abs ≤ b := by
  by_cases hx : 0 ≤ x
  · rwa [Rat.abs_of_nonneg hx]
  · have h : x ≤ 0 := by grind
    rw [Rat.abs_of_nonpos h]; grind

theorem abs_sq (x : Rat) : x.abs^2=x^2 := by
  by_cases hx : 0 ≤ x
  · rw [Rat.abs_of_nonneg hx]
  · have h : x ≤ 0 := by grind
    rw [Rat.abs_of_nonpos h]; grind [Rat.pow_succ]

theorem weight_pos (t : Tree) : 0 < t.weight := by
  induction t with
  | leaf x => simp [weight]; decide
  | fork l r hl hr => simp only [weight]; grind

theorem total_pos (t : Tree) (h : t.regular) : 0 < t.total := by
  induction t with
  | leaf x => exact h
  | fork l r hl hr =>
    rcases h with ⟨h1,h2,_,_⟩
    have hp := hl h1; have hq := hr h2
    simp only [total]; grind

theorem mean_eq (t : Tree) : t.weight*t.mean=t.total := by
  have h := Rat.ne_of_gt (weight_pos t)
  unfold mean
  rw [Rat.mul_comm, Rat.div_mul_cancel h]

theorem mean_pos (t : Tree) (h : t.regular) : 0 < t.mean := by
  have ht := total_pos t h
  unfold mean
  exact (Rat.lt_div_iff (weight_pos t)).2 (by simpa using ht)

theorem dev_nn (t : Tree) (u : Rat) : 0 ≤ t.dev u := by
  induction t with
  | leaf x => exact Rat.abs_nonneg
  | fork l r hl hr => simp only [dev]; grind

-- Signed deviation is bounded by the sum of absolute deviations.
theorem signed_dev_bounds (t : Tree) (u : Rat) :
    -(t.dev u) ≤ t.total-t.weight*u ∧ t.total-t.weight*u ≤ t.dev u := by
  induction t with
  | leaf x => simpa [dev,total,weight] using abs_bounds (x-u)
  | fork l r hl hr => simp only [dev,total,weight]; grind

theorem mean_dev (t : Tree) (u : Rat) : t.weight*(t.mean-u).abs ≤ t.dev u := by
  have hw := weight_pos t
  have hm := mean_eq t
  obtain ⟨hl,hu⟩ := signed_dev_bounds t u
  by_cases h : 0 ≤ t.mean-u
  · rw [Rat.abs_of_nonneg h]; grind
  · rw [Rat.abs_of_nonpos (by grind : t.mean-u ≤ 0)]; grind

-- Parallel-axis identity for the unnormalised sum of squares.
theorem sqdev_shift (t : Tree) (u v : Rat) :
    t.sqdev u = t.sqdev v + 2*(v-u)*(t.total-t.weight*v) + t.weight*(v-u)^2 := by
  induction t with
  | leaf x => simp [sqdev,total,weight]; grind [Rat.pow_succ]
  | fork l r hl hr => simp only [sqdev,total,weight]; grind

theorem sqdev_center (t : Tree) (u : Rat) :
    t.sqdev u = t.sqdev t.mean + t.weight*(t.mean-u)^2 := by
  have h := sqdev_shift t u t.mean
  rw [mean_eq] at h
  grind

theorem bounded_self {a : Rat} {t : Tree} (h : bounded a t) : bound a t := by
  cases t with
  | leaf => exact h
  | fork l r => exact h.1

-- If the parent mean is within 4a of a fixed positive reference mean,
-- the local L1 condition and one-third balance bound either child by 8a.
private theorem child_near (a u v w W D E : Rat)
    (ha : 0 ≤ a) (ha' : a ≤ 1/32) (hu : 0 < u)
    (hw : 0 < w) (hb : W ≤ 3*w)
    (hnear : (v-u).abs ≤ 4*a*u)
    (hdev : w*(E-v).abs ≤ D) (hD : D ≤ a*W*v) (hv : 0 < v) :
    (E-u).abs ≤ 8*a*u := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hb (nn_mul ha (Rat.le_of_lt hv))
  have h2 : w*(E-v).abs ≤ w*(3*a*v) := by grind
  have h3 := Rat.le_of_mul_le_mul_left h2 hw
  obtain ⟨h4,h5⟩ := abs_bounds (v-u)
  obtain ⟨h6,h7⟩ := abs_bounds (E-v)
  have h8 : v ≤ (1+4*a)*u := by grind
  have h9 := Rat.mul_le_mul_of_nonneg_left h8 (by grind : 0 ≤ 3*a)
  have h10 := Rat.mul_le_mul_of_nonneg_right ha' (nn_mul ha (Rat.le_of_lt hu))
  have h11 : 3*a*v ≤ 4*a*u := by grind
  apply abs_le_of_bounds <;> grind

private theorem charge_bad (a u v w D V Q : Rat)
    (ha : 0 ≤ a) (ha' : a ≤ 1/32) (hu : 0 < u) (hv : 0 < v) (hw : 0 < w)
    (hnear : (v-u).abs ≤ 8*a*u) (hbad : 4*a*u < (v-u).abs)
    (hdev : w*(v-u).abs ≤ D)
    (hbound : V ≤ 64*a^2*w*v^2) (hshift : Q = V+w*(v-u)^2) :
    Q ≤ 16*a^2*w*u^2+48*a*u*D := by
  have hau := nn_mul ha (Rat.le_of_lt hu)
  have h8au : 0 ≤ 8*a*u := by grind
  have hab := abs_bounds (v-u)
  have h1 := Rat.mul_le_mul_of_nonneg_right ha' (Rat.le_of_lt hu)
  have h2 : v ≤ (5/4)*u := by grind
  have h3 := square_mono (Rat.le_of_lt hv) h2
  have h4 := Rat.mul_le_mul_of_nonneg_left h3 (nn_mul (nn_mul (by decide : (0:Rat) ≤ 64) (sqnn a)) (Rat.le_of_lt hw))
  have h5 := square_mono Rat.abs_nonneg hnear
  rw [abs_sq] at h5
  have h6 := Rat.mul_le_mul_of_nonneg_left h5 (Rat.le_of_lt hw)
  have h7 : Q ≤ 164*a^2*w*u^2 := by grind
  have h8 := Rat.mul_le_mul_of_nonneg_left (Rat.le_of_lt hbad) (Rat.le_of_lt hw)
  have h9 : 4*a*u*w ≤ D := by grind
  have h10 := Rat.mul_le_mul_of_nonneg_left h9 (by grind : 0 ≤ 48*a*u)
  have h11 := nn_mul (nn_mul (sqnn a) (Rat.le_of_lt hw)) (sqnn u)
  grind

private theorem charge_leaf (a u x : Rat) (ha : 0 ≤ a) (hu : 0 < u)
    (h : (x-u).abs ≤ 4*a*u) :
    (x-u)^2 ≤ 16*a^2*1*u^2+48*a*u*(x-u).abs := by
  have hs := square_mono Rat.abs_nonneg h
  rw [abs_sq] at hs
  have hd := nn_mul (nn_mul (by grind : 0 ≤ 48*a) (Rat.le_of_lt hu)) (Rat.abs_nonneg (x:=x-u))
  grind

-- The first-exit proof, expressed as a local charging inequality rather
-- than an explicitly constructed stopping frontier. A bad subtree uses
-- its inductive variance bound; a good internal node passes the charge
-- down to both children. No probabilistic axiom is used.
theorem charge (a : Rat) (ha : 0 ≤ a) (ha' : a ≤ 1/32) (u : Rat) (hu : 0 < u)
    (t : Tree) (hr : t.regular) (ho : oscillation a t) (hb : bounded a t)
    (hn : (t.mean-u).abs ≤ 8*a*u) :
    t.sqdev u ≤ 16*a^2*t.weight*u^2+48*a*u*t.dev u := by
  induction t with
  | leaf x =>
    by_cases hgood : ((leaf x).mean-u).abs ≤ 4*a*u
    · have he : (leaf x).mean = x := by
        have h := mean_eq (leaf x)
        simpa [weight,total] using h
      have h : (x-u).abs ≤ 4*a*u := by rwa [he] at hgood
      simpa [sqdev,weight,dev] using charge_leaf a u x ha hu h
    · have hbad : 4*a*u < ((leaf x).mean-u).abs := by grind
      exact charge_bad a u (leaf x).mean 1 ((leaf x).dev u) ((leaf x).sqdev (leaf x).mean) ((leaf x).sqdev u)
        ha ha' hu (mean_pos _ hr) (by decide) hn hbad (mean_dev _ _) (bounded_self hb) (sqdev_center _ _)
  | fork l r il ir =>
    let t := fork l r
    by_cases hg : (t.mean-u).abs ≤ 4*a*u
    · rcases hr with ⟨rl,rr,bl,br⟩
      rcases ho with ⟨od,ol,or⟩
      rcases hb with ⟨_,hl,hr'⟩
      have vl := mean_dev l t.mean
      have vr := mean_dev r t.mean
      have dl : l.weight*(l.mean-t.mean).abs ≤ t.dev t.mean := by
        have hd := dev_nn r t.mean
        simp only [t,dev] at *; grind
      have dr : r.weight*(r.mean-t.mean).abs ≤ t.dev t.mean := by
        have hd := dev_nn l t.mean
        simp only [t,dev] at *; grind
      have hp := mean_pos t (show t.regular from ⟨rl,rr,bl,br⟩)
      have nl := child_near a u t.mean l.weight t.weight (t.dev t.mean) l.mean ha ha' hu (weight_pos l) bl hg dl od hp
      have nr := child_near a u t.mean r.weight t.weight (t.dev t.mean) r.mean ha ha' hu (weight_pos r) br hg dr od hp
      have ql := il rl ol hl nl
      have qr := ir rr or hr' nr
      simp only [sqdev,weight,dev]; grind
    · have hbad : 4*a*u < (t.mean-u).abs := by grind
      exact charge_bad a u t.mean t.weight (t.dev u) (t.sqdev t.mean) (t.sqdev u)
        ha ha' hu (mean_pos _ hr) (weight_pos _) hn hbad (mean_dev _ _) (bounded_self hb) (sqdev_center _ _)

-- Universal finite relative BMO-to-variance bound for balanced trees.
theorem relative_variance_all (a : Rat) (ha : 0 ≤ a) (ha' : a ≤ 1/32) (t : Tree)
    (hr : t.regular) (ho : oscillation a t) : bounded a t := by
  induction t with
  | leaf x =>
    unfold bounded bound
    simp [sqdev,mean,total,weight]
    have h := nn_mul (sqnn a) (sqnn x)
    grind
  | fork l r il ir =>
    let t := fork l r
    rcases hr with ⟨rl,rr,bl,br⟩
    rcases ho with ⟨od,ol,or⟩
    have hl := il rl ol
    have hr' := ir rr or
    refine ⟨?_,hl,hr'⟩
    have hp := mean_pos t (show t.regular from ⟨rl,rr,bl,br⟩)
    have hg : (t.mean-t.mean).abs ≤ 4*a*t.mean := by
      have h := nn_mul ha (Rat.le_of_lt hp)
      simp; grind
    have dl : l.weight*(l.mean-t.mean).abs ≤ t.dev t.mean := by
      have hv := mean_dev l t.mean
      have hd := dev_nn r t.mean
      simp only [t,dev] at *; grind
    have dr : r.weight*(r.mean-t.mean).abs ≤ t.dev t.mean := by
      have hv := mean_dev r t.mean
      have hd := dev_nn l t.mean
      simp only [t,dev] at *; grind
    have nl := child_near a t.mean t.mean l.weight t.weight (t.dev t.mean) l.mean ha ha' hp (weight_pos l) bl hg dl od hp
    have nr := child_near a t.mean t.mean r.weight t.weight (t.dev t.mean) r.mean ha ha' hp (weight_pos r) br hg dr od hp
    have ql := charge a ha ha' t.mean hp l rl ol hl nl
    have qr := charge a ha ha' t.mean hp r rr or hr' nr
    have hs : t.sqdev t.mean ≤ 16*a^2*t.weight*t.mean^2+48*a*t.mean*t.dev t.mean := by
      simp only [t,sqdev,weight,dev]; grind
    have hd := Rat.mul_le_mul_of_nonneg_left od (nn_mul (by grind : 0 ≤ 48*a) (Rat.le_of_lt hp))
    unfold bound
    change t.sqdev t.mean ≤ 64*a^2*t.weight*t.mean^2
    grind

theorem relative_variance (a : Rat) (ha : 0 ≤ a) (ha' : a ≤ 1/32) (t : Tree)
    (hr : t.regular) (ho : oscillation a t) : t.sqdev t.mean ≤ 64*a^2*t.weight*t.mean^2 :=
  bounded_self (relative_variance_all a ha ha' t hr ho)

end Tree

/-- Finite interval sum, with no Mathlib dependence. -/
def isum (f : Nat → Rat) (h : Nat) : Nat → Rat
  | 0 => 0
  | k+1 => isum f h k + f (h+k)

theorem isum_add (f : Nat → Rat) (h k l : Nat) :
    isum f h (k+l) = isum f h k + isum f (h+k) l := by
  induction l with
  | zero => simp [isum,Rat.add_zero]
  | succ l ih =>
    rw [show k+(l+1)=k+l+1 by omega, isum, isum, ih]
    rw [Nat.add_assoc]
    grind

/-- Recursively bisect a nonempty interval into almost equal halves.
    The zero-length branch is never used in the theorem. -/
def balancedTree (f : Nat → Rat) (h n : Nat) : Tree :=
  if n≤1 then Tree.leaf (f h)
  else Tree.fork (balancedTree f h (n/2)) (balancedTree f (h+n/2) (n-n/2))
termination_by n
decreasing_by all_goals omega

theorem balanced_aggregates (f : Nat → Rat) (h n : Nat) (hn : 0<n) :
    (balancedTree f h n).weight = (n:Rat) ∧
    (balancedTree f h n).total = isum f h n ∧
    (∀ u, (balancedTree f h n).dev u = isum (fun i => (f i-u).abs) h n) ∧
    (∀ u, (balancedTree f h n).sqdev u = isum (fun i => (f i-u)^2) h n) := by
  fun_induction balancedTree f h n with
  | case1 h n hn' =>
    have he : n=1 := by omega
    subst n
    simp [Tree.weight,Tree.total,Tree.dev,Tree.sqdev,isum,Rat.zero_add]
  | case2 h n hn' il ir =>
    have h1 : 0<n/2 := by omega
    have h2 : 0<n-n/2 := by omega
    obtain ⟨wl,tl,dl,sl⟩ := il h1
    obtain ⟨wr,tr,dr,sr⟩ := ir h2
    simp only [Tree.weight,Tree.total,Tree.dev,Tree.sqdev,wl,wr,tl,tr,dl,dr,sl,sr]
    have he : n/2+(n-n/2)=n := by omega
    refine ⟨?_,?_,?_,?_⟩
    · exact (Rat.natCast_add (n/2) (n-n/2)).symm.trans (congrArg (fun x : Nat => (x:Rat)) he)
    · rw [← isum_add,he]
    · intro u; rw [← isum_add,he]
    · intro u; rw [← isum_add,he]

def intervalMean (f : Nat → Rat) (h n : Nat) : Rat := isum f h n / (n:Rat)

theorem balanced_mean (f : Nat → Rat) (h n : Nat) (hn : 0<n) :
    (balancedTree f h n).mean = intervalMean f h n := by
  obtain ⟨w,t,_,_⟩ := balanced_aggregates f h n hn
  simp [Tree.mean,intervalMean,w,t]

theorem balanced_valid (f : Nat → Rat) (N h n : Nat) (a : Rat)
    (hn : 0<n) (hN : h+n≤N) (hp : ∀ i, i<N → 0<f i)
    (ho : ∀ s k, 0<k → s+k≤N →
       isum (fun i => (f i-intervalMean f s k).abs) s k ≤ a*(k:Rat)*intervalMean f s k) :
    (balancedTree f h n).regular ∧ (balancedTree f h n).oscillation a := by
  fun_induction balancedTree f h n with
  | case1 h n hn' =>
    have he : n=1 := by omega
    subst n
    exact ⟨hp h (by omega), trivial⟩
  | case2 h n hn' il ir =>
    have h1 : 0<n/2 := by omega
    have h2 : 0<n-n/2 := by omega
    obtain ⟨rl,ol⟩ := il h1 (by omega)
    obtain ⟨rr,orr⟩ := ir h2 (by omega)
    have wl := (balanced_aggregates f h (n/2) h1).1
    have wr := (balanced_aggregates f (h+n/2) (n-n/2) h2).1
    have h3 : n/2+(n-n/2)≤3*(n/2) := by omega
    have h4 : n/2+(n-n/2)≤3*(n-n/2) := by omega
    have bl : (balancedTree f h (n/2)).weight + (balancedTree f (h+n/2) (n-n/2)).weight ≤ 3*(balancedTree f h (n/2)).weight := by
      rw [wl,wr]
      simpa only [Rat.natCast_add,Rat.natCast_mul,Rat.natCast_ofNat] using (Rat.natCast_le_natCast.mpr h3)
    have br : (balancedTree f h (n/2)).weight + (balancedTree f (h+n/2) (n-n/2)).weight ≤ 3*(balancedTree f (h+n/2) (n-n/2)).weight := by
      rw [wl,wr]
      simpa only [Rat.natCast_add,Rat.natCast_mul,Rat.natCast_ofNat] using (Rat.natCast_le_natCast.mpr h4)
    let t := balancedTree f h n
    have ht : t = Tree.fork (balancedTree f h (n/2)) (balancedTree f (h+n/2) (n-n/2)) := by
      change balancedTree f h n = _
      rw [balancedTree]
      simp only [ite_eq_right hn']
    obtain ⟨w,_,d,_⟩ := balanced_aggregates f h n hn
    have hm := balanced_mean f h n hn
    have hh := ho h n hn hN
    have osc : t.dev t.mean ≤ a*t.weight*t.mean := by
      change (balancedTree f h n).dev (balancedTree f h n).mean ≤ a*(balancedTree f h n).weight*(balancedTree f h n).mean
      rw [d,w,hm]
      exact hh
    rw [ht] at osc
    exact ⟨⟨rl,rr,bl,br⟩,⟨osc,ol,orr⟩⟩

/-- Finite relative mean oscillation on all contiguous subintervals implies
    the variance bound. This theorem uses the actual interval hypothesis,
    not an assumed stopping partition. -/
theorem finite_relative_variance (f : Nat → Rat) (n : Nat) (a : Rat)
    (hn : 0<n) (ha : 0≤a) (ha' : a≤1/32)
    (hp : ∀ i, i<n → 0<f i)
    (ho : ∀ s k, 0<k → s+k≤n →
       isum (fun i => (f i-intervalMean f s k).abs) s k ≤ a*(k:Rat)*intervalMean f s k) :
    isum (fun i => (f i-intervalMean f 0 n)^2) 0 n ≤ 64*a^2*(n:Rat)*(intervalMean f 0 n)^2 := by
  obtain ⟨r,o⟩ := balanced_valid f n 0 n a hn (by omega) hp ho
  have h := Tree.relative_variance a ha ha' (balancedTree f 0 n) r o
  obtain ⟨w,_,_,s⟩ := balanced_aggregates f 0 n hn
  rw [s,w,balanced_mean f 0 n hn] at h
  exact h


-- Elementary finite-sum calculus over Rat.
theorem isum_mono (f g : Nat → Rat) (h n : Nat)
    (H : ∀ i, h≤i → i<h+n → f i≤g i) : isum f h n≤isum g h n := by
  induction n with
  | zero => simp [isum]
  | succ n ih =>
    rw [isum,isum]
    have hp := ih (fun i hi hj => H i hi (by omega))
    have hq := H (h+n) (by omega) (by omega)
    grind

theorem isum_congr (f g : Nat → Rat) (h n : Nat)
    (H : ∀ i, h≤i → i<h+n → f i=g i) : isum f h n=isum g h n := by
  apply Rat.le_antisymm
  · exact isum_mono f g h n (fun i hi hj => by rw [H i hi hj]; grind)
  · exact isum_mono g f h n (fun i hi hj => by rw [H i hi hj]; grind)

theorem isum_const (c : Rat) (h n : Nat) : isum (fun _ => c) h n=(n:Rat)*c := by
  induction n with
  | zero => simp [isum,Rat.zero_mul]
  | succ n ih => rw [isum,ih,Rat.natCast_add]; grind

theorem isum_plus (f g : Nat → Rat) (h n : Nat) :
    isum (fun i => f i+g i) h n=isum f h n+isum g h n := by
  induction n with
  | zero => simp [isum,Rat.zero_add]
  | succ n ih => rw [isum,isum,isum,ih]; grind

theorem isum_mul (f : Nat → Rat) (c : Rat) (h n : Nat) :
    isum (fun i => c*f i) h n=c*isum f h n := by
  induction n with
  | zero => simp [isum,Rat.mul_zero]
  | succ n ih => rw [isum,isum,ih]; grind

theorem isum_sub (f g : Nat → Rat) (h n : Nat) :
    isum (fun i => f i-g i) h n=isum f h n-isum g h n := by
  induction n with
  | zero => simp [isum,Rat.sub_self]
  | succ n ih => rw [isum,isum,isum,ih]; grind

theorem isum_nn (f : Nat → Rat) (h n : Nat)
    (H : ∀ i, h≤i → i<h+n → 0≤f i) : 0≤isum f h n := by
  have hh := isum_mono (fun _ => 0) f h n H
  simpa [isum_const,Rat.mul_zero] using hh

theorem abs_isum (f : Nat → Rat) (h n : Nat) :
    (isum f h n).abs≤isum (fun i => (f i).abs) h n := by
  have hu := isum_mono f (fun i => (f i).abs) h n (fun i _ _ => (Tree.abs_bounds _).2)
  have hl := isum_mono (fun i => -((f i).abs)) f h n (fun i _ _ => (Tree.abs_bounds _).1)
  have he : isum (fun i => -((f i).abs)) h n = -isum (fun i => (f i).abs) h n := by
    have he := isum_mul (fun i => (f i).abs) (-1) h n
    simpa [Rat.neg_mul,Rat.one_mul] using he
  rw [he] at hl
  exact Tree.abs_le_of_bounds hl hu

def posPart (x : Rat) : Rat := if 0≤x then x else 0

theorem posPart_nn (x : Rat) : 0≤posPart x := by
  unfold posPart; split <;> grind

theorem posPart_ge (x : Rat) : x≤posPart x := by
  unfold posPart; split <;> grind

theorem posPart_diff (x : Rat) : posPart x-posPart (-x)=x := by
  unfold posPart; split <;> split <;> grind

theorem posPart_sum (x : Rat) : posPart x+posPart (-x)=x.abs := by
  by_cases h : 0≤x
  · rw [Rat.abs_of_nonneg h]
    unfold posPart; split <;> split <;> grind
  · rw [Rat.abs_of_nonpos (by grind : x≤0)]
    unfold posPart; split <;> split <;> grind

theorem interval_mean_eq (f : Nat → Rat) (h n : Nat) (hn : 0<n) :
    (n:Rat)*intervalMean f h n=isum f h n := by
  have hpos : (0:Rat)<(n:Rat) := by exact Rat.natCast_lt_natCast.mpr hn
  unfold intervalMean
  rw [Rat.mul_comm,Rat.div_mul_cancel (Rat.ne_of_gt hpos)]

-- The sums of positive and negative deviations from the mean coincide.
theorem deviation_balance (f : Nat → Rat) (h n : Nat) (hn : 0<n) :
    isum (fun i => posPart (f i-intervalMean f h n)) h n =
    isum (fun i => posPart (intervalMean f h n-f i)) h n := by
  let u := intervalMean f h n
  have hh := isum_sub (fun i => posPart (f i-u)) (fun i => posPart (u-f i)) h n
  have he : isum (fun i => posPart (f i-u)-posPart (u-f i)) h n = isum (fun i => f i-u) h n := by
    apply isum_congr; intro i _ _
    have h := posPart_diff (f i-u)
    rw [show -(f i-u)=u-f i by grind] at h
    exact h
  rw [he,isum_sub,isum_const] at hh
  have hu := interval_mean_eq f h n hn
  change (n:Rat)*u=isum f h n at hu
  grind

theorem deviation_abs (f : Nat → Rat) (h n : Nat) (hn : 0<n) :
    isum (fun i => (f i-intervalMean f h n).abs) h n =
    2*isum (fun i => posPart (intervalMean f h n-f i)) h n := by
  let u := intervalMean f h n
  have hh := isum_plus (fun i => posPart (f i-u)) (fun i => posPart (u-f i)) h n
  have he : isum (fun i => posPart (f i-u)+posPart (u-f i)) h n = isum (fun i => (f i-u).abs) h n := by
    apply isum_congr; intro i _ _
    have h := posPart_sum (f i-u)
    rw [show -(f i-u)=u-f i by grind] at h
    exact h
  rw [he] at hh
  have hb := deviation_balance f h n hn
  change isum (fun i => posPart (f i-u)) h n = isum (fun i => posPart (u-f i)) h n at hb
  grind

def light (f : Nat → Rat) (h n : Nat) (eta : Rat) (i : Nat) : Rat :=
    if f i<(1-eta)*intervalMean f h n then 1 else 0

-- A non-sparse grouping has fewer than eta*n light entries. This implies
-- the one-sided deficit bound and hence the 4*eta L1 bound.
theorem weak_deficit (f : Nat → Rat) (h n : Nat) (eta : Rat) (hn : 0<n)
    (he : 0≤eta) (_he' : eta≤1) (hp : ∀ i, h≤i → i<h+n → 0≤f i)
    (hl : isum (light f h n eta) h n≤eta*(n:Rat)) :
    isum (fun i => posPart (intervalMean f h n-f i)) h n ≤ 2*eta*isum f h n := by
  let u := intervalMean f h n
  have hs := isum_nn f h n hp
  have hu := interval_mean_eq f h n hn
  change (n:Rat)*u=isum f h n at hu
  have hnR : (0:Rat)<(n:Rat) := Rat.natCast_lt_natCast.mpr hn
  have hup : 0≤u := by
    apply Rat.le_of_mul_le_mul_left _ hnR
    grind
  have hpoint : ∀ i, h≤i → i<h+n → posPart (u-f i) ≤ eta*u+u*light f h n eta i := by
    intro i hi hj
    have hfi := hp i hi hj
    have hηu := Tree.nn_mul he hup
    unfold light
    change posPart (u-f i) ≤ eta*u+u*(if f i<(1-eta)*u then 1 else 0)
    unfold posPart
    split <;> split <;> grind
  have hh := isum_mono (fun i => posPart (u-f i)) (fun i => eta*u+u*light f h n eta i) h n hpoint
  rw [isum_plus,isum_const,isum_mul] at hh
  have hmul := Rat.mul_le_mul_of_nonneg_left hl hup
  change isum (fun i => posPart (u-f i)) h n ≤ 2*eta*isum f h n
  rw [← hu]
  grind

theorem weak_l1 (f : Nat → Rat) (h n : Nat) (eta : Rat) (hn : 0<n)
    (he : 0≤eta) (he' : eta≤1) (hp : ∀ i, h≤i → i<h+n → 0≤f i)
    (hl : isum (light f h n eta) h n≤eta*(n:Rat)) :
    isum (fun i => (f i-intervalMean f h n).abs) h n ≤ 4*eta*isum f h n := by
  rw [deviation_abs f h n hn]
  have hh := weak_deficit f h n eta hn he he' hp hl
  grind


-- Grid smoothing at every aligned cell scale; coarse boundaries need not
-- align with fine cells.
theorem isum_grid (f : Nat → Rat) (h k r : Nat) :
    isum f h (r*k)=isum (fun j => isum f (h+j*k) k) 0 r := by
  induction r with
  | zero => simp [isum]
  | succ r ih => rw [Nat.add_mul,Nat.one_mul,isum_add,ih,isum]; simp [Nat.zero_add]

theorem isum_shift (f : Nat → Rat) (h s n : Nat) :
    isum (fun i => f (h+i)) s n=isum f (h+s) n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [isum,isum,ih,Nat.add_assoc]

theorem isum_subset (f : Nat → Rat) (h n x k : Nat)
    (H1 : h≤x) (H2 : x+k≤h+n)
    (hp : ∀ i, h≤i → i<h+n → 0≤f i) : isum f x k≤isum f h n := by
  have he : x=h+(x-h) := by omega
  have hn : n=(x-h)+k+(h+n-(x+k)) := by omega
  have E : isum f h n = isum f h (x-h)+isum f x k+isum f (x+k) (h+n-(x+k)) := by
    calc
      isum f h n = isum f h ((x-h)+k+(h+n-(x+k))) := congrArg (isum f h) hn
      _ = _ := by rw [isum_add,isum_add,← Nat.add_assoc,← he]
  have h1 := isum_nn f h (x-h) (fun i hi hj => hp i hi (by omega))
  have h2 := isum_nn f (x+k) (h+n-(x+k)) (fun i hi hj => hp i (by omega) (by omega))
  grind

theorem isum_subsequence_le (f : Nat → Rat) (idx : Nat → Nat) (t N : Nat)
    (hp : ∀ i, i<N → 0≤f i)
    (hi : ∀ j, j<t → idx j<N)
    (hm : ∀ j j', j<j' → j'<t → idx j<idx j') :
    isum (fun j => f (idx j)) 0 t≤isum f 0 N := by
  induction t generalizing N with
  | zero => simpa [isum] using isum_nn f 0 N (fun i _ h => hp i (by omega))
  | succ t ih =>
    have hb : idx t<N := hi t (by omega)
    have h1 := ih (idx t) (fun i h => hp i (by omega))
      (fun j h => hm j t h (by omega)) (fun j j' h h' => hm j j' h (by omega))
    have h2 := isum_subset f 0 N 0 (idx t+1) (by omega) (by omega) (fun i _ h => hp i (by omega))
    rw [isum]
    rw [isum] at h2
    simp only [Nat.zero_add] at *
    grind

private theorem abs_add_bound (x y : Rat) : (x+y).abs≤x.abs+y.abs := by
  have h1 := Tree.abs_bounds x
  have h2 := Tree.abs_bounds y
  apply Tree.abs_le_of_bounds <;> grind

private theorem abs_sub_bound (x y : Rat) : (x-y).abs≤x.abs+y.abs := by
  have h := abs_add_bound x (-y)
  simpa [Rat.sub_eq_add_neg,Rat.abs_neg] using h

private theorem abs_mul_nonneg (x c : Rat) (hc : 0≤c) : (c*x).abs=c*x.abs := by
  by_cases hx : 0≤x
  · rw [Rat.abs_of_nonneg hx,Rat.abs_of_nonneg (Tree.nn_mul hc hx)]
  · have hx' : x≤0 := by grind
    have h := Rat.mul_le_mul_of_nonneg_left hx' hc
    rw [Rat.mul_zero] at h
    rw [Rat.abs_of_nonpos hx',Rat.abs_of_nonpos h]
    grind

def cellMass (f : Nat → Rat) (k j : Nat) : Rat := isum f (j*k) k

def smooth (f : Nat → Rat) (k i : Nat) : Rat := cellMass f k (i/k)/(k:Rat)

theorem smooth_cell (f : Nat → Rat) (k j : Nat) (hk : 0<k) :
    cellMass (smooth f k) k j=cellMass f k j := by
  have he : isum (smooth f k) (j*k) k = isum (fun _ => cellMass f k j/(k:Rat)) (j*k) k := by
    apply isum_congr
    intro i hi hj
    have hh : i/k=j := Nat.div_eq_of_lt_le hi (by rw [Nat.add_mul,Nat.one_mul]; exact hj)
    simp [smooth,hh]
  unfold cellMass at *
  rw [he,isum_const,Rat.mul_comm,Rat.div_mul_cancel (Rat.ne_of_gt (Rat.natCast_lt_natCast.mpr hk))]

theorem smooth_prefix_grid (f : Nat → Rat) (k r : Nat) (hk : 0<k) :
    isum (smooth f k) 0 (r*k)=isum f 0 (r*k) := by
  rw [isum_grid,isum_grid f]
  apply isum_congr
  intro j _ _
  simpa [cellMass] using smooth_cell f k j hk

theorem cell_nn (f : Nat → Rat) (m k j : Nat) (hj : j<m)
    (hp : ∀ i, i<m*k → 0≤f i) : 0≤cellMass f k j := by
  unfold cellMass
  apply isum_nn
  intro i hi h'i
  have hb : (j+1)*k≤m*k := Nat.mul_le_mul_right _ (by omega)
  rw [Nat.add_mul,Nat.one_mul] at hb
  exact hp i (by omega)

theorem smooth_nn (f : Nat → Rat) (m k i : Nat) (hk : 0<k) (hi : i<m*k)
    (hp : ∀ i, i<m*k → 0≤f i) : 0≤smooth f k i := by
  have h := cell_nn f m k (i/k) ((Nat.div_lt_iff_lt_mul hk).2 hi) hp
  have hK : 0<(k:Rat) := Rat.natCast_lt_natCast.mpr hk
  unfold smooth
  apply Rat.le_of_mul_le_mul_left _ hK
  rw [Rat.mul_zero,Rat.mul_comm,Rat.div_mul_cancel (Rat.ne_of_gt hK)]
  exact h

def prefixError (f : Nat → Rat) (k x : Nat) : Rat := isum f 0 x-isum (smooth f k) 0 x

theorem prefix_error_bound (f : Nat → Rat) (m k x : Nat) (hk : 0<k) (hx : x<m*k)
    (hp : ∀ i, i<m*k → 0≤f i) :
    (prefixError f k x).abs≤cellMass f k (x/k) := by
  let j := x/k
  let r := x%k
  have hj : j<m := (Nat.div_lt_iff_lt_mul hk).2 hx
  have hr : r<k := Nat.mod_lt _ hk
  have he : j*k+r=x := by
    dsimp [j,r]
    simpa [Nat.add_comm,Nat.mul_comm] using Nat.mod_add_div x k
  have hb : j*k+k≤m*k := by
    have h := Nat.mul_le_mul_right k (show j+1≤m by omega)
    simpa [Nat.add_mul,Nat.one_mul] using h
  have H := smooth_prefix_grid f k j hk
  have err : prefixError f k x = isum f (j*k) r-isum (smooth f k) (j*k) r := by
    unfold prefixError
    rw [← he,isum_add,isum_add,Nat.zero_add,H]
    grind
  have h1 := isum_nn f (j*k) r (fun i hi hi' => hp i (by omega))
  have h2 := isum_nn (smooth f k) (j*k) r (fun i hi hi' => smooth_nn f m k i hk (by omega) hp)
  have h3 := isum_subset f (j*k) k (j*k) r (by omega) (by omega) (fun i hi hi' => hp i (by omega))
  have h4 := isum_subset (smooth f k) (j*k) k (j*k) r (by omega) (by omega) (fun i hi hi' => smooth_nn f m k i hk (by omega) hp)
  change _ ≤ cellMass f k j at h3
  change _ ≤ cellMass (smooth f k) k j at h4
  rw [smooth_cell f k j hk] at h4
  rw [err]
  apply Tree.abs_le_of_bounds <;> grind

theorem prefix_error_end (f : Nat → Rat) (m k : Nat) (hk : 0<k) : prefixError f k (m*k)=0 := by
  unfold prefixError
  rw [smooth_prefix_grid f k m hk,Rat.sub_self]

-- Distinct coarse-boundary fine-cell indices when the coarse width is
-- at least the fine width.
theorem boundary_idx_increasing (k L : Nat) (hk : 0<k) (hKL : k≤L)
    (j j' : Nat) (h : j<j') : j*L/k<j'*L/k := by
  have h1 : (j+1)*L≤j'*L := Nat.mul_le_mul_right _ (by omega)
  rw [Nat.add_mul,Nat.one_mul] at h1
  have h2 : j*L+k≤j'*L := by omega
  have h3 := Nat.div_le_div_right (c:=k) h2
  rw [Nat.add_div_right _ hk] at h3
  omega

theorem boundary_idx_inside (m k t L : Nat) (hk : 0<k) (hL : 0<L)
    (hgrid : t*L=m*k) (j : Nat) (hj : j<t) : j*L/k<m := by
  apply (Nat.div_lt_iff_lt_mul hk).2
  rw [← hgrid]
  exact Nat.mul_lt_mul_of_pos_right hj hL

-- All child mass errors are differences of two prefix errors. Each
-- internal boundary is charged at most twice; the final error is zero.
theorem coarse_error (f : Nat → Rat) (m k t L : Nat) (hk : 0<k) (hL : 0<L)
    (_hKL : k≤L) (hgrid : t*L=m*k) (hp : ∀ i, i<m*k → 0≤f i) :
    isum (fun j => (cellMass f L j-cellMass (smooth f k) L j).abs) 0 t ≤
      2*isum (fun j => cellMass f k (j*L/k)) 0 t := by
  let D := fun j => prefixError f k (j*L)
  let C := fun j => cellMass f k (j*L/k)
  have hpt : ∀ j, j<t → (D j).abs≤C j := by
    intro j hj
    have hb : j*L<m*k := by rw [← hgrid]; exact Nat.mul_lt_mul_of_pos_right hj hL
    exact prefix_error_bound f m k (j*L) hk hb hp
  have hend : D t=0 := by
    dsimp [D]; rw [hgrid,prefix_error_end f m k hk]
  have hzero : D 0=0 := by simp [D,prefixError,isum,Rat.sub_self]
  have hd : ∀ j, (cellMass f L j-cellMass (smooth f k) L j).abs≤(D j).abs+(D (j+1)).abs := by
    intro j
    have he : cellMass f L j-cellMass (smooth f k) L j = D (j+1)-D j := by
      simp only [D,prefixError,cellMass,Nat.add_mul,Nat.one_mul,isum_add,Nat.zero_add]
      grind
    rw [he]
    have h := abs_sub_bound (D (j+1)) (D j)
    grind
  have H := isum_mono _ _ 0 t (fun j _ _ => hd j)
  rw [isum_plus] at H
  have hshift := isum_shift (fun j => (D j).abs) 1 0 t
  simp only [Nat.add_comm 1] at hshift
  have hsum : isum (fun j => (D j).abs) 1 t=isum (fun j => (D j).abs) 0 t := by
    have h1 := isum_add (fun j => (D j).abs) 0 1 t
    have h2 := isum_add (fun j => (D j).abs) 0 t 1
    rw [Nat.add_comm 1 t] at h1
    simp [isum,hzero,hend,Rat.zero_add,Rat.add_zero] at h1 h2
    grind
  rw [hshift,hsum] at H
  have hbound := isum_mono (fun j => (D j).abs) C 0 t (fun j _ hj => hpt j (by omega))
  change _ ≤ 2*isum C 0 t
  grind

-- The total mass of the distinct boundary cells is controlled by their
-- count and the positive half of the fine-cell L1 deviation.
theorem boundary_mass_bound (f : Nat → Rat) (m k t L : Nat) (eta : Rat)
    (hm : 0<m) (hk : 0<k) (hL : 0<L) (hKL : k≤L) (hgrid : t*L=m*k)
    (ht : (t:Rat)≤eta*(m:Rat)) (he : 0≤eta) (he' : eta≤1)
    (hp : ∀ i, i<m*k → 0≤f i)
    (hl : isum (light (cellMass f k) 0 m eta) 0 m≤eta*(m:Rat)) :
    isum (fun j => cellMass f k (j*L/k)) 0 t ≤ 3*eta*isum f 0 (m*k) := by
  let F := cellMass f k
  let u := intervalMean F 0 m
  let idx := fun j => j*L/k
  let P := fun i => posPart (F i-u)
  have hF : ∀ i, i<m → 0≤F i := fun i hi => cell_nn f m k i hi hp
  have hu := interval_mean_eq F 0 m hm
  have hmass : isum F 0 m=isum f 0 (m*k) := by
    rw [isum_grid]
    apply isum_congr
    intro i _ _
    simp [F,cellMass]
  have hnn := isum_nn F 0 m (fun i _ hi => hF i (by omega))
  have hu0 : 0≤u := by
    apply Rat.le_of_mul_le_mul_left _ (Rat.natCast_lt_natCast.mpr hm)
    change _ ≤ (m:Rat)*intervalMean F 0 m
    rw [Rat.mul_zero,hu]; exact hnn
  have hpos := deviation_balance F 0 m hm
  have hneg := weak_deficit F 0 m eta hm he he' (fun i _ hi => hF i (by omega)) hl
  have hP : isum P 0 m≤2*eta*isum F 0 m := by
    change isum (fun i => posPart (F i-intervalMean F 0 m)) 0 m≤_
    rw [hpos]; exact hneg
  have hs := isum_subsequence_le P idx t m (fun i _ => posPart_nn _)
    (fun j hj => boundary_idx_inside m k t L hk hL hgrid j hj)
    (fun j j' hj _ => boundary_idx_increasing k L hk hKL j j' hj)
  have hpt : ∀ j, F (idx j)≤u+P (idx j) := by
    intro j
    have h := posPart_ge (F (idx j)-u)
    change F (idx j)≤u+posPart (F (idx j)-u)
    grind
  have H := isum_mono (fun j => F (idx j)) (fun j => u+P (idx j)) 0 t (fun j _ _ => hpt j)
  rw [isum_plus,isum_const] at H
  have htμ := Rat.mul_le_mul_of_nonneg_right ht hu0
  change _ ≤ 3*eta*isum f 0 (m*k)
  rw [← hmass]
  change (m:Rat)*u=isum F 0 m at hu
  change isum (fun j => F (idx j)) 0 t ≤ _
  rw [← hu] at hP ⊢
  grind only [Rat.le_trans]


theorem cell_total (f : Nat → Rat) (k t : Nat) : isum (cellMass f k) 0 t=isum f 0 (t*k) := by
  rw [isum_grid]
  apply isum_congr
  intro i _ _
  simp [cellMass]

theorem smooth_deviation (f : Nat → Rat) (m k : Nat) (hk : 0<k) (u : Rat) :
    isum (fun i => (smooth f k i-u).abs) 0 (m*k) =
      isum (fun j => (cellMass f k j-(k:Rat)*u).abs) 0 m := by
  rw [isum_grid]
  apply isum_congr
  intro j _ _
  simp only [Nat.zero_add]
  have he : isum (fun i => (smooth f k i-u).abs) (j*k) k =
      isum (fun _ => (cellMass f k j/(k:Rat)-u).abs) (j*k) k := by
    apply isum_congr
    intro i hi hj
    have hh : i/k=j := Nat.div_eq_of_lt_le hi (by rw [Nat.add_mul,Nat.one_mul]; exact hj)
    simp [smooth,hh]
  rw [he,isum_const,← abs_mul_nonneg _ _ (Rat.le_of_lt (Rat.natCast_lt_natCast.mpr hk))]
  have hK : 0<(k:Rat) := Rat.natCast_lt_natCast.mpr hk
  have hcancel : (k:Rat)*(cellMass f k j/(k:Rat))=cellMass f k j := by
    rw [Rat.mul_comm,Rat.div_mul_cancel (Rat.ne_of_gt hK)]
  congr 1
  grind

theorem blocks_deviation (g : Nat → Rat) (t L : Nat) (u : Rat) :
    isum (fun j => (cellMass g L j-(L:Rat)*u).abs) 0 t ≤
      isum (fun i => (g i-u).abs) 0 (t*L) := by
  rw [isum_grid]
  apply isum_mono
  intro j _ _
  have h := abs_isum (fun i => g i-u) (j*L) L
  rw [isum_sub,isum_const] at h
  simpa [cellMass] using h

theorem mean_grid (f : Nat → Rat) (m k : Nat) (hm : 0<m) (hk : 0<k) :
    intervalMean (cellMass f k) 0 m=(k:Rat)*intervalMean f 0 (m*k) := by
  have hN : 0<m*k := Nat.mul_pos hm hk
  have h1 := interval_mean_eq (cellMass f k) 0 m hm
  have h2 := interval_mean_eq f 0 (m*k) hN
  rw [cell_total] at h1
  rw [Rat.natCast_mul] at h2
  apply Rat.le_antisymm
  · apply Rat.le_of_mul_le_mul_left _ (Rat.natCast_lt_natCast.mpr hm)
    grind
  · apply Rat.le_of_mul_le_mul_left _ (Rat.natCast_lt_natCast.mpr hm)
    grind

-- Main geometric lemma: for any two grids with the same total length,
-- at most eta*m coarse blocks, and at most eta*m light fine cells, their
-- coarse mass sequence has relative L1 oscillation at most 10 eta.
theorem coarse_l1 (f : Nat → Rat) (m k t L : Nat) (eta : Rat)
    (hm : 0<m) (hk : 0<k) (ht : 0<t) (hL : 0<L) (hKL : k≤L)
    (hgrid : t*L=m*k) (hsmall : (t:Rat)≤eta*(m:Rat))
    (he : 0≤eta) (he' : eta≤1) (hp : ∀ i, i<m*k → 0≤f i)
    (hl : isum (light (cellMass f k) 0 m eta) 0 m≤eta*(m:Rat)) :
    isum (fun j => (cellMass f L j-intervalMean (cellMass f L) 0 t).abs) 0 t ≤
      10*eta*isum f 0 (m*k) := by
  let u := intervalMean f 0 (m*k)
  let v := intervalMean (cellMass f L) 0 t
  have hfmean := mean_grid f m k hm hk
  have hcmean := mean_grid f t L ht hL
  rw [hgrid] at hcmean
  change v=(L:Rat)*u at hcmean
  have h1 := coarse_error f m k t L hk hL hKL hgrid hp
  have h2 := boundary_mass_bound f m k t L eta hm hk hL hKL hgrid hsmall he he' hp hl
  have h3 := weak_l1 (cellMass f k) 0 m eta hm he he' (fun i _ hi => cell_nn f m k i (by omega) hp) hl
  rw [cell_total] at h3
  have h4 := blocks_deviation (smooth f k) t L u
  rw [hgrid,smooth_deviation f m k hk u] at h4
  change intervalMean (cellMass f k) 0 m=(k:Rat)*u at hfmean
  rw [← hfmean,← hcmean] at h4
  have H := isum_mono (fun j => (cellMass f L j-v).abs)
    (fun j => (cellMass f L j-cellMass (smooth f k) L j).abs+(cellMass (smooth f k) L j-v).abs) 0 t (by
      intro j _ _
      have h := abs_add_bound (cellMass f L j-cellMass (smooth f k) L j) (cellMass (smooth f k) L j-v)
      rw [show cellMass f L j-cellMass (smooth f k) L j+(cellMass (smooth f k) L j-v)=cellMass f L j-v by grind] at h
      exact h)
  rw [isum_plus] at H
  change isum (fun j => (cellMass f L j-v).abs) 0 t ≤ _
  grind only [Rat.le_trans]

/-- Weak avoidance expressed as the equivalent light-count inequality,
    relaxed from strict < to ≤ (the stronger theorem uses this relaxation).
    It quantifies exactly m blocks, all offsets and positive widths. -/
def WeakAvoid (f : Nat → Rat) (N m : Nat) (eta : Rat) : Prop :=
  ∀ h k, 0<k → h+m*k≤N →
    isum (light (fun j => isum f (h+j*k) k) 0 m eta) 0 m≤eta*(m:Rat)

/-- On equal coarse blocks whose width is a positive multiple of m and
    whose count is at most eta*m, weak avoidance implies a quadratic
    variance bound. All fine-cell offsets, partial boundary cells, and
    contiguous subintervals are covered by this theorem. -/
theorem weak_coarse_oscillation (f : Nat → Rat) (N m h ell t : Nat) (eta : Rat)
    (hm : 0<m) (he : 0≤eta) (hη : eta≤1)
    (ht : 0<t) (hell : 0<ell) (hsmall : (t:Rat)≤eta*(m:Rat))
    (hN : h+t*(m*ell)≤N) (hp : ∀ i, i<N → 0<f i)
    (ha : WeakAvoid f N m eta) :
    let b := fun j => isum f (h+j*(m*ell)) (m*ell)
    (∀ j, j<t → 0<b j) ∧
      (∀ s k, 0<k → s+k≤t →
        isum (fun j => (b j-intervalMean b s k).abs) s k≤10*eta*(k:Rat)*intervalMean b s k) := by
  let L := m*ell
  let b := fun j => isum f (h+j*L) L
  change h+t*L≤N at hN
  have hL : 0<L := Nat.mul_pos hm hell
  have hb : ∀ j, j<t → 0<b j := by
    intro j hj
    have h1 : (j+1)*L≤t*L := Nat.mul_le_mul_right _ (by omega)
    rw [Nat.add_mul,Nat.one_mul] at h1
    have h2 : h+j*L<N := by omega
    have h3 := hp (h+j*L) h2
    have h4 := isum_subset f (h+j*L) L (h+j*L) 1 (by omega) (by omega) (fun i hi hi' => Rat.le_of_lt (hp i (by omega)))
    simp [isum,Rat.zero_add] at h4
    change 0<isum f (h+j*L) L
    grind
  have ho : ∀ s k, 0<k → s+k≤t →
      isum (fun j => (b j-intervalMean b s k).abs) s k≤10*eta*(k:Rat)*intervalMean b s k := by
    intro s k hk hsk
    let g := fun i => f (h+s*L+i)
    let K := k*ell
    have hK : 0<K := Nat.mul_pos hk hell
    have hsm : (k:Rat)≤eta*(m:Rat) := Rat.le_trans (Rat.natCast_le_natCast.mpr (by omega)) hsmall
    have hkmR : (k:Rat)≤(m:Rat) := by
      have hh := Rat.mul_le_mul_of_nonneg_right hη (Rat.le_of_lt (Rat.natCast_lt_natCast.mpr hm))
      grind
    have hkm : k≤m := Rat.natCast_le_natCast.mp hkmR
    have hKL : K≤L := Nat.mul_le_mul_right ell hkm
    have hgrid : k*L=m*K := by simp [L,K,Nat.mul_left_comm]
    have hfit : h+s*L+m*K≤N := by
      rw [← hgrid,Nat.add_assoc,← Nat.add_mul]
      have hh := Nat.mul_le_mul_right L hsk
      change h+t*L≤N at hN
      omega
    have hg : ∀ i, i<m*K → 0≤g i := by
      intro i hi
      change 0≤f (h+s*L+i)
      exact Rat.le_of_lt (hp _ (by omega))
    have hl := ha (h+s*L) K hK hfit
    have heq : cellMass g K=(fun j => isum f (h+s*L+j*K) K) := by
      funext j
      unfold cellMass
      exact isum_shift f (h+s*L) (j*K) K
    rw [← heq] at hl
    have H := coarse_l1 g m K k L eta hm hK hk hL hKL hgrid hsm he hη hg hl
    have heq2 : cellMass g L=(fun j => b (s+j)) := by
      funext j
      unfold cellMass
      rw [isum_shift]
      dsimp [b]
      rw [Nat.add_mul,Nat.add_assoc]
    rw [heq2] at H
    have hmean : intervalMean (fun j => b (s+j)) 0 k=intervalMean b s k := by
      unfold intervalMean
      rw [isum_shift,Nat.add_zero]
    rw [hmean] at H
    have hshift := isum_shift (fun j => (b j-intervalMean b s k).abs) s 0 k
    simp only [Nat.add_zero] at hshift
    rw [hshift] at H
    have hmass : isum g 0 (m*K)=isum b s k := by
      rw [← hgrid,← cell_total g L k,heq2,isum_shift,Nat.add_zero]
    rw [hmass,← interval_mean_eq b s k hk] at H
    grind only [Rat.le_trans]
  exact ⟨hb,ho⟩

/-- Weak avoidance implies quadratic relative variance on every admissible
    coarse interval, with no assumption of comparability between entries. -/
theorem weak_coarse_variance (f : Nat → Rat) (N m h ell t : Nat) (eta : Rat)
    (hm : 0<m) (he : 0≤eta) (he' : eta≤1/320)
    (ht : 0<t) (hell : 0<ell) (hsmall : (t:Rat)≤eta*(m:Rat))
    (hN : h+t*(m*ell)≤N) (hp : ∀ i, i<N → 0<f i)
    (ha : WeakAvoid f N m eta) :
    let b := fun j => isum f (h+j*(m*ell)) (m*ell)
    isum (fun j => (b j-intervalMean b 0 t)^2) 0 t ≤
      64*(10*eta)^2*(t:Rat)*(intervalMean b 0 t)^2 := by
  obtain ⟨hb,ho⟩ := weak_coarse_oscillation f N m h ell t eta hm he (by grind) ht hell hsmall hN hp ha
  exact finite_relative_variance _ t (10*eta) ht (by grind) (by grind) hb ho

#print axioms Tree.relative_variance
#print axioms finite_relative_variance
#print axioms weak_deficit
#print axioms weak_l1
#print axioms coarse_error
#print axioms boundary_mass_bound
#print axioms coarse_l1
#print axioms weak_coarse_oscillation
#print axioms weak_coarse_variance
end RelativeBMO99
