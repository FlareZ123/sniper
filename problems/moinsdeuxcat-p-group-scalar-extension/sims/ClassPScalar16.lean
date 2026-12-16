import Lean

namespace ClassPScalar16

-- The commutator collection in UT4, using only associativity,
-- the indicated commutator identities, and right cancellation.
theorem root_collection {G : Type} (mul : G → G → G)
    (assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (cancel : ∀ a b c, mul a c = mul b c → a = b)
    (A B C D E P Q : G)
    (ab : mul A B = mul D (mul B A))
    (bc : mul B C = mul E (mul C B))
    (ac : mul A C = mul C A)
    (de : mul D E = mul E D)
    (dc : mul D C = mul P (mul C D))
    (ae : mul A E = mul Q (mul E A))
    (ep : mul E P = mul P E) : P = Q := by
  have h1 : mul A (mul B C) = mul P (mul E (mul C (mul D (mul B A)))) := by
    calc
      mul A (mul B C) = mul (mul A B) C := (assoc ..).symm
      _ = mul (mul D (mul B A)) C := by rw [ab]
      _ = mul D (mul B (mul A C)) := by simp only [assoc]
      _ = mul D (mul B (mul C A)) := by rw [ac]
      _ = mul D (mul (mul B C) A) := by rw [assoc B C A]
      _ = mul D (mul (mul E (mul C B)) A) := by rw [bc]
      _ = mul (mul D E) (mul C (mul B A)) := by simp only [assoc]
      _ = mul (mul E D) (mul C (mul B A)) := by rw [de]
      _ = mul E (mul (mul D C) (mul B A)) := by simp only [assoc]
      _ = mul E (mul (mul P (mul C D)) (mul B A)) := by rw [dc]
      _ = mul (mul E P) (mul C (mul D (mul B A))) := by simp only [assoc]
      _ = mul (mul P E) (mul C (mul D (mul B A))) := by rw [ep]
      _ = _ := assoc ..
  have h2 : mul A (mul B C) = mul Q (mul E (mul C (mul D (mul B A)))) := by
    calc
      mul A (mul B C) = mul A (mul E (mul C B)) := by rw [bc]
      _ = mul (mul A E) (mul C B) := (assoc ..).symm
      _ = mul (mul Q (mul E A)) (mul C B) := by rw [ae]
      _ = mul Q (mul E (mul (mul A C) B)) := by simp only [assoc]
      _ = mul Q (mul E (mul (mul C A) B)) := by rw [ac]
      _ = mul Q (mul E (mul C (mul A B))) := by rw [assoc C A B]
      _ = _ := by rw [ab]
  exact cancel _ _ _ (h1.symm.trans h2)

-- The diagonal norm at length p says L_t^(p-1)(t)=t. In an
-- associative product it already implies L_t^p=L_t, no extra layer.
def iter {V : Type} (m : V → V → V) (t : V) : Nat → V → V
  | 0, x => x
  | n+1, x => m t (iter m t n x)

theorem iter_product {V : Type} (m : V → V → V)
    (assoc : ∀ a b c, m (m a b) c = m a (m b c))
    (t x : V) (n : Nat) :
    iter m t n (m t x) = m (iter m t n t) x := by
  induction n with
  | zero => rfl
  | succ n ih =>
      simp only [iter]
      rw [ih, assoc]

theorem iter_succ_right {V : Type} (m : V → V → V) (t x : V) (n : Nat) :
    iter m t (n+1) x = iter m t n (m t x) := by
  induction n with
  | zero => rfl
  | succ n ih =>
      change m t (iter m t (n+1) x) = m t (iter m t n (m t x))
      rw [ih]

theorem norm_implies_potent_operator {V : Type} (m : V → V → V)
    (assoc : ∀ a b c, m (m a b) c = m a (m b c))
    (t : V) (p : Nat) (hp : 0 < p)
    (norm : iter m t (p-1) t = t) (x : V) :
    iter m t p x = m t x := by
  have h : p-1+1 = p := by omega
  calc
    iter m t p x = iter m t (p-1+1) x := by rw [h]
    _ = iter m t (p-1) (m t x) := iter_succ_right ..
    _ = m (iter m t (p-1) t) x := iter_product m assoc ..
    _ = _ := by rw [norm]

#print axioms root_collection
#print axioms iter_product
#print axioms iter_succ_right
#print axioms norm_implies_potent_operator
end ClassPScalar16
