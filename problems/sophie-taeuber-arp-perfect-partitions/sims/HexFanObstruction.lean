import Std
open Finset

def fanArea0 (n x y : Nat) : Nat := (n - x - y) * (n - x - y)
def fanArea1 (n x y : Nat) : Nat := (n - y) * (n - y) - x * x
def fanArea5 (n x y : Nat) : Nat := (n - x) * (n - x) - y * y

/-- In the fundamental chamber x,y >= 0 and x+y <= n,
    the first fan sector has area at most n^2. -/
theorem fanArea0_le (n x y : Nat) (hxy : x + y <= n) :
    fanArea0 n x y <= n * n := by
  have h : n - x - y <= n := by omega
  unfold fanArea0
  exact Nat.mul_le_mul h h

/-- The second fan sector has area at most n^2. -/
theorem fanArea1_le (n x y : Nat) (hy : y <= n) :
    fanArea1 n x y <= n * n := by
  have h : n - y <= n := by omega
  unfold fanArea1
  exact le_trans (Nat.sub_le _ _) (Nat.mul_le_mul h h)

/-- The sixth fan sector has area at most n^2. -/
theorem fanArea5_le (n x y : Nat) (hx : x <= n) :
    fanArea5 n x y <= n * n := by
  have h : n - x <= n := by omega
  unfold fanArea5
  exact le_trans (Nat.sub_le _ _) (Nat.mul_le_mul h h)

def lowFanSectors : Finset (Fin 6) := {0, 1, 5}

/-- Any four of the six sectors include at least one of sectors 0, 1, or 5. -/
theorem four_single_sectors_hit_low (single : Finset (Fin 6))
    (hcard : single.card = 4) :
    ∃ i, i ∈ single ∧ i ∈ lowFanSectors := by
  by_contra h
  have hsub : single ⊆ Finset.univ  lowFanSectors := by
    intro i hi
    have hnot : i ∉ lowFanSectors := by
      intro hlow
      exact h (by exact ⟨i, hi, hlow⟩)
    exact Finset.mem_sdiff.mpr ⟨Finset.mem_univ i, hnot⟩
  have hle : single.card <= (Finset.univ  lowFanSectors).card :=
    Finset.card_le_card hsub
  norm_num [lowFanSectors] at hle

/-- Equal pieces in a five-piece partition have area strictly above n^2. -/
theorem equal_piece_area_gt (n m : Nat) (hn : 0 < n)
    (heq : 5 * m = 6 * (n * n)) : n * n < m := by
  by_contra h
  have hle : m <= n * n := by omega
  have hmul : 5 * m <= 5 * (n * n) := Nat.mul_le_mul_left 5 hle
  have hpos : 0 < n * n := Nat.mul_pos hn hn
  omega

/-- A five-ray fan cannot have five equal-area pieces if sectors 0, 1, 5
    each have area at most n^2. The geometry supplies the four single sectors. -/
theorem five_ray_fan_impossible (n m : Nat) (hn : 0 < n)
    (heq : 5 * m = 6 * (n * n))
    (single : Finset (Fin 6)) (hcard : single.card = 4)
    (area : Fin 6 -> Nat)
    (hlow : ∀ i, i ∈ lowFanSectors -> area i <= n * n)
    (hequal : ∀ i, i ∈ single -> area i = m) : False := by
  obtain ⟨i, hi, hlowi⟩ := four_single_sectors_hit_low single hcard
  have hsmall := hlow i hlowi
  have hbig := equal_piece_area_gt n m hn heq
  have heqarea := hequal i hi
  omega

/-- If the first sector of a six-ray fan has area n^2, the junction is central. -/
theorem six_fan_center (n x y : Nat) (hn : 0 < n)
    (hxy : x + y <= n)
    (harea : (n - x - y) * (n - x - y) = n * n) :
    x = 0 ∧ y = 0 := by
  have hsum : x + y = 0 := by
    by_contra hzero
    have hpos : 0 < x + y := Nat.pos_of_ne_zero hzero
    have hlt : n - x - y < n := by omega
    have hsq : (n - x - y) * (n - x - y) < n * n :=
      Nat.mul_lt_mul hlt hlt
    omega
  constructor <;> omega

#print axioms five_ray_fan_impossible
#print axioms six_fan_center
