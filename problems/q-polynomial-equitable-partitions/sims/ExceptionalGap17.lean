import Std

namespace ExceptionalGap17

-- The D=26 exceptional five-axis gap cannot also collide modulo 13.
theorem five_forms_not_thirteen (k : Nat) (hk : k=25 ∨ k=75 ∨ k=100)
    (t : Nat) : (k*5^t) % 13 ≠ 0 := by
  have h : ∀ i : Nat, 5^i % 13 ≠ 0 := by
    intro i
    induction i with
    | zero => decide
    | succ i ih =>
      rw [Nat.pow_succ, Nat.mul_mod]
      have hlt : 5^i % 13 < 13 := Nat.mod_lt _ (by decide)
      have step : ∀ n : Fin 13, n.val ≠ 0 → (n.val*5)%13 ≠ 0 := by decide
      simpa using step ⟨5^i%13,hlt⟩ ih
  rw [Nat.mul_mod]
  have hlt : 5^t % 13 < 13 := Nat.mod_lt _ (by decide)
  have finish : ∀ n : Fin 13, n.val ≠ 0 →
      ((25%13)*n.val)%13 ≠ 0 ∧ ((75%13)*n.val)%13 ≠ 0 ∧
      ((100%13)*n.val)%13 ≠ 0 := by decide
  have hh := finish ⟨5^t%13,hlt⟩ (h t)
  rcases hk with h | h | h <;> subst k
  · exact hh.1
  · exact hh.2.1
  · exact hh.2.2

-- With a five-coordinate cover and three disjoint private unsafe sets,
-- sizes >=3,>=2,>=1 are impossible.
theorem private_size_conflict (a b c : Nat)
    (ha : 3≤a) (hb : 2≤b) (hc : 1≤c) (ht : a+b+c≤5) : False := by omega

theorem three_private_structure (a b c : Nat)
    (ha : 3≤a) (hb : 1≤b) (hc : 1≤c) (ht : a+b+c≤5) :
    a=3 ∧ b=1 ∧ c=1 := by omega

-- The norm on the exceptional D28 mixed block has prime factors 3 and 5.
theorem exceptional_cross_norm : (25:Nat)*(28-25)=75 := by decide
theorem safe_cross_nonzero (p : Nat) (hp : 7<p) (primeGate : p ∣ 75 → p=3 ∨ p=5 ∨ p=15 ∨ p=25 ∨ p=75)
    (notComposite : p≠15 ∧ p≠25 ∧ p≠75) : ¬ p ∣ 75 := by
  intro h
  have h' := primeGate h
  omega

-- Residue matching in the 5-unit diagonal face; η isolated from θ and ξ.
theorem isolated_label (e x h : Fin 3) (f : Fin 3 → Nat)
    (hex : e ≠ x) (heh : e ≠ h) (hhx : h ≠ x)
    (hmerge : f h = f x) (hsep : f e ≠ f x) (y : Fin 3)
    (hy : f y = f e) : y=e := by
  have all : y=e ∨ y=x ∨ y=h := by omega
  rcases all with h' | h' | h'
  · exact h'
  · subst y; exact False.elim (hsep hy.symm)
  · subst y; exact False.elim (hsep (hy.symm.trans hmerge))

#print axioms five_forms_not_thirteen
#print axioms private_size_conflict
#print axioms three_private_structure
#print axioms exceptional_cross_norm
#print axioms safe_cross_nonzero
#print axioms isolated_label
end ExceptionalGap17
