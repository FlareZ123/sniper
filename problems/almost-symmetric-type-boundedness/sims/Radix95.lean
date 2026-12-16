import Std

namespace Radix95

inductive Spec where
  | tail (f : Int)
  | step (f c : Int) (rest : Spec)

abbrev Vec : Spec -> Type
  | .tail _ => Int
  | .step _ _ s => Int × Vec s

def headBound : Spec -> Int
  | .tail f => f
  | .step f _ _ => f

def headWeight : Spec -> Int
  | .tail _ => 1
  | .step _ c s => c * headWeight s

def head : (s : Spec) -> Vec s -> Int
  | .tail _, x => x
  | .step _ _ _, x => x.1

def last : (s : Spec) -> Vec s -> Int
  | .tail _, x => x
  | .step _ _ t, x => last t x.2

def incHead : (s : Spec) -> Int -> Vec s -> Vec s
  | .tail _, k, x => x+k
  | .step _ _ _, k, x => (x.1+k,x.2)

def code : (s : Spec) -> Vec s -> Int
  | .tail _, x => x
  | .step f c t, x => c*headWeight t*x.1 + (f+1)*code t x.2

def plus : (s : Spec) -> Vec s -> Vec s -> Vec s
  | .tail _, x, y => x+y
  | .step _ _ t, x, y => (x.1+y.1,plus t x.2 y.2)

def minus : (s : Spec) -> Vec s -> Vec s -> Vec s
  | .tail _, x, y => x-y
  | .step _ _ t, x, y => (x.1-y.1,minus t x.2 y.2)

def zero : (s : Spec) -> Vec s
  | .tail _ => 0
  | .step _ _ t => (0,zero t)

def top : (s : Spec) -> Vec s
  | .tail f => f
  | .step f _ t => (f,top t)

def NN : (s : Spec) -> Vec s -> Prop
  | .tail _, x => 0 <= x
  | .step _ _ t, x => 0 <= x.1 ∧ NN t x.2

def Box : (s : Spec) -> Vec s -> Prop
  | .tail f, x => 0 <= x ∧ x <= f
  | .step f _ t, x => (0 <= x.1 ∧ x.1 <= f) ∧ Box t x.2

def Canon : (s : Spec) -> Vec s -> Prop
  | .tail _, _ => True
  | .step f _ t, x => (0 <= x.1 ∧ x.1 <= f) ∧ Canon t x.2

-- At each step c is larger than the next coordinate bound and the first
-- weight is 1 modulo the current base f+1.
def Good : Spec -> Prop
  | .tail f => 0 <= f
  | .step f c t => 0 <= f ∧ 0 < c ∧ headBound t < c ∧
      (∃ k : Int, c*headWeight t = 1+(f+1)*k) ∧ Good t

theorem headBound_nonneg (s : Spec) (g : Good s) : 0 <= headBound s := by
  cases s <;> simp [Good,headBound] at * <;> omega

theorem headWeight_pos (s : Spec) (g : Good s) : 0 < headWeight s := by
  induction s with
  | tail f => simp [headWeight]
  | step f c t ih =>
    simp only [Good] at g
    exact Int.mul_pos g.2.1 (ih g.2.2.2.2)

theorem inc_head (s : Spec) (k : Int) (x : Vec s) :
    head s (incHead s k x) = head s x + k := by
  cases s <;> rfl

theorem inc_code (s : Spec) (k : Int) (x : Vec s) :
    code s (incHead s k x) = code s x + headWeight s*k := by
  cases s <;> simp [code,incHead,headWeight] <;> grind

theorem code_plus (s : Spec) (x y : Vec s) :
    code s (plus s x y) = code s x+code s y := by
  induction s with
  | tail f => rfl
  | step f c t ih =>
    simp only [plus,code,ih]; grind

theorem code_minus (s : Spec) (x y : Vec s) :
    code s (minus s x y) = code s x-code s y := by
  induction s with
  | tail f => rfl
  | step f c t ih =>
    simp only [minus,code,ih]; grind

theorem nn_inc (s : Spec) (k : Int) (x : Vec s) (hk : 0<=k) (hx : NN s x) :
    NN s (incHead s k x) := by
  cases s with
  | tail f => exact Int.add_nonneg hx hk
  | step f c t => exact ⟨Int.add_nonneg hx.1 hk,hx.2⟩

theorem nn_head (s : Spec) (x : Vec s) (h : NN s x) : 0<=head s x := by
  cases s <;> simp [NN,head] at * <;> omega

theorem box_head (s : Spec) (x : Vec s) (h : Box s x) : head s x<=headBound s := by
  cases s with
  | tail f => exact h.2
  | step f c t => exact h.1.2

theorem box_nn (s : Spec) (x : Vec s) (h : Box s x) : NN s x := by
  induction s with
  | tail f => exact h.1
  | step f c t ih => exact ⟨h.1.1,ih _ h.2⟩

theorem box_canon (s : Spec) (x : Vec s) (h : Box s x) : Canon s x := by
  induction s with
  | tail f => trivial
  | step f c t ih => exact ⟨h.1,ih _ h.2⟩

theorem canon_nn (s : Spec) (x : Vec s) (h : Canon s x) (hLast : 0<=last s x) : NN s x := by
  induction s with
  | tail f => exact hLast
  | step f c t ih => exact ⟨h.1.1,ih _ h.2 hLast⟩

theorem canon_box_of_last (s : Spec) (x : Vec s) (h : Canon s x)
    (hLast : 0<=last s x) (hBound : last s x<=last s (top s)) : Box s x := by
  induction s with
  | tail f => exact ⟨hLast,hBound⟩
  | step f c t ih => exact ⟨h.1,ih _ h.2 hLast hBound⟩

theorem top_box (s : Spec) (g : Good s) : Box s (top s) := by
  induction s with
  | tail f => exact ⟨g,Int.le_refl _⟩
  | step f c t ih => exact ⟨⟨g.1,Int.le_refl _⟩,ih g.2.2.2.2⟩

theorem nn_code (s : Spec) (g : Good s) (x : Vec s) (hx : NN s x) : 0<=code s x := by
  induction s with
  | tail f => exact hx
  | step f c t ih =>
    simp only [code]
    have hW := headWeight_pos t g.2.2.2.2
    have h1 := Int.mul_nonneg (Int.le_of_lt (Int.mul_pos g.2.1 hW)) hx.1
    have h2 := Int.mul_nonneg (show 0<=f+1 by have := g.1; omega) (ih g.2.2.2.2 _ hx.2)
    omega

theorem code_zero (s : Spec) : code s (zero s)=0 := by
  induction s with
  | tail f => rfl
  | step f c t ih => simp [code,zero,ih]

theorem nn_code_zero (s : Spec) (g : Good s) (x : Vec s) (hx : NN s x)
    (hz : code s x=0) : x=zero s := by
  induction s with
  | tail f => exact hz
  | step f c t ih =>
    have hp := Int.mul_pos g.2.1 (headWeight_pos t g.2.2.2.2)
    have hb : 0<f+1 := by have := g.1; omega
    have h1 := Int.mul_nonneg (Int.le_of_lt hp) hx.1
    have h2 := Int.mul_nonneg (Int.le_of_lt hb) (nn_code t g.2.2.2.2 _ hx.2)
    have he1 : c*headWeight t*x.1=0 := by simp only [code] at hz; omega
    have he2 : (f+1)*code t x.2=0 := by simp only [code] at hz; omega
    have xz : x.1=0 := by rcases Int.mul_eq_zero.mp he1 with h|h; omega; exact h
    have tz : code t x.2=0 := by rcases Int.mul_eq_zero.mp he2 with h|h; omega; exact h
    exact Prod.ext xz (ih g.2.2.2.2 _ hx.2 tz)

-- Existence of signed canonical digits for every integer.
theorem signed_canonical (s : Spec) (g : Good s) (n : Int) :
    ∃ x : Vec s, Canon s x ∧ code s x=n := by
  induction s generalizing n with
  | tail f => exact ⟨n,True.intro,rfl⟩
  | step f c t ih =>
    have hb : 0<f+1 := by have := g.1; omega
    obtain ⟨k,hk⟩ := g.2.2.2.1
    let r := n%(f+1)
    let q := n/(f+1)
    have hr : 0<=r ∧ r<=f := by
      have h0 := Int.emod_nonneg n (by omega : f+1≠0)
      have h1 := Int.emod_lt_of_pos n hb
      dsimp [r]; omega
    have he : r+(f+1)*q=n := Int.emod_add_mul_ediv n (f+1)
    obtain ⟨y,hy,hcode⟩ := ih g.2.2.2.2 (q-k*r)
    refine ⟨(r,y),⟨hr,hy⟩,?_⟩
    simp only [code,hk,hcode]
    grind

-- A difference of bounded digits divisible by their base is zero.
theorem bounded_multiple (f u v k : Int) (hf : 0<=f)
    (hu : 0<=u ∧ u<=f) (hv : 0<=v ∧ v<=f)
    (h : u-v=(f+1)*k) : u=v := by
  by_cases hk : k=0
  · simp [hk] at h; omega
  · have hb : 0<=f+1 := by omega
    by_cases hpos : 0<k
    · have hle := Int.mul_le_mul_of_nonneg_left (show 1<=k by omega) hb
      simp at hle; omega
    · have hle := Int.mul_le_mul_of_nonneg_left (show k<= -1 by omega) hb
      simp at hle; omega

theorem canonical_unique (s : Spec) (g : Good s) (x y : Vec s)
    (hx : Canon s x) (hy : Canon s y) (h : code s x=code s y) : x=y := by
  induction s with
  | tail f => exact h
  | step f c t ih =>
    obtain ⟨k,hk⟩ := g.2.2.2.1
    have he : x.1-y.1=(f+1)*(code t y.2-code t x.2-k*(x.1-y.1)) := by
      simp only [code,hk] at h; grind
    have h1 := bounded_multiple f x.1 y.1 _ g.1 hx.1 hy.1 he
    have h2 : (f+1)*code t x.2=(f+1)*code t y.2 := by
      simp only [code,h1] at h; omega
    exact Prod.ext h1 (ih g.2.2.2.2 _ _ hx.2 hy.2 (Int.eq_of_mul_eq_mul_left (by have := g.1; omega) h2))

-- Normalize a nonnegative vector by successive nonnegative carries.
def normalize : (s : Spec) -> Vec s -> Vec s
  | .tail _, x => x
  | .step f c t, x => (x.1%(f+1), normalize t (incHead t (c*(x.1/(f+1))) x.2))

theorem normalize_code (s : Spec) (x : Vec s) : code s (normalize s x)=code s x := by
  induction s with
  | tail f => rfl
  | step f c t ih =>
    have he := Int.emod_add_mul_ediv x.1 (f+1)
    simp only [normalize,code,ih,inc_code]
    grind

theorem normalize_canon (s : Spec) (g : Good s) (x : Vec s) : Canon s (normalize s x) := by
  induction s with
  | tail f => trivial
  | step f c t ih =>
    have hb : 0<f+1 := by have := g.1; omega
    have h0 := Int.emod_nonneg x.1 (by omega : f+1≠0)
    have h1 := Int.emod_lt_of_pos x.1 hb
    change (0 <= x.1%(f+1) ∧ x.1%(f+1)<=f) ∧ Canon t _
    exact ⟨⟨h0,by omega⟩,ih g.2.2.2.2 _⟩

theorem normalize_nn (s : Spec) (g : Good s) (x : Vec s) (hx : NN s x) : NN s (normalize s x) := by
  induction s with
  | tail f => exact hx
  | step f c t ih =>
    have hb : 0<f+1 := by have := g.1; omega
    have h0 := Int.emod_nonneg x.1 (by omega : f+1≠0)
    have hq := Int.ediv_nonneg hx.1 (Int.le_of_lt hb)
    have hc := Int.mul_nonneg (Int.le_of_lt g.2.1) hq
    exact ⟨h0,ih g.2.2.2.2 _ (nn_inc t _ x.2 hc hx.2)⟩

-- If the normalized vector is in the box, there could not have been a
-- positive carry: look at the first receiving coordinate and induct.
theorem no_carry_into_box (s : Spec) (g : Good s) (x : Vec s) (hx : NN s x)
    (hb : Box s (normalize s x)) : normalize s x=x := by
  induction s with
  | tail f => rfl
  | step f c t ih =>
    have hbpos : 0<f+1 := by have := g.1; omega
    let q := x.1/(f+1)
    let z := incHead t (c*q) x.2
    have hq : 0<=q := Int.ediv_nonneg hx.1 (Int.le_of_lt hbpos)
    have hcz : 0<=c*q := Int.mul_nonneg (Int.le_of_lt g.2.1) hq
    have hznn : NN t z := nn_inc t _ x.2 hcz hx.2
    have hzb : Box t (normalize t z) := hb.2
    have hz : normalize t z=z := ih g.2.2.2.2 z hznn hzb
    have hhead := box_head t z (hz ▸ hzb)
    have hhead2 := nn_head t x.2 hx.2
    have hinc : head t z=head t x.2+c*q := inc_head t _ _
    have hqzero : q=0 := by
      apply Classical.byContradiction
      intro hn
      have h1 : 1<=q := by omega
      have hmul := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt g.2.1)
      have hlt := g.2.2.1
      simp at hmul
      omega
    have he : x.1%(f+1)=x.1 := by
      have h := Int.emod_add_mul_ediv x.1 (f+1)
      change x.1%(f+1)+(f+1)*q=x.1 at h
      simp [hqzero] at h
      exact h
    have hz' : z=x.2 := by
      dsimp [z]; rw [hqzero,Int.mul_zero]
      cases t <;> simp [incHead]
    exact Prod.ext he (hz.trans hz')

theorem box_singleton (s : Spec) (g : Good s) (x y : Vec s) (hx : Box s x)
    (hy : NN s y) (h : code s x=code s y) : y=x := by
  have hnorm := normalize_code s y
  have he := canonical_unique s g (normalize s y) x (normalize_canon s g y) (box_canon s x hx) (hnorm.trans h.symm)
  have hn := no_carry_into_box s g y hy (he.symm ▸ hx)
  exact hn.symm.trans he


theorem nn_plus (s : Spec) (x y : Vec s) (hx : NN s x) (hy : NN s y) :
    NN s (plus s x y) := by
  induction s with
  | tail f => exact Int.add_nonneg hx hy
  | step f c t ih => exact ⟨Int.add_nonneg hx.1 hy.1, ih _ _ hx.2 hy.2⟩

theorem last_minus (s : Spec) (x y : Vec s) :
    last s (minus s x y)=last s x-last s y := by
  induction s with
  | tail f => rfl
  | step f c t ih => exact ih _ _

theorem box_last_le (s : Spec) (x : Vec s) (hx : Box s x) :
    last s x<=last s (top s) := by
  induction s with
  | tail f => exact hx.2
  | step f c t ih => exact ih _ hx.2

theorem canon_reflect_nn (s : Spec) (x : Vec s) (hx : Canon s x)
    (hl : last s x<=last s (top s)) : NN s (minus s (top s) x) := by
  induction s with
  | tail f => exact Int.sub_nonneg.mpr hl
  | step f c t ih => exact ⟨Int.sub_nonneg.mpr hx.1.2,ih _ hx.2 hl⟩

theorem canon_code_le (s : Spec) (g : Good s) (x : Vec s) (hx : Canon s x)
    (hl : last s x<=last s (top s)) : code s x<=code s (top s) := by
  have h := nn_code s g _ (canon_reflect_nn s x hx hl)
  rw [code_minus] at h
  omega

theorem last_top_nonneg (s : Spec) (g : Good s) : 0<=last s (top s) := by
  induction s with
  | tail f => exact g
  | step f c t ih => exact ih g.2.2.2.2

theorem last_zero (s : Spec) : last s (zero s)=0 := by
  induction s with
  | tail f => rfl
  | step f c t ih => exact ih

def Img (s : Spec) (S : Vec s -> Prop) (n : Int) : Prop :=
  ∃ x, S x ∧ code s x=n

def PFv (s : Spec) (S : Vec s -> Prop) (x : Vec s) : Prop :=
  NN s x ∧ ¬S x ∧ ∀ y, S y -> y≠zero s -> S (plus s x y)

def PFi (Q : Int -> Prop) (n : Int) : Prop :=
  0<=n ∧ ¬Q n ∧ ∀ m, 0<m -> Q m -> Q (n+m)

theorem box_image_iff (s : Spec) (g : Good s) (S : Vec s -> Prop)
    (mem_nn : ∀ x, S x -> NN s x) (x : Vec s) (hx : Box s x) :
    Img s S (code s x) ↔ S x := by
  constructor
  · intro ⟨y,hy,hcode⟩
    have he := box_singleton s g x y hx (mem_nn y hy) hcode.symm
    rwa [he] at hy
  · intro h
    exact ⟨x,h,rfl⟩

theorem image_above_top (s : Spec) (g : Good s) (S : Vec s -> Prop)
    (gap_box : ∀ x, NN s x -> ¬S x -> Box s x) (n : Int)
    (hn : code s (top s)<n) : Img s S n := by
  obtain ⟨x,hx,hcode⟩ := signed_canonical s g n
  have hl : last s (top s)<last s x := by
    apply Classical.byContradiction
    intro h
    have hb := canon_code_le s g x hx (by omega)
    omega
  have hnn := canon_nn s x hx (by have := last_top_nonneg s g; omega)
  refine ⟨x,?_,hcode⟩
  apply Classical.byContradiction
  intro h
  have hb := box_last_le s x (gap_box x hnn h)
  omega

theorem pf_image_iff (s : Spec) (g : Good s) (S : Vec s -> Prop)
    (mem_nn : ∀ x, S x -> NN s x)
    (gap_box : ∀ x, NN s x -> ¬S x -> Box s x)
    (x : Vec s) (hx : Box s x) :
    PFv s S x ↔ PFi (Img s S) (code s x) := by
  constructor
  · intro hp
    refine ⟨nn_code s g x hp.1,?_,?_⟩
    · intro h
      exact hp.2.1 ((box_image_iff s g S mem_nn x hx).mp h)
    · intro m hm ⟨y,hy,hcode⟩
      have hnz : y≠zero s := by
        intro he
        rw [he,code_zero] at hcode
        omega
      exact ⟨plus s x y,hp.2.2 y hy hnz,by rw [code_plus,hcode]⟩
  · intro hp
    refine ⟨box_nn s x hx,?_,?_⟩
    · intro h
      exact hp.2.1 ⟨x,h,rfl⟩
    · intro y hy hnz
      have hm0 := nn_code s g y (mem_nn y hy)
      have hm : 0<code s y := by
        have hne : code s y≠0 := by
          intro he
          exact hnz (nn_code_zero s g y (mem_nn y hy) he)
        omega
      have hsum : Img s S (code s (plus s x y)) := by
        rw [code_plus]
        exact hp.2.2 _ hm ⟨y,hy,rfl⟩
      apply Classical.byContradiction
      intro hnot
      have hb := gap_box _ (nn_plus s x y (box_nn s x hx) (mem_nn y hy)) hnot
      exact hnot ((box_image_iff s g S mem_nn _ hb).mp hsum)

-- A gap of the ambient telescopic semigroup reflects to a member of S.
theorem negative_last_reflect (s : Spec) (g : Good s) (S : Vec s -> Prop)
    (gap_box : ∀ x, NN s x -> ¬S x -> Box s x)
    (x : Vec s) (hx : Canon s x) (hl : last s x<0) :
    S (minus s (top s) x) ∧ 0<code s (minus s (top s) x) := by
  have ht := last_top_nonneg s g
  have hnn := canon_reflect_nn s x hx (by omega)
  have hlast := last_minus s (top s) x
  constructor
  · apply Classical.byContradiction
    intro h
    have hb := box_last_le s _ (gap_box _ hnn h)
    omega
  · have hn := nn_code s g _ hnn
    have hne : code s (minus s (top s) x)≠0 := by
      intro he
      have hz := nn_code_zero s g _ hnn he
      rw [hz,last_zero] at hlast
      omega
    omega

theorem pf_surjective (s : Spec) (g : Good s) (S : Vec s -> Prop)
    (mem_nn : ∀ x, S x -> NN s x)
    (gap_box : ∀ x, NN s x -> ¬S x -> Box s x)
    (top_gap : ¬S (top s)) (n : Int) (hp : PFi (Img s S) n) :
    ∃ x, PFv s S x ∧ code s x=n := by
  obtain ⟨x,hx,hcode⟩ := signed_canonical s g n
  have hl : 0<=last s x := by
    apply Classical.byContradiction
    intro hn
    obtain ⟨hm,hpos⟩ := negative_last_reflect s g S gap_box x hx (by omega)
    have hsum := hp.2.2 _ hpos ⟨_,hm,rfl⟩
    have he : n+code s (minus s (top s) x)=code s (top s) := by rw [code_minus,hcode]; omega
    rw [he] at hsum
    exact top_gap ((box_image_iff s g S mem_nn _ (top_box s g)).mp hsum)
  have hnn := canon_nn s x hx hl
  have hnot : ¬S x := by intro h; exact hp.2.1 ⟨x,h,hcode⟩
  have hb := gap_box x hnn hnot
  refine ⟨x,?_,hcode⟩
  apply (pf_image_iff s g S mem_nn gap_box x hb).mpr
  rwa [hcode]

theorem pf_injective (s : Spec) (g : Good s) (S : Vec s -> Prop)
    (gap_box : ∀ x, NN s x -> ¬S x -> Box s x)
    (x y : Vec s) (hx : PFv s S x) (hy : PFv s S y)
    (he : code s x=code s y) : x=y :=
  (box_singleton s g x y (gap_box x hx.1 hx.2.1) hy.1 he).symm

def ASv (s : Spec) (S : Vec s -> Prop) : Prop :=
  ∀ p, PFv s S p -> p≠top s -> ∃ q, PFv s S q ∧ plus s p q=top s

def ASi (Q : Int -> Prop) (F : Int) : Prop :=
  ∀ p, PFi Q p -> p≠F -> ∃ q, PFi Q q ∧ p+q=F

theorem almost_symmetric_iff (s : Spec) (g : Good s) (S : Vec s -> Prop)
    (mem_nn : ∀ x, S x -> NN s x)
    (gap_box : ∀ x, NN s x -> ¬S x -> Box s x)
    (top_gap : ¬S (top s)) :
    ASv s S ↔ ASi (Img s S) (code s (top s)) := by
  constructor
  · intro ha p hp hne
    obtain ⟨x,hx,hcode⟩ := pf_surjective s g S mem_nn gap_box top_gap p hp
    have hxne : x≠top s := by intro h; exact hne (hcode.symm.trans (congrArg (code s) h))
    obtain ⟨y,hy,hsum⟩ := ha x hx hxne
    refine ⟨code s y,(pf_image_iff s g S mem_nn gap_box y (gap_box y hy.1 hy.2.1)).mp hy,?_⟩
    rw [← hcode,← code_plus,hsum]
  · intro ha p hp hne
    have hpimg := (pf_image_iff s g S mem_nn gap_box p (gap_box p hp.1 hp.2.1)).mp hp
    have hpc : code s p≠code s (top s) := by
      intro h
      exact hne (box_singleton s g (top s) p (top_box s g) hp.1 h.symm)
    obtain ⟨q,hq,hsum⟩ := ha _ hpimg hpc
    obtain ⟨y,hy,hcode⟩ := pf_surjective s g S mem_nn gap_box top_gap q hq
    refine ⟨y,hy,?_⟩
    apply box_singleton s g (top s) (plus s p y) (top_box s g) (nn_plus s p y hp.1 hy.1)
    rw [code_plus,hcode,hsum]

end Radix95

#print axioms Radix95.signed_canonical
#print axioms Radix95.canonical_unique
#print axioms Radix95.box_singleton
#print axioms Radix95.image_above_top
#print axioms Radix95.pf_image_iff
#print axioms Radix95.pf_surjective
#print axioms Radix95.pf_injective
#print axioms Radix95.almost_symmetric_iff
