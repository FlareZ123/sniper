import P17LiftCertificate72
namespace P17SupportAudit63
def supportValid : Bool :=
  P17LiftCertificate72.X.toList.Nodup &&
  P17LiftCertificate72.X.toList.all (fun z =>
    z.1 < 17 && z.2 < 17 && (z.1 != 0 || z.2 != 0))
example : supportValid = true := by native_decide
#print axioms supportValid
end P17SupportAudit63
