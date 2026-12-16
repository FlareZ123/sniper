import Std

/-! Independent literal finite semantics for Czumaj--Gasieniec--Pelc (1998),
Section 7: synchronous full-duplex matching rounds, repeated calls and
simple support links counted separately. The dyadic restriction below
suffices to refute the two middle-time upper bounds; the asymptotic graph
arguments are outside this finite certificate. -/

namespace GossipScope45

structure Round (n : Nat) where
  step : Fin n -> Fin n
  involutive : ∀ v, step (step v) = v

variable {n : Nat}

-- Fixed points are idle; every nonfixed 2-cycle is exactly one call.
def calls (r : Round n) : List (Fin n × Fin n) :=
  ((List.finRange n).filter (fun v => decide (v.val < (r.step v).val))).map
    (fun v => (v, r.step v))

theorem mem_calls (r : Round n) (x y : Fin n) :
    (x,y) ∈ calls r ↔ x.val < y.val ∧ r.step x = y := by
  simp [calls, List.mem_map, List.mem_filter, List.mem_finRange]
  constructor
  · intro ⟨v, hlt, hv, hy⟩
    subst v
    exact ⟨hy ▸ hlt, hy⟩
  · intro ⟨hlt, hy⟩
    exact ⟨x, hy.symm ▸ hlt, rfl, hy⟩

theorem calls_nodup (r : Round n) : (calls r).Nodup := by
  unfold calls
  rw [List.nodup_iff_pairwise_ne, List.pairwise_map]
  apply List.Pairwise.imp _ ((List.filter_sublist (p := fun v : Fin n => decide (v.val < (r.step v).val))).nodup (List.nodup_finRange n))
  intro a b hab he
  exact hab (congrArg Prod.fst he)

theorem call_orientation (r : Round n) (x : Fin n) (h : r.step x ≠ x) :
    (x, r.step x) ∈ calls r ∨ (r.step x, x) ∈ calls r := by
  have hv : (r.step x).val ≠ x.val := fun e => h (Fin.ext e)
  rcases Nat.lt_or_gt_of_ne hv with hlt | hgt
  · right
    exact (mem_calls r (r.step x) x).2 ⟨hlt, r.involutive x⟩
  · left
    exact (mem_calls r x (r.step x)).2 ⟨hgt, rfl⟩

-- Distinct calls in one round share no endpoint.
theorem calls_disjoint (r : Round n) {a b c d : Fin n}
    (h₁ : (a,b) ∈ calls r) (h₂ : (c,d) ∈ calls r)
    (h : a = c ∨ a = d ∨ b = c ∨ b = d) : (a,b) = (c,d) := by
  obtain ⟨hab, h₁⟩ := (mem_calls r a b).1 h₁
  obtain ⟨hcd, h₂⟩ := (mem_calls r c d).1 h₂
  have ha : r.step b = a := by rw [← h₁, r.involutive]
  have hc : r.step d = c := by rw [← h₂, r.involutive]
  rcases h with e|e|e|e
  · subst c; simp_all
  · have e' : b = c := h₁.symm.trans ((congrArg r.step e).trans hc)
    have he := congrArg Fin.val e
    have he' := congrArg Fin.val e'
    omega
  · have e' : a = d := ha.symm.trans ((congrArg r.step e).trans h₂)
    have he := congrArg Fin.val e
    have he' := congrArg Fin.val e'
    omega
  · subst d; simp_all

-- All wait/move histories, WITH multiplicities; membership is reachability.
def endpoints : List (Round n) -> Fin n -> List (Fin n)
  | [], x => [x]
  | r :: rs, x => endpoints rs x ++ endpoints rs (r.step x)

def Reach (rs : List (Round n)) (x y : Fin n) : Prop := y ∈ endpoints rs x

theorem endpoints_length (rs : List (Round n)) (x : Fin n) :
    (endpoints rs x).length = 2 ^ rs.length := by
  induction rs generalizing x with
  | nil => simp [endpoints]
  | cons r rs ih =>
    simp [endpoints, ih, Nat.pow_succ, Nat.mul_two]

theorem reach_nil (x y : Fin n) : Reach [] x y ↔ y = x := by simp [Reach,endpoints]

theorem reach_cons (r : Round n) (rs : List (Round n)) (x y : Fin n) :
    Reach (r :: rs) x y ↔ Reach rs x y ∨ Reach rs (r.step x) y := by
  simp [Reach,endpoints]

theorem reach_append (as bs : List (Round n)) (x y : Fin n) :
    Reach (as ++ bs) x y ↔ ∃ z, Reach as x z ∧ Reach bs z y := by
  induction as generalizing x with
  | nil => simp [reach_nil]
  | cons a as ih =>
    rw [List.cons_append, reach_cons, ih, ih]
    constructor
    · rintro (⟨z,h₁,h₂⟩|⟨z,h₁,h₂⟩)
      · exact ⟨z,(reach_cons a as x z).2 (Or.inl h₁),h₂⟩
      · exact ⟨z,(reach_cons a as x z).2 (Or.inr h₁),h₂⟩
    · rintro ⟨z,h₁,h₂⟩
      rcases (reach_cons a as x z).1 h₁ with h₁|h₁
      · exact Or.inl ⟨z,h₁,h₂⟩
      · exact Or.inr ⟨z,h₁,h₂⟩

theorem reach_single (r : Round n) (x y : Fin n) :
    Reach [r] x y ↔ y = x ∨ y = r.step x := by
  simp [reach_cons,reach_nil]

theorem reach_reverse (rs : List (Round n)) (x y : Fin n) :
    Reach rs x y ↔ Reach rs.reverse y x := by
  induction rs generalizing x y with
  | nil => simp [reach_nil,eq_comm]
  | cons r rs ih =>
    rw [reach_cons, List.reverse_cons, reach_append]
    constructor
    · rintro (h|h)
      · exact ⟨x,(ih x y).1 h,(reach_single r x x).2 (Or.inl rfl)⟩
      · exact ⟨r.step x,(ih (r.step x) y).1 h,(reach_single r (r.step x) x).2 (Or.inr (r.involutive x).symm)⟩
    · rintro ⟨z,h₁,h₂⟩
      rcases (reach_single r z x).1 h₂ with e|e
      · subst z; exact Or.inl ((ih x y).2 h₁)
      · have hz : z = r.step x := by rw [e,r.involutive]
        subst z; exact Or.inr ((ih (r.step x) y).2 h₁)

-- A site's knowledge consists of the sources that can reach it.
def knowledge (rs : List (Round n)) (v : Fin n) : List (Fin n) :=
  (List.finRange n).filter (fun x => decide (v ∈ endpoints rs x))

theorem mem_knowledge (rs : List (Round n)) (v x : Fin n) :
    x ∈ knowledge rs v ↔ Reach rs x v := by
  simp [knowledge,Reach,List.mem_finRange]

theorem knowledge_initial (v x : Fin n) : x ∈ knowledge [] v ↔ x = v := by
  rw [mem_knowledge,reach_nil,eq_comm]

-- Chronological appending of one round gives literal simultaneous union.
theorem knowledge_update (rs : List (Round n)) (r : Round n) (v x : Fin n) :
    x ∈ knowledge (rs ++ [r]) v ↔ x ∈ knowledge rs v ∨ x ∈ knowledge rs (r.step v) := by
  rw [mem_knowledge,reach_append,mem_knowledge,mem_knowledge]
  constructor
  · rintro ⟨z,h₁,h₂⟩
    rcases (reach_single r z v).1 h₂ with e|e
    · subst z; exact Or.inl h₁
    · have hz : z = r.step v := by rw [e,r.involutive]
      subst z; exact Or.inr h₁
  · rintro (h|h)
    · exact ⟨v,h,(reach_single r v v).2 (Or.inl rfl)⟩
    · exact ⟨r.step v,h,(reach_single r (r.step v) v).2 (Or.inr (r.involutive v).symm)⟩

theorem knowledge_cap (rs : List (Round n)) (v : Fin n) :
    (knowledge rs v).length ≤ 2 ^ rs.length := by
  have nd : (knowledge rs v).Nodup := (List.filter_sublist (p := fun x => decide (v ∈ endpoints rs x))).nodup (List.nodup_finRange n)
  have sub : knowledge rs v ⊆ endpoints rs.reverse v := by
    intro x hx
    exact (reach_reverse rs x v).1 ((mem_knowledge rs v x).1 hx)
  have bound := nd.length_le_of_subset sub
  rw [endpoints_length,List.length_reverse] at bound
  exact bound

-- A complete schedule is exactly all-to-all full knowledge.
def Complete (rs : List (Round n)) : Prop := ∀ x y, Reach rs x y

theorem complete_time (rs : List (Round n)) (v : Fin n) (h : Complete rs) :
    n ≤ 2 ^ rs.length := by
  have sub : List.finRange n ⊆ endpoints rs v := fun x _ => h v x
  have cap := (List.nodup_finRange n).length_le_of_subset sub
  simpa [endpoints_length] using cap

def totalCalls (rs : List (Round n)) : Nat := (rs.map (fun r => (calls r).length)).sum

def usedLinks (rs : List (Round n)) : List (Fin n × Fin n) :=
  (rs.flatMap calls).eraseDups

-- Std gives membership preservation; prove duplicate-freeness independently.
theorem dedup_nodup {a : Type} [BEq a] [LawfulBEq a] (xs : List a) : xs.eraseDups.Nodup := by
  match xs with
  | [] => simp
  | x :: rest =>
    rw [List.eraseDups_cons, List.nodup_cons]
    constructor
    · intro h
      have hm := List.mem_filter.mp (List.mem_eraseDups.mp h)
      simpa using hm.2
    · exact dedup_nodup (rest.filter (fun b => !(b == x)))
termination_by xs.length
decreasing_by
  simp only [List.length_cons]
  exact Nat.lt_succ_of_le (List.length_filter_le _ _)

theorem usedLinks_nodup (rs : List (Round n)) : (usedLinks rs).Nodup := dedup_nodup _

def distinctLinks (rs : List (Round n)) : Nat := (usedLinks rs).length

theorem mem_usedLinks (rs : List (Round n)) (x y : Fin n) :
    (x,y) ∈ usedLinks rs ↔ x.val < y.val ∧ ∃ r ∈ rs, r.step x = y := by
  simp only [usedLinks,List.mem_eraseDups,List.mem_flatMap,mem_calls]
  constructor
  · rintro ⟨r,hr,hlt,hy⟩; exact ⟨hlt,r,hr,hy⟩
  · rintro ⟨hlt,r,hr,hy⟩; exact ⟨r,hr,hlt,hy⟩

-- Exact dyadic n=2^(2j), T=3j, sqrt(n)=2^j. No rounding ambiguity.
def Middle (j : Nat) (rs : List (Round (2^(2*j)))) : Prop :=
  rs.length = 3*j ∧ Complete rs

def LinkUpper : Prop := ∃ C J : Nat, ∀ j ≥ J,
  ∃ rs : List (Round (2^(2*j))), Middle j rs ∧
    distinctLinks rs ≤ 2^(2*j) + C * 2^j

def CallUpper : Prop := ∃ C J : Nat, ∀ j ≥ J,
  ∃ rs : List (Round (2^(2*j))), Middle j rs ∧
    totalCalls rs ≤ 2 * 2^(2*j) + C * 2^j

def LinkDivergence : Prop := ∀ C : Nat, ∃ J : Nat, ∀ j ≥ J,
  ∀ rs : List (Round (2^(2*j))), Middle j rs →
    2^(2*j) + C * 2^j < distinctLinks rs

def CallDivergence : Prop := ∀ C : Nat, ∃ J : Nat, ∀ j ≥ J,
  ∀ rs : List (Round (2^(2*j))), Middle j rs →
    2 * 2^(2*j) + C * 2^j < totalCalls rs

theorem link_divergence_refutes_upper (h : LinkDivergence) : ¬ LinkUpper := by
  rintro ⟨C,J,hu⟩
  obtain ⟨K,hl⟩ := h C
  obtain ⟨rs,hm,hcost⟩ := hu (max J K) (Nat.le_max_left J K)
  exact (Nat.not_lt_of_ge hcost) (hl (max J K) (Nat.le_max_right J K) rs hm)

theorem call_divergence_refutes_upper (h : CallDivergence) : ¬ CallUpper := by
  rintro ⟨C,J,hu⟩
  obtain ⟨K,hl⟩ := h C
  obtain ⟨rs,hm,hcost⟩ := hu (max J K) (Nat.le_max_left J K)
  exact (Nat.not_lt_of_ge hcost) (hl (max J K) (Nat.le_max_right J K) rs hm)

-- A finite form of the early-seed discount. The common scaling factor P
-- is 2^W; normalized retained final mass is represented by integer M.
-- Each step (u,v,cost) satisfies 2*v <= u+2*P*cost, and v >= M.
structure BudgetStep where
  before : Nat
  after : Nat
  cost : Nat

def ValidBudget (P M : Nat) (xs : List BudgetStep) : Prop :=
  match xs with
  | [] => True
  | s::rest => 2*s.after ≤ s.before + 2*P*s.cost ∧ M ≤ s.after ∧
      (∀ next, rest.head? = some next → next.before = s.after) ∧ ValidBudget P M rest

def budgetCost (xs : List BudgetStep) : Nat := (xs.map BudgetStep.cost).sum

theorem budget_telescope (P M : Nat) (xs : List BudgetStep) (z : Nat)
    (hv : ValidBudget P M xs) (hz : ∀ s, xs.head? = some s → s.before = z) :
    xs.length * M ≤ z + 2*P*budgetCost xs := by
  induction xs generalizing z with
  | nil => simp [budgetCost]
  | cons s rest ih =>
    obtain ⟨hstep,hm,hnext,hrest⟩ := hv
    have hb : s.before = z := hz s rfl
    have hind := ih s.after hrest hnext
    simp only [List.length_cons,budgetCost,List.map_cons,List.sum_cons] at *
    rw [Nat.succ_mul, Nat.mul_add]
    omega

-- Stronger telescoping with the terminal contribution retained: for a
-- nonempty chain, (length+1)M <= z+2P*cost. This is the form in the paper.
theorem budget_telescope_sharp (P M : Nat) (xs : List BudgetStep) (z : Nat)
    (hne : xs ≠ []) (hv : ValidBudget P M xs)
    (hz : ∀ s, xs.head? = some s → s.before = z) :
    (xs.length+1) * M ≤ z + 2*P*budgetCost xs := by
  induction xs generalizing z with
  | nil => contradiction
  | cons s rest ih =>
    obtain ⟨hstep,hm,hnext,hrest⟩ := hv
    have hb : s.before = z := hz s rfl
    by_cases h : rest = []
    · subst rest; simp [budgetCost] at *; omega
    · have hind := ih s.after h hrest hnext
      simp only [List.length_cons,budgetCost,List.map_cons,List.sum_cons] at *
      rw [Nat.succ_mul, Nat.mul_add]
      omega

-- Early calls pay for the retained normalized starting mass, with no
-- extra factor of two in the final sharp bound.
theorem retained_budget (P M : Nat) (xs : List BudgetStep) (z early : Nat)
    (hne : xs ≠ []) (hv : ValidBudget P M xs)
    (hz : ∀ s, xs.head? = some s → s.before = z)
    (he : z ≤ 2*P*early) :
    (xs.length+1)*M ≤ 2*P*(early+budgetCost xs) := by
  have h := budget_telescope_sharp P M xs z hne hv hz
  rw [Nat.mul_add]
  omega

#print axioms calls_nodup
#print axioms calls_disjoint
#print axioms endpoints_length
#print axioms reach_append
#print axioms reach_reverse
#print axioms knowledge_update
#print axioms knowledge_cap
#print axioms complete_time
#print axioms usedLinks_nodup
#print axioms mem_usedLinks
#print axioms link_divergence_refutes_upper
#print axioms call_divergence_refutes_upper
#print axioms budget_telescope_sharp
#print axioms retained_budget
end GossipScope45
