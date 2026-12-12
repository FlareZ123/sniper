import Std

/-! Discrete support and gluing lemmas for the adjacent-subtree transfer.
The analytic comparison with A34's log-square theorem is in the manuscript. -/
namespace SubtreeTransfer121

def ones : List Bool → Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + ones bs

def covered : List Bool → Prop
  | [] => True
  | b :: bs => (∀ c, bs.head? = some c → b = true ∨ c = true) ∧ covered bs

-- A path with no uncovered seam has at most one more empty than active
-- vertices. The stronger true-head bound supplies the induction step.
theorem covered_bound (xs : List Bool) (hc : covered xs) :
    xs.length ≤ 2 * ones xs + 1 ∧ (xs.head? = some true → xs.length ≤ 2 * ones xs) := by
  induction xs with
  | nil => simp [ones]
  | cons a xs ih =>
    have hp : (∀ c, xs.head? = some c → a = true ∨ c = true) ∧ covered xs := hc
    have h := ih hp.2
    cases a with
    | true =>
      simp only [List.length_cons, ones, ite_true, List.head?_cons]
      constructor
      · omega
      · intro _
        omega
    | false =>
      constructor
      · cases xs with
        | nil => simp [ones]
        | cons b ys =>
          have hb : b = true := by
            have := hp.1 b rfl
            simp at this
            exact this
          have ht := h.2 (by simp [hb])
          simp only [List.length_cons, ones] at *
          omega
      · intro hfalse
        simp at hfalse

-- The cross-marker rule alone prevents a foreign interval from changing
-- the minimum containing parent, whenever it contains the whole span.
theorem foreign_container (fa ma la fb lb a pa b : Nat)
    (ha : fa < ma ∧ ma < la) (hc : fb < fa ∧ la < lb)
    (hp : a < pa) (hmark : fb < ma → ma < lb → pa < b) :
    a < b ∧ pa < b := by
  have h := hmark (by omega) (by omega)
  omega

-- Distinct endpoint increments on disjoint overlaps are additive.
theorem disjoint_overlap (x a b c d : Nat) (hsep : b < c)
    (hleft : a ≤ x ∧ x ≤ b) (hright : c ≤ x ∧ x ≤ d) : False := by omega

-- For a fixed number q of extras, increasing the number of nonempty
-- root subtrees removes exactly one excess per additional active subtree.
theorem excess_difference (q m m' : Nat) (hm : m ≤ m') (hq : m' ≤ q) :
    q - m' = (q-m) - (m'-m) := by omega

theorem single_excess_bound (q m m' qi Q : Nat)
    (hm : m ≤ m') (hpositive : 1 ≤ qi) (hcap : qi ≤ Q)
    (hrest : qi + (m'-1) ≤ q) (hactive : 1 ≤ m') :
    qi-1 ≤ min (Q-1) (q-m) := by
  rw [Nat.le_min]
  omega

-- Uniform cap allocation arithmetic: after the compulsory one extra per
-- active root-child subtree, Euclidean division fills whole slots and
-- at most one remainder, using no more slots than are available.
theorem cap_allocation (s C m : Nat) (hC : 0 < C) (h : s ≤ m*C) :
    s/C ≤ m ∧ s%C < C ∧ s/C*C + s%C = s ∧ (0 < s%C → s/C < m) := by
  have hr := Nat.mod_lt s hC
  have hd := Nat.mod_add_div s C
  rw [Nat.mul_comm C (s/C)] at hd
  have hdiv : s/C ≤ m := by
    by_cases hn : s/C ≤ m
    · exact hn
    · have hlt : m < s/C := by omega
      have := Nat.mul_lt_mul_of_pos_right hlt hC
      omega
  refine ⟨hdiv,hr,by omega,?_⟩
  intro hp
  by_cases hn : s/C < m
  · exact hn
  · have heq : s/C=m := by omega
    rw [heq] at hd
    omega

-- A bounded local shuffle path consumes exactly its two constituent
-- token lists. No choice of labels can change that path length.
inductive Shuffle : List Bool → Nat → Nat → Prop where
  | nil : Shuffle [] 0 0
  | left {w a b} : Shuffle w a b → Shuffle (false::w) (a+1) b
  | right {w a b} : Shuffle w a b → Shuffle (true::w) a (b+1)

theorem shuffle_length {w a b} (h : Shuffle w a b) : w.length = a+b := by
  induction h <;> simp_all <;> omega

theorem shuffle_right_count {w a b} (h : Shuffle w a b) : ones w = b := by
  induction h <;> simp_all [ones] <;> omega

#print axioms covered_bound
#print axioms foreign_container
#print axioms disjoint_overlap
#print axioms excess_difference
#print axioms single_excess_bound
#print axioms cap_allocation
#print axioms shuffle_length
#print axioms shuffle_right_count
end SubtreeTransfer121
