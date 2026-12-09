import Std
open Lean.Grind
namespace AUNoncyclic77

-- The rank-two directions are projective points in the parameter space.
-- The hypotheses are exactly the kernel/image/hyperplane incidence facts
-- supplied by the rank-2/4 code; the proof itself is purely combinatorial.
theorem no_distinct_images_in_hyperplane
    {P K I H : Type} (ker : P → K) (img : P → I) (inside : P → H → Prop)
    (same : ∀ x y h, img x = img y → (inside x h ↔ inside y h))
    (cross : ∀ x y h, inside x h → inside y h → img x ≠ img y → ker x = ker y)
    (fill : ∀ x y h, x ≠ y → ker x = ker y → inside x h → inside y h →
       ∀ z, inside z h ↔ ker z = ker x)
    (separate : ∀ x y, img x ≠ img y → ∃ h, inside x h ∧ ¬inside y h)
    (thick : ∀ x h, inside x h → ∃ z, z ≠ x ∧ inside z h) :
    ∀ x y h, inside x h → inside y h → img x = img y := by
  intro x y h hx hy
  classical
  by_cases hn : img x = img y
  · exact hn
  · exfalso
    have hxy : x ≠ y := by intro e; subst y; contradiction
    have hk := cross x y h hx hy hn
    have hall := fill x y h hxy hk hx hy
    obtain ⟨h',hx',hny'⟩ := separate x y hn
    obtain ⟨z,hzx,hz'⟩ := thick x h' hx'
    have hkz : ker x = ker z := by
      by_cases he : img x = img z
      · have hz := (same x z h he).mp hx
        exact ((hall z).mp hz).symm
      · exact cross x z h' hx' hz' he
    have hall' := fill x z h' (Ne.symm hzx) hkz hx' hz'
    exact hny' ((hall' y).mpr hk.symm)

theorem image_fills_hyperplane {P I H : Type} (img : P → I) (inside : P → H → Prop)
    (same : ∀ x y h, img x = img y → (inside x h ↔ inside y h))
    (unique : ∀ x y h, inside x h → inside y h → img x = img y)
    (x : P) (h : H) (hx : inside x h) :
    ∀ y, inside y h ↔ img y = img x := by
  intro y
  constructor
  · intro hy; exact unique y x h hy hx
  · intro hy; exact (same y x h hy).mpr hx

-- The two possible kernel-spread multiplicities in the regulus argument.
def mult2 (q n : Nat) : Prop := n = 0 ∨ n = q-1 ∨ n = q*q-1

theorem regulus_multiplicity (q a b : Nat) (hq : 2 <= q)
    (ha : mult2 q a) (hb : mult2 q b) (hs : a+b=q*q-1) :
    (a=0 ∧ b=q*q-1) ∨ (b=0 ∧ a=q*q-1) := by
  have hmul := Nat.mul_le_mul_right q hq
  unfold mult2 at ha hb
  rcases ha with h|h|h <;> rcases hb with j|j|j <;> omega

theorem switch_too_many_common (q : Nat) (hq : 3 <= q) : q+1 < q*q-q := by
  have hmul := Nat.mul_le_mul_right q hq
  omega

theorem cubic_line_union_too_small (q : Nat) (hq : 3 <= q) :
    (q+1)*(q+1) < q*q*q+1 := by
  have hmul : 3*(q*q) <= q*q*q := by simpa [Nat.mul_assoc] using Nat.mul_le_mul_right (q*q) hq
  have hmul2 := Nat.mul_le_mul_right q hq
  simp [Nat.add_mul, Nat.mul_add] at *
  omega

theorem cubic_noncollinear_count (q A : Nat) (hq : 4 <= q) (hA : A <= q) :
    2*(q*q+q+1)+(q-1)*A < q*q*q+1 := by
  have h1 : 4*(q*q) <= q*q*q := by simpa [Nat.mul_assoc] using Nat.mul_le_mul_right (q*q) hq
  have h2 := Nat.mul_le_mul_right q hq
  have h3 := Nat.mul_le_mul_left (q-1) hA
  have hs : (q-1)*q+q=q*q := by
    have he : q-1+1=q := by omega
    calc (q-1)*q+q = (q-1+1)*q := by simp [Nat.add_mul]
         _ = q*q := by rw [he]
  simp [Nat.mul_add, Nat.add_mul] at *
  omega

-- Finite F3 affine-grid step: every permutation is affine.
theorem ternary_permutation_affine :
    ∀ a b c : Fin 3, a ≠ b → a ≠ c → b ≠ c →
       ∃ m k : Fin 3, m ≠ 0 ∧ k = a ∧ m+k=b ∧ m*2+k=c := by decide

-- Odd-characteristic ternary plane parity step, expressed in counts.
theorem ternary_plane_parity (a b c : Nat)
    (ha : a=0 ∨ a=2) (hb : b=0 ∨ b=2) (hc : c=0 ∨ c=2) :
    1+a+b+c ≠ 4 := by omega

theorem ternary_missing_point_saturates (x : Nat) (hx : x <= 2)
    (others : Nat) (ho : others <= 22) (hs : 4+x+others=28) : x=2 := by omega

-- Cross-ratio expansion.  In a cubic extension, if r is outside the base
-- field, the coefficients of a polynomial of degree at most two vanish.
-- The following algebraic step checks what that coefficient comparison says.
variable {F : Type} [Field F]
theorem cross_ratio_coefficients (a b k : F)
    (ha : a ≠ 0) (ha1 : a ≠ 1) (hb1 : b ≠ 1)
    (h0 : a-k*a=0)
    (h1 : -(a+b)+k*(1+a*b)=0) : False := by
  have hk : k=1 := by grind
  have hz : (a-1)*(b-1)=0 := by grind
  rcases Field.of_mul_eq_zero hz with h|h <;> grind

#print axioms no_distinct_images_in_hyperplane
#print axioms image_fills_hyperplane
#print axioms regulus_multiplicity
#print axioms switch_too_many_common
#print axioms cubic_line_union_too_small
#print axioms cubic_noncollinear_count
#print axioms ternary_permutation_affine
#print axioms ternary_plane_parity
#print axioms ternary_missing_point_saturates
#print axioms cross_ratio_coefficients
end AUNoncyclic77
