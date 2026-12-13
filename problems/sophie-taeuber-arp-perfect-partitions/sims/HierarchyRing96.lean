import Std

namespace HierarchyRing96

-- A bijective choice of one of two adjacent sides at each of six vertices
-- is equivalent to a constant choice bit around the cycle.
def targets (x : Fin 6 -> Bool) (i : Fin 6) : Fin 6 :=
  if x i then i else i + 1

theorem six_bool_cycle : ∀ a b c d e f : Bool,
    (b=true → a=true) → (c=true → b=true) → (d=true → c=true) →
    (e=true → d=true) → (f=true → e=true) → (a=true → f=true) →
    a=b ∧ b=c ∧ c=d ∧ d=e ∧ e=f := by decide

theorem cycle_choice_constant (x : Fin 6 -> Bool)
    (inj : Function.Injective (targets x)) :
    ∀ i j, x i = x j := by
  have h : ∀ i, x (i+1) = true → x i = true := by
    intro i hi
    cases hx : x i with
    | true => rfl
    | false =>
      have eq : targets x i = targets x (i+1) := by simp [targets,hx,hi]
      have he := inj eq
      have hn : i ≠ i+1 := by
        intro hh
        have hv := congrArg Fin.val hh
        have hlt := i.isLt
        simp [Fin.val_add] at hv
        omega
      exact False.elim (hn he)
  -- the finite cycle propagates a true bit backwards to every vertex
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  have h3 := h 3
  have h4 := h 4
  have h5 := h 5
  change x 1 = true → x 0 = true at h0
  change x 2 = true → x 1 = true at h1
  change x 3 = true → x 2 = true at h2
  change x 4 = true → x 3 = true at h3
  change x 5 = true → x 4 = true at h4
  change x 0 = true → x 5 = true at h5
  obtain ⟨ab,bc,cd,de,ef⟩ := six_bool_cycle (x 0) (x 1) (x 2) (x 3) (x 4) (x 5) h0 h1 h2 h3 h4 h5
  intro i j
  have all (v : Fin 6) : v=0 ∨ v=1 ∨ v=2 ∨ v=3 ∨ v=4 ∨ v=5 := by omega
  rcases all i with rfl|rfl|rfl|rfl|rfl|rfl <;>
    rcases all j with rfl|rfl|rfl|rfl|rfl|rfl <;> simp only [ab,bc,cd,de,ef]

theorem no_strict_cycle (a b c d e f : Int) :
    ¬ (a < b ∧ b < c ∧ c < d ∧ d < e ∧ e < f ∧ f < a) := by
  omega

theorem no_reverse_strict_cycle (a b c d e f : Int) :
    ¬ (b < a ∧ c < b ∧ d < c ∧ e < d ∧ f < e ∧ a < f) := by
  omega

theorem combined_exception_budget (r C L N E H Z : Nat)
    (hN : E <= N) (hH : H <= E) (hr : 1 <= r)
    (hl : C + Z <= r + 2 * L) (hc : r - 1 + N <= C + H) :
    N - E + Z <= 2 * L + 1 := by omega

theorem seven_branch_bound (r N E B T L Z : Nat)
    (hn : N = E + B) (hB : B + Z <= 2 * L + 1)
    (hT : T <= B + Z) (hE : E <= L + B + 2*T)
    (hr : r <= 6*N+1) : r <= 54*L+25 := by omega

end HierarchyRing96
#print axioms HierarchyRing96.six_bool_cycle
#print axioms HierarchyRing96.cycle_choice_constant
#print axioms HierarchyRing96.no_strict_cycle
#print axioms HierarchyRing96.no_reverse_strict_cycle
#print axioms HierarchyRing96.combined_exception_budget
#print axioms HierarchyRing96.seven_branch_bound
