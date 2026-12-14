import PositiveWidthMono146

namespace PositiveWidth6
abbrev Mat6 := Fin 6 → Fin 6 → Rat

def box6 (i j : Fin 6) : Rat × Rat :=
  match i.val, j.val with
  | 0,0 => (79/100,4/5)
  | 0,1 => (1-eps,1)
  | 0,2 => (1,1+eps)
  | 0,3 => (1-eps,1)
  | 0,4 => (1,1+eps)
  | 0,5 => (1,1+eps)
  | 1,0 => (1,1+eps)
  | 2,0 => (1,1+eps)
  | 3,0 => (1,1+eps)
  | 4,0 => (1,1+eps)
  | 5,0 => (1-eps,1)
  | 1,1 => (1-eps,1)
  | 2,2 => (1-eps,1)
  | 3,3 => (-4-eps,-4)
  | 4,4 => (-4-eps,-4)
  | 5,5 => ((-8/7)-eps,(-8/7))
  | 1,2 => ((-1),(-1)+eps)
  | 2,3 => ((-1),(-1)+eps)
  | 3,4 => (4-eps,4)
  | 4,5 => (4-eps,4)
  | 5,1 => ((-(-8/7)),(-(-8/7))+eps)
  | _,_ => (-100,100)

def InBox6 (M : Mat6) : Prop :=
  ∀ i j, (box6 i j).1 ≤ M i j ∧ M i j ≤ (box6 i j).2

theorem all_intervals_positive_width : ∀ i j : Fin 6,
    (box6 i j).1 < (box6 i j).2 := by decide +kernel

def envOfMatrix (M : Mat6) (n : Nat) : Rat :=
  if n < 21 then match n with
  | 0 => 1 - M 1 1
  | 1 => 1 - M 2 2
  | 2 => -4 - M 3 3
  | 3 => -4 - M 4 4
  | 4 => (-8/7) - M 5 5
  | 5 => (M 1 2 + 1)
  | 6 => (M 2 3 + 1)
  | 7 => -(M 3 4 + -4)
  | 8 => -(M 4 5 + -4)
  | 9 => (M 5 1 + (-8/7))
  | 10 => (M 1 0 - 1)
  | 11 => (M 2 0 - 1)
  | 12 => (M 3 0 - 1)
  | 13 => (M 4 0 - 1)
  | 14 => -(M 5 0 - 1)
  | 15 => -(M 0 1 - 1)
  | 16 => (M 0 2 - 1)
  | 17 => -(M 0 3 - 1)
  | 18 => (M 0 4 - 1)
  | 19 => (M 0 5 - 1)
  | 20 => M 0 0
  | _ => 0
  else 0

theorem matrix_environment_in_domain (M : Mat6) (hM : InBox6 M) :
    InDomain (envOfMatrix M) := by
  intro n
  by_cases hn : n < 21
  · have hc : n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 ∨ n = 7 ∨ n = 8 ∨ n = 9 ∨ n = 10 ∨ n = 11 ∨ n = 12 ∨ n = 13 ∨ n = 14 ∨ n = 15 ∨ n = 16 ∨ n = 17 ∨ n = 18 ∨ n = 19 ∨ n = 20 := by omega
    rcases hc with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl 
    · have h := hM 1 1
      simp [box6, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 2 2
      simp [box6, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 3 3
      simp [box6, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 4 4
      simp [box6, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 5 5
      simp [box6, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 1 2
      simp [box6, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 2 3
      simp [box6, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 3 4
      simp [box6, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 4 5
      simp [box6, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 5 1
      simp [box6, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 1 0
      simp [box6, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 2 0
      simp [box6, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 3 0
      simp [box6, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 4 0
      simp [box6, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 5 0
      simp [box6, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 0 1
      simp [box6, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 0 2
      simp [box6, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 0 3
      simp [box6, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 0 4
      simp [box6, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 0 5
      simp [box6, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 0 0
      simp [box6, limits, envOfMatrix] at h ⊢
      grind
  · have h20 : n ≠ 20 := by omega
    simp [limits, h20, envOfMatrix, hn, eps] <;> decide +kernel

def det3Six (M : Mat6) (i j k a b c : Fin 6) : Rat :=
  M i a * (M j b * M k c - M j c * M k b) -
  M i b * (M j a * M k c - M j c * M k a) +
  M i c * (M j a * M k b - M j b * M k a)

def RankLE2Six (M : Mat6) : Prop :=
  ∀ i j k a b c : Fin 6, det3Six M i j k a b c = 0

def schur (M : Mat6) (i j : Fin 6) : Rat :=
  M 0 0 * M i j - M i 0 * M 0 j

theorem schur_minor_identity (M : Mat6) (i k j l : Fin 6) :
    schur M i j * schur M k l - schur M i l * schur M k j =
      M 0 0 * det3Six M 0 i k 0 j l := by
  simp only [schur, det3Six]
  grind

theorem schur_rank_one (M : Mat6) (h : RankLE2Six M) (i k j l : Fin 6) :
    schur M i j * schur M k l = schur M i l * schur M k j := by
  have hz := h 0 i k 0 j l
  have hid := schur_minor_identity M i k j l
  grind

def cycleGap (M : Mat6) : Rat :=
  schur M 1 2 * schur M 2 3 * schur M 3 4 * schur M 4 5 * schur M 5 1 -
  schur M 1 1 * schur M 2 2 * schur M 3 3 * schur M 4 4 * schur M 5 5

theorem rank_two_cycle_zero (M : Mat6) (h : RankLE2Six M) : cycleGap M = 0 := by
  have h1 := schur_rank_one M h 1 5 2 1
  have h2 := schur_rank_one M h 2 5 3 2
  have h3 := schur_rank_one M h 3 5 4 3
  have h4 := schur_rank_one M h 4 5 5 4
  unfold cycleGap
  grind

theorem G_matrix_correspondence (M : Mat6) : eval (envOfMatrix M) G = cycleGap M := by
  simp [G, prod5, rExpr, pExpr, dExpr, eExpr, uExpr, vExpr, tExpr,
    eval, envOfMatrix, A, dSign, eSign, vSign, uSign, cycleGap, schur]
  grind

#print axioms all_intervals_positive_width
#print axioms matrix_environment_in_domain
#print axioms schur_minor_identity
#print axioms schur_rank_one
#print axioms rank_two_cycle_zero
#print axioms G_matrix_correspondence
end PositiveWidth6
