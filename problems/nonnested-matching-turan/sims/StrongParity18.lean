import Std

set_option linter.unusedVariables false
namespace StrongParity18

-- A strictly increasing enumeration of used vertices, numbered from 1.
-- The successive gaps are at least 1. In a block of equal parity they
-- are at least 2, which would consume too many omitted vertices.
theorem rank_gap (u : Nat → Nat) (inc : ∀ i, u i + 1 ≤ u (i+1))
    (i d : Nat) : u i + d ≤ u (i+d) := by
  induction d with
  | zero => simp
  | succ d ih =>
    have h := inc (i+d)
    change u i + (d+1) ≤ u (i+(d+1))
    rw [show i+(d+1) = i+d+1 by omega]
    omega

theorem parity_gap (u : Nat → Nat) (inc : ∀ i, u i + 1 ≤ u (i+1))
    (i d parity : Nat) (same : ∀ j, j ≤ d → u (i+j) % 2 = parity) :
    u i + 2*d ≤ u (i+d) := by
  induction d with
  | zero => simp
  | succ d ih =>
    have h := inc (i+d)
    have h₁ := same d (by omega)
    have h₂ := same (d+1) (by omega)
    have hi := ih (fun j hj => same j (by omega))
    rw [show i+(d+1) = i+d+1 by omega] at h₂
    change u i + 2*(d+1) ≤ u (i+(d+1))
    rw [show i+(d+1) = i+d+1 by omega]
    omega

-- The initial r=t+2 rows; omit clique edges and every second column
-- r+2,r+4,...,r+k+t (truncated by the upper endpoint).
def deleted (k t x y : Nat) : Prop :=
  x < y ∧ x ≤ t+2 ∧
  (y ≤ t+2 ∨ (t+2 < y ∧ y ≤ k+2*t+2 ∧ (y-(t+2)) % 2 = 0))

-- If m of the first t+2 vertices are used, m >= 2. These hypotheses
-- follow from the sorted enumeration of a 2*k-subset with t omissions.
-- For every first-block size a, one of its rank-paired edges is deleted.
theorem first_block_hit (k t a m : Nat) (u : Nat → Nat)
    (ak : a ≤ k) (apos : 1 ≤ a) (mlo : 2 ≤ m) (mhi : m ≤ t+2)
    (inc : ∀ i, u i + 1 ≤ u (i+1))
    (upper : ∀ i, i ≤ 2*k → u i ≤ i+t)
    (um : u m ≤ t+2) (un : t+2 < u (m+1)) :
    ∃ i, 1 ≤ i ∧ i ≤ a ∧ deleted k t (u i) (u (a+i)) := by
  by_cases h : a+1 ≤ m
  · have g1 := rank_gap u inc 1 (m-1)
    have g2 := rank_gap u inc (a+1) (m-(a+1))
    have g3 := rank_gap u inc 1 a
    rw [show 1+(m-1) = m by omega] at g1
    rw [show a+1+(m-(a+1)) = m by omega] at g2
    rw [show 1+a = a+1 by omega] at g3
    refine ⟨1, by omega, by omega, ?_⟩
    unfold deleted
    omega
  · have ma : m ≤ a := by omega
    have bound : ∀ j, j < m → u (a+1+j) ≤ k+2*t+2 := by
      intro j hj
      have hu := upper (a+1+j) (by omega)
      omega
    have lo : ∀ j, t+2 < u (a+1+j) := by
      intro j
      have hg := rank_gap u inc (m+1) (a+j-m)
      rw [show m+1+(a+j-m) = a+1+j by omega] at hg
      omega
    have row : ∀ j, j < m → u (1+j) ≤ t+2 := by
      intro j hj
      have hg := rank_gap u inc (1+j) (m-(1+j))
      rw [show 1+j+(m-(1+j)) = m by omega] at hg
      omega
    by_cases ex : ∃ j, j < m ∧ (u (a+1+j)-(t+2)) % 2 = 0
    · obtain ⟨j, hj, hjp⟩ := ex
      have hr := row j hj
      have hb := bound j hj
      have hl := lo j
      have hg := rank_gap u inc (1+j) a
      refine ⟨1+j, by omega, by omega, ?_⟩
      unfold deleted
      rw [show a+(1+j) = a+1+j by omega]
      rw [show 1+j+a = a+1+j by omega] at hg
      omega
    · have same : ∀ j, j ≤ m-1 → u (a+1+j) % 2 = (t+3) % 2 := by
        intro j hj
        have hl := lo j
        have he : (u (a+1+j)-(t+2)) % 2 ≠ 0 := by
          intro he
          exact ex ⟨j, by omega, he⟩
        omega
      have gp := parity_gap u inc (a+1) (m-1) ((t+3)%2) same
      have gfirst := rank_gap u inc (m+1) (a-m)
      have glast := upper (a+m) (by omega)
      rw [show a+1+(m-1) = a+m by omega] at gp
      rw [show m+1+(a-m) = a+1 by omega] at gfirst
      omega

#print axioms first_block_hit
end StrongParity18
