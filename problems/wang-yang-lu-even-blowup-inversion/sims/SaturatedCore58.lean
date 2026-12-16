import Std

/-! Supporting arithmetic for the saturated radical-size core theorem.
The graph/word correspondences and inverse-form argument are in the manuscript. -/
namespace SaturatedCore58

theorem saturation_parameters
    (q n delta s g e a t0 t1 j p : Nat)
    (hs : s = 2*q) (he : e = delta+s+g)
    (ha : q <= a) (ha' : a+q <= s) (had : a <= delta)
    (ht : q <= t0+t1) (hj : j = a+t0) (ht' : t1+j <= s)
    (hp : p+t0+t1+delta = n+s) (_hpn : p <= n) :
    a=q ∧ t0+t1=q ∧ j=q+t0 ∧ n-p=delta-q ∧ e=delta+2*q+g := by
  omega

theorem selected_rank_saturation
    (q n delta s g e rho p rI : Nat)
    (hs : s=2*q) (he : e=delta+s+g) (hrho : rho=e+q)
    (_hp : p<=n) (hb : n-p=delta-q) (hd : q<=delta)
    (hbound : rho<=n-p+g+2*rI) (hr : rI<=s) :
    rI=s ∧ rho-(n-p)=g+2*s := by
  omega

theorem stage_zero_saturation
    (q s a j t0 r0 c m : Nat)
    (hs : s=2*q) (ha : a=q) (hj : j=a+t0)
    (hr : r0<=j) (hc : c+j+2*t0<=2*s)
    (hb : q+2*s<=c+t0+2*r0)
    (hm : c+j+2*t0+m<=2*s) :
    r0=j ∧ c+j+2*t0=2*s ∧ m=0 := by
  omega

theorem core_counts
    (q s j t0 t1 ell c p p0 marked untouched : Nat)
    (hs : s=2*q) (hj : j=q+t0) (ht : t0+t1=q)
    (hell : j+ell=s) (hc : c+j+2*t0=2*s)
    (hp : p+t1=p0+c) (hm : marked+2*t0=j+1)
    (hu : marked+untouched=c+1) :
    t1=ell ∧ p=p0+2*ell ∧ marked=ell+1 ∧ untouched=2*ell := by
  omega

-- A projected marking basis vector has two fresh coordinates and at most
-- one old coordinate. For any increasing nonempty subsequence of basis
-- vectors, the first has weight >= 2 and later additions increase weight >= 1.
inductive WeightChain : Nat → Nat → Prop where
  | first (w : Nat) (h : 2<=w) : WeightChain 1 w
  | next {k w v : Nat} (h : WeightChain k w) (hg : w+1<=v) : WeightChain (k+1) v

theorem chain_lower {k w : Nat} (h : WeightChain k w) : k+1<=w := by
  induction h with
  | first w hw => omega
  | next h hg ih => omega

theorem small_projected_word {k w : Nat} (h : WeightChain k w) (hw : w<=3) : k<=2 := by
  have h' := chain_lower h
  omega

-- For two chosen vectors, weight <= 3 forces a root (weight 2), and
-- the second vector must contribute its two fresh bits and cancel one old bit.
theorem two_vector_type (w1 w2 : Nat) (old : Bool)
    (h1 : 2<=w1) (hw : w2<=3)
    (hstep : if old then w2+1=w1+2 else w1+2<=w2) :
    w1=2 ∧ w2=3 ∧ old=true := by
  cases old <;> simp_all <;> omega

-- Connected quotient graph on ell+1 marked components and R root clusters.
theorem no_children (ell R C w2 w3 : Nat)
    (h : R+C=ell) (hcount : w2+w3=2*ell)
    (hchild : w3=2*C) (hconn : ell+R<=w2) :
    C=0 ∧ R=ell ∧ w2=2*ell := by
  omega

theorem macro_slots (q t0 ell special gaps : Nat)
    (h : t0+ell=q) (hs : special=t0+2*ell)
    (hg : gaps=3*t0+2*ell+1) : special+gaps=4*q+1 := by
  omega

theorem two_saving_omission_exclusions (n delta p : Nat)
    (h : p+delta=n+2) (hp : 16<=p) :
    delta+14<=n ∧ (n=16 → delta<=2) ∧ (n=17 → delta<=3) := by
  omega

end SaturatedCore58

#print axioms SaturatedCore58.saturation_parameters
#print axioms SaturatedCore58.selected_rank_saturation
#print axioms SaturatedCore58.stage_zero_saturation
#print axioms SaturatedCore58.core_counts
#print axioms SaturatedCore58.chain_lower
#print axioms SaturatedCore58.small_projected_word
#print axioms SaturatedCore58.two_vector_type
#print axioms SaturatedCore58.no_children
#print axioms SaturatedCore58.macro_slots
#print axioms SaturatedCore58.two_saving_omission_exclusions
