import Std

namespace BinaryPure39

/-- A missing translation edge can be restored by a commuting translation
    which strictly decreases a rank whenever the edge is missing. -/
theorem commuting_repair {A X : Type} (F : A → X) (S T : A → A)
    (rank : A → Nat) (good : A → Prop)
    (hgood : ∀ x, good x → F x = F (S x))
    (hT : ∀ x, ¬ good x → F x = F (T x) ∧ F (S x) = F (T (S x)))
    (hcomm : ∀ x, S (T x) = T (S x))
    (hdec : ∀ x, ¬ good x → rank (T x) < rank x) :
    ∀ x, F x = F (S x) := by
  have aux : ∀ n x, rank x = n → F x = F (S x) := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro x hx
      by_cases hg : good x
      · exact hgood x hg
      · have hn : rank (T x) < n := by rw [← hx]; exact hdec x hg
        have hr := ih (rank (T x)) hn (T x) rfl
        rw [hcomm] at hr
        exact (hT x hg).1.trans (hr.trans (hT x hg).2.symm)
  intro x
  exact aux (rank x) x rfl

/-- Width of a pure-cross core above the maximum cross weight. -/
theorem core_width (a c m B : Int) (ha : 0 ≤ a) (hc : 0 ≤ c)
    (hma : a ≤ m) (hmc : c ≤ m) (hB : B ≤ m+1) :
    a*c-1+B ≤ m*(a+1) ∧ a*c-1+B ≤ m*(c+1) := by
  have h1 : 0 ≤ a*(m-c) := Int.mul_nonneg ha (by omega)
  have h2 : 0 ≤ c*(m-a) := Int.mul_nonneg hc (by omega)
  constructor <;> grind

/-- Both copy-overlap windows can miss a residue only in the special
    equal-cross, maximum-extra case. -/
theorem double_missing (a c m B u v : Int)
    (ha : 0 < a) (hc : 0 < c) (hma : a ≤ m) (hmc : c ≤ m)
    (hB : B ≤ m+1) (hu : u ≤ B) (hv : v ≤ B)
    (hL : m*(a+1)=a*c-1+u) (hR : m*(c+1)=a*c-1+v) :
    a=m ∧ c=m ∧ B=m+1 ∧ u=B ∧ v=B := by
  have h1 : 0 ≤ a*(m-c) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ c*(m-a) := Int.mul_nonneg (by omega) (by omega)
  have e1 : a*(m-c)=u-m-1 := by
    calc
      a*(m-c) = m*(a+1)-a*c-m := by grind
      _ = u-m-1 := by rw [hL]; omega
  have e2 : c*(m-a)=v-m-1 := by
    calc
      c*(m-a) = m*(c+1)-a*c-m := by grind
      _ = v-m-1 := by rw [hR]; omega
  have h3 : a*(m-c)=0 := by omega
  have h4 : c*(m-a)=0 := by omega
  have h5 : m=c := by
    by_cases hn : m=c
    · exact hn
    · have hp : 0 < a*(m-c) := Int.mul_pos ha (by omega)
      omega
  have h6 : m=a := by
    by_cases hn : m=a
    · exact hn
    · have hp : 0 < c*(m-a) := Int.mul_pos hc (by omega)
      omega
  omega

/-- Exact nonnegative surplus for the unequal-cross direct-bundle bound. -/
theorem unequal_surplus1 (B a : Int) (hB : 3 ≤ B) (ha : 2 ≤ a) (hab : a < B) :
    0 ≤ (B-1)*(1+a+B) - ((B+a*(B-a)-1)+B-1+a*(B-1)) := by
  have h1 : 0 ≤ (B-a)*(B-2) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ (a-1)*(a-1) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem unequal_surplus2 (B a : Int) (hB : 3 ≤ B) (ha : 2 ≤ a) (hab : a < B) :
    0 ≤ (B-1)*(1+a+B) - (2*(B+a*(B-a)-1)+B) := by
  have h1 : 0 ≤ (B-a)*(B-3) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ a*(a-2) := Int.mul_nonneg (by omega) (by omega)
  grind

/-- Complementary source transfers for an extra at pure maximum cross. -/
theorem complementary_steps (b u v : Int) :
    (b*v-u)+(u+b*(b-v)-1)=b*b-1 := by grind

/-- The default transfer interval covers a small direct base period when
    a maximum target extra is available. -/
theorem max_target_room (b u v W : Int)
    (hb : 3 ≤ b) (hu : 2 ≤ u) (hub : u ≤ b)
    (hv : 2 ≤ v) (hvb : v < b) (hW : u ≤ W) :
    b ≤ b*b-1+W-u-b*v+1 := by
  have h1 : 0 ≤ b*(b-v-1) := Int.mul_nonneg (by omega) (by omega)
  grind

/-- A dominant source whose target is smaller than the dominant target
    still has a full period window. -/
theorem dominant_offdiag (b U u v W : Int)
    (hb : 0 ≤ b) (hv : v < U) (hW : U+u ≤ W) :
    (b*b-1-b*U+u) ≤ (b*b-1-b*v+U)+W-2*U+1 := by
  have h1 : 0 ≤ b*(U-v) := Int.mul_nonneg hb (by omega)
  grind

/-- When the unique dominant extra is diagonal, the omitted interval is
    shorter than both half the base period and b-1. -/
theorem dominant_gap (b U W0 : Int)
    (hb : 3 ≤ b) (hU : 2 ≤ U) (hUb : U < b) (hW : 2 ≤ W0)
    (hgap : W0 ≤ U-2) :
    0 < U-W0-1 ∧ U-W0-1 < b-1 ∧
    2*(U-W0-1) < (b-1)*(b+1-U) := by
  have h : 0 ≤ (b-1)*(b-1-U) := Int.mul_nonneg (by omega) (by omega)
  grind

/-- Arithmetic of the transposed pair at the maximum-cross boundary. -/
theorem transposed_windows (b u : Int) :
    let N := b*b-1+b+u
    let d := u-1
    let g := b*d
    let f := b*(b+1-u)-1
    N-b*u=f+u ∧ N-u=f+b*u ∧ f+g=b*b-1 := by
  dsimp
  grind

/-- For a genuinely missing d-edge, the g-edges at both endpoints are
    in the complete part of the f-residue window. -/
theorem transposed_endpoints (b d j : Int)
    (hb : 3 ≤ b) (hd : 1 ≤ d) (hdb : d ≤ b-2)
    (hj : d+2 ≤ j) (hjB : j ≤ b-d-1) :
    b ≤ b*j ∧ b*j+d < b*(b-d)-1 ∧ b*d < b*(b-d)-1 := by
  have h1 : 0 ≤ b*(j-1) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 ≤ b*(b-d-1-j) := Int.mul_nonneg (by omega) (by omega)
  have h3 : 0 ≤ b*(b-2*d-1) := Int.mul_nonneg (by omega) (by omega)
  grind

/-- After a wrap by f, the shifted representative is 1 modulo b. -/
theorem transposed_wrap (b d j : Int) :
    b*j+b*d-(b*(b-d)-1)=b*(j+2*d-b)+1 := by grind

#print axioms commuting_repair
#print axioms core_width
#print axioms double_missing
#print axioms unequal_surplus1
#print axioms unequal_surplus2
#print axioms complementary_steps
#print axioms max_target_room
#print axioms dominant_offdiag
#print axioms dominant_gap
#print axioms transposed_windows
#print axioms transposed_endpoints
#print axioms transposed_wrap
end BinaryPure39
