import Std

/-! Independent arithmetic and sheet-separation core for the Cichacz review.
    No custom axioms, no finite-bound claims for these theorems.
    The group-theoretic defect flow and Petersen matching argument are analytic.
-/
namespace Cichacz34

-- A central sheet contributes either 0 or a; its offzero sheet pairs yield
-- a(k-1) individually selectable good-six blocks. All intermediate counts follow.
theorem flexible_interval (a k j : Nat) (hk : 2 <= k)
    (hj : j <= a*k) :
    ∃ c g : Nat, (c = 0 ∨ c = a) ∧ g <= a*(k-1) ∧ j = c+g := by
  have hstep : a*(k-1)+a = a*k := by
    have heq : k-1+1 = k := by omega
    calc
      a*(k-1)+a = a*(k-1+1) := by rw [Nat.mul_add, Nat.mul_one]
      _ = a*k := by rw [heq]
  have ha : a <= a*(k-1) := by
    have h : 1 <= k-1 := by omega
    simpa using Nat.mul_le_mul_left a h
  by_cases h : j <= a*(k-1)
  · exact ⟨0,j,Or.inl rfl,h,by omega⟩
  · exact ⟨a,j-a,Or.inr rfl,by omega,by omega⟩

-- If a block lifts as a single central bad block plus paired offzero
-- sheets, this gives the exact number of remaining good-six blocks.
theorem good_count (a t : Nat) : a*(2*t+1) = 2*a*t+a := by
  simp [Nat.mul_add, Nat.mul_comm, Nat.mul_left_comm]

-- Generic sheet separation. f enumerates a lift, indexed by a quotient label
-- and a kernel parameter. Opposite points lie in opposite parameter sheets.
section Sheets
variable {B K A : Type}
variable (negB : B → B) (negK : K → K) (negA : A → A)
variable (f : B → K → A)
variable (hinj : ∀ b c u v, f b u = f c v → b=c ∧ u=v)
variable (hsym : ∀ b u, negA (f b u) = f (negB b) (negK u))

include hinj hsym in
theorem opposite_distinct (u : K) (hu : u ≠ negK u) (b c : B) :
    f b u ≠ negA (f c u) := by
  intro h
  rw [hsym] at h
  exact hu (hinj b (negB c) u (negK u) h).2

include hinj in
theorem sheet_triple_nodup (b c d : B) (u : K)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) :
    [f b u, f c u, f d u].Nodup := by
  have bc : f b u ≠ f c u := fun h => hbc (hinj b c u u h).1
  have bd : f b u ≠ f d u := fun h => hbd (hinj b d u u h).1
  have cd : f c u ≠ f d u := fun h => hcd (hinj c d u u h).1
  simp [List.nodup_cons,bc,bd,cd]

include hinj hsym in
theorem sheet_good_six (b c d : B) (u : K)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d)
    (hu : u ≠ negK u) (hneg : Function.Injective negA) :
    ([f b u, f c u, f d u] ++
      [negA (f b u), negA (f c u), negA (f d u)]).Nodup := by
  have bc : f b u ≠ f c u := fun h => hbc (hinj b c u u h).1
  have bd : f b u ≠ f d u := fun h => hbd (hinj b d u u h).1
  have cd : f c u ≠ f d u := fun h => hcd (hinj c d u u h).1
  have nbc : negA (f b u) ≠ negA (f c u) := fun h => bc (hneg h)
  have nbd : negA (f b u) ≠ negA (f d u) := fun h => bd (hneg h)
  have ncd : negA (f c u) ≠ negA (f d u) := fun h => cd (hneg h)
  rw [List.nodup_append]
  refine ⟨sheet_triple_nodup f hinj b c d u hbc hbd hcd, ?_, ?_⟩
  · simp [List.nodup_cons,nbc,nbd,ncd]
  · intro x hx y hy
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hx hy
    rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl <;>
      exact opposite_distinct negB negK negA f hinj hsym u hu _ _

-- Distinct orbits of the sheet involution are disjoint, regardless of
-- the base triple labels. This also applies to the zero sheet vs nonzero.
include hinj hsym in
theorem sheet_orbit_disjoint (u v : K)
    (h₁ : u ≠ v) (h₂ : u ≠ negK v)
    (h₃ : negK u ≠ v) (h₄ : negK u ≠ negK v)
    (b c : B) :
    f b u ≠ f c v ∧ f b u ≠ negA (f c v) ∧
    negA (f b u) ≠ f c v ∧ negA (f b u) ≠ negA (f c v) := by
  repeat rw [hsym]
  exact ⟨fun h => h₁ (hinj _ _ _ _ h).2,
    fun h => h₂ (hinj _ _ _ _ h).2,
    fun h => h₃ (hinj _ _ _ _ h).2,
    fun h => h₄ (hinj _ _ _ _ h).2⟩
end Sheets

-- Independent universal arithmetic of the near-constant cyclic construction.
def rot (m i : Nat) : Nat := if i <= m then i+m else i-m-1
def tail (m i : Nat) : Nat := 3*m-i-rot m i

theorem rot_bounds (m i : Nat) (hi : i <= 2*m) :
    rot m i <= 2*m := by
  unfold rot; split <;> omega

theorem rot_injective (m i j : Nat) (hi : i <= 2*m) (hj : j <= 2*m)
    (h : rot m i = rot m j) : i=j := by
  unfold rot at h; split at h <;> split at h <;> omega

theorem rot_surjective (m j : Nat) (hj : j <= 2*m) :
    ∃ i, i <= 2*m ∧ rot m i = j := by
  by_cases h : m <= j
  · refine ⟨j-m,by omega,?_⟩
    unfold rot; split <;> omega
  · refine ⟨j+m+1,by omega,?_⟩
    unfold rot; split <;> omega

theorem middle_sum_bounds (m i : Nat) (hi : i <= 2*m) :
    m <= i+rot m i ∧ i+rot m i <= 3*m := by
  unfold rot; split <;> omega

theorem tail_bounds (m i : Nat) (hi : i <= 2*m) :
    tail m i <= 2*m := by
  unfold tail rot; split <;> omega

theorem tail_injective (m i j : Nat) (hi : i <= 2*m) (hj : j <= 2*m)
    (h : tail m i = tail m j) : i=j := by
  unfold tail rot at h; split at h <;> split at h <;> omega

theorem tail_surjective (m j : Nat) (hj : j <= 2*m) :
    ∃ i, i <= 2*m ∧ tail m i = j := by
  by_cases hp : j % 2 = 0
  · refine ⟨m-j/2,by omega,?_⟩
    unfold tail rot; split <;> omega
  · refine ⟨2*m-(j-1)/2,by omega,?_⟩
    unfold tail rot; split <;> omega

theorem exact_sum (m i : Nat) (hi : i <= 2*m) :
    i + rot m i + tail m i = 3*m := by
  unfold tail rot; split <;> omega

theorem positive_wrap (m i : Nat) (hi : i <= 2*m) :
    tail m i = 2*m ↔ i = 0 := by
  unfold tail rot; split <;> omega

theorem negative_wrap (m i : Nat) (hi : i <= 2*m) :
    tail m i = 0 ↔ i=m := by
  unfold tail rot; split <;> omega

theorem wrap_generator (m : Nat) :
    Nat.gcd (3*m+1) (6*m+3) = 1 := by
  apply Nat.dvd_one.mp
  have h₁ := Nat.gcd_dvd_left (3*m+1) (6*m+3)
  have h₂ := Nat.gcd_dvd_right (3*m+1) (6*m+3)
  have h₃ : Nat.gcd (3*m+1) (6*m+3) ∣ 2*(3*m+1) := by
    simpa [Nat.mul_comm] using Nat.dvd_trans h₁ (Nat.dvd_mul_right (3*m+1) 2)
  have h₄ := Nat.dvd_sub h₂ h₃
  have h₅ : 6*m+3-2*(3*m+1)=1 := by omega
  rwa [h₅] at h₄

theorem wrap_difference_plus (m : Nat) : 2*m+1 + rot m 0 = 3*m+1 := by
  simp [rot]; omega

theorem wrap_difference_minus (m : Nat) : 2*m+1 + rot m m - m = 3*m+1 := by
  simp [rot]; omega

end Cichacz34

#print axioms Cichacz34.flexible_interval
#print axioms Cichacz34.good_count
#print axioms Cichacz34.opposite_distinct
#print axioms Cichacz34.sheet_triple_nodup
#print axioms Cichacz34.sheet_good_six
#print axioms Cichacz34.sheet_orbit_disjoint
#print axioms Cichacz34.rot_bounds
#print axioms Cichacz34.rot_injective
#print axioms Cichacz34.rot_surjective
#print axioms Cichacz34.middle_sum_bounds
#print axioms Cichacz34.tail_bounds
#print axioms Cichacz34.tail_injective
#print axioms Cichacz34.tail_surjective
#print axioms Cichacz34.exact_sum
#print axioms Cichacz34.positive_wrap
#print axioms Cichacz34.negative_wrap
#print axioms Cichacz34.wrap_generator
#print axioms Cichacz34.wrap_difference_plus
#print axioms Cichacz34.wrap_difference_minus
