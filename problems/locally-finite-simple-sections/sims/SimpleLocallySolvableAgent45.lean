import MinimalShiftAgent45
set_option linter.unusedSimpArgs false
namespace SimpleLocallySolvableAgent45
open Lean.Grind
open MinimalShiftAgent45
open MinimalShiftAgent45.Vec
universe u

-- A repeated scheduling of every ordered pair of old coordinates.
def width (j : Nat) : Nat := 2 ^ (j.log2 / 2)
def sel (j : Nat) : Nat := j % width j
def dst (j : Nat) : Nat := (j / width j) % width j

theorem lt_pow2 (s : Nat) : s < 2^s := by
  induction s with
  | zero => decide
  | succ s ih => rw [Nat.pow_succ]; omega

theorem schedule (i k N : Nat) : ∃ j, N < j ∧ i < j ∧ k < j ∧ sel j = i ∧ dst j = k := by
  let s := max (max i k) N + 1
  let B := 2^s
  let j := B*B + B*k + i
  have hB : 0 < B := Nat.two_pow_pos s
  have hi : i < B := by have := lt_pow2 s; dsimp [s, B] at *; omega
  have hk : k < B := by have := lt_pow2 s; dsimp [s, B] at *; omega
  have hN : N < B := by have := lt_pow2 s; dsimp [s, B] at *; omega
  have hBB : B ≤ B*B := by simpa using Nat.mul_le_mul_left B (show 1 ≤ B by omega)
  have hj : B ≤ j := by dsimp [j]; omega
  have hj0 : j ≠ 0 := by omega
  have hp : 2^(s+s) = B*B := Nat.pow_add 2 s s
  have hk' : B*(k+1) ≤ B*B := Nat.mul_le_mul_left B (by omega)
  have hlt : j < 2^(s+s+1) := by
    rw [Nat.pow_succ, hp, Nat.mul_succ] at *
    dsimp [j] at *
    omega
  have hl : j.log2 = s+s := (Nat.log2_eq_iff hj0).mpr ⟨by rw [hp]; dsimp [j]; omega, hlt⟩
  have hw : width j = B := by unfold width; rw [hl, show (s+s)/2=s by omega]
  have he : j = i+B*(B+k) := by dsimp [j]; rw [Nat.mul_add]; omega
  have hs : sel j = i := by unfold sel; rw [hw, he, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hi]
  have hd : dst j = k := by
    unfold dst
    rw [hw, he, Nat.add_mul_div_left i (B+k) hB, Nat.div_eq_of_lt hi]
    simp only [Nat.zero_add]
    rw [show B+k=k+B*1 by omega, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hk]
  exact ⟨j, by omega, by omega, by omega, hs, hd⟩

variable {K : Type u} [Field K]

-- If valid, e_(sel j) * e_j = e_(dst j), symmetrically.
-- Guards include both strict index inequalities, so every product lowers the maximum index.
def valid (j k : Nat) : Prop := sel j < j ∧ dst j = k ∧ k < j
instance (j k : Nat) : Decidable (valid j k) := by unfold valid; infer_instance

def term (x y : Vec K) (k j : Nat) : K :=
  if valid j k then x (sel j) * y j + x j * y (sel j) else 0

theorem term_tail (x y : Vec K) (k j : Nat) (hx : x j = 0) (hy : y j = 0) : term x y k j = 0 := by
  unfold term
  split <;> simp [hx, hy, Semiring.mul_zero, Semiring.zero_mul, AddCommMonoid.zero_add]

def terms (x y : Vec K) (k : Nat) : Vec K := ⟨fun j => term x y k j, by
  obtain ⟨n, hn⟩ := x.finite
  obtain ⟨m, hm⟩ := y.finite
  exact ⟨max n m, fun j hj => term_tail x y k j (hn j (by omega)) (hm j (by omega))⟩⟩

@[simp] theorem terms_at (x y : Vec K) (k j : Nat) : terms x y k j = term x y k j := rfl

def Prefix (n : Nat) (x : Vec K) : Prop := ∀ i ≥ n, x i = 0

theorem coeff_lowers {n : Nat} {x y : Vec K} (hx : Prefix n x) (hy : Prefix n y)
    (k : Nat) (hk : k ≥ n-1) : total (terms x y k) = 0 := by
  have he : terms x y k = zero := by
    ext j
    simp only [terms_at, zero_at, term]
    split
    · rename_i h
      have hj : j ≥ n := by unfold valid at h; omega
      rw [hx j hj, hy j hj, Semiring.mul_zero, Semiring.zero_mul, AddCommMonoid.zero_add]
    · rfl
  rw [he, total_zero]

noncomputable def prod (x y : Vec K) : Vec K := ⟨fun k => total (terms x y k), by
  obtain ⟨n, hn⟩ := x.finite
  obtain ⟨m, hm⟩ := y.finite
  let N := max n m
  exact ⟨N, fun k hk => coeff_lowers (n := N) (fun j hj => hn j (by dsimp [N] at hj; omega))
    (fun j hj => hm j (by dsimp [N] at hj; omega)) k (by omega)⟩⟩

@[simp] theorem prod_at (x y : Vec K) (k : Nat) : prod x y k = total (terms x y k) := rfl

theorem prod_lowers {n : Nat} {x y : Vec K} (hx : Prefix n x) (hy : Prefix n y) :
    Prefix (n-1) (prod x y) := fun k hk => coeff_lowers hx hy k hk

theorem terms_comm (x y : Vec K) (k : Nat) : terms x y k = terms y x k := by
  ext j
  simp only [terms_at, term]
  split <;> grind

theorem prod_comm (x y : Vec K) : prod x y = prod y x := by
  ext k
  rw [prod_at, prod_at, terms_comm]

theorem terms_add (x y z : Vec K) (k : Nat) : terms (plus x y) z k = plus (terms x z k) (terms y z k) := by
  ext j
  simp only [terms_at, term, plus_at]
  split <;> grind

theorem terms_scale (a : K) (x y : Vec K) (k : Nat) : terms (scale a x) y k = scale a (terms x y k) := by
  ext j
  simp only [terms_at, term, scale_at]
  split <;> grind

theorem prod_add (x y z : Vec K) : prod (plus x y) z = plus (prod x z) (prod y z) := by
  ext k
  simp only [prod_at, plus_at, terms_add, total_plus]

theorem prod_scale (a : K) (x y : Vec K) : prod (scale a x) y = scale a (prod x y) := by
  ext k
  simp only [prod_at, scale_at, terms_scale, total_scale]

theorem prod_bilinear :
    (∀ x y z : Vec K, prod (plus x y) z = plus (prod x z) (prod y z)) ∧
    (∀ x y z : Vec K, prod x (plus y z) = plus (prod x y) (prod x z)) ∧
    (∀ (a : K) (x y : Vec K), prod (scale a x) y = scale a (prod x y)) ∧
    (∀ (a : K) (x y : Vec K), prod x (scale a y) = scale a (prod x y)) := by
  refine ⟨prod_add, ?_, prod_scale, ?_⟩
  · intro x y z; rw [prod_comm x (plus y z), prod_add, prod_comm y x, prod_comm z x]
  · intro a x y; rw [prod_comm x (scale a y), prod_scale, prod_comm y x]

-- The literal operator e_j extracts any desired coordinate of a finitely supported x.
theorem extract (x : Vec K) (i k j n : Nat) (hx : Prefix n x)
    (hjn : n ≤ j) (hij : i < j) (hkj : k < j) (hs : sel j = i) (hd : dst j = k) :
    prod x (basis j) = scale (x i) (basis k) := by
  ext a
  rw [prod_at, scale_at, basis_at]
  rw [total_single _ j]
  · simp only [terms_at, term, valid, hs, hd, hij, true_and, hx j hjn, basis_at, ite_eq_left rfl]
    by_cases h : k = a
    · subst a; simp [hkj, Semiring.mul_one, Semiring.zero_mul, AddCommMonoid.add_zero]
    · simp [h, Ne.symm h, Semiring.mul_zero]
  · intro l hl
    simp only [terms_at, term]
    split
    · rename_i hv
      unfold valid at hv
      by_cases hlj : l < j
      · have hh : sel l ≠ j := by omega
        simp [hl, hh, Semiring.mul_zero, AddCommMonoid.add_zero]
      · have hx' : x l = 0 := hx l (by omega)
        simp [hl, hx', Semiring.mul_zero, Semiring.zero_mul, AddCommMonoid.add_zero]
    · rfl

-- Every nonzero ideal is the full algebra; the subspace condition is literal.
theorem simple (I : Vec K → Prop) (hI : LinearClosed I)
    (absorb : ∀ x y, I x → I (prod x y)) (hne : ∃ x, I x ∧ x ≠ zero) : ∀ x, I x := by
  obtain ⟨x, hxI, hx⟩ := hne
  obtain ⟨i, hi⟩ := exists_top x hx
  obtain ⟨n, hn⟩ := x.finite
  apply hI.all_if_basis
  intro k
  obtain ⟨j, hjn, hij, hkj, hs, hd⟩ := schedule i k n
  have hm := absorb x (basis j) hxI
  rw [extract x i k j n hn (by omega) hij hkj hs hd] at hm
  have h := hI.scale_mem ((x i)⁻¹) hm
  have he : scale ((x i)⁻¹) (scale (x i) (basis k)) = basis k := by
    ext a
    simp only [scale_at]
    have hne' := hi.1
    grind
  rwa [he] at h

-- Every finitely generated subalgebra is contained in a finite prefix.
theorem prefix_linear (n : Nat) : LinearClosed (Prefix n : Vec K → Prop) := by
  constructor
  · intro i hi; rfl
  · intro x y hx hy i hi; rw [plus_at, hx i hi, hy i hi, AddCommMonoid.add_zero]
  · intro a x hx i hi; rw [scale_at, hx i hi, Semiring.mul_zero]

theorem prefix_closed (n : Nat) (x y : Vec K) (hx : Prefix n x) (hy : Prefix n y) : Prefix n (prod x y) :=
  fun i hi => prod_lowers hx hy i (by omega)

theorem locally_finite (xs : List (Vec K)) : ∃ n, (∀ x ∈ xs, Prefix n x) ∧
    LinearClosed (Prefix n : Vec K → Prop) ∧
    (∀ x y : Vec K, Prefix n x → Prefix n y → Prefix n (prod x y)) ∧
    Function.Injective (fun x : {x : Vec K // Prefix n x} => fun i : Fin n => x.val i.val) := by
  obtain ⟨n, hn⟩ := common_bound xs
  refine ⟨n, hn, prefix_linear n, prefix_closed n, ?_⟩
  intro x y h
  apply Subtype.ext
  ext i
  by_cases hi : i < n
  · exact congrFun h ⟨i, hi⟩
  · rw [x.property i (by omega), y.property i (by omega)]

-- A section S/I is represented by its subalgebra and the kernel ideal.
structure Subalg (S : Vec K → Prop) : Prop extends LinearClosed S where
  prod_mem : ∀ {x y}, S x → S y → S (prod x y)

structure IdealIn (S I : Vec K → Prop) : Prop extends LinearClosed I where
  sub : ∀ {x}, I x → S x
  absorb : ∀ {x y}, S x → I y → I (prod x y)

-- Ideals of the quotient correspond to ideals containing the kernel.
def SimpleSection (S I : Vec K → Prop) : Prop :=
  ∀ J : Vec K → Prop, IdealIn S J → (∀ x, I x → J x) →
    (∀ x, J x → I x) ∨ (∀ x, S x → J x)

def Covered (S I : Vec K → Prop) (n : Nat) : Prop :=
  ∀ x, S x → ∃ y, S y ∧ Prefix n y ∧ I (minus x y)

-- Products respect the quotient congruence, by bilinearity and absorption.
theorem diff_prod {S I : Vec K → Prop} (hI : IdealIn S I)
    {x y u v : Vec K} (hy : S y) (hu : S u)
    (hx : I (minus x u)) (hv : I (minus y v)) : I (minus (prod x y) (prod u v)) := by
  have h1 := hI.absorb hy hx
  rw [prod_comm y (minus x u)] at h1
  have h2 := hI.absorb hu hv
  have h3 := hI.plus_mem h1 h2
  have he : plus (prod (minus x u) y) (prod u (minus y v)) = minus (prod x y) (prod u v) := by
    have hb := prod_bilinear (K := K)
    unfold minus
    rw [hb.1, hb.2.2.1, hb.2.1, hb.2.2.2]
    ext i
    simp only [plus_at, scale_at]
    grind
  rwa [he] at h3

theorem subspace_cover_linear {S I : Vec K → Prop} (hS : Subalg S) (hI : IdealIn S I) (n : Nat) :
    LinearClosed (fun x => S x ∧ ∃ y, S y ∧ Prefix n y ∧ I (minus x y)) := by
  have hP := prefix_linear (K := K) n
  constructor
  · refine ⟨hS.zero_mem, zero, hS.zero_mem, hP.zero_mem, ?_⟩
    have he : minus (zero : Vec K) zero = zero := by ext i; simp only [minus_at, zero_at]; grind
    rw [he]; exact hI.zero_mem
  · intro x x' hx hx'
    obtain ⟨hxS, y, hyS, hyP, hyI⟩ := hx
    obtain ⟨hx'S, y', hy'S, hy'P, hy'I⟩ := hx'
    refine ⟨hS.plus_mem hxS hx'S, plus y y', hS.plus_mem hyS hy'S, hP.plus_mem hyP hy'P, ?_⟩
    have hh := hI.plus_mem hyI hy'I
    have he : plus (minus x y) (minus x' y') = minus (plus x x') (plus y y') := by
      ext i; simp only [minus_at, plus_at]; grind
    rwa [he] at hh
  · intro a x hx
    obtain ⟨hxS, y, hyS, hyP, hyI⟩ := hx
    refine ⟨hS.scale_mem a hxS, scale a y, hS.scale_mem a hyS, hP.scale_mem a hyP, ?_⟩
    have hh := hI.scale_mem a hyI
    have he : scale a (minus x y) = minus (scale a x) (scale a y) := by
      ext i; simp only [minus_at, scale_at]; grind
    rwa [he] at hh

theorem covered_step {S I : Vec K → Prop} (hS : Subalg S) (hI : IdealIn S I)
    (hs : SimpleSection S I) (hnz : ∃ x y, S x ∧ S y ∧ ¬ I (prod x y))
    {n : Nat} (hc : Covered S I n) : Covered S I (n-1) := by
  let J : Vec K → Prop := fun x => S x ∧ ∃ y, S y ∧ Prefix (n-1) y ∧ I (minus x y)
  have hprod : ∀ x y, S x → S y → J (prod x y) := by
    intro x y hx hy
    obtain ⟨u, huS, huP, huI⟩ := hc x hx
    obtain ⟨v, hvS, hvP, hvI⟩ := hc y hy
    exact ⟨hS.prod_mem hx hy, prod u v, hS.prod_mem huS hvS, prod_lowers huP hvP,
      diff_prod hI hy huS huI hvI⟩
  have hJ : IdealIn S J := by
    refine ⟨subspace_cover_linear hS hI _, ?_, ?_⟩
    · intro x hx; exact hx.1
    · intro x y hx hy; exact hprod x y hx hy.1
  have hIJ : ∀ x, I x → J x := by
    intro x hx
    refine ⟨hI.sub hx, zero, hS.zero_mem, (prefix_linear _).zero_mem, ?_⟩
    have he : minus x zero = x := by ext i; simp only [minus_at, zero_at]; grind
    rwa [he]
  rcases hs J hJ hIJ with h | h
  · obtain ⟨x, y, hx, hy, hxy⟩ := hnz
    exact False.elim (hxy (h _ (hprod x y hx hy)))
  · intro x hx; exact (h x hx).2

-- In any finite-prefix subalgebra every simple section has zero multiplication.
theorem simple_sections_zero {S I : Vec K → Prop} (hS : Subalg S) (hI : IdealIn S I)
    (hs : SimpleSection S I) (n : Nat) (hbound : ∀ x, S x → Prefix n x) :
    ∀ x y, S x → S y → I (prod x y) := by
  classical
  intro x0 y0 hx0 hy0
  by_cases hxy0 : I (prod x0 y0)
  · exact hxy0
  exfalso
  have h : ∃ x y, S x ∧ S y ∧ ¬ I (prod x y) := ⟨x0, y0, hx0, hy0, hxy0⟩
  have hc : Covered S I n := by
    intro x hx
    refine ⟨x, hx, hbound x hx, ?_⟩
    have he : minus x x = zero := by ext i; simp only [minus_at, zero_at]; grind
    rw [he]; exact hI.zero_mem
  have step : ∀ m, Covered S I m → Covered S I 0 := by
    intro m
    induction m with
    | zero => exact id
    | succ m ih => intro hm; exact ih (by simpa using covered_step hS hI hs h hm)
  have h0 := step n hc
  obtain ⟨x, y, hx, hy, hxy⟩ := h
  obtain ⟨z, _, hz, hh⟩ := h0 (prod x y) (hS.prod_mem hx hy)
  have he : z = zero := by ext i; exact hz i (by omega)
  have hminus : minus (prod x y) zero = prod x y := by ext i; simp only [minus_at, zero_at]; grind
  rw [he, hminus] at hh
  exact hxy hh

-- A nonzero simple zero-product section is one-dimensional over K.
theorem simple_sections_one_dim {S I : Vec K → Prop} (hS : Subalg S) (hI : IdealIn S I)
    (hs : SimpleSection S I) (n : Nat) (hbound : ∀ x, S x → Prefix n x)
    (v : Vec K) (hv : S v) (hvI : ¬ I v) : ∀ x, S x → ∃ a : K, I (minus x (scale a v)) := by
  let J : Vec K → Prop := fun x => S x ∧ ∃ a : K, I (minus x (scale a v))
  have hIJ : ∀ x, I x → J x := by
    intro x hx
    refine ⟨hI.sub hx, 0, ?_⟩
    have he : minus x (scale 0 v) = x := by ext i; simp only [minus_at, scale_at]; grind
    rwa [he]
  have hJ : IdealIn S J := by
    constructor
    · constructor
      · exact hIJ _ hI.zero_mem
      · intro x y hx hy
        obtain ⟨hxS, a, ha⟩ := hx
        obtain ⟨hyS, b, hb⟩ := hy
        refine ⟨hS.plus_mem hxS hyS, a+b, ?_⟩
        have h := hI.plus_mem ha hb
        have he : plus (minus x (scale a v)) (minus y (scale b v)) =
            minus (plus x y) (scale (a+b) v) := by ext i; simp only [plus_at, minus_at, scale_at]; grind
        rwa [he] at h
      · intro a x hx
        obtain ⟨hxS, b, hb⟩ := hx
        refine ⟨hS.scale_mem a hxS, a*b, ?_⟩
        have h := hI.scale_mem a hb
        have he : scale a (minus x (scale b v)) = minus (scale a x) (scale (a*b) v) := by
          ext i; simp only [scale_at, minus_at]; grind
        rwa [he] at h
    · intro x hx; exact hx.1
    · intro x y hx hy
      exact hIJ _ (simple_sections_zero hS hI hs n hbound x y hx hy.1)
  have hvJ : J v := by
    refine ⟨hv, 1, ?_⟩
    have he : minus v (scale 1 v) = zero := by ext i; simp only [minus_at, scale_at, zero_at]; grind
    rw [he]; exact hI.zero_mem
  rcases hs J hJ hIJ with h | h
  · exact False.elim (hvI (h v hvJ))
  · intro x hx; exact (h x hx).2

-- Finite subalgebras (as a literal finite list of all elements) satisfy the bound.
theorem finite_simple_sections {S I : Vec K → Prop} (hS : Subalg S) (hI : IdealIn S I)
    (hs : SimpleSection S I) (xs : List (Vec K)) (hfinite : ∀ x, S x → x ∈ xs) :
    (∀ x y, S x → S y → I (prod x y)) ∧
    (∀ v, S v → ¬ I v → ∀ x, S x → ∃ a : K, I (minus x (scale a v))) := by
  obtain ⟨n, hn⟩ := common_bound xs
  have hb : ∀ x, S x → Prefix n x := fun x hx => hn x (hfinite x hx)
  exact ⟨simple_sections_zero hS hI hs n hb, simple_sections_one_dim hS hI hs n hb⟩

-- Finite-field local finiteness is certified by an explicit list enumeration.
def funList {A : Type u} (xs : List A) : (n : Nat) → List (Fin n → A)
  | 0 => [fun i => Fin.elim0 i]
  | n+1 => xs.flatMap (fun a => (funList xs n).map (fun f => Fin.cases a f))

theorem funList_complete {A : Type u} (xs : List A) (hx : ∀ a : A, a ∈ xs) (n : Nat) :
    ∀ f : Fin n → A, f ∈ funList xs n := by
  induction n with
  | zero =>
    intro f
    have he : f = (fun i => Fin.elim0 i) := by funext i; exact Fin.elim0 i
    rw [he]; simp [funList]
  | succ n ih =>
    intro f
    simp only [funList, List.mem_flatMap, List.mem_map]
    refine ⟨f 0, hx _, fun i => f i.succ, ih _, ?_⟩
    funext i
    exact Fin.cases rfl (fun _ => rfl) i

def fromPrefix (n : Nat) (f : Fin n → K) : Vec K := ⟨fun i => if h : i < n then f ⟨i,h⟩ else 0,
  ⟨n, fun i hi => dite_eq_right (by omega)⟩⟩

theorem fromPrefix_exact (n : Nat) (x : Vec K) (hx : Prefix n x) :
    fromPrefix n (fun i => x i.val) = x := by
  ext i
  change (if h : i < n then x i else 0) = x i
  split
  · rfl
  · exact (hx i (by omega)).symm

theorem locally_finite_list (fieldList : List K) (hf : ∀ a : K, a ∈ fieldList)
    (xs : List (Vec K)) : ∃ (n : Nat) (ys : List (Vec K)), (∀ x ∈ xs, Prefix n x) ∧
    LinearClosed (Prefix n : Vec K → Prop) ∧
    (∀ x y : Vec K, Prefix n x → Prefix n y → Prefix n (prod x y)) ∧
    (∀ x, Prefix n x → x ∈ ys) := by
  obtain ⟨n, hn⟩ := common_bound xs
  refine ⟨n, (funList fieldList n).map (fromPrefix n), hn, prefix_linear n, prefix_closed n, ?_⟩
  intro x hx
  apply List.mem_map.mpr
  exact ⟨fun i => x i.val, funList_complete fieldList hf n _, fromPrefix_exact n x hx⟩

theorem nonzero_product : ∃ x y : Vec K, prod x y ≠ zero := by
  obtain ⟨j, hj, hi, hk, hs, hd⟩ := schedule 0 0 1
  refine ⟨basis 0, basis j, ?_⟩
  have he := extract (basis 0 : Vec K) 0 0 j 1 (by intro i h; simp [show i ≠ 0 by omega]) (by omega) hi hk hs hd
  rw [he]
  intro h
  have h0 := congrArg (fun x : Vec K => x 0) h
  simp [scale_at, basis_at, zero_at, Semiring.mul_one] at h0
  exact Field.zero_ne_one h0.symm

theorem infinite_dimension (xs : List (Vec K)) :
    ∃ (S : Vec K → Prop), LinearClosed S ∧ (∀ x ∈ xs, S x) ∧ ∃ x, ¬ S x := no_finite_spanning_list xs

end SimpleLocallySolvableAgent45

#print axioms SimpleLocallySolvableAgent45.schedule
#print axioms SimpleLocallySolvableAgent45.prod_bilinear
#print axioms SimpleLocallySolvableAgent45.prod_comm
#print axioms SimpleLocallySolvableAgent45.prod_lowers
#print axioms SimpleLocallySolvableAgent45.extract
#print axioms SimpleLocallySolvableAgent45.simple
#print axioms SimpleLocallySolvableAgent45.locally_finite
#print axioms SimpleLocallySolvableAgent45.finite_simple_sections

#print axioms SimpleLocallySolvableAgent45.locally_finite_list
#print axioms SimpleLocallySolvableAgent45.nonzero_product
#print axioms SimpleLocallySolvableAgent45.infinite_dimension
