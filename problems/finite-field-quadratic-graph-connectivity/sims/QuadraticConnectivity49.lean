import Std
open Lean.Grind

namespace QuadraticConnectivity49

-- Literal edge rule from the original question.
def Q {K : Type} [CommRing K] (b x y : K) : K := x*x + b*x*y + y*y

def Edge {K : Type} [CommRing K] (V : K → Prop) (b x y : K) : Prop :=
  x ≠ y ∧ V (Q b x y)

inductive Reach {K : Type} [CommRing K] (V : K → Prop) (b : K) : K → K → Prop where
  | refl (x : K) : Reach V b x x
  | step {x y z : K} : Reach V b x y → Edge V b y z → Reach V b x z

-- The special coefficient -2 makes the graph a difference graph.
theorem minusTwo {K : Type} [CommRing K] (x y : K) :
    Q (-2) x y = (y-x)*(y-x) := by
  simp [Q]
  grind

theorem plusTwo {K : Type} [CommRing K] (x y : K) :
    Q 2 x y = (y+x)*(y+x) := by
  simp [Q]
  grind

-- Any additive subgroup containing the roots contains the whole zero component.
theorem difference_component_bound {K : Type} [CommRing K] (V U : K → Prop)
    (h0 : U 0) (hadd : ∀ x y, U x → U y → U (x+y))
    (hroot : ∀ s, V (s*s) → U s) {z : K}
    (h : Reach V (-2) 0 z) : U z := by
  induction h with
  | refl => exact h0
  | @step y z hxy hyz ih =>
    have he := hyz.2
    rw [minusTwo] at he
    have hdiff := hroot (z-y) he
    have hsum := hadd y (z-y) ih hdiff
    have hh : y+(z-y)=z := by grind
    rw [hh] at hsum
    exact hsum

-- If V is closed under base scalar multiplication, all linear combinations
-- of roots are reachable.  Use an explicit additive walk construction rather
-- than assuming a graph-theoretic connectivity theorem.
inductive Span {K : Type} [CommRing K] (F S : K → Prop) : K → Prop where
  | zero : Span F S 0
  | gen {x : K} : S x → Span F S x
  | add {x y : K} : Span F S x → Span F S y → Span F S (x+y)
  | smul {a x : K} : F a → Span F S x → Span F S (a*x)

def Root {K : Type} [CommRing K] (V : K → Prop) (s : K) : Prop := V (s*s)

theorem reach_trans {K : Type} [CommRing K] (V : K → Prop) (b : K)
    {x y z : K} (hxy : Reach V b x y) (hyz : Reach V b y z) : Reach V b x z := by
  induction hyz with
  | refl => exact hxy
  | step _ he ih => exact Reach.step ih he

theorem root_step {K : Type} [CommRing K] (V : K → Prop) (x s : K)
    (hs : Root V s) : Reach V (-2) x (x+s) := by
  by_cases he : x=x+s
  · rw [← he]
    exact Reach.refl x
  · apply Reach.step (Reach.refl x)
    refine ⟨he, ?_⟩
    rw [minusTwo]
    have hh : x+s-x=s := by grind
    rw [hh]
    exact hs

theorem span_reach {K : Type} [CommRing K] (F V : K → Prop)
    (hfm : ∀ a b, F a → F b → F (a*b))
    (hvs : ∀ a v, F a → V v → V (a*v))
    {z : K} (hz : Span F (Root V) z) :
    ∀ a x, F a → Reach V (-2) x (x+a*z) := by
  induction hz with
  | zero =>
    intro a x ha
    have he : x+a*0=x := by grind
    rw [he]
    exact Reach.refl x
  | @gen z hroot =>
    intro a x ha
    apply root_step
    unfold Root at *
    have hh : (a*z)*(a*z)=(a*a)*(z*z) := by grind
    rw [hh]
    exact hvs (a*a) (z*z) (hfm a a ha ha) hroot
  | @add y z _ _ ihy ihz =>
    intro a x ha
    have h1 := ihy a x ha
    have h2 := ihz a (x+a*y) ha
    have ht := reach_trans V (-2) h1 h2
    have he : x+a*y+a*z=x+a*(y+z) := by grind
    rw [he] at ht
    exact ht
  | @smul c z hc _ ih =>
    intro a x ha
    have h := ih (a*c) x (hfm a c ha hc)
    have he : x+(a*c)*z=x+a*(c*z) := by grind
    rw [he] at h
    exact h

theorem difference_connected_of_span {K : Type} [CommRing K] (F V : K → Prop)
    (hf1 : F 1) (hfm : ∀ a b, F a → F b → F (a*b))
    (hvs : ∀ a v, F a → V v → V (a*v))
    (hspan : ∀ z, Span F (Root V) z) : ∀ x y, Reach V (-2) x y := by
  intro x y
  have h := span_reach F V hfm hvs (hspan (y-x)) 1 x hf1
  have he : x+1*(y-x)=y := by grind
  rw [he] at h
  exact h

-- Quadratic-subfield split: (a+b*t)^2 in the base forces one coordinate zero.
-- The premise says the mixed coefficient vanishes, as it does in the basis
-- {1,t} when t^2 belongs to the base and t does not.
theorem quadratic_mixed_coefficient {K : Type} [CommRing K] (a b t : K) :
    (a+b*t)*(a+b*t) = a*a + b*b*(t*t) + (2*a*b)*t := by grind

theorem quadratic_branch {K : Type} [Field K] (a b t : K)
    (h2 : (2 : K) ≠ 0) (hc : 2*a*b=0) :
    a+b*t=a ∨ a+b*t=b*t := by
  by_cases ha : a=0
  · right
    grind
  · left
    have hb : b=0 := by grind
    grind

theorem square_scale {K : Type} [CommRing K] (s u : K) :
    (s*u)*(s*u)=(s*s)*(u*u) := by grind

-- Character separation for a finite set of binary sign patterns.
-- Missing patterns may be assigned the value zero. No analytic hypothesis is
-- built into this theorem: the sigma maps need only preserve 0 and addition.
def maskSum {K : Type} [CommRing K] : Nat → (List Bool → K) → K
  | 0, f => f []
  | n+1, f => maskSum n (fun bs => f (false :: bs)) + maskSum n (fun bs => f (true :: bs))

theorem map_maskSum {K : Type} [CommRing K] (g : K → K)
    (ha : ∀ x y, g (x+y)=g x+g y) (n : Nat) (f : List Bool → K) :
    g (maskSum n f) = maskSum n (fun bs => g (f bs)) := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    simp only [maskSum, ha, ih]

theorem neg_maskSum {K : Type} [CommRing K] (n : Nat) (f : List Bool → K) :
    maskSum n (fun bs => -f bs) = -maskSum n f := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    simp only [maskSum, ih]
    grind

theorem maskSum_congr {K : Type} [CommRing K] (n : Nat) (f g : List Bool → K)
    (h : ∀ bs, bs.length=n → f bs=g bs) : maskSum n f=maskSum n g := by
  induction n generalizing f g with
  | zero => exact h [] rfl
  | succ n ih =>
    simp only [maskSum]
    rw [ih (fun bs => f (false::bs)) (fun bs => g (false::bs)) (by intro bs hbs; exact h _ (by simp [hbs]))]
    rw [ih (fun bs => f (true::bs)) (fun bs => g (true::bs)) (by intro bs hbs; exact h _ (by simp [hbs]))]

theorem independent_sign_patterns {K : Type} [Field K] (h2 : (2 : K) ≠ 0)
    (n : Nat) (f : List Bool → K) (sigma : Nat → K → K)
    (h0 : ∀ j, sigma j 0=0)
    (ha : ∀ j x y, sigma j (x+y)=sigma j x+sigma j y)
    (hs : ∀ j bs, j<n → bs.length=n →
       sigma j (f bs) = if bs[j]? = some true then -f bs else f bs)
    (hz : maskSum n f=0) : ∀ bs, bs.length=n → f bs=0 := by
  induction n generalizing f sigma with
  | zero =>
    intro bs hbs
    have hnil : bs=[] := List.length_eq_zero_iff.mp hbs
    subst bs
    exact hz
  | succ n ih =>
    let fp := fun bs => f (false::bs)
    let fm := fun bs => f (true::bs)
    let p := maskSum n fp
    let m := maskSum n fm
    have hplus : p+m=0 := hz
    have hp : sigma 0 p=p := by
      change sigma 0 (maskSum n fp)=maskSum n fp
      rw [map_maskSum _ (ha 0)]
      apply maskSum_congr
      intro bs hbs
      have hh := hs 0 (false::bs) (by omega) (by simp [hbs])
      simpa [fp] using hh
    have hm : sigma 0 m = -m := by
      change sigma 0 (maskSum n fm) = -maskSum n fm
      rw [map_maskSum _ (ha 0), ← neg_maskSum]
      apply maskSum_congr
      intro bs hbs
      have hh := hs 0 (true::bs) (by omega) (by simp [hbs])
      simpa [fm] using hh
    have hminus : p-m=0 := by
      have hh := congrArg (sigma 0) hplus
      rw [ha, hp, hm, h0] at hh
      grind
    have hp0 : p=0 := by grind
    have hm0 : m=0 := by grind
    have htail0 : ∀ j, (sigma (j+1)) 0=0 := fun j => h0 (j+1)
    have htaila : ∀ j x y, sigma (j+1) (x+y)=sigma (j+1) x+sigma (j+1) y := fun j => ha (j+1)
    have htailp : ∀ j bs, j<n → bs.length=n →
        sigma (j+1) (fp bs) = if bs[j]? = some true then -fp bs else fp bs := by
      intro j bs hj hbs
      have hh := hs (j+1) (false::bs) (by omega) (by simp [hbs])
      simpa [fp] using hh
    have htailm : ∀ j bs, j<n → bs.length=n →
        sigma (j+1) (fm bs) = if bs[j]? = some true then -fm bs else fm bs := by
      intro j bs hj hbs
      have hh := hs (j+1) (true::bs) (by omega) (by simp [hbs])
      simpa [fm] using hh
    have hP := ih fp (fun j => sigma (j+1)) htail0 htaila htailp hp0
    have hM := ih fm (fun j => sigma (j+1)) htail0 htaila htailm hm0
    intro bs hbs
    cases bs with
    | nil => simp at hbs
    | cons b bs =>
      have hlen : bs.length=n := by simpa using hbs
      cases b
      · exact hP bs hlen
      · exact hM bs hlen

-- For a transitive column matroid the orbit average gives d*|A|<=n*r(A).
-- This arithmetic implication turns that inequality into Edmonds' criterion.
theorem rank_density_ceiling (n d k size r : Nat) (hd : 0<d)
    (h1 : d*size≤n*r) (h2 : n≤k*d) : size≤k*r := by
  have h3 := Nat.mul_le_mul_right r h2
  have h4 : d*size≤d*(k*r) := by
    have he : k*d*r=d*(k*r) := by grind
    rw [he] at h3
    exact Nat.le_trans h1 h3
  exact Nat.le_of_mul_le_mul_left h4 hd

-- The generalized 2k-edge projective dimension, k*d >= n.
theorem path_dimension_general (n d k : Nat) (_hn : 0<n) (_hd : 1≤d)
    (hdn : d≤n) (hk : 1≤k) (hcover : n≤k*d) :
    (2*k-1)*n = 2*k*(n-d) + (2*k*d-n) ∧ n≤2*k*d-n := by
  have h1 : (2*k-1)+1=2*k := by omega
  have h2 : (n-d)+d=n := Nat.sub_add_cancel hdn
  have h3 : n+n≤2*k*d := by grind
  have h4 : (2*k*d-n)+n=2*k*d := Nat.sub_add_cancel (by omega)
  constructor
  · grind
  · omega

-- Generalized transversality: only the common intersection, not a basis of
-- all reciprocals, is needed. The hkill premise is exactly that intersection.
theorem multiplier_constant {K : Type} [Field K] (k : Nat)
    (b : K) (s u v : Nat → K) (h2 : (2 : K) ≠ 0) (hb : b ≠ 0)
    (hs : ∀ i, i<k → s i≠0)
    (ho : ∀ i, i<k → 2*s i*(u i+v i)=0)
    (he : ∀ i, i+1<k → b*(s i*v i+s (i+1)*u (i+1))=0) :
    ∀ i, i<k → s i*u i=s 0*u 0 := by
  intro i hi
  induction i with
  | zero => rfl
  | succ i ih =>
    have hi0 : i<k := by omega
    have h0 := ho i hi0
    have h1 := he i hi
    have hsi := hs i hi0
    have hc := ih hi0
    grind

theorem multiplier_zero_of_intersection {K : Type} [Field K] (U : K → Prop)
    (k : Nat) (b : K) (s u v : Nat → K)
    (h2 : (2 : K) ≠ 0) (hb : b ≠ 0)
    (hs : ∀ i, i<k → s i≠0)
    (hu : ∀ i, i<k → U (u i))
    (ho : ∀ i, i<k → 2*s i*(u i+v i)=0)
    (he : ∀ i, i+1<k → b*(s i*v i+s (i+1)*u (i+1))=0)
    (hkill : ∀ w, (∀ i, i<k → U (w*(s i)⁻¹)) → w=0) :
    ∀ i, i<k → u i=0 ∧ v i=0 := by
  let w := s 0*u 0
  have hc := multiplier_constant k b s u v h2 hb hs ho he
  have hw : w=0 := by
    apply hkill
    intro i hi
    have hci : s i*u i=w := hc i hi
    have hsi := hs i hi
    have hh : w*(s i)⁻¹=u i := by rw [← hci]; grind
    rw [hh]
    exact hu i hi
  intro i hi
  have hci : s i*u i=w := hc i hi
  have hsi := hs i hi
  have hoi := ho i hi
  grind

#print axioms minusTwo
#print axioms plusTwo
#print axioms difference_component_bound
#print axioms reach_trans
#print axioms root_step
#print axioms span_reach
#print axioms difference_connected_of_span
#print axioms quadratic_mixed_coefficient
#print axioms quadratic_branch
#print axioms square_scale
#print axioms map_maskSum
#print axioms neg_maskSum
#print axioms maskSum_congr
#print axioms independent_sign_patterns
#print axioms rank_density_ceiling
#print axioms path_dimension_general
#print axioms multiplier_constant
#print axioms multiplier_zero_of_intersection
end QuadraticConnectivity49
