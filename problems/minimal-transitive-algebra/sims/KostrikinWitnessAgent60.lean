import Std

/- The four-element Kostrikin algebra over F_2. Fin 4 encodes 0, 1, a,
   1+a in the ordinary additive vector space F_2^2. The algebra product
   is a*(xy)^2 in the field F_4, with a^2=a+1. -/
namespace KostrikinWitnessAgent60

abbrev F := Fin 2
abbrev V := Fin 4

def zero : V := 0

def add (x y : V) : V :=
  Fin.ofNat 4 (Nat.xor x.val y.val)

def smul (c : F) (x : V) : V := if c = 0 then 0 else x

def mul (x y : V) : V :=
  match x.val, y.val with
  | 0, _ | _, 0 => 0
  | 1, 1 => 2
  | 1, 2 | 2, 1 => 1
  | 1, 3 | 3, 1 => 3
  | 2, 2 => 3
  | 2, 3 | 3, 2 => 2
  | _, _ => 1

-- All vector-space axioms for the concrete scalar field F_2.
theorem vector_axioms :
    (∀ x y z : V, add (add x y) z = add x (add y z)) ∧
    (∀ x y : V, add x y = add y x) ∧
    (∀ x : V, add x zero = x ∧ add x x = zero) ∧
    (∀ x : V, smul 0 x = zero ∧ smul 1 x = x) ∧
    (∀ c d : F, ∀ x : V, smul (c+d) x = add (smul c x) (smul d x)) ∧
    (∀ c d : F, ∀ x : V, smul (c*d) x = smul c (smul d x)) ∧
    (∀ c : F, ∀ x y : V, smul c (add x y) = add (smul c x) (smul c y)) := by
  decide

theorem bilinear :
    (∀ x y z : V, mul (add x y) z = add (mul x z) (mul y z)) ∧
    (∀ x y z : V, mul x (add y z) = add (mul x y) (mul x z)) ∧
    (∀ c : F, ∀ x y : V, mul (smul c x) y = smul c (mul x y)) ∧
    (∀ c : F, ∀ x y : V, mul x (smul c y) = smul c (mul x y)) := by
  decide

theorem commutative : ∀ x y : V, mul x y = mul y x := by decide

theorem order_four_nonzero_mul : (0 : V) ≠ 1 ∧ (0 : V) ≠ 2 ∧
    (0 : V) ≠ 3 ∧ (1 : V) ≠ 2 ∧ (1 : V) ≠ 3 ∧ (2 : V) ≠ 3 ∧
    mul 1 1 ≠ zero := by decide

-- The three nonzero vectors are a single cycle under algebra squaring.
theorem square_orbit : ∀ x y : V, x ≠ zero →
    y = zero ∨ y = x ∨ y = mul x x ∨ y = mul (mul x x) (mul x x) := by
  decide

-- Stronger than required: closure under zero and squaring alone suffices.
theorem minimal (S : V → Prop) (h0 : S zero)
    (hm : ∀ x y : V, S x → S y → S (mul x y))
    (hne : ∃ x : V, x ≠ zero ∧ S x) : ∀ y : V, S y := by
  obtain ⟨x, hx, hs⟩ := hne
  have hsq := hm x x hs hs
  have hsq2 := hm (mul x x) (mul x x) hsq hsq
  intro y
  rcases square_orbit x y hx with h | h | h | h
  · simpa [h] using h0
  · simpa [h] using hs
  · simpa [h] using hsq
  · simpa [h] using hsq2

def rot (x : V) : V := mul x x

def act (k : Fin 3) (x : V) : V :=
  if k.val = 0 then x else if k.val = 1 then rot x else rot (rot x)

def invact (k : Fin 3) (x : V) : V :=
  if k.val = 0 then x else if k.val = 1 then rot (rot x) else rot x

def IsAut (f inv : V → V) : Prop :=
  (∀ x : V, inv (f x) = x ∧ f (inv x) = x) ∧
  (∀ x y : V, f (add x y) = add (f x) (f y)) ∧
  (∀ c : F, ∀ x : V, f (smul c x) = smul c (f x)) ∧
  (∀ x y : V, f (mul x y) = mul (f x) (f y))

theorem act_aut : ∀ k : Fin 3, IsAut (act k) (invact k) := by
  unfold IsAut
  decide

theorem act_transitive : ∀ x y : V, x ≠ zero → y ≠ zero →
    ∃ k : Fin 3, act k x = y := by decide

theorem automorphism_transitive (x y : V) (hx : x ≠ zero) (hy : y ≠ zero) :
    ∃ f inv : V → V, IsAut f inv ∧ f x = y := by
  obtain ⟨k, hk⟩ := act_transitive x y hx hy
  exact ⟨act k, invact k, act_aut k, hk⟩

-- All source-specific obligations are proved above, not postulated.
#print axioms vector_axioms
#print axioms bilinear
#print axioms order_four_nonzero_mul
#print axioms minimal
#print axioms automorphism_transitive

end KostrikinWitnessAgent60
