import SpectrumSignature45
open Lean.Grind DimensionSpectrum45 SpectrumFourier45 SpectrumSignature45
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option maxHeartbeats 1000000
namespace SpectrumOdd45
variable {F I : Type} [Field F]

-- The fixed 3D generator and the (|I|+3)-dimensional odd-field family.
def D : Ops F (DVec F) where
  zero := ⟨0,0,0⟩
  add x y := ⟨x.x+y.x,x.u+y.u,x.z+y.z⟩
  smul c x := ⟨c*x.x,c*x.u,c*x.z⟩
  mul x y := ⟨0,x.x*y.x+x.x*y.u-x.u*y.x,x.u*y.u⟩

def scale (t : I → F) : Option I → F
  | none => 1
  | some j => t j

def A (l : List I) (t : I → F) : Ops F (AVec (Option I) F) where
  zero := ⟨0,fun _ => 0,0⟩
  add x y := ⟨x.x+y.x,fun j=>x.u j+y.u j,x.z+y.z⟩
  smul c x := ⟨c*x.x,fun j=>c*x.u j,c*x.z⟩
  mul x y := ⟨0,fun j=>x.x*y.x+scale t j*(x.x*y.u j-x.u j*y.x),
    x.u none*y.u none+total l (fun j=>x.x*y.u (some j)+x.u (some j)*y.x+x.x*y.x)⟩

-- One base and two coordinates per extra branch.
abbrev PairIndex (I : Type) := Option (I × Bool)
def base {V : Type} (x : PairIndex I → V) := x none
def minus {V : Type} (x : PairIndex I → V) (j : I) := x (some (j,false))
def plus {V : Type} (x : PairIndex I → V) (j : I) := x (some (j,true))

def forwardMem (t : I → F) (x : PairIndex I → DVec F) : Prop :=
  ∀ j, (minus x j).x=t j*(base x).x ∧ (plus x j).x=t j*(base x).x ∧
    (plus x j).u=(minus x j).u+t j*t j*(base x).x

def forwardSub (t : I → F) : Subalg (productOps (PairIndex I) (D (F:=F))) where
  mem := forwardMem t
  zero_mem := by intro j; dsimp [base,minus,plus,productOps,D]; grind
  add_mem := by
    intro x y hx hy j
    have h1 := hx j; have h2 := hy j
    dsimp [base,minus,plus,productOps,D] at *; grind
  smul_mem := by
    intro c x hx j
    have h1 := hx j
    dsimp [base,minus,plus,productOps,D] at *; grind
  mul_mem := by
    intro x y hx hy j
    have h1 := hx j; have h2 := hy j
    dsimp [base,minus,plus,productOps,D] at *; grind

def forward (l : List I) (t : I → F) (x : PairIndex I → DVec F) : AVec (Option I) F :=
  ⟨(base x).x,fun j=>match j with
    | none => (base x).u
    | some i => (t i*t i)⁻¹*(minus x i).u,
    (base x).z+total l (fun j=>(t j*t j*t j*t j)⁻¹*((plus x j).z-(minus x j).z))⟩

theorem forward_mul (l : List I) (t : I → F) (ht : ∀ j, t j≠0)
    (x y : PairIndex I → DVec F) (hx : forwardMem t x) (hy : forwardMem t y) :
    forward l t ((productOps (PairIndex I) D).mul x y)=
      (A l t).mul (forward l t x) (forward l t y) := by
  apply avec_ext
  · rfl
  · intro j
    cases j with
    | none => dsimp [forward,base,minus,plus,A,D,productOps,scale]; grind
    | some j =>
      have h1 := hx j; have h2 := hy j
      have ht2 : t j*t j≠0 := by grind [ht j]
      have hi := Field.inv_mul_cancel ht2
      dsimp [forward,base,minus,plus,A,D,productOps,scale] at *
      grind
  · dsimp [forward,base,minus,plus,A,D,productOps]
    congr 1
    apply total_congr
    intro j hj
    have h1 := hx j; have h2 := hy j
    have ht2 : t j*t j≠0 := by grind [ht j]
    have ht4 : t j*t j*t j*t j≠0 := by grind [ht j]
    have hi2 := Field.inv_mul_cancel ht2
    have hi4 := Field.inv_mul_cancel ht4
    dsimp [base,minus,plus] at *
    grind

def forwardHom (l : List I) (t : I → F) (ht : ∀ j, t j≠0) :
    SHom (forwardSub t) (A l t) where
  f := forward l t
  zero_map := by
    apply avec_ext
    · rfl
    · intro j; cases j <;> dsimp [forward,base,minus,plus,productOps,D,A] <;> grind
    · dsimp [forward,base,minus,plus,productOps,D,A]
      rw [show (fun j : I => (t j*t j*t j*t j)⁻¹*((0:F)-0)) = fun _ => 0 by funext j; grind,total_zero]
      grind
  add_map := by
    intro x y hx hy
    apply avec_ext
    · rfl
    · intro j; cases j <;> dsimp [forward,base,minus,plus,productOps,D,A] <;> grind
    · dsimp [forward,base,minus,plus,productOps,D,A]
      have he : total l (fun j => (t j*t j*t j*t j)⁻¹ *
          ((x (some (j,true))).z+(y (some (j,true))).z-
            ((x (some (j,false))).z+(y (some (j,false))).z))) =
          total l (fun j => (t j*t j*t j*t j)⁻¹*((x (some (j,true))).z-(x (some (j,false))).z)+
            (t j*t j*t j*t j)⁻¹*((y (some (j,true))).z-(y (some (j,false))).z)) := by
        apply total_congr; intro j hj; grind
      rw [he,total_add]; grind
  smul_map := by
    intro c x hx
    apply avec_ext
    · rfl
    · intro j; cases j <;> dsimp [forward,base,minus,plus,productOps,D,A] <;> grind
    · dsimp [forward,base,minus,plus,productOps,D,A]
      rw [show total l (fun j => (t j*t j*t j*t j)⁻¹*(c*(x (some (j,true))).z-c*(x (some (j,false))).z)) =
          c*total l (fun j => (t j*t j*t j*t j)⁻¹*((x (some (j,true))).z-(x (some (j,false))).z)) by
        rw [←total_mul]; apply total_congr; intro j hj; grind]
      grind
  mul_map := fun hx hy => forward_mul l t ht _ _ hx hy
  onto := by
    intro x
    let w : PairIndex I → DVec F := fun j=>match j with
      | none => ⟨x.x,x.u none,x.z⟩
      | some (i,b) => ⟨t i*x.x,t i*t i*(x.u (some i)+(if b then x.x else 0)),0⟩
    refine ⟨w,?_,?_⟩
    · intro j; dsimp [w,base,minus,plus]; grind
    · apply avec_ext
      · rfl
      · intro j; cases j with
        | none => rfl
        | some i =>
          have h : t i*t i≠0 := by grind [ht i]
          have hi := Field.inv_mul_cancel h
          dsimp [forward,w,base,minus,plus]; grind
      · dsimp [forward,w,base,minus,plus]
        rw [show (fun j : I => (t j*t j*t j*t j)⁻¹*((0:F)-0)) = fun _=>0 by funext j; grind,total_zero]
        grind

-- Reverse fibre: compare pairs with identical tail coordinates and a
-- deliberate shift in their first branch. The other coordinates are free.
def reverseMem (t : I → F) (x : PairIndex I → AVec (Option I) F) : Prop :=
  ∀ j, (minus x j).x=t j*(base x).x ∧ (plus x j).x=t j*(base x).x ∧
    (minus x j).u none=t j*t j*(base x).u (some j) ∧
    (plus x j).u none=t j*t j*((base x).u (some j)+(base x).x) ∧
    ∀ i, (minus x j).u (some i)=(plus x j).u (some i)

def reverseSub (l : List I) (t : I → F) : Subalg (productOps (PairIndex I) (A l t)) where
  mem := reverseMem t
  zero_mem := by intro j; dsimp [base,minus,plus,productOps,A]; refine ⟨?_,?_,?_,?_,?_⟩ <;> grind
  add_mem := by
    intro x y hx hy j
    obtain ⟨h1,h2,h3,h4,h5⟩ := hx j
    obtain ⟨g1,g2,g3,g4,g5⟩ := hy j
    dsimp [base,minus,plus,productOps,A] at *
    refine ⟨?_,?_,?_,?_,?_⟩ <;> (try grind)
  smul_mem := by
    intro c x hx j
    obtain ⟨h1,h2,h3,h4,h5⟩ := hx j
    dsimp [base,minus,plus,productOps,A] at *
    refine ⟨?_,?_,?_,?_,?_⟩ <;> (try grind)
  mul_mem := by
    intro x y hx hy j
    obtain ⟨h1,h2,h3,h4,h5⟩ := hx j
    obtain ⟨g1,g2,g3,g4,g5⟩ := hy j
    dsimp [base,minus,plus,productOps,A,scale] at *
    refine ⟨?_,?_,?_,?_,?_⟩ <;> (try grind)

def reverse (l : List I) (t : I → F) (x : PairIndex I → AVec (Option I) F) : DVec F :=
  ⟨(base x).x,(base x).u none,(base x).z-
    total l (fun j=>(t j*t j*t j*t j)⁻¹*((plus x j).z-(minus x j).z))⟩

theorem reverse_mul (l : List I) (t : I → F) (ht : ∀ j, t j≠0)
    (x y : PairIndex I → AVec (Option I) F) (hx : reverseMem t x) (hy : reverseMem t y) :
    reverse l t ((productOps (PairIndex I) (A l t)).mul x y)=
      D.mul (reverse l t x) (reverse l t y) := by
  apply dvec_ext
  · rfl
  · dsimp [reverse,base,minus,plus,A,D,productOps,scale]; grind
  · dsimp [reverse,base,minus,plus,A,D,productOps]
    have he : total l (fun j => (t j*t j*t j*t j)⁻¹ *
        ((x (some (j,true))).u none*(y (some (j,true))).u none+
          total l (fun i => (x (some (j,true))).x*(y (some (j,true))).u (some i)+
            (x (some (j,true))).u (some i)*(y (some (j,true))).x+
            (x (some (j,true))).x*(y (some (j,true))).x)-
          ((x (some (j,false))).u none*(y (some (j,false))).u none+
          total l (fun i => (x (some (j,false))).x*(y (some (j,false))).u (some i)+
            (x (some (j,false))).u (some i)*(y (some (j,false))).x+
            (x (some (j,false))).x*(y (some (j,false))).x)))) =
        total l (fun j => (x none).x*(y none).u (some j)+(x none).u (some j)*(y none).x+(x none).x*(y none).x) := by
      apply total_congr
      intro j hj
      obtain ⟨h1,h2,h3,h4,h5⟩ := hx j
      obtain ⟨g1,g2,g3,g4,g5⟩ := hy j
      dsimp [base,minus,plus] at *
      have hsum : total l (fun i => (x (some (j,true))).x*(y (some (j,true))).u (some i)+
            (x (some (j,true))).u (some i)*(y (some (j,true))).x+
            (x (some (j,true))).x*(y (some (j,true))).x) =
          total l (fun i => (x (some (j,false))).x*(y (some (j,false))).u (some i)+
            (x (some (j,false))).u (some i)*(y (some (j,false))).x+
            (x (some (j,false))).x*(y (some (j,false))).x) := by
        apply total_congr
        intro i hi
        grind [h5 i,g5 i]
      rw [hsum]
      have ht4 : t j*t j*t j*t j≠0 := by grind [ht j]
      have hi := Field.inv_mul_cancel ht4
      grind
    rw [he]
    grind

def reverseHom (l : List I) (t : I → F) (ht : ∀ j, t j≠0) :
    SHom (reverseSub l t) D where
  f := reverse l t
  zero_map := by
    apply dvec_ext
    · rfl
    · rfl
    · dsimp [reverse,base,minus,plus,productOps,D,A]
      rw [show (fun j : I => (t j*t j*t j*t j)⁻¹*((0:F)-0)) = fun _ => 0 by funext j; grind,total_zero]
      grind
  add_map := by
    intro x y hx hy
    apply dvec_ext
    · rfl
    · rfl
    · dsimp [reverse,base,minus,plus,productOps,D,A]
      have he : total l (fun j => (t j*t j*t j*t j)⁻¹*
          ((x (some (j,true))).z+(y (some (j,true))).z-
            ((x (some (j,false))).z+(y (some (j,false))).z))) =
          total l (fun j => (t j*t j*t j*t j)⁻¹*((x (some (j,true))).z-(x (some (j,false))).z))+
          total l (fun j => (t j*t j*t j*t j)⁻¹*((y (some (j,true))).z-(y (some (j,false))).z)) := by
        rw [←total_add]; apply total_congr; intro j hj; grind
      rw [he]; grind
  smul_map := by
    intro c x hx
    apply dvec_ext
    · rfl
    · rfl
    · dsimp [reverse,base,minus,plus,productOps,D,A]
      rw [show total l (fun j => (t j*t j*t j*t j)⁻¹*(c*(x (some (j,true))).z-c*(x (some (j,false))).z)) =
          c*total l (fun j => (t j*t j*t j*t j)⁻¹*((x (some (j,true))).z-(x (some (j,false))).z)) by
        rw [←total_mul]; apply total_congr; intro j hj; grind]
      grind
  mul_map := fun hx hy => reverse_mul l t ht _ _ hx hy
  onto := by
    intro x
    let w : PairIndex I → AVec (Option I) F := fun j=>match j with
      | none => ⟨x.x,fun i=>match i with | none => x.u | some _ => 0,x.z⟩
      | some (i,b) => ⟨t i*x.x,fun k=>match k with
        | none => t i*t i*(if b then x.x else 0)
        | some _ => 0,0⟩
    refine ⟨w,?_,?_⟩
    · intro j; dsimp [w,base,minus,plus]; refine ⟨?_,?_,?_,?_,?_⟩ <;> grind
    · apply dvec_ext
      · rfl
      · rfl
      · dsimp [reverse,w,base,minus,plus]
        rw [show (fun j : I => (t j*t j*t j*t j)⁻¹*((0:F)-0)) = fun _=>0 by funext j; grind,total_zero]
        grind

theorem odd_same_variety (l : List I) (t : I → F) (ht : ∀ j, t j≠0) :
    SameVariety (D : Ops F (DVec F)) (A l t) := by
  intro p q
  exact ⟨transfer (forwardHom l t ht),transfer (reverseHom l t ht)⟩

#print axioms forward_mul
#print axioms reverse_mul
#print axioms odd_same_variety
end SpectrumOdd45
