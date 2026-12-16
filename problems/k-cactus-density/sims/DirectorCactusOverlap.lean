import Std

namespace DirectorCactusOverlap

def rotateSuffix (xs : List α) (j : Nat) : List α :=
  xs.take j ++ (xs.drop j).reverse

theorem rotation_involutive (xs : List α) (j : Nat) (hj : j ≤ xs.length) :
    rotateSuffix (rotateSuffix xs j) j = xs := by
  let a := xs.take j
  let b := xs.drop j
  have ha : a.length = j := by simp [a, List.length_take, Nat.min_eq_left hj]
  have ht : (a ++ b.reverse).take j = a := by
    rw [← ha]
    exact List.take_left
  have hd : (a ++ b.reverse).drop j = b.reverse := by
    rw [← ha]
    exact List.drop_left
  change (a ++ b.reverse).take j ++ ((a ++ b.reverse).drop j).reverse = xs
  rw [ht, hd, List.reverse_reverse]
  exact List.take_append_drop j xs

-- The restricted inverse indices 1,...,d preserve the original root.
theorem rooted_rotation (v : α) (xs : List α) (j : Nat) :
    rotateSuffix (v :: xs) (j+1) = v :: rotateSuffix xs j := by
  simp [rotateSuffix, List.take_succ_cons, List.drop_succ_cons]

theorem rotation_injective_at (xs ys : List α) (j : Nat)
    (hx : j ≤ xs.length) (hy : j ≤ ys.length)
    (h : rotateSuffix xs j = rotateSuffix ys j) : xs = ys := by
  have hr := congrArg (fun z => rotateSuffix z j) h
  rw [rotation_involutive xs j hx, rotation_involutive ys j hy] at hr
  exact hr

-- If d! short rooted paths map to long paths with at most d inverse indices,
-- at least (d-1)! long rooted paths exist.
theorem rooted_fiber_bound (d f S L : Nat) (hd : 0 < d)
    (hS : d*f ≤ S) (hL : S ≤ d*L) : f ≤ L := by
  by_cases h : f ≤ L
  · exact h
  · have ht := Nat.mul_lt_mul_of_pos_left (Nat.lt_of_not_ge h) hd
    omega

-- Set cardinality bridge: U + I = A + C, I + M ≤ B.
-- The missing pair deletes M overlap paths; each family has B+R members.
theorem two_link_union (A C I U B R M : Nat)
    (ha : B+R ≤ A) (hc : B+R ≤ C) (hi : I+M ≤ B)
    (hu : U+I = A+C) : B+M+2*R ≤ U := by omega

-- Factorial counts from the full-length term and the >=3 terms of M.
-- These are sufficient for both the ear and the high-codegree branch.
theorem threshold_comparison (d B M f P : Nat) (hd : 3 ≤ d)
    (hm : M ≤ B) (hf : 2*f ≤ M) (hp : 4*P ≤ M) :
    M+2*f+4*P ≤ 3*M ∧ B+(M+2*f+4*P) < (d+1)*(B+1) := by
  have h := Nat.mul_le_mul_right (B+1) (show 4 ≤ d+1 by omega)
  constructor <;> omega

-- Actual recurrence for B_d and the missing adjacency count M_d.
def P : Nat → Nat
  | 0 => 1
  | n+1 => 1 + n * P n

def B (d : Nat) : Nat := d * P d

def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * fac n

def M (d : Nat) : Nat := 2 * ((d-2) * P (d-1) + 1)
def S (d : Nat) : Nat := M d + 2 * fac (d-1) + 4 * P (d-2)

theorem P_ge_two_fac (n : Nat) : 2 * fac (n+1) ≤ P (n+2) := by
  induction n with
  | zero => decide
  | succ n ih =>
    have h := Nat.mul_le_mul_left (n+2) ih
    change 2 * ((n+2)*fac (n+1)) ≤ 1+(n+2)*P (n+2)
    rw [Nat.mul_left_comm 2 (n+2) (fac (n+1))]
    omega

theorem M_le_B (n : Nat) : M (n+3) ≤ B (n+3) := by
  change 2*((n+1)*P (n+2)+1) ≤ (n+3)*(1+(n+2)*P (n+2))
  have h := Nat.mul_le_mul (show 2 ≤ n+3 by omega) (show n+1 ≤ n+2 by omega)
  have h2 := Nat.mul_le_mul_right (P (n+2)) h
  rw [Nat.mul_assoc, Nat.mul_assoc] at h2
  simp only [Nat.mul_add] 
  omega

theorem M_ge_two_fac (n : Nat) : 2*fac (n+2) ≤ M (n+3) := by
  have h := Nat.mul_le_mul_left (n+1) (P_ge_two_fac n)
  have hc := Nat.mul_le_mul_right (fac (n+1)) (show n+2 ≤ (n+1)*2 by omega)
  rw [Nat.mul_assoc] at hc
  change 2*((n+2)*fac (n+1)) ≤ 2*((n+1)*P (n+2)+1)
  have h2 : (n+2)*fac (n+1) ≤ (n+1)*P (n+2)+1 := by omega
  exact Nat.mul_le_mul_left 2 h2

theorem M_ge_four_P (n : Nat) : 4*P (n+1) ≤ M (n+3) := by
  cases n with
  | zero => decide
  | succ n =>
    change 4*P (n+2) ≤ 2*((n+2)*(1+(n+2)*P (n+2))+1)
    have h := Nat.mul_le_mul_right (P (n+2)) (show 1 ≤ n+2 by omega)
    simp only [Nat.one_mul] at h
    have h2 := Nat.mul_le_mul (show 2 ≤ n+2 by omega) (show P (n+2) ≤ 1+(n+2)*P (n+2) by omega)
    have h3 := Nat.mul_le_mul_left 2 h2
    rw [← Nat.mul_assoc] at h3
    omega

theorem actual_threshold (n : Nat) : S (n+3) ≤ 3*M (n+3) ∧ B (n+3)+S (n+3) < B (n+4) := by
  have h := threshold_comparison (n+3) (B (n+3)) (M (n+3)) (fac (n+2)) (P (n+1))
    (by omega) (M_le_B n) (M_ge_two_fac n) (M_ge_four_P n)
  change M (n+3)+2*fac (n+2)+4*P (n+1) ≤ 3*M (n+3) ∧
    B (n+3)+(M (n+3)+2*fac (n+2)+4*P (n+1)) < (n+4)*(1+(n+3)*P (n+3))
  refine ⟨h.1, ?_⟩
  have h2 := h.2
  rw [show n+3+1 = n+4 by omega, Nat.add_comm (B (n+3)) 1] at h2
  exact h2

theorem examples : (B 3, S 3, B 4, S 4, B 5, S 5) = (15,14,64,42,325,166) := by decide

#print axioms rooted_rotation
#print axioms rotation_injective_at
#print axioms rooted_fiber_bound
#print axioms two_link_union
#print axioms threshold_comparison
#print axioms M_le_B
#print axioms M_ge_two_fac
#print axioms M_ge_four_P
#print axioms actual_threshold
#print axioms examples
end DirectorCactusOverlap
