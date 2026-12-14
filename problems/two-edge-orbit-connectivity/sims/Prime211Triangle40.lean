import Std
import Init.Data.Nat.Dvd

/-!
# Triangle-count strengthening of the complement inequality

Agent 40 author-team formal support. The graph-derived data are exposed:
positive nonadjacent common-neighbor count mu, local triangle count T,
the walk identity r*mu+2*T=s*(s-1), and divisibility 3 | a*T from vertex
transitivity and counting each triangle at its three vertices.

No graph classification, group-order theorem, spectral assumption, or
impossibility predicate is encoded. The residue hypotheses force mu to be
a positive multiple of six, hence 6r<=s(s-1).
-/

namespace Prime211Triangle40

theorem triangle_six_bound (a r s mu T : Nat)
    (hpositive : 0 < mu) (htriangles : 3 ∣ a * T)
    (hr : r % 6 = 5) (hs : s % 6 = 4) (ha : a % 3 = 1)
    (hcount : r * mu + 2 * T = s * (s - 1)) :
    6 * r ≤ s * (s - 1) := by
  have hT : T % 3 = 0 := by
    have hmod := Nat.mod_eq_zero_of_dvd htriangles
    rw [Nat.mul_mod a T 3, ha] at hmod
    simpa using hmod
  have hr3 : r % 3 = 2 := by omega
  have hs3 : s % 3 = 1 := by omega
  have hs13 : (s - 1) % 3 = 0 := by omega
  have hmu3 : mu % 3 = 0 := by
    have hmod := congrArg (fun x : Nat => x % 3) hcount
    rw [Nat.add_mod (r * mu) (2 * T) 3,
      Nat.mul_mod r mu 3, Nat.mul_mod 2 T 3,
      Nat.mul_mod s (s - 1) 3, hr3, hT, hs3, hs13] at hmod
    omega
  have hr2 : r % 2 = 1 := by omega
  have hs2 : s % 2 = 0 := by omega
  have hmu2 : mu % 2 = 0 := by
    have hmod := congrArg (fun x : Nat => x % 2) hcount
    rw [Nat.add_mod (r * mu) (2 * T) 2,
      Nat.mul_mod r mu 2, Nat.mul_mod 2 T 2,
      Nat.mul_mod s (s - 1) 2, hr2, hs2] at hmod
    omega
  have hsix : 6 ≤ mu := by omega
  have hmul := Nat.mul_le_mul_left r hsix
  omega

theorem exceptional_counts_impossible (mu T : Nat)
    (hpositive : 0 < mu) (hcount : 59 * mu + 2 * T = 240)
    (htriangles : 3 ∣ 76 * T) : False := by
  have h := triangle_six_bound 76 59 16 mu T hpositive htriangles
    (by decide) (by decide) (by decide) hcount
  omega

/-- Finish the arithmetic lower bound from the independently certified
    exception and the actual complement counts in that exception alone. -/
theorem finish211 (c a : Nat)
    (hexclusion : 156 ≤ c ∨ (c = 152 ∧ a = 76))
    (hcounts : c = 152 → a = 76 →
      ∃ mu T : Nat, 0 < mu ∧
        (211 - c) * mu + 2 * T =
          (a - 1 - (211 - c)) * ((a - 1 - (211 - c)) - 1) ∧
        3 ∣ a * T) :
    156 ≤ c := by
  rcases hexclusion with hlarge | ⟨hc, ha⟩
  · exact hlarge
  · rcases hcounts hc ha with ⟨mu, T, hpositive, hcount, htriangles⟩
    subst c
    subst a
    exact False.elim (exceptional_counts_impossible mu T
      hpositive hcount htriangles)

end Prime211Triangle40
