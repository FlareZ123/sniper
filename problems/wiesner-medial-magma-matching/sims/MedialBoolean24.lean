import Lean

/-! Core identities and finite numerical certificate for the Boolean-lattice
polynomial-evaluation construction. The general finite-field root and
hyperplane-intersection facts and cardinality argument are analytic. -/
namespace MedialBoolean24

structure State (J V : Type) where
  bits : J → Bool
  vals : J → V

variable {J V : Type} (z : V) (mid : V → V → V)

def op (a b : State J V) : State J V where
  bits j := a.bits j || b.bits j
  vals j := if a.bits j || b.bits j then z else mid (a.vals j) (b.vals j)

def normalized (a : State J V) : Prop := ∀ j, a.bits j = true → a.vals j = z

theorem op_normalized (a b : State J V) : normalized z (op z mid a b) := by
  intro j hj
  simp only [op] at hj ⊢
  simp [hj]

theorem op_comm (hc : ∀ a b, mid a b = mid b a) (a b : State J V) :
    op z mid a b = op z mid b a := by
  cases a with
  | mk ab av =>
    cases b with
    | mk bb bv =>
      simp only [op, State.mk.injEq]
      constructor
      · funext j; exact Bool.or_comm _ _
      · funext j; rw [Bool.or_comm]; simp [hc]

theorem op_idem (hi : ∀ a, mid a a = a) (a : State J V)
    (ha : normalized z a) : op z mid a a = a := by
  cases a with
  | mk ab av =>
    simp only [op, State.mk.injEq]
    constructor
    · funext j; cases ab j <;> rfl
    · funext j
      cases hj : ab j
      · simp [hi]
      · have hv : av j = z := ha j hj
        exact hv.symm

theorem op_medial
    (hm : ∀ a b c d, mid (mid a b) (mid c d) = mid (mid a c) (mid b d))
    (a b c d : State J V) :
    op z mid (op z mid a b) (op z mid c d) =
      op z mid (op z mid a c) (op z mid b d) := by
  cases a with
  | mk ab av =>
    cases b with
    | mk bb bv =>
      cases c with
      | mk cb cv =>
        cases d with
        | mk db dv =>
          simp only [op, State.mk.injEq]
          constructor
          · funext j
            cases ab j <;> cases bb j <;> cases cb j <;> cases db j <;> rfl
          · funext j
            cases ab j <;> cases bb j <;> cases cb j <;> cases db j <;> simp [hm]

/-- Abstract membership closure for any monotone subgroup diagram. -/
theorem op_closed (P : (J → Bool) → J → V → Prop)
    (hmono : ∀ A B j x, (∀ k, A k = true → B k = true) →
      A j = false → B j = false → P A j x → P B j x)
    (hmid : ∀ A j x y, P A j x → P A j y → P A j (mid x y))
    (a b : State J V)
    (ha : ∀ j, a.bits j = false → P a.bits j (a.vals j))
    (hb : ∀ j, b.bits j = false → P b.bits j (b.vals j)) :
    ∀ j, (op z mid a b).bits j = false →
      P (op z mid a b).bits j ((op z mid a b).vals j) := by
  intro j hj
  change (a.bits j || b.bits j) = false at hj
  have haj : a.bits j = false := by cases h : a.bits j <;> simp_all
  have hbj : b.bits j = false := by cases h : b.bits j <;> simp_all
  have h1 : P (op z mid a b).bits j (a.vals j) :=
    hmono a.bits (op z mid a b).bits j (a.vals j)
      (fun k hk => by simp [op, hk]) haj hj (ha j haj)
  have h2 : P (op z mid a b).bits j (b.vals j) :=
    hmono b.bits (op z mid a b).bits j (b.vals j)
      (fun k hk => by simp [op, hk]) hbj hj (hb j hbj)
  change P (op z mid a b).bits j (if a.bits j || b.bits j then z else mid (a.vals j) (b.vals j))
  simp only [hj, Bool.false_eq_true, ite_false]
  exact hmid _ _ _ _ h1 h2

/-- Off-layer histogram contributions cost at most their total masses. -/
theorem min_add_budget (a b u v : Nat) :
    min (a+u) (b+v) ≤ min a b + u + v := by omega

theorem min_add_left (a b c : Nat) : min (a+b) c ≤ min a c + min b c := by omega

theorem min_add_right (a b c : Nat) : min a (b+c) ≤ min a b + min a c := by omega

theorem min_sum_left (xs : List Nat) (c : Nat) :
    min xs.sum c ≤ (xs.map (fun x => min x c)).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons, List.map_cons]
    exact Nat.le_trans (min_add_left x xs.sum c) (Nat.add_le_add_left ih _)

theorem min_sum_right (c : Nat) (ys : List Nat) :
    min c ys.sum ≤ (ys.map (fun y => min c y)).sum := by
  induction ys with
  | nil => simp
  | cons y ys ih =>
    simp only [List.sum_cons, List.map_cons]
    exact Nat.le_trans (min_add_right c y ys.sum) (Nat.add_le_add_left ih _)

/-- Overlap between two mixtures is bounded by the sum of pair overlaps. -/
theorem mixture_overlap (xs ys : List Nat) :
    min xs.sum ys.sum ≤ (xs.map (fun x => (ys.map (fun y => min x y)).sum)).sum := by
  apply Nat.le_trans (min_sum_left xs ys.sum)
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (min_sum_right x ys) ih

/-- Coarsening histograms to a marginal cannot decrease overlap. -/
theorem marginal_overlap (zs : List (Nat × Nat)) :
    (zs.map (fun z => min z.1 z.2)).sum ≤
      min (zs.map Prod.fst).sum (zs.map Prod.snd).sum := by
  induction zs with
  | nil => simp
  | cons z zs ih =>
    simp only [List.map_cons, List.sum_cons]
    omega

/-- Exponents off the main layer lose at least one full field factor. -/
theorem off_layer_exp (L u : Nat) (h1 : 1 ≤ u) (h2 : u ≤ L) :
    (L+1)*(L-u) < L*L := by
  have hl : 1 ≤ L := Nat.le_trans h1 h2
  have h : L-u ≤ L-1 := by omega
  have h' := Nat.mul_le_mul_left (L+1) h
  have he : (L+1)*(L-1) + 1 = L*L := by
    have hh : L-1+1=L := by omega
    calc
      (L+1)*(L-1)+1 = L*(L-1)+(L-1)+1 := by rw [Nat.add_mul, Nat.one_mul]
      _ = L*(L-1)+L := by omega
      _ = L*((L-1)+1) := by rw [Nat.mul_add, Nat.mul_one]
      _ = L*L := by rw [hh]
  omega

-- Explicit m=8, k=2, q=3^6=729, D=7 certificate.
def q8 : Nat := 729
def w8 : Nat := q8^36
def e8 : Nat := 10 + 56*q8^35 + 70*q8^28 + 56*q8^21 + 28*q8^14 + 8*q8^7
def n8 : Nat := 28*w8 + e8
-- q8 times the same-fiber upper bound (13w + 420w/q + 2E).
def bound8 : Nat := 13*q8*w8 + 420*w8 + 2*q8*e8

theorem explicit_half_failure : 2*bound8 < q8*n8 := by decide

theorem cross_fiber_smaller : q8*(7*w8+e8) ≤ bound8 := by decide

theorem explicit_n_even : n8 % 2 = 0 := by decide

#print axioms op_normalized
#print axioms op_comm
#print axioms op_idem
#print axioms op_medial
#print axioms op_closed
#print axioms min_add_budget
#print axioms min_add_left
#print axioms min_add_right
#print axioms min_sum_left
#print axioms min_sum_right
#print axioms mixture_overlap
#print axioms marginal_overlap
#print axioms off_layer_exp
#print axioms explicit_half_failure
#print axioms cross_fiber_smaller
#print axioms explicit_n_even
end MedialBoolean24
