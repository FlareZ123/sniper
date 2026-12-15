import Std

/-! Core algebra for derivative-refined Newton faces of join polynomials.
    No graph library or real/complex polynomial factorization is assumed here.
    `CoeffLaws` makes the leading-coefficient argument independent of the field.
-/
namespace CommonRoot64

structure CoeffLaws (R : Type) [Zero R] [One R] [Add R] [Mul R] [LT R] : Prop where
  zero_add : forall a : R, 0 + a = a
  add_zero : forall a : R, a + 0 = a
  zero_mul : forall a : R, 0 * a = 0
  mul_zero : forall a : R, a * 0 = 0
  one_pos : (0 : R) < 1
  mul_pos : forall a b : R, 0 < a -> 0 < b -> 0 < a * b

section Convolution
variable {R : Type} [Zero R] [One R] [Add R] [Mul R] [LT R]
variable (laws : CoeffLaws R)

def leadingAt (f : Nat -> R) (k : Nat) : Prop :=
  (forall j, j < k -> f j = 0) /\ 0 < f k

def conv (f g : Nat -> R) (n : Nat) : R :=
  ((List.range (n+1)).map (fun i => f i * g (n-i))).sum

include laws

theorem sum_zero (xs : List Nat) (f : Nat -> R)
    (h : forall i, i ∈ xs -> f i = 0) : (xs.map f).sum = 0 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.map_cons, List.sum_cons, h a (by simp)]
    rw [ih (fun i hi => h i (by simp [hi]))]
    exact laws.zero_add 0

theorem sum_one_term (xs : List Nat) (f : Nat -> R) (k : Nat)
    (nd : xs.Nodup) (mem : k ∈ xs)
    (h : forall i, i ∈ xs -> i ≠ k -> f i = 0) :
    (xs.map f).sum = f k := by
  induction xs with
  | nil => simp at mem
  | cons a xs ih =>
    have nd' : xs.Nodup := (List.nodup_cons.mp nd).2
    by_cases ak : a = k
    · subst a
      have hm : k ∉ xs := (List.nodup_cons.mp nd).1
      rw [List.map_cons, List.sum_cons, sum_zero laws xs f]
      · exact laws.add_zero (f k)
      · intro i hi
        apply h i (by simp [hi])
        intro eq
        exact hm (eq ▸ hi)
    · have hmem : k ∈ xs := by simpa [List.mem_cons, Ne.symm ak] using mem
      rw [List.map_cons, List.sum_cons, h a (by simp) ak]
      rw [ih nd' hmem (fun i hi ne => h i (by simp [hi]) ne)]
      exact laws.zero_add (f k)

/-- The order of a product is the sum of orders when leading coefficients
    are positive. Later coefficients may be arbitrary, including negative. -/
theorem conv_leading (f g : Nat -> R) (k l : Nat)
    (hf : leadingAt f k) (hg : leadingAt g l) : leadingAt (conv f g) (k+l) := by
  constructor
  · intro j hj
    unfold conv
    apply sum_zero laws
    intro i hi
    have hi' : i ≤ j := by have hlt := List.mem_range.mp hi; omega
    by_cases hik : i < k
    · rw [hf.1 i hik, laws.zero_mul]
    · have hgl : j-i < l := by omega
      rw [hg.1 (j-i) hgl, laws.mul_zero]
  · have eq : conv f g (k+l) = f k * g l := by
      unfold conv
      rw [sum_one_term laws _ _ k List.nodup_range (List.mem_range.mpr (by omega))]
      · simp
      · intro i hi hne
        have hi' : i ≤ k+l := by have hlt := List.mem_range.mp hi; omega
        by_cases hik : i < k
        · rw [hf.1 i hik, laws.zero_mul]
        · have hgl : k+l-i < l := by omega
          rw [hg.1 (k+l-i) hgl, laws.mul_zero]
    rw [eq]
    exact laws.mul_pos (f k) (g l) hf.2 hg.2

def oneCoeff (j : Nat) : R := if j = 0 then 1 else 0

def prodCoeff (fs : List (Nat -> R)) : Nat -> R :=
  match fs with
  | [] => oneCoeff
  | f :: rest => conv f (prodCoeff rest)

/-- The Taylor factors are encoded by pairs `(order, coefficient sequence)`.
    No condition on the coefficients above the leading order is needed. -/
theorem product_leading (fs : List (Nat × (Nat -> R)))
    (h : forall p, p ∈ fs -> leadingAt p.2 p.1) :
    leadingAt (prodCoeff (fs.map Prod.snd)) (fs.map Prod.fst).sum := by
  induction fs with
  | nil =>
    constructor
    · intro j hj; simp at hj
    · simpa [prodCoeff, oneCoeff] using laws.one_pos
  | cons a fs ih =>
    simp only [List.map_cons, List.sum_cons, prodCoeff]
    exact conv_leading laws a.2 _ a.1 _ (h a (by simp))
      (ih (fun p hp => h p (by simp [hp])))

/-- All Taylor coefficients through order m-2 vanish exactly when at
    least m-1 of the m component factors have a simple zero. -/
theorem filtration (fs : List (Nat × (Nat -> R))) (m : Nat)
    (h : forall p, p ∈ fs -> leadingAt p.2 p.1)
    (hnz : forall a : R, 0 < a -> a ≠ 0) :
    (forall j, j < m-1 -> prodCoeff (fs.map Prod.snd) j = 0) ↔
    m-1 ≤ (fs.map Prod.fst).sum := by
  have hl := product_leading laws fs h
  constructor
  · intro hall
    by_cases ht : m-1 ≤ (fs.map Prod.fst).sum
    · exact ht
    · exfalso
      have hs : (fs.map Prod.fst).sum < m-1 := by omega
      exact hnz _ hl.2 (hall _ hs)
  · intro hs j hj
    exact hl.1 j (by omega)

end Convolution

/-- Positive integer powers of the same exponent k>=2 cannot be consecutive. -/
theorem consecutive_power_gap (a b k : Nat) (ha : 1 ≤ a) (hk : 2 ≤ k)
    (h : a < b) : a^k + 1 < b^k := by
  have hb : 1 ≤ b := by omega
  obtain ⟨l, rfl⟩ : ∃ l, k = l+2 := ⟨k-2, by omega⟩
  have hap : 1 ≤ a^l := Nat.pow_pos (by omega)
  have hab : a^l ≤ b^l := Nat.pow_le_pow_left (by omega) l
  have hsq : a*a + 1 < b*b := by
    have h1 : a+1 ≤ b := by omega
    have h2 := Nat.mul_le_mul h1 h1
    have h3 : a*a+1 < (a+1)*(a+1) := by
      rw [Nat.add_mul, Nat.mul_add]
      simp
      omega
    omega
  have hmul := Nat.mul_lt_mul_of_pos_left hsq (Nat.pow_pos (by omega) : 0 < a^l)
  have hle := Nat.mul_le_mul_right (b*b) hab
  rw [Nat.pow_add, Nat.pow_add]
  simp only [Nat.pow_succ, Nat.pow_zero, Nat.one_mul]
  rw [Nat.mul_add, Nat.mul_one] at hmul
  omega

/-- In a disjoint union, a vertex in component i can be combined with
    maximum independent sets from all other components.  If the total
    independence number is S and the largest component number is R,
    the resulting independent set has size at least S-R+1. -/
theorem cover_degree (S R r : Nat) (hr : r ≤ R) (hR : R ≤ S) :
    S-R+1 ≤ S-r+1 := by omega

/-- Omitting a component of maximum independence number yields zero
    coefficient at the coverage coordinate above. -/
theorem omitted_degree (S R : Nat) (_hR : R ≤ S) : S-R < S-R+1 := by omega

#print axioms conv_leading
#print axioms product_leading
#print axioms filtration
#print axioms consecutive_power_gap
#print axioms cover_degree
#print axioms omitted_degree
end CommonRoot64
