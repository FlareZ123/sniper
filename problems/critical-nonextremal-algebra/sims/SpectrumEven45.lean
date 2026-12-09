import SpectrumCoordinates45
open Lean.Grind DimensionSpectrum45 SpectrumFourier45 SpectrumSignature45 SpectrumCoordinates45
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option maxHeartbeats 1000000
namespace SpectrumEven45
variable {F I : Type} [Field F] [DecidableEq F] [DecidableEq I]

def D (a : F) : Ops F (DVec F) where
  zero := ⟨0,0,0⟩
  add x y := ⟨x.x+y.x,x.u+y.u,x.z+y.z⟩
  smul c x := ⟨c*x.x,c*x.u,c*x.z⟩
  mul := dMul a 1 0 0 0 1

def A (l : List I) (t C : I → F) (a : F) : Ops F (AVec I F) :=
  coordOps (aMul l t C a 1 0 0 0 1)

-- Closed scalar-fibre domain. The common head is read from one fixed
-- nonzero scale; arbitrary central coordinates are retained.
def alpha (t : I → F) (i0 : I) (x : I → DVec F) := (t i0)⁻¹*(x i0).x

def forwardMem (t : I → F) (i0 : I) (x : I → DVec F) :=
  ∀ j, (x j).x=t j*alpha t i0 x

def forwardSub (t : I → F) (i0 : I) (a : F) : Subalg (productOps I (D a)) where
  mem := forwardMem t i0
  zero_mem := by intro j; dsimp [alpha,productOps,D]; grind
  add_mem := by
    intro x y hx hy j
    have h1 := hx j; have h2 := hy j
    dsimp [alpha,productOps,D] at *; grind
  smul_mem := by
    intro c x hx j
    have h1 := hx j
    dsimp [alpha,productOps,D] at *; grind
  mul_mem := by intro x y hx hy j; dsimp [alpha,productOps,D,dMul]; grind

def forward (l : List I) (t C : I → F) (i0 : I) (x : I → DVec F) :=
  forwardMap l C (alpha t i0 x) (fun j=>(x j).u) (fun j=>(x j).z)

theorem forward_mul (l : List I) (t C : I → F) (i0 : I) (a : F)
    (x y : I → DVec F) (hx : forwardMem t i0 x) (hy : forwardMem t i0 y) :
    forward l t C i0 ((productOps I (D a)).mul x y)=
      (A l t C a).mul (forward l t C i0 x) (forward l t C i0 y) := by
  have hx' : ∀ j, dLift t (alpha t i0 x) (fun j=>(x j).u) (fun j=>(x j).z) j=x j := by
    intro j; exact dvec_ext (hx j).symm rfl rfl
  have hy' : ∀ j, dLift t (alpha t i0 y) (fun j=>(y j).u) (fun j=>(y j).z) j=y j := by
    intro j; exact dvec_ext (hy j).symm rfl rfl
  have he := (forward_product l t C a 1 0 0 0 1 (alpha t i0 x) (alpha t i0 y)
    (fun j=>(x j).u) (fun j=>(y j).u) (fun j=>(x j).z) (fun j=>(y j).z)).2
  simp only [hx',hy'] at he
  have hz : alpha t i0 ((productOps I (D a)).mul x y)=0 := by
    dsimp [alpha,productOps,D,dMul]; grind
  change forwardMap l C (alpha t i0 ((productOps I (D a)).mul x y)) _ _ = _
  rw [hz]
  exact he

def forwardHom (l : List I) (t C : I → F) (i0 : I) (a : F)
    (ht0 : t i0≠0) (hm0 : total l C≠0) : SHom (forwardSub t i0 a) (A l t C a) where
  f := forward l t C i0
  zero_map := by
    apply avec_ext
    · dsimp [forward,forwardMap,alpha,productOps,D,A,coordOps]; grind
    · intro j; rfl
    · dsimp [forward,forwardMap,productOps,D,A,coordOps]
      rw [show (fun j=>C j*(0:F))=(fun _=>0) by funext j; grind,total_zero]
  add_map := by
    intro x y hx hy
    apply avec_ext
    · dsimp [forward,forwardMap,alpha,productOps,D,A,coordOps]; grind
    · intro j; rfl
    · dsimp [forward,forwardMap,productOps,D,A,coordOps]
      rw [←total_add]
      apply total_congr; intro j hj; grind
  smul_map := by
    intro c x hx
    apply avec_ext
    · dsimp [forward,forwardMap,alpha,productOps,D,A,coordOps]; grind
    · intro j; rfl
    · dsimp [forward,forwardMap,productOps,D,A,coordOps]
      rw [←total_mul]
      apply total_congr; intro j hj; grind
  mul_map := fun hx hy => forward_mul l t C i0 a _ _ hx hy
  onto := by
    intro x
    let w : I → DVec F := fun j=>⟨t j*x.x,x.u j,(total l C)⁻¹*x.z⟩
    have he : alpha t i0 w=x.x := by dsimp [alpha,w]; grind [Field.inv_mul_cancel ht0]
    refine ⟨w,?_,?_⟩
    · intro j; rw [he]
    · apply avec_ext
      · exact he
      · intro j; rfl
      · dsimp [forward,forwardMap,w]
        have h : total l (fun j=>C j*((total l C)⁻¹*x.z))=
            ((total l C)⁻¹*x.z)*total l C := by
          rw [←total_mul]; apply total_congr; intro j hj; grind
        rw [h]; grind [Field.inv_mul_cancel hm0]

-- A fibre of A^F; the zero scalar copy is harmless. Recover the shared
-- beta_s using the fixed branch i0. This is a genuine subalgebra and the
-- displayed reverse map is onto, not an interpolation of identities only.
def beta (t : I → F) (i0 : I) (x : F → AVec I F) (s : F) :=
  (x (s*(t i0)⁻¹)).u i0

def reverseMem (t : I → F) (i0 : I) (x : F → AVec I F) :=
  ∀ r, (x r).x=r*(x 1).x ∧ ∀ j, (x r).u j=beta t i0 x (r*t j)

def reverseSub (l : List I) (t C : I → F) (i0 : I) (a : F) (ht0 : t i0≠0) :
    Subalg (productOps F (A l t C a)) where
  mem := reverseMem t i0
  zero_mem := by intro r; dsimp [beta,productOps,A,coordOps]; refine ⟨?_,?_⟩ <;> grind
  add_mem := by
    intro x y hx hy r
    have h1 := hx r; have h2 := hy r
    dsimp [beta,productOps,A,coordOps] at *
    refine ⟨?_,?_⟩ <;> grind
  smul_mem := by
    intro c x hx r
    have h1 := hx r
    dsimp [beta,productOps,A,coordOps] at *
    refine ⟨?_,?_⟩ <;> grind
  mul_mem := by
    intro x y hx hy r
    refine ⟨?_,?_⟩
    · dsimp [productOps,A,coordOps,aMul,dMul]; grind
    · intro j
      let s := r*t j
      let k := s*(t i0)⁻¹
      have hs : k*t i0=s := by dsimp [k]; grind [Field.inv_mul_cancel ht0]
      have hx1 := (hx r).1; have hy1 := (hy r).1
      have hx2 := (hx r).2 j; have hy2 := (hy r).2 j
      have hx3 := (hx k).1; have hy3 := (hy k).1
      have hx4 := (hx k).2 i0; have hy4 := (hy k).2 i0
      change (aMul l t C a 1 0 0 0 1 (x r) (y r)).u j =
          (aMul l t C a 1 0 0 0 1 (x k) (y k)).u i0
      dsimp [aMul,dMul]
      change (x r).u j=beta t i0 x s at hx2
      change (y r).u j=beta t i0 y s at hy2
      rw [hs] at hx4 hy4
      have hxs : t j*(x r).x=t i0*(x k).x := by dsimp [s] at hs; grind
      have hys : t j*(y r).x=t i0*(y k).x := by dsimp [s] at hs; grind
      rw [hxs,hys,hx2,hy2,hx4,hy4]

def reverse (ls : List F) (t : I → F) (i0 : I) (L : F → F) (x : F → AVec I F) :=
  reverseMap ls L (x 1).x (beta t i0 x) (fun r=>(x r).z)

theorem reverse_mul (ls : List F) (l : List I) (t C : I → F) (i0 : I) (a : F)
    (L : F → F) (hconv : convolution ls l t C L) (ht0 : t i0≠0)
    (x y : F → AVec I F) (hx : reverseMem t i0 x) (hy : reverseMem t i0 y) :
    reverse ls t i0 L ((productOps F (A l t C a)).mul x y)=
      (D a).mul (reverse ls t i0 L x) (reverse ls t i0 L y) := by
  have hx' : ∀ r, aLift t (x 1).x (beta t i0 x) (fun s=>(x s).z) r=x r := by
    intro r; exact avec_ext (hx r).1.symm (fun j=>(hx r).2 j |>.symm) rfl
  have hy' : ∀ r, aLift t (y 1).x (beta t i0 y) (fun s=>(y s).z) r=y r := by
    intro r; exact avec_ext (hy r).1.symm (fun j=>(hy r).2 j |>.symm) rfl
  have he := reverse_product ls l t C L hconv a 1 0 0 0 1 (x 1).x (y 1).x
      (beta t i0 x) (beta t i0 y) (fun s=>(x s).z) (fun s=>(y s).z)
  simp only [hx',hy'] at he
  apply dvec_ext
  · rfl
  · have hh := he.1 ((1:F)*(t i0)⁻¹)
    have hs : (1:F)*(t i0)⁻¹*t i0=1 := by grind [Field.inv_mul_cancel ht0]
    have hb := hh.2 i0
    rw [hs] at hb
    dsimp [reverse,reverseMap,beta,productOps,A,coordOps,D,dMul] at *
    simp only [Semiring.one_mul] at hb ⊢
    exact hb
  · have hh := congrArg DVec.z he.2
    dsimp [reverse,reverseMap,productOps,A,coordOps,D,dMul,aMul] at hh ⊢
    exact hh

theorem conv_constant (ls : List F) (l : List I) (t C : I → F) (L : F → F)
    (hconv : convolution ls l t C L) :
    total ls (fun r=>L r*total l C)=1 := by
  have h := hconv (fun _=>1)
  have he : total l (fun j=>C j*(1:F))=total l C := by apply total_congr; intro j hj; grind
  rw [he] at h
  exact h

def reverseHom (ls : List F) (l : List I) (t C : I → F) (i0 : I) (a : F)
    (L : F → F) (hconv : convolution ls l t C L) (ht0 : t i0≠0) :
    SHom (reverseSub l t C i0 a ht0) (D a) where
  f := reverse ls t i0 L
  zero_map := by
    apply dvec_ext
    · rfl
    · rfl
    · dsimp [reverse,reverseMap,productOps,A,coordOps,D]
      rw [show (fun r=>L r*(0:F))=(fun _=>0) by funext r; grind,total_zero]
  add_map := by
    intro x y hx hy
    apply dvec_ext
    · rfl
    · rfl
    · dsimp [reverse,reverseMap,productOps,A,coordOps,D]
      rw [←total_add]
      apply total_congr; intro r hr; grind
  smul_map := by
    intro c x hx
    apply dvec_ext
    · rfl
    · rfl
    · dsimp [reverse,reverseMap,productOps,A,coordOps,D]
      rw [←total_mul]
      apply total_congr; intro r hr; grind
  mul_map := fun hx hy => reverse_mul ls l t C i0 a L hconv ht0 _ _ hx hy
  onto := by
    intro x
    let w : F → AVec I F := fun r=>⟨r*x.x,fun j=>x.u,total l C*x.z⟩
    refine ⟨w,?_,?_⟩
    · intro r; dsimp [w,beta]; refine ⟨?_,?_⟩ <;> grind
    · apply dvec_ext
      · dsimp [reverse,reverseMap,w]; grind
      · rfl
      · dsimp [reverse,reverseMap,w]
        have he : total ls (fun r=>L r*(total l C*x.z))=x.z*total ls (fun r=>L r*total l C) := by
          rw [←total_mul]; apply total_congr; intro r hr; grind
        rw [he,conv_constant ls l t C L hconv]; grind

theorem even_same_variety (ls : List F) (l : List I) (t C : I → F) (i0 : I) (a : F)
    (hl : unitsList ls) (ht : ∀ j, t j≠0) (hm : ∀ d<ls.length, moment l t C d≠0) :
    SameVariety (D a) (A l t C a) := by
  have hn : 0<ls.length := by
    have h := (hl.2 1).mpr (Ne.symm (Field.zero_ne_one (α:=F)))
    cases ls <;> simp_all
  have hm0 : total l C≠0 := by
    have hh := hm 0 hn
    unfold moment at hh
    have he : total l (fun j=>C j*(t j)^0)=total l C := by
      apply total_congr; intro j hj; rw [Semiring.pow_zero]; grind
    rw [he] at hh; exact hh
  let L := inverseWeight l t C ls.length
  have hc : convolution ls l t C L := finite_field_inverse ls l t C hl (fun j _=>ht j) hm
  intro p q
  exact ⟨transfer (forwardHom l t C i0 a (ht i0) hm0),transfer (reverseHom ls l t C i0 a L hc (ht i0))⟩

#print axioms forward_mul
#print axioms reverse_mul
#print axioms even_same_variety
end SpectrumEven45
