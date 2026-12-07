import Std

/-! A Std-only verification of the horizontal annihilator argument for a
bounded-horizontal, bi-infinite-vertical double complex.  The family of
cochain groups, linear maps and anticommutativity laws are explicit data.
The theorem proves annihilation on actual cocycles modulo boundaries,
without assuming a spectral-sequence convergence or filtration axiom.

The second half proves vertical bottom injection for explicit diagonal
projection and transfer data. This is NOT a formalization of the group
algebra orbit lemma, tensor resolution, or construction of the transfer. -/
namespace Agent75Periodic

universe u v

structure Abelian (A : Type v) where
  zero : A
  add : A → A → A
  neg : A → A
  zero_add : ∀ x, add zero x = x
  add_zero : ∀ x, add x zero = x
  assoc : ∀ x y z, add (add x y) z = add x (add y z)
  comm : ∀ x y, add x y = add y x
  add_neg : ∀ x, add x (neg x) = zero
  neg_zero : neg zero = zero

structure DoubleComplex (R : Type u) (V : Nat → Type v) where
  A : ∀ j, Abelian (V j)
  smul : ∀ j, R → V j → V j
  one : R
  smul_one : ∀ j x, smul j one x = x
  smul_zero : ∀ j a, smul j a (A j).zero = (A j).zero
  smul_add : ∀ j a x y,
    smul j a ((A j).add x y) = (A j).add (smul j a x) (smul j a y)
  h : ∀ j, V (j+1) → V j
  v : ∀ (_n : Int) j, V j → V j
  h_zero : ∀ j, h j (A (j+1)).zero = (A j).zero
  v_zero : ∀ n j, v n j (A j).zero = (A j).zero
  h_add : ∀ j x y,
    h j ((A (j+1)).add x y) = (A j).add (h j x) (h j y)
  v_add : ∀ n j x y,
    v n j ((A j).add x y) = (A j).add (v n j x) (v n j y)
  h_neg : ∀ j x, h j ((A (j+1)).neg x) = (A j).neg (h j x)
  v_neg : ∀ n j x, v n j ((A j).neg x) = (A j).neg (v n j x)
  h_smul : ∀ j a x, h j (smul (j+1) a x) = smul j a (h j x)
  v_smul : ∀ n j a x, v n j (smul j a x) = smul j a (v n j x)
  h_sq : ∀ j x, h j (h (j+1) x) = (A j).zero
  v_sq : ∀ n j x, v (n+1) j (v n j x) = (A j).zero
  anti : ∀ n j x,
    (A j).add (h j (v n (j+1) x)) (v (n+1) j (h j x)) = (A j).zero

namespace DoubleComplex

variable {R : Type u} {V : Nat → Type v} (B : DoubleComplex R V)

abbrev Cochain := ∀ j, V j

def zeroC : Cochain (V := V) := fun j => (B.A j).zero

def addC (x y : Cochain (V := V)) : Cochain (V := V) :=
  fun j => (B.A j).add (x j) (y j)

def negC (x : Cochain (V := V)) : Cochain (V := V) :=
  fun j => (B.A j).neg (x j)

def smulC (a : R) (x : Cochain (V := V)) : Cochain (V := V) :=
  fun j => B.smul j a (x j)

def D (n : Int) (x : Cochain (V := V)) : Cochain (V := V) :=
  fun j => (B.A j).add (B.h j (x (j+1))) (B.v n j (x j))

def Cycle (n : Int) (x : Cochain (V := V)) : Prop :=
  ∀ j, B.D n x j = (B.A j).zero

def Below (l : Nat) (x : Cochain (V := V)) : Prop :=
  ∀ j, j < l → x j = (B.A j).zero

def HCycle (j : Nat) (z : V j) : Prop :=
  match j with
  | 0 => True
  | l+1 => B.h l z = (B.A l).zero

def BoundaryEq (n : Int) (x y : Cochain (V := V)) : Prop :=
  ∃ w : Cochain (V := V), ∀ j, x j = (B.A j).add (y j) (B.D (n-1) w j)

def IsBoundary (n : Int) (x : Cochain (V := V)) : Prop :=
  ∃ w : Cochain (V := V), ∀ j, x j = B.D (n-1) w j

-- A rearrangement and two cancellation laws, with no imported algebra library.
theorem rearrange (j : Nat) (a b c d : V j) :
    (B.A j).add ((B.A j).add a b) ((B.A j).add c d) =
    (B.A j).add ((B.A j).add a c) ((B.A j).add b d) := by
  rw [(B.A j).assoc, (B.A j).assoc, ← (B.A j).assoc b c d,
    (B.A j).comm b c, (B.A j).assoc c b d]

theorem neg_add (j : Nat) (a : V j) :
    (B.A j).add ((B.A j).neg a) a = (B.A j).zero := by
  rw [(B.A j).comm, (B.A j).add_neg]

theorem neg_sum (j : Nat) (a b : V j) :
    (B.A j).neg ((B.A j).add a b) = (B.A j).add ((B.A j).neg a) ((B.A j).neg b) := by
  let G := B.A j
  have h : G.add (G.add a b) (G.add (G.neg a) (G.neg b)) = G.zero := by
    change (B.A j).add ((B.A j).add a b) ((B.A j).add ((B.A j).neg a) ((B.A j).neg b)) = _
    rw [B.rearrange, (B.A j).add_neg, (B.A j).add_neg, (B.A j).zero_add]
  calc
    G.neg (G.add a b) = G.add (G.neg (G.add a b)) G.zero := (G.add_zero _).symm
    _ = G.add (G.neg (G.add a b)) (G.add (G.add a b) (G.add (G.neg a) (G.neg b))) := by rw [h]
    _ = G.add (G.add (G.neg (G.add a b)) (G.add a b)) (G.add (G.neg a) (G.neg b)) := (G.assoc _ _ _).symm
    _ = G.add (G.neg a) (G.neg b) := by
      rw [show G.add (G.neg (G.add a b)) (G.add a b) = G.zero from B.neg_add j _, G.zero_add]

theorem D_zero (n : Int) : B.D n B.zeroC = B.zeroC := by
  funext j
  simp [D, zeroC, B.h_zero, B.v_zero, (B.A j).zero_add]

theorem D_add (n : Int) (x y : Cochain (V := V)) :
    B.D n (B.addC x y) = B.addC (B.D n x) (B.D n y) := by
  funext j
  simp only [D, addC, B.h_add, B.v_add]
  exact B.rearrange j _ _ _ _

theorem D_neg (n : Int) (x : Cochain (V := V)) :
    B.D n (B.negC x) = B.negC (B.D n x) := by
  funext j
  simp only [D, negC, B.h_neg, B.v_neg]
  exact (B.neg_sum j _ _).symm

theorem D_smul (n : Int) (a : R) (x : Cochain (V := V)) :
    B.D n (B.smulC a x) = B.smulC a (B.D n x) := by
  funext j
  simp only [D, smulC, B.h_smul, B.v_smul, B.smul_add]

theorem D_sq (n : Int) (x : Cochain (V := V)) :
    B.D (n+1) (B.D n x) = B.zeroC := by
  funext j
  simp only [D, zeroC, B.h_add, B.v_add, B.h_sq, B.v_sq]
  rw [(B.A j).zero_add, (B.A j).add_zero, B.anti]

theorem cycle_smul (n : Int) (a : R) (x : Cochain (V := V)) (hx : B.Cycle n x) :
    B.Cycle n (B.smulC a x) := by
  intro j
  rw [B.D_smul]
  simp [smulC, hx j, B.smul_zero]

theorem boundary_cycle (n : Int) (w : Cochain (V := V)) : B.Cycle n (B.D (n-1) w) := by
  intro j
  have e := B.D_sq (n-1) w
  have hn : n - 1 + 1 = n := by omega
  rw [hn] at e
  rw [e]
  rfl

theorem cycle_correct (n : Int) (x w : Cochain (V := V)) (hx : B.Cycle n x) :
    B.Cycle n (B.addC x (B.negC (B.D (n-1) w))) := by
  intro j
  rw [B.D_add, B.D_neg]
  simp [addC, negC, hx j, B.boundary_cycle n w j, (B.A j).neg_zero, (B.A j).zero_add]

theorem correct_equiv (n : Int) (x w : Cochain (V := V)) :
    B.BoundaryEq n x (B.addC x (B.negC (B.D (n-1) w))) := by
  refine ⟨w, ?_⟩
  intro j
  simp only [addC, negC]
  rw [(B.A j).assoc, B.neg_add, (B.A j).add_zero]

theorem equiv_refl (n : Int) (x : Cochain (V := V)) : B.BoundaryEq n x x := by
  refine ⟨B.zeroC, ?_⟩
  intro j
  rw [B.D_zero]
  simp [zeroC, (B.A j).add_zero]

theorem equiv_trans (n : Int) (x y z : Cochain (V := V))
    (hxy : B.BoundaryEq n x y) (hyz : B.BoundaryEq n y z) : B.BoundaryEq n x z := by
  obtain ⟨w, hw⟩ := hxy
  obtain ⟨t, ht⟩ := hyz
  refine ⟨B.addC t w, ?_⟩
  intro j
  rw [hw j, ht j, B.D_add]
  exact (B.A j).assoc _ _ _

theorem equiv_smul (n : Int) (a : R) (x y : Cochain (V := V))
    (hxy : B.BoundaryEq n x y) : B.BoundaryEq n (B.smulC a x) (B.smulC a y) := by
  obtain ⟨w, hw⟩ := hxy
  refine ⟨B.smulC a w, ?_⟩
  intro j
  simp only [smulC, B.D_smul]
  rw [hw j, B.smul_add]

theorem leading_hcycle (n : Int) (l : Nat) (x : Cochain (V := V))
    (hx : B.Cycle n x) (hl : B.Below l x) : B.HCycle l (x l) := by
  cases l with
  | zero => trivial
  | succ l =>
    change B.h l (x (l+1)) = (B.A l).zero
    have he := hx l
    simp only [D] at he
    rw [hl l (by omega), B.v_zero, (B.A l).add_zero] at he
    exact he

def spike (l : Nat) (w : V l) : Cochain (V := V) :=
  fun j => if e : l = j then e ▸ w else (B.A j).zero

theorem spike_same (l : Nat) (w : V l) : B.spike l w l = w := by
  simp [spike]

theorem spike_other (l j : Nat) (w : V l) (h : l ≠ j) : B.spike l w j = (B.A j).zero := by
  simp [spike, h]

theorem spike_D_below (n : Int) (l j : Nat) (w : V (l+1)) (h : j < l) :
    B.D n (B.spike (l+1) w) j = (B.A j).zero := by
  simp only [D]
  rw [B.spike_other (l+1) (j+1) w (by omega), B.spike_other (l+1) j w (by omega),
    B.h_zero, B.v_zero, (B.A j).zero_add]

theorem spike_D_lead (n : Int) (l : Nat) (w : V (l+1)) :
    B.D n (B.spike (l+1) w) l = B.h l w := by
  simp only [D]
  rw [B.spike_same, B.spike_other (l+1) l w (by omega), B.v_zero, (B.A l).add_zero]

theorem below_smul (l : Nat) (a : R) (x : Cochain (V := V)) (h : B.Below l x) :
    B.Below l (B.smulC a x) := by
  intro j hj
  simp [smulC, h j hj, B.smul_zero]

theorem kill_leading (n : Int) (l : Nat) (x : Cochain (V := V))
    (hx : B.Cycle n x) (hl : B.Below l x) (w : V (l+1))
    (hw : B.h l w = x l) :
    ∃ y : Cochain (V := V), B.Cycle n y ∧ B.Below (l+1) y ∧ B.BoundaryEq n x y := by
  let z := B.spike (l+1) w
  let y := B.addC x (B.negC (B.D (n-1) z))
  refine ⟨y, B.cycle_correct n x z hx, ?_, B.correct_equiv n x z⟩
  intro j hj
  by_cases h : j = l
  · subst j
    simp only [y, addC, negC, z, B.spike_D_lead, hw]
    exact (B.A l).add_neg _
  · have hjl : j < l := by omega
    simp only [y, addC, negC, z, hl j hjl, B.spike_D_below (n-1) l j w hjl,
      (B.A j).neg_zero, (B.A j).zero_add]

-- Ordered action of a list of scalars. In an R-module this is multiplication
-- by their product; no commutativity is needed for the elimination argument.
def actList (B : DoubleComplex R V) (xs : List R) (x : Cochain (V := V)) : Cochain (V := V) :=
  match xs with
  | [] => x
  | a :: as => actList B as (B.smulC a x)

theorem actList_equiv (n : Int) (xs : List R) (x y : Cochain (V := V))
    (h : B.BoundaryEq n x y) : B.BoundaryEq n (B.actList xs x) (B.actList xs y) := by
  induction xs generalizing x y with
  | nil => exact h
  | cons a xs ih =>
    exact ih _ _ (B.equiv_smul n a x y h)

-- Each I-factor advances the lowest possible horizontal degree by one.
theorem low_eliminate (I : R → Prop) (b : Nat)
    (kill : ∀ j, j ≤ b → ∀ (a : R), I a → ∀ z : V j,
      B.HCycle j z → ∃ w : V (j+1), B.h j w = B.smul j a z)
    (n : Int) (xs : List R) (l : Nat) (x : Cochain (V := V))
    (hlen : l + xs.length ≤ b+1) (hi : ∀ a ∈ xs, I a)
    (hx : B.Cycle n x) (hl : B.Below l x) :
    ∃ y : Cochain (V := V), B.Cycle n y ∧ B.Below (l + xs.length) y ∧
      B.BoundaryEq n (B.actList xs x) y := by
  induction xs generalizing l x with
  | nil =>
    refine ⟨x, hx, ?_, B.equiv_refl n x⟩
    simpa using hl
  | cons a xs ih =>
    have hb : l ≤ b := by simp at hlen; omega
    have ha : I a := hi a (by simp)
    obtain ⟨w, hw⟩ := kill l hb a ha (x l) (B.leading_hcycle n l x hx hl)
    obtain ⟨z, hz, hzl, heq⟩ := B.kill_leading n l (B.smulC a x)
      (B.cycle_smul n a x hx) (B.below_smul l a x hl) w hw
    obtain ⟨y, hy, hyl, hyEq⟩ := ih (l+1) z (by simp at hlen; omega)
      (fun a ha => hi a (by simp [ha])) hz hzl
    refine ⟨y, hy, ?_, ?_⟩
    · have h : l + (a :: xs).length = l+1+xs.length := by simp; omega
      rw [h]
      exact hyl
    · exact B.equiv_trans n _ _ _ (B.actList_equiv n xs _ _ heq) hyEq

-- Higher horizontal homology vanishes, so no additional scalar factors
-- are needed there.
theorem high_eliminate (b : Nat)
    (exactHigh : ∀ j, b < j → ∀ z : V j, B.HCycle j z → ∃ w : V (j+1), B.h j w = z)
    (n : Int) (steps l : Nat) (x : Cochain (V := V))
    (hbl : b < l) (hx : B.Cycle n x) (hl : B.Below l x) :
    ∃ y : Cochain (V := V), B.Cycle n y ∧ B.Below (l+steps) y ∧ B.BoundaryEq n x y := by
  induction steps generalizing l x with
  | zero => exact ⟨x, hx, by simpa using hl, B.equiv_refl n x⟩
  | succ steps ih =>
    obtain ⟨w, hw⟩ := exactHigh l hbl (x l) (B.leading_hcycle n l x hx hl)
    obtain ⟨z, hz, hzl, heq⟩ := B.kill_leading n l x hx hl w hw
    obtain ⟨y, hy, hyl, hyEq⟩ := ih (l+1) z (by omega) hz hzl
    refine ⟨y, hy, ?_, B.equiv_trans n _ _ _ heq hyEq⟩
    have h : l + (steps+1) = l+1+steps := by omega
    rw [h]
    exact hyl

-- The actual horizontal annihilation theorem for a bounded bicomplex.
-- `top` is the maximum horizontal chain degree, `b` the maximum degree
-- of possibly nonzero horizontal homology. Exactly b+1 ideal actions
-- suffice on every total cocycle, even with bi-infinite vertical degree.
theorem horizontal_annihilation (I : R → Prop) (b top : Nat) (hbt : b ≤ top)
    (zeroAbove : ∀ j, top < j → ∀ z : V j, z = (B.A j).zero)
    (kill : ∀ j, j ≤ b → ∀ (a : R), I a → ∀ z : V j,
      B.HCycle j z → ∃ w : V (j+1), B.h j w = B.smul j a z)
    (exactHigh : ∀ j, b < j → ∀ z : V j, B.HCycle j z → ∃ w : V (j+1), B.h j w = z)
    (n : Int) (xs : List R) (x : Cochain (V := V))
    (hlen : xs.length = b+1) (hi : ∀ a ∈ xs, I a) (hx : B.Cycle n x) :
    B.IsBoundary n (B.actList xs x) := by
  have h0 : B.Below 0 x := by intro j hj; omega
  obtain ⟨z, hz, hzl, heq⟩ := B.low_eliminate I b kill n xs 0 x (by omega) hi hx h0
  have hzl' : B.Below (b+1) z := by simpa [hlen] using hzl
  obtain ⟨y, hy, hyl, heq2⟩ := B.high_eliminate b exactHigh n (top-b) (b+1) z (by omega) hz hzl'
  have y0 : ∀ j, y j = (B.A j).zero := by
    intro j
    by_cases hj : j ≤ top
    · exact hyl j (by omega)
    · exact zeroAbove j (by omega) (y j)
  obtain ⟨w, hw⟩ := B.equiv_trans n _ _ _ heq heq2
  refine ⟨w, ?_⟩
  intro j
  rw [hw j, y0 j, (B.A j).zero_add]

-- Support arithmetic for the other filtration: no d_l with 0<l<q can
-- connect horizontal multiples of q, regardless of the vertical degree.
theorem no_short_differential (q i j ell : Nat) (_hq : 0 < q)
    (hell : 0 < ell) (hsmall : ell < q) : q*i ≠ q*j+ell := by
  intro h
  have hd : q ∣ ell := by
    have hdiv1 : q ∣ q*i := ⟨i, rfl⟩
    have hdiv2 : q ∣ q*j := ⟨j, rfl⟩
    have hdiv3 : q ∣ q*j+ell := h ▸ hdiv1
    exact (Nat.dvd_add_iff_right hdiv2).mpr hdiv3
  obtain ⟨a, ha⟩ := hd
  cases a with
  | zero => simp at ha; omega
  | succ a =>
    rw [Nat.mul_succ] at ha
    omega

#print axioms D_sq
#print axioms leading_hcycle
#print axioms kill_leading
#print axioms low_eliminate
#print axioms high_eliminate
#print axioms horizontal_annihilation
#print axioms no_short_differential

end DoubleComplex

/-! The vertical calculation can also be expressed without spectral sequences.
`DiagonalData` records the orbit decomposition and the actual q-step lifts.
Its exactness and lift equations are proved analytically in the manuscript
by the nilpotent operator and rank-one disks.  The following kernel proof
shows that the bottom diagonal modulo the transfer image injects into total
homology. In particular no unspecified higher differential can kill it. -/
namespace DoubleComplex

variable {R : Type u} {V : Nat → Type v} (B : DoubleComplex R V)

def Bound (l : Nat) (x : Cochain (V := V)) : Prop :=
  ∀ j, l ≤ j → x j = (B.A j).zero

def subC (x y : Cochain (V := V)) : Cochain (V := V) := B.addC x (B.negC y)

theorem sub_eq_zero (j : Nat) (a b : V j)
    (he : (B.A j).add a ((B.A j).neg b) = (B.A j).zero) : a = b := by
  let G := B.A j
  change G.add a (G.neg b) = G.zero at he
  calc
    a = G.add a G.zero := (G.add_zero _).symm
    _ = G.add a (G.add (G.neg b) b) := by rw [show G.add (G.neg b) b = G.zero from B.neg_add j b]
    _ = G.add (G.add a (G.neg b)) b := (G.assoc _ _ _).symm
    _ = b := by rw [he, G.zero_add]

theorem D_sub (n : Int) (x y : Cochain (V := V)) :
    B.D n (B.subC x y) = B.subC (B.D n x) (B.D n y) := by
  simp [subC, B.D_add, B.D_neg]

theorem bound_sub (l : Nat) (x y : Cochain (V := V))
    (hx : B.Bound l x) (hy : B.Bound l y) : B.Bound l (B.subC x y) := by
  intro j hj
  simp [subC, addC, negC, hx j hj, hy j hj, (B.A j).neg_zero, (B.A j).zero_add]

theorem bound_weaken (l m : Nat) (x : Cochain (V := V)) (hl : B.Bound l x)
    (hlm : l ≤ m) : B.Bound m x := by
  intro j hj
  exact hl j (by omega)

theorem D_bound (n : Int) (l : Nat) (x : Cochain (V := V)) (hx : B.Bound l x) :
    B.Bound l (B.D n x) := by
  intro j hj
  simp [D, hx j hj, hx (j+1) (by omega : l ≤ j+1), B.h_zero, B.v_zero, (B.A j).zero_add]

theorem top_D (n : Int) (l : Nat) (x : Cochain (V := V))
    (hx : B.Bound (l+1) x) : B.D n x l = B.v n l (x l) := by
  simp [D, hx (l+1) (by omega), B.h_zero, (B.A l).zero_add]

theorem spike_bound (l : Nat) (w : V l) : B.Bound (l+1) (B.spike l w) := by
  intro j hj
  exact B.spike_other l j w (by omega)

theorem spike_D_top (n : Int) (l : Nat) (w : V l) :
    B.D n (B.spike l w) l = B.v n l w := by
  rw [B.top_D n l _ (B.spike_bound l w), B.spike_same]

theorem remove_top (n : Int) (l : Nat) (x : Cochain (V := V))
    (hx : B.Bound (l+1) x) (w : V l) (hw : B.v (n-1) l w = x l) :
    ∃ y : Cochain (V := V), B.Bound l y ∧ B.D n y = B.D n x := by
  let z := B.spike l w
  let y := B.subC x (B.D (n-1) z)
  have hz : B.Bound (l+1) z := B.spike_bound l w
  have hy : B.Bound (l+1) y := B.bound_sub _ _ _ hx (B.D_bound _ _ _ hz)
  refine ⟨y, ?_, ?_⟩
  · intro j hj
    by_cases h : j=l
    · subst j
      simp only [y, subC, addC, negC, z, B.spike_D_top, hw]
      exact (B.A l).add_neg _
    · exact hy j (by omega)
  · have hh := B.D_sq (n-1) z
    have he : n-1+1=n := by omega
    rw [he] at hh
    simp only [y, B.D_sub, hh]
    funext j
    simp [subC, addC, negC, zeroC, (B.A j).neg_zero, (B.A j).add_zero]

end DoubleComplex

structure DiagonalData {R : Type u} {V : Nat → Type v} (B : DoubleComplex R V) where
  q : Nat
  q_pos : 0 < q
  proj : ∀ j, V j → V j
  proj_zero : ∀ j, proj j (B.A j).zero = (B.A j).zero
  proj_add : ∀ j x y, proj j ((B.A j).add x y) = (B.A j).add (proj j x) (proj j y)
  proj_neg : ∀ j x, proj j ((B.A j).neg x) = (B.A j).neg (proj j x)
  proj_idem : ∀ j x, proj j (proj j x) = proj j x
  proj_v : ∀ n j x, proj j (B.v n j x) = (B.A j).zero
  v_proj : ∀ n j x, B.v n j (proj j x) = (B.A j).zero
  off_diag : ∀ j, ¬ q ∣ j → ∀ x, proj j x = (B.A j).zero
  v_exact : ∀ n j x, B.v n j x = (B.A j).zero → proj j x = (B.A j).zero →
    ∃ w, B.v (n-1) j w = x
  transfer : ∀ (_n : Int) i, V (q*(i+1)) → V (q*i)
  transfer_zero : ∀ n i, transfer n i (B.A (q*(i+1))).zero = (B.A (q*i)).zero
  -- A q-step lift of any diagonal representative. The diagonal component
  -- of its boundary is the computed transfer (Frobenius matrix up to unit).
  lift : ∀ n i (a : V (q*(i+1))), proj (q*(i+1)) a = a →
    ∃ w : DoubleComplex.Cochain (V := V),
      B.Bound (q*(i+1)+1) w ∧ w (q*(i+1)) = a ∧
      B.Bound (q*i+1) (B.D n w) ∧ proj (q*i) (B.D n w (q*i)) = transfer n i a
  -- Exactness of the transferred complex at positive diagonal degrees.
  transfer_exact : ∀ n i (a : V (q*(i+1))), proj (q*(i+1)) a = a →
    transfer n i a = (B.A (q*i)).zero →
    ∃ b : V (q*(i+2)), proj (q*(i+2)) b = b ∧ transfer (n-1) (i+1) b = a

namespace DiagonalData

variable {R : Type u} {V : Nat → Type v} {B : DoubleComplex R V} (E : DiagonalData B)

open DoubleComplex

-- If the leading diagonal component vanishes and the boundary is lower,
-- a vertical preimage removes the leading term without changing D x.
theorem eliminate_top (n : Int) (l : Nat) (x : Cochain (V := V))
    (hx : B.Bound (l+1) x) (hd : B.Bound l (B.D n x))
    (hp : E.proj l (x l) = (B.A l).zero) :
    ∃ y : Cochain (V := V), B.Bound l y ∧ B.D n y = B.D n x := by
  have hv : B.v n l (x l) = (B.A l).zero := by
    rw [← B.top_D n l x hx]
    exact hd l (by omega)
  obtain ⟨w, hw⟩ := E.v_exact n l (x l) hv hp
  exact B.remove_top n l x hx w hw

-- Eliminate an entire interval of non-diagonal horizontal degrees.
theorem eliminate_gap (n : Int) (low steps : Nat) (x : Cochain (V := V))
    (hx : B.Bound (low+steps+1) x) (hd : B.Bound (low+1) (B.D n x))
    (gap : ∀ j, low < j → j ≤ low+steps → ¬ E.q ∣ j) :
    ∃ y : Cochain (V := V), B.Bound (low+1) y ∧ B.D n y = B.D n x := by
  induction steps generalizing x with
  | zero => exact ⟨x, by simpa using hx, rfl⟩
  | succ steps ih =>
    let l := low+(steps+1)
    have hp : E.proj l (x l) = (B.A l).zero := E.off_diag l (gap l (by dsimp [l]; omega) (by dsimp [l]; omega)) _
    obtain ⟨z, hz, he⟩ := E.eliminate_top n l x hx (B.bound_weaken _ _ _ hd (by dsimp [l]; omega)) hp
    obtain ⟨y, hy, he2⟩ := ih z (by simpa [l, Nat.add_assoc] using hz)
      (by rw [he]; exact hd) (fun j hj hle => gap j hj (by omega))
    exact ⟨y, hy, he2.trans he⟩

-- Between consecutive multiples of q there is no other multiple.
theorem gap_between (i j : Nat) (h1 : E.q*i < j) (h2 : j < E.q*(i+1)) : ¬ E.q ∣ j := by
  intro h
  obtain ⟨k, hk⟩ := h
  have hk1 : i < k := by
    by_cases hlt : i < k
    · exact hlt
    · have hle : k ≤ i := by omega
      have hm := Nat.mul_le_mul_left E.q hle
      omega
  have hk2 : k < i+1 := by
    by_cases hlt : k < i+1
    · exact hlt
    · have hle : i+1 ≤ k := by omega
      have hm := Nat.mul_le_mul_left E.q hle
      omega
  omega

-- A top diagonal class, and a lift realizing the transfer. If D x is
-- supported strictly below the top, then the projection of D x at the
-- next diagonal degree MUST be the transferred class whenever D x has
-- no intervening support. This directly proves well-definedness of the
-- first q-step differential in the situation used by the theorem.
theorem transfer_detect (n : Int) (i : Nat) (x : Cochain (V := V))
    (hx : B.Bound (E.q*(i+1)+1) x)
    (hd : B.Bound (E.q*i+1) (B.D n x)) :
    E.proj (E.q*i) (B.D n x (E.q*i)) =
      E.transfer n i (E.proj (E.q*(i+1)) (x (E.q*(i+1)))) := by
  let low := E.q*i
  let high := E.q*(i+1)
  have hhigh : high = low+E.q := by simp [high, low, Nat.mul_succ]
  let a := E.proj high (x high)
  have ha : E.proj high a = a := E.proj_idem high _
  obtain ⟨w, hw, hwtop, hwd, hwpr⟩ := E.lift n i a ha
  let z := B.subC x w
  have hz : B.Bound (high+1) z := B.bound_sub _ _ _ hx hw
  have hzd : B.Bound (low+1) (B.D n z) := by
    change B.Bound (low+1) (B.D n (B.subC x w))
    rw [B.D_sub]
    exact B.bound_sub _ _ _ hd hwd
  have hzp : E.proj high (z high) = (B.A high).zero := by
    change E.proj high ((B.A high).add (x high) ((B.A high).neg (w high))) = _
    rw [E.proj_add, E.proj_neg, hwtop, ha]
    exact (B.A high).add_neg _
  obtain ⟨z1, hz1, he1⟩ := E.eliminate_top n high z hz
    (B.bound_weaken _ _ _ hzd (by change low+1 ≤ high; have hp := E.q_pos; omega)) hzp
  have hstep : low+(E.q-1)+1=high := by have hp := E.q_pos; omega
  obtain ⟨y, hy, he2⟩ := E.eliminate_gap n low (E.q-1) z1
    (by rw [hstep]; exact hz1) (by rw [he1]; exact hzd)
    (fun j hj hj' => E.gap_between i j hj (by have hp := E.q_pos; omega))
  have hpy : E.proj low (B.D n y low) = (B.A low).zero := by
    rw [B.top_D n low y hy, E.proj_v]
  have hpz : E.proj low (B.D n z low) = (B.A low).zero := by
    rw [← he1, ← he2]; exact hpy
  change E.proj low (B.D n (B.subC x w) low) = _ at hpz
  rw [B.D_sub] at hpz
  change E.proj low ((B.A low).add (B.D n x low) ((B.A low).neg (B.D n w low))) = _ at hpz
  rw [E.proj_add, E.proj_neg] at hpz
  have he := B.sub_eq_zero low _ _ hpz
  exact he.trans hwpr

-- Kernel of bottom diagonal inclusion: a bottom-supported diagonal total
-- boundary is already a transfer boundary. Strong induction eliminates
-- all possible higher diagonal components of its preimage.
theorem bottom_boundary_image (n : Int) (a : V 0)
    (ha : E.proj 0 a = a) (x : Cochain (V := V))
    (l : Nat) (hx : B.Bound l x) (hd : B.D n x = B.spike 0 a) :
    ∃ b : V (E.q*(0+1)), E.proj (E.q*(0+1)) b = b ∧
      E.transfer n 0 b = (show V (E.q*0) from by simpa using a) := by
  induction l using Nat.strongRecOn generalizing x with
  | ind l ih =>
    have zero_case (hza : a = (B.A 0).zero) :
        ∃ b : V (E.q*(0+1)), E.proj (E.q*(0+1)) b = b ∧
          E.transfer n 0 b = (show V (E.q*0) from by simpa using a) := by
      refine ⟨(B.A (E.q*(0+1))).zero, E.proj_zero _, ?_⟩
      rw [E.transfer_zero]
      simpa using hza.symm
    cases l with
    | zero =>
      have x0 : x = B.zeroC := by funext j; exact hx j (by omega)
      rw [x0, B.D_zero] at hd
      have he := congrFun hd 0
      rw [B.spike_same] at he
      exact zero_case he.symm
    | succ l =>
      by_cases hl : l=0
      · subst l
        have he : E.proj 0 (B.D n x 0) = (B.A 0).zero := by
          rw [B.top_D n 0 x hx, E.proj_v]
        rw [hd, B.spike_same, ha] at he
        exact zero_case he
      · have hb : B.Bound l (B.D n x) := by
          rw [hd]
          exact B.bound_weaken 1 l _ (B.spike_bound 0 a) (by omega)
        by_cases hm : E.q ∣ l
        · obtain ⟨k, hk⟩ := hm
          cases k with
          | zero => simp at hk; contradiction
          | succ i =>
            have hlq : l=E.q*(i+1) := hk
            let low := E.q*i
            have hlow : low < l := by
              have hp := E.q_pos
              rw [hlq, Nat.mul_succ]
              dsimp [low]
              omega
            have hxq : B.Bound (E.q*(i+1)+1) x := by rw [← hlq]; exact hx
            have hdq : B.Bound (low+1) (B.D n x) := by
              rw [hd]
              exact B.bound_weaken 1 _ _ (B.spike_bound 0 a) (by omega)
            let z := E.proj (E.q*(i+1)) (x (E.q*(i+1)))
            have hz : E.proj (E.q*(i+1)) z=z := E.proj_idem _ _
            have hdetect := E.transfer_detect n i x hxq hdq
            by_cases hi : i=0
            · subst i
              refine ⟨z, hz, ?_⟩
              rw [hd] at hdetect
              change E.proj 0 (B.spike 0 a 0) = E.transfer n 0 z at hdetect
              rw [B.spike_same, ha] at hdetect
              exact hdetect.symm
            · have hlowpos : 0 < E.q*i := Nat.mul_pos E.q_pos (by omega)
              have ht : E.transfer n i z = (B.A (E.q*i)).zero := by
                rw [hd, B.spike_other 0 (E.q*i) a (by omega), E.proj_zero] at hdetect
                exact hdetect.symm
              obtain ⟨b, hbdiag, hbt⟩ := E.transfer_exact n i z hz ht
              obtain ⟨w, hw, hwtop, hwd, hwpr⟩ := E.lift (n-1) (i+1) b hbdiag
              let x1 := B.subC x (B.D (n-1) w)
              have h1 : B.Bound (l+1) x1 := B.bound_sub _ _ _ hx (by rw [hlq]; exact hwd)
              have h1d : B.D n x1 = B.D n x := by
                have hs := B.D_sq (n-1) w
                have hn : n-1+1=n := by omega
                rw [hn] at hs
                simp only [x1, B.D_sub, hs]
                funext j
                simp [subC, addC, negC, zeroC, (B.A j).neg_zero, (B.A j).add_zero]
              have h1pr : E.proj l (x1 l) = (B.A l).zero := by
                rw [hlq]
                change E.proj (E.q*(i+1)) ((B.A (E.q*(i+1))).add (x (E.q*(i+1)))
                  ((B.A (E.q*(i+1))).neg (B.D (n-1) w (E.q*(i+1))))) = _
                rw [E.proj_add, E.proj_neg, hwpr, hbt]
                exact (B.A (E.q*(i+1))).add_neg _
              obtain ⟨y, hy, hyd⟩ := E.eliminate_top n l x1 h1 (by rw [h1d]; exact hb) h1pr
              exact ih l (by omega) y hy (hyd.trans (h1d.trans hd))
        · obtain ⟨y, hy, hyd⟩ := E.eliminate_top n l x hx hb (E.off_diag l hm _)
          exact ih l (by omega) y hy (hyd.trans hd)

-- Ordered scalar action on the bottom diagonal.  Projection compatibility
-- is an explicit hypothesis, valid for the coordinate projection of a
-- direct-sum orbit decomposition over the scalar ring.
def actBottom (xs : List R) (a : V 0) : V 0 :=
  match xs with
  | [] => a
  | r :: rs => actBottom rs (B.smul 0 r a)

theorem actList_spike (xs : List R) (a : V 0) :
    B.actList xs (B.spike 0 a) = B.spike 0 (actBottom (B := B) xs a) := by
  induction xs generalizing a with
  | nil => rfl
  | cons r rs ih =>
    have he : B.smulC r (B.spike 0 a) = B.spike 0 (B.smul 0 r a) := by
      funext j
      by_cases hj : j=0
      · subst j; simp [DoubleComplex.smulC, B.spike_same]
      · rw [B.spike_other 0 j _ (by omega)]
        simp [DoubleComplex.smulC, B.spike_other 0 j a (by omega : 0 ≠ j), B.smul_zero]
    change B.actList rs (B.smulC r (B.spike 0 a)) = _
    rw [he, ih]
    rfl

theorem actBottom_diagonal
    (proj_smul : ∀ j r z, E.proj j (B.smul j r z) = B.smul j r (E.proj j z))
    (xs : List R) (a : V 0) (ha : E.proj 0 a = a) :
    E.proj 0 (actBottom (B := B) xs a) = actBottom (B := B) xs a := by
  induction xs generalizing a with
  | nil => exact ha
  | cons r rs ih =>
    apply ih
    rw [proj_smul, ha]

-- Main assembled theorem, with the exact analytic bridge stated as data:
-- every b+1 annihilator actions on a bottom diagonal representative land
-- in the image of the q-step transfer. No spectral sequence axiom is used.
theorem bottom_annihilation (I : R → Prop) (b top : Nat) (hbt : b ≤ top)
    (zeroAbove : ∀ j, top < j → ∀ z : V j, z = (B.A j).zero)
    (kill : ∀ j, j ≤ b → ∀ (r : R), I r → ∀ z : V j,
      B.HCycle j z → ∃ w : V (j+1), B.h j w = B.smul j r z)
    (exactHigh : ∀ j, b < j → ∀ z : V j, B.HCycle j z → ∃ w : V (j+1), B.h j w = z)
    (proj_smul : ∀ j r z, E.proj j (B.smul j r z) = B.smul j r (E.proj j z))
    (n : Int) (xs : List R) (a : V 0) (ha : E.proj 0 a = a)
    (hlen : xs.length = b+1) (hi : ∀ r ∈ xs, I r) :
    ∃ c : V (E.q*(0+1)), E.proj (E.q*(0+1)) c = c ∧
      E.transfer (n-1) 0 c = (show V (E.q*0) from by simpa using actBottom (B := B) xs a) := by
  have hz : B.Cycle n (B.spike 0 a) := by
    intro j
    by_cases hj : j=0
    · subst j
      rw [B.spike_D_top n 0 a, ← ha]
      exact E.v_proj _ _ _
    · exact B.D_bound n 1 _ (B.spike_bound 0 a) j (by omega)
  obtain ⟨w, hw⟩ := B.horizontal_annihilation I b top hbt zeroAbove kill exactHigh n xs _ hlen hi hz
  have he : B.D (n-1) w = B.spike 0 (actBottom (B := B) xs a) := by
    rw [← actList_spike (B := B)]
    exact (funext hw).symm
  have hdiag := E.actBottom_diagonal proj_smul xs a ha
  exact E.bottom_boundary_image (n-1) _ hdiag w (top+1) (fun j hj => zeroAbove j (by omega) _) he

#print axioms DoubleComplex.remove_top
#print axioms eliminate_gap
#print axioms transfer_detect
#print axioms bottom_boundary_image
#print axioms bottom_annihilation

end DiagonalData
end Agent75Periodic
