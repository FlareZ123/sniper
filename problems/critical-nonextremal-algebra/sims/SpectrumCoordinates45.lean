import SpectrumSignature45
open Lean.Grind DimensionSpectrum45 SpectrumFourier45 SpectrumSignature45
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
namespace SpectrumCoordinates45
variable {F J : Type} [Field F]

abbrev Vec (J F : Type) := AVec J F

def coordOps (mul : Vec J F → Vec J F → Vec J F) : Ops F (Vec J F) where
  zero := ⟨0,fun _=>0,0⟩
  add x y := ⟨x.x+y.x,fun j=>x.u j+y.u j,x.z+y.z⟩
  smul c x := ⟨c*x.x,fun j=>c*x.u j,c*x.z⟩
  mul := mul

variable {mul : Vec J F → Vec J F → Vec J F}

def center : Vec J F := ⟨0,fun _=>0,1⟩
def head : Vec J F := ⟨1,fun _=>0,0⟩
def branch [DecidableEq J] (j : J) : Vec J F := ⟨0,fun k=>if k=j then 1 else 0,0⟩

theorem scalar_cancel_mem {S : Subalg (coordOps mul)} {x : Vec J F}
    (r : F) (hr : r≠0) (h : S.mem ((coordOps mul).smul r x)) : S.mem x := by
  have he := S.smul_mem r⁻¹ h
  have heq : (coordOps mul).smul r⁻¹ ((coordOps mul).smul r x)=x := by
    apply avec_ext <;> (try intro j) <;> dsimp [coordOps] <;> grind [Field.inv_mul_cancel hr]
  rw [heq] at he; exact he

theorem center_of_mem {S : Subalg (coordOps mul)} (x : Vec J F)
    (hx : S.mem x) (h0 : x.x=0) (hu : ∀ j, x.u j=0) (hz : x.z≠0) : S.mem center := by
  have he : x=(coordOps mul).smul x.z center := by
    apply avec_ext <;> (try intro j) <;> dsimp [coordOps,center] <;> grind
  rw [he] at hx
  exact scalar_cancel_mem x.z hz hx

-- The interpolation proof uses elementary diagonal filters, not a
-- dimension-dependent Vandermonde lemma or a numerical search.
theorem isolate_on_list [DecidableEq J] (ls : List J) (lam : J → F)
    (hinj : ∀ j k, lam j=lam k → j=k) (S : Subalg (coordOps mul))
    (a : Vec J F) (hact : ∀ w, S.mem w → S.mem (mul a w))
    (hdiag : ∀ w, w.x=0 → (mul a w).x=0 ∧ ∀ j, (mul a w).u j=lam j*w.u j)
    (target : J) (y : Vec J F) (hy : S.mem y) (hy0 : y.x=0) :
    ∃ w, S.mem w ∧ w.x=0 ∧ w.u target=y.u target ∧
      ∀ j∈ls, j≠target → w.u j=0 := by
  induction ls with
  | nil => exact ⟨y,hy,hy0,rfl,by simp⟩
  | cons i ls ih =>
    obtain ⟨w,hw,hw0,hwt,hkill⟩ := ih
    by_cases hit : i=target
    · refine ⟨w,hw,hw0,hwt,?_⟩
      intro j hj hjt
      rcases List.mem_cons.mp hj with h|h
      · exact False.elim (hjt (h.trans hit))
      · exact hkill j h hjt
    · let c := lam target-lam i
      have hc : c≠0 := by
        intro h
        have he : lam target=lam i := by dsimp [c] at h; grind
        exact hit (hinj target i he).symm
      let v := (coordOps mul).smul c⁻¹ ((coordOps mul).add (mul a w) ((coordOps mul).smul (-lam i) w))
      have hv : S.mem v := S.smul_mem _ (S.add_mem (hact w hw) (S.smul_mem _ hw))
      have hdiagw := hdiag w hw0
      have hv0 : v.x=0 := by dsimp [v,coordOps]; grind [hdiagw.1]
      have hvu : ∀ j, v.u j=c⁻¹*(lam j-lam i)*w.u j := by
        intro j; dsimp [v,coordOps]; grind [hdiagw.2 j]
      refine ⟨v,hv,hv0,?_,?_⟩
      · rw [hvu]
        have he := Field.inv_mul_cancel hc
        dsimp [c] at *; grind
      · intro j hj hjt
        rw [hvu]
        rcases List.mem_cons.mp hj with h|h
        · subst j; grind
        · rw [hkill j h hjt]; grind

theorem isolated_basis_mem [DecidableEq J] {S : Subalg (coordOps mul)}
    (target : J) (w : Vec J F) (hw : S.mem w) (hw0 : w.x=0)
    (hwt : w.u target≠0) (hkill : ∀ j, j≠target → w.u j=0)
    (hz : S.mem center) : S.mem (branch target) := by
  have h := S.add_mem hw (S.smul_mem (-w.z) hz)
  have he : (coordOps mul).add w ((coordOps mul).smul (-w.z) center)=
      (coordOps mul).smul (w.u target) (branch target) := by
    apply avec_ext
    · dsimp [coordOps,center,branch]; grind
    · intro j
      dsimp [coordOps,center,branch]
      by_cases hj : j=target
      · subst j; simp; grind
      · simp [hj]; grind [hkill j hj]
    · dsimp [coordOps,center,branch]; grind
  rw [he] at h
  exact scalar_cancel_mem (w.u target) hwt h

-- Exact finite linear span of the coordinate vectors.
def sumVec (ls : List J) (f : J → Vec J F) : Vec J F :=
  ⟨total ls (fun j=>(f j).x),fun k=>total ls (fun j=>(f j).u k),total ls (fun j=>(f j).z)⟩

theorem sumVec_mem {S : Subalg (coordOps mul)} (ls : List J) (f : J → Vec J F)
    (hf : ∀ j∈ls, S.mem (f j)) : S.mem (sumVec ls f) := by
  induction ls with
  | nil => exact S.zero_mem
  | cons j ls ih =>
    have he : sumVec (j::ls) f=(coordOps mul).add (f j) (sumVec ls f) := by
      apply avec_ext <;> (try intro k) <;> rfl
    rw [he]
    exact S.add_mem (hf j (by simp)) (ih (fun k hk=>hf k (by simp [hk])))

theorem head_zero_span [DecidableEq J] {S : Subalg (coordOps mul)}
    (ls : List J) (hn : ls.Nodup) (hc : ∀ j, j∈ls)
    (hu : ∀ j, S.mem (branch j)) (hz : S.mem center)
    (y : Vec J F) (hy : y.x=0) : S.mem y := by
  classical
  let f := fun j => (coordOps mul).smul (y.u j) (branch j)
  have hv := sumVec_mem ls f (fun j _=>S.smul_mem _ (hu j))
  have he : (coordOps mul).add (sumVec ls f) ((coordOps mul).smul y.z center)=y := by
    apply avec_ext
    · dsimp [sumVec,f,coordOps,branch,center]
      have h : total ls (fun j=>y.u j*0)=0 := by
        rw [show (fun j=>y.u j*0)=(fun _=>0) by funext j; grind,total_zero]
      grind
    · intro k
      dsimp [sumVec,f,coordOps,branch,center]
      have h : total ls (fun j=>y.u j*(if k=j then 1 else 0))=y.u k := by
        calc
          _ = total ls (fun j=>if j=k then y.u j else 0) := by
            apply total_congr
            intro j hj
            by_cases h : j=k
            · subst j; simp; grind
            · simp [h,Ne.symm h]; grind
          _ = y.u k := by rw [total_delta ls k hn]; simp [hc k]
      grind
    · dsimp [sumVec,f,coordOps,branch,center]
      have h : total ls (fun j=>y.u j*0)=0 := by
        rw [show (fun j=>y.u j*0)=(fun _=>0) by funext j; grind,total_zero]
      grind
  rw [←he]
  exact S.add_mem hv (S.smul_mem _ hz)

theorem nonzero_head_span [DecidableEq J] {S : Subalg (coordOps mul)}
    (ls : List J) (hn : ls.Nodup) (hc : ∀ j, j∈ls)
    (hu : ∀ j, S.mem (branch j)) (hz : S.mem center)
    (x : Vec J F) (hx : S.mem x) (hx0 : x.x≠0) : ∀ y, S.mem y := by
  intro y
  let c := y.x*x.x⁻¹
  let rest : Vec J F := ⟨0,fun j=>y.u j-c*x.u j,y.z-c*x.z⟩
  have hrest := head_zero_span ls hn hc hu hz rest rfl
  have he : (coordOps mul).add ((coordOps mul).smul c x) rest=y := by
    have hi := Field.inv_mul_cancel hx0
    apply avec_ext <;> (try intro j) <;> dsimp [coordOps,c,rest] <;> grind
  rw [←he]
  exact S.add_mem (S.smul_mem _ hx) hrest

#print axioms isolate_on_list
#print axioms head_zero_span
#print axioms nonzero_head_span
end SpectrumCoordinates45
