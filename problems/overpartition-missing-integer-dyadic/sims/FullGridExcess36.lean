import Std
namespace FullGridExcess36
def excess (omega s u : Nat) : Nat := 2 ^ (omega - 1) * (2 ^ s * u - 1)
theorem rank_one_mod4 (u : Nat) (_hu : u % 2 = 1) :
    excess 1 0 u % 4 = (u - 1) % 4 := by simp [excess]
theorem rank_two_s0_mod4 (u : Nat) (hu : u % 2 = 1) :
    excess 2 0 u % 4 = 0 := by simp [excess]; omega
theorem rank_two_spos_mod4 (s u : Nat) (hs : 1 <= s) (hu : u % 2 = 1) :
    excess 2 s u % 4 = 2 := by
  simp [excess]
  have hpow : 2 ∣ 2 ^ s := by
    obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hs
    rw [hk, Nat.pow_add]
    exact ⟨2 ^ k, by simp⟩
  rcases hpow with ⟨k, hk⟩
  have hmod : (2 ^ s * u) % 2 = 0 := by
    apply Nat.mod_eq_zero_of_dvd
    refine ⟨k * u, ?_⟩
    rw [hk]
    exact Nat.mul_assoc 2 k u
  let x := 2 ^ s * u
  have hx : x % 2 = 0 := by simpa [x] using hmod
  have hxEq : x = 2 * (x / 2) := by
    have := Nat.mod_add_div x 2
    omega
  have hpos : 0 < x := by
    dsimp [x]
    exact Nat.mul_pos (Nat.pow_pos (by decide)) (by omega)
  have hq : 1 <= x / 2 := by omega
  have hsub : x - 1 = 2 * (x / 2 - 1) + 1 := by omega
  have hodd : (x - 1) % 2 = 1 := by rw [hsub]; omega
  simpa [x] using (show (2 * (x - 1)) % 4 = 2 by omega)
theorem rank_two_s1_mod8 (u : Nat) (hu : u % 2 = 1) :
    excess 2 1 u % 8 = 2 := by unfold excess; omega
theorem rank_two_sge2_mod8 (s u : Nat) (hs : 2 <= s) (hu : u % 2 = 1) :
    excess 2 s u % 8 = 6 := by
  simp [excess]
  have hpow : 4 ∣ 2 ^ s := by
    obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hs
    rw [hk, Nat.pow_add]
    exact ⟨2 ^ k, by simp⟩
  rcases hpow with ⟨k, hk⟩
  have hmod : (2 ^ s * u) % 4 = 0 := by
    apply Nat.mod_eq_zero_of_dvd
    refine ⟨k * u, ?_⟩
    rw [hk]
    exact Nat.mul_assoc 4 k u
  let x := 2 ^ s * u
  have hx : x % 4 = 0 := by simpa [x] using hmod
  have hxEq : x = 4 * (x / 4) := by
    have := Nat.mod_add_div x 4
    omega
  have hpos : 0 < x := by
    dsimp [x]
    exact Nat.mul_pos (Nat.pow_pos (by decide)) (by omega)
  have hq : 1 <= x / 4 := by omega
  have hsub : x - 1 = 4 * (x / 4 - 1) + 3 := by omega
  have hlast : (x - 1) % 4 = 3 := by rw [hsub]; omega
  simpa [x] using (show (2 * (x - 1)) % 8 = 6 by omega)
theorem rank_three_s0_mod8 (u : Nat) (hu : u % 2 = 1) :
    excess 3 0 u % 8 = 0 := by unfold excess; omega
theorem rank_three_spos_mod8 (s u : Nat) (hs : 1 <= s) (hu : u % 2 = 1) :
    excess 3 s u % 8 = 4 := by
  simp [excess]
  have hpow : 2 ∣ 2 ^ s := by
    obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hs
    rw [hk, Nat.pow_add]
    exact ⟨2 ^ k, by simp⟩
  rcases hpow with ⟨k, hk⟩
  have hmod : (2 ^ s * u) % 2 = 0 := by
    apply Nat.mod_eq_zero_of_dvd
    refine ⟨k * u, ?_⟩
    rw [hk]
    exact Nat.mul_assoc 2 k u
  let x := 2 ^ s * u
  have hx : x % 2 = 0 := by simpa [x] using hmod
  have hxEq : x = 2 * (x / 2) := by
    have := Nat.mod_add_div x 2
    omega
  have hpos : 0 < x := by
    dsimp [x]
    exact Nat.mul_pos (Nat.pow_pos (by decide)) (by omega)
  have hq : 1 <= x / 2 := by omega
  have hsub : x - 1 = 2 * (x / 2 - 1) + 1 := by omega
  have hodd : (x - 1) % 2 = 1 := by rw [hsub]; omega
  simpa [x] using (show (4 * (x - 1)) % 8 = 4 by omega)
theorem higher_rank_mod8 (omega s u : Nat) (homega : 4 <= omega) :
    excess omega s u % 8 = 0 := by
  simp [excess]
  have hpow : 8 ∣ 2 ^ (omega - 1) := by
    obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le (by omega : 3 <= omega - 1)
    rw [hk, Nat.pow_add]
    exact ⟨2 ^ k, by simp⟩
  rcases hpow with ⟨k, hk⟩
  apply Nat.mod_eq_zero_of_dvd
  refine ⟨k * (2 ^ s * u - 1), ?_⟩
  rw [hk]
  simp [Nat.mul_assoc]
theorem rank_one_even (u : Nat) (hu : u % 2 = 1) : 2 ∣ excess 1 0 u := by
  simp [excess]
  omega
theorem higher_genus_even (omega s u : Nat) (homega : 2 <= omega) :
    2 ∣ excess omega s u := by
  unfold excess
  have hsub : omega - 1 = (omega - 2) + 1 := by omega
  have hpow : 2 ^ (omega - 1) = 2 * 2 ^ (omega - 2) := by
    rw [hsub, Nat.pow_succ]
    exact Nat.mul_comm _ _
  refine ⟨2 ^ (omega - 2) * (2 ^ s * u - 1), ?_⟩
  rw [hpow]
  exact Nat.mul_assoc _ _ _
def sumBy {α : Type} (f : α → Nat) : List α → Nat
  | [] => 0
  | x :: xs => f x + sumBy f xs
def sumGenus (xs : List (Nat × Nat)) : Nat := sumBy Prod.fst xs
def sumExcess (xs : List (Nat × Nat)) : Nat := sumBy Prod.snd xs
theorem sum_pair_div8 (xs : List (Nat × Nat))
    (hxs : ∀ p, p ∈ xs → 8 ∣ 2 * p.1 + p.2) :
    8 ∣ 2 * sumGenus xs + sumExcess xs := by
  induction xs with
  | nil => simp [sumGenus, sumExcess, sumBy]
  | cons p xs ih =>
      simp only [sumGenus, sumExcess, sumBy]
      have hp := hxs p (by simp)
      have htail : ∀ q, q ∈ xs → 8 ∣ 2 * q.1 + q.2 := by
        intro q hq
        exact hxs q (by simp [hq])
      have ht := ih htail
      obtain ⟨a, ha⟩ := hp
      obtain ⟨b, hb⟩ := ht
      have hb' : 2 * sumBy Prod.fst xs + sumBy Prod.snd xs = 8 * b := by
        change 2 * sumGenus xs + sumExcess xs = 8 * b
        exact hb
      refine ⟨a + b, ?_⟩
      calc
        2 * (p.1 + sumBy Prod.fst xs) + (p.2 + sumBy Prod.snd xs) =
            (2 * p.1 + p.2) + (2 * sumBy Prod.fst xs + sumBy Prod.snd xs) := by omega
        _ = 8 * a + 8 * b := by rw [ha, hb']
        _ = 8 * (a + b) := by omega
def gridCell (lower : List (Nat × Nat)) (top : Nat × Nat) : Nat :=
  2 * (2 * sumGenus lower + top.1) + 2 * sumExcess lower + top.2
theorem grid_cell_div8 (lower : List (Nat × Nat)) (top : Nat × Nat)
    (hlower : ∀ p, p ∈ lower → 8 ∣ 2 * p.1 + p.2)
    (htop : 8 ∣ 2 * top.1 + top.2) :
    8 ∣ gridCell lower top := by
  have hlow := sum_pair_div8 lower hlower
  obtain ⟨a, ha⟩ := hlow
  obtain ⟨b, hb⟩ := htop
  refine ⟨2 * a + b, ?_⟩
  calc
    gridCell lower top = 2 * (2 * sumGenus lower + sumExcess lower) +
        (2 * top.1 + top.2) := by simp [gridCell]; omega
    _ = 2 * (8 * a) + 8 * b := by rw [ha, hb]
    _ = 8 * (2 * a + b) := by omega
theorem sum_cells_div8 (cells : List Nat)
    (h : ∀ x, x ∈ cells → 8 ∣ x) :
    8 ∣ sumBy id cells := by
  induction cells with
  | nil => simp [sumBy]
  | cons x xs ih =>
      simp only [sumBy]
      have hx := h x (by simp)
      have htail : ∀ y, y ∈ xs → 8 ∣ y := by
        intro y hy
        exact h y (by simp [hy])
      have ht := ih htail
      obtain ⟨a, ha⟩ := hx
      obtain ⟨b, hb⟩ := ht
      refine ⟨a + b, ?_⟩
      have hx' : x = 8 * a := by simpa using ha
      calc
        id x + sumBy id xs = 8 * a + 8 * b := by simp [hx', hb]
        _ = 8 * (a + b) := by omega
def deuringGrid (b c : Nat) : Nat :=
  if c = 0 then 2 ^ (3 ^ b) - 2 ^ (3 ^ (b - 1))
  else (2 ^ (3 ^ b * 5 ^ c) - 2 ^ (3 ^ (b - 1) * 5 ^ c)) -
       (2 ^ (3 ^ b * 5 ^ (c - 1)) - 2 ^ (3 ^ (b - 1) * 5 ^ (c - 1)))
theorem pow2_dvd_eight (n : Nat) (hn : 3 <= n) : 8 ∣ 2 ^ n := by
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hn
  refine ⟨2 ^ k, ?_⟩
  simp [hk, Nat.pow_add]
theorem deuringGrid_div8 (b c : Nat) (hb : 2 <= b) : 8 ∣ deuringGrid b c := by
  unfold deuringGrid
  by_cases hc : c = 0
  · simp [hc]
    have hp : 3 <= 3 ^ (b - 1) :=
      Nat.pow_le_pow_right (by omega : 0 < 3) (by omega : 1 <= b - 1)
    have hq : 3 <= 3 ^ b :=
      Nat.pow_le_pow_right (by omega : 0 < 3) (by omega : 1 <= b)
    exact Nat.dvd_sub (pow2_dvd_eight _ hq) (pow2_dvd_eight _ hp)
  · simp [hc]
    have hp : 3 <= 3 ^ (b - 1) :=
      Nat.pow_le_pow_right (by omega : 0 < 3) (by omega : 1 <= b - 1)
    have hbase : 3 <= 3 ^ (b - 1) * 5 ^ (c - 1) := by
      exact Nat.le_trans hp (Nat.le_mul_of_pos_right _ (Nat.pow_pos (by decide)))
    have h1 : 3 <= 3 ^ (b - 1) * 5 ^ c := by
      apply Nat.le_trans hbase
      exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide) (by omega))
    have h2 : 3 <= 3 ^ b * 5 ^ (c - 1) := by
      apply Nat.le_trans hbase
      exact Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by decide) (by omega))
    have h3 : 3 <= 3 ^ b * 5 ^ c := by
      apply Nat.le_trans h2
      exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by decide) (by omega))
    have d1 := pow2_dvd_eight (3 ^ b * 5 ^ c) h3
    have d2 := pow2_dvd_eight (3 ^ (b - 1) * 5 ^ c) h1
    have d3 := pow2_dvd_eight (3 ^ b * 5 ^ (c - 1)) h2
    have d4 := pow2_dvd_eight (3 ^ (b - 1) * 5 ^ (c - 1)) hbase
    exact Nat.dvd_sub (Nat.dvd_sub d1 d2) (Nat.dvd_sub d3 d4)
theorem odd_ray (b c : Nat) : (3 ^ b * 5 ^ c) % 2 = 1 := by
  have h3 : 3 ^ b % 2 = 1 := by rw [Nat.pow_mod]; simp
  have h5 : 5 ^ c % 2 = 1 := by rw [Nat.pow_mod]; simp
  rw [Nat.mul_mod, h3, h5]
theorem odd_coprime_eight (t : Nat) (ht : t % 2 = 1) : Nat.Coprime 8 t := by
  have h2 : Nat.Coprime 2 t := by
    unfold Nat.Coprime
    rw [Nat.gcd_rec, ht, Nat.gcd_one_left]
  change Nat.Coprime (2 ^ 3) t
  exact Nat.Coprime.pow_left 3 h2
theorem quotient_div8 (t i : Nat) (ht : t % 2 = 1)
    (hi : 8 ∣ i) (hdiv : t ∣ i) : 8 ∣ i / t := by
  obtain ⟨q, hq⟩ := hdiv
  have hmul : 8 ∣ t * q := by rw [← hq]; exact hi
  have hq8 : 8 ∣ q := (odd_coprime_eight t ht).dvd_of_dvd_mul_left hmul
  have htpos : 0 < t := by omega
  rw [hq, Nat.mul_div_cancel_left q htpos]
  exact hq8
theorem deuring_quotient_div8 (b c : Nat) (hb : 2 <= b)
    (hdiv : 3 ^ b * 5 ^ c ∣ deuringGrid b c) :
    8 ∣ deuringGrid b c / (3 ^ b * 5 ^ c) := by
  exact quotient_div8 _ _ (odd_ray b c)
    (deuringGrid_div8 b c hb) hdiv
theorem adjacent_excess_div8 (pre f g : Nat)
    (h0 : 8 ∣ 2 * pre + f)
    (h1 : 8 ∣ 2 * (pre + f) + g) : 8 ∣ f + g := by
  have hEq : (2 * (pre + f) + g) - (2 * pre + f) = f + g := by omega
  rw [← hEq]
  exact Nat.dvd_sub h1 h0
theorem adjacent_even_excess_same_mod4 (f g : Nat)
    (hf : 2 ∣ f) (hg : 2 ∣ g) (hfg : 8 ∣ f + g) : f % 4 = g % 4 := by
  obtain ⟨a, ha⟩ := hf
  obtain ⟨b, hb⟩ := hg
  obtain ⟨k, hk⟩ := hfg
  omega

theorem adjacent_four_excess_same_mod8 (f g : Nat)
    (hf : 4 ∣ f) (hg : 4 ∣ g) (hfg : 8 ∣ f + g) : f % 8 = g % 8 := by
  obtain ⟨a, ha⟩ := hf
  obtain ⟨b, hb⟩ := hg
  obtain ⟨k, hk⟩ := hfg
  omega


theorem adjacent_even_genus_same_mod4 (s t : Nat)
    (hs : 2 ∣ s) (ht : 2 ∣ t) (hst : 8 ∣ 2 * s + 2 * t) : s % 4 = t % 4 := by
  obtain ⟨a, ha⟩ := hs
  obtain ⟨b, hb⟩ := ht
  obtain ⟨k, hk⟩ := hst
  omega

end FullGridExcess36
#print axioms FullGridExcess36.rank_one_even
#print axioms FullGridExcess36.higher_genus_even
#print axioms FullGridExcess36.rank_one_mod4
#print axioms FullGridExcess36.rank_two_s0_mod4
#print axioms FullGridExcess36.rank_two_spos_mod4
#print axioms FullGridExcess36.rank_two_s1_mod8
#print axioms FullGridExcess36.rank_two_sge2_mod8
#print axioms FullGridExcess36.rank_three_s0_mod8
#print axioms FullGridExcess36.rank_three_spos_mod8
#print axioms FullGridExcess36.higher_rank_mod8
#print axioms FullGridExcess36.grid_cell_div8
#print axioms FullGridExcess36.deuringGrid_div8
#print axioms FullGridExcess36.deuring_quotient_div8
#print axioms FullGridExcess36.adjacent_excess_div8
#print axioms FullGridExcess36.adjacent_even_excess_same_mod4

#print axioms FullGridExcess36.adjacent_four_excess_same_mod8

#print axioms FullGridExcess36.adjacent_even_genus_same_mod4
