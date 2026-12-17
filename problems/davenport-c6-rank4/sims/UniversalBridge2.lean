import PunctureCodes132
import UniversalCenter2
open Lean.Grind
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000

namespace DavenportUniversalBridge2
open DavenportExact42 DavenportCoefficient117 DavenportCentered117
open DavenportCharacter117 DavenportAtomCubic117 DavenportLiteralCoefficient117
open DavenportCover19 DavenportLiteral19 DavenportNormalize19 DavenportCompression19
open DavenportPunctureDual132 DavenportPunctureLinear132 DavenportPunctureAffine132 DavenportPunctureCenter132
open DavenportPunctureBridge132 DavenportPuncturePencilBridge132 DavenportPunctureCodes132
open DavenportUniversalCenter2

/-- Only selected genuine mask equations, certified coefficient and center
covers, and direct residual checks on the surviving centers are required. -/
theorem canonical_endpoint_in_universal {k j : Nat} (xs : List CRTVec) (ys : B→V) (g : Fin 12) (z : V)
    (hc : Canonical 4 xs) (ha : atomCRT xs) (hl : xs.length=38)
    (hchoose : ∀ b∈keys 4,(decodeBin b,ys b)∈fiber xs b)
    (hz : (decodeBin (key g),z)∈fiber xs (key g))
    (is : List Nat) (codes : List CodeRow) (mat : List (LinRow 35))
    (hcodes : selectRows (codeRows (fun i=>ys (key i)) g) is=codes)
    (hmat : matrixEq (codeMatrix codes) mat=true)
    (cert : AffineCert 35 k) (ws : List (List Entry)) (center : AffineCert 4 j)
    (allowed : List V) (duals : DavenportPunctureLinear132.Vec j→List Entry)
    (hcheck : checkDomain mat cert ws center (outsideSum (fun i=>ys (key i)) g) allowed duals=true) :
    z∈allowed := by
  let yy : Fin 12→V := fun i=>ys (key i)
  obtain ⟨p,hd,hrows⟩ := canonical_endpoint_rows xs ys g z hc ha hl hchoose hz
  obtain ⟨a,he⟩ := coefficient_rep p hd
  have hb := actual_base_holds yy g z p a he hrows
  have hsel := selected_code_holds yy g is codes hcodes a hb
  rw [matrixEq_eq _ _ hmat] at hsel
  have hzero := actual_center_zero yy g z p a he hrows
  have hr : ∀ v∈zero 4::curvProbes,
      polyAt a (add (halfV (negativeOddSum (singletonList (replace yy g z)))) v)+
      polyAt a (sub (halfV (negativeOddSum (singletonList (replace yy g z)))) v)=0 := by
    intro v hv
    apply actual_reflection yy g z p a he hrows v
    rw [probes_eq]
    exact hv
  have h := checkDomain_sound mat cert ws center _ _ allowed duals a hcheck hsel hzero hr
  rwa [actual_label_center] at h

#print axioms canonical_endpoint_in_universal
end DavenportUniversalBridge2
