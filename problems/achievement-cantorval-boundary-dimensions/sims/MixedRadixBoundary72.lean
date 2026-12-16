import Std

namespace MixedRadixBoundary72

-- The digit set of one odd atom a and binary even weights with sum b-2.
def Digit (b a d : Int) : Prop :=
  (0 <= d ∧ d <= b-2 ∧ d % 2 = 0) ∨
  (a <= d ∧ d <= a+b-2 ∧ d % 2 = 1)

structure Params (b a : Int) : Prop where
  hb : 4 <= b
  ha : 3 <= a
  hab : a <= b-1
  hbe : b % 2 = 0
  hao : a % 2 = 1

theorem residue_exists (b a r : Int) (p : Params b a)
    (hr : 0 <= r ∧ r < b) :
    ∃ d, Digit b a d ∧ (d = r ∨ d = r+b) := by
  obtain ⟨hb,ha,hab,hbe,hao⟩ := p
  by_cases h : r % 2 = 0
  · exact ⟨r, Or.inl (by omega), Or.inl rfl⟩
  · by_cases h' : a <= r
    · exact ⟨r,Or.inr (by omega),Or.inl rfl⟩
    · exact ⟨r+b,Or.inr (by omega),Or.inr rfl⟩

theorem digit_bounds (b a d : Int) (p : Params b a) (h : Digit b a d) :
    0 <= d ∧ d <= b+a-2 := by
  obtain ⟨hb,ha,hab,hbe,hao⟩ := p
  rcases h with h | h <;> omega

theorem no_difference_b (b a d e : Int) (p : Params b a)
    (hd : Digit b a d) (he : Digit b a e) : e-d ≠ b := by
  obtain ⟨hb,ha,hab,hbe,hao⟩ := p
  rcases hd with hd | hd <;> rcases he with he | he <;> omega

-- Because both scaled tail coordinates are in [0,2), the integer
-- difference of digits in a unit-translate intersection is one of b-1,b,b+1.
theorem carry_cases (b a d e t : Int) (p : Params b a)
    (hd : Digit b a d) (he : Digit b a e)
    (ht : -2 < t ∧ t < 2) (h : e-d=b+t) :
    t = -1 ∨ t = 1 := by
  have h0 := no_difference_b b a d e p hd he
  omega

theorem lower_carry (b a d e : Int) (p : Params b a)
    (hd : Digit b a d) (he : Digit b a e) (h : e-d=b-1) :
    0 <= d ∧ d <= a-1 ∧ d % 2=0 := by
  obtain ⟨hb,ha,hab,hbe,hao⟩ := p
  rcases hd with hd | hd <;> rcases he with he | he <;> omega

theorem upper_carry (b a d e : Int) (p : Params b a)
    (hd : Digit b a d) (he : Digit b a e) (h : e-d=b+1) :
    0 <= d+1 ∧ d+1 <= a-1 ∧ (d+1) % 2=1 := by
  obtain ⟨hb,ha,hab,hbe,hao⟩ := p
  rcases hd with hd | hd <;> rcases he with he | he <;> omega

-- The exact set of possible initial digits of the lower intersection
-- E intersect (E-1) is the consecutive interval 0,...,a-1.
theorem boundary_digit_iff (b a h : Int) (p : Params b a) :
    (∃ d e, Digit b a d ∧ Digit b a e ∧
      ((e-d=b-1 ∧ h=d) ∨ (e-d=b+1 ∧ h=d+1))) ↔
    0 <= h ∧ h <= a-1 := by
  constructor
  · rintro ⟨d,e,hd,he,hh|hh⟩
    · obtain ⟨_,_,_⟩ := lower_carry b a d e p hd he hh.1
      omega
    · obtain ⟨_,_,_⟩ := upper_carry b a d e p hd he hh.1
      omega
  · intro hh
    obtain ⟨hb,ha,hab,hbe,hao⟩ := p
    by_cases hEven : h % 2 = 0
    · exact ⟨h,h+b-1,Or.inl (by omega),Or.inr (by omega),Or.inl (by omega)⟩
    · exact ⟨h-1,h+b,Or.inl (by omega),Or.inr (by omega),Or.inr (by omega)⟩

-- Distinct integer prefix hull starts with normalized tail diameter <1
-- do not meet. This is the exact separation used for the Moran set.
theorem separated_hulls (p q x y : Int) (h : p < q)
    (hx : p <= x ∧ x < p+1) (hy : q <= y ∧ y < q+1) : x < y := by
  omega

-- Exact membership of the binary even subsum block.
def subsum : List Nat → Nat → Prop
  | [], x => x = 0
  | w :: ws, x => subsum ws x ∨ ∃ y, subsum ws y ∧ x=w+y

def evenWeights : Nat → List Nat
  | 0 => []
  | n+1 => 2^(n+1) :: evenWeights n

theorem even_subsum_iff (n x : Nat) :
    subsum (evenWeights n) x ↔ x % 2 = 0 ∧ x < 2^(n+1) := by
  induction n generalizing x with
  | zero => simp [evenWeights,subsum]; omega
  | succ n ih =>
    simp only [evenWeights,subsum]
    rw [Nat.pow_succ (2 : Nat) (n+1)]
    constructor
    · intro h
      rcases h with h | ⟨y,hy,he⟩
      · have := (ih x).1 h
        omega
      · have hh := (ih y).1 hy
        have hp : (2^(n+1) : Nat) % 2 = 0 := by
          rw [Nat.pow_succ]
          omega
        omega
    · intro h
      by_cases hlt : x < 2^(n+1)
      · exact Or.inl ((ih x).2 ⟨h.1,hlt⟩)
      · right
        have hp : (2^(n+1) : Nat) % 2 = 0 := by
          rw [Nat.pow_succ]
          omega
        refine ⟨x-2^(n+1),(ih _).2 (by omega),by omega⟩

-- Adding one odd atom a gives exactly the two digit parity classes.
theorem block_subsum_iff (n a x : Nat) (ha : a % 2 = 1) :
    subsum (a :: evenWeights n) x ↔
      (x % 2 = 0 ∧ x < 2^(n+1)) ∨
      (a <= x ∧ x % 2 = 1 ∧ x < a+2^(n+1)) := by
  simp only [subsum,even_subsum_iff]
  constructor
  · rintro (h|⟨y,hy,he⟩)
    · exact Or.inl h
    · exact Or.inr (by omega)
  · rintro (h|h)
    · exact Or.inl h
    · exact Or.inr ⟨x-a,by omega,by omega⟩

end MixedRadixBoundary72

#print axioms MixedRadixBoundary72.residue_exists
#print axioms MixedRadixBoundary72.digit_bounds
#print axioms MixedRadixBoundary72.no_difference_b
#print axioms MixedRadixBoundary72.carry_cases
#print axioms MixedRadixBoundary72.lower_carry
#print axioms MixedRadixBoundary72.upper_carry
#print axioms MixedRadixBoundary72.boundary_digit_iff
#print axioms MixedRadixBoundary72.separated_hulls
#print axioms MixedRadixBoundary72.even_subsum_iff
#print axioms MixedRadixBoundary72.block_subsum_iff
