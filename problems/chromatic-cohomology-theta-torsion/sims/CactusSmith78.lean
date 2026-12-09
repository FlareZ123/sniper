import Std

namespace CactusSmith78

abbrev Vec (n : Nat) := Fin n → Int

def mulVec {n : Nat} (m : Int) (x : Vec n) : Vec n := fun i => m * x i

def addVec {n : Nat} (x y : Vec n) : Vec n := fun i => x i + y i

def scaled {n : Nat} (m : Int) (L : Vec n → Prop) (v : Vec n) : Prop :=
  ∃ x, L x ∧ v = mulVec m x

def sumSet {n : Nat} (L K : Vec n → Prop) (v : Vec n) : Prop :=
  ∃ x y, L x ∧ K y ∧ v = addVec x y

-- Exact presentation-level identity mL + mK = m(L+K).
theorem scale_add {n : Nat} (m : Int) (L K : Vec n → Prop) (v : Vec n) :
    scaled m (sumSet L K) v ↔ sumSet (scaled m L) (scaled m K) v := by
  constructor
  · rintro ⟨w, ⟨x, y, hx, hy, rfl⟩, rfl⟩
    refine ⟨mulVec m x, mulVec m y, ⟨x, hx, rfl⟩, ⟨y, hy, rfl⟩, ?_⟩
    funext i
    exact Int.mul_add m (x i) (y i)
  · rintro ⟨a, b, ⟨x, hx, rfl⟩, ⟨y, hy, rfl⟩, rfl⟩
    refine ⟨addVec x y, ⟨x, y, hx, hy, rfl⟩, ?_⟩
    funext i
    exact (Int.mul_add m (x i) (y i)).symm

-- Scaling does not change preimages under multiplication by m.
theorem scaled_preimage {n : Nat} (m : Int) (hm : m ≠ 0)
    (L : Vec n → Prop) (x : Vec n) : scaled m L (mulVec m x) ↔ L x := by
  constructor
  · rintro ⟨y, hy, h⟩
    have he : x = y := by
      funext i
      have hh := congrFun h i
      exact (Int.eq_of_mul_eq_mul_left hm hh)
    simpa [he] using hy
  · intro hx
    exact ⟨x, hx, rfl⟩

-- A diagonal integer relation lattice, including zero diagonals (free slots).
def diagonal {n : Nat} (d : Vec n) (v : Vec n) : Prop :=
  ∀ i, ∃ z : Int, v i = d i * z

-- The actual coordinate relation lattice scales entry by entry.
theorem scale_diagonal {n : Nat} (m : Int) (d v : Vec n) :
    scaled m (diagonal d) v ↔ diagonal (mulVec m d) v := by
  constructor
  · rintro ⟨x, hx, rfl⟩ i
    obtain ⟨z, hz⟩ := hx i
    refine ⟨z, ?_⟩
    simp [mulVec, hz, Int.mul_assoc]
  · intro hv
    let z : Vec n := fun i => Classical.choose (hv i)
    let x : Vec n := fun i => d i * z i
    refine ⟨x, ?_, ?_⟩
    · intro i; exact ⟨z i, rfl⟩
    · funext i
      have hz := Classical.choose_spec (hv i)
      simpa [z, x, mulVec, Int.mul_assoc] using hz

-- Scaling preserves any divisibility chain, hence a Smith diagonal stays Smith.
theorem scale_dvd (m a b : Int) (h : a ∣ b) : m*a ∣ m*b := by
  obtain ⟨k, rfl⟩ := h
  exact ⟨k, by rw [Int.mul_assoc]⟩

theorem all_scaled_divisible (m a : Int) : m ∣ m*a := ⟨a, rfl⟩

-- For an interval [a,b], r(s,e) counts it precisely when a<=s<=e<=b.
def indicator (a b s e : Int) : Int := if a ≤ s ∧ e ≤ b then 1 else 0

-- Four-rank difference identifies exactly the start and end of an interval.
theorem interval_four_diff (a b s e : Int) :
    indicator a b s e - indicator a b (s-1) e -
      indicator a b s (e+1) + indicator a b (s-1) (e+1) =
        (if a = s ∧ b = e then 1 else 0) := by
  unfold indicator
  split <;> split <;> split <;> split <;> split <;> omega

-- The total number of nonzero Smith entries is the generator count minus free rank.
theorem inflation_unit_count (g f t u : Nat) (h : g = f + t + u) : g - f - t = u := by
  omega

#print axioms scale_add
#print axioms scaled_preimage
#print axioms scale_diagonal
#print axioms scale_dvd
#print axioms all_scaled_divisible
#print axioms interval_four_diff
#print axioms inflation_unit_count

end CactusSmith78
