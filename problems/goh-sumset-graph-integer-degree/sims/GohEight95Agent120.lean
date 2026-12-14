import Std

namespace GohEight95Agent120

/-- Cardinality residue table forced by Lev's coset-decomposition conclusion
for |A|=8 and |B|=4. -/
theorem residue_cases (h a0 b0 k l : Nat)
    (hh : 2 ≤ h) (ha0 : 1 ≤ a0) (ha0h : a0 ≤ h)
    (hb0 : 1 ≤ b0) (hb0h : b0 ≤ h)
    (ha : a0 + k*h = 8) (hb : b0 + l*h = 4) :
    (h=2 ∧ a0=2 ∧ b0=2 ∧ k=3 ∧ l=1) ∨
    (h=3 ∧ a0=2 ∧ b0=1 ∧ k=2 ∧ l=1) ∨
    (h=4 ∧ a0=4 ∧ b0=4 ∧ k=1 ∧ l=0) ∨
    (h=5 ∧ a0=3 ∧ b0=4 ∧ k=1 ∧ l=0) ∨
    (h=6 ∧ a0=2 ∧ b0=4 ∧ k=1 ∧ l=0) ∨
    (h=7 ∧ a0=1 ∧ b0=4 ∧ k=1 ∧ l=0) ∨
    (h=8 ∧ a0=8 ∧ b0=4 ∧ k=0 ∧ l=0) ∨
    (9 ≤ h ∧ a0=8 ∧ b0=4 ∧ k=0 ∧ l=0) := by
  have hc : h=2 ∨ h=3 ∨ h=4 ∨ h=5 ∨ h=6 ∨ h=7 ∨ h=8 ∨ 9≤h := by omega
  rcases hc with h2|h3|h4|h5|h6|h7|h8|h9
  · subst h; left; omega
  · subst h; right; left; omega
  · subst h; right; right; left; omega
  · subst h; right; right; right; left; omega
  · subst h; right; right; right; right; left; omega
  · subst h; right; right; right; right; right; left; omega
  · subst h; right; right; right; right; right; right; left; omega
  · right; right; right; right; right; right; right
    have hk : k=0 := by
      by_cases hk0 : k=0
      · exact hk0
      · have hkpos : 1 ≤ k := by omega
        have hmul : h ≤ k*h := by
          calc h = 1*h := by omega
               _ ≤ k*h := Nat.mul_le_mul_right h hkpos
        omega
    have hl : l=0 := by
      by_cases hl0 : l=0
      · exact hl0
      · have hlpos : 1 ≤ l := by omega
        have hmul : h ≤ l*h := by
          calc h = 1*h := by omega
               _ ≤ l*h := Nat.mul_le_mul_right h hlpos
        omega
    subst k; subst l; omega

/-- Exact residual sizes for subgroup orders five, six and seven. -/
theorem h_5_to_7_residual (h a0 b0 k l : Nat)
    (hh : 5 ≤ h) (hh' : h ≤ 7)
    (ha0 : 1 ≤ a0) (ha0h : a0 ≤ h)
    (hb0 : 1 ≤ b0) (hb0h : b0 ≤ h)
    (ha : a0 + k*h = 8) (hb : b0 + l*h = 4) :
    a0 = 8-h ∧ b0=4 ∧ k=1 ∧ l=0 := by
  have hc : h=5 ∨ h=6 ∨ h=7 := by omega
  rcases hc with h5|h6|h7 <;> subst h <;> omega

/-- A fixed vertex has at most one possible neighbor when every edge sum
must equal the unique missing element of a coset. -/
theorem one_missing_neighbor_bound {G : Type} (add : G → G → G)
    (cancel : ∀ x y z, add x y = add x z → y=z)
    (x w : G) (N : List G) (hnodup : N.Nodup)
    (h : ∀ y, y ∈ N → add x y = w) : N.length ≤ 1 := by
  cases N with
  | nil => simp
  | cons y ys =>
    have hnot : y ∉ ys := (List.nodup_cons.mp hnodup).1
    have hy : add x y = w := h y (by simp)
    have heq : ∀ z, z ∈ ys → z=y := by
      intro z hz
      have hzsum : add x z = w := h z (by simp [hz])
      exact cancel x z y (by rw [hzsum, hy])
    have hnil : ys = [] := by
      cases ys with
      | nil => rfl
      | cons z zs =>
        have hzy : z=y := heq z (by simp)
        exact False.elim (hnot hzy.symm)
    simp [hnil]

/-- The only possible collision among the five quotient sums, once 2t is
uniquely represented and the other cancellation exclusions hold, is t+u=0. -/
theorem five_classes (G : Type) [DecidableEq G] (zero t u tt tu : G)
    (hzt : zero ≠ t) (hzu : zero ≠ u) (htu : t ≠ u)
    (he : tt ≠ zero ∧ tt ≠ t ∧ tt ≠ u ∧ tt ≠ tu)
    (htuT : tu ≠ t) (htuU : tu ≠ u)
    (hs : ¬ ([zero,t,u,tt,tu] : List G).Nodup) : tu = zero := by
  by_cases hn : tu = zero
  · exact hn
  · exfalso
    apply hs
    simp [List.nodup_cons, hzt,hzu,htu,he,Ne.symm he.1,Ne.symm he.2.1,
      Ne.symm he.2.2.1,Ne.symm htuT,Ne.symm htuU,Ne.symm hn]

/-- A = [0,m+n-1], B = [k,k+m-1], C = A\\B, and S = A+B. -/
def InA (m n y : Nat) : Prop := y ≤ m+n-1
def InC (m n k y : Nat) : Prop := InA m n y ∧ (y < k ∨ k+m ≤ y)
def InS (m n k z : Nat) : Prop := k ≤ z ∧ z ≤ k+2*m+n-2

theorem right_endpoint_shift (m n k y : Nat)
    (hm : 1 ≤ m) (hn : 1 ≤ n) (hk : k < n)
    (hyA : InA m n y) (hyC : InC m n k y)
    (hyMax : y ≠ m+n-1) : InS m n k ((k+m)+y) := by
  unfold InS InA InC at *
  omega

theorem left_endpoint_shift (m n k y : Nat)
    (hm : 1 ≤ m) (hn : 1 ≤ n) (hk : k = n)
    (hyA : InA m n y) (hyC : InC m n k y)
    (hy0 : y ≠ 0) : InS m n k ((k-1)+y) := by
  unfold InS InA InC at *
  omega

theorem endpoint_exception (m n k y : Nat)
    (hm : 1 ≤ m) (hn : 1 ≤ n) (hk : k ≤ n)
    (hyA : InA m n y) (hyC : InC m n k y) :
    (if k < n then y = m+n-1 ∨ InS m n k ((k+m)+y)
     else y = 0 ∨ InS m n k ((k-1)+y)) := by
  by_cases hkn : k < n
  · simp [hkn]
    by_cases hmax : y = m+n-1
    · exact Or.inl hmax
    · exact Or.inr (right_endpoint_shift m n k y hm hn hkn hyA hyC hmax)
  · have hkeq : k=n := by omega
    simp [hkn]
    by_cases hy0 : y=0
    · exact Or.inl hy0
    · exact Or.inr (left_endpoint_shift m n k y hm hn hkeq hyA hyC hy0)

/-- For every interval placement, the selected endpoint of C has at most
one possible neighbor in the outside-sum graph. -/
theorem interval_min_degree (m n k : Nat)
    (hm : 1 ≤ m) (hn : 2 ≤ n) (hk : k ≤ n) :
    ∃ c e, InC m n k c ∧
      (∀ y, InC m n k y → y ≠ c → ¬ InS m n k (c+y) → y=e) := by
  by_cases hkn : k < n
  · refine ⟨k+m, m+n-1, ?_, ?_⟩
    · unfold InC InA; constructor
      · omega
      · exact Or.inr (by omega)
    · intro y hy hyne hnot
      have h := endpoint_exception m n k y hm (by omega) hk hy.1 hy
      simp [hkn] at h
      rcases h with heq|hin
      · exact heq
      · exact False.elim (hnot (by
          have hs : InS m n k ((k+m)+y) := hin
          simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using hs))
  · have hkeq : k=n := by omega
    refine ⟨k-1, 0, ?_, ?_⟩
    · unfold InC InA; constructor
      · omega
      · exact Or.inl (by omega)
    · intro y hy hyne hnot
      have h := endpoint_exception m n k y hm (by omega) hk hy.1 hy
      simp [hkn] at h
      rcases h with heq|hin
      · exact heq
      · exact False.elim (hnot (by
          have hs : InS m n k ((k-1)+y) := hin
          simpa [Nat.add_comm, Nat.add_left_comm, Nat.add_assoc] using hs))

#print axioms residue_cases
#print axioms h_5_to_7_residual
#print axioms one_missing_neighbor_bound
#print axioms five_classes
#print axioms interval_min_degree

end GohEight95Agent120
