import Std

/-! Order-theoretic core of Xiu--Shi Problem 7.1. Continuous real
    sections are divisible by IVT. This is a universally quantified
    algebraic core, not the full analytic theorem. -/
namespace Hutton66

theorem saturationDownward {A : Type} [LE A] [LT A]
    (T : A → A → A)
    (assoc : ∀ x y z, T (T x y) z = T x (T y z))
    (divisible : ∀ u v, u ≤ v → ∃ w, T v w = u)
    {c u v : A} (huv : u ≤ v) (hv : T c v = v) : T c u = u := by
  obtain ⟨w, hw⟩ := divisible u v huv
  calc
    T c u = T c (T v w) := congrArg (T c) hw.symm
    _ = T (T c v) w := (assoc c v w).symm
    _ = T v w := congrArg (fun z => T z w) hv
    _ = u := hw

theorem nonsaturationUpward {A : Type} [LE A] [LT A]
    (T : A → A → A)
    (assoc : ∀ x y z, T (T x y) z = T x (T y z))
    (divisible : ∀ u v, u ≤ v → ∃ w, T v w = u)
    {c u v : A} (huv : u ≤ v) (hu : T c u ≠ u) : T c v ≠ v := by
  intro hv
  exact hu (saturationDownward T assoc divisible huv hv)

theorem nonsaturationWitness {A : Type} [LE A] [LT A]
    (T : A → A → A)
    (assoc : ∀ x y z, T (T x y) z = T x (T y z))
    (divisible : ∀ u v, u ≤ v → ∃ w, T v w = u)
    (comm : ∀ x y, T x y = T y x)
    {m u v : A} (hmu : m ≤ u) (hmne : m ≠ u) (huv : u ≤ v) :
    ∃ c, T c u = m ∧ T c v ≠ v := by
  obtain ⟨c, hc⟩ := divisible m u hmu
  have hcu : T c u = m := (comm c u).trans hc
  exact ⟨c, hcu, nonsaturationUpward T assoc divisible huv (hcu ▸ hmne)⟩

theorem zeroGapPreserved {A : Type} [LE A] [LT A]
    (T : A → A → A)
    (mono : ∀ a b c d, a ≤ b → c ≤ d → T a c ≤ T b d)
    {ex sx ey sy l u : A} (hz : u ≤ l)
    (hxy : ex ≤ sy) (hyx : ey ≤ sx) :
    T ex u ≤ T sy l ∧ T ey u ≤ T sx l :=
  ⟨mono ex sy u l hxy hz, mono ey sx u l hyx hz⟩

#print axioms saturationDownward
#print axioms nonsaturationUpward
#print axioms nonsaturationWitness
#print axioms zeroGapPreserved
end Hutton66
