import PunctureResidual132
open Lean.Grind
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000
namespace DavenportPunctureResidualBridge132
open DavenportPunctureDual132 DavenportPunctureLinear132 DavenportPunctureAffine132 DavenportPunctureCenter132 DavenportPunctureCodes132 DavenportPunctureResidual132
open DavenportPunctureBridge132 DavenportPuncturePencilBridge132
open DavenportExact42 DavenportCover19 DavenportLiteral19 DavenportNormalize19 DavenportCompression19
open DavenportCentered117 DavenportCharacter117 DavenportAtomCubic117 DavenportLiteralCoefficient117

/-- The residual route applies to high-nullity fibers without enumerating
all coefficient assignments. The only finite cover is all 625 centers. -/
theorem canonical_endpoint_in_cached_residual {k : Nat} (xs : List CRTVec) (ys : B→V) (g : Fin 12) (z : V)
    (hc : Canonical 4 xs) (ha : atomCRT xs) (hl : xs.length=38)
    (hchoose : ∀ b∈keys 4,(decodeBin b,ys b)∈fiber xs b)
    (hz : (decodeBin (key g),z)∈fiber xs (key g))
    (is : List Nat) (codes : List CodeRow) (mat : List (LinRow 35))
    (hcodes : selectRows (codeRows (fun i=>ys (key i)) g) is=codes)
    (hmat : matrixEq (codeMatrix codes) mat=true)
    (cert : AffineCert 35 k) (table : Nat→LinRow k) (allowed : List V) (duals : Nat→List Entry)
    (hbase : checkAffine mat cert=true) (htab : tableCheck cert table=true)
    (hcheck : checkResidualDomain table (outsideSum (fun i=>ys (key i)) g) allowed duals=true) : z∈allowed := by
  let yy : Fin 12→V := fun i=>ys (key i)
  obtain ⟨p,hd,hrows⟩ := canonical_endpoint_rows xs ys g z hc ha hl hchoose hz
  obtain ⟨a,he⟩ := coefficient_rep p hd
  have hb := actual_base_holds yy g z p a he hrows
  have hsel := selected_code_holds yy g is codes hcodes a hb
  rw [matrixEq_eq _ _ hmat] at hsel
  let x := halfV (negativeOddSum (singletonList (replace yy g z)))
  have hr : ∀ v∈DavenportPunctureLinear132.zero 4::curvProbes,polyAt a (add x v)+polyAt a (sub x v)=0 := by
    intro v hv
    apply actual_reflection yy g z p a he hrows v
    rw [probes_eq]
    exact hv
  have h := checkResidualDomain_sound mat cert table _ x allowed duals a hbase htab hcheck hsel hr
  exact (actual_label_center yy g z) ▸ h

#print axioms canonical_endpoint_in_cached_residual
end DavenportPunctureResidualBridge132
