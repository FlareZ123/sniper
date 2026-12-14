universe u v
inductive Reach {V : Type u} (R : V → V → Prop) : V → V → Prop
  | refl (v : V) : Reach R v v
  | tail {a b c : V} : Reach R a b → R b c → Reach R a c

theorem selected_propagates_on_reach {V : Type u} {Adj : V → V → Prop}
    {S : V → Prop} (step : ∀ {x y}, S x → Adj x y → S y) :
    ∀ {x y}, Reach Adj x y → S x → S y := by
  intro x y hpath
  induction hpath with
  | refl => intro hs; exact hs
  | tail hab hbc ih => intro hs; exact step (ih hs) hbc

theorem selected_optional_is_component_union {V : Type u}
    {Adj : V → V → Prop} {F S : V → Prop}
    (stable : ∀ {x y}, S x → ¬ F x → Adj x y → ¬ F y → S y)
    {x y : V} (hpath : Reach (fun a b => Adj a b ∧ ¬ F a ∧ ¬ F b) x y)
    (hx : S x) : S y := by
  exact selected_propagates_on_reach
    (Adj := fun a b => Adj a b ∧ ¬ F a ∧ ¬ F b) (S := S)
    (step := by intro a b hSa hEdge; exact stable hSa hEdge.2.1 hEdge.1 hEdge.2.2)
    hpath hx

theorem unselected_component_has_no_selected_vertex {V : Type u}
    {Adj : V → V → Prop} {F S : V → Prop}
    (stable : ∀ {x y}, S x → ¬ F x → Adj x y → ¬ F y → S y)
    {x y : V} (hpath : Reach (fun a b => Adj a b ∧ ¬ F a ∧ ¬ F b) x y)
    (hy : ¬ S y) : ¬ S x := by
  intro hx
  exact hy (selected_optional_is_component_union
    (Adj := Adj) (F := F) (S := S) stable hpath hx)

theorem threshold_one_boundary_zero (degree selected outsideCount : Nat)
    (split : selected + outsideCount = degree)
    (stable : degree + 1 - 1 ≤ selected) : outsideCount = 0 := by
  omega

theorem threshold_two_boundary_at_most_one (degree selected outsideCount : Nat)
    (f : Nat) (split : selected + outsideCount = degree)
    (stable : degree + 1 - f ≤ selected) (hf : f ≤ 2) : outsideCount ≤ 1 := by
  omega

theorem slot_assignment_injective
    {D : Type u} {X : Type v} {Adj : X → D → Prop} {demand : D → Nat}
    (unique_neighbor : ∀ x d e, Adj x d → Adj x e → d = e)
    (chosen : (slot : Sigma fun d => Fin (demand d)) → X)
    (chosen_adjacent : ∀ d i, Adj (chosen ⟨d, i⟩) d)
    (within_demand_injective : ∀ d i j, chosen ⟨d, i⟩ = chosen ⟨d, j⟩ → i = j) :
    Function.Injective chosen := by
  intro p q hpq
  cases p with
  | mk d i =>
    cases q with
    | mk e j =>
      have hde : d = e := unique_neighbor (chosen ⟨d, i⟩) d e
        (chosen_adjacent d i) (by simpa [hpq] using chosen_adjacent e j)
      subst e
      have hij : i = j := within_demand_injective d i j hpq
      subst j
      rfl

inductive Tri where | a | b | c deriving DecidableEq
def TriAdj (x y : Tri) : Prop := x ≠ y
def TriS (x : Tri) : Prop := x = Tri.a ∨ x = Tri.b

theorem triangle_selected_vertices_have_one_outside_neighbor :
    ∀ x, TriS x → ∀ y z, TriAdj x y → ¬ TriS y → TriAdj x z → ¬ TriS z → y = z := by
  intro x hx y z hxy hy hxz hz
  cases x <;> cases y <;> cases z <;> simp [TriS, TriAdj] at *

theorem triangle_outside_vertex_has_two_selected_neighbors :
    ∀ y, TriAdj Tri.c y → TriS y := by
  intro y hy
  cases y <;> simp [TriS, TriAdj] at *

theorem triangle_selected_set_not_component_closed :
    TriS Tri.a ∧ TriAdj Tri.a Tri.c ∧ ¬ TriS Tri.c := by
  simp [TriS, TriAdj]


/-- The number of capped nonnegative vectors with positive coordinate caps
    c_i is at most 2^(sum c_i). -/
theorem nat_succ_le_two_pow (n : Nat) : n + 1 ≤ 2 ^ n := by
  induction n with
  | zero => norm_num
  | succ n ih =>
      calc
        n + 1 + 1 ≤ 2 * (n + 1) := by omega
        _ ≤ 2 * 2 ^ n := Nat.mul_le_mul_left 2 ih
        _ = 2 ^ (n + 1) := by simp [pow_succ, Nat.mul_comm]

theorem list_prod_succ_le_two_pow_sum (xs : List Nat)
    (positive : ∀ x ∈ xs, 1 ≤ x) :
    (xs.map Nat.succ).prod ≤ 2 ^ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
      have hx : 1 ≤ x := positive x (by simp)
      have hxs : ∀ y ∈ xs, 1 ≤ y := by
        intro y hy
        exact positive y (by simp [hy])
      have ih' := ih hxs
      simp only [List.map_cons, List.prod_cons, List.sum_cons]
      calc
        (x + 1) * (xs.map Nat.succ).prod ≤ 2 ^ x * 2 ^ xs.sum :=
          Nat.mul_le_mul (nat_succ_le_two_pow x) ih'
        _ = 2 ^ (x + xs.sum) := by rw [← pow_add]

theorem list_sum_le_length_mul (xs : List Nat) (cap : Nat)
    (bounded : ∀ x ∈ xs, x ≤ cap) : xs.sum ≤ xs.length * cap := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
      have hx : x ≤ cap := bounded x (by simp)
      have hxs : ∀ y ∈ xs, y ≤ cap := by
        intro y hy
        exact bounded y (by simp [hy])
      have ih' := ih hxs
      simp only [List.sum_cons, List.length_cons]
      calc
        x + xs.sum ≤ cap + xs.length * cap := Nat.add_le_add hx ih'
        _ = (xs.length + 1) * cap := by omega

theorem demand_sum_le_budget_mul (demands degrees : List Nat)
    (demand_covered : demands.sum ≤ degrees.sum)
    (degree_cap : ∀ d ∈ degrees, d ≤ cap)
    (vertex_budget : degrees.length ≤ s) :
    demands.sum ≤ s * cap := by
  calc
    demands.sum ≤ degrees.sum := demand_covered
    _ ≤ degrees.length * cap := list_sum_le_length_mul degrees cap degree_cap
    _ ≤ s * cap := Nat.mul_le_mul_right cap vertex_budget
