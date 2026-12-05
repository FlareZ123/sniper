import Std

namespace SingletonRootAgent69

/-- The arithmetic core of rigidity for maps of a directed path. -/
theorem path_height (f : Nat → Nat) (m : Nat)
    (step : ∀ i, i < m → f (i+1) = f i + 1) :
    ∀ i, i ≤ m → f i = f 0 + i := by
  intro i
  induction i with
  | zero => intro _; simp
  | succ i ih =>
    intro hi
    have h := step i (by omega)
    have hp := ih (by omega)
    omega

/-- Two distinct vertices of the same directed path cannot map to one
    prototype in a directed-path quotient. -/
theorem path_injective (f : Nat → Nat) (m i j : Nat)
    (step : ∀ k, k < m → f (k+1) = f k + 1)
    (hi : i ≤ m) (hj : j ≤ m) (he : f i = f j) : i = j := by
  have h1 := path_height f m step i hi
  have h2 := path_height f m step j hj
  omega

/-- A directed path homomorphism to a path of the same order is identity
    after using the canonical directed coordinate on both paths. -/
theorem equal_path_rigid (f : Nat → Nat) (m : Nat)
    (step : ∀ i, i < m → f (i+1) = f i + 1)
    (bound : ∀ i, i ≤ m → f i ≤ m) :
    ∀ i, i ≤ m → f i = i := by
  have h := path_height f m step m (by omega)
  have b := bound m (by omega)
  have h0 : f 0 = 0 := by omega
  intro i hi
  have h1 := path_height f m step i hi
  omega

/-- With two separated positive seed components, the unique added root
    exceeds all seed weights and the component ranges are disjoint. -/
theorem root_separation (T1 T2 d1 d2 : Nat)
    (p1 : 0 < T1) (p2 : 0 < T2)
    (b1 : d1 ≤ T1) (b2 : d2 ≤ T2) (sep : T1 < d2) :
    d1 < d2 ∧ d1 < T1+T2 ∧ d2 < T1+T2 := by
  omega

#print axioms path_height
#print axioms path_injective
#print axioms equal_path_rigid
#print axioms root_separation

end SingletonRootAgent69
