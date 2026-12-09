import Std

namespace CCZAdditive2
universe u

-- Only the elementary characteristic-two field laws actually used below.
-- Every field of characteristic two has this structure.
class Field2 (K : Type u) extends Zero K, One K, Add K, Mul K where
  addA : forall a b c : K, (a+b)+c=a+(b+c)
  addC : forall a b : K, a+b=b+a
  addZ : forall a : K, a+0=a
  addS : forall a : K, a+a=0
  mulA : forall a b c : K, (a*b)*c=a*(b*c)
  mulC : forall a b : K, a*b=b*a
  mulO : forall a : K, a*1=a
  mulZ : forall a : K, a*0=0
  distr : forall a b c : K, (a+b)*c=a*c+b*c
  oneNZ : Not ((1:K)=0)
  cancelM : forall a b c : K, Not (a=0) -> a*b=a*c -> b=c

variable {K : Type u} [Field2 K]

local instance : Std.Associative ((.+.) : K -> K -> K) := ⟨Field2.addA⟩
local instance : Std.Commutative ((.+.) : K -> K -> K) := ⟨Field2.addC⟩
local instance : Std.Associative ((.*.) : K -> K -> K) := ⟨Field2.mulA⟩
local instance : Std.Commutative ((.*.) : K -> K -> K) := ⟨Field2.mulC⟩

-- Local rewrite lemmas deliberately separate the two operations.
theorem zadd (a:K) : 0+a=a := by rw [Field2.addC, Field2.addZ]
theorem zmul (a:K) : 0*a=0 := by rw [Field2.mulC, Field2.mulZ]
theorem omul (a:K) : 1*a=a := by rw [Field2.mulC, Field2.mulO]
theorem addcancel (a b c:K) (h:a+b=a+c) : b=c := by
  have t := congrArg (fun z => a+z) h
  simpa only [← Field2.addA, Field2.addS,zadd] using t

theorem addEqZero (a b:K) (h:a+b=0) : a=b := by
  apply addcancel a
  rw [Field2.addS,h]

theorem rightDistr (a b c:K) : a*(b+c)=a*b+a*c := by
  rw [Field2.mulC a (b+c),Field2.distr,Field2.mulC b a,Field2.mulC c a]

theorem sqadd (a b:K) : (a+b)*(a+b)=a*a+b*b := by
  rw [Field2.distr,rightDistr,rightDistr]
  rw [Field2.mulC b a]
  calc
    a*a+a*b+(a*b+b*b) = a*a+(a*b+a*b)+b*b := by ac_rfl
    _ = a*a+b*b := by rw [Field2.addS,Field2.addZ]

theorem nonzero_square (a:K) (ha:Not (a=0)) : Not (a*a=0) := by
  intro h
  apply ha
  apply Field2.cancelM a a 0 ha
  simpa only [Field2.mulZ] using h

theorem square_injective (a b:K) (h:a*a=b*b) : a=b := by
  have hs : (a+b)*(a+b)=0 := by rw [sqadd,h,Field2.addS]
  by_cases hab : a+b=0
  · exact addEqZero _ _ hab
  · exact False.elim (nonzero_square _ hab hs)

def Additive (f:K->K) : Prop := forall x y, f (x+y)=f x+f y

def Onto (f:K->K) : Prop := forall y, Exists (fun x => f x=y)

-- The two directions of the coordinate swap, with denominators cleared.
-- Every normalized swap in a field has exactly these identities.
def TwoWaySwap (f h:K->K) : Prop :=
  (forall x, Not (x=0) -> Exists (fun u => Not (u=0) ∧ u*f x=x ∧ h u*f x=1)) ∧
  (forall u, Not (u=0) -> Exists (fun x => Not (x=0) ∧ u*f x=x ∧ h u*f x=1))

-- The decisive rigidity identity.  Normalize f (1)=1; the theorem does
-- not assume that f is a monomial.
theorem normalized_swap_additive_rigidity (f h:K->K)
    (hf:Additive f) (hh:Additive h) (f0:f 0=0) (f1:f 1=1)
    (h0:h 0=0) (fs:Onto f) (sw:TwoWaySwap f h) :
    forall z, f z=z*z := by
  have comp : forall x, f (f x)=f x*f x := by
    intro x
    by_cases hx : x=0
    · simp [hx,f0,Field2.mulZ]
    by_cases hx1 : x=1
    · simp [hx1,f1,Field2.mulO]
    have hy : Not (x+1=0) := fun H => hx1 (addEqZero x 1 H)
    obtain ⟨u,hu,ux,hu1⟩ := sw.1 x hx
    obtain ⟨v,hv,vy,hv1⟩ := sw.1 (x+1) hy
    have fy : f (x+1)=f x+1 := by rw [hf x 1,f1]
    have Hsum : h (u+v)*(f x*f (x+1))=1 := by
      rw [hh u v,Field2.distr]
      have H1 : h u*(f x*f (x+1))=f (x+1) := by
        rw [← Field2.mulA,hu1,omul]
      have H2 : h v*(f x*f (x+1))=f x := by
        calc
          h v*(f x*f (x+1)) = (h v*f (x+1))*f x := by ac_rfl
          _ = f x := by rw [hv1,omul]
      rw [H1,H2,fy]
      calc
        f x+1+f x = (f x+f x)+1 := by ac_rfl
        _ = 1 := by rw [Field2.addS,zadd]
    have huv : Not (u+v=0) := by
      intro H; rw [H,h0,zmul] at Hsum
      exact Field2.oneNZ Hsum.symm
    have hhNZ : Not (h (u+v)=0) := by
      intro H; rw [H,zmul] at Hsum
      exact Field2.oneNZ Hsum.symm
    obtain ⟨w,hw,uvw,hw1⟩ := sw.2 (u+v) huv
    have fw : f w=f x*f (x+1) := Field2.cancelM _ _ _ hhNZ (hw1.trans Hsum.symm)
    have Uw : (u+v)*(f x*f (x+1))=x+f x := by
      rw [Field2.distr]
      have H1 : u*(f x*f (x+1))=x*f (x+1) := by rw [← Field2.mulA,ux]
      have H2 : v*(f x*f (x+1))=(x+1)*f x := by
        calc
          v*(f x*f (x+1)) = (v*f (x+1))*f x := by ac_rfl
          _ = (x+1)*f x := by rw [vy]
      rw [H1,H2,fy,rightDistr,Field2.distr,Field2.mulO,omul]
      calc
        x*f x+x+(x*f x+f x) = (x*f x+x*f x)+x+f x := by ac_rfl
        _ = x+f x := by rw [Field2.addS,zadd]
    have wform : w=x+f x := by rw [← uvw,fw,Uw]
    rw [wform,hf x (f x),fy,rightDistr,Field2.mulO] at fw
    apply addcancel (f x)
    rw [fw,Field2.addC (f x*f x) (f x)]
  intro z
  obtain ⟨x,rfl⟩ := fs z
  exact comp x

-- Affine maps of the full additive two-dimensional ambient vector space.
def vadd (a b:K×K) : K×K := (a.1+b.1,a.2+b.2)
def vz : K×K := (0,0)
def graph (f:K->K) (z:K×K) : Prop := z.2=f z.1

def AffineGraphMap (f h:K->K) : Prop :=
  Exists (fun L:K×K->K×K => Exists (fun t:K×K =>
    (forall x y, L (vadd x y)=vadd (L x) (L y)) ∧
    (forall z, Exists (fun x => vadd (L x) t=z)) ∧
    (forall x y, vadd (L x) t=vadd (L y) t -> x=y) ∧
    (forall x, graph f x ↔ graph h (vadd (L x) t))))

theorem vaddA (a b c:K×K) : vadd (vadd a b) c=vadd a (vadd b c) := by
  cases a;cases b;cases c;simp [vadd,Field2.addA]
theorem vaddC (a b:K×K) : vadd a b=vadd b a := by
  cases a;cases b;simp [vadd,Field2.addC]
theorem vaddZ (a:K×K) : vadd a vz=a := by cases a;simp [vadd,vz,Field2.addZ]
theorem vaddS (a:K×K) : vadd a a=vz := by cases a;simp [vadd,vz,Field2.addS]
theorem vzadd (a:K×K) : vadd vz a=a := by rw [vaddC,vaddZ]

theorem vaddcancel (a b c:K×K) (H:vadd a b=vadd a c) : b=c := by
  have t:=congrArg (vadd a) H
  simpa only [←vaddA,vaddS,vzadd] using t

theorem graph_add (f:K->K) (hf:Additive f) (a b:K×K) (ha:graph f a) (hb:graph f b) : graph f (vadd a b) := by
  simp only [graph,vadd] at *
  rw [ha,hb,hf a.1 b.1]

theorem affine_image_additive (f h:K->K) (hf:Additive f) (h0:h 0=0)
    (H:AffineGraphMap f h) : Additive h := by
  obtain ⟨L,t,hL,hs,hi,hG⟩ := H
  obtain ⟨z,hz⟩ := hs vz
  have gz : graph f z := (hG z).mpr (by rw [hz]; exact h0.symm)
  have Lt : L z=t := by
    apply vaddcancel t
    rw [vaddC t (L z),hz,vaddS]
  intro x y
  obtain ⟨a,ha⟩ := hs (x,h x)
  obtain ⟨b,hb⟩ := hs (y,h y)
  have ga:graph f a := (hG a).mpr (by rw [ha]; rfl)
  have gb:graph f b := (hG b).mpr (by rw [hb]; rfl)
  have gc:graph f (vadd (vadd a b) z) := graph_add f hf _ _ (graph_add f hf _ _ ga gb) gz
  have e : vadd (L (vadd (vadd a b) z)) t=vadd (x,h x) (y,h y) := by
    rw [hL,hL,Lt,←ha,←hb]
    calc
      vadd (vadd (vadd (L a) (L b)) t) t = vadd (vadd (L a) (L b)) (vadd t t) := vaddA _ _ _
      _ = vadd (L a) (L b) := by rw [vaddS,vaddZ]
      _ = vadd (vadd (L a) t) (vadd (L b) t) := by
        rw [vaddA (L a) t,←vaddA t (L b) t,vaddC t (L b),vaddA (L b) t t,vaddS,vaddZ]
  have g := (hG _).mp gc
  rw [e] at g
  exact g.symm

-- Literal homogeneous projective representatives; both directions are
-- witnessed by a nonzero scalar and the invertible coordinate involution.
inductive Idx (K:Type u) where
  | finite : K -> Idx K
  | infinity : Idx K

abbrev Triple (K:Type u) := K×K×K

def point (f:K->K) : Idx K -> Triple K
  | .finite x => (x,f x,1)
  | .infinity => (0,1,0)
def flip (a:Triple K) : Triple K := (a.1,a.2.2,a.2.1)
def scale (s:K) (a:Triple K) : Triple K := (s*a.1,s*a.2.1,s*a.2.2)
def FlipEquivalent (f h:K->K) : Prop :=
  (forall i:Idx K, Exists (fun j:Idx K => Exists (fun s:K => Not (s=0) ∧ flip (point f i)=scale s (point h j)))) ∧
  (forall j:Idx K, Exists (fun i:Idx K => Exists (fun s:K => Not (s=0) ∧ flip (point h j)=scale s (point f i))))

theorem flip_involutive (a:Triple K) : flip (flip a)=a := by cases a with | mk x yz => cases yz; rfl

theorem swap_projective (f h:K->K) (f0:f 0=0) (h0:h 0=0) (sw:TwoWaySwap f h) : FlipEquivalent f h := by
  constructor
  · intro i; cases i with
    | infinity => exact ⟨.finite 0,1,Field2.oneNZ,by simp [point,flip,scale,h0,omul]⟩
    | finite x =>
      by_cases hx:x=0
      · exact ⟨.infinity,1,Field2.oneNZ,by simp [point,flip,scale,hx,f0,omul]⟩
      · obtain ⟨u,hu,ux,hu1⟩ := sw.1 x hx
        have nz:Not (f x=0) := by intro H; rw [H,Field2.mulZ] at hu1; exact Field2.oneNZ hu1.symm
        exact ⟨.finite u,f x,nz,by simp [point,flip,scale,Field2.mulC (f x) u,Field2.mulC (f x) (h u),ux,hu1,Field2.mulO]⟩
  · intro j;cases j with
    | infinity => exact ⟨.finite 0,1,Field2.oneNZ,by simp [point,flip,scale,f0,omul]⟩
    | finite u =>
      by_cases hu:u=0
      · exact ⟨.infinity,1,Field2.oneNZ,by simp [point,flip,scale,hu,h0,omul]⟩
      · obtain ⟨x,hx,ux,hu1⟩ := sw.2 u hu
        have nz:Not (h u=0) := by intro H; rw [H,zmul] at hu1; exact Field2.oneNZ hu1.symm
        have ueq : h u*x=u := by
          rw [←ux]
          calc
            h u*(u*f x) = u*(h u*f x) := by ac_rfl
            _ = u := by rw [hu1,Field2.mulO]
        exact ⟨.finite x,h u,nz,by simp [point,flip,scale,ueq,hu1,Field2.mulO]⟩

-- Square-root and inverse function construction over every binary field.
theorem root_properties (f:K->K) (hr:forall x, f x*f x=x) :
    Additive f ∧ f 0=0 ∧ f 1=1 ∧ Onto f := by
  refine ⟨?_,?_,?_,?_⟩
  · intro x y; apply square_injective; rw [hr,sqadd,hr,hr]
  · apply square_injective; rw [hr,Field2.mulZ]
  · apply square_injective; rw [hr,Field2.mulO]
  · intro z; exact ⟨z*z,square_injective _ _ (hr _)⟩

theorem root_inverse_swap (f h:K->K) (hr:forall x, f x*f x=x)
    (hi:forall x, Not (x=0) -> h x*x=1) : TwoWaySwap f h := by
  constructor
  · intro x hx
    have nz:Not (f x=0) := by intro H; apply hx; have e:=hr x; rw [H,Field2.mulZ] at e; exact e.symm
    exact ⟨f x,nz,hr x,hi (f x) nz⟩
  · intro u hu
    have e:f (u*u)=u := square_injective _ _ (hr _)
    exact ⟨u*u,nonzero_square u hu,by rw [e],by rw [e,hi u hu]⟩

theorem root_inverse_counterexample (f h:K->K) (hr:forall x, f x*f x=x)
    (hi:forall x, Not (x=0) -> h x*x=1) (h0:h 0=0)
    (z:K) (hz:Not ((z*z)*(z*z)=z)) : FlipEquivalent f h ∧ Not (AffineGraphMap f h) := by
  obtain ⟨hf,f0,f1,fs⟩ := root_properties f hr
  have sw:=root_inverse_swap f h hr hi
  refine ⟨swap_projective f h f0 h0 sw,?_⟩
  intro H
  have ha:=affine_image_additive f h hf h0 H
  have e:=normalized_swap_additive_rigidity f h hf ha f0 f1 h0 fs sw
  apply hz
  simpa only [e z] using hr z

-- A literal finite-field instance, not an assumed field oracle.
structure F8 where
  val : Fin 8
  deriving DecidableEq

def ofN (n:Nat) : F8 := ⟨⟨n%8,Nat.mod_lt n (by decide)⟩⟩
def a8 (x y:F8) : F8 := ofN (Nat.xor x.val.val y.val.val)
def xtime (a:Nat) : Nat := if a &&& 4 == 0 then 2*a else Nat.xor ((2*a)%8) 3
def m8 (x y:F8) : F8 :=
  let a:=x.val.val
  let b:=y.val.val
  ofN (Nat.xor (if b &&& 1 == 0 then 0 else a)
    (Nat.xor (if b &&& 2 == 0 then 0 else xtime a)
             (if b &&& 4 == 0 then 0 else xtime (xtime a))))

-- Transfer finite quantification from the explicit eight-element enumeration.
instance (p:F8->Prop) [forall x, Decidable (p x)] : Decidable (forall x, p x) :=
  decidable_of_iff (forall a:Fin 8, p ⟨a⟩) (by
    constructor
    · intro h x; cases x with | mk a => exact h a
    · intro h a; exact h ⟨a⟩)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
instance : Field2 F8 where
  zero := ofN 0
  one := ofN 1
  add := a8
  mul := m8
  addA := by decide
  addC := by decide
  addZ := by decide
  addS := by decide
  mulA := by decide
  mulC := by decide
  mulO := by decide
  mulZ := by decide
  distr := by decide
  oneNZ := by decide
  cancelM := by decide

def pow8 (x:F8) : Nat -> F8
  | 0 => 1
  | n+1 => pow8 x n * x

def root8 (x:F8) : F8 := pow8 x 4
def inverse8 (x:F8) : F8 := pow8 x 6

theorem eight_field_counterexample : FlipEquivalent root8 inverse8 ∧ Not (AffineGraphMap root8 inverse8) :=
  root_inverse_counterexample root8 inverse8 (by decide) (by decide) (by decide) (ofN 2) (by decide)

#print axioms normalized_swap_additive_rigidity
#print axioms affine_image_additive
#print axioms swap_projective
#print axioms root_inverse_counterexample
#print axioms eight_field_counterexample

end CCZAdditive2
