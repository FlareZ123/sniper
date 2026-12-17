import Std

namespace KusShift42

/-- The guarded rotating exclusion: square blocks, one deleted quotient residue,
    and deletion of the last q points of each block. -/
def good (k q n : Nat) : Prop :=
  0 < n ∧ n + q < (Nat.sqrt n + 1) * (Nat.sqrt n + 1) ∧
  (n / q) % k ≠ (Nat.sqrt n) % k

 theorem square_interval_unique (n a b : Nat)
    (ha : a*a ≤ n) (ha' : n < (a+1)*(a+1))
    (hb : b*b ≤ n) (hb' : n < (b+1)*(b+1)) : a = b := by
  by_cases h : a = b
  · exact h
  have h' : a < b ∨ b < a := by omega
  rcases h' with hlt | hlt
  · have hh : a+1 ≤ b := by omega
    have hm := Nat.mul_le_mul hh hh
    omega
  · have hh : b+1 ≤ a := by omega
    have hm := Nat.mul_le_mul hh hh
    omega

 theorem good_step (k q n : Nat) (h : good k q n) :
    Nat.sqrt (n+q) = Nat.sqrt n := by
  apply square_interval_unique (n+q)
  · exact Nat.sqrt_le _
  · exact Nat.lt_succ_sqrt _
  · exact Nat.le_trans (Nat.sqrt_le n) (Nat.le_add_right n q)
  · exact h.2.1

 theorem residue_hit (k a r : Nat) (hk : 0 < k) (hr : r < k) :
    ∃ i < k, (a+i)%k = r := by
  have ha := Nat.mod_lt a hk
  by_cases hh : a%k ≤ r
  · refine ⟨r-a%k, by omega, ?_⟩
    rw [← Nat.mod_add_mod]
    have he : a%k + (r-a%k) = r := by omega
    rw [he, Nat.mod_eq_of_lt hr]
  · refine ⟨k+r-a%k, by omega, ?_⟩
    rw [← Nat.mod_add_mod]
    have he : a%k + (k+r-a%k) = k+r := by omega
    rw [he, Nat.add_mod, Nat.mod_self, Nat.mod_eq_of_lt hr]
    simp [Nat.mod_eq_of_lt hr]

 theorem no_progression (k q n : Nat) (hk : 0 < k) (hq : 0 < q) :
    ¬ (∀ i < k, good k q (n+q*i)) := by
  intro h
  have hb : ∀ i, i < k → Nat.sqrt (n+q*i) = Nat.sqrt n := by
    intro i
    induction i with
    | zero => simp
    | succ i ih =>
      intro hi
      have hi' : i < k := by omega
      have hs := good_step k q (n+q*i) (h i hi')
      rw [Nat.mul_succ, ← Nat.add_assoc, hs, ih hi']
  obtain ⟨i, hi, he⟩ := residue_hit k (n/q) (Nat.sqrt n % k) hk (Nat.mod_lt _ hk)
  have bad := (h i hi).2.2
  rw [Nat.add_mul_div_left n i hq, hb i hi] at bad
  exact bad he

 theorem no_product_rectangle_with_shifts (k q : Nat) (hk : 0 < k) (hq : 0 < q)
    (B C : Nat → Prop) (hB : ∃ b, B b) (hC : ∃ c, C c) :
    ¬ (∀ b c, B b → C c → ∀ i < k, good k q (b*c+q*i)) := by
  intro h
  obtain ⟨b,hb⟩ := hB
  obtain ⟨c,hc⟩ := hC
  exact no_progression k q (b*c) hk hq (h b c hb hc)

/-- A scaled integer version of the finite-profile upper bound. -/
theorem profile_bound (g u s : Nat) (hu : u ≤ g) (hs : s ≤ u*(g-u)) :
    4*s ≤ g*g := by
  have aux (a d : Nat) : 4*(a*(a+d)) ≤ (a+(a+d))*(a+(a+d)) := by
    simp only [Nat.mul_add, Nat.add_mul]
    rw [Nat.mul_comm d a]
    omega
  have hg : u + (g-u) = g := by omega
  have hh : 4*(u*(g-u)) ≤ g*g := by
    by_cases h : u ≤ g-u
    · have he : g-u = u+(g-u-u) := by omega
      have hh := aux u (g-u-u)
      rw [← he, hg] at hh
      exact hh
    · have he : u = (g-u)+(u-(g-u)) := by omega
      have hh := aux (g-u) (u-(g-u))
      rw [← he, Nat.mul_comm (g-u) u, Nat.add_comm (g-u) u, hg] at hh
      exact hh
  exact Nat.le_trans (Nat.mul_le_mul_left 4 hs) hh

#print axioms square_interval_unique
#print axioms good_step
#print axioms residue_hit
#print axioms no_progression
#print axioms no_product_rectangle_with_shifts
#print axioms profile_bound
end KusShift42
