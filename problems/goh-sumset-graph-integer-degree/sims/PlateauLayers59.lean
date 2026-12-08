import Std
namespace PlateauLayers59

theorem four_bound (r T N : Nat) (hr : r ≤ 4) (hT : T ≤ 2)
    (hN : N ≤ r*T) : N ≤ 8 := by
  have h := Nat.mul_le_mul hr hT
  omega

theorem five_generic (r T N : Nat) (hr : r ≤ 5) (hT : T ≤ 2)
    (hN : N ≤ r*T) : N ≤ 10 := by
  have h := Nat.mul_le_mul hr hT
  omega

theorem six_generic (r T N : Nat) (hr : r ≤ 6) (hT : T ≤ 2)
    (hN : N ≤ r*T) : N ≤ 12 := by
  have h := Nat.mul_le_mul hr hT
  omega

theorem five_paired (r T N : Nat) (hr0 : 1 ≤ r) (hr : r ≤ 3)
    (hg : r+T+2 ≤ 8) (hN : N ≤ r*T) : N ≤ 9 := by
  have cases : r=1 ∨ r=2 ∨ r=3 := by omega
  rcases cases with h|h|h <;> subst r <;> omega

theorem six_full_triple (r T N : Nat) (hr0 : 1 ≤ r) (hr : r ≤ 3)
    (hg : r+T+3 ≤ 10) (hN : N ≤ r*T) : N ≤ 12 := by
  have cases : r=1 ∨ r=2 ∨ r=3 := by omega
  rcases cases with h|h|h <;> subst r <;> omega

theorem six_missing_triple (r T N : Nat) (hr0 : 1 ≤ r) (hr : r ≤ 4)
    (hg : 2*r+2+T ≤ 10) (hN : N ≤ r*T) : N ≤ 8 := by
  have cases : r=1 ∨ r=2 ∨ r=3 ∨ r=4 := by omega
  rcases cases with h|h|h|h <;> subst r <;> omega

def contract (A : Int → Prop) (s e z : Int) : Prop :=
  if z < s then A z else if z < e then True else A (z+1)

theorem left_window (A : Int → Prop) (s e H q i : Int)
    (hRun : ∀ z, s ≤ z → z ≤ e → A z)
    (hLen : H ≤ e-s) (hq : q<s) (hi : 0≤i ∧ i≤H) :
    contract A s e (q+i) ↔ A (q+i) := by
  unfold contract
  split
  · rfl
  · split
    · have h : A (q+i) := hRun _ (by omega) (by omega)
      simp [h]
    · omega

theorem right_window (A : Int → Prop) (s e H q i : Int)
    (hRun : ∀ z, s ≤ z → z ≤ e → A z)
    (hLen : H ≤ e-s) (hq : q+H>e) (hi : 0≤i ∧ i≤H) :
    contract A s e (q-1+i) ↔ A (q+i) := by
  unfold contract
  have hs : s<q := by omega
  split
  · omega
  · split
    · have h : A (q+i) := hRun _ (by omega) (by omega)
      simp [h]
    · have h : q-1+i+1=q+i := by omega
      rw [h]

theorem boundary_partition (s e H q : Int) (_hLen : H ≤ e-s) :
    q<s ∨ q+H>e ∨ (s≤q ∧ q+H≤e) := by omega

theorem right_boundary_bijection (e H q : Int) :
    q+H>e ↔ q-1+H>e-1 := by omega

theorem local_width (L w : Int) (hL : 0≤L) (hw : -L≤w ∧ w≤2*L) :
    max 0 w - min 0 (w-L) ≤ 2*L := by omega

#print axioms four_bound
#print axioms five_generic
#print axioms six_generic
#print axioms five_paired
#print axioms six_full_triple
#print axioms six_missing_triple
#print axioms left_window
#print axioms right_window
#print axioms boundary_partition
#print axioms right_boundary_bijection
#print axioms local_width
end PlateauLayers59
