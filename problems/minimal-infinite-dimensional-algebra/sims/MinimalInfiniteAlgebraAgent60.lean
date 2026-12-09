import Std

/-! A literal infinite-dimensional algebra over F_2, without Mathlib.
    Natural numbers encode finite subsets of N by their binary digits;
    their vector addition is bitwise XOR. -/
namespace MinimalInfiniteAlgebraAgent60

abbrev V := Nat
abbrev F := Bool

def add (x y : V) : V := x ^^^ y
def smul (a : F) (x : V) : V := if a then x else 0

-- Parity of the finite support, by binary recursion.
def parity (n : Nat) : Bool :=
  if h : n = 0 then false else n.testBit 0 ^^ parity (n / 2)
termination_by n
decreasing_by omega

theorem parity_zero : parity 0 = false := by rw [parity]; simp

theorem parity_step (n : Nat) : parity n = (n.testBit 0 ^^ parity (n / 2)) := by
  rw [parity]
  split
  next h => subst n; simp [parity_zero]
  next => rfl

theorem parity_xor (a b : Nat) : parity (a ^^^ b) = (parity a ^^ parity b) := by
  by_cases ha : a = 0
  · subst a; simp [parity_zero]
  by_cases hb : b = 0
  · subst b; simp [parity_zero]
  rw [parity_step (a ^^^ b), Nat.testBit_xor, Nat.xor_div_two,
      parity_xor (a/2) (b/2), parity_step a, parity_step b]
  simp only [Bool.xor_assoc]
  rw [Bool.xor_left_comm (b.testBit 0) (parity (a/2))]
termination_by a + b
decreasing_by omega

theorem parity_one : parity 1 = true := by
  rw [parity_step]
  change (true ^^ parity 0) = true
  rw [parity_zero]; decide

theorem parity_pow (i : Nat) : parity (2^i) = true := by
  induction i with
  | zero => exact parity_one
  | succ i ih =>
    rw [parity_step, Nat.pow_succ]
    have he : (2^i * 2).testBit 0 = false := by simp [Nat.testBit_zero]
    have hd : (2^i * 2) / 2 = 2^i := by omega
    rw [he, hd, ih]; decide

theorem bool_xor_toNat (a b : Bool) : (a ^^ b).toNat = a.toNat ^^^ b.toNat := by
  cases a <;> cases b <;> decide

def cross (x y : V) : Nat := (x &&& (y >>> 1)) ^^^ (y &&& (x >>> 1))
def mul (x y : V) : V := ((x &&& y) <<< 1) ^^^ (parity (cross x y)).toNat

theorem cross_comm (x y : V) : cross x y = cross y x := by
  unfold cross; exact Nat.xor_comm _ _

theorem cross_add (x y z : V) : cross (x ^^^ y) z = cross x z ^^^ cross y z := by
  unfold cross
  rw [Nat.and_xor_distrib_right, Nat.shiftRight_xor_distrib, Nat.and_xor_distrib_left]
  ac_rfl

theorem mul_comm (x y : V) : mul x y = mul y x := by
  unfold mul; rw [Nat.and_comm, cross_comm]

theorem mul_add_left (x y z : V) : mul (add x y) z = add (mul x z) (mul y z) := by
  unfold add mul
  rw [Nat.and_xor_distrib_right, Nat.shiftLeft_xor_distrib, cross_add, parity_xor, bool_xor_toNat]
  ac_rfl

theorem mul_add_right (x y z : V) : mul x (add y z) = add (mul x y) (mul x z) := by
  rw [mul_comm x (add y z), mul_add_left, mul_comm y x, mul_comm z x]

theorem mul_zero_left (x : V) : mul 0 x = 0 := by
  unfold mul cross; simp [parity_zero]

theorem mul_smul_left (a : F) (x y : V) : mul (smul a x) y = smul a (mul x y) := by
  cases a <;> simp [smul, mul_zero_left]

theorem mul_smul_right (a : F) (x y : V) : mul x (smul a y) = smul a (mul x y) := by
  rw [mul_comm x (smul a y), mul_smul_left, mul_comm y x]

theorem vector_axioms :
    (∀ x y z : V, add (add x y) z = add x (add y z)) ∧
    (∀ x y : V, add x y = add y x) ∧
    (∀ x : V, add x 0 = x ∧ add x x = 0) ∧
    (∀ x : V, smul false x = 0 ∧ smul true x = x) ∧
    (∀ a b : F, ∀ x : V, smul (a ^^ b) x = add (smul a x) (smul b x)) ∧
    (∀ a b : F, ∀ x : V, smul (a && b) x = smul a (smul b x)) ∧
    (∀ a : F, ∀ x y : V, smul a (add x y) = add (smul a x) (smul a y)) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact Nat.xor_assoc
  · exact Nat.xor_comm
  · intro x; simp [add]
  · intro x; exact ⟨rfl,rfl⟩
  · intro a b x; cases a <;> cases b <;> simp [smul, add]
  · intro a b x; cases a <;> cases b <;> rfl
  · intro a x y; cases a <;> simp [smul, add]

theorem bilinear :
    (∀ x y z : V, mul (add x y) z = add (mul x z) (mul y z)) ∧
    (∀ x y z : V, mul x (add y z) = add (mul x y) (mul x z)) ∧
    (∀ a : F, ∀ x y : V, mul (smul a x) y = smul a (mul x y)) ∧
    (∀ a : F, ∀ x y : V, mul x (smul a y) = smul a (mul x y)) :=
  ⟨mul_add_left, mul_add_right, mul_smul_left, mul_smul_right⟩

-- Squaring is precisely the shift, not an assumed axiom.
theorem square_shift (x : V) : mul x x = x <<< 1 := by
  unfold mul cross; simp [parity_zero]

def sqIter (x : V) : Nat → V
  | 0 => x
  | t+1 => mul (sqIter x t) (sqIter x t)

theorem sqIter_shift (x : V) (t : Nat) : sqIter x t = x <<< t := by
  induction t with
  | zero => simp [sqIter]
  | succ t ih => rw [sqIter, square_shift, ih, ← Nat.shiftLeft_add]

theorem least_true (p : Nat → Bool) (n : Nat) (hn : p n = true) :
    ∃ m, p m = true ∧ ∀ i, i < m → p i = false := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : ∃ j, j < n ∧ p j = true
    · obtain ⟨j, hj, hj'⟩ := h
      exact ih j hj hj'
    · refine ⟨n, hn, ?_⟩
      intro i hi
      cases hp : p i with
      | false => rfl
      | true => exact False.elim (h ⟨i, hi, hp⟩)

theorem endpoint_product (x : V) (hx : x ≠ 0) : ∃ t, mul x (sqIter x t) = 1 := by
  obtain ⟨n, hn⟩ := Nat.exists_testBit_of_ne_zero hx
  obtain ⟨m, hm, hlo⟩ := least_true (fun i => x.testBit i) n hn
  let M := x.log2
  have hM : x.testBit M = true := Nat.testBit_log2 hx
  have hhi : ∀ i, M < i → x.testBit i = false := by
    intro i hi
    exact Nat.testBit_lt_two_pow ((Nat.log2_lt hx).mp hi)
  have hmM : m ≤ M := by
    by_cases h : m ≤ M
    · exact h
    · have hh := hhi m (by omega)
      simp [hm] at hh
  let t := M+1-m
  let y := x <<< t
  have hylow : ∀ i, i ≤ M → y.testBit i = false := by
    intro i hi
    dsimp [y]
    rw [Nat.testBit_shiftLeft]
    by_cases hit : i ≥ t
    · have hlt : i-t < m := by dsimp [t]; omega
      simp [hit, hlo _ hlt]
    · simp [hit]
  have hymin : y.testBit (M+1) = true := by
    dsimp [y]
    rw [Nat.testBit_shiftLeft]
    have h1 : M+1 ≥ t := by dsimp [t]; omega
    have h2 : M+1-t = m := by dsimp [t]; omega
    simp [h1,h2,hm]
  have hdiag : x &&& y = 0 := by
    apply Nat.eq_of_testBit_eq
    intro i; simp only [Nat.testBit_and, Nat.zero_testBit]
    by_cases hi : i ≤ M
    · simp [hylow i hi]
    · simp [hhi i (by omega)]
  have hreverse : y &&& (x >>> 1) = 0 := by
    apply Nat.eq_of_testBit_eq
    intro i; simp only [Nat.testBit_and, Nat.testBit_shiftRight, Nat.zero_testBit]
    by_cases hi : i ≤ M
    · simp [hylow i hi]
    · simp [hhi (1+i) (by omega)]
  have hforward : x &&& (y >>> 1) = 2^M := by
    apply Nat.eq_of_testBit_eq
    intro i; simp only [Nat.testBit_and, Nat.testBit_shiftRight, Nat.testBit_two_pow]
    by_cases hi : i = M
    · subst i; rw [Nat.add_comm 1 M, hM, hymin]; simp
    · by_cases hlt : i < M
      · have hb := hylow (1+i) (by omega)
        simp [hb, Ne.symm hi]
      · have hb := hhi i (by omega)
        simp [hb, Ne.symm hi]
  refine ⟨t, ?_⟩
  rw [sqIter_shift]; change mul x y = 1
  unfold mul cross
  rw [hdiag, hforward, hreverse]
  simp [parity_pow]

-- All natural masks have finite binary support, and singleton masks are independent.
def basis (i : Nat) : V := 2^i

theorem basis_coord (i j : Nat) : (basis i).testBit j = decide (i=j) := Nat.testBit_two_pow

theorem basis_shift (i : Nat) : basis i <<< 1 = basis (i+1) := by
  simp [basis, Nat.shiftLeft_eq, Nat.pow_succ]

theorem basis_and (i j : Nat) : basis i &&& basis j = if i=j then basis i else 0 := by
  by_cases h : i=j
  · subst j; simp
  · simp only [ite_eq_right h]
    apply Nat.eq_of_testBit_eq
    intro k; simp only [Nat.testBit_and, basis_coord, Nat.zero_testBit]
    by_cases hk : i=k
    · subst k; simp [Ne.symm h]
    · simp [hk]

theorem basis_and_next (i j : Nat) : basis i &&& (basis j >>> 1) =
    if j=i+1 then basis i else 0 := by
  by_cases h : j=i+1
  · subst j
    apply Nat.eq_of_testBit_eq
    intro k; simp only [Nat.testBit_and, Nat.testBit_shiftRight, basis_coord]
    by_cases hk : i=k
    · subst k; simp [Nat.add_comm,basis_coord]
    · simp [hk,basis_coord]
  · simp only [ite_eq_right h]
    apply Nat.eq_of_testBit_eq
    intro k; simp only [Nat.testBit_and, Nat.testBit_shiftRight, basis_coord, Nat.zero_testBit]
    by_cases hk : i=k
    · subst k; simpa [Nat.add_comm] using h
    · simp [hk]

-- Literal correspondence with the mathematical multiplication table.
theorem basis_mul (i j : Nat) : mul (basis i) (basis j) =
    if i=j then basis (i+1) else if j=i+1 ∨ i=j+1 then basis 0 else 0 := by
  by_cases h : i=j
  · subst j; simp [square_shift, basis_shift]
  · unfold mul cross
    rw [basis_and, ite_eq_right h, basis_and_next, basis_and_next]
    simp only [Nat.zero_shiftLeft, Nat.zero_xor, ite_eq_right h]
    by_cases h1 : j=i+1
    · have h2 : ¬ i=j+1 := by omega
      rw [ite_eq_left h1, ite_eq_right h2]
      simp [h1, basis, parity_pow]
    · by_cases h2 : i=j+1
      · rw [ite_eq_right h1, ite_eq_left h2]
        simp [h2,basis,parity_pow]
      · simp [h1,h2,parity_zero]

theorem basis_injective : ∀ i j, basis i = basis j → i=j := by
  intro i j h
  have hh := congrArg (fun x : Nat => x.testBit i) h
  simp [basis_coord] at hh
  exact hh.symm

theorem finite_support (x : V) : ∃ N, ∀ i, N ≤ i → x.testBit i = false := by
  refine ⟨x.log2+1, ?_⟩
  intro i hi
  by_cases hx : x=0
  · simp [hx]
  · exact Nat.testBit_lt_two_pow ((Nat.log2_lt hx).mp (by omega))

-- Binary decomposition, with no quotient or implicit identification.
theorem binary_reconstruct (n : Nat) : ((n/2) <<< 1) ^^^ (n%2) = n := by
  apply Nat.eq_of_testBit_eq
  intro i
  cases i with
  | zero =>
    simp [Nat.testBit_zero]
  | succ i =>
    simp only [Nat.testBit_xor, Nat.testBit_shiftLeft]
    have h : (n%2).testBit (i+1) = false := by
      apply Nat.testBit_lt_two_pow
      have hp : 2 ≤ 2^(i+1) := by
        have hh : 2^1 ≤ 2^(i+1) := Nat.pow_le_pow_right (n:=2) (by decide) (by omega)
        simpa using hh
      omega
    rw [h]
    simp [Nat.testBit_succ]

-- Every subspace (zero and addition closure imply F_2 scalar closure)
-- which is multiplicatively closed and contains a nonzero vector is all V.
theorem minimal (S : V → Prop) (h0 : S 0)
    (ha : ∀ x y, S x → S y → S (add x y))
    (hm : ∀ x y, S x → S y → S (mul x y))
    (hne : ∃ x, x ≠ 0 ∧ S x) : ∀ n : V, S n := by
  obtain ⟨x, hx, hs⟩ := hne
  have hsiter : ∀ t, S (sqIter x t) := by
    intro t; induction t with
    | zero => exact hs
    | succ t ih => exact hm _ _ ih ih
  obtain ⟨t, ht⟩ := endpoint_product x hx
  have h1 : S 1 := ht ▸ hm x (sqIter x t) hs (hsiter t)
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hn : n=0
    · simpa [hn] using h0
    have hsmall : n/2 < n := by omega
    have hhalf := ih (n/2) hsmall
    have hshift : S ((n/2) <<< 1) := by
      rw [← square_shift]; exact hm _ _ hhalf hhalf
    have hbit : S (n%2) := by
      have h : n%2=0 ∨ n%2=1 := by omega
      rcases h with h | h <;> simp [h,h0,h1]
    have hh := ha _ _ hshift hbit
    unfold add at hh
    rwa [binary_reconstruct] at hh

-- An infinite independent family (in the literal coordinate sense).
def xorSum : List V → V
  | [] => 0
  | x :: xs => x ^^^ xorSum xs

theorem xorSum_coord (xs : List Nat) (j : Nat) (h : j ∉ xs) :
    (xorSum (xs.map basis)).testBit j = false := by
  induction xs with
  | nil => simp [xorSum]
  | cons i xs ih =>
    simp only [List.mem_cons, not_or] at h
    simp [xorSum, basis_coord, Ne.symm h.1, ih h.2]

theorem independent_singletons (xs : List Nat) (h : xs.Nodup) (j : Nat) (hj : j ∈ xs) :
    (xorSum (xs.map basis)).testBit j = true := by
  induction xs with
  | nil => simp at hj
  | cons i xs ih =>
    simp only [List.nodup_cons] at h
    rcases List.mem_cons.mp hj with hji | hj'
    · subst j; simp [xorSum, basis_coord, xorSum_coord xs i h.1]
    · have hne : i ≠ j := by intro he; subst j; exact h.1 hj'
      simp [xorSum, basis_coord, hne, ih h.2 hj']

theorem independent_nonempty (xs : List Nat) (h : xs.Nodup) (hne : xs ≠ []) :
    xorSum (xs.map basis) ≠ 0 := by
  cases xs with
  | nil => contradiction
  | cons i xs =>
    have ht := independent_singletons (i::xs) h i (by simp)
    intro hz
    rw [hz] at ht
    simp at ht

theorem xorSum_shift_basis (xs : List Nat) :
    xorSum ((xs.map Nat.succ).map basis) = xorSum (xs.map basis) <<< 1 := by
  induction xs with
  | nil => simp [xorSum]
  | cons i xs ih =>
    simp only [List.map_cons, xorSum]
    rw [Nat.shiftLeft_xor_distrib, basis_shift, ih]

theorem basis_spans (n : V) : ∃ xs : List Nat, xorSum (xs.map basis) = n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hn : n=0
    · exact ⟨[], by simp [xorSum, hn]⟩
    obtain ⟨xs,hxs⟩ := ih (n/2) (by omega)
    have he := binary_reconstruct n
    have hb : n%2=0 ∨ n%2=1 := by omega
    rcases hb with hb | hb
    · refine ⟨xs.map Nat.succ, ?_⟩
      rw [xorSum_shift_basis,hxs]
      simpa [hb] using he
    · refine ⟨0::xs.map Nat.succ, ?_⟩
      simp only [List.map_cons,xorSum,xorSum_shift_basis,hxs,basis]
      simpa [hb,Nat.xor_comm] using he

-- Any finite spanning list has a support cutoff, excluding a later basis vector.
theorem list_support_cutoff (xs : List V) : ∃ N, ∀ x ∈ xs, ∀ i, N ≤ i → x.testBit i=false := by
  induction xs with
  | nil => exact ⟨0, by simp⟩
  | cons x xs ih =>
    obtain ⟨M, hM⟩ := finite_support x
    obtain ⟨N, hN⟩ := ih
    refine ⟨max M N, ?_⟩
    intro y hy i hi
    rcases List.mem_cons.mp hy with h | h
    · subst y; exact hM i (by omega)
    · exact hN y h i (by omega)

theorem xorSum_cutoff (xs : List V) (i : Nat) (h : ∀ x ∈ xs, x.testBit i = false) :
    (xorSum xs).testBit i = false := by
  induction xs with
  | nil => simp [xorSum]
  | cons x xs ih =>
    simp [xorSum, h x (by simp), ih (fun y hy => h y (by simp [hy]))]

theorem no_finite_spanning_list (xs : List V) :
    ∃ v : V, ∀ ys : List V, (∀ y ∈ ys, y ∈ xs) → xorSum ys ≠ v := by
  obtain ⟨N,hN⟩ := list_support_cutoff xs
  refine ⟨basis N, ?_⟩
  intro ys hys he
  have hzero := xorSum_cutoff ys N (fun y hy => hN y (hys y hy) N (by omega))
  rw [he, basis_coord] at hzero
  simp at hzero

-- The scalar field is precisely two elements, with xor/addition and and/product.
theorem scalar_field_axioms :
    false ≠ true ∧
    (∀ a b c : F, ((a ^^ b) ^^ c) = (a ^^ (b ^^ c))) ∧
    (∀ a b : F, (a ^^ b) = (b ^^ a)) ∧
    (∀ a : F, (a ^^ false) = a ∧ (a ^^ a) = false) ∧
    (∀ a b c : F, ((a && b) && c) = (a && (b && c))) ∧
    (∀ a b : F, (a && b) = (b && a)) ∧
    (∀ a : F, (a && true) = a) ∧
    (∀ a b c : F, (a && (b ^^ c)) = ((a && b) ^^ (a && c))) ∧
    (∀ a : F, a ≠ false → ∃ b : F, (a && b) = true) := by decide

-- A bundled, source-level formulation over this scalar field. Finite-dimensional
-- means spanned by a finite list: over F_2, all scalar coefficients are 0 or 1,
-- so the span consists exactly of finite sums of entries in the list.
structure MinimalInfiniteF2Algebra where
  Carrier : Type
  z : Carrier
  add : Carrier → Carrier → Carrier
  smul : Bool → Carrier → Carrier
  mul : Carrier → Carrier → Carrier
  addAssoc : ∀ x y w, add (add x y) w = add x (add y w)
  addComm : ∀ x y, add x y = add y x
  addZeroNeg : ∀ x, add x z = x ∧ add x x = z
  smulZeroOne : ∀ x, smul false x = z ∧ smul true x = x
  smulAdd : ∀ a b x, smul (a ^^ b) x = add (smul a x) (smul b x)
  smulMul : ∀ a b x, smul (a && b) x = smul a (smul b x)
  smulDist : ∀ a x y, smul a (add x y) = add (smul a x) (smul a y)
  mulAddLeft : ∀ x y w, mul (add x y) w = add (mul x w) (mul y w)
  mulAddRight : ∀ x y w, mul x (add y w) = add (mul x y) (mul x w)
  mulSmulLeft : ∀ a x y, mul (smul a x) y = smul a (mul x y)
  mulSmulRight : ∀ a x y, mul x (smul a y) = smul a (mul x y)
  minimal : ∀ S : Carrier → Prop, S z →
    (∀ x y, S x → S y → S (add x y)) →
    (∀ x y, S x → S y → S (mul x y)) →
    (∃ x, x ≠ z ∧ S x) → ∀ x, S x
  infiniteDim : ∀ xs : List Carrier, ∃ v : Carrier, ∀ ys : List Carrier,
    (∀ y ∈ ys, y ∈ xs) → ys.foldr add z ≠ v

theorem xorSum_foldr (xs : List V) : xorSum xs = xs.foldr add 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [xorSum,add,ih]

-- Problem 2 is affirmative, in the stronger literal F_2 form.
theorem problem2 : Nonempty MinimalInfiniteF2Algebra := by
  obtain ⟨ha,hc,hz,hs,hsadd,hsmul,hsdist⟩ := vector_axioms
  refine ⟨{
    Carrier := V
    z := 0
    add := add
    smul := smul
    mul := mul
    addAssoc := ha
    addComm := hc
    addZeroNeg := hz
    smulZeroOne := hs
    smulAdd := hsadd
    smulMul := hsmul
    smulDist := hsdist
    mulAddLeft := mul_add_left
    mulAddRight := mul_add_right
    mulSmulLeft := mul_smul_left
    mulSmulRight := mul_smul_right
    minimal := minimal
    infiniteDim := ?_ }⟩
  intro xs
  obtain ⟨v,hv⟩ := no_finite_spanning_list xs
  exact ⟨v,fun ys hy => by rw [← xorSum_foldr]; exact hv ys hy⟩

#print axioms vector_axioms
#print axioms bilinear
#print axioms square_shift
#print axioms endpoint_product
#print axioms minimal
#print axioms independent_nonempty
#print axioms no_finite_spanning_list
#print axioms basis_mul
#print axioms basis_spans
#print axioms scalar_field_axioms
#print axioms problem2

end MinimalInfiniteAlgebraAgent60
