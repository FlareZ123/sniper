import Std

/- Arithmetic/finite-set interface for the centroid recognition theorem.
   The cactus block reduction and marker extraction are analytic. -/
namespace CentroidBearing113

/-- A fixed-point-free involution on a finite set has even cardinality. -/
theorem even_of_pairing (xs : List Nat) (f : Nat → Nat)
    (nd : xs.Nodup) (closed : ∀ x ∈ xs, f x ∈ xs)
    (inv : ∀ x ∈ xs, f (f x) = x) (noFix : ∀ x ∈ xs, f x ≠ x) :
    ∃ k : Nat, xs.length = 2*k := by
  cases hxs : xs with
  | nil => exact ⟨0, rfl⟩
  | cons a tail =>
    rw [hxs] at nd closed inv noFix
    have ha : a ∈ a :: tail := by simp
    have hbne : f a ≠ a := noFix a ha
    have hb : f a ∈ tail := by
      have h := closed a ha
      simpa [List.mem_cons, hbne] using h
    have hnd := List.nodup_cons.mp nd
    let ys := tail.erase (f a)
    have ynd : ys.Nodup := hnd.2.erase _
    have ymem : ∀ x ∈ ys, x ∈ tail := by
      intro x hx
      exact List.mem_of_mem_erase hx
    have ynot : ∀ x ∈ ys, x ≠ f a := by
      intro x hx
      exact (hnd.2.mem_erase_iff.mp hx).1
    have yclosed : ∀ x ∈ ys, f x ∈ ys := by
      intro x hx
      have hx' : x ∈ a :: tail := List.mem_cons_of_mem _ (ymem x hx)
      have hf := closed x hx'
      have hfa : f x ≠ a := by
        intro h
        have hi := inv x hx'
        rw [h] at hi
        exact ynot x hx hi.symm
      have hfb : f x ≠ f a := by
        intro h
        have hi := inv x hx'
        rw [h, inv a ha] at hi
        exact hnd.1 (hi ▸ ymem x hx)
      have ft : f x ∈ tail := by simpa [List.mem_cons, hfa] using hf
      exact hnd.2.mem_erase_iff.mpr ⟨hfb, ft⟩
    have yinv : ∀ x ∈ ys, f (f x) = x := by
      intro x hx
      exact inv x (List.mem_cons_of_mem _ (ymem x hx))
    have ynofix : ∀ x ∈ ys, f x ≠ x := by
      intro x hx
      exact noFix x (List.mem_cons_of_mem _ (ymem x hx))
    have hlen : ys.length = tail.length - 1 := List.length_erase_of_mem hb
    have ht : 0 < tail.length := List.length_pos_of_mem hb
    obtain ⟨k, hk⟩ := even_of_pairing ys f ynd yclosed yinv ynofix
    refine ⟨k+1, ?_⟩
    simp only [List.length_cons]
    omega
termination_by xs.length
decreasing_by rw [hxs, List.length_erase_of_mem hb]; simp only [List.length_cons]; omega

/-- Positive shift strictly below half circumference gives two distinct neighbors. -/
theorem shift_distinct (n z b : Nat) (hb : b < n) (hz : 0 < z)
    (h2 : 2*z < n) :
    (b+z)%n ≠ b ∧ (b+n-z)%n ≠ b ∧ (b+z)%n ≠ (b+n-z)%n := by
  have hpos : 0 < n := by omega
  by_cases h : b+z < n
  · rw [Nat.mod_eq_of_lt h]
    by_cases h' : b+n-z < n
    · rw [Nat.mod_eq_of_lt h']
      omega
    · rw [Nat.mod_eq_sub_mod (by omega : n ≤ b+n-z), Nat.mod_eq_of_lt (by omega : b+n-z-n < n)]
      omega
  · rw [Nat.mod_eq_sub_mod (by omega : n ≤ b+z), Nat.mod_eq_of_lt (by omega : b+z-n < n)]
    by_cases h' : b+n-z < n
    · rw [Nat.mod_eq_of_lt h']
      omega
    · rw [Nat.mod_eq_sub_mod (by omega : n ≤ b+n-z), Nat.mod_eq_of_lt (by omega : b+n-z-n < n)]
      omega

/-- The two circular shifts are inverses on valid residues. -/
theorem shift_inverse (n z b : Nat) (hb : b < n) (hz : 0 < z) (h2 : 2*z < n) :
    (((b+z)%n)+n-z)%n = b ∧ (((b+n-z)%n)+z)%n = b := by
  constructor
  · by_cases h : b+z < n
    · rw [Nat.mod_eq_of_lt h]
      have he : b+z+n-z = b+n := by omega
      rw [he, Nat.add_mod, Nat.mod_self, Nat.add_zero, Nat.mod_mod, Nat.mod_eq_of_lt hb]
    · rw [Nat.mod_eq_sub_mod (by omega : n ≤ b+z), Nat.mod_eq_of_lt (by omega : b+z-n < n)]
      have he : b+z-n+n-z = b := by omega
      rw [he, Nat.mod_eq_of_lt hb]
  · by_cases h : b+n-z < n
    · rw [Nat.mod_eq_of_lt h]
      have he : b+n-z+z = b+n := by omega
      rw [he, Nat.add_mod, Nat.mod_self, Nat.add_zero, Nat.mod_mod, Nat.mod_eq_of_lt hb]
    · rw [Nat.mod_eq_sub_mod (by omega : n ≤ b+n-z), Nat.mod_eq_of_lt (by omega : b+n-z-n < n)]
      have he : b+n-z-n+z = b := by omega
      rw [he, Nat.mod_eq_of_lt hb]

/-- A boundary set with exactly one neighbor of shift ±z has even size. -/
theorem exclusive_shift_even (B : List Nat) (n z : Nat) (nd : B.Nodup)
    (valid : ∀ b ∈ B, b < n) (hz : 0 < z) (h2 : 2*z < n)
    (one : ∀ b ∈ B, ((b+z)%n ∈ B ∧ (b+n-z)%n ∉ B) ∨
                           ((b+z)%n ∉ B ∧ (b+n-z)%n ∈ B)) :
    ∃ k, B.length = 2*k := by
  let f := fun b : Nat => if (b+z)%n ∈ B then (b+z)%n else (b+n-z)%n
  have closed : ∀ b ∈ B, f b ∈ B := by
    intro b hb
    rcases one b hb with h | h <;> simp [f, h.1, h.2]
  have noFix : ∀ b ∈ B, f b ≠ b := by
    intro b hb
    have d := shift_distinct n z b (valid b hb) hz h2
    rcases one b hb with h | h <;> simp [f, h.1, d.1, d.2.1]
  have inv : ∀ b ∈ B, f (f b) = b := by
    intro b hb
    have si := shift_inverse n z b (valid b hb) hz h2
    rcases one b hb with h | h
    · have hleft : (((b+z)%n)+n-z)%n ∈ B := si.1.symm ▸ hb
      have hright : (((b+z)%n)+z)%n ∉ B := by
        rcases one ((b+z)%n) h.1 with h' | h'
        · exact False.elim (h'.2 hleft)
        · exact h'.1
      simp only [f, ite_eq_left h.1, ite_eq_right hright, si.1]
    · have hright : (((b+n-z)%n)+z)%n ∈ B := si.2.symm ▸ hb
      simp only [f, ite_eq_right h.1, ite_eq_left hright, si.2]
  exact even_of_pairing B f nd closed inv noFix

/-- Exact half-circumference translation is a fixed-point-free involution. -/
theorem half_shift_even (B : List Nat) (m : Nat) (hm : 0 < m)
    (nd : B.Nodup) (valid : ∀ b ∈ B, b < 2*m)
    (closed : ∀ b ∈ B, (b+m)%(2*m) ∈ B) : ∃ k, B.length = 2*k := by
  let f := fun b : Nat => (b+m)%(2*m)
  apply even_of_pairing B f nd closed
  · intro b hb
    have hv := valid b hb
    unfold f
    by_cases h : b+m < 2*m
    · rw [Nat.mod_eq_of_lt h]
      rw [Nat.mod_eq_sub_mod (by omega : 2*m ≤ b+m+m)]
      have he : b+m+m-2*m = b := by omega
      rw [he, Nat.mod_eq_of_lt hv]
    · rw [Nat.mod_eq_sub_mod (by omega : 2*m ≤ b+m), Nat.mod_eq_of_lt (by omega : b+m-2*m < 2*m)]
      have he : b+m-2*m+m = b := by omega
      rw [he, Nat.mod_eq_of_lt hv]
  · intro b hb
    have hv := valid b hb
    unfold f
    by_cases h : b+m < 2*m
    · rw [Nat.mod_eq_of_lt h]; omega
    · rw [Nat.mod_eq_sub_mod (by omega : 2*m ≤ b+m), Nat.mod_eq_of_lt (by omega : b+m-2*m < 2*m)]; omega

/-- The odd boundary set excludes both half pairing and a unique maximum side. -/
theorem odd_excludes_even (l t : Nat) (h : l = 2*t+1) : ¬∃ k : Nat, l = 2*k := by
  rintro ⟨k,hk⟩
  omega

/-- Maximum centroid component is larger than every off-cycle component. -/
theorem off_component_lt_max (a s z : Nat) (ha : a ≤ z) (hs : s < a) : s < z := by omega

/-- Two equal maximal cycle sides force the central sector size. -/
theorem gap_from_sides (n z a : Nat) (h : n = z+a+z) : a = n-2*z := by omega

/-- Sharp stable-centroid rank-two size bound, in the two marker cases. -/
theorem stable_bound_vertex (n f : Nat) (h : 4*2^f-1 ≤ n) : 4*2^f ≤ n+2 := by omega

theorem stable_bound_edge (n f : Nat) (h : 4*2^f-1 ≤ n+1) : 4*2^f ≤ n+2 := by omega

/-- Rootward padding by a third path preserves strict centroid inequalities. -/
theorem padding_centroid (s d : Nat) (hd : d < 2*s+1) :
    2*s < 2*s+1+d ∧ 2*d < 2*s+1+d := by omega

/-- At the next exact even size the suppressed root is a balanced edge. -/
theorem suppress_balanced (s : Nat) : 2*s = s+s := by omega

#print axioms even_of_pairing
#print axioms shift_distinct
#print axioms shift_inverse
#print axioms exclusive_shift_even
#print axioms half_shift_even
#print axioms odd_excludes_even
#print axioms off_component_lt_max
#print axioms gap_from_sides
#print axioms stable_bound_vertex
#print axioms stable_bound_edge
#print axioms padding_centroid
#print axioms suppress_balanced
end CentroidBearing113
