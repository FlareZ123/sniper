import Std
set_option autoImplicit false
set_option warningAsError true

namespace OuterGF4Scalar38

-- The sharp product-grid footprint estimates used in the F4^4 proof.
theorem support_product_eight : ∀ a b c d : Fin 4,
    a.val + b.val + c.val + d.val ≤ 8 →
      8 ≤ (4-a.val)*(4-b.val)*(4-c.val)*(4-d.val) := by decide

theorem support_product_seven : ∀ a b c d : Fin 4,
    a.val + b.val + c.val + d.val ≤ 7 →
      12 ≤ (4-a.val)*(4-b.val)*(4-c.val)*(4-d.val) := by decide

-- A monomial of total degree < 12 has at least one exponent < 3.
theorem small_exponent (a b c d : Nat) (h : a+b+c+d ≤ 11) :
    a < 3 ∨ b < 3 ∨ c < 3 ∨ d < 3 := by omega

-- A symmetric adjacency inside an eight-element selected set excludes
-- two distinct labels from the polynomial support; 0 adds only one.
theorem two_excluded (t s : Nat) (ht : t ≤ 8) (hs : 8 ≤ s)
    (hexcluded : s + 2 ≤ t+1) : False := by omega

-- Nine surviving points cannot be a union of cosets of a nonzero F4-space.
theorem nine_not_cosets (k : Nat) (h : 4*k = 9) : False := by omega

-- Partition four remaining nonzero labels into two independent pairs.
-- Here R means lying on the same one-dimensional subspace; no triple is allowed.
theorem independent_pairing {α : Type} (R : α → α → Prop)
    (sym : ∀ x y, R x y → R y x)
    (trans : ∀ x y z, R x y → R y z → R x z)
    (a b c d : α)
    (abc : ¬(R a b ∧ R a c)) (abd : ¬(R a b ∧ R a d))
    (acd : ¬(R c d ∧ R c a)) (bcd : ¬(R c d ∧ R c b)) :
    (¬R a b ∧ ¬R c d) ∨ (¬R a c ∧ ¬R b d) := by
  classical
  by_cases hab : R a b
  · right
    constructor
    · exact fun hac => abc ⟨hab,hac⟩
    · exact fun hbd => abd ⟨hab,trans a b d hab hbd⟩
  · by_cases hcd : R c d
    · right
      constructor
      · exact fun hac => acd ⟨hcd,sym a c hac⟩
      · exact fun hbd => bcd ⟨hcd,trans c d b hcd (sym b d hbd)⟩
    · exact Or.inl ⟨hab,hcd⟩

-- Concrete F4 encoding: 0, 1, w, w+1; w^2=w+1.
abbrev F4 := Fin 4
def fadd (a b : F4) : F4 := ⟨(a.val ^^^ b.val) % 4, by omega⟩
def fmul (a b : F4) : F4 :=
  match a.val,b.val with
  | 0,_ | _,0 => 0
  | 1,_ => b
  | _,1 => a
  | 2,2 => 3
  | 2,3 | 3,2 => 1
  | _,_ => 2

def fpow (a : F4) : Nat → F4
  | 0 => 1
  | n+1 => fmul a (fpow a n)

def sumPowers (e : Nat) : F4 :=
  fadd (fadd (fpow 0 e) (fpow 1 e)) (fadd (fpow 2 e) (fpow 3 e))

theorem sum_power_small : ∀ e : Fin 3, sumPowers e.val = 0 := by decide

theorem f4_mul_zero : ∀ a : F4, fmul a 0 = 0 ∧ fmul 0 a = 0 := by decide

theorem field_identities :
  (∀ a b c : F4, fmul a (fadd b c) = fadd (fmul a b) (fmul a c)) ∧
  (∀ a b c : F4, fmul (fmul a b) c = fmul a (fmul b c)) ∧
  (∀ a b : F4, fmul a b = fmul b a) ∧
  (∀ a b c : F4, fadd (fadd a b) c = fadd a (fadd b c)) ∧
  (∀ a b : F4, fadd a b = fadd b a) := by decide

-- A monomial's separated sum vanishes at degree <= 11.
theorem monomial_sum_zero (a b c d : Nat) (h : a+b+c+d ≤ 11) :
    fmul (fmul (sumPowers a) (sumPowers b))
      (fmul (sumPowers c) (sumPowers d)) = 0 := by
  rcases small_exponent a b c d h with ha|hb|hc|hd
  · rw [sum_power_small ⟨a,ha⟩, (f4_mul_zero _).2, (f4_mul_zero _).2]
  · rw [sum_power_small ⟨b,hb⟩, (f4_mul_zero _).1, (f4_mul_zero _).2]
  · rw [sum_power_small ⟨c,hc⟩, (f4_mul_zero _).2, (f4_mul_zero _).1]
  · rw [sum_power_small ⟨d,hd⟩, (f4_mul_zero _).1, (f4_mul_zero _).1]

-- For any nonzero pairing value exactly one nonzero scalar yields 1.
theorem nonzero_scalar_hits_one : ∀ b : F4, b ≠ 0 →
    ∃ a : F4, a ≠ 0 ∧ fmul a b = 1 := by decide

#print axioms support_product_eight
#print axioms support_product_seven
#print axioms small_exponent
#print axioms two_excluded
#print axioms nine_not_cosets
#print axioms independent_pairing
#print axioms sum_power_small
#print axioms f4_mul_zero
#print axioms field_identities
#print axioms monomial_sum_zero
#print axioms nonzero_scalar_hits_one
end OuterGF4Scalar38
