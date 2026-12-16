import Std

namespace DigitTileEntropy43

def digit (m d : Int) : Prop := d = -1 ∨ d = 0 ∨ d = m

theorem residue_injective (m d e : Int) (hm : m % 3 = 1)
    (hd : digit m d) (he : digit m e) (h : d % 3 = e % 3) : d = e := by
  rcases hd with hd | hd | hd <;> rcases he with he | he | he <;> omega

theorem residue_surjective (m r : Int) (hm : m % 3 = 1) :
    ∃ d : Int, digit m d ∧ d % 3 = r % 3 := by
  have hr0 : 0 ≤ r % 3 := Int.emod_nonneg _ (by decide)
  have hr3 : r % 3 < 3 := Int.emod_lt_of_pos _ (by decide)
  by_cases h0 : r % 3 = 0
  · exact ⟨0, Or.inr (Or.inl rfl), by omega⟩
  by_cases h1 : r % 3 = 1
  · exact ⟨m, Or.inr (Or.inr rfl), by omega⟩
  exact ⟨-1, Or.inl rfl, by omega⟩

theorem difference_bound (m d e : Int) (hm : 4 ≤ m)
    (hd : digit m d) (he : digit m e) :
    -(m+1) ≤ e-d ∧ e-d ≤ m+1 := by
  rcases hd with hd | hd | hd <;> rcases he with he | he | he <;> omega

theorem difference_dichotomy (m d e : Int) (hm : 4 ≤ m)
    (hd : digit m d) (he : digit m e) :
    (-1 ≤ e-d ∧ e-d ≤ 1) ∨ e-d ≤ -m ∨ m ≤ e-d := by
  rcases hd with hd | hd | hd <;> rcases he with he | he | he <;> omega

theorem reverse_stays_in_span (m L v j d e : Int)
    (hm : 4 ≤ m) (hL : 2*L ≤ m+1 ∧ m+1 ≤ 2*L+1)
    (hv : -L ≤ v ∧ v ≤ L) (hd : digit m d) (he : digit m e)
    (h : 3*j = v+e-d) : -L ≤ j ∧ j ≤ L := by
  have hb := difference_bound m d e hm hd he
  omega

theorem zero_target_is_deficient (m L v d e : Int)
    (hm : 4 ≤ m) (hL : 2*L ≤ m+1) (hv : -L ≤ v ∧ v ≤ L)
    (hn : v ≠ 0) (hd : digit m d) (he : digit m e) (h : 0 = v+e-d) :
    (v = 1 ∧ d = 0 ∧ e = -1) ∨ (v = -1 ∧ d = -1 ∧ e = 0) := by
  rcases hd with hd | hd | hd <;> rcases he with he | he | he <;> omega

theorem deficient_exit_large (m v j d e : Int) (hm : 4 ≤ m)
    (hv : v = 1 ∨ v = -1) (hn : j ≠ 0) (hd : digit m d)
    (he : digit m e) (h : 3*j = v+e-d) : e-d ≤ -m ∨ m ≤ e-d := by
  rcases difference_dichotomy m d e hm hd he with hs | hl | hl
  · rcases hv with hv | hv <;> omega
  · exact Or.inl hl
  · exact Or.inr hl

theorem large_step_distance (m L v j d e : Int)
    (hv : -L ≤ v ∧ v ≤ L) (h : 3*j = v+e-d)
    (hl : e-d ≤ -m ∨ m ≤ e-d) : 3*j ≤ -(m-L) ∨ m-L ≤ 3*j := by
  omega

theorem small_step_backwards (v j d e B : Int)
    (hj : -B ≤ j ∧ j ≤ B) (h : 3*j = v+e-d)
    (hs : -1 ≤ e-d ∧ e-d ≤ 1) : -(3*B+1) ≤ v ∧ v ≤ 3*B+1 := by
  omega

theorem forward_cannot_hit_zero (m j d e : Int) (hm : m % 3 = 1)
    (hd : digit m d) (he : digit m e) (h : 0 = 3*j+d-e) : j = 0 := by
  have hr : d % 3 = e % 3 := by omega
  have heq := residue_injective m d e hm hd he hr
  omega

def radius : Nat → Int
  | 0 => 1
  | n+1 => 3*radius n+1

theorem radius_closed (n : Nat) : 2*radius n+1 = (3 : Int)^(n+1) := by
  induction n with
  | zero => decide
  | succ n ih => simp only [radius, Nat.succ_eq_add_one, Int.pow_succ] at *; omega

end DigitTileEntropy43
