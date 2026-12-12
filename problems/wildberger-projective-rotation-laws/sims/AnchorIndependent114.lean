import Std

/-! Independent field-level formalization of the literal operations in
Wildberger Problems 80/90. s=1 is Euclidean, s=-1 is Minkowski.
Unlike ring identity checks, the main theorem quantifies over both defined
bracketings, with actual division, and proves both implications. -/
namespace AnchorIndependent114
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
open Lean.Grind
variable {F : Type} [Field F]
structure V (F : Type) where
  x : F
  y : F
  z : F

theorem V.ext' {a b : V F} (hx : a.x=b.x) (hy : a.y=b.y) (hz : a.z=b.z) : a=b := by
  cases a; cases b; simp_all

def add (u v : V F) : V F := ⟨u.x+v.x,u.y+v.y,u.z+v.z⟩
def smul (k : F) (u : V F) : V F := ⟨k*u.x,k*u.y,k*u.z⟩
def dot (s : F) (u v : V F) : F := u.x*v.x+s*(u.y*v.y+u.z*v.z)
def cross (s : F) (u v : V F) : V F :=
  ⟨u.y*v.z-u.z*v.y,s*(u.z*v.x-u.x*v.z),s*(u.x*v.y-u.y*v.x)⟩
def den (s d : F) (u v : V F) := 1+d*dot s u v
def num (s g : F) (u v : V F) := add (add u v) (smul g (cross s u v))
def op (s g d : F) (u v : V F) := smul ((den s d u v)⁻¹) (num s g u v)
def BothDefined (s g d : F) (u v w : V F) : Prop :=
  den s d u v ≠ 0 ∧ den s d v w ≠ 0 ∧
  den s d (op s g d u v) w ≠ 0 ∧ den s d u (op s g d v w) ≠ 0

def AssociativeWhereDefined (s g d : F) : Prop :=
  ∀ u v w : V F, BothDefined s g d u v w →
    op s g d (op s g d u v) w = op s g d u (op s g d v w)

structure H (F : Type) where
  a : F
  v : V F

theorem H.ext' {a b : H F} (ha : a.a=b.a) (hv : a.v=b.v) : a=b := by
  cases a; cases b; simp_all

def lift (v : V F) : H F := ⟨1,v⟩
def hsmul (k : F) (a : H F) : H F := ⟨k*a.a,smul k a.v⟩
def mul (s g d : F) (a b : H F) : H F :=
  ⟨a.a*b.a+d*dot s a.v b.v,add (add (smul a.a b.v) (smul b.a a.v)) (smul g (cross s a.v b.v))⟩

theorem mul_assoc (s g : F) (hs : s*s=1) (a b c : H F) :
  mul s g (-g*g) (mul s g (-g*g) a b) c = mul s g (-g*g) a (mul s g (-g*g) b c) := by
  apply H.ext'
  · simp [mul,dot,add,smul,cross]; grind
  · apply V.ext' <;> simp [mul,dot,add,smul,cross] <;> grind

theorem mul_lscale (s g d k : F) (a b : H F) :
  mul s g d (hsmul k a) b = hsmul k (mul s g d a b) := by
  apply H.ext'
  · simp [mul,hsmul,dot,smul]; grind
  · apply V.ext' <;> simp [mul,hsmul,dot,smul,add,cross] <;> grind

theorem mul_rscale (s g d k : F) (a b : H F) :
  mul s g d a (hsmul k b) = hsmul k (mul s g d a b) := by
  apply H.ext'
  · simp [mul,hsmul,dot,smul]; grind
  · apply V.ext' <;> simp [mul,hsmul,dot,smul,add,cross] <;> grind

theorem lift_op (s g d : F) (u v : V F) (h : den s d u v ≠ 0) :
  lift (op s g d u v) = hsmul ((den s d u v)⁻¹) (mul s g d (lift u) (lift v)) := by
  have hinv := Field.inv_mul_cancel h
  apply H.ext'
  · simp [lift,hsmul,mul,den] at *; grind
  · apply V.ext' <;> simp [lift,op,hsmul,mul,num,smul,add] <;> grind

theorem scaled_scalar_one {a : H F} {k l : F}
    (hk : (hsmul k a).a=1) (hl : (hsmul l a).a=1) : hsmul k a = hsmul l a := by
  have ha : a.a ≠ 0 := by
    intro h
    simp [hsmul,h] at hk
    grind [Field.zero_ne_one]
  have he := Field.mul_inv_cancel ha
  have hkl : k=l := by
    simp [hsmul] at hk hl
    grind
  rw [hkl]

theorem hsmul_comp (k l : F) (a : H F) : hsmul k (hsmul l a) = hsmul (k*l) a := by
  apply H.ext'
  · simp [hsmul]; grind
  · apply V.ext' <;> simp [hsmul,smul] <;> grind

theorem suff (s g : F) (hs : s*s=1) : AssociativeWhereDefined s g (-g*g) := by
  intro u v w h
  rcases h with ⟨huv,hvw,hl,hr⟩
  let L := mul s g (-g*g) (mul s g (-g*g) (lift u) (lift v)) (lift w)
  let a := (den s (-g*g) (op s g (-g*g) u v) w)⁻¹ * (den s (-g*g) u v)⁻¹
  let b := (den s (-g*g) u (op s g (-g*g) v w))⁻¹ * (den s (-g*g) v w)⁻¹
  have hl' : lift (op s g (-g*g) (op s g (-g*g) u v) w) = hsmul a L := by
    rw [lift_op _ _ _ _ _ hl, lift_op _ _ _ _ _ huv, mul_lscale, hsmul_comp]
  have hr' : lift (op s g (-g*g) u (op s g (-g*g) v w)) = hsmul b L := by
    rw [lift_op _ _ _ _ _ hr, lift_op _ _ _ _ _ hvw, mul_rscale, hsmul_comp]
    dsimp [L,b]
    rw [mul_assoc s g hs]
  have ha : (hsmul a L).a=1 := by rw [← hl']; rfl
  have hb : (hsmul b L).a=1 := by rw [← hr']; rfl
  have he := scaled_scalar_one ha hb
  rw [← hl',← hr'] at he
  exact congrArg H.v he

-- A witness using u=e1 and v=e2 forces d=-g^2 unless 1+d=0.
theorem necessity_e1 (s g d : F) (hs : s*s=1) (h : 1+d ≠ 0)
    (ha : AssociativeWhereDefined s g d) : d=-g*g := by
  let u : V F := ⟨1,0,0⟩
  let v : V F := ⟨0,1,0⟩
  have hden : BothDefined s g d v u u := by
    simp [BothDefined,den,dot,op,num,add,smul,cross,u,v,Field.inv_one] at *
    refine ⟨?_,?_,?_,?_⟩ <;> grind
  have he := congrArg V.y (ha v u u hden)
  simp [op,num,den,dot,add,smul,cross,u,v,Field.inv_one] at he
  have hi := Field.mul_inv_cancel h
  grind

-- Euclidean exceptional denominator case: u=(1,1,0), v=e3.
theorem necessity_euclidean (g d : F) (h2 : (2:F)≠0)
    (ha : AssociativeWhereDefined (1:F) g d) : d=-g*g := by
  by_cases h : 1+d≠0
  · exact necessity_e1 1 g d (by grind) h ha
  have hd : d = -1 := by grind
  subst d
  let u : V F := ⟨1,1,0⟩
  let v : V F := ⟨0,0,1⟩
  have hden : BothDefined (1:F) g (-1) v u u := by
    simp [BothDefined,den,dot,op,num,add,smul,cross,u,v,Field.inv_one]
    have hz := Field.zero_ne_one (α:=F)
    grind
  have he := congrArg V.z (ha v u u hden)
  simp [op,num,den,dot,add,smul,cross,u,v,Field.inv_one,Field.inv_neg] at he
  grind

-- Minkowski exceptional denominator case: u=e2, v=e1.
theorem necessity_minkowski (g d : F) (h2 : (2:F)≠0)
    (ha : AssociativeWhereDefined (-1:F) g d) : d=-g*g := by
  by_cases h : 1+d≠0
  · exact necessity_e1 (-1) g d (by grind) h ha
  have hd : d = -1 := by grind
  subst d
  let u : V F := ⟨0,1,0⟩
  let v : V F := ⟨1,0,0⟩
  have hden : BothDefined (-1:F) g (-1) v u u := by
    simp [BothDefined,den,dot,op,num,add,smul,cross,u,v,Field.inv_one]
    grind [Field.zero_ne_one]
  have he := congrArg V.x (ha v u u hden)
  simp [op,num,den,dot,add,smul,cross,u,v,Field.inv_one] at he
  have hi := Field.mul_inv_cancel h2
  grind

theorem euclidean_iff (g d : F) (h2 : (2:F)≠0) :
    AssociativeWhereDefined (1:F) g d ↔ d=-g*g := by
  constructor
  · exact necessity_euclidean g d h2
  · intro h; rw [h]; exact suff 1 g (by grind)

theorem minkowski_iff (g d : F) (h2 : (2:F)≠0) :
    AssociativeWhereDefined (-1:F) g d ↔ d=-g*g := by
  constructor
  · exact necessity_minkowski g d h2
  · intro h; rw [h]; exact suff (-1) g (by grind)

#print axioms euclidean_iff
#print axioms minkowski_iff
end AnchorIndependent114
