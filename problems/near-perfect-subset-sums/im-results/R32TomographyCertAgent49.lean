import R32TomographyAgent49
namespace R32Agent49
set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
theorem tomography_certificate : expandedProfiles.length=35 ∧ tomoCount=315 ∧ tomoTest=true := by decide +kernel

theorem exceptional_elementary_profile_impossible (total neg : Nat → Nat → Nat → Int)
    (htotal : ∀ d<4,∀ t<3,∀ z<7,lineSum total d t z=unsignedEx.getD (crt21 t z) 0)
    (hneg : ∀ x<3,∀ y<3,∀ z<7,0≤neg x y z ∧ neg x y z≤total x y z)
    (hprofiles : ∀ d<4, ∃ p ∈ expandedProfiles, ∀ t<3,∀ z<7,lineSum neg d t z=p.getD (crt21 t z) 0) : False :=
  elementary_exceptional_impossible total neg tomography_certificate.2.2 htotal hneg hprofiles
#print axioms exceptional_elementary_profile_impossible
end R32Agent49
