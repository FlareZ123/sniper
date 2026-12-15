import Std

namespace CRTAgent70

def p (m : Nat) : Int := 2 * (m : Int) + 1
def q (m : Nat) : Int := p m + 1
def n (m : Nat) : Int := p m * q m

def H (m : Nat) (d : Int) : Int :=
  if 0 < d % p m ∧ d % p m ≤ (m : Int) then 1 else 0

def T (m : Nat) (d : Int) : Int :=
  if d % q m = 0 then 1 else 0

def F (m : Nat) (d : Int) : Int := T m d - H m d

private theorem p_pos (m : Nat) : 0 < p m := by unfold p; omega
private theorem q_pos (m : Nat) : 0 < q m := by unfold q; have := p_pos m; omega
private theorem n_pos (m : Nat) : 0 < n m := Int.mul_pos (p_pos m) (q_pos m)

-- CRT injectivity for two consecutive moduli; no primality assumption.
theorem consecutive_dvd (a d : Int) (ha : a ∣ d) (hb : a + 1 ∣ d) :
    a * (a + 1) ∣ d := by
  obtain ⟨x, hx⟩ := ha
  have hsub : a + 1 ∣ (a + 1) * x - d :=
    Int.dvd_sub (Int.dvd_mul_right (a + 1) x) hb
  have hEq : (a + 1) * x - d = x := by rw [hx, Int.add_mul]; omega
  rw [hEq] at hsub
  obtain ⟨z, hz⟩ := hsub
  exact ⟨z, by rw [hx, hz, Int.mul_assoc]⟩

-- The half interval chooses one residue of each nonzero opposite pair.
theorem H_opposite (m : Nat) (d : Int) (hd : d % p m ≠ 0) :
    H m d + H m (-d) = 1 := by
  have hp := p_pos m
  have h0 := Int.emod_nonneg d (by omega : p m ≠ 0)
  have hlt := Int.emod_lt_of_pos d hp
  have hndvd : ¬ p m ∣ d := fun h => hd (Int.emod_eq_zero_of_dvd h)
  have hneg : (-d) % p m = p m - d % p m := by
    rw [Int.neg_emod]; simp only [hndvd, ↓reduceIte]
    have he := Int.toNat_of_nonneg (show 0 ≤ p m by omega)
    have habs : (↑(p m).natAbs : Int) = p m := by omega
    rw [habs]
  unfold H
  rw [hneg]
  unfold p at *
  split <;> split <;> omega

theorem T_opposite (m : Nat) (d : Int) : T m (-d) = T m d := by
  unfold T
  have hiff : (-d) % q m = 0 ↔ d % q m = 0 := by
    constructor
    · intro h
      exact Int.emod_eq_zero_of_dvd (Int.dvd_neg.mp (Int.dvd_of_emod_eq_zero h))
    · intro h
      exact Int.emod_eq_zero_of_dvd (Int.dvd_neg.mpr (Int.dvd_of_emod_eq_zero h))
  by_cases hz : d % q m = 0
  · simp [hz, hiff.mpr hz]
  · have hn : (-d) % q m ≠ 0 := fun h => hz (hiff.mp h)
    simp [hz, hn]

theorem H_zero (m : Nat) (d : Int) (hd : d % p m = 0) : H m d = 0 := by
  simp [H, hd]

theorem F_zero (m : Nat) : F m 0 = 1 := by simp [F, T, H]

theorem F_product (m : Nat) (d : Int) (hd : d % n m ≠ 0) :
    F m d * F m (-d) = 0 := by
  by_cases hp : d % p m = 0
  · have hq : d % q m ≠ 0 := by
      intro hq
      apply hd
      apply Int.emod_eq_zero_of_dvd
      exact consecutive_dvd (p m) d (Int.dvd_of_emod_eq_zero hp) (Int.dvd_of_emod_eq_zero hq)
    have hnp : (-d) % p m = 0 :=
      Int.emod_eq_zero_of_dvd (Int.dvd_neg.mpr (Int.dvd_of_emod_eq_zero hp))
    have ht : T m d = 0 := by simp [T, hq]
    simp [F, H_zero m d hp, H_zero m (-d) hnp, T_opposite, ht]
  · have hsum := H_opposite m d hp
    have hb (x : Int) : H m x = 0 ∨ H m x = 1 := by
      unfold H; split <;> simp
    have tb : T m d = 0 ∨ T m d = 1 := by
      unfold T; split <;> simp
    unfold F
    rw [T_opposite]
    rcases hb d with h | h <;> rcases hb (-d) with hn | hn <;>
      rcases tb with t | t <;> simp_all

-- The difference function is genuinely periodic with period p*q.
theorem F_periodic (m : Nat) (d : Int) : F m (d + n m) = F m d := by
  have hp : n m % p m = 0 := Int.emod_eq_zero_of_dvd (Int.dvd_mul_right (p m) (q m))
  have hq : n m % q m = 0 := Int.emod_eq_zero_of_dvd (Int.dvd_mul_left (p m) (q m))
  simp [F, H, T, Int.add_emod, hp, hq]

-- The actual finite matrix uses representatives 0,...,n-1.
def N (m : Nat) : Nat := (n m).toNat

def M (m : Nat) (i j : Fin (N m)) : Int := F m ((j.val : Int) - (i.val : Int))

theorem N_exact (m : Nat) : (N m : Int) = n m := Int.toNat_of_nonneg (Int.le_of_lt (n_pos m))

theorem M_diag (m : Nat) (i : Fin (N m)) : M m i i = 1 := by simp [M, F_zero]

theorem M_offdiag (m : Nat) (i j : Fin (N m)) (h : i ≠ j) :
    M m i j * M m j i = 0 := by
  have hi : (i.val : Int) < n m := by rw [← N_exact]; exact_mod_cast i.isLt
  have hj : (j.val : Int) < n m := by rw [← N_exact]; exact_mod_cast j.isLt
  have hd : ((j.val : Int) - (i.val : Int)) % n m ≠ 0 := by
    intro hzero
    have hneq : (i.val : Int) ≠ (j.val : Int) := by
      intro he; apply h; apply Fin.ext; exact_mod_cast he
    by_cases hlt : (i.val : Int) < j.val
    · rw [Int.emod_eq_of_lt (by omega) (by omega)] at hzero
      omega
    · have hzero' : ((i.val : Int) - (j.val : Int)) % n m = 0 := by
        have hx := Int.emod_eq_zero_of_dvd (Int.dvd_neg.mpr (Int.dvd_of_emod_eq_zero hzero))
        have he : -((j.val : Int) - (i.val : Int)) = (i.val : Int) - (j.val : Int) := by omega
        rw [he] at hx
        exact hx
      rw [Int.emod_eq_of_lt (by omega) (by omega)] at hzero'
      omega
  unfold M
  have he : (i.val : Int) - (j.val : Int) = -((j.val : Int) - (i.val : Int)) := by omega
  rw [he]
  exact F_product m _ hd

-- Distinct integer representatives cannot collide under both coordinate reductions.
theorem row_decomposition (m : Nat) (i j : Fin (N m)) :
    M m i j =
      T m ((j.val : Int) - (i.val : Int) % q m) -
      H m ((j.val : Int) - (i.val : Int) % p m) := by
  unfold M F T H
  simp only [Int.sub_emod, Int.emod_emod]

-- A literal integer factorization witness: the rank claim is not inferred
-- merely from tests of a difference function.  The two sums are ordinary
-- matrix products through p and q inner coordinates respectively.
def P (m : Nat) : Nat := (p m).toNat
def Q (m : Nat) : Nat := (q m).toNat

theorem P_exact (m : Nat) : (P m : Int) = p m := Int.toNat_of_nonneg (Int.le_of_lt (p_pos m))
theorem Q_exact (m : Nat) : (Q m : Int) = q m := Int.toNat_of_nonneg (Int.le_of_lt (q_pos m))

def pResidue (m : Nat) (i : Fin (N m)) : Fin (P m) :=
  ⟨((i.val : Int) % p m).toNat, by
    have h := Int.emod_nonneg (i.val : Int) (by have := p_pos m; omega : p m ≠ 0)
    apply (Int.toNat_lt h).mpr
    rw [P_exact]; exact Int.emod_lt_of_pos _ (p_pos m)⟩

def qResidue (m : Nat) (i : Fin (N m)) : Fin (Q m) :=
  ⟨((i.val : Int) % q m).toNat, by
    have h := Int.emod_nonneg (i.val : Int) (by have := q_pos m; omega : q m ≠ 0)
    apply (Int.toNat_lt h).mpr
    rw [Q_exact]; exact Int.emod_lt_of_pos _ (q_pos m)⟩

theorem pResidue_exact (m : Nat) (i : Fin (N m)) :
    ((pResidue m i).val : Int) = (i.val : Int) % p m := by
  change (↑((i.val : Int) % p m).toNat : Int) = (i.val : Int) % p m
  exact Int.toNat_of_nonneg (Int.emod_nonneg _ (by have := p_pos m; omega))

theorem qResidue_exact (m : Nat) (i : Fin (N m)) :
    ((qResidue m i).val : Int) = (i.val : Int) % q m := by
  change (↑((i.val : Int) % q m).toNat : Int) = (i.val : Int) % q m
  exact Int.toNat_of_nonneg (Int.emod_nonneg _ (by have := q_pos m; omega))

private theorem select_sum {α : Type} [DecidableEq α] (l : List α)
    (nd : l.Nodup) (k : α) (g : α → Int) :
    (l.map (fun a => if k = a then g a else 0)).sum =
      if k ∈ l then g k else 0 := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have hn := List.nodup_cons.mp nd
    simp only [List.map_cons, List.sum_cons, List.mem_cons]
    rw [ih hn.2]
    by_cases h : k = a
    · subst k
      simp [hn.1]
    · simp [h]

private theorem full_select_sum {k : Nat} (a : Fin k) (g : Fin k → Int) :
    ((List.finRange k).map (fun b => if a = b then g b else 0)).sum = g a := by
  rw [select_sum _ (List.nodup_finRange _) _ _]
  simp [List.mem_finRange]

-- Combine the two row families, with exactly P+Q inner coordinates.
-- This is enough for the quadratic-exponent disproof.  The paper review's
-- analytic constant-vector intersection sharpens it to P+Q-1.
theorem explicit_factorization (m : Nat) (i j : Fin (N m)) :
    M m i j =
      ((List.finRange (Q m)).map (fun a =>
        (if qResidue m i = a then 1 else 0) * T m ((j.val : Int) - (a.val : Int)))).sum +
      ((List.finRange (P m)).map (fun a =>
        (if pResidue m i = a then 1 else 0) * (-H m ((j.val : Int) - (a.val : Int))))).sum := by
  have hq : (fun a : Fin (Q m) =>
      (if qResidue m i = a then 1 else 0) * T m ((j.val : Int) - (a.val : Int))) =
      (fun a => if qResidue m i = a then T m ((j.val : Int) - (a.val : Int)) else 0) := by
    funext a; split <;> simp
  have hp : (fun a : Fin (P m) =>
      (if pResidue m i = a then 1 else 0) * (-H m ((j.val : Int) - (a.val : Int)))) =
      (fun a => if pResidue m i = a then -H m ((j.val : Int) - (a.val : Int)) else 0) := by
    funext a; split <;> simp
  rw [hq, hp, full_select_sum, full_select_sum, qResidue_exact, pResidue_exact]
  rw [row_decomposition, Int.sub_eq_add_neg]

theorem coordinate_count (m : Nat) : P m + Q m = 4*m + 3 := by
  have hp := P_exact m
  have hq := Q_exact m
  unfold q at hq
  unfold p at hp hq
  omega

theorem matrix_order (m : Nat) : N m = (2*m+1)*(2*m+2) := by
  have h := N_exact m
  unfold n q p at h
  norm_cast at h

#print axioms explicit_factorization
#print axioms coordinate_count
#print axioms matrix_order
#print axioms M_diag
#print axioms M_offdiag
#print axioms F_periodic
#print axioms row_decomposition
end CRTAgent70
