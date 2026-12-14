import Std

/-! Four-dimensional Walsh-transform facts for the rank-nine terminal branch.
`Fin 16` is identified with the four-bit vectors in the usual binary encoding.
The transform here is the actual sixteen-point unnormalized Walsh transform,
not an assumed scalar consequence of it. -/
noncomputable section
namespace TerminalWalsh53

abbrev Point := Fin 16

def dotParity (a x : Point) : Bool :=
  ((a.val.testBit 0 && x.val.testBit 0) !=
    (a.val.testBit 1 && x.val.testBit 1)) !=
  ((a.val.testBit 2 && x.val.testBit 2) !=
    (a.val.testBit 3 && x.val.testBit 3))

def character (a x : Point) : Int := if dotParity a x then -1 else 1

def walsh (f : Point → Int) (a : Point) : Int :=
  ((List.finRange 16).map fun x => character a x * f x).sum

def oneNorm (f : Point → Int) : Nat :=
  ((List.finRange 16).map fun x => (f x).natAbs).sum

theorem character_mul_abs (a x : Point) (v : Int) :
    (character a x * v).natAbs = v.natAbs := by
  simp only [character]
  split <;> simp

theorem signed_sum_triangle (l : List Point) (a : Point) (f : Point → Int) :
    ((l.map fun x => character a x * f x).sum).natAbs ≤
      (l.map fun x => (f x).natAbs).sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    have hb := Int.natAbs_add_le (character a x * f x)
      ((xs.map fun y => character a y * f y).sum)
    rw [character_mul_abs] at hb
    omega

theorem walsh_triangle (f : Point → Int) (a : Point) :
    (walsh f a).natAbs ≤ oneNorm f :=
  signed_sum_triangle (List.finRange 16) a f

/-- A signed six-point column has one-norm six. Whenever its Walsh transform
is four times an integral column, every entry of that column is -1, 0, or 1.
The hypothesis `oneNorm k ≤ 6` also permits fewer than six nonzero entries. -/
theorem normalized_six_point_bound (k f : Point → Int)
    (hk : oneNorm k ≤ 6) (hf : ∀ a, walsh k a = 4 * f a) :
    ∀ a, -1 ≤ f a ∧ f a ≤ 1 := by
  intro a
  have ht := walsh_triangle k a
  rw [hf a] at ht
  have hp := Int.le_natAbs (a := 4 * f a)
  have hn := Int.le_natAbs (a := -(4 * f a))
  rw [Int.natAbs_neg] at hn
  omega

/-- The four standard basis vectors in binary encoding. -/
def unitPoint (i : Fin 4) : Point := #[1, 2, 4, 8][i.val]!

theorem character_zero (x : Point) : character 0 x = 1 := by
  simp [character, dotParity]

theorem character_unit : ∀ i : Fin 4, ∀ x : Point,
    character (unitPoint i) x = if x.val.testBit i.val then -1 else 1 := by decide

theorem unit_action (i : Fin 4) (x : Point) (z : Int) :
    character (unitPoint i) x * z = if x.val.testBit i.val then -z else z := by
  rw [character_unit]
  split <;> simp

def halfSum (f : Point → Int) (i : Fin 4) : Int :=
  ((List.finRange 16).map fun x => if x.val.testBit i.val then f x else 0).sum

theorem signed_half_identity (l : List Point) (f : Point → Int) (p : Point → Bool) :
    (l.map f).sum - (l.map fun x => if p x then -f x else f x).sum =
      2 * (l.map fun x => if p x then f x else 0).sum := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    cases h : p x <;> simp [h, List.map_cons, List.sum_cons] <;> omega

theorem walsh_hyperplane_difference (f : Point → Int) (i : Fin 4) :
    walsh f 0 - walsh f (unitPoint i) = 2 * halfSum f i := by
  simpa only [walsh, character_zero, Int.one_mul, unit_action, halfSum] using
    signed_half_identity (List.finRange 16) f (fun x => x.val.testBit i.val)

/-- Walsh divisibility by four forces even total and even coordinate-half sums. -/
theorem walsh_four_even_moments (f : Point → Int)
    (h : ∀ a, walsh f a % 4 = 0) :
    ((List.finRange 16).map f).sum % 2 = 0 ∧ ∀ i, halfSum f i % 2 = 0 := by
  constructor
  · have h0 := h 0
    simp only [walsh, character_zero, Int.one_mul] at h0
    change (List.map f (List.finRange 16)).sum % 4 = 0 at h0
    omega
  · intro i
    have h0 := h 0
    have hi := h (unitPoint i)
    have he := walsh_hyperplane_difference f i
    omega

/-- Literal odd support, retaining each of the sixteen points at most once. -/
def oddSupport (l : List Point) (f : Point → Int) : List Point :=
  l.filter fun x => f x % 2 == 1

/-- The coordinate of the XOR of all points in a list. -/
def xorBit (l : List Point) (i : Fin 4) : Bool :=
  l.foldr (fun x b => x.val.testBit i.val != b) false

theorem odd_support_count_parity (l : List Point) (f : Point → Int) :
    (l.map f).sum % 2 = ((oddSupport l f).length : Int) % 2 := by
  induction l with
  | nil => simp [oddSupport]
  | cons x xs ih =>
    by_cases h : f x % 2 = 1
    · simp [oddSupport, h, List.map_cons, List.sum_cons] at ih ⊢
      omega
    · have h0 : f x % 2 = 0 := by omega
      simp [oddSupport, h0, List.map_cons, List.sum_cons] at ih ⊢
      omega

theorem odd_support_bit_parity (l : List Point) (f : Point → Int) (i : Fin 4) :
    (l.map fun x => if x.val.testBit i.val then f x else 0).sum % 2 =
      if xorBit (oddSupport l f) i then 1 else 0 := by
  induction l with
  | nil => simp [oddSupport, xorBit]
  | cons x xs ih =>
    by_cases h : f x % 2 = 1
    · cases hb : x.val.testBit i.val <;>
        cases hx : xorBit (oddSupport xs f) i
      all_goals
        have hx' := hx
        simp only [xorBit, oddSupport] at hx'
        simp [oddSupport, xorBit, h, hb, hx', List.map_cons, List.sum_cons] at ih ⊢
        omega
    · have h0 : f x % 2 = 0 := by omega
      cases hb : x.val.testBit i.val <;>
        cases hx : xorBit (oddSupport xs f) i
      all_goals
        have hx' := hx
        simp only [xorBit, oddSupport] at hx'
        simp [oddSupport, xorBit, h0, hb, hx', List.map_cons, List.sum_cons] at ih ⊢
        omega

/-- The actual sixteen-point Walsh divisibility hypothesis implies the odd
support has even size and its four-bit vector XOR is zero. -/
theorem walsh_four_odd_support (f : Point → Int)
    (h : ∀ a, walsh f a % 4 = 0) :
    (oddSupport (List.finRange 16) f).length % 2 = 0 ∧
      ∀ i : Fin 4, xorBit (oddSupport (List.finRange 16) f) i = false := by
  obtain ⟨h0, hi⟩ := walsh_four_even_moments f h
  constructor
  · have hc := odd_support_count_parity (List.finRange 16) f
    omega
  · intro i
    have hc := odd_support_bit_parity (List.finRange 16) f i
    have hp := hi i
    change ((List.finRange 16).map fun x => if x.val.testBit i.val then f x else 0).sum % 2 = 0 at hp
    cases hx : xorBit (oddSupport (List.finRange 16) f) i
    · rfl
    · simp [hx] at hc
      exact False.elim ((by decide : (0 : Int) ≠ 1) (hp.symm.trans hc))

/-- Two four-bit points have zero XOR exactly when they coincide. -/
theorem xor_two_separates : ∀ a b : Point,
    (∀ i : Fin 4, xorBit [a,b] i = false) → a = b := by decide

theorem walsh_four_not_two_odd (f : Point → Int)
    (h : ∀ a, walsh f a % 4 = 0) :
    (oddSupport (List.finRange 16) f).length ≠ 2 := by
  have hn : (oddSupport (List.finRange 16) f).Nodup :=
    List.Pairwise.filter (fun x => f x % 2 == 1) (by decide)
  have hx := (walsh_four_odd_support f h).2
  intro hl
  cases hs : oddSupport (List.finRange 16) f with
  | nil => simp [hs] at hl
  | cons a xs =>
    cases xs with
    | nil => simp [hs] at hl
    | cons b ys =>
      have hy : ys = [] := List.eq_nil_of_length_eq_zero (by simp only [hs, List.length_cons] at hl; omega)
      subst ys
      have he : a = b := xor_two_separates a b (by simpa only [hs] using hx)
      subst b
      simp [hs] at hn

/-- Actual Walsh divisibility forces the odd support to be empty or have at
least four points. This proves the needed low-weight obstruction directly. -/
theorem walsh_four_odd_weight_gap (f : Point → Int)
    (h : ∀ a, walsh f a % 4 = 0) :
    (oddSupport (List.finRange 16) f).length = 0 ∨
      4 ≤ (oddSupport (List.finRange 16) f).length := by
  have hp := (walsh_four_odd_support f h).1
  have hn := walsh_four_not_two_odd f h
  omega

/-- The affine interpolation from the origin and four coordinate vectors. -/
def affineValue (f : Point → Int) (x : Point) : Int :=
  f 0 + (if x.val.testBit 0 then f 1 - f 0 else 0) +
    (if x.val.testBit 1 then f 2 - f 0 else 0) +
    (if x.val.testBit 2 then f 4 - f 0 else 0) +
    (if x.val.testBit 3 then f 8 - f 0 else 0)

/-- Integer Walsh coefficients extracting the affine interpolation defect. -/
def affineMultiplier (x a : Point) : Int :=
  (character x a - 1 + 2 *
    ((if x.val.testBit 0 && a.val.testBit 0 then 1 else 0) +
     (if x.val.testBit 1 && a.val.testBit 1 then 1 else 0) +
     (if x.val.testBit 2 && a.val.testBit 2 then 1 else 0) +
     (if x.val.testBit 3 && a.val.testBit 3 then 1 else 0))) / 4

theorem points_explicit : List.finRange 16 =
    ([0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15] : List Point) := by decide

theorem point_cases : ∀ x : Point, x = 0 ∨ x = 1 ∨ x = 2 ∨ x = 3 ∨
    x = 4 ∨ x = 5 ∨ x = 6 ∨ x = 7 ∨ x = 8 ∨ x = 9 ∨ x = 10 ∨
    x = 11 ∨ x = 12 ∨ x = 13 ∨ x = 14 ∨ x = 15 := by decide

@[simp] private theorem point_value_0 : (0 : Point).val = 0 := rfl
@[simp] private theorem point_value_1 : (1 : Point).val = 1 := rfl
@[simp] private theorem point_value_2 : (2 : Point).val = 2 := rfl
@[simp] private theorem point_value_3 : (3 : Point).val = 3 := rfl
@[simp] private theorem point_value_4 : (4 : Point).val = 4 := rfl
@[simp] private theorem point_value_5 : (5 : Point).val = 5 := rfl
@[simp] private theorem point_value_6 : (6 : Point).val = 6 := rfl
@[simp] private theorem point_value_7 : (7 : Point).val = 7 := rfl
@[simp] private theorem point_value_8 : (8 : Point).val = 8 := rfl
@[simp] private theorem point_value_9 : (9 : Point).val = 9 := rfl
@[simp] private theorem point_value_10 : (10 : Point).val = 10 := rfl
@[simp] private theorem point_value_11 : (11 : Point).val = 11 := rfl
@[simp] private theorem point_value_12 : (12 : Point).val = 12 := rfl
@[simp] private theorem point_value_13 : (13 : Point).val = 13 := rfl
@[simp] private theorem point_value_14 : (14 : Point).val = 14 := rfl
@[simp] private theorem point_value_15 : (15 : Point).val = 15 := rfl

set_option maxRecDepth 10000 in
set_option maxHeartbeats 4000000 in
theorem affine_walsh_identity (f : Point → Int) (x : Point) :
    4 * (f x - affineValue f x) =
      ((List.finRange 16).map fun a => affineMultiplier x a * walsh f a).sum := by
  rcases point_cases x with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
    rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [walsh, affineValue, affineMultiplier, character, dotParity,
      points_explicit, Nat.testBit] <;> omega

theorem sum_multiple_eight (l : List Point) (f : Point → Int)
    (h : ∀ x ∈ l, f x % 8 = 0) : (l.map f).sum % 8 = 0 := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons, List.sum_cons]
    rw [Int.add_emod, hx, hs]
    decide

/-- Eight-divisibility of the literal Walsh transform forces the coefficient
parity to be the affine interpolation from five actual function values. -/
theorem walsh_eight_affine_parity (f : Point → Int)
    (h : ∀ a, walsh f a % 8 = 0) (x : Point) :
    f x % 2 = affineValue f x % 2 := by
  have hs : ((List.finRange 16).map fun a => affineMultiplier x a * walsh f a).sum % 8 = 0 :=
    sum_multiple_eight _ _ (by
      intro a _
      rw [Int.mul_emod, h a]
      simp)
  have hi := affine_walsh_identity f x
  omega

def parityBit (z : Int) : Fin 2 := ⟨(z % 2).toNat, by omega⟩

theorem parityBit_cast (z : Int) : ((parityBit z).val : Int) = z % 2 := by
  simp only [parityBit]
  omega

def smallAffineValue (c b0 b1 b2 b3 : Fin 2) (x : Point) : Int :=
  c.val + (if x.val.testBit 0 then b0.val else 0) +
    (if x.val.testBit 1 then b1.val else 0) +
    (if x.val.testBit 2 then b2.val else 0) +
    (if x.val.testBit 3 then b3.val else 0)

/-- All 32 affine Boolean truth tables on four variables, evaluated on all
sixteen points. The weight is zero, eight, or sixteen. -/
theorem affine_truth_table : ∀ c b0 b1 b2 b3 : Fin 2,
    let w := ((List.finRange 16).filter fun x =>
      smallAffineValue c b0 b1 b2 b3 x % 2 == 1).length
    w = 0 ∨ w = 8 ∨ w = 16 := by decide

theorem affineValue_mod_two (f : Point → Int) (x : Point) :
    affineValue f x % 2 =
      smallAffineValue (parityBit (f 0)) (parityBit (f 1 - f 0))
        (parityBit (f 2 - f 0)) (parityBit (f 4 - f 0))
        (parityBit (f 8 - f 0)) x % 2 := by
  have h0 := parityBit_cast (f 0)
  have h1 := parityBit_cast (f 1 - f 0)
  have h2 := parityBit_cast (f 2 - f 0)
  have h4 := parityBit_cast (f 4 - f 0)
  have h8 := parityBit_cast (f 8 - f 0)
  unfold affineValue smallAffineValue
  cases hx0 : x.val.testBit 0 <;> cases hx1 : x.val.testBit 1 <;>
    cases hx2 : x.val.testBit 2 <;> cases hx3 : x.val.testBit 3 <;>
    simp <;> omega

/-- The nonzero odd support of a function whose literal four-dimensional
Walsh transform is divisible by eight has at least eight points. -/
theorem walsh_eight_odd_weight_gap (f : Point → Int)
    (h : ∀ a, walsh f a % 8 = 0) :
    (oddSupport (List.finRange 16) f).length = 0 ∨
      8 ≤ (oddSupport (List.finRange 16) f).length := by
  let c := parityBit (f 0)
  let b0 := parityBit (f 1 - f 0)
  let b1 := parityBit (f 2 - f 0)
  let b2 := parityBit (f 4 - f 0)
  let b3 := parityBit (f 8 - f 0)
  have hp : ∀ x, f x % 2 = smallAffineValue c b0 b1 b2 b3 x % 2 := by
    intro x
    exact (walsh_eight_affine_parity f h x).trans (affineValue_mod_two f x)
  have hs : oddSupport (List.finRange 16) f =
      (List.finRange 16).filter (fun x => smallAffineValue c b0 b1 b2 b3 x % 2 == 1) := by
    unfold oddSupport
    congr 1
    funext x
    rw [hp x]
  rw [hs]
  have ht := affine_truth_table c b0 b1 b2 b3
  dsimp only at ht
  omega

#print axioms normalized_six_point_bound
#print axioms walsh_four_odd_support
#print axioms walsh_four_odd_weight_gap
#print axioms affine_truth_table
#print axioms walsh_eight_affine_parity
#print axioms walsh_eight_odd_weight_gap
end TerminalWalsh53
