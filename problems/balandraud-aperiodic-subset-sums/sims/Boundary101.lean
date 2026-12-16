import Lean

/- BGGH Lemma 4.3, the scalar transition from the smaller side of a
   subset sumset to a deletion estimate. The group lemma is an input.
   All variables are integers. No reliance on native evaluation. -/
namespace Boundary101

def D (s b q : Int) : Int :=
  (2*b-1)*(2*b+2*s+5) + q*(2*s-q-2)
def N (s b : Int) : Int := 4*(s+1)*b*b

theorem square_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases h : x ≥ 0
  · exact Int.mul_nonneg h h
  · have hn : 0 ≤ -x := by omega
    have he : -x * -x = x*x := by grind only
    rw [← he]
    exact Int.mul_nonneg hn hn

theorem remainder (s b : Int) (hs : 15 ≤ s) (hb : 1 ≤ b) :
    ∃ r q : Int, 0 ≤ r ∧ -1 ≤ q ∧ q ≤ 2*s ∧ 2*b-1 = r*(2*s+2)+q := by
  have hp : 0 < 2*s+2 := by omega
  refine ⟨(2*b)/(2*s+2), (2*b)%(2*s+2)-1, ?_, ?_, ?_, ?_⟩
  · exact Int.ediv_nonneg (by omega) (by omega)
  · have := Int.emod_nonneg (2*b) (by omega : 2*s+2 ≠ 0)
    omega
  · have := Int.emod_lt_of_pos (2*b) hp
    omega
  · have h := Int.emod_add_mul_ediv (2*b) (2*s+2)
    rw [Int.mul_comm ((2*b)/(2*s+2))]
    omega

theorem denominator_pos (s b q : Int) (_hs : 15 ≤ s) (hb : 2 ≤ b)
    (lo : -1 ≤ q) (hi : q ≤ 2*s) : 0 < D s b q := by
  have h := Int.mul_nonneg (by omega : 0 ≤ q+2) (by omega : 0 ≤ 2*s-q)
  have g := Int.mul_nonneg (by omega : 0 ≤ 2*b-4) (by omega : 0 ≤ 2*b+2*s+5)
  have eq : D s b q =
      (2*b-4)*(2*b+2*s+5) + (q+2)*(2*s-q) + 6*b + 2*s + 15 := by
    unfold D
    grind only
  omega

theorem gap_identity (s b q : Int) :
    let x := s-15
    let y := 2*b-(s-2)*(s-3)
    N s b - (s-2)*D s b q =
      (((x+39)*x+518)*x+2491)*x+1963 +
      ((4*x+90)*x+494+3*y)*y + (s-2)*((q-s+1)*(q-s+1)) := by
  unfold N D
  grind only

theorem gap (s b q : Int) (hs : 15 ≤ s) (hb : (s-2)*(s-3) ≤ 2*b) :
    (s-2)*D s b q < N s b := by
  let x := s-15
  let y := 2*b-(s-2)*(s-3)
  have hx : 0 ≤ x := by unfold x; omega
  have hy : 0 ≤ y := by unfold y; omega
  have g₁ := Int.mul_nonneg (by omega : 0 ≤ x+39) hx
  have g₂ := Int.mul_nonneg (by omega : 0 ≤ (x+39)*x+518) hx
  have g₃ := Int.mul_nonneg (by omega : 0 ≤ ((x+39)*x+518)*x+2491) hx
  have g₄ := Int.mul_nonneg (by omega : 0 ≤ 4*x+90) hx
  have g₅ := Int.mul_nonneg (by omega : 0 ≤ (4*x+90)*x+494+3*y) hy
  have g₆ := Int.mul_nonneg (by omega : 0 ≤ s-2) (square_nonneg (q-s+1))
  have g := gap_identity s b q
  dsimp only at g
  unfold x at g₃
  unfold x y at g₅
  omega

theorem gain (s b q a : Int) (hs : 15 ≤ s) (hb : (s-2)*(s-3) ≤ 2*b)
    (lo : -1 ≤ q) (hi : q ≤ 2*s) (ratio : N s b ≤ a * D s b q) :
    s-1 ≤ a := by
  have ge := Int.mul_le_mul_of_nonneg_right (by omega : 1 ≤ s-2) (by omega : 0 ≤ s-3)
  have hd := denominator_pos s b q hs (by omega) lo hi
  have hg := gap s b q hs hb
  by_cases h : s-1 ≤ a
  · exact h
  have := Int.mul_le_mul_of_nonneg_right (by omega : a ≤ s-2) (by omega : 0 ≤ D s b q)
  omega

/-- For d=0 or 1, any deletion costs at most c-A, and the Lemma 4.3
    boundary is bounded by the cost of one such deletion. -/
theorem transition (s M c d : Int) (hs : 15 ≤ s) (hM : (s-1)*(s-1)+1-d ≤ M)
    (dl : 0 ≤ d) (du : d ≤ 1)
    (bound : ∀ b r q : Int, b = min c (M-c) → 1 ≤ 2*b-1 → 2*b-1 ≤ M-1 →
      0 ≤ r → -1 ≤ q → q ≤ 2*s → 2*b-1 = r*(2*s+2)+q →
      ∃ a A : Int, N s b ≤ a * D s b q ∧ s*(s-1)+2-2*d ≤ 2*A ∧ A+a ≤ c)
    (del : s*(s-1)+2-2*d ≤ 2*c) :
    s*(s+1)-2*d ≤ 2*c := by
  by_cases paid : s*(s+1)-2*d ≤ 2*c
  · exact paid
  have e₁ : s*(s-1) = (s-2)*(s-3)+4*s-6 := by grind only
  have e₂ : 2*((s-1)*(s-1)) = s*(s+1)+(s-2)*(s-3)-4 := by grind only
  have even : s*(s+1)%2 = 0 := by
    have H : s % 2 = 0 ∨ s % 2 = 1 := by omega
    rw [Int.mul_emod, Int.add_emod]
    rcases H with h|h <;> rw [h] <;> decide
  let b := min c (M-c)
  have hb : (s-2)*(s-3) ≤ 2*b := by unfold b; simp only [Int.min_def]; split <;> omega
  have hp := Int.mul_le_mul_of_nonneg_right (by omega : 1 ≤ s-2) (by omega : 0 ≤ s-3)
  have pos : 1 ≤ b := by omega
  have le : 2*b ≤ M := by unfold b; simp only [Int.min_def]; split <;> omega
  obtain ⟨r,q,hr,lo,hi,he⟩ := remainder s b hs pos
  obtain ⟨a,A,ratio,hA,cost⟩ := bound b r q rfl (by omega) (by omega) hr lo hi he
  have g := gain s b q a hs hb lo hi ratio
  have e₃ : s*(s+1) = s*(s-1)+2*s := by grind only
  omega

theorem balanced (M k u v : Int) (odd : M%2 = 1)
    (hu : k*(k+1) ≤ 2*u) (hv : k*(k+1) ≤ 2*v) (proper : u+v ≤ M) :
    k*k+k+1 ≤ M := by
  have e : k*(k+1) = k*k+k := by grind only
  have even : k*(k+1)%2 = 0 := by
    have H : k % 2 = 0 ∨ k % 2 = 1 := by omega
    rw [Int.mul_emod, Int.add_emod]
    rcases H with h|h <;> rw [h] <;> decide
  omega

theorem test17 : (4913:Int) < 70*70+70+1 ∧ (∀ u v : Int, 2485 ≤ u → 2485 ≤ v → 4913 < u+v) := by
  constructor
  · decide
  · intros; omega

#print axioms remainder
#print axioms denominator_pos
#print axioms gap_identity
#print axioms gap
#print axioms gain
#print axioms transition
#print axioms balanced
#print axioms test17
end Boundary101
