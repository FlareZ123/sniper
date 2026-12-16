import Std

namespace TerminalGateAgent58

-- At most one common neighbor for every distinct nonadjacent pair.
def UniqueCommon {V : Type} (A : V → V → Prop) : Prop :=
  ∀ x y p q, x ≠ y → ¬ A x y → A x p → A y p → A x q → A y q → p = q

def Clique {V : Type} (A : V → V → Prop) (K : V → Prop) : Prop :=
  ∀ x y, K x → K y → x ≠ y → A x y

def MaximalClique {V : Type} (A : V → V → Prop) (K : V → Prop) : Prop :=
  Clique A K ∧ ∀ w, (∀ q, K q → w = q ∨ A w q) → K w

theorem local_clique_transitive {V : Type} {A : V → V → Prop}
    (sym : ∀ x y, A x y → A y x) (irr : ∀ x, ¬ A x x)
    (uc : UniqueCommon A) {p x y z : V}
    (hx : A p x) (hy : A p y) (hz : A p z)
    (hxy : x = y ∨ A x y) (hyz : y = z ∨ A y z) : x = z ∨ A x z := by
  rcases hxy with e | e
  · subst y; exact hyz
  rcases hyz with f | f
  · subst z; exact Or.inr e
  by_cases eq : x = z
  · exact Or.inl eq
  by_cases ad : A x z
  · exact Or.inr ad
  have p_eq_y := uc x z p y eq ad (sym p x hx) (sym p z hz) e (sym y z f)
  exact False.elim (irr p (p_eq_y ▸ hy))

theorem common_neighbor_in_maximal_clique {V : Type} {A : V → V → Prop} {K : V → Prop}
    (sym : ∀ x y, A x y → A y x) (uc : UniqueCommon A) (mc : MaximalClique A K)
    {u v w : V} (hu : K u) (hv : K v) (hne : u ≠ v)
    (hwu : A w u) (hwv : A w v) : K w := by
  apply mc.2 w
  intro q hq
  by_cases hqw : w = q
  · exact Or.inl hqw
  apply Or.inr
  by_cases hqu : q = u
  · simpa [hqu] using hwu
  by_cases hqv : q = v
  · simpa [hqv] using hwv
  by_cases hwq : A w q
  · exact hwq
  exact False.elim (hne (uc w q u v hqw hwq hwu (mc.1 q u hq hu hqu) hwv (mc.1 q v hq hv hqv)))

theorem outside_clique_unique_neighbor {V : Type} {A : V → V → Prop} {K : V → Prop}
    (sym : ∀ x y, A x y → A y x) (uc : UniqueCommon A) (mc : MaximalClique A K)
    {w p q : V} (hw : ¬ K w) (hp : K p) (hq : K q)
    (hwp : A w p) (hwq : A w q) : p = q := by
  by_cases h : p = q
  · exact h
  · exact False.elim (hw (common_neighbor_in_maximal_clique sym uc mc hp hq h hwp hwq))

theorem attachment_groups_anticomplete {V : Type} {A : V → V → Prop}
    (sym : ∀ x y, A x y → A y x) (uc : UniqueCommon A)
    {p q w z : V} (hpq : A p q) (hwp : A w p) (hzq : A z q)
    (hwq : ¬ A w q) (hne : w ≠ q) (hpz : p ≠ z) : ¬ A w z := by
  intro hwz
  exact hpz (uc w q p z hne hwq hwp (sym p q hpq) hwz (sym z q hzq))

theorem minimum_clique_budget (a s r : Nat) (ha : 4 ≤ a) (hs : 2 ≤ s)
    (hsa : s ≤ a + 1) (hr : a - 2 ≤ r)
    (budget : (s - 1) * r ≤ (s - 2) * (a - (s - 1))) : False := by
  by_cases h2 : s = 2
  · subst s; simp at budget; omega
  have hs3 : 3 ≤ s := by omega
  have hx : a - (s - 1) ≤ a - 2 := by omega
  have h1 := Nat.mul_le_mul_left (s - 2) hx
  have h2' := Nat.mul_le_mul_left (s - 1) hr
  have heq : s - 1 = (s - 2) + 1 := by omega
  have h3 : (s - 1) * (a - 2) ≤ (s - 2) * (a - 2) := Nat.le_trans h2' (Nat.le_trans budget h1)
  rw [heq, Nat.add_mul, Nat.one_mul] at h3
  omega

-- Triangle condition at a fixed layer: its edge has a common predecessor.
def TriangleAt {V : Type} (A : V → V → Prop) (L Prev : V → Prop) : Prop :=
  ∀ w z, L w → L z → A w z → ∃ p, Prev p ∧ A w p ∧ A z p

theorem unique_gate_covers_horizontal {V : Type} {A : V → V → Prop} {L Prev : V → Prop}
    (tc : TriangleAt A L Prev) {w p z : V}
    (hw : L w) (hz : L z) (hwz : A w z)
    (unique : ∀ q, Prev q → A w q → q = p) : A z p := by
  obtain ⟨q, hq, hwq, hzq⟩ := tc w z hw hz hwz
  simpa [unique q hq hwq] using hzq

theorem adjacent_unique_gates_equal {V : Type} {A : V → V → Prop} {L Prev : V → Prop}
    (tc : TriangleAt A L Prev) {w z p q : V}
    (hw : L w) (hz : L z) (hwz : A w z)
    (uw : ∀ t, Prev t → A w t → t = p)
    (uz : ∀ t, Prev t → A z t → t = q) : p = q := by
  obtain ⟨t, ht, hwt, hzt⟩ := tc w z hw hz hwz
  exact (uw t ht hwt).symm.trans (uz t ht hzt)

theorem saturated_gate_arithmetic (a internal predDegree : Nat)
    (hi : a - 2 ≤ internal) (ha : 2 ≤ a)
    (hlower : internal + 2 ≤ predDegree) (hupper : predDegree ≤ a) :
    internal = a - 2 ∧ predDegree = a := by omega

theorem abelian_terminal_count (a k t : Nat) (ha : 5 ≤ a) (hk : k ≤ a)
    (ht : 2 * (a - 2) ≤ t) (hbound : t ≤ k) : False := by omega

#print axioms local_clique_transitive
#print axioms common_neighbor_in_maximal_clique
#print axioms outside_clique_unique_neighbor
#print axioms attachment_groups_anticomplete
#print axioms minimum_clique_budget
#print axioms unique_gate_covers_horizontal
#print axioms adjacent_unique_gates_equal
#print axioms saturated_gate_arithmetic
#print axioms abelian_terminal_count

end TerminalGateAgent58
