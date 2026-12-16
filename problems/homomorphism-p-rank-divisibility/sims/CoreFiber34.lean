import Std

namespace CoreFiber34

universe u v

class GroupOps (G : Type u) where
  one : G
  mul : G → G → G
  inv : G → G
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  one_mul : ∀ a, mul one a = a
  mul_one : ∀ a, mul a one = a
  inv_mul : ∀ a, mul (inv a) a = one
  mul_inv : ∀ a, mul a (inv a) = one

section Group
variable {G : Type u} [GroupOps G]
local infixl:70 " *₀ " => GroupOps.mul (G := G)
local postfix:max " ⁻¹₀" => GroupOps.inv (G := G)
local notation "ε" => GroupOps.one (G := G)

@[simp] theorem one_mul (a : G) : ε *₀ a = a := GroupOps.one_mul a
@[simp] theorem mul_one (a : G) : a *₀ ε = a := GroupOps.mul_one a
@[simp] theorem inv_mul (a : G) : a⁻¹₀ *₀ a = ε := GroupOps.inv_mul a
@[simp] theorem mul_inv (a : G) : a *₀ a⁻¹₀ = ε := GroupOps.mul_inv a

theorem assoc (a b c : G) : (a *₀ b) *₀ c = a *₀ (b *₀ c) := GroupOps.assoc a b c

@[simp] theorem inv_mul_assoc (a b : G) : a⁻¹₀ *₀ (a *₀ b) = b := by
  rw [← assoc, inv_mul, one_mul]

@[simp] theorem mul_inv_assoc (a b : G) : a *₀ (a⁻¹₀ *₀ b) = b := by
  rw [← assoc, mul_inv, one_mul]

theorem left_inv_unique (a b : G) (h : b *₀ a = ε) : b = a⁻¹₀ := by
  calc
    b = b *₀ (a *₀ a⁻¹₀) := by simp
    _ = (b *₀ a) *₀ a⁻¹₀ := (assoc _ _ _).symm
    _ = a⁻¹₀ := by rw [h]; simp

@[simp] theorem inv_inv (a : G) : a⁻¹₀⁻¹₀ = a :=
  (left_inv_unique a⁻¹₀ a (mul_inv a)).symm

@[simp] theorem inv_prod (a b : G) : (a *₀ b)⁻¹₀ = b⁻¹₀ *₀ a⁻¹₀ := by
  symm
  apply left_inv_unique
  rw [assoc, ← assoc a⁻¹₀ a b]
  simp

def conj (g x : G) : G := (g *₀ x) *₀ g⁻¹₀

@[simp] theorem conj_one (x : G) : conj ε x = x := by
  have h : (ε : G)⁻¹₀ = ε := (left_inv_unique ε ε (one_mul ε)).symm
  simp [conj, h]

theorem conj_comp (a b x : G) : conj (a *₀ b) x = conj a (conj b x) := by
  simp only [conj, inv_prod, assoc]

theorem conj_mul (g x y : G) : conj g (x *₀ y) = conj g x *₀ conj g y := by
  unfold conj
  simp only [assoc]
  rw [← assoc g⁻¹₀ g (y *₀ g⁻¹₀)]
  simp

@[simp] theorem conj_inv_cancel (g x : G) : conj g⁻¹₀ (conj g x) = x := by
  rw [← conj_comp, inv_mul, conj_one]

@[simp] theorem conj_cancel_inv (g x : G) : conj g (conj g⁻¹₀ x) = x := by
  rw [← conj_comp, mul_inv, conj_one]

theorem conj_inverse (g x : G) : conj g x⁻¹₀ = (conj g x)⁻¹₀ := by
  apply Eq.symm
  symm
  apply left_inv_unique
  rw [← conj_mul, inv_mul]
  simp [conj]

def Normalizes (g : G) (S : G → Prop) : Prop := ∀ x, S (conj g x) ↔ S x

structure Subgroup34 where
  mem : G → Prop
  one_mem : mem ε
  mul_mem : ∀ {a b}, mem a → mem b → mem (a *₀ b)
  inv_mem : ∀ {a}, mem a → mem a⁻¹₀

theorem normalize_inv {g : G} {S : G → Prop} (h : Normalizes g S) :
    Normalizes g⁻¹₀ S := by
  intro x
  have h' := h (conj g⁻¹₀ x)
  simpa only [conj_cancel_inv] using h'.symm

theorem subgroup_normalizes (D : Subgroup34 (G := G)) {g : G} (hg : D.mem g) :
    Normalizes g D.mem := by
  intro x
  constructor
  · intro hx
    have h := D.mul_mem (D.mul_mem (D.inv_mem hg) hx) hg
    simpa [conj, assoc] using h
  · intro hx
    exact D.mul_mem (D.mul_mem hg hx) (D.inv_mem hg)

-- Literal core: intersection of conjugates, represented by inverse tests.
def Core {P : Type v} (f : P → G) (D : G → Prop) (a : G) : Prop :=
  ∀ i, D (conj (f i)⁻¹₀ a)

def Twist {P : Type v} (f b : P → G) (i : P) : G := b i *₀ f i

-- Multiplying f(i) by an element normalizing that conjugate preserves it.
theorem twist_core {P : Type v} (f b : P → G) (D : G → Prop)
    (hn : ∀ i, Normalizes (conj (f i)⁻¹₀ (b i)) D) (a : G) :
    Core (Twist f b) D a ↔ Core f D a := by
  have hc : ∀ i, D (conj (Twist f b i)⁻¹₀ a) ↔ D (conj (f i)⁻¹₀ a) := by
    intro i
    have h := normalize_inv (hn i) (conj (f i)⁻¹₀ a)
    rw [← conj_inverse] at h
    have he : conj (conj (f i)⁻¹₀ (b i)⁻¹₀) (conj (f i)⁻¹₀ a) =
        conj (Twist f b i)⁻¹₀ a := by
      rw [← conj_comp]
      have hm : conj (f i)⁻¹₀ (b i)⁻¹₀ *₀ (f i)⁻¹₀ = (Twist f b i)⁻¹₀ := by
        simp [conj, Twist, assoc]
      rw [hm]
    rw [he] at h
    exact h
  constructor <;> intro ha i
  · exact (hc i).mp (ha i)
  · exact (hc i).mpr (ha i)

-- All B-lifts preserve the original E-core and auxiliary D-core whenever
-- B is invariant under the image and B lies in D, which normalizes E.
theorem auxiliary_twist_preserves_both {P : Type v} (f b : P → G)
    (B D : Subgroup34 (G := G)) (E : G → Prop)
    (hb : ∀ i, B.mem (b i))
    (hstable : ∀ i a, B.mem a → B.mem (conj (f i)⁻¹₀ a))
    (hBD : ∀ a, B.mem a → D.mem a)
    (hDE : ∀ a, D.mem a → Normalizes a E) (x : G) :
    (Core (Twist f b) E x ↔ Core f E x) ∧
    (Core (Twist f b) D.mem x ↔ Core f D.mem x) := by
  have hmem : ∀ i, D.mem (conj (f i)⁻¹₀ (b i)) :=
    fun i => hBD _ (hstable i _ (hb i))
  exact ⟨twist_core f b E (fun i => hDE _ (hmem i)) x,
    twist_core f b D.mem (fun i => subgroup_normalizes D (hmem i)) x⟩

-- Conversely the T-twists preserve D whenever the image conjugates
-- each twisting value into E and E normalizes D.
theorem original_twist_preserves_auxiliary {P : Type v} (f b : P → G)
    (E D : G → Prop) (hb : ∀ i, Core f E (b i))
    (hED : ∀ a, E a → Normalizes a D) (x : G) :
    Core (Twist f b) D x ↔ Core f D x :=
  twist_core f b D (fun i => hED _ (hb i i)) x

-- Centralizer of the quotient map, written as a commutator membership test.
def CentralizesModulo {P : Type v} (f : P → G) (B : G → Prop) (e : G) : Prop :=
  ∀ i, B (conj (f i)⁻¹₀ e *₀ e⁻¹₀)

-- Exact kernel identity: E_c intersect E_B = E_c intersect B.
-- Here C is E_c, B is the core of D, and C is contained in D.
theorem centralizer_kernel {P : Type v} (f : P → G) (B D : Subgroup34 (G := G))
    (C : G → Prop) (hCD : ∀ e, C e → D.mem e)
    (hBD : ∀ e, B.mem e → D.mem e)
    (hCore : ∀ e, B.mem e ↔ Core f D.mem e)
    (hStable : ∀ i e, B.mem e → B.mem (conj (f i)⁻¹₀ e)) (e : G) :
    (C e ∧ CentralizesModulo f B.mem e) ↔ (C e ∧ B.mem e) := by
  constructor
  · rintro ⟨hc, he⟩
    refine ⟨hc, (hCore e).mpr ?_⟩
    intro i
    have hh := D.mul_mem (hBD _ (he i)) (hCD e hc)
    simpa [assoc] using hh
  · rintro ⟨hc, hb⟩
    exact ⟨hc, fun i => B.mul_mem (hStable i e hb) (B.inv_mem hb)⟩

-- T-twists commute with E, so preserve the quotient centralizer test.
theorem centralizesModulo_original_twist {P : Type v} (f b : P → G)
    (B : G → Prop) (e : G) (hc : ∀ i, conj (b i)⁻¹₀ e = e) :
    CentralizesModulo (Twist f b) B e ↔ CentralizesModulo f B e := by
  simp only [CentralizesModulo, Twist, inv_prod, conj_comp, hc]

end Group

-- General module presentation gap: a square matrix with entries in the
-- augmentation ideal has cokernel length at least p*s. In rank one a
-- nonlinear entry has colength at least 2*p-1, and a linear entry p.
-- These are the dimensional consequences of the filtration argument.
theorem module_gap (p b s h : Nat) (hp : 3 ≤ p) (hlo : p < b)
    (hhi : b ≤ 2*p-2) (hs : 1 ≤ s) (hhs : s ≤ h)
    (hsquare : h = s → p*s ≤ b)
    (hprincipal : h = s → s = 1 → b = p ∨ 2*p-1 ≤ b) : s < h := by
  by_cases hn : s < h
  · exact hn
  · have he : h = s := by omega
    have hlen := hsquare he
    have hs1 : s = 1 := by
      by_cases hh : s = 1
      · exact hh
      · have h2 : 2 ≤ s := by omega
        have hmul := Nat.mul_le_mul_left p h2
        omega
    have hh := hprincipal he hs1
    omega

theorem fiber_gain (r b d z : Nat) (hb : b ≤ r) (hd : r-b ≤ d)
    (hz : b+1 ≤ z) : r+1 ≤ d+z := by omega

theorem quotient_centralizer_bound (m s w b c e : Nat)
    (_hms : s ≤ m) (hsw : s ≤ w) (hwm : w ≤ m)
    (hc : c+m = b+s) (hcap : e ≤ c+(m-w)) : e ≤ b := by omega

theorem sharp_count (p j : Nat) (hp : 3 ≤ p) (hj : 1 ≤ j) (hj' : j < p) :
    (p+j-1)+2 = p+j+1 := by omega

#print axioms twist_core
#print axioms auxiliary_twist_preserves_both
#print axioms original_twist_preserves_auxiliary
#print axioms centralizer_kernel
#print axioms centralizesModulo_original_twist
#print axioms module_gap
#print axioms fiber_gain
#print axioms quotient_centralizer_bound
#print axioms sharp_count

end CoreFiber34
