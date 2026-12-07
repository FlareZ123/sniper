import Std.Tactic

/-! Exact integer multiplicity model for the seven generators
I = (ad, bd, cd, ace, af, bcf, df) and B = (ad, ace, af, bcf, df).
Every count is an ordinary nonnegative integer. A product with >= s factors
and at most t factors from I\B can be trimmed to s factors, hence the
model below is equivalent to literal monomial divisibility by I^t B^(s-t)
for 0 <= t <= s. The ring/associated-prime bridge is in the manuscript. -/
namespace Leaf26
set_option linter.unusedVariables false

-- Triangle on the three residual capacities a,d,f; arbitrary repeated edges.
theorem triangle (a d f k : Int) (ha : 0 <= a) (hd : 0 <= d) (hf : 0 <= f) :
    (∃ i j l : Int, 0 <= i ∧ 0 <= j ∧ 0 <= l ∧ i+j+l >= k ∧
       i+j <= a ∧ i+l <= d ∧ j+l <= f) ↔
    k <= a+d ∧ k <= a+f ∧ k <= d+f ∧ 2*k <= a+d+f := by
  constructor
  · rintro ⟨i,j,l,hi,hj,hl,hs,h1,h2,h3⟩
    omega
  · intro h
    rcases h with ⟨h1,h2,h3,h4⟩
    by_cases hk : k <= 0
    · exact ⟨0,0,0,by omega,by omega,by omega,by omega,by omega,by omega,by omega⟩
    · let j := max 0 (k-d)
      let l := max 0 (k-a)
      let i := k-j-l
      have hs : max 0 (k-f) + j + l <= k := by dsimp [j,l]; omega
      have hj : 0 <= j := by dsimp [j]; omega
      have hl : 0 <= l := by dsimp [l]; omega
      have hj' : k-d <= j := by dsimp [j]; omega
      have hl' : k-a <= l := by dsimp [l]; omega
      refine ⟨i,j,l,?_,hj,hl,?_,?_,?_,?_⟩ <;> (try dsimp [i]) <;> omega

-- Total ell for bd/cd splits into the two residual b,c capacities.
theorem leafSplit (b c ell : Int) (hb : 0 <= b) (hc : 0 <= c)
    (hl : 0 <= ell) (h : ell <= b+c) :
    ∃ j k : Int, 0 <= j ∧ 0 <= k ∧ j <= b ∧ k <= c ∧ j+k = ell := by
  refine ⟨min ell b,ell-min ell b,?_,?_,?_,?_,by omega⟩ <;> omega

-- Eliminating the three shifted variables, with a second q cost in the last bound.
theorem shifted (U V W X Y Z : Int) (hU : 0 <= U) (hV : 0 <= V)
    (hW : 0 <= W) (hX : 0 <= X) (hY : 0 <= Y) (hZ : 0 <= Z) :
    (∃ p q l : Int, 0 <= p ∧ 0 <= q ∧ 0 <= l ∧ p <= U ∧ q <= V ∧
       p+q <= W ∧ l <= X ∧ p+2*q+l <= Y ∧ Z <= p+q+l) ↔
    Z <= W+X ∧ Z <= Y ∧ Z <= U+V+X ∧ 2*Z <= Y+U+X := by
  constructor
  · rintro ⟨p,q,l,hp,hq,hl,h1,h2,h3,h4,h5,h6⟩
    omega
  · rintro ⟨h1,h2,h3,h4⟩
    let q := max 0 (Z-U-X)
    let l := min X (Z-q)
    let p := Z-q-l
    have hq : 0 <= q ∧ q <= V ∧ q <= W ∧ q <= Y-Z ∧ q <= Z := by
      dsimp [q]; omega
    have hq' : Z-U-X <= q := by dsimp [q]; omega
    rcases hq with ⟨hq0,hq1,hq2,hq3,hq4⟩
    have hl : 0 <= l ∧ l <= X ∧ l <= Z-q ∧ Z-q-l <= U ∧ Z-l <= W := by
      dsimp [l]; omega
    rcases hl with ⟨hl0,hl1,hl2,hl3,hl4⟩
    refine ⟨p,q,l,?_,hq0,hl0,?_,hq1,?_,hl1,?_,?_⟩ <;> dsimp [p] <;> omega

-- Exact generator multiplicity constraints: i=ad, j=bd, k=cd,
-- p=ace, m=af, q=bcf, l=df. j+k is the number of I-only factors.
def Mem (s t a b c d e f : Int) : Prop :=
  ∃ i j k p m q l : Int,
    0 <= i ∧ 0 <= j ∧ 0 <= k ∧ 0 <= p ∧ 0 <= m ∧ 0 <= q ∧ 0 <= l ∧
    s <= i+j+k+p+m+q+l ∧ j+k <= t ∧
    i+p+m <= a ∧ j+q <= b ∧ k+p+q <= c ∧ i+j+k+l <= d ∧ p <= e ∧ m+q+l <= f

-- Equivalent exact-s model (not merely a relaxation). Trim counts one by one.
def ExactMem (s t a b c d e f : Int) : Prop :=
  ∃ i j k p m q l : Int,
    0 <= i ∧ 0 <= j ∧ 0 <= k ∧ 0 <= p ∧ 0 <= m ∧ 0 <= q ∧ 0 <= l ∧
    s = i+j+k+p+m+q+l ∧ j+k <= t ∧
    i+p+m <= a ∧ j+q <= b ∧ k+p+q <= c ∧ i+j+k+l <= d ∧ p <= e ∧ m+q+l <= f

theorem trim (x n : Int) (hx : 0 <= x) (hn : 0 <= n) :
    0 <= min x n ∧ min x n <= x ∧ 0 <= n-min x n ∧ n-min x n <= n := by omega

theorem trimBound (x n rem : Int) (hx : 0 <= x) (hn : 0 <= n)
    (hr : 0 <= rem) (h : n <= x+rem) : n-min x n <= rem := by omega

theorem exact_iff_mem (s t a b c d e f : Int) (hs : 0 <= s) :
    ExactMem s t a b c d e f ↔ Mem s t a b c d e f := by
  constructor
  · rintro ⟨i,j,k,p,m,q,l,hi,hj,hk,hp,hm,hq,hl,h0,h1,h2,h3,h4,h5,h6,h7⟩
    exact ⟨i,j,k,p,m,q,l,hi,hj,hk,hp,hm,hq,hl,by omega,h1,h2,h3,h4,h5,h6,h7⟩
  · rintro ⟨i,j,k,p,m,q,l,hi,hj,hk,hp,hm,hq,hl,h0,h1,h2,h3,h4,h5,h6,h7⟩
    let i' := min i s
    let n1 := s-i'
    have ⟨hi'0,hi'1,hn1,_⟩ := trim i s hi hs
    have hn1' : n1 <= j+k+p+m+q+l := by dsimp [n1,i']; omega
    let j' := min j n1
    let n2 := n1-j'
    have ⟨hj'0,hj'1,hn2,_⟩ := trim j n1 hj hn1
    have hn2' : n2 <= k+p+m+q+l := by dsimp [n2,j']; omega
    let k' := min k n2
    let n3 := n2-k'
    have ⟨hk'0,hk'1,hn3,_⟩ := trim k n2 hk hn2
    have hn3' : n3 <= p+m+q+l := by dsimp [n3,k']; omega
    let p' := min p n3
    let n4 := n3-p'
    have ⟨hp'0,hp'1,hn4,_⟩ := trim p n3 hp hn3
    have hn4' : n4 <= m+q+l := by dsimp [n4,p']; omega
    let m' := min m n4
    let n5 := n4-m'
    have ⟨hm'0,hm'1,hn5,_⟩ := trim m n4 hm hn4
    have hn5' : n5 <= q+l := by dsimp [n5,m']; omega
    let q' := min q n5
    let l' := n5-q'
    have ⟨hq'0,hq'1,hl'0,_⟩ := trim q n5 hq hn5
    have hl'1 : l' <= l := by dsimp [l',q']; omega
    have heq : s = i'+j'+k'+p'+m'+q'+l' := by
      dsimp [l',n5,n4,n3,n2,n1]; omega
    refine ⟨i',j',k',p',m',q',l',hi'0,hj'0,hk'0,hp'0,hm'0,hq'0,hl'0,heq,?_,?_,?_,?_,?_,?_,?_⟩ <;> omega

-- Lower requirements from the triangle, and upper bounds from residual resources.
def P (s d f : Int) := max 0 (s-d-f)
def Q (s a d : Int) := max 0 (s-a-d)
def L (s a f : Int) := max 0 (s-a-f)
def R (s a d f : Int) := 2*s-a-d-f
def A (a e : Int) := min a e
def B (b f : Int) := min b f
def T (t d : Int) := min t d

def Triple (s t a b c d e f : Int) : Prop :=
  ∃ p q l : Int,
    P s d f <= p ∧ Q s a d <= q ∧ L s a f <= l ∧ R s a d f <= p+q+l ∧
    p <= A a e ∧ q <= B b f ∧ p+q <= c ∧ l <= T t d ∧ p+2*q+l <= b+c

theorem mem_triple (s t a b c d e f : Int) :
    Mem s t a b c d e f ↔ Triple s t a b c d e f := by
  constructor
  · rintro ⟨i,j,k,p,m,q,l,hi,hj,hk,hp,hm,hq,hl,h0,h1,h2,h3,h4,h5,h6,h7⟩
    refine ⟨p,q,j+k,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;>
      (try simp only [P,Q,L,R,A,B,T]) <;> omega
  · rintro ⟨p,q,l,hp,hq,hl,hR,ha,hb,hc,hd,he⟩
    have hp0 : 0 <= p := by unfold P at hp; omega
    have hq0 : 0 <= q := by unfold Q at hq; omega
    have hl0 : 0 <= l := by unfold L at hl; omega
    have ha0 : 0 <= a-p := by unfold A at ha; omega
    have hb0 : 0 <= b-q := by unfold B at hb; omega
    have hc0 : 0 <= c-p-q := by omega
    have hd0 : 0 <= d-l := by unfold T at hd; omega
    have hf0 : 0 <= f-q := by unfold B at hb; omega
    have h1 : s-p-q-l <= a-p+(d-l) := by unfold Q at hq; omega
    have h2 : s-p-q-l <= a-p+(f-q) := by unfold L at hl; omega
    have h3 : s-p-q-l <= d-l+(f-q) := by unfold P at hp; omega
    have h4 : 2*(s-p-q-l) <= a-p+(d-l)+(f-q) := by unfold R at hR; omega
    obtain ⟨i,m,z,hi,hm,hz,hs,hia,hid,hif⟩ :=
      (triangle (a-p) (d-l) (f-q) (s-p-q-l) ha0 hd0 hf0).2 ⟨h1,h2,h3,h4⟩
    obtain ⟨j,k,hj,hk,hjb,hkc,hjk⟩ := leafSplit (b-q) (c-p-q) l hb0 hc0 hl0 (by omega)
    have hpe : p <= e := by unfold A at ha; omega
    have hlt : l <= t := by unfold T at hd; omega
    refine ⟨i,j,k,p,m,q,z,hi,hj,hk,hp0,hm,hq0,hz,?_,?_,?_,?_,?_,?_,hpe,?_⟩ <;> omega

-- Eight inequalities, each omitting at least one of the six coordinates.
def Partial (s t a b c d e f : Int) : Prop :=
  P s d f <= A a e ∧ Q s a d <= B b f ∧ P s d f + Q s a d <= c ∧
  L s a f <= T t d ∧ P s d f + 2*Q s a d + L s a f <= b+c ∧
  R s a d f <= c+T t d ∧ R s a d f + Q s a d <= b+c ∧
  R s a d f <= A a e+B b f+T t d

def Full (s t a b c d e f : Int) : Prop :=
  2*R s a d f <= b+c+A a e+T t d

theorem triple_iff (s t a b c d e f : Int) :
    Triple s t a b c d e f ↔ Partial s t a b c d e f ∧ Full s t a b c d e f := by
  -- Abbreviate the 7 bounds to keep Omega linear.
  let p0 := P s d f
  let q0 := Q s a d
  let l0 := L s a f
  let r := R s a d f
  let aa := A a e
  let bb := B b f
  let tt := T t d
  change (∃ p q l : Int, p0 <= p ∧ q0 <= q ∧ l0 <= l ∧ r <= p+q+l ∧
    p <= aa ∧ q <= bb ∧ p+q <= c ∧ l <= tt ∧ p+2*q+l <= b+c) ↔
    (p0 <= aa ∧ q0 <= bb ∧ p0+q0 <= c ∧ l0 <= tt ∧ p0+2*q0+l0 <= b+c ∧
     r <= c+tt ∧ r+q0 <= b+c ∧ r <= aa+bb+tt) ∧ 2*r <= b+c+aa+tt
  constructor
  · rintro ⟨p,q,l,hp,hq,hl,hr,ha,hb,hc,ht,hy⟩
    omega
  · rintro ⟨⟨hU,hV,hW,hX,hY,h1,h2,h3⟩,h4⟩
    let U := aa-p0
    let V := bb-q0
    let W := c-p0-q0
    let X := tt-l0
    let Y := b+c-p0-2*q0-l0
    let Z := max 0 (r-p0-q0-l0)
    have hU' : 0 <= U := by dsimp [U]; omega
    have hV' : 0 <= V := by dsimp [V]; omega
    have hW' : 0 <= W := by dsimp [W]; omega
    have hX' : 0 <= X := by dsimp [X]; omega
    have hY' : 0 <= Y := by dsimp [Y]; omega
    have hZ' : 0 <= Z := by dsimp [Z]; omega
    have hs : Z <= W+X ∧ Z <= Y ∧ Z <= U+V+X ∧ 2*Z <= Y+U+X := by
      dsimp [U,V,W,X,Y,Z]; omega
    obtain ⟨p,q,l,hp,hq,hl,ha,hb,hc,ht,hy,hz⟩ :=
      (shifted U V W X Y Z hU' hV' hW' hX' hY' hZ').2 hs
    have hr : r-p0-q0-l0 <= Z := by dsimp [Z]; omega
    dsimp [U,V,W,X,Y] at ha hb hc ht hy
    refine ⟨p+p0,q+q0,l+l0,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> omega

theorem mem_iff (s t a b c d e f : Int) :
    Mem s t a b c d e f ↔ Partial s t a b c d e f ∧ Full s t a b c d e f :=
  (mem_triple s t a b c d e f).trans (triple_iff s t a b c d e f)

def Socle (s t a b c d e f : Int) : Prop :=
  ¬Mem s t a b c d e f ∧
  Mem s t (a+1) b c d e f ∧ Mem s t a (b+1) c d e f ∧
  Mem s t a b (c+1) d e f ∧ Mem s t a b c (d+1) e f ∧
  Mem s t a b c d (e+1) f ∧ Mem s t a b c d e (f+1)

theorem partial_mono (s t t' a a' b b' c c' d d' e e' f f' : Int)
    (ht : t <= t') (ha : a <= a') (hb : b <= b') (hc : c <= c')
    (hd : d <= d') (he : e <= e') (hf : f <= f')
    (h : Partial s t a b c d e f) : Partial s t' a' b' c' d' e' f' := by
  have hp : P s d' f' <= P s d f := by unfold P; omega
  have hq : Q s a' d' <= Q s a d := by unfold Q; omega
  have hl : L s a' f' <= L s a f := by unfold L; omega
  have hr : R s a' d' f' <= R s a d f := by unfold R; omega
  have hA : A a e <= A a' e' := by unfold A; omega
  have hB : B b f <= B b' f' := by unfold B; omega
  have hT : T t d <= T t' d' := by unfold T; omega
  rcases h with ⟨h1,h2,h3,h4,h5,h6,h7,h8⟩
  exact ⟨by omega,by omega,by omega,by omega,by omega,by omega,by omega,by omega⟩

theorem socle_iff (s t a b c d e f : Int) :
    Socle s t a b c d e f ↔ Partial s t a b c d e f ∧
      e < a ∧ t < d ∧ 2*R s a d f = b+c+e+t+1 := by
  constructor
  · rintro ⟨hn,ha,hb,hc,hd,he,hf⟩
    obtain ⟨pa,fa⟩ := (mem_iff s t (a+1) b c d e f).mp ha
    obtain ⟨pb,fb⟩ := (mem_iff s t a (b+1) c d e f).mp hb
    obtain ⟨pc,fc⟩ := (mem_iff s t a b (c+1) d e f).mp hc
    obtain ⟨pd,fd⟩ := (mem_iff s t a b c (d+1) e f).mp hd
    obtain ⟨pe,fe⟩ := (mem_iff s t a b c d (e+1) f).mp he
    obtain ⟨pf,ff⟩ := (mem_iff s t a b c d e (f+1)).mp hf
    rcases pa with ⟨pa1,pa2,pa3,pa4,pa5,pa6,pa7,pa8⟩
    rcases pb with ⟨pb1,pb2,pb3,pb4,pb5,pb6,pb7,pb8⟩
    rcases pc with ⟨pc1,pc2,pc3,pc4,pc5,pc6,pc7,pc8⟩
    rcases pe with ⟨pe1,pe2,pe3,pe4,pe5,pe6,pe7,pe8⟩
    have hp : Partial s t a b c d e f := ⟨pb1,pe2,pb3,pb4,pe5,pb6,pe7,pc8⟩
    have hfull : ¬Full s t a b c d e f := fun h => hn ((mem_iff s t a b c d e f).mpr ⟨hp,h⟩)
    unfold Full at hfull fb fe
    have hgap : 2*R s a d f = b+c+A a e+T t d+1 := by omega
    have he' : e < a := by unfold A at fe hgap; omega
    have hd' : t < d := by
      by_cases hdt : d <= t
      · have ht : T t d = d := by unfold T; omega
        have hr : R s a d f <= P s d f + d + Q s a d := by unfold R P Q; omega
        have hp1 : P s d f <= A a e := hp.1
        have hp7 : R s a d f + Q s a d <= b+c := hp.2.2.2.2.2.2.1
        omega
      · omega
    have hA : A a e = e := by unfold A; omega
    have hT : T t d = t := by unfold T; omega
    exact ⟨hp,he',hd',by omega⟩
  · rintro ⟨hp,he,hd,hr⟩
    have hA : A a e = e := by unfold A; omega
    have hT : T t d = t := by unfold T; omega
    have hn : ¬Mem s t a b c d e f := by
      intro h; have hfull := (mem_iff s t a b c d e f).mp h |>.2
      unfold Full at hfull; omega
    refine ⟨hn,?_,?_,?_,?_,?_,?_⟩
    all_goals
      apply (mem_iff _ _ _ _ _ _ _ _).mpr
      constructor
      · apply partial_mono s t _ a _ b _ c _ d _ e _ f _ <;> first | exact hp | omega
      · unfold Full R A T at *
        omega

theorem next_slice (s t a b c d e f : Int) (h : Socle s t a b c d e f) :
    Mem s (t+1) a b c d e f := by
  rcases (socle_iff s t a b c d e f).mp h with ⟨hp,he,hd,hr⟩
  apply (mem_iff s (t+1) a b c d e f).mpr
  constructor
  · apply partial_mono s t _ a _ b _ c _ d _ e _ f _ <;> first | exact hp | omega
  · unfold Full A T; omega

-- Unique parameter family (e is the fifth coordinate, not a new parameter).
def Params (s t a b c d e f : Int) : Prop :=
  0 <= e ∧ 1 <= t ∧ ∃ h k alpha beta v u w : Int,
    1 <= h ∧ 1 <= k ∧ k = s-t-e-h ∧
    0 <= alpha ∧ 0 <= beta ∧ alpha+beta = t-1 ∧
    1 <= v ∧ v <= k ∧ 0 <= u ∧ u <= k-1 ∧ 1 <= w ∧ w <= k ∧ v+u+w = 2*k ∧
    a=e+v ∧ b=h+alpha ∧ c=e+h+beta ∧ d=t+w ∧ f=h+u

theorem socle_param_iff (s t a b c d e f : Int) (he0 : 0 <= e) :
    Socle s t a b c d e f ↔ Params s t a b c d e f := by
  constructor
  · intro hs
    rcases (socle_iff s t a b c d e f).mp hs with ⟨hp,he,hd,hr⟩
    rcases hp with ⟨h1,h2,h3,h4,h5,h6,h7,h8⟩
    have hA : A a e = e := by unfold A; omega
    have hT : T t d = t := by unfold T; omega
    let h := R s a d f - e - t
    let k := s-t-e-h
    let alpha := b-h
    let beta := c-e-h
    let v := a-e
    let u := f-h
    let w := d-t
    have hh : Q s a d + 1 <= h := by dsimp [h]; omega
    have hQ : 0 <= Q s a d := by unfold Q; omega
    have hb : h <= b := by unfold B at h8; dsimp [h]; omega
    have hf : h <= f := by unfold B at h8; dsimp [h]; omega
    have hc : e+h <= c := by dsimp [h]; omega
    have hsum : alpha+beta=t-1 := by dsimp [alpha,beta,h]; omega
    have hvuw : v+u+w=2*k := by dsimp [v,u,w,k,h]; unfold R; omega
    have hv : v <= k := by unfold P at h1; dsimp [v,k,h]; unfold R; omega
    have hu : u <= k-1 := by unfold Q at hh; dsimp [u,k,h] at *; unfold R at *; omega
    have hw : w <= k := by unfold L at h4; dsimp [w,k,h]; unfold R; omega
    refine ⟨he0,by omega,h,k,alpha,beta,v,u,w,by omega,?_,rfl,?_,?_,hsum,?_,hv,?_,hu,?_,hw,hvuw,?_,?_,?_,?_,?_⟩ <;>
      (try dsimp [v,u,w,alpha,beta]) <;> omega
  · rintro ⟨he,ht,h,k,alpha,beta,v,u,w,hh,hk,hke,hal,hbe,hab,hv0,hv1,hu0,hu1,hw0,hw1,hsum,ha,hb,hc,hd,hf⟩
    have hA : A a e = e := by unfold A; omega
    have hT : T t d = t := by unfold T; omega
    have hR : R s a d f = e+t+h := by unfold R; omega
    have hP : P s d f <= e := by unfold P; omega
    have hQ : Q s a d <= h-1 := by unfold Q; omega
    have hL : L s a f <= t := by unfold L; omega
    have hB : h <= B b f := by unfold B; omega
    apply (socle_iff s t a b c d e f).mpr
    exact ⟨⟨by omega,by omega,by omega,by omega,by omega,by omega,by omega,by omega⟩,by omega,by omega,by omega⟩

theorem socle_range (s t a b c d e f : Int) (he : 0 <= e)
    (h : Socle s t a b c d e f) : 1 <= t ∧ t <= s-2 := by
  obtain ⟨_,ht,h,k,alpha,beta,v,u,w,hh,hk,hke,_⟩ := (socle_param_iff s t a b c d e f he).mp h
  exact ⟨ht,by omega⟩

theorem witness_all_s (s : Int) (hs : 3 <= s) :
    Socle s 1 (s-2) 1 1 (s-1) 0 1 ∧ Mem s 2 (s-2) 1 1 (s-1) 0 1 := by
  have h : Socle s 1 (s-2) 1 1 (s-1) 0 1 := by
    apply (socle_param_iff s 1 (s-2) 1 1 (s-1) 0 1 (by omega)).mpr
    refine ⟨by omega,by omega,1,s-2,0,0,s-2,0,s-2,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> omega
  exact ⟨h,next_slice s 1 (s-2) 1 1 (s-1) 0 1 h⟩

end Leaf26
#print axioms Leaf26.triangle
#print axioms Leaf26.shifted
#print axioms Leaf26.exact_iff_mem
#print axioms Leaf26.mem_iff

#print axioms Leaf26.socle_iff
#print axioms Leaf26.next_slice

#print axioms Leaf26.socle_param_iff
#print axioms Leaf26.socle_range
#print axioms Leaf26.witness_all_s
