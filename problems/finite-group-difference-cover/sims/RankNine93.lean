import Std

set_option warningAsError true
namespace RankNine93

def weight (w : Nat → Nat) (xs : List Nat) : Nat := (xs.map w).sum

theorem weight_erase (w : Nat → Nat) (y : Nat) (xs : List Nat)
    (hy : y ∈ xs) : weight w xs = w y + weight w (xs.erase y) := by
  induction xs with
  | nil => simp at hy
  | cons x xs ih =>
    by_cases h : x = y
    · subst x
      simp [weight]
    · have htail : y ∈ xs := by simpa [h, Ne.symm h] using hy
      have hh := ih htail
      simp [weight] at hh ⊢
      simp [h]
      omega

theorem weight_subset (w : Nat → Nat) (xs ys : List Nat)
    (hn : xs.Nodup) (hs : ∀ x, x ∈ xs → x ∈ ys) : weight w xs ≤ weight w ys := by
  induction xs generalizing ys with
  | nil => simp [weight]
  | cons x xs ih =>
    have hnd := List.nodup_cons.mp hn
    have hxy : x ∈ ys := hs x (by simp)
    have hsub : ∀ y, y ∈ xs → y ∈ ys.erase x := by
      intro y hy
      have hne : y ≠ x := by
        intro e
        subst y
        exact hnd.1 hy
      exact (List.mem_erase_of_ne hne).2 (hs y (by simp [hy]))
    have h := ih (ys.erase x) hnd.2 hsub
    rw [weight_erase w x ys hxy]
    change w x + weight w xs ≤ w x + weight w (ys.erase x)
    omega

theorem tiles_bound (w : Nat → Nat) (tiles : List (List Nat)) (C : Nat)
    (ht : ∀ t, t ∈ tiles → weight w t ≤ C) :
    weight w (tiles.flatMap id) ≤ tiles.length * C := by
  induction tiles with
  | nil => simp [weight]
  | cons t ts ih =>
    have hh := ih (fun u hu => ht u (by simp [hu]))
    have hb := ht t (by simp)
    simp [weight, List.flatMap_cons, Nat.add_mul] at hh hb ⊢
    omega

-- A nonnegative integer dual certificate excludes every cover by at most k
-- tiles, provided each allowed tile's weight is <= C.
theorem certificate_sound (w : Nat → Nat) (holes : List Nat)
    (tiles : List (List Nat)) (k C : Nat)
    (hn : holes.Nodup) (hc : ∀ x, x ∈ holes → x ∈ tiles.flatMap id)
    (ht : ∀ t, t ∈ tiles → weight w t ≤ C)
    (hk : tiles.length ≤ k) (hcert : k * C < weight w holes) : False := by
  have h1 := weight_subset w holes (tiles.flatMap id) hn hc
  have h2 := tiles_bound w tiles C ht
  have h3 := Nat.mul_le_mul_right C hk
  omega

-- In an intersection graph with b vertices, c components, and s singleton
-- components, e >= 2(b-c) and b >= 2c-s imply s >= b-e.
theorem singleton_bound (b c s e : Nat) (h1 : 2*b ≤ e+2*c)
    (h2 : 2*c ≤ b+s) : b ≤ e+s := by omega

theorem three_isolated_10 (s : Nat) (h : 27 ≤ 14+s) : 3 ≤ s := by omega

theorem three_isolated_12 (s : Nat) (h : 23 ≤ 20+s) : 3 ≤ s := by omega

theorem odd_collision_strength (b e n a C : Nat)
    (h : n + 2*C ≤ a+b*e) (hC : e ≤ C) (hb : 2 ≤ b) :
    n ≤ a+(b-2)*e := by
  have he : b*e = (b-2)*e + 2*e := by
    have hx : b = (b-2)+2 := by omega
    calc
      b*e = ((b-2)+2)*e := congrArg (fun x => x*e) hx
      _ = (b-2)*e + 2*e := Nat.add_mul ..
  omega

end RankNine93
#print axioms RankNine93.certificate_sound
#print axioms RankNine93.singleton_bound
#print axioms RankNine93.three_isolated_10
#print axioms RankNine93.three_isolated_12
#print axioms RankNine93.odd_collision_strength
