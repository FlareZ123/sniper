import Std

/- Scoped propositional and arithmetic lemmas for the analytic length-seven proof.
   No axioms beyond those reported by Lean. -/
namespace ThirdBoundaryStrengthTwo

def bit (b : Bool) : Nat := if b then 1 else 0
def two (a b c : Bool) : Prop := 2 ≤ bit a + bit b + bit c

theorem forced_sides : ∀ (u v ap aq bp bq : Bool),
    two u ap aq → two v bp bq →
    ((ap && bp) = false) → ((aq && bq) = false) → u = true ∧ v = true := by
  unfold two bit
  decide

theorem forced_shared_coordinate : ∀ (u v g ap bp : Bool),
    two u g ap → two v g bp → ((ap && bp) = false) →
    g = true ∧ (u = true ∨ v = true) := by
  unfold two bit
  decide

theorem three_into_two : ∀ (u1 v1 u2 v2 u3 v3 : Bool),
    ((u1 || v1) = true) → ((u2 || v2) = true) → ((u3 || v3) = true) →
    ((u1 && u2) = false) → ((u1 && u3) = false) → ((u2 && u3) = false) →
    ((v1 && v2) = false) → ((v1 && v3) = false) → ((v2 && v3) = false) → False := by
  decide

theorem capacity (c : Nat) (hc : c ≤ 1) : 7 - 4 - c ≤ 2 * (2 - c) := by omega

theorem loss_pair (q a b : Nat) (ha : a ≤ q) (hb : b ≤ q) :
    q * (a + b) ≤ 2 * (q * q - (q - a) * (q - b)) := by
  have h1 : a * b ≤ a * q := Nat.mul_le_mul_left a hb
  have h2 : a * b ≤ q * b := Nat.mul_le_mul_right b ha
  have e1 : q - a + a = q := Nat.sub_add_cancel ha
  have e2 : q - b + b = q := Nat.sub_add_cancel hb
  have e3 : (q - a) * b + a * b = q * b := by rw [← Nat.add_mul, e1]
  have e4 : (q - a) * (q - b) + (q - a) * b = (q - a) * q := by rw [← Nat.mul_add, e2]
  have e5 : (q - a) * q + a * q = q * q := by rw [← Nat.add_mul, e1]
  have he : a * q = q * a := Nat.mul_comm _ _
  rw [Nat.mul_add]
  omega

theorem mixing (q top medium B L R : Nat)
    (hTop : 5 * top ≤ q * B) (hLoss : 3 * (q * B) ≤ L)
    (hRes : L + R ≤ 21 * (q*q)) (hMed : 15 * medium ≤ R) :
    15 * (top + medium) ≤ 21 * (q*q) := by omega

#print axioms forced_sides
#print axioms forced_shared_coordinate
#print axioms three_into_two
#print axioms capacity
#print axioms loss_pair
#print axioms mixing
end ThirdBoundaryStrengthTwo
