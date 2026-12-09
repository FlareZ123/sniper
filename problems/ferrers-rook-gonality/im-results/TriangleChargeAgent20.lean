import Std.Tactic

/-! Arithmetic core of the triangular Ferrers burn proof.
    No graph library or finite-size enumeration. Indices in S are 0-based.
    The analytic review supplies the chip-firing charge inequality. -/
namespace FerrersReview20

theorem sum_map_le_mul (S : List Nat) (f : Nat → Nat) (y : Nat)
    (hall : ∀ j ∈ S, f j ≤ y) : (S.map f).sum ≤ S.length * y := by
  induction S with
  | nil => simp
  | cons j S ih =>
    have hj : f j ≤ y := hall j (by simp)
    have hs : (S.map f).sum ≤ S.length * y := ih (fun i hi => hall i (by simp [hi]))
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.succ_mul]
    omega

theorem sum_map_with_exception (S : List Nat) (f : Nat → Nat) (y h j : Nat)
    (hj : j ∈ S) (hsmall : f j ≤ h) (hall : ∀ i ∈ S, f i ≤ y) :
    (S.map f).sum ≤ h + (S.length-1)*y := by
  induction S with
  | nil => simp at hj
  | cons a S ih =>
    have ha := hall a (by simp)
    have hs : ∀ i ∈ S, f i ≤ y := fun i hi => hall i (by simp [hi])
    simp only [List.mem_cons] at hj
    rcases hj with heq | hm
    · subst a
      have hh := sum_map_le_mul S f y hs
      simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.add_sub_cancel]
      omega
    · have hlen : 0 < S.length := List.length_pos_iff.mpr (by intro hnil; simp [hnil] at hm)
      have hsum := ih hm hs
      simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.add_sub_cancel]
      have hmul : S.length * y = (S.length-1)*y+y := by
        rw [← Nat.succ_mul]
        congr 1 <;> omega
      omega

-- A nonempty collection of distinct indices in [0,k) contains one index
-- whose remaining triangular tail is no more than the count of touched columns.
theorem tail_exception (k h : Nat) (S : List Nat)
    (hnd : S.Nodup) (hsize : S.length + h = k)
    (hne : 0 < S.length) (hbound : ∀ j ∈ S, j < k) :
    ∃ j ∈ S, k-1-j ≤ h := by
  by_cases hn : ∃ j ∈ S, k-1-j ≤ h
  · exact hn
  · exfalso
    have hsub : S ⊆ List.range (S.length-1) := by
      intro j hj
      have hb := hbound j hj
      have hnot : ¬ k-1-j ≤ h := by intro hh; exact hn ⟨j,hj,hh⟩
      simp only [List.mem_range]
      omega
    have hle := hnd.length_le_of_subset hsub
    simp at hle
    omega

-- Equation (*) in the independent all-n triangular proof is incompatible
-- with degree below N-n. This theorem checks the complete final deduction.
theorem triangular_charge_lower_bound
    (r k h y : Nat) (S : List Nat) (d N : Int)
    (hr : 1 ≤ r) (hnd : S.Nodup) (hsize : S.length+h=k)
    (hne : 0 < S.length) (hbound : ∀ j ∈ S, j < k)
    (hcharge : d - (N - (r: Int) - (k:Int)) ≥
      ((r*h : Nat):Int) + (((S.length-1)*y:Nat):Int) -
      (((S.map (fun j => min y (k-1-j))).sum:Nat):Int)) :
    N - (r:Int) - (k:Int) ≤ d := by
  obtain ⟨j,hj,htail⟩ := tail_exception k h S hnd hsize hne hbound
  have hjmin : min y (k-1-j) ≤ h := Nat.le_trans (Nat.min_le_right ..) htail
  have hsum := sum_map_with_exception S (fun j => min y (k-1-j)) y h j hj hjmin
    (fun i _ => Nat.min_le_left ..)
  have hrh : h ≤ r*h := by simpa using Nat.mul_le_mul_right h hr
  omega

#print axioms triangular_charge_lower_bound
end FerrersReview20
