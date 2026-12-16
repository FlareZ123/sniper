import Std

/-! Finite algebraic core of the affine-code local concentration argument.
    No mathlib dependency. The analytic Fourier integral and matroid base packing
    are in the accompanying manuscript, not assumed in these kernel statements. -/
namespace AffineParity116

-- Use literal Boolean words; the sum is in F2.
def xorSum : List Bool → Bool
  | [] => false
  | b::bs => b ^^ xorSum bs

theorem xorSum_split (xs : List α) (f g : α → Bool) :
    xorSum (xs.map (fun x => f x ^^ g x)) =
      (xorSum (xs.map f) ^^ xorSum (xs.map g)) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons, xorSum, ih]
    cases f x <;> cases g x <;> cases xorSum (xs.map f) <;>
      cases xorSum (xs.map g) <;> decide

def chooseProfile (b : Bool) (p0 p1 : Fin l → Bool) : Fin l → Bool :=
  if b then p1 else p0

theorem chooseProfile_affine (b : Bool) (p0 p1 : Fin l → Bool) (j : Fin l) :
    chooseProfile b p0 p1 j = (p0 j ^^ (b && (p0 j ^^ p1 j))) := by
  unfold chooseProfile
  cases b <;> simp only [Bool.false_eq_true, ite_false, ite_true] <;> cases p0 j <;> cases p1 j <;> rfl

-- The literal outside degree parity given the fixed contributions and cross profiles.
def outsideParity (base : Fin l → Bool) (p0 p1 : Fin n → Fin l → Bool)
    (bits : Fin n → Bool) (j : Fin l) : Bool :=
  base j ^^ xorSum ((List.finRange n).map (fun i => chooseProfile (bits i) (p0 i) (p1 i) j))

def affineOutside (base : Fin l → Bool) (p0 p1 : Fin n → Fin l → Bool)
    (bits : Fin n → Bool) (j : Fin l) : Bool :=
  (base j ^^ xorSum ((List.finRange n).map (fun i => p0 i j))) ^^
    xorSum ((List.finRange n).map (fun i => bits i && (p0 i j ^^ p1 i j)))

theorem outsideParity_affine (base : Fin l → Bool) (p0 p1 : Fin n → Fin l → Bool)
    (bits : Fin n → Bool) (j : Fin l) :
    outsideParity base p0 p1 bits j = affineOutside base p0 p1 bits j := by
  unfold outsideParity affineOutside
  simp only [chooseProfile_affine, xorSum_split]
  cases base j <;>
    cases xorSum ((List.finRange n).map (fun i => p0 i j)) <;>
    cases xorSum ((List.finRange n).map (fun i => bits i && (p0 i j ^^ p1 i j))) <;> decide

-- On the fair choices themselves the degree parity is literally the choice bit;
-- outside coordinates are the actual xor of chosen incident edge profiles.
def literalWord (base : Fin l → Bool) (p0 p1 : Fin n → Fin l → Bool)
    (bits : Fin n → Bool) : List Bool :=
  (List.finRange n).map bits ++ (List.finRange l).map (outsideParity base p0 p1 bits)

def affineWord (base : Fin l → Bool) (p0 p1 : Fin n → Fin l → Bool)
    (bits : Fin n → Bool) : List Bool :=
  (List.finRange n).map bits ++ (List.finRange l).map (affineOutside base p0 p1 bits)

theorem literalWord_eq_affine (base : Fin l → Bool) (p0 p1 : Fin n → Fin l → Bool)
    (bits : Fin n → Bool) : literalWord base p0 p1 bits = affineWord base p0 p1 bits := by
  simp [literalWord, affineWord, outsideParity_affine]

theorem literalWord_length (base : Fin l → Bool) (p0 p1 : Fin n → Fin l → Bool)
    (bits : Fin n → Bool) : (literalWord base p0 p1 bits).length = n+l := by
  simp [literalWord]

theorem literalWord_injective (base : Fin l → Bool) (p0 p1 : Fin n → Fin l → Bool)
    (bits bits' : Fin n → Bool)
    (heq : literalWord base p0 p1 bits = literalWord base p0 p1 bits') : bits = bits' := by
  funext i
  have h := congrArg (fun (xs : List Bool) => xs[i.val]?) heq
  simpa [literalWord, List.getElem?_append_left, i.isLt] using h

-- Weighted enumerator of all binary words.
def allWords : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (allWords n).map (false :: ·) ++ (allWords n).map (true :: ·)

def weight : List Bool → Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + weight bs

theorem weight_le_length (xs : List Bool) : weight xs ≤ xs.length := by
  induction xs with
  | nil => simp [weight]
  | cons b bs ih => cases b <;> simp [weight] <;> omega

def monomial (a b : Nat) (xs : List Bool) : Nat :=
  a ^ weight xs * b ^ (xs.length - weight xs)

theorem monomial_false (a b : Nat) (xs : List Bool) :
    monomial a b (false::xs) = b * monomial a b xs := by
  unfold monomial
  simp only [weight, Bool.false_eq_true, ite_false, Nat.zero_add, List.length_cons]
  have heq : xs.length+1-weight xs = xs.length-weight xs+1 := by
    have := weight_le_length xs
    omega
  rw [heq, Nat.pow_succ]
  ac_rfl

theorem monomial_true (a b : Nat) (xs : List Bool) :
    monomial a b (true::xs) = a * monomial a b xs := by
  unfold monomial
  simp only [weight, ite_true, List.length_cons]
  have h1 : 1+weight xs = weight xs+1 := Nat.add_comm ..
  rw [h1, Nat.pow_succ]
  have heq : xs.length+1-(weight xs+1)=xs.length-weight xs := by omega
  rw [heq]
  ac_rfl

def sumMap (f : α → Nat) (xs : List α) : Nat := (xs.map f).sum

@[simp] theorem sumMap_nil (f : α → Nat) : sumMap f [] = 0 := rfl
@[simp] theorem sumMap_cons (f : α → Nat) (x : α) (xs : List α) :
    sumMap f (x::xs) = f x + sumMap f xs := by simp [sumMap]

theorem sumMap_congr (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x = g x) : sumMap f xs = sumMap g xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [sumMap_cons]
    rw [h x (by simp), ih (fun y hy => h y (by simp [hy]))]

theorem sumMap_mono (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x ≤ g x) : sumMap f xs ≤ sumMap g xs := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [sumMap_cons]
    exact Nat.add_le_add (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

theorem sumMap_mul (c : Nat) (xs : List α) (f : α → Nat) :
    sumMap (fun x => c*f x) xs = c*sumMap f xs := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Nat.mul_add]

theorem sumMap_add (xs : List α) (f g : α → Nat) :
    sumMap (fun x => f x+g x) xs = sumMap f xs+sumMap g xs := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [sumMap_cons, ih]; ac_rfl

theorem sumMap_map (xs : List α) (f : α → β) (g : β → Nat) :
    sumMap g (xs.map f) = sumMap (fun x => g (f x)) xs := by simp [sumMap, List.map_map, Function.comp_def]

theorem sumMap_append (xs ys : List α) (f : α → Nat) :
    sumMap f (xs++ys) = sumMap f xs+sumMap f ys := by simp [sumMap, List.sum_append]

theorem square_mul (a b : Nat) : (a*b)^2 = a^2*b^2 := by rw [Nat.mul_pow]

theorem allWords_square_sum (a b n : Nat) :
    sumMap (fun w => (monomial a b w)^2) (allWords n) = (a^2+b^2)^n := by
  induction n with
  | zero => simp [allWords, monomial, weight]
  | succ n ih =>
    simp only [allWords, sumMap_append, sumMap_map, monomial_false, monomial_true]
    simp only [square_mul, sumMap_mul, ih]
    rw [Nat.pow_succ (a^2+b^2) n, Nat.mul_add]
    ac_rfl

-- A self-contained natural-number Cauchy--Schwarz inequality.
theorem twice_mul_le_squares (a b : Nat) : 2*a*b ≤ a^2+b^2 := by
  rcases Nat.le_total a b with h | h
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    grind
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
    grind

theorem cauchy_schwarz (xs : List α) (f g : α → Nat) :
    (sumMap (fun x => f x*g x) xs)^2 ≤
      sumMap (fun x => (f x)^2) xs * sumMap (fun x => (g x)^2) xs := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hp : ∀ y : α, 2*(f x*g x)*(f y*g y) ≤ (f x)^2*(g y)^2+(g x)^2*(f y)^2 := by
      intro y
      have h := twice_mul_le_squares (f x*g y) (g x*f y)
      grind
    have hcross := sumMap_mono xs (fun y => 2*(f x*g x)*(f y*g y))
      (fun y => (f x)^2*(g y)^2+(g x)^2*(f y)^2) (fun y _ => hp y)
    rw [sumMap_mul, sumMap_add, sumMap_mul, sumMap_mul] at hcross
    simp only [sumMap_cons]
    grind

theorem sumMap_perm (xs ys : List α) (h : xs.Perm ys) (f : α → Nat) :
    sumMap f xs = sumMap f ys := by
  induction h with
  | nil => rfl
  | cons x _ ih => simp [ih]
  | swap x y l => simp only [sumMap_cons]; ac_rfl
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

-- Abstract split into two information-set words and remaining coordinates.
structure SplitWord where
  first : List Bool
  second : List Bool
  rest : List Bool
  deriving DecidableEq

def SplitWord.full (w : SplitWord) : List Bool := w.first ++ w.second ++ w.rest

theorem weight_append (xs ys : List Bool) : weight (xs++ys)=weight xs+weight ys := by
  induction xs with
  | nil => simp [weight]
  | cons b bs ih => simp [weight, ih, Nat.add_assoc]

theorem monomial_append (a b : Nat) (xs ys : List Bool) :
    monomial a b (xs++ys) = monomial a b xs * monomial a b ys := by
  unfold monomial
  rw [weight_append, List.length_append]
  have h : xs.length+ys.length-(weight xs+weight ys) =
    (xs.length-weight xs)+(ys.length-weight ys) := by
    have := weight_le_length xs
    have := weight_le_length ys
    omega
  rw [h, Nat.pow_add, Nat.pow_add]
  ac_rfl

theorem monomial_le_max_pow (a b : Nat) (xs : List Bool) (hab : a ≤ b) :
    monomial a b xs ≤ b^xs.length := by
  induction xs with
  | nil => simp [monomial, weight]
  | cons x xs ih =>
    cases x
    · rw [monomial_false, List.length_cons, Nat.pow_succ]
      simpa [Nat.mul_comm] using Nat.mul_le_mul_left b ih
    · rw [monomial_true, List.length_cons, Nat.pow_succ]
      have h := Nat.mul_le_mul hab ih
      simpa [Nat.mul_comm] using h

theorem monomial_le_max_pow' (a b : Nat) (xs : List Bool) (hab : b ≤ a) :
    monomial a b xs ≤ a^xs.length := by
  induction xs with
  | nil => simp [monomial, weight]
  | cons x xs ih =>
    cases x
    · rw [monomial_false, List.length_cons, Nat.pow_succ]
      have h := Nat.mul_le_mul hab ih
      simpa [Nat.mul_comm] using h
    · rw [monomial_true, List.length_cons, Nat.pow_succ]
      simpa [Nat.mul_comm] using Nat.mul_le_mul_left a ih

-- Both information-set projections enumerate every binary r-word once.
-- The inequality is homogeneous and works over all nonnegative integer a,b.
theorem dual_weight_enumerator_bound (a b r s : Nat) (ws : List SplitWord)
    (hfirst : (ws.map SplitWord.first).Perm (allWords r))
    (hsecond : (ws.map SplitWord.second).Perm (allWords r))
    (hrest : ∀ w ∈ ws, w.rest.length=s) :
    (sumMap (fun w => monomial a b w.full) ws)^2 ≤
      (max a b)^(2*s)*(a^2+b^2)^(2*r) := by
  have hpoint : ∀ w ∈ ws, monomial a b w.full ≤
      (max a b)^s*(monomial a b w.first * monomial a b w.second) := by
    intro w hw
    have hR : monomial a b w.rest ≤ (max a b)^s := by
      rcases Nat.le_total a b with hab | hba
      · rw [Nat.max_eq_right hab, ← hrest w hw]
        exact monomial_le_max_pow a b w.rest hab
      · rw [Nat.max_eq_left hba, ← hrest w hw]
        exact monomial_le_max_pow' a b w.rest hba
    simp only [SplitWord.full, monomial_append]
    have hp := Nat.mul_le_mul_left (monomial a b w.first*monomial a b w.second) hR
    simpa [Nat.mul_comm] using hp
  have hs := sumMap_mono ws _ _ hpoint
  rw [sumMap_mul] at hs
  have hs2 := Nat.pow_le_pow_left hs 2
  rw [square_mul] at hs2
  have hc := cauchy_schwarz ws (fun w => monomial a b w.first) (fun w => monomial a b w.second)
  have hf : sumMap (fun w => (monomial a b w.first)^2) ws = (a^2+b^2)^r := by
    rw [← sumMap_map ws SplitWord.first (fun w => (monomial a b w)^2)]
    rw [← allWords_square_sum a b r]
    exact sumMap_perm _ _ hfirst _
  have hg : sumMap (fun w => (monomial a b w.second)^2) ws = (a^2+b^2)^r := by
    rw [← sumMap_map ws SplitWord.second (fun w => (monomial a b w)^2)]
    rw [← allWords_square_sum a b r]
    exact sumMap_perm _ _ hsecond _
  rw [hf,hg] at hc
  have hh := Nat.mul_le_mul_left (((max a b)^s)^2) hc
  have heq : ((max a b)^s)^2 * ((a^2+b^2)^r * (a^2+b^2)^r) = (max a b)^(2*s)*(a^2+b^2)^(2*r) := by
    rw [← Nat.pow_mul, Nat.mul_comm s 2, ← Nat.pow_add, ← Nat.two_mul]
  exact Nat.le_trans hs2 (heq ▸ hh)

-- Orthogonality of Boolean characters, in exact integer arithmetic.
def bitSign (b : Bool) : Int := if b then -1 else 1

def dotWord : List Bool → List Bool → Bool
  | a::as, b::bs => (a && b) ^^ dotWord as bs
  | _, _ => false

theorem sign_xor (a b : Bool) : bitSign (a ^^ b) = bitSign a * bitSign b := by
  cases a <;> cases b <;> decide

def isumMap (f : α → Int) (xs : List α) : Int := (xs.map f).sum

@[simp] theorem isumMap_nil (f : α → Int) : isumMap f [] = 0 := rfl
@[simp] theorem isumMap_cons (f : α → Int) (x : α) (xs : List α) :
    isumMap f (x::xs) = f x + isumMap f xs := by simp [isumMap]

theorem isumMap_mul (c : Int) (xs : List α) (f : α → Int) :
    isumMap (fun x => c*f x) xs = c*isumMap f xs := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Int.mul_add]

theorem isumMap_map (xs : List α) (f : α → β) (g : β → Int) :
    isumMap g (xs.map f) = isumMap (fun x => g (f x)) xs := by
  simp [isumMap, List.map_map, Function.comp_def]

theorem isumMap_append (xs ys : List α) (f : α → Int) :
    isumMap f (xs++ys) = isumMap f xs+isumMap f ys := by
  simp [isumMap, List.sum_append]

theorem walsh_orthogonality (a : List Bool) :
    isumMap (fun w => bitSign (dotWord a w)) (allWords a.length) =
      if a.all (! ·) then (2:Int)^a.length else 0 := by
  induction a with
  | nil => rfl
  | cons b bs ih =>
    simp only [List.length_cons, allWords, isumMap_append, isumMap_map, dotWord,
      sign_xor, isumMap_mul, ih, List.all_cons]
    cases b <;> simp [bitSign, Int.pow_succ] <;> split <;> simp_all <;> omega

-- The rank-surplus arithmetic used when shortening a dual code.
theorem shorten_surplus (N r n d s : Nat) (hs : N = 2*r+s)
    (_hN : n ≤ N) (hd : d ≤ r) (hmax : n ≤ 2*d) :
    s ≤ (N-n)-2*(r-d) := by omega

theorem shorten_defect (u v j : Nat) (h : 2*v ≤ 2*u+j) (hu : u ≤ v) :
    2*(v-u) ≤ j := by omega

#print axioms outsideParity_affine
#print axioms literalWord_eq_affine
#print axioms literalWord_injective
#print axioms literalWord_length
#print axioms allWords_square_sum
#print axioms cauchy_schwarz
#print axioms dual_weight_enumerator_bound
#print axioms walsh_orthogonality
#print axioms shorten_surplus
#print axioms shorten_defect
end AffineParity116
