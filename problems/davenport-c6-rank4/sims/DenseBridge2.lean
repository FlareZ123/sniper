import DenseData2
open Lean.Grind
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000
namespace DavenportDenseBridge2
open DavenportExact42 DavenportCoefficient117 DavenportCentered117
open DavenportCharacter117 DavenportAtomCubic117 DavenportLiteralCoefficient117
open DavenportCover19 DavenportLiteral19 DavenportNormalize19 DavenportCompression19
open DavenportPunctureDual132 DavenportPunctureLinear132 DavenportPunctureAffine132 DavenportPunctureCenter132
open DavenportPunctureBridge132 DavenportPuncturePencilBridge132 DavenportPunctureCodes132 DavenportDenseData2

def maskCode (ys : Fin 12→V) (u : C) : CodeRow :=
  (encodeV (negativeOddSum (selectedList ys u)),if u=0 then 1 else 0)

theorem masks_complete : ∀ u : C,u∈masks := by decide

theorem direct_codes_holds (ys : Fin 12→V) (g : Fin 12) (ms : List C) (codes : List CodeRow) (a : Coeff)
    (hmask : ms.all (fun u=> !(selected u g))=true)
    (hcodes : ms.map (maskCode ys)=codes)
    (hb : ∀ r∈baseMatrix ys g,Satisfies r a) :
    ∀ r∈codeMatrix codes,Satisfies r a := by
  rw [←codeMatrix_eq] at hb
  intro r hr
  apply hb r
  unfold codeMatrix at hr ⊢
  obtain ⟨c,hc,rfl⟩ := List.mem_map.mp hr
  apply List.mem_map.mpr
  refine ⟨c,?_,rfl⟩
  rw [←hcodes] at hc
  obtain ⟨u,hu,rfl⟩ := List.mem_map.mp hc
  unfold codeRows
  exact List.mem_map.mpr ⟨u,List.mem_filter.mpr ⟨masks_complete u,List.all_eq_true.mp hmask u hu⟩,rfl⟩

/-- Genuine puncture rows, four solved-coordinate constraints, and at most
five remaining center points. The packed computation is kernel checked. -/
theorem canonical_endpoint_in_dense (xs : List CRTVec) (ys : B→V) (g : Fin 12) (z : V)
    (hc : Canonical 4 xs) (ha : atomCRT xs) (hl : xs.length=38)
    (hchoose : ∀ b∈keys 4,(decodeBin b,ys b)∈fiber xs b)
    (hz : (decodeBin (key g),z)∈fiber xs (key g))
    (ms : List C) (d : DenseData)
    (hmask : ms.all (fun u=> !(selected u g))=true)
    (hcodes : ms.map (maskCode (fun i=>ys (key i)))=d.codes)
    (hout : outsideSum (fun i=>ys (key i)) g=decodeV d.Ucode)
    (hcheck : checkData d=true) :
    z∈d.allowed.map decodeV := by
  let yy : Fin 12→V := fun i=>ys (key i)
  obtain ⟨p,hd,hrows⟩ := canonical_endpoint_rows xs ys g z hc ha hl hchoose hz
  obtain ⟨a,he⟩ := coefficient_rep p hd
  have hb := actual_base_holds yy g z p a he hrows
  have hsel := direct_codes_holds yy g ms d.codes a hmask hcodes hb
  have hzero := actual_center_zero yy g z p a he hrows
  have hr : ∀ v∈zero 4::curvProbes,
      polyAt a (add (halfV (negativeOddSum (singletonList (replace yy g z)))) v)+
      polyAt a (sub (halfV (negativeOddSum (singletonList (replace yy g z)))) v)=0 := by
    intro v hv
    apply actual_reflection yy g z p a he hrows v
    rw [probes_eq]
    exact hv
  have h := checkData_sound d a _ hcheck hsel hzero hr
  rw [←hout,actual_label_center] at h
  exact h

#print axioms direct_codes_holds
#print axioms canonical_endpoint_in_dense
end DavenportDenseBridge2
