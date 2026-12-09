import Std

/- Arithmetic cores for the exponent-constrained cyclic subgroup profile theorem.
   Group extensions, representations and the integral partition-log identities
   are proved analytically in the accompanying manuscript, not asserted here. -/
namespace ExponentSpectrum53

-- A geometric line count reduces to its dimension when q = 1 mod M.
def lineCount (q : Nat) : Nat → Nat
  | 0 => 0
  | d+1 => 1 + q * lineCount q d

theorem lineCount_mod (q m d : Nat) (hm : 1 < m) (hq : q % m = 1) :
    lineCount q d % m = d % m := by
  induction d with
  | zero => rfl
  | succ d ih =>
    rw [lineCount, Nat.add_mod, Nat.mul_mod, hq, ih]
    simp only [Nat.one_mul, Nat.mod_mod]
    rw [Nat.mod_eq_of_lt hm, Nat.add_mod_mod]
    congr 1
    omega

-- Every q-power lift count is a unit with residue one.
theorem primePower_mod (q m d : Nat) (hm : 1 < m) (hq : q % m = 1) :
    q^d % m = 1 := by
  induction d with
  | zero => simp [Nat.mod_eq_of_lt hm]
  | succ d ih => rw [Nat.pow_succ, Nat.mul_mod, ih, hq]; simp [Nat.mod_eq_of_lt hm]

-- If the multiplicative orders of all individual nontrivial constituents
-- are divisible by g, so is the total dimension lost in taking fixed points.
theorem sum_mod_zero (g : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, x % g = 0) : xs.sum % g = 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons]
    rw [Nat.add_mod, h x (by simp), ih (by intro y hy; exact h y (by simp [hy]))]
    simp

theorem fixed_dimension_congruent (g fixed lost : Nat) (h : lost % g = 0) :
    (fixed + lost) % g = fixed % g := by
  rw [Nat.add_mod, h]
  simp

-- The central subtraction identity in the induced three-layer group:
-- after clearing P, (g P + g(f-1)x) = g(P+fx)-gx.
theorem induced_numerator (g f P x : Int) :
    g * P + g * (f - 1) * x = g * (P + f*x) - g*x := by
  grind

-- Signed contributions from the complement's subsets. The coefficient
-- of x_R in the inverse product of (1+x_r) is (-1)^|R|.
def inverseCoeff (n : Nat) : Int := (-1 : Int)^n

theorem induced_top (g : Int) (n : Nat) :
    -g * inverseCoeff n = (-1 : Int)^(n+1)*g := by
  simp [inverseCoeff, Int.pow_succ]
  grind

-- The obstruction cover adds a kernel of dimension D and removes one
-- orbit of forbidden q-lines. Both are one modulo M.
theorem cover_q_only (m a b c : Nat) (hm : 1 < m)
    (ha : a % m = 1) (hb : b % m = 1) (hle : b ≤ a+c) :
    (a+c-b) % m = c % m := by
  have he : a+c = (a+c-b)+b := by omega
  have h1 := congrArg (fun z : Nat => z % m) he
  rw [Nat.add_mod a c m, Nat.add_mod (a+c-b) b m, ha, hb] at h1
  have hc : c % m < m := Nat.mod_lt _ (by omega)
  have hd : (a+c-b) % m < m := Nat.mod_lt _ (by omega)
  rw [Nat.add_mod_eq_sub, Nat.add_mod_eq_sub] at h1
  simp only [Nat.mod_eq_of_lt hm, Nat.mod_mod] at h1
  split at h1 <;> split at h1 <;> omega

-- Division of a positive product by a complement support is used only
-- where the divisor is a unit modulo M. No division in a nonunit ring.
theorem unit_factor_cancel (m a b : Nat) (_hm : 1 < m)
    (ha : a % m = 1) (hab : (a*b) % m = 1) : b % m = 1 := by
  rw [Nat.mul_mod, ha] at hab
  simpa using hab

-- A unit signed difference can generate every residue via ordinary
-- nonnegative repetition. In particular no inverse finite group is needed.
theorem signed_unit_generate (m a : Nat) (hm : 0 < m) :
    ∃ k : Nat, k < m ∧ k % m = a % m := ⟨a%m, Nat.mod_lt _ hm, Nat.mod_mod _ _⟩

-- The obstruction change for any nonempty complement support is a sign.
theorem cover_top_nonzero (n : Nat) : inverseCoeff n = 1 ∨ inverseCoeff n = -1 := by
  induction n with
  | zero => left; rfl
  | succ n ih =>
    rcases ih with h | h <;> simp only [inverseCoeff, Int.pow_succ] at * <;> omega

#print axioms lineCount_mod
#print axioms primePower_mod
#print axioms sum_mod_zero
#print axioms fixed_dimension_congruent
#print axioms induced_numerator
#print axioms induced_top
#print axioms cover_q_only
#print axioms unit_factor_cancel
#print axioms signed_unit_generate
#print axioms cover_top_nonzero
end ExponentSpectrum53
