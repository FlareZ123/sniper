import Std
namespace WindmillSaturated95

-- A no-fixed-point choice on a nonempty finite neighborhood cannot have
-- singleton image. This is the lower bound on the number of losing
-- completions of one peripheral view.
theorem choice_not_constant {α : Type} (g : α → α) (B : α → Prop)
    (b : α) (hb : B b) (hself : ∀ y, B y → g y ≠ y) :
    ¬ (∀ y, B y → g y = b) := by
  intro h
  exact hself b hb (h b hb)

-- All fibers have at least two elements, and a sharp total count forces
-- every fiber to have exactly two elements.
theorem all_two (l : List Nat) (hl : ∀ n ∈ l, 2 ≤ n)
    (ht : l.sum = 2*l.length) : ∀ n ∈ l, n = 2 := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have ha := hl a (by simp)
    have hb : ∀ n ∈ t, 2 ≤ n := fun n hn => hl n (by simp [hn])
    have hsum : 2*t.length ≤ t.sum := by
      clear ht ih hl ha
      induction t with
      | nil => simp
      | cons c u ih =>
        have hc := hb c (by simp)
        have hu := ih (fun n hn => hb n (by simp [hn]))
        simp only [List.sum_cons, List.length_cons]
        omega
    simp only [List.sum_cons, List.length_cons] at ht
    have ha2 : a = 2 := by omega
    have ht2 : t.sum = 2*t.length := by omega
    intro n hn
    rcases List.mem_cons.mp hn with h | h
    · exact h.trans ha2
    · exact ih hb ht2 n h

-- Exact two-element image implies its two members are a transposition.
theorem two_image_cycle {α : Type} (g : α → α) (a b : α)
    (ha : g a = a ∨ g a = b) (hb : g b = a ∨ g b = b)
    (hna : g a ≠ a) (hnb : g b ≠ b) : g a = b ∧ g b = a := by
  exact ⟨ha.resolve_left hna, hb.resolve_right hnb⟩

-- If two active saturated neighborhoods share a center hypothesis, the
-- respective two-element images must coincide, not merely intersect.
theorem intersecting_two_cycles {α : Type} (g : α → α) (a b c d y : α)
    (hab : g a = b ∧ g b = a) (hcd : g c = d ∧ g d = c)
    (hy1 : g y = a ∨ g y = b) (hy2 : g y = c ∨ g y = d) :
    (a = c ∧ b = d) ∨ (a = d ∧ b = c) := by
  rcases hy1 with h1 | h1 <;> rcases hy2 with h2 | h2
  · have h : a = c := h1.symm.trans h2
    left
    exact ⟨h, hab.1.symm.trans ((congrArg g h).trans hcd.1)⟩
  · have h : a = d := h1.symm.trans h2
    right
    exact ⟨h, hab.1.symm.trans ((congrArg g h).trans hcd.2)⟩
  · have h : b = c := h1.symm.trans h2
    right
    exact ⟨hab.2.symm.trans ((congrArg g h).trans hcd.1), h⟩
  · have h : b = d := h1.symm.trans h2
    left
    exact ⟨hab.2.symm.trans ((congrArg g h).trans hcd.2), h⟩

-- Double-counting the two free positions with r+1 saturated neighbors.
-- scale=2 for ordered views, scale=1 for symmetric views.
-- E=all winning pairs, D=hits after a center is removed, u=one-B pairs.
-- d=number of winning pairs containing a fixed B color.
theorem pair_double_count (r scale E D u d : Int)
    (hD : D = scale*(2*r+1)) (hu : u = 2*scale*(r+1))
    (hdel : E = D+d) (hcount : (r+1)*d = 2*E-u) :
    (r-1)*d = 2*scale*r := by
  rw [Int.sub_mul, Int.one_mul]
  rw [Int.add_mul, Int.one_mul] at hcount
  rw [hdel, hD, hu] at hcount
  simp only [Int.mul_add, Int.mul_one] at hcount
  have hcomm : scale * (2*r) = 2*scale*r := by
    rw [← Int.mul_assoc, Int.mul_comm scale 2]
  rw [hcomm] at hcount
  omega

-- The divisibility restriction is r-1 | 2*scale.
theorem pair_divisibility (r scale d : Int)
    (h : (r-1)*d = 2*scale*r) : (r-1) ∣ 2*scale := by
  refine ⟨d-2*scale, ?_⟩
  rw [Int.mul_sub, h, Int.sub_mul, Int.one_mul]
  rw [Int.mul_comm r (2*scale)]
  omega

-- Arithmetic exclusions at rank four and all ranks at least six.
theorem ordered_rank_four (d : Int) (h : (4-1)*d = 4*4) : False := by omega

theorem ordered_large (r d : Int) (hr : 6 ≤ r)
    (h : (r-1)*d = 4*r) : False := by
  have hd := pair_divisibility r 2 d (by simpa using h)
  obtain ⟨k,hk⟩ := hd
  have hp : 0 < r-1 := by omega
  by_cases hk0 : k ≤ 0
  · have hle := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ r-1 by omega) hk0
    omega
  · have hk1 : 1 ≤ k := by omega
    have hle := Int.mul_le_mul_of_nonneg_left hk1 (show 0 ≤ r-1 by omega)
    rw [Int.mul_one] at hle
    omega

theorem symmetric_large (r d : Int) (hr : 4 ≤ r)
    (h : (r-1)*d = 2*r) : False := by
  have hd := pair_divisibility r 1 d (by simpa using h)
  obtain ⟨k,hk⟩ := hd
  by_cases hk0 : k ≤ 0
  · have hle := Int.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ r-1 by omega) hk0
    omega
  · have hk1 : 1 ≤ k := by omega
    have hle := Int.mul_le_mul_of_nonneg_left hk1 (show 0 ≤ r-1 by omega)
    rw [Int.mul_one] at hle
    omega

#print axioms choice_not_constant
#print axioms all_two
#print axioms two_image_cycle
#print axioms intersecting_two_cycles
#print axioms pair_double_count
#print axioms pair_divisibility
#print axioms ordered_rank_four
#print axioms ordered_large
#print axioms symmetric_large
end WindmillSaturated95
