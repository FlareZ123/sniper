import Std

/-! Independent rank-support and boundary arithmetic for the KW tangent-cone
    Betti formula. This is not a formalization of the ring or its Tor groups.
    Bool-valued subsets encode Koszul wedge supports; multiplication by a
    signed unit is represented by a rowwise injective map on coefficients. -/
namespace KWBetti39

abbrev Wedge (m : Nat) := Fin m → Bool

def erase {m : Nat} (i : Fin m) (I : Wedge m) : Wedge m :=
  fun j => if j = i then false else I j

def insert {m : Nat} (i : Fin m) (I : Wedge m) : Wedge m :=
  fun j => if j = i then true else I j

def NonemptyWedge {m : Nat} (I : Wedge m) : Prop := ∃ i, I i = true

theorem erase_at {m : Nat} (i : Fin m) (I : Wedge m) :
    erase i I i = false := by simp [erase]

theorem reconstruct {m : Nat} (i : Fin m) (I : Wedge m)
    (hi : I i = true) : insert i (erase i I) = I := by
  funext j
  by_cases h : j = i
  · subst j; simp [insert, hi]
  · simp [insert, erase, h]

theorem reconstruct_unique {m : Nat} (i : Fin m) (I J : Wedge m)
    (hi : I i = true) (hj : J i = true) (h : erase i I = erase i J) :
    I = J := by
  calc
    I = insert i (erase i I) := (reconstruct i I hi).symm
    _ = insert i (erase i J) := congrArg (insert i) h
    _ = J := reconstruct i J hj

/-- The nonzero support rows of distinct source wedges do not overlap. -/
theorem disjoint_support {m : Nat} (I J : Wedge m) (hne : I ≠ J)
    (i : Fin m) (hi : I i = true) (hj : J i = true) :
    erase i I ≠ erase i J := by
  intro h; exact hne (reconstruct_unique i I J hi hj h)

/-- For arbitrary coefficients, a row is occupied by exactly one wedge;
    rowSign can be either multiplication by +1 or by -1 over any field,
    and can in fact be any injective function. -/
def connectingZero {m : Nat} {K : Type} [Zero K]
    (rowSign : Fin m → Wedge m → K → K) (c : Wedge m → K)
    (i : Fin m) (J : Wedge m) : K :=
  if J i then 0 else rowSign i J (c (insert i J))

/-- All nonempty wedge coefficients are recovered from their image. This
    is the exact injectivity assertion for the H_0 connecting map after
    restricting to nonempty source wedges; collisions of weight/degree
    do not change it, and characteristic two is included. -/
theorem connectingZero_injective_nonempty {m : Nat} {K : Type} [Zero K]
    (rowSign : Fin m → Wedge m → K → K)
    (hs : ∀ i J a b, rowSign i J a = rowSign i J b → a = b)
    (c c' : Wedge m → K)
    (h : ∀ i J, connectingZero rowSign c i J = connectingZero rowSign c' i J)
    (I : Wedge m) (hn : NonemptyWedge I) : c I = c' I := by
  obtain ⟨i, hi⟩ := hn
  have hh := h i (erase i I)
  simp only [connectingZero, erase_at, Bool.false_eq_true, ite_false,
    reconstruct i I hi] at hh
  exact hs i (erase i I) _ _ hh

/-- The exceptional H_1 connecting map uses only the first extra variable.
    Its wedge coordinate also uniquely recovers the source. -/
theorem connectingOne_injective {m : Nat} {K : Type}
    (i : Fin m) (rowSign : Wedge m → K → K)
    (hs : ∀ J a b, rowSign J a = rowSign J b → a = b)
    (c c' : Wedge m → K)
    (h : ∀ J, J i = false → rowSign J (c (insert i J)) = rowSign J (c' (insert i J)))
    (I : Wedge m) (hi : I i = true) : c I = c' I := by
  have hh := h (erase i I) (erase_at i I)
  rw [reconstruct i I hi] at hh
  exact hs (erase i I) _ _ hh

/-- The horizontal H_1 source can contribute only in the even half case.
    The two lower half bounds and the wrap threshold force equality. -/
theorem half_wrap {p b R : Nat} (hb : p ≤ 2*b) (hR : p ≤ 2*R) :
    p ≤ b+R ∧ (b+R = p → b = R ∧ p = 2*b) := by omega

theorem strictly_above_half_wrap {p b R : Nat} (hb : p ≤ 2*b)
    (hR : p ≤ 2*R) (hne : b ≠ R ∨ p ≠ 2*b) :
    p < b+R := by omega

/-- Equal-d link relation at the half boundary: the remaining V exponent
    at the second generator equals its wrap exponent and is positive. -/
theorem equal_link_wrap {p R b1 b2 s : Nat}
    (hp : p = 2*R) (hb : b1 = R) (hs : b2 = b1+s)
    (_hpos : 0 < s) (hcap : b2 < p) :
    0 < R-s ∧ s < R ∧ R-s = p-b2 := by omega

/-- The even-q half-coordinate admits all three signs of d. -/
def d (p x y : Int) : Int := x+1-(p-y)

theorem q_even_positive : d 5 4 1 = 1 := by decide

theorem q_even_zero : d 7 4 2 = 0 := by decide

theorem q_even_negative : d 9 5 1 = -2 := by decide

/-- Explicit strict minimal boundary examples: h is outside the two-base
    semigroup. The displayed third generator belongs to the strict upper
    two-generator semigroup, since it is a multiple of q/2. -/
theorem zero_case_gap : ¬ ∃ a b : Nat, 7*a+8*b = 12 := by omega

theorem negative_case_gap : ¬ ∃ a b : Nat, 9*a+10*b = 35 := by omega

theorem zero_case_upper : 12 = 3*(8/2 : Nat) := by decide

theorem negative_case_upper : 35 = 7*(10/2 : Nat) := by decide

theorem zero_case_minimal : 7 < 8 ∧ 8 < 12 ∧ ¬ ∃ a : Nat, 7*a = 8 := by omega

theorem negative_case_minimal : 9 < 10 ∧ 10 < 35 ∧ ¬ ∃ a : Nat, 9*a = 10 := by omega

#print axioms KWBetti39.reconstruct
#print axioms KWBetti39.disjoint_support
#print axioms KWBetti39.connectingZero_injective_nonempty
#print axioms KWBetti39.connectingOne_injective
#print axioms KWBetti39.half_wrap
#print axioms KWBetti39.strictly_above_half_wrap
#print axioms KWBetti39.equal_link_wrap
#print axioms KWBetti39.q_even_positive
#print axioms KWBetti39.q_even_zero
#print axioms KWBetti39.q_even_negative
#print axioms KWBetti39.zero_case_gap
#print axioms KWBetti39.negative_case_gap
#print axioms KWBetti39.zero_case_upper
#print axioms KWBetti39.negative_case_upper
#print axioms KWBetti39.zero_case_minimal
#print axioms KWBetti39.negative_case_minimal
end KWBetti39
