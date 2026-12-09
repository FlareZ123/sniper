import Std

/-! Agent 62: literal finite-coordinate Euclidean equality skeleton.
No differentiability, integration or compactness axioms are asserted.
The length variables are nonnegative scalars whose squares equal actual
finite sums of coordinate squares. No norm or equality oracle is used. -/
namespace NakanoCompactness62
open Lean.Grind
set_option linter.unusedSectionVars false

variable {K : Type} [Field K] [LE K] [LT K]
  [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K]
variable {I : Type}

def sumOn (S : List I) (f : I → K) : K := (S.map f).sum

def sqLen (S : List I) (f : I → K) : K := sumOn S (fun i => f i * f i)

def dot (S : List I) (f g : I → K) : K := sumOn S (fun i => f i * g i)

theorem sumOn_add (S : List I) (f g : I → K) :
    sumOn S (fun i => f i + g i) = sumOn S f + sumOn S g := by
  induction S with
  | nil => simp [sumOn]; grind
  | cons i S ih => simp only [sumOn,List.map_cons,List.sum_cons] at *; grind

theorem sumOn_mul (S : List I) (f : I → K) (c : K) :
    sumOn S (fun i => c * f i) = c * sumOn S f := by
  induction S with
  | nil => simp [sumOn]; grind
  | cons i S ih => simp only [sumOn,List.map_cons,List.sum_cons] at *; grind

theorem sumOn_congr (S : List I) (f g : I → K)
    (h : ∀ i ∈ S, f i = g i) : sumOn S f = sumOn S g := by
  induction S with
  | nil => rfl
  | cons i S ih =>
    have he := h i (by simp)
    have ht := ih (fun j hj => h j (by simp [hj]))
    simp only [sumOn,List.map_cons,List.sum_cons] at *
    rw [he,ht]

theorem sumOn_nonneg (S : List I) (f : I → K)
    (h : ∀ i ∈ S, 0 ≤ f i) : 0 ≤ sumOn S f := by
  induction S with
  | nil => simp [sumOn]
  | cons i S ih =>
    have hi := h i (by simp)
    have ht := ih (fun j hj => h j (by simp [hj]))
    simp only [sumOn,List.map_cons,List.sum_cons] at *
    grind

theorem sumOn_eq_zero (S : List I) (f : I → K)
    (h : ∀ i ∈ S, 0 ≤ f i) (hz : sumOn S f = 0) :
    ∀ i ∈ S, f i = 0 := by
  induction S with
  | nil => simp
  | cons i S ih =>
    have hi := h i (by simp)
    have ht : ∀ j ∈ S, 0 ≤ f j := fun j hj => h j (by simp [hj])
    have hs := sumOn_nonneg S f ht
    have he : f i + sumOn S f = 0 := by simpa [sumOn] using hz
    have hfi : f i = 0 := by grind
    have htail : sumOn S f = 0 := by grind
    intro j hj
    rcases List.mem_cons.mp hj with rfl | hj
    · exact hfi
    · exact ih ht htail j hj

theorem sqLen_zero (S : List I) (f : I → K) (hz : sqLen S f = 0) :
    ∀ i ∈ S, f i = 0 := by
  have h := sumOn_eq_zero S (fun i => f i * f i) (by intro i hi; exact (OrderedRing.mul_nonneg_iff).2 (by grind)) hz
  intro i hi
  have he := h i hi
  grind

theorem sqLen_add (S : List I) (f g : I → K) :
    sqLen S (fun i => f i+g i)=sqLen S f+sqLen S g+2*dot S f g := by
  induction S with
  | nil => simp [sqLen,dot,sumOn]; grind
  | cons i S ih =>
    simp only [sqLen,dot,sumOn,List.map_cons,List.sum_cons] at *
    grind

theorem sqLen_scaled_diff (S : List I) (f g : I → K) (a b : K) :
    sqLen S (fun i => b*f i-a*g i) =
      b*b*sqLen S f+a*a*sqLen S g-2*a*b*dot S f g := by
  induction S with
  | nil => simp [sqLen,dot,sumOn]; grind
  | cons i S ih =>
    simp only [sqLen,dot,sumOn,List.map_cons,List.sum_cons] at *
    grind

-- A zero triangle deficit implies positive collinearity of the actual vectors.
theorem triangle_zero (S : List I) (f g : I → K) (a b : K)
    (hf : sqLen S f=a*a) (hg : sqLen S g=b*b)
    (hfg : sqLen S (fun i => f i+g i)=(a+b)*(a+b)) :
    ∀ i∈S, b*f i=a*g i := by
  have h := sqLen_add S f g
  have hd : dot S f g=a*b := by grind
  have hdiff := sqLen_scaled_diff S f g a b
  have hz : sqLen S (fun i => b*f i-a*g i)=0 := by grind
  intro i hi
  have he := sqLen_zero S (fun i => b*f i-a*g i) hz i hi
  grind

-- Exact Fréchet identity from literal coordinates, no norm axioms.
theorem frechet (S : List I) (x y z : I → K) :
    sqLen S (fun i=>x i+y i)+sqLen S (fun i=>x i+z i)+sqLen S (fun i=>y i+z i)=
      sqLen S x+sqLen S y+sqLen S z+sqLen S (fun i=>x i+y i+z i) := by
  induction S with
  | nil => simp [sqLen,sumOn]; grind
  | cons i S ih => simp only [sqLen,sumOn,List.map_cons,List.sum_cons] at *; grind

theorem sumOn_zero (S : List I) : sumOn S (fun _ => (0:K)) = 0 := by
  induction S with
  | nil => rfl
  | cons i S ih => simp only [sumOn,List.map_cons,List.sum_cons] at *; grind

-- A star of three zero-deficit edges cannot occur with four nonzero
-- vectors whose sum is zero. All three are positively proportional to
-- the center, so the center must vanish coordinatewise.
theorem no_star (S : List I) (x y z w : I → K) (a b c d : K)
    (ha : 0<a) (hb : 0<b) (hc : 0<c) (hd : 0<d)
    (hx : sqLen S x=a*a)
    (hzero : ∀ i∈S, x i+y i+z i+w i=0)
    (hxy : ∀ i∈S, b*x i=a*y i)
    (hxz : ∀ i∈S, c*x i=a*z i)
    (hxw : ∀ i∈S, d*x i=a*w i) : False := by
  have hW : 0<a+b+c+d := by grind
  have hxx : ∀ i∈S, x i=0 := by
    intro i hi
    have h1 := hzero i hi
    have h2 := hxy i hi
    have h3 := hxz i hi
    have h4 := hxw i hi
    have hp : (a+b+c+d)*x i=0 := by grind
    grind
  have hsum : sqLen S x=0 := by
    unfold sqLen
    have he := sumOn_congr S (fun i => x i*x i) (fun _ => (0:K)) (by intro i hi; rw [hxx i hi]; grind)
    rw [he,sumOn_zero]
  have hap := OrderedRing.mul_pos ha ha
  grind

-- Triangle inequality for the supplied literal squared lengths (positive
-- input lengths; the pair-sum length may be zero).
theorem triangle_le (S : List I) (f g : I → K) (a b p : K)
    (ha : 0<a) (hb : 0<b) (hp : 0≤p)
    (hf : sqLen S f=a*a) (hg : sqLen S g=b*b)
    (hfg : sqLen S (fun i => f i+g i)=p*p) : p≤a+b := by
  have h := sqLen_add S f g
  have hd := sqLen_scaled_diff S f g a b
  have hn : 0≤sqLen S (fun i=>b*f i-a*g i) := by
    apply sumOn_nonneg
    intro i hi
    exact (OrderedRing.mul_nonneg_iff).2 (by grind)
  have he : sqLen S (fun i=>b*f i-a*g i)=2*a*b*(a*b-dot S f g) := by grind
  have hab := OrderedRing.mul_pos (OrderedRing.mul_pos (show (0:K)<2 by grind) ha) hb
  rw [he] at hn
  have hab' := (OrderedRing.mul_nonneg_iff.mp hn)
  have hdot : dot S f g≤a*b := by grind
  have hps : p*p≤(a+b)*(a+b) := by grind
  by_cases hlt : p≤a+b
  · exact hlt
  · have hpp := OrderedRing.mul_pos (show 0<p-(a+b) by grind) (show 0<p+(a+b) by grind)
    grind

def ray (S : List I) (f g : I → K) (a b : K) : Prop := ∀ i∈S, b*f i=a*g i

theorem ray_sym (S : List I) (f g : I → K) (a b : K) (h : ray S f g a b) : ray S g f b a := by
  intro i hi
  exact (h i hi).symm

theorem ray_trans (S : List I) (f g h : I → K) (a b c : K)
    (hb : 0<b) (hfg : ray S f g a b) (hgh : ray S g h b c) : ray S f h a c := by
  intro i hi
  have h1 := hfg i hi
  have h2 := hgh i hi
  grind

-- Complementary pair sums have identical literal squared length.
theorem complement_sqLen (S : List I) (x y z w : I → K)
    (hz : ∀ i∈S, x i+y i+z i+w i=0) :
    sqLen S (fun i=>x i+y i)=sqLen S (fun i=>z i+w i) := by
  apply sumOn_congr
  intro i hi
  have he := hz i hi
  grind

theorem last_sqLen (S : List I) (x y z w : I → K)
    (hz : ∀ i∈S, x i+y i+z i+w i=0) :
    sqLen S (fun i=>x i+y i+z i)=sqLen S w := by
  apply sumOn_congr
  intro i hi
  have he := hz i hi
  grind

theorem zero_product_deficit (u v : K) (hu : 0≤u) (hv : 0≤v) (h : u*v=0) : u=0∨v=0 := by
  by_cases h0 : u=0
  · exact Or.inl h0
  · by_cases h1 : v=0
    · exact Or.inr h1
    · have hp := OrderedRing.mul_pos (show 0<u by grind) (show 0<v by grind)
      grind

theorem zero_sum_three_nonneg (u v w : K) (hu : 0≤u) (hv : 0≤v) (hw : 0≤w)
    (h : u+v+w=0) : u=0 ∧ v=0 ∧ w=0 := by grind

-- All four actual vectors nonzero, four-sum zero, seven actual lengths
-- and equality in Hlawka. Exactly the positive-triple alternatives are
-- forced, rather than merely an abstract matching-edge classification.
theorem equality_positive_triple (S : List I) (x y z w : I → K)
    (a b c d P Q R : K) (ha : 0<a) (hb : 0<b) (hc : 0<c) (hd : 0<d)
    (hP : 0≤P) (hQ : 0≤Q) (hR : 0≤R)
    (hx : sqLen S x=a*a) (hy : sqLen S y=b*b)
    (hz : sqLen S z=c*c) (hw : sqLen S w=d*d)
    (hxy : sqLen S (fun i=>x i+y i)=P*P)
    (hxz : sqLen S (fun i=>x i+z i)=Q*Q)
    (hyz : sqLen S (fun i=>y i+z i)=R*R)
    (hzero : ∀ i∈S, x i+y i+z i+w i=0)
    (heq : a+b+c+d=P+Q+R) :
    (ray S x y a b ∧ ray S x z a c) ∨
    (ray S x y a b ∧ ray S x w a d) ∨
    (ray S x z a c ∧ ray S x w a d) ∨
    (ray S y z b c ∧ ray S y w b d) := by
  have hzw := complement_sqLen S x y z w hzero
  have hyw := complement_sqLen S x z y w (by intro i hi; have h:=hzero i hi; grind)
  have hxw := complement_sqLen S y z x w (by intro i hi; have h:=hzero i hi; grind)
  rw [hxy] at hzw
  rw [hxz] at hyw
  rw [hyz] at hxw
  have txy := triangle_le S x y a b P ha hb hP hx hy hxy
  have tzw := triangle_le S z w c d P hc hd hP hz hw hzw.symm
  have txz := triangle_le S x z a c Q ha hc hQ hx hz hxz
  have tyw := triangle_le S y w b d Q hb hd hQ hy hw hyw.symm
  have tyz := triangle_le S y z b c R hb hc hR hy hz hyz
  have txw := triangle_le S x w a d R ha hd hR hx hw hxw.symm
  have hf := frechet S x y z
  rw [hxy,hxz,hyz,hx,hy,hz,last_sqLen S x y z w hzero,hw] at hf
  have hprod : (a+b-P)*(c+d-P)+(a+c-Q)*(b+d-Q)+(b+c-R)*(a+d-R)=0 := by grind
  have hnon1 := OrderedRing.mul_nonneg (show 0≤a+b-P by grind) (show 0≤c+d-P by grind)
  have hnon2 := OrderedRing.mul_nonneg (show 0≤a+c-Q by grind) (show 0≤b+d-Q by grind)
  have hnon3 := OrderedRing.mul_nonneg (show 0≤b+c-R by grind) (show 0≤a+d-R by grind)
  have hpz := zero_sum_three_nonneg _ _ _ hnon1 hnon2 hnon3 hprod
  have hz1 := zero_product_deficit (a+b-P) (c+d-P) (by grind) (by grind) hpz.1
  have hz2 := zero_product_deficit (a+c-Q) (b+d-Q) (by grind) (by grind) hpz.2.1
  have hz3 := zero_product_deficit (b+c-R) (a+d-R) (by grind) (by grind) hpz.2.2
  have h1 : a+b=P ∨ c+d=P := by rcases hz1 with h|h <;> grind
  have h2 : a+c=Q ∨ b+d=Q := by rcases hz2 with h|h <;> grind
  have h3 : b+c=R ∨ a+d=R := by rcases hz3 with h|h <;> grind
  have rxy : a+b=P → ray S x y a b := by intro h; exact triangle_zero S x y a b hx hy (by rw [hxy,h])
  have rzw : c+d=P → ray S z w c d := by intro h; exact triangle_zero S z w c d hz hw (by rw [←hzw,h])
  have rxz : a+c=Q → ray S x z a c := by intro h; exact triangle_zero S x z a c hx hz (by rw [hxz,h])
  have ryw : b+d=Q → ray S y w b d := by intro h; exact triangle_zero S y w b d hy hw (by rw [←hyw,h])
  have ryz : b+c=R → ray S y z b c := by intro h; exact triangle_zero S y z b c hy hz (by rw [hyz,h])
  have rxw : a+d=R → ray S x w a d := by intro h; exact triangle_zero S x w a d hx hw (by rw [←hxw,h])
  rcases h1 with h1|h1
  · have xy := rxy h1
    rcases h2 with h2|h2
    · have xz := rxz h2
      exact Or.inl ⟨xy,xz⟩
    · have yw := ryw h2
      rcases h3 with h3|h3
      · have yz := ryz h3
        exact False.elim (no_star S y x z w b a c d hb ha hc hd hy
          (by intro i hi; have h:=hzero i hi; grind) (ray_sym S x y a b xy) yz yw)
      · exact Or.inr (Or.inl ⟨xy,rxw h3⟩)
  · have zw := rzw h1
    rcases h2 with h2|h2
    · have xz := rxz h2
      rcases h3 with h3|h3
      · have yz := ryz h3
        exact False.elim (no_star S z x y w c a b d hc ha hb hd hz
          (by intro i hi; have h:=hzero i hi; grind) (ray_sym S x z a c xz) (ray_sym S y z b c yz) zw)
      · exact Or.inr (Or.inr (Or.inl ⟨xz,rxw h3⟩))
    · have yw := ryw h2
      rcases h3 with h3|h3
      · exact Or.inr (Or.inr (Or.inr ⟨ryz h3,yw⟩))
      · have xw := rxw h3
        exact False.elim (no_star S w x y z d a b c hd ha hb hc hw
          (by intro i hi; have h:=hzero i hi; grind)
          (ray_sym S x w a d xw) (ray_sym S y w b d yw) (ray_sym S z w c d zw))

#print axioms triangle_le
#print axioms equality_positive_triple
#print axioms triangle_zero
#print axioms frechet
#print axioms no_star
end NakanoCompactness62
