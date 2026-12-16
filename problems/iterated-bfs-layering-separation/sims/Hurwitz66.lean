import Std

namespace Hurwitz66
variable {G : Type} (mul : G → G → G) (one : G)

def prod : List G → G
  | [] => one
  | x :: xs => mul x (prod xs)

def Word (S : G → Prop) (xs : List G) : Prop := ∀ x ∈ xs, S x

def Exchange (S : G → Prop) : Prop :=
  ∀ s t, S s → S t → s ≠ t →
    ∃ x y, S x ∧ S y ∧ y ≠ t ∧ mul s t = mul x y

theorem prefix_congr (p l r : List G)
    (h : prod mul one l = prod mul one r) :
    prod mul one (p ++ l) = prod mul one (p ++ r) := by
  induction p with
  | nil => exact h
  | cons x xs ih => simp only [List.cons_append, prod, ih]

theorem carry (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (S : G → Prop) (ex : Exchange mul S) (t : G) (ht : S t)
    (n : Nat) (s : G) (hs : S s) (hne : s ≠ t) :
    ∃ w y, w.length = n ∧ Word S w ∧ S y ∧ y ≠ t ∧
      prod mul one (s :: List.replicate n t) = prod mul one (w ++ [y]) := by
  induction n generalizing s with
  | zero =>
    refine ⟨[], s, rfl, ?_, hs, hne, ?_⟩
    · simp [Word]
    · simp
  | succ n ih =>
    obtain ⟨x, y, hx, hy, hyt, heq⟩ := ex s t hs ht hne
    obtain ⟨w, z, hw, hword, hz, hzt, hp⟩ := ih y hy hyt
    refine ⟨x :: w, z, by simp [hw], ?_, hz, hzt, ?_⟩
    · intro u hu
      rcases List.mem_cons.mp hu with rfl | hu
      · exact hx
      · exact hword u hu
    · simp only [List.replicate_succ, prod, List.cons_append]
      rw [← assoc, heq, assoc]
      exact congrArg (mul x) hp

theorem carry_prefix (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (S : G → Prop) (ex : Exchange mul S) (t s : G) (ht : S t)
    (hs : S s) (hne : s ≠ t) (p : List G) (hp : Word S p) (n : Nat) :
    ∃ q y, q.length = p.length + n ∧ Word S q ∧ S y ∧ y ≠ t ∧
      prod mul one (p ++ s :: List.replicate n t) = prod mul one (q ++ [y]) := by
  obtain ⟨w, y, hw, hword, hy, hyt, heq⟩ := carry mul one assoc S ex t ht n s hs hne
  refine ⟨p ++ w, y, by simp [hw], ?_, hy, hyt, ?_⟩
  · intro x hx
    rcases List.mem_append.mp hx with hx | hx
    · exact hp x hx
    · exact hword x hx
  · rw [List.append_assoc]
    exact prefix_congr mul one p _ _ heq

-- Cancellation ensures different last labels give different predecessors.
theorem distinct_predecessor
    (left_cancel : ∀ a b c, mul a b = mul a c → b = c)
    (p q s t : G) (h : mul p s = mul q t) (hne : s ≠ t) : p ≠ q := by
  intro hpq
  subst q
  exact hne (left_cancel p s t h)

-- A proper exchange can be obtained from either one of two conjugation
-- identities. The group-theoretic hypotheses are just equalities.
theorem one_sided_exchange (S : G → Prop)
    (h : ∀ s t, S s → S t → s ≠ t →
      (∃ x, S x ∧ mul s t = mul x s) ∨
      (∃ y, S y ∧ y ≠ t ∧ mul s t = mul t y)) : Exchange mul S := by
  intro s t hs ht hne
  rcases h s t hs ht hne with ⟨x, hx, heq⟩ | ⟨y, hy, hyt, heq⟩
  · exact ⟨x, s, hx, hs, hne, heq⟩
  · exact ⟨t, y, ht, hy, hyt, heq⟩

-- Cardinality contradictions used at caps a >= 5 and a = 4.
theorem gate_bound (a k : Nat) (ha : a ≥ 5) (hk : k ≤ a) : k < 2*(a-2) := by omega
theorem gate_bound_simple (a k : Nat) (ha : a ≥ 4) (hk : k ≤ a) : k < 3*(a-2) := by omega

#print axioms carry
#print axioms carry_prefix
#print axioms distinct_predecessor
#print axioms one_sided_exchange
#print axioms gate_bound
#print axioms gate_bound_simple
end Hurwitz66
