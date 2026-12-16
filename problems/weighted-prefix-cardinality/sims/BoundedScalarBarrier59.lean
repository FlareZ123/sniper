import Std
namespace BoundedScalarBarrier59

/-- The numerator at 2/3 with denominator 3^k, reading coefficients
    from highest to lowest degree. -/
def numerator : Nat → List Int → Int
  | 0, a::_ => a
  | k+1, a::as => 3 * numerator k as + a * 2^(k+1)
  | _, [] => 0

theorem pow2_mod3 (i : Nat) : (2:Int)^i % 3 = 1 ∨ (2:Int)^i % 3 = 2 := by
  induction i with
  | zero => decide
  | succ i ih =>
    rw [Int.pow_succ, Int.mul_emod]
    rcases ih with h|h <;> rw [h] <;> decide

theorem digit_division (i : Nat) (t : Int) :
    ∃ a q : Int, -1 ≤ a ∧ a ≤ 1 ∧ t = 3*q+a*2^i := by
  let b : Int := 2^i
  have hb : b % 3 = 1 ∨ b % 3 = 2 := pow2_mod3 i
  have ht : t%3=0 ∨ t%3=1 ∨ t%3=2 := by omega
  have choose (a : Int) (ha : -1 ≤ a ∧ a ≤ 1) (hm : (t-a*b)%3=0) :
      ∃ a q : Int, -1 ≤ a ∧ a ≤ 1 ∧ t=3*q+a*b := by
    refine ⟨a,(t-a*b)/3,ha.1,ha.2,?_⟩
    omega
  change ∃ a q : Int, -1 ≤ a ∧ a ≤ 1 ∧ t=3*q+a*b
  rcases ht with h|h|h
  · apply choose 0 (by decide)
    simpa using h
  · rcases hb with g|g
    · apply choose 1 (by decide)
      simp [Int.sub_emod, h, g]
    · apply choose (-1) (by decide)
      simp only [Int.neg_mul, Int.one_mul]
      omega
  · rcases hb with g|g
    · apply choose (-1) (by decide)
      simp only [Int.neg_mul, Int.one_mul]
      omega
    · apply choose 1 (by decide)
      simp [Int.sub_emod, h, g]

/-- Mixed-radix balanced digits exist for all numerators in the specified
    symmetric interval. The bound is preserved at every descent. -/
theorem balanced_expansion (k : Nat) (t : Int)
    (hl : -(2:Int)^(k+1) < t) (hu : t < (2:Int)^(k+1)) :
    ∃ ds : List Int, ds.length = k+1 ∧
      (∀ a ∈ ds, -1 ≤ a ∧ a ≤ 1) ∧ numerator k ds = t := by
  induction k generalizing t with
  | zero =>
    refine ⟨[t],rfl,?_,rfl⟩
    simp at hl hu
    intro a ha
    simp at ha
    subst a
    omega
  | succ k ih =>
    obtain ⟨a,q,hal,hau,he⟩ := digit_division (k+1) t
    have hl' : -(2:Int)^(k+1) < q := by
      rw [Int.pow_succ (2:Int) (k+1)] at hl
      have h : a=-1 ∨ a=0 ∨ a=1 := by omega
      rcases h with h|h|h <;> rw [h] at he <;> simp at he <;> omega
    have hu' : q < (2:Int)^(k+1) := by
      rw [Int.pow_succ (2:Int) (k+1)] at hu
      have h : a=-1 ∨ a=0 ∨ a=1 := by omega
      rcases h with h|h|h <;> rw [h] at he <;> simp at he <;> omega
    obtain ⟨ds,hlen,hmem,hn⟩ := ih q hl' hu'
    refine ⟨a::ds, by simp [hlen], ?_, ?_⟩
    · intro b hb
      simp at hb
      rcases hb with rfl|hb
      · exact ⟨hal,hau⟩
      · exact hmem b hb
    · simp [numerator,hn,he]

theorem marker_lower (e k L M : Nat)
    (h : 2^(e+2*k+1+L) ≤ M*(3*2^e*2^L)) : 2^(2*k+1) ≤ 3*M := by
  have hpos : 0 < 2^e * 2^L := by exact Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))
  have hh : (2^e*2^L)*2^(2*k+1) ≤ (2^e*2^L)*(3*M) := by
    calc
      _ = 2^(e+2*k+1+L) := by simp [Nat.pow_add, Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm]
      _ ≤ M*(3*2^e*2^L) := h
      _ = _ := by simp [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm]
  exact Nat.le_of_mul_le_mul_left hh hpos

#print axioms digit_division
#print axioms balanced_expansion
#print axioms marker_lower
end BoundedScalarBarrier59
