import Std
namespace Agent42P3

def V (n : Nat) := Fin n → Bool
def zz (n : Nat) : V n := fun _ => false
def C (n : Nat) := Bool × V n

def e (n : Nat) : C n := (true, zz n)
def z (n : Nat) : C n := (false, zz n)
def smul {n : Nat} (a : Bool) (x : V n) : V n := fun i => a && x i

def mul {n : Nat} (B : V n → V n → Bool) (x y : C n) : C n :=
  (Bool.xor (x.1 && y.1) (B x.2 y.2), smul x.1 y.2)

theorem smul_true {n : Nat} (x : V n) : smul true x = x := rfl
theorem smul_false {n : Nat} (x : V n) : smul false x = zz n := rfl

theorem left_unit {n : Nat} (B : V n → V n → Bool)
    (hB : ∀ v, B (zz n) v = false) (x : C n) : mul B (e n) x = x := by
  rcases x with ⟨a,u⟩
  simp [mul, e, hB, smul_true] <;> rfl

theorem nonzero_ideal_whole {n : Nat} (B : V n → V n → Bool)
    (hL : ∀ v, B (zz n) v = false)
    (hR : ∀ v, B v (zz n) = false)
    (hND : ∀ u, u ≠ zz n → ∃ v, B u v = true)
    (I : C n → Prop)
    (hr : ∀ x y, I x → I (mul B x y))
    (x : C n) (hx : x ≠ z n) (hI : I x) : ∀ y, I y := by
  have he : I (e n) := by
    rcases x with ⟨a,u⟩
    cases a with
    | false =>
      have hu : u ≠ zz n := by
        intro h
        apply hx
        rw [h]
        rfl
      obtain ⟨v,hv⟩ := hND u hu
      have hp := hr (false,u) (false,v) hI
      simpa [mul, e, smul_false, hv] using hp
    | true =>
      have hp := hr (true,u) (e n) hI
      simpa [mul, e, hR, smul_true] using hp
  intro y
  rw [← left_unit B hL y]
  exact hr (e n) y he

end Agent42P3
#print axioms Agent42P3.left_unit
#print axioms Agent42P3.nonzero_ideal_whole
