import Std

namespace SparseOscillation70

/-- A finite binary tree, with each branch chosen with probability 1/2.
    No balance assumption is needed for the abstract moment lemma. -/
inductive Tree where
  | leaf (value : Rat)
  | fork (left right : Tree)

def expect (t : Tree) (f : Rat → Rat) : Rat :=
  match t with
  | .leaf x => f x
  | .fork l r => (expect l f + expect r f)/2

def mean (t : Tree) : Rat := expect t id

def dist (x c : Rat) : Rat := if c ≤ x then x-c else c-x

def dev (t : Tree) (c : Rat) : Rat := expect t (fun x => dist x c)

def var (t : Tree) (c : Rat) : Rat := expect t (fun x => (x-c)*(x-c))

def Near (x c k : Rat) : Prop := (1-k)*c ≤ x ∧ x ≤ (1+k)*c

theorem dist_nonneg (x c : Rat) : 0 ≤ dist x c := by unfold dist; split <;> grind

theorem dist_ge (x c : Rat) : x-c ≤ dist x c ∧ c-x ≤ dist x c := by
  unfold dist; split <;> grind

theorem dev_nonneg (t : Tree) (c : Rat) : 0 ≤ dev t c := by
  induction t with
  | leaf x => exact dist_nonneg x c
  | fork l r hl hr => change 0 ≤ (dev l c+dev r c)/2; grind

theorem dev_ge (t : Tree) (c : Rat) : mean t-c ≤ dev t c ∧ c-mean t ≤ dev t c := by
  induction t with
  | leaf x => exact dist_ge x c
  | fork l r hl hr =>
    change (mean l+mean r)/2-c ≤ (dev l c+dev r c)/2 ∧
      c-(mean l+mean r)/2 ≤ (dev l c+dev r c)/2
    grind

theorem var_formula (t : Tree) (c : Rat) :
    var t c = expect t (fun x => x*x) - 2*c*mean t + c*c := by
  induction t with
  | leaf x => change (x-c)*(x-c)=x*x-2*c*x+c*c; grind
  | fork l r hl hr =>
    change (var l c+var r c)/2 = (expect l (fun x => x*x)+expect r (fun x => x*x))/2 -
      2*c*((mean l+mean r)/2)+c*c
    rw [hl,hr]; grind

theorem var_decompose (t : Tree) (c : Rat) :
    var t c = var t (mean t)+(mean t-c)*(mean t-c) := by
  rw [var_formula t c,var_formula t (mean t)]; grind

theorem sq_le (x y : Rat) (hy : 0≤y) (hlo : -y≤x) (hhi : x≤y) : x*x≤y*y := by
  by_cases hx : 0≤x
  · have h1 := Rat.mul_le_mul_of_nonneg_right hhi hx
    have h2 := Rat.mul_le_mul_of_nonneg_left hhi hy
    exact Rat.le_trans h1 h2
  · have hneg : 0≤ -x := by grind
    have hbound : -x≤y := by grind
    have h1 := Rat.mul_le_mul_of_nonneg_right hbound hneg
    have h2 := Rat.mul_le_mul_of_nonneg_left hbound hy
    have hh := Rat.le_trans h1 h2
    grind

theorem near_mono (x c a b : Rat) (hc : 0≤c) (hab : a≤b) (h : Near x c a) : Near x c b := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hab hc
  unfold Near at h ⊢
  grind

theorem near_square (x c b : Rat) (hc : 0≤c) (hb : 0≤b) (h : Near x c b) :
    (x-c)*(x-c)≤b*b*c*c := by
  have hbc := Rat.mul_nonneg hb hc
  unfold Near at h
  have hh := sq_le (x-c) (b*c) hbc (by grind) (by grind)
  grind

theorem near_mean_square (x c b : Rat) (hx : 0≤x) (hc : 0≤c) (hb : b≤1/4)
    (h : Near x c b) : x*x≤2*c*c := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hb hc
  have h2 : x≤(5/4)*c := by unfold Near at h; grind
  have hc' : 0≤(5/4)*c := Rat.mul_nonneg (by grind) hc
  have hh := sq_le x ((5/4)*c) hc' (by grind) h2
  have hs := Rat.mul_nonneg hc hc
  grind

/-- Relative jumps compose; b also covers the overshoot at the first stopped node. -/
theorem near_compose (x y c a g b : Rat) (hc : 0≤c) (ha : 0≤a) (hg : 0≤g)
    (hg1 : g≤1) (hab : a+g+a*g≤b) (h1 : Near y c a) (h2 : Near x y g) : Near x c b := by
  have h1lo := Rat.mul_le_mul_of_nonneg_left h1.1 (show 0≤1-g by grind)
  have h1hi := Rat.mul_le_mul_of_nonneg_left h1.2 (show 0≤1+g by grind)
  have hag := Rat.mul_nonneg ha hg
  have hlo : 1-b≤(1-g)*(1-a) := by grind
  have hhi : (1+g)*(1+a)≤1+b := by grind
  have hL := Rat.mul_le_mul_of_nonneg_right hlo hc
  have hU := Rat.mul_le_mul_of_nonneg_right hhi hc
  unfold Near at h2 ⊢
  grind

theorem outside_dev (t : Tree) (c a : Rat) (h : ¬Near (mean t) c a) : a*c≤dev t c := by
  have hd := dev_ge t c
  unfold Near at h
  grind

/-- All nodes satisfy relative L1 closeness, and each binary jump is relatively small. -/
def Good (theta gamma : Rat) (t : Tree) : Prop :=
  0 ≤ mean t ∧ dev t (mean t) ≤ theta*mean t ∧
  match t with
  | .leaf _ => True
  | .fork l r => Good theta gamma l ∧ Good theta gamma r ∧
      Near (mean l) (mean t) gamma ∧ Near (mean r) (mean t) gamma

/-- The asserted local variance bound at every node. -/
def AllBound (b : Rat) (t : Tree) : Prop :=
  var t (mean t)≤2*b*b*mean t*mean t ∧
  match t with
  | .leaf _ => True
  | .fork l r => AllBound b l ∧ AllBound b r

theorem good_root (theta gamma : Rat) (t : Tree) (h : Good theta gamma t) :
    0≤mean t ∧ dev t (mean t)≤theta*mean t := by cases t <;> exact ⟨h.1,h.2.1⟩

/-- Stopping-cut estimate in a fixed center c. Recursion stops at the first
    node outside the a-band; the b-band includes its overshoot. This version
    uses only finite expectation algebra, not a probability limit or logarithm. -/
theorem cut_bound (theta g a b c : Rat) (hc : 0≤c) (ha : 0≤a) (hb : 0≤b)
    (hb1 : b≤1/4) (hg : 0≤g) (hg1 : g≤1) (hab : a+g+a*g≤b) (_hab' : a≤b)
    (t : Tree) (ht : Good theta g t) (hv : AllBound b t) (hn : Near (mean t) c b) :
    a*var t c ≤ a*b*b*c*c+4*b*b*c*dev t c := by
  induction t with
  | leaf x =>
    change a*((x-c)*(x-c))≤a*b*b*c*c+4*b*b*c*dist x c
    have hs := near_square x c b hc hb hn
    have hm := Rat.mul_le_mul_of_nonneg_left hs ha
    have hbb := Rat.mul_nonneg hb hb
    have hbb2 := Rat.mul_nonneg (show 0≤(4:Rat) by decide) hbb
    have hterm := Rat.mul_nonneg (Rat.mul_nonneg hbb2 hc) (dist_nonneg x c)
    grind
  | fork l r ihl ihr =>
    let t := Tree.fork l r
    change Good theta g t at ht
    change AllBound b t at hv
    change Near (mean t) c b at hn
    change a*var t c≤a*b*b*c*c+4*b*b*c*dev t c
    by_cases hstop : Near (mean t) c a
    · have hL : Near (mean l) c b := near_compose _ _ _ _ _ _ hc ha hg hg1 hab hstop ht.2.2.2.2.1
      have hR : Near (mean r) c b := near_compose _ _ _ _ _ _ hc ha hg hg1 hab hstop ht.2.2.2.2.2
      have hleft := ihl ht.2.2.1 hv.2.1 hL
      have hright := ihr ht.2.2.2.1 hv.2.2 hR
      change a*((var l c+var r c)/2)≤a*b*b*c*c+4*b*b*c*((dev l c+dev r c)/2)
      grind
    · have hd := outside_dev t c a hstop
      have hs := near_square (mean t) c b hc hb hn
      have hms := near_mean_square (mean t) c b ht.1 hc hb1 hn
      have hbb := Rat.mul_nonneg hb hb
      have hcoef := Rat.mul_nonneg (show 0≤(2:Rat) by decide) hbb
      have hmul := Rat.mul_le_mul_of_nonneg_left hms hcoef
      have hvar : var t c≤4*b*b*c*c+b*b*c*c := by
        rw [var_decompose]
        have hroot := hv.1
        grind
      have haVar := Rat.mul_le_mul_of_nonneg_left hvar ha
      have hcbb := Rat.mul_nonneg (Rat.mul_nonneg (show 0≤(4:Rat) by decide) hbb) hc
      have hd' := Rat.mul_le_mul_of_nonneg_left hd hcbb
      grind

/-- A relative L1 bound at all dyadic subnodes, plus bounded relative jumps,
    forces a quadratic relative second-moment bound. -/
theorem all_bound (theta g a b : Rat) (_htheta : 0≤theta) (ha : 0<a) (hb : 0≤b)
    (hb1 : b≤1/4) (hg : 0≤g) (hg1 : g≤1) (hab : a+g+a*g≤b) (hab' : a≤b)
    (h4 : 4*theta≤a) (t : Tree) (ht : Good theta g t) : AllBound b t := by
  induction t with
  | leaf x =>
    change (x-x)*(x-x)≤2*b*b*x*x ∧ True
    have hbb := Rat.mul_nonneg hb hb
    have hx : 0≤x := ht.1
    have hxx := Rat.mul_nonneg hx hx
    have hprod := Rat.mul_nonneg (Rat.mul_nonneg (show 0≤(2:Rat) by decide) hbb) hxx
    grind
  | fork l r ihl ihr =>
    let t := Tree.fork l r
    let c := mean t
    change Good theta g t at ht
    have hc : 0≤c := ht.1
    have hl := ihl ht.2.2.1
    have hr := ihr ht.2.2.2.1
    have hg' : g≤b := by have := Rat.mul_nonneg (show 0≤a by grind) hg; grind
    have hL := near_mono (mean l) c g b hc hg' ht.2.2.2.2.1
    have hR := near_mono (mean r) c g b hc hg' ht.2.2.2.2.2
    have hcl := cut_bound theta g a b c hc (show 0≤a by grind) hb hb1 hg hg1 hab hab' l ht.2.2.1 hl hL
    have hcr := cut_bound theta g a b c hc (show 0≤a by grind) hb hb1 hg hg1 hab hab' r ht.2.2.2.1 hr hR
    have hcombined : a*var t c≤a*b*b*c*c+4*b*b*c*dev t c := by
      change a*((var l c+var r c)/2)≤a*b*b*c*c+4*b*b*c*((dev l c+dev r c)/2)
      grind
    have hd := ht.2.1
    change dev t c≤theta*c at hd
    have hbb := Rat.mul_nonneg hb hb
    have hcoef := Rat.mul_nonneg (Rat.mul_nonneg (show 0≤(4:Rat) by decide) hbb) hc
    have hd' := Rat.mul_le_mul_of_nonneg_left hd hcoef
    have hc' := Rat.mul_nonneg hbb (Rat.mul_nonneg hc hc)
    have h4' := Rat.mul_le_mul_of_nonneg_right h4 hc'
    have htotal : a*var t c≤a*(2*b*b*c*c) := by grind
    exact ⟨Rat.le_of_mul_le_mul_left htotal ha,hl,hr⟩

/-- Concrete constants for the sparse-grouping application: theta=28α,
    gamma=12α, stop band 112α and overshoot 128α. -/
theorem sparse_chunk_moment (alpha : Rat) (ha : 0<alpha) (ha1 : alpha≤1/512)
    (t : Tree) (ht : Good (28*alpha) (12*alpha) t) :
    var t (mean t) ≤ 32768*alpha*alpha*mean t*mean t := by
  have ha2 : 0≤alpha := by grind
  have hsq := Rat.mul_le_mul_of_nonneg_right ha1 ha2
  have hgood := all_bound (28*alpha) (12*alpha) (112*alpha) (128*alpha)
    (by grind) (by grind) (by grind) (by grind) (by grind) (by grind)
    (by grind) (by grind) (by grind) t ht
  have hb : var t (mean t)≤2*(128*alpha)*(128*alpha)*mean t*mean t := by
    cases t <;> exact hgood.1
  grind

#print axioms cut_bound
#print axioms all_bound
#print axioms sparse_chunk_moment

end SparseOscillation70
