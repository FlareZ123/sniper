import Std

namespace LocalRank16

-- Parity false means even distance, true means odd distance.
def Contact {α : Type} (S A : α → Prop) (E : α → α → Prop)
    (p q : α → Bool) : Prop :=
  (∃ a, S a ∧ A a ∧ p a ≠ q a) ∨
  (∃ a b, S a ∧ A b ∧ E a b ∧ p a = false ∧ q b = false)

def flip {α : Type} (q : α → Bool) : α → Bool := fun a => !(q a)

-- If the signature lives in one marked group, all its terminal contacts
-- to the root also lie in that group. A lone root intersection cannot
-- serve a single with one even mark or an opposite-signature double.
theorem group_meets_root_twice {α : Type} (S A M : α → Prop)
    (E : α → α → Prop) (P : (α → Bool) → Prop) (q : α → Bool)
    (nonempty : ∃ p, P p)
    (inGroup : ∀ a, S a → M a)
    (closed : ∀ a b, M a → E a b → M b)
    (noLoop : ∀ a, ¬ E a a)
    (oneEven : ∀ c, S c → ∃ p, P p ∧ p c = false ∧
      (∀ a, S a → p a = false → a = c))
    (allContacts : ∀ p, P p → Contact S A E p q ∧ Contact S A E p (flip q)) :
    ∃ a b, A a ∧ M a ∧ A b ∧ M b ∧ a ≠ b := by
  classical
  obtain ⟨p0, hp0⟩ := nonempty
  have rootNonempty : ∃ a, A a ∧ M a := by
    rcases (allContacts p0 hp0).1 with ⟨a, hs, ha, _⟩ | ⟨a,b,hs,hb,he,_,_⟩
    · exact ⟨a, ha, inGroup a hs⟩
    · exact ⟨b, hb, closed a b (inGroup a hs) he⟩
  obtain ⟨c, hcA, hcM⟩ := rootNonempty
  apply Classical.byContradiction
  intro hn
  have only : ∀ a, A a → M a → a = c := by
    intro a ha hm
    apply Classical.byContradiction
    intro hne
    exact hn ⟨a,c,ha,hm,hcA,hcM,hne⟩
  have badOdd (v : α → Bool) (hv : v c = true) (hS : ¬ S c) :
      ¬ Contact S A E p0 v := by
    intro h
    rcases h with ⟨a, hs, ha, _⟩ | ⟨a,b,hs,hb,he,_,hvb⟩
    · have h := only a ha (inGroup a hs)
      subst a
      exact hS hs
    · have h := only b hb (closed a b (inGroup a hs) he)
      subst b
      simp [hv] at hvb
  have badEven (p v : α → Bool) (hpc : p c = false) (hvc : v c = false)
      (unique : ∀ a, S a → p a = false → a = c) :
      ¬ Contact S A E p v := by
    intro h
    rcases h with ⟨a, hs, ha, hne⟩ | ⟨a,b,hs,hb,he,hpa,_⟩
    · have h := only a ha (inGroup a hs)
      subst a
      exact hne (hpc.trans hvc.symm)
    · have ha := unique a hs hpa
      have hb' := only b hb (closed a b (inGroup a hs) he)
      subst a
      subst b
      exact noLoop c he
  by_cases hs : S c
  · obtain ⟨p, hp, hpc, hu⟩ := oneEven c hs
    cases hq : q c
    · exact badEven p q hpc hq hu (allContacts p hp).1
    · exact badEven p (flip q) hpc (by simp [flip,hq]) hu (allContacts p hp).2
  · cases hq : q c
    · exact badOdd (flip q) (by simp [flip,hq]) hs (allContacts p0 hp0).2
    · exact badOdd q hq hs (allContacts p0 hp0).1

-- Distinct singleton/even signatures and opposite-signature doubles:
-- choosing the far vertex even at a prescribed signature forces a cross edge.
theorem cross_edge_of_disjoint {α : Type} (S T : α → Prop)
    (E : α → α → Prop) (p q : α → Bool) (a b : α)
    (disj : ∀ x, S x → ¬ T x)
    (uniqueS : ∀ x, S x → p x = false → x = a)
    (uniqueT : ∀ x, T x → q x = false → x = b)
    (h : Contact S T E p q) : E a b := by
  rcases h with ⟨x, hs, ht, _⟩ | ⟨x,y,hs,ht,he,hp,hq⟩
  · exact False.elim (disj x hs ht)
  · have hx := uniqueS x hs hp
    have hy := uniqueT y ht hq
    subst x
    subst y
    exact he

-- Two pieces sharing a signature cannot both have a vertex even only there:
-- at any shared mark the parity is equal, and the sole even-even edge is a loop.
theorem shared_signature_impossible {α : Type} (S T : α → Prop)
    (E : α → α → Prop) (p q : α → Bool) (a : α)
    (hpa : p a = false) (hqa : q a = false)
    (uniqueS : ∀ x, S x → p x = false → x = a)
    (uniqueT : ∀ x, T x → q x = false → x = a)
    (noLoop : ¬ E a a) : ¬ Contact S T E p q := by
  intro h
  rcases h with ⟨x, hs, ht, hne⟩ | ⟨x,y,hs,ht,he,hp,hq⟩
  · cases hp : p x <;> cases hq : q x
    · exact hne (hp.trans hq.symm)
    · have h := uniqueS x hs hp
      subst x
      simp [hqa] at hq
    · have h := uniqueT x ht hq
      subst x
      simp [hpa] at hp
    · exact hne (hp.trans hq.symm)
  · have hx := uniqueS x hs hp
    have hy := uniqueT y ht hq
    subst x
    subst y
    exact noLoop he

-- A connected group containing a clique on N vertices has cycle rank g
-- with 2*g >= (N-1)*(N-2). This arithmetic is valid for N>=2.
theorem clique_rank_pays (N g : Nat) (hN : 2 ≤ N)
    (h : (N-1)*(N-2) ≤ 2*g) : N ≤ g+2 := by
  by_cases ht : N = 2
  · omega
  · have hn : 2 ≤ N-1 := by omega
    have hm := Nat.mul_le_mul_right (N-2) hn
    omega

theorem single_root_bound (rho rb r0 fg N : Nat)
    (allocation : rb+r0+fg ≤ rho+1+N)
    (payment : N ≤ r0+2) : fg+rb ≤ rho+3 := by omega

theorem double_root_bound (rho rb r0 fg N : Nat)
    (allocation : rb+r0+fg ≤ rho+2+N)
    (payment : N ≤ r0+1) : fg+rb ≤ rho+3 := by omega

theorem negative_defect (rho ej em fg fb rb : Nat)
    (neg : rho+ej+em ≤ fg+fb)
    (bound : fg+rb ≤ rho+3) : ej+em+rb ≤ fb+3 := by omega

end LocalRank16

#print axioms LocalRank16.group_meets_root_twice
#print axioms LocalRank16.cross_edge_of_disjoint
#print axioms LocalRank16.shared_signature_impossible
#print axioms LocalRank16.clique_rank_pays
#print axioms LocalRank16.single_root_bound
#print axioms LocalRank16.double_root_bound
#print axioms LocalRank16.negative_defect
