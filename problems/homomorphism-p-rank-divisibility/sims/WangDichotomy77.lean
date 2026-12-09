import Std

namespace WangDichotomy77

/-- Arithmetic core: a residue for m^n modulo q, together with the
inverse-root congruence, forces q to divide the hom-count expression. -/
theorem residue_divisibility (q b m n u k v : Nat)
    (hm : m^n = u + q*k) (hu : b*u + 1 = q*v) :
    q ∣ 1 + b*m^n := by
  refine ⟨v + b*k, ?_⟩
  rw [hm, Nat.mul_add]
  have hmul : b*(q*k) = q*(b*k) := by
    calc
      b*(q*k) = (b*q)*k := by rw [Nat.mul_assoc]
      _ = (q*b)*k := by rw [Nat.mul_comm b q]
      _ = q*(b*k) := by rw [Nat.mul_assoc]
  calc
    1 + (b*u + b*(q*k)) = (1+b*u)+b*(q*k) := by rw [Nat.add_assoc]
    _ = (1+b*u)+q*(b*k) := by rw [hmul]
    _ = q*v + q*(b*k) := by rw [Nat.add_comm 1 (b*u), hu]
    _ = q*(v+b*k) := by rw [Nat.mul_add]

/-- Specialization to b=p^d-1. The finite-group argument supplies the
count 1+(p^d-1)m^(p-1); this theorem checks the arithmetic consequence. -/
theorem hom_count_divisible (p d a m u k v : Nat)
    (hm : m^(p-1) = u + p^a*k)
    (hu : (p^d-1)*u + 1 = p^a*v) :
    p^a ∣ 1 + (p^d-1)*m^(p-1) :=
  residue_divisibility (p^a) (p^d-1) m (p-1) u k v hm hu

/-- Exact valuation in divisibility form: divisibility by p^a and
nondivisibility by p^(a+1). -/
theorem exact_hom_count_divisibility (p d a m u k v : Nat)
    (hm : m^(p-1) = u + p^a*k)
    (hu : (p^d-1)*u + 1 = p^a*v)
    (hnext : ¬ p^(a+1) ∣ 1 + (p^d-1)*m^(p-1)) :
    p^a ∣ 1 + (p^d-1)*m^(p-1) ∧
      ¬ p^(a+1) ∣ 1 + (p^d-1)*m^(p-1) := by
  exact ⟨hom_count_divisible p d a m u k v hm hu, hnext⟩

#print axioms residue_divisibility
#print axioms hom_count_divisible
#print axioms exact_hom_count_divisibility

end WangDichotomy77
