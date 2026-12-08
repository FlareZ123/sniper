import Std

/-! Logical core of identifiability of finite positive Dirichlet hierarchies.
The analytic hypotheses (depth separation, last-layer concentration recovery,
and injectivity with fixed concentration) are stated explicitly, not assumed as
new axioms. The accompanying proof establishes them for the actual laws. -/
namespace DirichletHierarchy

universe u v w
variable {Base : Type u} {Concentration : Type v} {Law : Type w}

def hierarchy (root : Base → Law) (K : Concentration → Law → Law)
    (a : Base) : List Concentration → Law
  | [] => root a
  | b :: bs => K b (hierarchy root K a bs)

theorem hierarchy_injective
    (root : Base → Law) (K : Concentration → Law → Law)
    (depth : Law → Nat)
    (depth_ok : ∀ a bs, depth (hierarchy root K a bs) = bs.length)
    (root_inj : ∀ a a', root a = root a' → a = a')
    (one : ∀ a a' b b', K b (root a) = K b' (root a') → b = b')
    (peel : ∀ a a' b b' c c' cs cs',
      K b (hierarchy root K a (c :: cs)) =
      K b' (hierarchy root K a' (c' :: cs')) → b = b')
    (fixed_inj : ∀ b x y, K b x = K b y → x = y) :
    ∀ a a' bs bs', hierarchy root K a bs = hierarchy root K a' bs' →
      a = a' ∧ bs = bs' := by
  intro a a' bs
  induction bs with
  | nil =>
    intro bs' h
    have hl := congrArg depth h
    rw [depth_ok, depth_ok] at hl
    cases bs' with
    | nil => exact ⟨root_inj a a' h, rfl⟩
    | cons b' cs' => simp at hl
  | cons b cs ih =>
    intro bs' h
    have hl := congrArg depth h
    rw [depth_ok, depth_ok] at hl
    cases bs' with
    | nil => simp at hl
    | cons b' cs' =>
      simp only [List.length_cons, Nat.succ.injEq] at hl
      have hb : b = b' := by
        cases cs with
        | nil =>
          cases cs' with
          | nil => exact one a a' b b' h
          | cons c' ds' => simp at hl
        | cons c ds =>
          cases cs' with
          | nil => simp at hl
          | cons c' ds' => exact peel a a' b b' c c' ds ds' h
      subst b'
      have hh : hierarchy root K a cs = hierarchy root K a' cs' :=
        fixed_inj b _ _ h
      obtain ⟨ha, hc⟩ := ih cs' hh
      exact ⟨ha, congrArg (List.cons b) hc⟩

-- If a spectral component is translated by a nonnegative integer, its
-- intersection with the first unit interval can only come from shift zero.
theorem first_band (k z numerator denominator : Nat)
    (hz : z < denominator) (h : z = k * denominator + numerator) : k = 0 := by
  by_cases hn : k = 0
  · exact hn
  · have hk : 1 ≤ k := by omega
    have hm : denominator ≤ k * denominator := by
      simpa using Nat.mul_le_mul_right denominator hk
    omega

-- Elementary algebra behind the alternative beta density for a=(2,1).
theorem derivative_numerator (E L D : Int) :
    E * D - 2 * L * (1 + E) = E * (D - 2 * L) - 2 * L := by
  grind


#print axioms hierarchy_injective
#print axioms first_band
#print axioms derivative_numerator
end DirichletHierarchy
