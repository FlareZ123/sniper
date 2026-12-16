import Std

namespace RootedParityCritic

-- The root has odd order w, and each extension block has r vertices.
-- The target parity changes by r when the two blocks are added.
theorem target_shift (w r : Nat) (hw : w % 2 = 1) :
    ((w + 2 * r - 1) / 2 + (w - 1) / 2) % 2 = r % 2 := by omega

-- Three pairwise complementary binary profiles force zero translation.
-- The coordinatewise conclusion extends to arbitrary finite profiles.
theorem three_profile_zero (a b c g : Nat)
    (ha : (a + b) % 2 = g % 2)
    (hb : (b + c) % 2 = g % 2)
    (hc : (c + a) % 2 = g % 2) : g % 2 = 0 := by omega

theorem profile_triangle {n : Nat} (a b c g : Fin n -> Nat)
    (ha : ∀ i, (a i + b i) % 2 = g i % 2)
    (hb : ∀ i, (b i + c i) % 2 = g i % 2)
    (hc : ∀ i, (c i + a i) % 2 = g i % 2) :
    ∀ i, g i % 2 = 0 := by
  intro i
  exact three_profile_zero (a i) (b i) (c i) (g i) (ha i) (hb i) (hc i)

-- If the profile translation is odd in one linear functional, all valid
-- edges join opposite sides of its two-color partition.
theorem complementary_side (a b : Nat) (h : (a + b) % 2 = 1) :
    a % 2 ≠ b % 2 := by omega

-- Exact total number of parity equations in a block-graph family, with
-- the connected-component rank contribution and cycle surplus.
theorem exponent_identity (w r e v c beta : Nat)
    (hr : 1 ≤ r) (hc : c ≤ v) (hb : e + c = v + beta) :
    (w + 2 * r - 1) * e = (2 * r - 1) * e + w * (v - c) + w * beta := by
  have hsplit : w + 2 * r - 1 = w + (2 * r - 1) := by omega
  have he : e = (v - c) + beta := by omega
  rw [hsplit, Nat.add_mul]
  have hprod : w * e = w * (v - c) + w * beta := calc
    w * e = w * ((v - c) + beta) := congrArg (fun x : Nat => w * x) he
    _ = _ := Nat.mul_add ..
  omega

#print axioms target_shift
#print axioms three_profile_zero
#print axioms profile_triangle
#print axioms complementary_side
#print axioms exponent_identity

end RootedParityCritic
