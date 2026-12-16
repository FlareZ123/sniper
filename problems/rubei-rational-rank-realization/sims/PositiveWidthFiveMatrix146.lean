import PositiveWidthFiveMono146

namespace PositiveWidth5
abbrev Mat5 := Fin 5 → Fin 5 → Rat

def box5 (i j : Fin 5) : Rat × Rat :=
  match i.val, j.val with
  | 1,2 => (999/1000,1)
  | 1,3 => (2,2001/1000)
  | 1,4 => (2999/1000,3)
  | 2,1 => (-1,-999/1000)
  | 3,1 => (-501/1000,-1/2)
  | 4,1 => (-1/3,-997/3000)
  | 2,2 => (-1/1000,0)
  | 3,3 => (-3/2,-1499/1000)
  | 4,4 => (-8003/3000,-8/3)
  | 1,0 => (1,1001/1000)
  | 2,0 => (1,1001/1000)
  | 3,0 => (1,1001/1000)
  | 4,0 => (999/1000,1)
  | 0,1 => (999/1000,1)
  | 0,2 => (1,1001/1000)
  | 0,3 => (999/1000,1)
  | 0,4 => (1,1001/1000)
  | 0,0 => (141/100,71/50)
  | _,_ => (-10,10)

def InBox5 (M : Mat5) : Prop :=
  ∀ i j, (box5 i j).1 ≤ M i j ∧ M i j ≤ (box5 i j).2

theorem all_intervals_positive_width : ∀ i j : Fin 5,
    (box5 i j).1 < (box5 i j).2 := by decide +kernel

def envOfMatrix (M : Mat5) (n : Nat) : Rat :=
  if n < 18 then match n with
  | 0 => ((1) - M 1 2)
  | 1 => (M 1 3 - (2))
  | 2 => ((3) - M 1 4)
  | 3 => (M 2 1 - (-1))
  | 4 => ((-1/2) - M 3 1)
  | 5 => (M 4 1 - (-1/3))
  | 6 => ((0) - M 2 2)
  | 7 => (M 3 3 - (-3/2))
  | 8 => ((-8/3) - M 4 4)
  | 9 => (M 1 0 - (1))
  | 10 => (M 2 0 - (1))
  | 11 => (M 3 0 - (1))
  | 12 => ((1) - M 4 0)
  | 13 => ((1) - M 0 1)
  | 14 => (M 0 2 - (1))
  | 15 => ((1) - M 0 3)
  | 16 => (M 0 4 - (1))
  | 17 => M 0 0
  | _ => 0
  else 0

theorem matrix_environment_in_domain (M : Mat5) (hM : InBox5 M) :
    InDomain (envOfMatrix M) := by
  intro n
  by_cases hn : n < 18
  · have hc : n=0 ∨ n=1 ∨ n=2 ∨ n=3 ∨ n=4 ∨ n=5 ∨ n=6 ∨ n=7 ∨ n=8 ∨ n=9 ∨ n=10 ∨ n=11 ∨ n=12 ∨ n=13 ∨ n=14 ∨ n=15 ∨ n=16 ∨ n=17 := by omega
    rcases hc with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · have h := hM 1 2
      simp [box5, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 1 3
      simp [box5, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 1 4
      simp [box5, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 2 1
      simp [box5, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 3 1
      simp [box5, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 4 1
      simp [box5, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 2 2
      simp [box5, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 3 3
      simp [box5, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 4 4
      simp [box5, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 1 0
      simp [box5, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 2 0
      simp [box5, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 3 0
      simp [box5, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 4 0
      simp [box5, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 0 1
      simp [box5, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 0 2
      simp [box5, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 0 3
      simp [box5, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 0 4
      simp [box5, limits, envOfMatrix, eps] at h ⊢
      grind
    · have h := hM 0 0
      simp [box5, limits, envOfMatrix] at h ⊢
      grind
  · have h17 : n ≠ 17 := by omega
    simp [limits, h17, envOfMatrix, hn, eps] <;> decide +kernel

def det3Five (M : Mat5) (i j k a b c : Fin 5) : Rat :=
  M i a * (M j b * M k c - M j c * M k b) -
  M i b * (M j a * M k c - M j c * M k a) +
  M i c * (M j a * M k b - M j b * M k a)

def RankLE2Five (M : Mat5) : Prop :=
  ∀ i j k a b c : Fin 5, det3Five M i j k a b c = 0

def schur (M : Mat5) (i j : Fin 5) : Rat :=
  M 0 0 * M i j - M i 0 * M 0 j

theorem schur_minor_identity (M : Mat5) (i k j l : Fin 5) :
    schur M i j * schur M k l - schur M i l * schur M k j =
      M 0 0 * det3Five M 0 i k 0 j l := by
  simp only [schur, det3Five]
  grind

theorem schur_rank_one (M : Mat5) (h : RankLE2Five M) (i k j l : Fin 5) :
    schur M i j * schur M k l = schur M i l * schur M k j := by
  have hz := h 0 i k 0 j l
  have hid := schur_minor_identity M i k j l
  grind

def thetaGap (M : Mat5) : Rat :=
  - ((-7/6) * (schur M 1 2 * schur M 2 1) * (schur M 3 3 * schur M 4 4) +
     (4*M 0 0+8/3) * (schur M 1 3 * schur M 3 1) * (schur M 2 2 * schur M 4 4) +
     (-4*M 0 0-3/2) * (schur M 1 4 * schur M 4 1) * (schur M 2 2 * schur M 3 3))

set_option maxHeartbeats 0 in
theorem rank_two_theta_zero (M : Mat5) (h : RankLE2Five M) : thetaGap M = 0 := by
  have h1 := schur_rank_one M h 1 2 1 2
  have h2 := schur_rank_one M h 1 3 1 3
  have h3 := schur_rank_one M h 1 4 1 4
  unfold thetaGap
  grind

set_option maxHeartbeats 0 in
theorem H_matrix_correspondence (M : Mat5) :
    eval (envOfMatrix M) H = thetaGap M := by
  simp [H, termExpr, wExpr, pExpr, qExpr, dExpr, paramExpr, tExpr,
    eval, envOfMatrix, paramBase, paramSign, lam, thetaGap, schur]
  grind

def pairCycle (M : Mat5) : Rat :=
  schur M 1 2 * schur M 2 1 * schur M 3 3 -
  schur M 1 3 * schur M 3 1 * schur M 2 2

theorem rank_two_pair_cycle_zero (M : Mat5) (h : RankLE2Five M) :
    pairCycle M = 0 := by
  have h1 := schur_rank_one M h 1 2 1 2
  have h2 := schur_rank_one M h 1 3 1 3
  unfold pairCycle
  grind

set_option maxHeartbeats 0 in
theorem endpoint_pair_cycle (M : Mat5)
    (hz : ∀ i : Fin 17, envOfMatrix M i.val = 0) :
    pairCycle M = (3/2) * M 0 0 * (M 0 0*M 0 0-2) := by
  have h0 := hz ⟨0,by decide⟩
  have h1 := hz ⟨1,by decide⟩
  have h3 := hz ⟨3,by decide⟩
  have h4 := hz ⟨4,by decide⟩
  have h6 := hz ⟨6,by decide⟩
  have h7 := hz ⟨7,by decide⟩
  have h9 := hz ⟨9,by decide⟩
  have h10 := hz ⟨10,by decide⟩
  have h11 := hz ⟨11,by decide⟩
  have h13 := hz ⟨13,by decide⟩
  have h14 := hz ⟨14,by decide⟩
  have h15 := hz ⟨15,by decide⟩
  simp [envOfMatrix] at h0 h1 h3 h4 h6 h7 h9 h10 h11 h13 h14 h15
  simp only [pairCycle, schur]
  grind

#print axioms all_intervals_positive_width
#print axioms matrix_environment_in_domain
#print axioms schur_minor_identity
#print axioms schur_rank_one
#print axioms rank_two_theta_zero
#print axioms H_matrix_correspondence
#print axioms rank_two_pair_cycle_zero
#print axioms endpoint_pair_cycle
end PositiveWidth5
