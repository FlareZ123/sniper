import Std
namespace MixedCyclicSpectrum83

theorem lcm_lift (g b l : Nat) (h : b ∣ g) :
    Nat.lcm g (Nat.lcm b l) = Nat.lcm g l := by
  rw [← Nat.lcm_assoc, Nat.lcm_eq_left h]

-- Exact number of subsets meeting the marked positions, by splitting at the head.
def hits : List Bool → Int
  | [] => 0
  | true :: xs => 2 ^ xs.length + hits xs
  | false :: xs => 2 * hits xs

def inactive : List Bool → Nat
  | [] => 0
  | true :: xs => inactive xs
  | false :: xs => 1 + inactive xs

theorem hit_count (xs : List Bool) :
    hits xs = (2 : Int)^xs.length - 2^(inactive xs) := by
  induction xs with
  | nil => simp [hits, inactive]
  | cons b xs ih =>
    cases b <;> simp [hits, inactive, ih, Int.pow_succ, Nat.add_comm] <;> omega

theorem power_parity (n : Nat) :
    (2 : Int)^n % 2 = if n = 0 then 1 else 0 := by
  cases n with
  | zero => decide
  | succ n =>
    rw [Int.pow_succ, Int.mul_emod]
    simp

theorem hit_parity (xs : List Bool) (h : xs ≠ []) :
    hits xs % 2 = if inactive xs = 0 then 1 else 0 := by
  have hn : xs.length ≠ 0 := by
    intro he
    exact h (List.length_eq_zero_iff.mp he)
  rw [hit_count, Int.sub_emod, power_parity, power_parity]
  by_cases hi : inactive xs = 0 <;> simp [hi, hn] <;> decide

theorem inactive_zero (xs : List Bool) :
    inactive xs = 0 ↔ ∀ b ∈ xs, b = true := by
  induction xs with
  | nil => simp [inactive]
  | cons b xs ih =>
    cases b <;> simp [inactive, ih]

-- Weighted sign selection: a whole interval of at least L choices modulo L
-- suffices when 2w is a unit. The integer j counts the negative signs.
theorem sign_cancel (L w t other a b : Int)
    (hL : 0 < L) (ht : L-1 ≤ t)
    (hu : 2*w*a = 1+L*b) :
    ∃ j : Int, 0 ≤ j ∧ j ≤ t ∧
      L ∣ other+w*(t-2*j) := by
  let z := other+w*t
  let j := (a*z)%L
  have hj : 0 ≤ j := Int.emod_nonneg _ (by omega)
  have hj' : j < L := Int.emod_lt_of_pos _ hL
  refine ⟨j,hj,by omega,?_⟩
  have he : a*z = L*((a*z)/L)+j := (Int.mul_ediv_add_emod _ _).symm
  refine ⟨2*w*((a*z)/L)-b*z,?_⟩
  have h1 : 2*w*(a*z) = (1+L*b)*z := by
    rw [← Int.mul_assoc, hu]
  have h2 : 2*w*(a*z) = 2*w*(L*((a*z)/L)+j) := congrArg (fun u : Int => 2*w*u) he
  dsimp [z] at *
  grind

-- Uniform lift-count factors can be pulled outside the weighted sum.
theorem fiber_factor (L m : Int) (xs : List Int)
    (h : L ∣ xs.sum) : L ∣ (xs.map (m * ·)).sum := by
  have he : (xs.map (m * ·)).sum = m*xs.sum := by
    clear h
    induction xs with
    | nil => simp
    | cons x xs ih => simp [ih, Int.mul_add]
  rw [he]
  obtain ⟨y,hy⟩ := h
  exact ⟨m*y, by rw [hy]; grind⟩

#print axioms lcm_lift
#print axioms hit_count
#print axioms power_parity
#print axioms hit_parity
#print axioms inactive_zero
#print axioms sign_cancel
#print axioms fiber_factor

end MixedCyclicSpectrum83
