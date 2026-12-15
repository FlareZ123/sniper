import Flags

namespace ForestNoReturn
open F

-- Concatenation and involutions, for the exact doubling-gap theorem.
theorem cat_nil (f : F) : cat f nil = f := by
  induction f with
  | nil => rfl
  | cons a b iha ihb => simp only [cat, ihb]

theorem cat_assoc (a b c : F) : cat (cat a b) c = cat a (cat b c) := by
  induction a with
  | nil => rfl
  | cons a d iha ihd => simp only [cat, ihd]

theorem R_cat (a b : F) : R (cat a b) = cat (R b) (R a) := by
  induction a with
  | nil => simp only [cat, R, cat_nil]
  | cons a d iha ihd =>
    simp only [cat, R, ihd, cat_assoc]

theorem R_R (f : F) : R (R f) = f := by
  induction f with
  | nil => rfl
  | cons a b iha ihb => simp only [R, R_cat, cat, iha, ihb]

theorem T_T (f : F) : T (T f) = f := by
  induction f with
  | nil => rfl
  | cons a b iha ihb => simp only [T, iha, ihb]

theorem reflected_A (n : Nat) : R (A (n+1)) = cons nil (T (A n)) := by
  simp only [A, R_cat, leaf, R, cat, W_eq_RT, R_R]

theorem W_reflected_A (n : Nat) : W (R (A (n+1))) = cons (R (A n)) nil := by
  simp only [reflected_A, W_eq_RT, T, T_T, R, cat]

def B : Nat → F
  | 0 => leaf
  | k+1 => cons (W (B k)) leaf

theorem forward_gap (n k : Nat) (h : R (A n) = A n) (hk : k+1 ≤ n) :
    A (n+k+1) = cons (R (A (n-(k+1)))) (B k) := by
  induction k with
  | zero =>
    cases n with
    | zero => omega
    | succ n =>
      have h' := reflected_A n
      rw [h] at h'
      change A (n+1+1) = cons (R (A n)) leaf
      rw [A, h']
      simp only [W, cat, W_eq_RT, T_T]
  | succ k ih =>
    have hp : k+1 ≤ n := by omega
    have ih' := ih hp
    have e : n-(k+1) = n-(k+2)+1 := by omega
    change A (n+k+1+1) = cons (R (A (n-(k+2)))) (B (k+1))
    rw [A, ih', e]
    simp only [W, W_reflected_A, cat, B]

def startsLeaf (f : F) : Prop := ∃ rest, f = cons nil rest

theorem reflected_startsLeaf (n : Nat) : startsLeaf (R (A (n+1))) := by
  exact ⟨T (A n), reflected_A n⟩

theorem return_startsLeaf (n : Nat) (hn : 0 < n) (h : R (A n) = A n) : startsLeaf (A n) := by
  cases n with
  | zero => omega
  | succ n => rw [← h]; exact reflected_startsLeaf n

theorem no_leaf_between_return_and_double (n j : Nat) (h : R (A n) = A n)
    (hl : n < j) (hu : j < 2*n) : ¬ startsLeaf (A j) := by
  have hk : j-n-1+1 ≤ n := by omega
  have he : n+(j-n-1)+1 = j := by omega
  have hf := forward_gap n (j-n-1) h hk
  rw [he] at hf
  intro hleaf
  rcases hleaf with ⟨rest, hr⟩
  rw [hf] at hr
  injection hr with hc _
  have he' : n-(j-n-1+1) = (2*n-j-1)+1 := by omega
  rw [he'] at hc
  have hn := ne_A_succ (2*n-j-1)
  have hn' := ne_R (A ((2*n-j-1)+1))
  rw [hc, ne_nil, hn] at hn'
  contradiction

theorem double_startsLeaf (n : Nat) (hn : 0 < n) (h : R (A n) = A n) : startsLeaf (A (2*n)) := by
  have hk : n-1+1 ≤ n := by omega
  have he : n+(n-1)+1 = 2*n := by omega
  have he' : n-(n-1+1) = 0 := by omega
  have hf := forward_gap n (n-1) h hk
  rw [he, he'] at hf
  exact ⟨B (n-1), hf⟩

theorem return_gap (n j : Nat) (hn : R (A n) = A n) (hj : R (A j) = A j)
    (hlt : n < j) : 2*n ≤ j := by
  by_cases hb : 2*n ≤ j
  · exact hb
  · have hu : j < 2*n := by omega
    exact False.elim ((no_leaf_between_return_and_double n j hn hlt hu) (return_startsLeaf j (by omega) hj))

#print axioms forward_gap
#print axioms return_gap
#print axioms double_startsLeaf

end ForestNoReturn
