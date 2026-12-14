import Std

/-! Independent local and arithmetic certificates for mixed difference covers.
The projective incidence and finite Fourier/Parseval bridges are analytic.
No native_decide, sorry, or external axioms. -/
namespace MixedCover21

def sub3 (x y : Fin 3) : Fin 3 :=
  ⟨(x.val + 3 - y.val) % 3, Nat.mod_lt _ (by decide)⟩

theorem coordinateAlignment : ∀ a₁ a₂ b₁ b₂ : Fin 3,
    sub3 b₁ a₁ = sub3 b₂ a₂ ↔ sub3 a₂ a₁ = sub3 b₂ b₁ := by decide

theorem coordinateAntisymmetry : ∀ a b : Fin 3,
    sub3 a b = sub3 b a ↔ a = b := by decide

def diff3 {d : Nat} (x y : Fin d → Fin 3) : Fin d → Fin 3 :=
  fun i => sub3 (x i) (y i)

theorem directAlignment {d : Nat} (a₁ a₂ b₁ b₂ : Fin d → Fin 3) :
    diff3 b₁ a₁ = diff3 b₂ a₂ ↔ diff3 a₂ a₁ = diff3 b₂ b₁ := by
  constructor <;> intro h <;> funext i
  · exact (coordinateAlignment (a₁ i) (a₂ i) (b₁ i) (b₂ i)).mp (congrFun h i)
  · exact (coordinateAlignment (a₁ i) (a₂ i) (b₁ i) (b₂ i)).mpr (congrFun h i)

theorem uniqueAlignment {d : Nat} (a₁ a₂ b₁ b₂ : Fin d → Fin 3) (hb : b₁ ≠ b₂) :
    (diff3 a₂ a₁ = diff3 b₂ b₁ ∨ diff3 a₂ a₁ = diff3 b₁ b₂) ↔
    ((diff3 b₁ a₁ = diff3 b₂ a₂ ∨ diff3 b₂ a₁ = diff3 b₁ a₂) ∧
     ¬ (diff3 b₁ a₁ = diff3 b₂ a₂ ∧ diff3 b₂ a₁ = diff3 b₁ a₂)) := by
  have h₁ := directAlignment a₁ a₂ b₁ b₂
  have h₂ := directAlignment a₁ a₂ b₂ b₁
  have hnot : ¬ (diff3 b₁ a₁ = diff3 b₂ a₂ ∧ diff3 b₂ a₁ = diff3 b₁ a₂) := by
    rintro ⟨h, k⟩
    apply hb
    have he := (h₂.mp k).symm.trans (h₁.mp h)
    funext i
    exact (coordinateAntisymmetry (b₁ i) (b₂ i)).mp (congrFun he i)
  constructor
  · intro h
    refine ⟨?_, hnot⟩
    rcases h with h | h
    · exact Or.inl (h₁.mpr h)
    · exact Or.inr (h₂.mpr h)
  · rintro ⟨h, _⟩
    rcases h with h | h
    · exact Or.inl (h₁.mp h)
    · exact Or.inr (h₂.mp h)

def choose2 (n : Nat) : Nat := n * (n - 1) / 2

def pairs3 (x y z : Nat) : Nat := choose2 x + choose2 y + choose2 z

theorem profile4 : ∀ x y z : Fin 5,
    x.val + y.val + z.val = 4 → 1 ≤ pairs3 x.val y.val z.val := by decide

theorem profile5 : ∀ x y z : Fin 6,
    x.val + y.val + z.val = 5 → 2 ≤ pairs3 x.val y.val z.val := by decide

theorem profile6 : ∀ x y z : Fin 7,
    x.val + y.val + z.val = 6 → 3 ≤ pairs3 x.val y.val z.val := by decide

theorem profile6Unbalanced : ∀ x y z : Fin 7,
    x.val + y.val + z.val = 6 → ¬ (x.val = 2 ∧ y.val = 2 ∧ z.val = 2) →
    4 ≤ pairs3 x.val y.val z.val := by decide

theorem profile7 : ∀ x y z : Fin 8,
    x.val + y.val + z.val = 7 → 5 ≤ pairs3 x.val y.val z.val := by decide

theorem collision47 (C : Nat) (hplane : 139 ≤ 126 + 3*C) (hcap : C ≤ 1) : False := by omega

theorem collision56First (C : Nat) (hplane : 162 ≤ 150 + 3*C) : 4 ≤ C := by omega

theorem collision56Final (C : Nat) (hplane : 176 ≤ 150 + 3*C) (hcap : C ≤ 6) : False := by omega

theorem unitExcess3 (x y z : Nat) (hx : 0 < x) (hy : 0 < y) (hz : 0 < z)
    (hs : x+y+z ≤ 3) : x=1 ∧ y=1 ∧ z=1 := by omega

/-! The binary near-cover lemma is applied to absolute character sums. -/
theorem smallBinaryProduct (x y : Nat) (hx : x % 2 = 1) (hy : y % 2 = 0)
    (hp : x*y ≤ 5) : x*y = y := by
  by_cases hy0 : y = 0
  · simp [hy0]
  have hy2 : 2 ≤ y := by omega
  have hx2 : x ≤ 2 := by
    by_cases h : x ≤ 2
    · exact h
    · have hx3 : 3 ≤ x := by omega
      have hmul := Nat.mul_le_mul hx3 hy2
      omega
  have hx1 : x=1 := by omega
  simp [hx1]

theorem binary1013 (S : Nat) (he : 128*S + 100 = 128*10 + 4) : False := by omega

theorem binary1112 (S : Nat) (he : 128*S + 144 = 128*12 + 16)
    (hpar : S%2=0) : False := by omega

theorem binarySizeCases (a b : Nat) (hab : a ≤ b) (hs : a+b=23) (hp : 128 ≤ a*b) :
    (a=10 ∧ b=13) ∨ (a=11 ∧ b=12) := by
  have hsmall : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 ∨ a=6 ∨ a=7 ∨ a=8 ∨ a=9 ∨ a=10 ∨ a=11 := by omega
  rcases hsmall with h|h|h|h|h|h|h|h|h|h|h|h <;> subst a <;> omega

/-! Hyperplane incidence arithmetic for the 15-dimensional ternary case. -/
def minPairs3 (n : Nat) : Nat := 3 * choose2 (n/3) + (n%3)*(n/3)

def boundLHS (a b : Nat) : Nat :=
  2391484 * (minPairs3 b * choose2 a + minPairs3 a * choose2 b)

def boundRHS (a b : Nat) : Nat :=
  7174453 * minPairs3 a * minPairs3 b + 797161 * choose2 a * choose2 b +
  1594323 * choose2 (a*b-14348907+1)

theorem rank15NumericalCut : ∀ i : Fin 7,
    let a := 3782+i.val
    let b := 7576-a
    14348907 ≤ a*b ∧ boundRHS a b < boundLHS a b := by decide

theorem rank15Below : 3781*3795 < 14348907 ∧ 3787*3788 < 14348907 ∧
    14348907 ≤ 3788*3788 := by decide

#print axioms coordinateAlignment
#print axioms coordinateAntisymmetry
#print axioms directAlignment
#print axioms uniqueAlignment
#print axioms profile4
#print axioms profile5
#print axioms profile6
#print axioms profile6Unbalanced
#print axioms profile7
#print axioms collision47
#print axioms collision56First
#print axioms collision56Final
#print axioms unitExcess3
#print axioms smallBinaryProduct
#print axioms binary1013
#print axioms binary1112
#print axioms binarySizeCases
#print axioms rank15NumericalCut
#print axioms rank15Below
end MixedCover21
