import Std

/-! Weighted rooted-tree vertex-cover recurrence, the exact local
    deficit/slack identity, and the arithmetic core of the path bound.
    `CoverT`/`CoverF` are inductive certificates of actual covers, with
    root membership and the exact sum of weights. No external graph or
    optimization axiom is used. -/
namespace DiagTree88

mutual
  inductive Tree where
    | node : Nat → Forest → Tree
  inductive Forest where
    | nil : Forest
    | cons : Tree → Forest → Forest
end

mutual
  inductive CoverT : Tree → Bool → Nat → Prop where
    | node {w f b c} (hc : CoverF f b c) : CoverT (.node w f) b (if b then w + c else c)
  inductive CoverF : Forest → Bool → Nat → Prop where
    | nil {b} : CoverF .nil b 0
    | cons {t f b x a c} (edge : b = true ∨ x = true)
        (ht : CoverT t x a) (hf : CoverF f b c) : CoverF (.cons t f) b (a + c)
end

mutual
  def optT : Tree → Bool → Nat
    | .node w f, b => if b then w + optF f b else optF f b
  def optF : Forest → Bool → Nat
    | .nil, _ => 0
    | .cons t f, b =>
      (if b then min (optT t false) (optT t true) else optT t true) + optF f b
end

mutual
  theorem optT_lower {t b c} (h : CoverT t b c) : optT t b ≤ c := by
    cases h with
    | node hc =>
      have ih := optF_lower hc
      cases ‹Bool› <;> simp [optT] <;> omega
  theorem optF_lower {f b c} (h : CoverF f b c) : optF f b ≤ c := by
    cases h with
    | nil => simp [optF]
    | cons edge ht hf =>
      have ih₁ := optT_lower ht
      have ih₂ := optF_lower hf
      rename_i t f x a c
      cases b <;> cases x <;> simp_all [optF] <;> omega
end

mutual
  theorem optT_attained (t : Tree) (b : Bool) : CoverT t b (optT t b) := by
    cases t with
    | node w f =>
      simpa [optT] using (CoverT.node (w := w) (optF_attained f b))
  theorem optF_attained (f : Forest) (b : Bool) : CoverF f b (optF f b) := by
    cases f with
    | nil => exact CoverF.nil
    | cons t f =>
      cases b with
      | false =>
        exact CoverF.cons (Or.inr rfl) (optT_attained t true) (optF_attained f false)
      | true =>
        by_cases h : optT t false ≤ optT t true
        · simpa [optF, Nat.min_eq_left h] using
            (CoverF.cons (Or.inl rfl) (optT_attained t false) (optF_attained f true))
        · have hh : optT t true ≤ optT t false := by omega
          simpa [optF, Nat.min_eq_right hh] using
            (CoverF.cons (Or.inl rfl) (optT_attained t true) (optF_attained f true))
end

-- Exact constrained optimum in the actual inductive cover semantics.
theorem optT_exact (t : Tree) (b : Bool) :
    CoverT t b (optT t b) ∧ ∀ c, CoverT t b c → optT t b ≤ c :=
  ⟨optT_attained t b, fun _ h => optT_lower h⟩

def penaltyT (t : Tree) : Nat := optT t true - optT t false

def penaltyF : Forest → Nat
  | .nil => 0
  | .cons t f => penaltyT t + penaltyF f

theorem forest_difference (f : Forest) : optF f false = optF f true + penaltyF f := by
  cases f with
  | nil => rfl
  | cons t f =>
    have ih := forest_difference f
    simp [optF, penaltyF, penaltyT, ih]
    omega

theorem penalty_node (w : Nat) (f : Forest) :
    penaltyT (.node w f) = w - penaltyF f := by
  simp [penaltyT, optT, forest_difference]
  omega

def optimum (t : Tree) : Nat := min (optT t false) (optT t true)

def childOptima : Forest → Nat
  | .nil => 0
  | .cons t f => optimum t + childOptima f

theorem forest_optima (f : Forest) : optF f true = childOptima f := by
  cases f with
  | nil => rfl
  | cons t f => simp [optF, childOptima, optimum, forest_optima f]

theorem optimum_node (w : Nat) (f : Forest) :
    optimum (.node w f) = childOptima f + min w (penaltyF f) := by
  simp [optimum, optT, forest_difference, forest_optima]
  omega

theorem exclusion_loss (w : Nat) (f : Forest) :
    optT (.node w f) false = optimum (.node w f) + (penaltyF f - w) := by
  rw [optimum_node]
  simp [optT, forest_difference, forest_optima]
  omega

-- For a partial open component, `d` is its eventual signed deficit.
-- An outgoing message is max(0,d+incoming), independently of the
-- still unprocessed neighboring components.
def msg (w : Nat) (a : Nat) : Nat := w - a

theorem outgoing_from_deficit (w a p : Nat) (d : Int)
    (hd : d = (w : Int) - a - p) :
    (msg w a : Int) = max 0 (d + p) := by
  simp [msg]
  omega

-- Residual mass identity: a weighted Hall allocation sends the full
-- weight of each covered vertex into its healthy neighbors. The total
-- healthy weight is then cover weight + residual mass. A witness
-- excluding c pays for all residuals of the neighbors of c.
theorem residual_bound (t μ lost received residual : Nat)
    (hcost : μ - lost + received ≤ t) (hlost : lost ≤ μ)
    (hreceived : lost + residual ≤ received) : residual ≤ t - μ := by
  omega

theorem square_nonneg (x : Int) : 0 ≤ x^2 := by
  rw [Int.pow_succ, Int.pow_one]
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

-- Endpoint corrections on a path give 2R <= (mu+2)B;
-- on a cycle every healthy block has degree two, giving 2R <= mu B.
theorem path_square_bound (N t μ B R : Int)
    (hN : N = 2*μ+R) (ht : t = μ+B) (hR : 2*R ≤ (μ+2)*B) :
    8*N+32 ≤ (t+6)^2 := by
  have hsq := square_nonneg (2*μ-t-2)
  have heq : (t+6)^2 - (2*μ-t-2)^2 = 16*μ + 4*((μ+2)*B) + 32 := by
    subst t
    grind
  omega

theorem cycle_square_bound (N t μ B R : Int)
    (hN : N = 2*μ+R) (ht : t = μ+B) (hR : 2*R ≤ μ*B) :
    8*N ≤ (t+4)^2 := by
  have hsq := square_nonneg (2*μ-t-4)
  have heq : (t+4)^2 - (2*μ-t-4)^2 = 16*μ + 4*(μ*B) := by
    subst t
    grind
  omega

-- The extremizing even cover size is 2j. Rounding the quadratic
-- optimum costs strictly less than one unit of the integer order.
theorem path_parameter (t : Int) (ht : 2 ≤ t) :
    ∃ j : Int, 1 ≤ j ∧ 2*j ≤ t ∧
      4*j+(j+1)*(t-2*j) = t+(t+2)^2/8 := by
  let j := (t+4)/4
  have hj : 1 ≤ j := by omega
  have hjt : 2*j ≤ t := by omega
  let r := t+2-4*j
  have hr : -2 ≤ r ∧ r ≤ 1 := by omega
  have hrsq : 0 ≤ r^2 ∧ r^2 < 8 := by
    have h : r = -2 ∨ r = -1 ∨ r = 0 ∨ r = 1 := by omega
    rcases h with h | h | h | h <;> simp [h] <;> decide
  have heq : 8*(4*j+(j+1)*(t-2*j)) + r^2 = 8*t+(t+2)^2 := by
    dsimp [r]
    grind
  exact ⟨j,hj,hjt,by omega⟩

theorem cycle_parameter (t : Int) (ht : 7 ≤ t) :
    ∃ j : Int, 2 ≤ j ∧ 2*j ≤ t ∧
      4*j+j*(t-2*j) = (t+4)^2/8 := by
  let j := (t+6)/4
  have hj : 2 ≤ j := by omega
  have hjt : 2*j ≤ t := by omega
  let r := t+4-4*j
  have hr : -2 ≤ r ∧ r ≤ 1 := by omega
  have hrsq : 0 ≤ r^2 ∧ r^2 < 8 := by
    have h : r = -2 ∨ r = -1 ∨ r = 0 ∨ r = 1 := by omega
    rcases h with h | h | h | h <;> simp [h] <;> decide
  have heq : 8*(4*j+j*(t-2*j)) + r^2 = (t+4)^2 := by
    dsimp [r]
    grind
  exact ⟨j,hj,hjt,by omega⟩

#print axioms optT_exact
#print axioms forest_difference
#print axioms penalty_node
#print axioms optimum_node
#print axioms exclusion_loss
#print axioms outgoing_from_deficit
#print axioms residual_bound
#print axioms path_square_bound
#print axioms cycle_square_bound
#print axioms path_parameter
#print axioms cycle_parameter
end DiagTree88
