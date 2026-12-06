import SpectrumOdd45
import SpectrumCoordinates45
open Lean.Grind DimensionSpectrum45 SpectrumFourier45 SpectrumSignature45 SpectrumCoordinates45 SpectrumOdd45
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
namespace SpectrumOddCritical45
variable {F I : Type} [Field F] [DecidableEq I]

def indices (l : List I) : List (Option I) := none::l.map some

theorem indices_nodup (l : List I) (hn : l.Nodup) : (indices l).Nodup := by
  apply List.nodup_cons.mpr
  refine ⟨?_,nodup_map_inj l some hn (by intro a b h; exact Option.some.inj h)⟩
  simp

theorem indices_complete (l : List I) (hc : ∀ i, i∈l) : ∀ j, j∈indices l := by
  intro j
  cases j with
  | none => simp [indices]
  | some i => simp [indices,hc i]

def quarticTerm : Term F := .mul (.mul (.var 0) (.var 0)) (.mul (.var 0) (.var 0))

def fourth (l : List I) (t : I → F) (x : AVec (Option I) F) :=
    (A l t).mul ((A l t).mul x x) ((A l t).mul x x)

theorem quartic_formula (l : List I) (t : I → F) (x : AVec (Option I) F) :
    fourth l t x = (A l t).smul (x.x*x.x*x.x*x.x) center := by
  apply avec_ext
  · dsimp [fourth,A,center]; grind
  · intro j; dsimp [fourth,A,center]; grind
  · dsimp [fourth,A,center]
    have he : total l (fun _ => (0:F))=0 := total_zero l
    have hsum : total l (fun j => (0:F)*(x.x*x.x+scale t (some j)*(x.x*x.u (some j)-x.u (some j)*x.x))+
         (x.x*x.x+scale t (some j)*(x.x*x.u (some j)-x.u (some j)*x.x))*0+0*0)=0 := by
      rw [show (fun j => (0:F)*(x.x*x.x+scale t (some j)*(x.x*x.u (some j)-x.u (some j)*x.x))+
         (x.x*x.x+scale t (some j)*(x.x*x.u (some j)-x.u (some j)*x.x))*0+0*0)=(fun _=>0) by funext j; grind,total_zero]
    grind

theorem quartic_nonzero (l : List I) (t : I → F) : fourth l t head ≠ (A l t).zero := by
  rw [quartic_formula]
  intro h
  have hz := congrArg AVec.z h
  dsimp [A,head,center] at hz
  grind [Field.zero_ne_one]

theorem odd_diag (l : List I) (t : I → F) (a w : AVec (Option I) F) (hw : w.x=0) :
    ((A l t).mul a w).x=0 ∧ ∀ j, ((A l t).mul a w).u j=(a.x*scale t j)*w.u j := by
  refine ⟨rfl,?_⟩
  intro j; dsimp [A]; grind

theorem odd_nonzero_head_generates (l : List I) (t : I → F) (hn : l.Nodup) (hc : ∀ i, i∈l)
    (ht : ∀ j k, scale t j=scale t k → j=k)
    (S : Subalg (A l t)) (x : AVec (Option I) F) (hx : S.mem x) (hx0 : x.x≠0) :
    ∀ y, S.mem y := by
  have hsq := S.mul_mem hx hx
  have h4 := S.mul_mem hsq hsq
  change S.mem (fourth l t x) at h4
  rw [quartic_formula] at h4
  have hz : S.mem center := scalar_cancel_mem (x.x*x.x*x.x*x.x) (by grind) h4
  let ls := indices l
  have hl := indices_nodup l hn
  have ha := indices_complete l hc
  have hu : ∀ j, S.mem (branch j) := by
    intro j
    have hinj : ∀ i k, x.x*scale t i=x.x*scale t k → i=k := by
      intro i k he
      have hi := Field.mul_inv_cancel hx0
      apply ht
      grind
    obtain ⟨w,hw,hw0,hwt,hkill⟩ := isolate_on_list (mul:=(A l t).mul) ls
      (fun i=>x.x*scale t i) hinj S x (fun y hy=>S.mul_mem hx hy)
      (odd_diag l t x) j ((A l t).mul x x) hsq rfl
    have hwt0 : w.u j≠0 := by
      rw [hwt]
      dsimp [A]; grind
    exact isolated_basis_mem j w hw hw0 hwt0 (fun k hk=>hkill k (ha k) hk) hz
  exact nonzero_head_span ls hl ha hu hz x hx hx0

theorem odd_every_ideal_center (l : List I) (t : I → F) (hn : l.Nodup) (hc : ∀ i, i∈l)
    (ht : ∀ j k, scale t j=scale t k → j=k) (h2 : (2:F)≠0)
    (K : Ideal (A l t)) (x : AVec (Option I) F) (hx : K.mem x) (hne : x≠(A l t).zero) :
    K.mem center := by
  by_cases ha : x.x=0
  · by_cases hb : x.u none=0
    · by_cases htail : ∃ j : I, x.u (some j)≠0
      · obtain ⟨j,hj⟩ := htail
        let ls := indices l
        have hl := indices_complete l hc
        obtain ⟨w,hw,hw0,hwt,hkill⟩ := isolate_on_list (mul:=(A l t).mul) ls (scale t) ht
          K.toSubalg head (fun y hy=>K.left_mem head hy) (by
            intro y hy
            have he := odd_diag l t (head : AVec (Option I) F) y hy
            refine ⟨he.1,?_⟩
            intro i; dsimp [A,head]; grind)
          (some j) x hx ha
        have hv := K.add_mem (K.left_mem head hw) (K.right_mem head hw)
        have hcenter : (A l t).add ((A l t).mul head w) ((A l t).mul w head)=
            (A l t).smul (2*w.u (some j)) center := by
          apply avec_ext
          · dsimp [A,head,center]; grind
          · intro i; dsimp [A,head,center]; grind
          · dsimp [A,head,center]
            have hsum : total l (fun i=>w.u (some i))=w.u (some j) := by
              classical
              calc
                _ = total l (fun i=>if i=j then w.u (some i) else 0) := by
                  apply total_congr
                  intro i hi
                  by_cases he : i=j
                  · simp [he]
                  · have hne' : some i ≠ some j := by simp [he]
                    simp [he,hkill (some i) (hl _) hne']
                _ = w.u (some j) := by rw [total_delta l j hn]; simp [hc j]
            have hsum1 : total l (fun i=>(1:F)*w.u (some i)+0*w.x+1*w.x)=w.u (some j) := by
              rw [←hsum]; apply total_congr; intro i hi; grind
            have hsum2 : total l (fun i=>w.x*0+w.u (some i)*1+w.x*1)=w.u (some j) := by
              rw [←hsum]; apply total_congr; intro i hi; grind
            grind
        rw [hcenter] at hv
        exact scalar_cancel_mem (2*w.u (some j)) (by grind) hv
      · have hall : ∀ j : Option I, x.u j=0 := by
          intro j
          cases j with
          | none => exact hb
          | some i => by_cases h : x.u (some i)=0; exact h; exact False.elim (htail ⟨i,h⟩)
        have hz : x.z≠0 := by
          intro h
          apply hne
          apply avec_ext
          · exact ha
          · exact hall
          · exact h
        exact center_of_mem x hx ha hall hz
    · have hsq := K.mul_mem hx hx
      have he : (A l t).mul x x = (A l t).smul (x.u none*x.u none) center := by
        apply avec_ext
        · dsimp [A,center]; grind
        · intro i; dsimp [A,center]; grind
        · dsimp [A,center]
          have hsum : total l (fun j=>x.x*x.u (some j)+x.u (some j)*x.x+x.x*x.x)=0 := by
            rw [show (fun j=>x.x*x.u (some j)+x.u (some j)*x.x+x.x*x.x)=(fun _=>0) by funext j; grind,total_zero]
          grind
      rw [he] at hsq
      exact scalar_cancel_mem (x.u none*x.u none) (by grind) hsq
  · have h4 := K.mul_mem (K.mul_mem hx hx) (K.mul_mem hx hx)
    change K.mem (fourth l t x) at h4
    rw [quartic_formula] at h4
    exact scalar_cancel_mem (x.x*x.x*x.x*x.x) (by grind) h4

theorem odd_critical (l : List I) (t : I → F) (hn : l.Nodup) (hc : ∀ i, i∈l)
    (ht : ∀ j k, scale t j=scale t k → j=k) (h2 : (2:F)≠0) :
    CriticalWitness (A l t) (quarticTerm : Term F) .zero := by
  apply critical_from_zero_term
  · intro h
    have he := h (fun _=>head)
    change fourth l t head=(A l t).zero at he
    exact quartic_nonzero l t he
  · intro S hp v hv
    change fourth l t (v 0)=(A l t).zero
    have h0 : (v 0).x=0 := by
      by_cases h : (v 0).x=0
      · exact h
      · exact False.elim (hp (odd_nonzero_head_generates l t hn hc ht S (v 0) (hv 0) h))
    rw [quartic_formula]
    apply avec_ext <;> (try intro j) <;> dsimp [A,center] <;> grind
  · intro K hK v
    obtain ⟨x,hx,hne⟩ := hK
    have hz := odd_every_ideal_center l t hn hc ht h2 K x hx hne
    change K.mem (fourth l t (v 0))
    rw [quartic_formula]
    exact K.smul_mem _ hz

theorem odd_construction (l : List I) (t : I → F) (hn : l.Nodup) (hc : ∀ i, i∈l)
    (ht0 : ∀ j, t j≠0) (ht : ∀ j k, scale t j=scale t k → j=k) (h2 : (2:F)≠0) :
    SameVariety (D : Ops F (DVec F)) (A l t) ∧
    CriticalWitness (A l t) (quarticTerm : Term F) .zero :=
  ⟨odd_same_variety l t ht0,odd_critical l t hn hc ht h2⟩

#print axioms quartic_formula
#print axioms odd_nonzero_head_generates
#print axioms odd_every_ideal_center
#print axioms odd_critical
#print axioms odd_construction
end SpectrumOddCritical45
