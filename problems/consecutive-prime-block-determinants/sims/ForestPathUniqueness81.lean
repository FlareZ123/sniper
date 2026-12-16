import HighOrder109

/-! An endpoint pair in an acyclic digraph with unique predecessors has at most
one directed walk. This upgrades the path-length lemma to the unique-witness
statement needed when interpreting powers of the high-forest adjacency matrix. -/
theorem unique_endwalk_of_unique_predecessor_and_acyclic
    {α : Type} {R : α → α → Prop}
    (hpred : ∀ {x y z : α}, R x z → R y z → x = y)
    (hacyc : ∀ {n : Nat} {a : α}, 0 < n → ¬ EndWalk R n a a)
    {n m : Nat} {a z : α}
    (p : EndWalk R n a z) (q : EndWalk R m a z) :
    ∃ h : n = m, HEq p q := by
  have hn := @unique_path_length_of_unique_predecessor_and_acyclic α R hpred hacyc n m a z p q
  subst m
  exact ⟨rfl, HEq.rfl⟩

#print axioms unique_endwalk_of_unique_predecessor_and_acyclic


theorem high_two_edge_endpoint_gap_bound {u v n w gap : Nat}
    (hw : 0 < w) (hu : w < 2 * u) (hv : w < 2 * v)
    (hupos : 0 < n) (hdu : u ∣ n) (hdv : v ∣ n)
    (hgap_pos : 0 < gap) (hgap_dvd : Nat.gcd u v ∣ gap) :
    w * w < 4 * (gap * n) := by
  have hg := gcd_large_of_common_divisors hw hu hv hupos hdu hdv
  have hgle : Nat.gcd u v ≤ gap := Nat.le_of_dvd hgap_pos hgap_dvd
  have hmul := Nat.mul_le_mul_right n hgle
  have hscale := Nat.mul_le_mul_left 4 hmul
  omega

#print axioms high_two_edge_endpoint_gap_bound


/-! In the next order layer, W/3 < h ≤ W/2, a target can have at most
two predecessors. If it has two distinct predecessors in the same block,
their prime gap must be exactly h or 2h. -/
theorem two_source_gap_in_third_layer {x1 x2 y : Int} {h W : Int}
    (hh : 0 < h) (hspan : W < 3 * h)
    (hgap : Int.natAbs (x1 - x2) ≤ Int.toNat W)
    (hne : x1 ≠ x2)
    (hd1 : h ∣ x1 - y) (hd2 : h ∣ x2 - y) :
    Int.natAbs (x1 - x2) = Int.natAbs h ∨
    Int.natAbs (x1 - x2) = 2 * Int.natAbs h := by
  have hdiffne : x1 - x2 ≠ 0 := by
    intro hz
    exact hne (Int.sub_eq_zero.mp hz)
  have hdiffpos : 0 < Int.natAbs (x1 - x2) := Int.natAbs_pos.mpr hdiffne
  have hnatWpos : 0 < Int.toNat W := by omega
  have hWpos : 0 < W := by omega
  have hd : h ∣ x1 - x2 := by
    rcases hd1 with ⟨k1, hk1⟩
    rcases hd2 with ⟨k2, hk2⟩
    refine ⟨k1 - k2, ?_⟩
    calc
      x1 - x2 = (x1 - y) - (x2 - y) := by omega
      _ = h * k1 - h * k2 := by rw [hk1, hk2]
      _ = h * (k1 - k2) := by rw [Int.mul_sub]
  obtain ⟨k, hk⟩ := hd
  have hkne : k ≠ 0 := by
    intro hz
    rw [hz] at hk
    simp at hk
    exact hne (Int.sub_eq_zero.mp hk)
  have hknat : Int.natAbs (x1 - x2) = Int.natAbs h * Int.natAbs k := by
    rw [hk, Int.natAbs_mul]
  have hHpos : 0 < Int.natAbs h := Int.natAbs_pos.mpr (by omega)
  have hHnat : Int.natAbs h = Int.toNat h := by
    have hn := Int.natAbs_of_nonneg (a := h) (by omega)
    have ht := Int.toNat_of_nonneg (a := h) (by omega)
    omega
  have hWcast : (Int.toNat W : Int) = W := Int.toNat_of_nonneg (a := W) (by omega)
  have hHcast : (Int.toNat h : Int) = h := Int.toNat_of_nonneg (a := h) (by omega)
  have hspanNat : Int.toNat W < 3 * Int.toNat h := by omega
  have hbound : Int.natAbs (x1 - x2) < 3 * Int.natAbs h := by
    calc
      Int.natAbs (x1 - x2) ≤ Int.toNat W := hgap
      _ < 3 * Int.toNat h := hspanNat
      _ = 3 * Int.natAbs h := by omega
  have hmul : Int.natAbs h * Int.natAbs k < Int.natAbs h * 3 := by
    calc
      Int.natAbs h * Int.natAbs k = Int.natAbs (x1 - x2) := hknat.symm
      _ < 3 * Int.natAbs h := hbound
      _ = Int.natAbs h * 3 := by omega
  have hkLe : Int.natAbs k ≤ 2 := by
    by_cases hk3 : 3 ≤ Int.natAbs k
    · have hle : Int.natAbs h * 3 ≤ Int.natAbs h * Int.natAbs k :=
        Nat.mul_le_mul_left (Int.natAbs h) hk3
      omega
    · omega
  have hkpos : 0 < Int.natAbs k := Int.natAbs_pos.mpr hkne
  have hcases : Int.natAbs k = 1 ∨ Int.natAbs k = 2 := by omega
  rcases hcases with hk1 | hk2
  · left
    calc
      Int.natAbs (x1 - x2) = Int.natAbs h * Int.natAbs k := hknat
      _ = Int.natAbs h := by simp [hk1]
  · right
    calc
      Int.natAbs (x1 - x2) = Int.natAbs h * Int.natAbs k := hknat
      _ = 2 * Int.natAbs h := by simp [hk2, Nat.mul_comm]

#print axioms two_source_gap_in_third_layer
