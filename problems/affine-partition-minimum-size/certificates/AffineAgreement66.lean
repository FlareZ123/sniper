import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
set_option synthInstance.maxSize 100000
set_option synthInstance.maxHeartbeats 0
namespace AffineAgreement66

theorem affine_scalar_agreement : ∀ a b c d x y : Fin 7,
    a+b*x=c+d*x → a+b*y=c+d*y → x≠y → a=c ∧ b=d := by decide

theorem affine_vector_agreement (n : Nat) (a b c d : Fin n → Fin 7) (x y : Fin 7)
    (hx : ∀ i, a i+b i*x=c i+d i*x) (hy : ∀ i, a i+b i*y=c i+d i*y) (hne : x≠y) :
    a=c ∧ b=d := by
  constructor
  · funext i; exact (affine_scalar_agreement (a i) (b i) (c i) (d i) x y (hx i) (hy i) hne).1
  · funext i; exact (affine_scalar_agreement (a i) (b i) (c i) (d i) x y (hx i) (hy i) hne).2

#print axioms affine_scalar_agreement
#print axioms affine_vector_agreement
end AffineAgreement66
