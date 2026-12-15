import Std

namespace MarginSmith21

-- The literal cyclic m-term row window of the interval circulant B.
def window (r : Nat → Int) (i : Nat) : Nat → Int
  | 0 => 0
  | k+1 => r i + window r (i+1) k

theorem window_shift (r : Nat → Int) (i k : Nat) :
    window r i k - window r (i+1) k = r i - r (i+k) := by
  induction k generalizing i with
  | zero => simp [window]
  | succ k ih =>
    rw [window, window]
    have h := ih (i+1)
    have hidx : i+1+k = i+(k+1) := by omega
    rw [hidx] at h
    omega

-- For p=2m+1, the m-shift generates the cyclic row coordinate.
-- This is a purely combinatorial statement for arbitrary codomain.
theorem shift_constant {α : Type} (r : Nat → α) (m : Nat)
    (hp : ∀ i, r (i+2*m+1) = r i)
    (hm : ∀ i, r (i+m) = r i) : ∀ i, r i = r 0 := by
  have step (i : Nat) : r (i+1) = r i := by
    calc
      r (i+1) = r ((i+1)+m) := (hm (i+1)).symm
      _ = r (((i+1)+m)+m) := (hm ((i+1)+m)).symm
      _ = r (i+2*m+1) := by congr 1 <;> omega
      _ = r i := hp i
  intro i
  induction i with
  | zero => rfl
  | succ i ih => exact (step i).trans ih

theorem window_const {r : Nat → Int} (u : Int) (h : ∀ i, r i = u)
    (i k : Nat) : window r i k = (k : Int)*u := by
  induction k generalizing i with
  | zero => simp [window]
  | succ k ih =>
    rw [window, h i, ih (i+1)]
    simp [Int.natCast_succ, Int.add_mul, Int.add_comm]

theorem window_mod_congr (r s : Nat → Int) (l : Int)
    (h : ∀ i, r i % l = s i % l) (i k : Nat) :
    window r i k % l = window s i k % l := by
  induction k generalizing i with
  | zero => rfl
  | succ k ih =>
    rw [window,window]
    rw [Int.add_emod (r i), Int.add_emod (s i), h i, ih (i+1)]

-- Modulus zero represents exact integer equality. Positive modulus represents
-- integer residues, in particular the prime field in each characteristic.
theorem window_mod_constant (r : Nat → Int) (m : Nat) (l t : Int)
    (hp : ∀ i, r (i+2*m+1) % l = r i % l)
    (hw : ∀ i, window r i m % l = t % l) :
    ∀ i, r i % l = r 0 % l := by
  have hm (i : Nat) : r (i+m) % l = r i % l := by
    have h := Int.emod_eq_emod_iff_emod_sub_eq_zero.mp ((hw i).trans (hw (i+1)).symm)
    rw [window_shift] at h
    exact (Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr h).symm
  exact shift_constant (fun i => r i % l) m hp hm

-- The output of the literal matrix on row/column margins.  Row index i
-- corresponds to the interval of m cyclic row residues starting at i+1.
def marginOutput (r c : Nat → Int) (m i j : Nat) : Int :=
  c j - window r (i+1) m

theorem margin_row_difference (r c : Nat → Int) (m i j : Nat) :
    marginOutput r c m (i+1) j - marginOutput r c m i j =
      r (i+1) - r (i+1+m) := by
  unfold marginOutput
  have h := window_shift r (i+1) m
  omega

theorem margin_col_difference (r c : Nat → Int) (m i j : Nat) :
    marginOutput r c m i (j+1) - marginOutput r c m i j = c (j+1)-c j := by
  unfold marginOutput
  omega

-- An exact characterization of the kernel on congruent-total margins.
-- It applies even when the characteristic divides one of p,q,m.
theorem margin_kernel (r c : Nat → Int) (m q : Nat) (l : Int)
    (hp : ∀ i, r (i+2*m+1) % l = r i % l)
    (htot : window r 0 (2*m+1) % l = window c 0 q % l) :
    (∀ i j, marginOutput r c m i j % l = 0) ↔
    (∀ i, r i % l = r 0 % l) ∧
    (∀ j, c j % l = ((m:Int)*r 0) % l) ∧
    (((2*m+1 : Nat):Int)*r 0 - (q:Int)*((m:Int)*r 0)) % l = 0 := by
  constructor
  · intro h
    have hcwin (i : Nat) : window r (i+1) m % l = c 0 % l := by
      exact (Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (h i 0)).symm
    have hw0 : window r 0 m % l = c 0 % l := by
      have hh := window_mod_congr r (fun i => r (i+2*m+1)) l (fun i => (hp i).symm) 0 m
      have hshift (i k : Nat) : window (fun j => r (j+2*m+1)) i k = window r (i+2*m+1) k := by
        induction k generalizing i with
        | zero => rfl
        | succ k ih =>
          rw [window,window,ih (i+1)]
          congr 2 <;> omega
      rw [hshift] at hh
      have hz := hcwin (2*m)
      simp only [Nat.zero_add] at hh
      exact hh.trans hz
    have hw (i : Nat) : window r i m % l = c 0 % l := by
      cases i with
      | zero => exact hw0
      | succ i => exact hcwin i
    have hr := window_mod_constant r m l (c 0) hp hw
    have hwc (i k : Nat) : window r i k % l = ((k:Int)*r 0) % l := by
      have hh := window_mod_congr r (fun _ => r 0) l hr i k
      rw [window_const (r 0) (fun _ => rfl)] at hh
      exact hh
    have hc (j : Nat) : c j % l = ((m:Int)*r 0) % l := by
      exact (Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (h 0 j)).trans (hwc 1 m)
    refine ⟨hr,hc,?_⟩
    have hcc := window_mod_congr c (fun _ => (m:Int)*r 0) l hc 0 q
    rw [window_const ((m:Int)*r 0) (fun _ => rfl)] at hcc
    exact Int.emod_eq_emod_iff_emod_sub_eq_zero.mp ((hwc 0 (2*m+1)).symm.trans (htot.trans hcc))
  · rintro ⟨hr,hc,_⟩ i j
    have hh := window_mod_congr r (fun _ => r 0) l hr (i+1) m
    rw [window_const (r 0) (fun _ => rfl)] at hh
    exact Int.emod_eq_emod_iff_emod_sub_eq_zero.mp ((hc j).trans hh.symm)

#print axioms window_shift
#print axioms shift_constant
#print axioms window_mod_congr
#print axioms window_mod_constant
#print axioms margin_row_difference
#print axioms margin_col_difference
#print axioms margin_kernel

end MarginSmith21
