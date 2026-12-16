import Lean

namespace UniformIitaka108

/-- The three possible signs of integer-valued defining forms. -/
def sameSign (a b : Int) : Prop :=
  (a = 0 ∧ b = 0) ∨ (0 < a ∧ 0 < b) ∨ (a < 0 ∧ b < 0)

/-- If the anchor lies in the same sign cell, subtracting it after a
    sufficiently large dilation leaves the point in that cell. -/
theorem sign_domination (a b n : Int)
    (hab : sameSign a b) (hn : 0 < n)
    (hb : -n < b ∧ b < n) : sameSign a (n*a-b) := by
  rcases hab with h | h | h
  · left
    rcases h with ⟨ha,hb0⟩
    simp [ha,hb0]
  · right; left
    have h1 : (1:Int) ≤ a := by omega
    have h2 := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt hn)
    rw [Int.mul_one] at h2
    exact ⟨h.1, by omega⟩
  · right; right
    have h1 : a ≤ (-1:Int) := by omega
    have h2 := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt hn)
    rw [Int.mul_neg,Int.mul_one] at h2
    exact ⟨h.1, by omega⟩

/-- A finite family of integer offsets admits a strict common bound. -/
theorem finite_offset_bound (xs : List Int) :
    ∃ n : Nat, 0 < n ∧ ∀ x ∈ xs, -(n:Int) < x ∧ x < n := by
  induction xs with
  | nil => exact ⟨1,by omega,by simp⟩
  | cons a xs ih =>
    rcases ih with ⟨n,hn,hxs⟩
    let m := n + a.natAbs + 1
    refine ⟨m,by dsimp [m]; omega,?_⟩
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hx
    · dsimp [m]; omega
    · have h := hxs x hx
      dsimp [m]; omega

/-- The exact affine-form sign stabilizes uniformly along a ray. -/
theorem affine_sign_stability (a b n : Int) (hn : 0 < n)
    (hb : -n < b ∧ b < n) :
    sameSign (if a = 0 then b else a) (n*a+b) := by
  by_cases ha : a = 0
  · simp [ha, sameSign]
    omega
  · simp only [ite_eq_right ha]
    have hb' : sameSign a (n*a-(-b)) := by
      by_cases hp : 0 < a
      · have h1 : (1:Int) ≤ a := by omega
        have h2 := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt hn)
        rw [Int.mul_one] at h2
        exact Or.inr (Or.inl ⟨hp,by omega⟩)
      · have h1 : a ≤ (-1:Int) := by omega
        have h2 := Int.mul_le_mul_of_nonneg_left h1 (Int.le_of_lt hn)
        rw [Int.mul_neg,Int.mul_one] at h2
        exact Or.inr (Or.inr ⟨by omega,by omega⟩)
    simpa using hb'

/-- Every sufficiently large degree can use one large saturated block and
    one of a bounded set of effective remainder degrees. -/
theorem late_degree_decompose (m q N : Nat) (hm : 0 < m)
    (hq : m*(N+2) ≤ q) :
    ∃ n r : Nat, N ≤ n ∧ m ≤ r ∧ r < 2*m ∧ q = m*n+r := by
  have hd : N+2 ≤ q/m := (Nat.le_div_iff_mul_le hm).2 (by simpa [Nat.mul_comm] using hq)
  have he := Nat.div_add_mod q m
  have hf := Nat.mod_lt q hm
  refine ⟨q/m-1,q%m+m,by omega,by omega,by omega,?_⟩
  rw [Nat.mul_sub, Nat.mul_one]
  have hge : m ≤ m*(q/m) := by
    have h := Nat.mul_le_mul_left m (show 1 ≤ q/m by omega)
    simpa using h
  omega

/-- Abstract multiplication by a nonzero section transports all ratios.
    Here `R q x` says that a field element is in the ratio field of
    degree `q`; the actual geometric transport is a hypothesis. -/
theorem uniform_ratio_transport {F : Type} (R : Nat → F → Prop)
    (Full : F → Prop) (m N : Nat) (hm : 0 < m)
    (all_subset : ∀ q x, R q x → Full x)
    (anchor : ∀ n, N ≤ n → ∀ x, Full x → R (m*n) x)
    (effective : Nat → Prop)
    (tail : ∀ r, m ≤ r → effective r)
    (transport : ∀ q r, effective r → ∀ x, R q x → R (q+r) x)
    (q : Nat) (hq : m*(N+2) ≤ q) : ∀ x, R q x ↔ Full x := by
  obtain ⟨n,r,hn,hr,_,hdecomp⟩ := late_degree_decompose m q N hm hq
  intro x
  constructor
  · exact all_subset q x
  · intro hx
    rw [hdecomp]
    exact transport (m*n) r (tail r hr) x (anchor n hn x hx)

#print axioms sign_domination
#print axioms finite_offset_bound
#print axioms affine_sign_stability
#print axioms late_degree_decompose
#print axioms uniform_ratio_transport

end UniformIitaka108
