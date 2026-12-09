import Std

/-!
The finite algebraic degree bound in the Wronskian continuation proof.
A polynomial is a finite list of monomials (exponent, rational coefficient);
repetitions and zero coefficients are allowed. `Bound` is an upper bound on
all listed exponents, hence also on the degree after collecting terms.
The analytic branches, derivative rule for real powers, Wronskian identities,
complex continuation, and norm estimates are not formalized in this file.
-/
namespace WronskianDegree46

abbrev Poly := List (Nat × Rat)

def Bound (p : Poly) (k : Nat) : Prop := ∀ t ∈ p, t.1 ≤ k

def mul (p q : Poly) : Poly :=
  p.flatMap (fun a => q.map (fun b => (a.1 + b.1, a.2 * b.2)))

def scale (c : Rat) (p : Poly) : Poly :=
  p.map (fun a => (a.1, c * a.2))

def deriv (p : Poly) : Poly :=
  p.filterMap (fun a => if a.1 = 0 then none else some (a.1 - 1, (a.1 : Rat) * a.2))

def one : Poly := [(0, 1)]

theorem bound_mono {p : Poly} {k l : Nat} (h : Bound p k) (hle : k ≤ l) : Bound p l := by
  intro t ht
  exact Nat.le_trans (h t ht) hle

theorem bound_one : Bound one 0 := by
  intro t ht
  simp [one] at ht
  subst t
  decide

theorem bound_append {p q : Poly} {k : Nat} (hp : Bound p k) (hq : Bound q k) :
    Bound (p ++ q) k := by
  intro t ht
  rcases List.mem_append.mp ht with h | h
  · exact hp t h
  · exact hq t h

theorem bound_scale (c : Rat) {p : Poly} {k : Nat} (h : Bound p k) : Bound (scale c p) k := by
  intro t ht
  obtain ⟨a, ha, rfl⟩ := List.mem_map.mp ht
  exact h a ha

theorem bound_mul {p q : Poly} {k l : Nat} (hp : Bound p k) (hq : Bound q l) :
    Bound (mul p q) (k + l) := by
  intro t ht
  obtain ⟨a, ha, hm⟩ := List.mem_flatMap.mp ht
  obtain ⟨b, hb, rfl⟩ := List.mem_map.mp hm
  exact Nat.add_le_add (hp a ha) (hq b hb)

theorem bound_deriv_strong {p : Poly} {k : Nat} (hp : Bound p k) :
    ∀ t ∈ deriv p, t.1 + 1 ≤ k := by
  intro t ht
  obtain ⟨a, ha, heq⟩ := List.mem_filterMap.mp ht
  by_cases hz : a.1 = 0
  · simp [hz] at heq
  · simp [hz] at heq
    subst t
    have H := hp a ha
    simp only
    omega

theorem bound_deriv_quadratic {q : Poly} (hq : Bound q 2) : Bound (deriv q) 1 := by
  intro t ht
  have H := bound_deriv_strong hq t ht
  omega

-- A_{k+1}=q A_k'-(N+k)q' A_k for f=q^(-N).
def nextNum (q a : Poly) (nu : Rat) (k : Nat) : Poly :=
  mul q (deriv a) ++ scale (-(nu + (k : Rat))) (mul (deriv q) a)

theorem bound_nextNum {q a : Poly} {k : Nat} (hq : Bound q 2) (ha : Bound a k) (nu : Rat) :
    Bound (nextNum q a nu k) (k + 1) := by
  apply bound_append
  · intro t ht
    obtain ⟨u, hu, hm⟩ := List.mem_flatMap.mp ht
    obtain ⟨v, hv, rfl⟩ := List.mem_map.mp hm
    have H1 := hq u hu
    have H2 := bound_deriv_strong ha v hv
    simp only
    omega
  · apply bound_scale
    have H := bound_mul (bound_deriv_quadratic hq) ha
    simpa [Nat.add_comm] using H

def numerator (q : Poly) (nu : Rat) : Nat → Poly
  | 0 => one
  | k + 1 => nextNum q (numerator q nu k) nu k

theorem bound_numerator {q : Poly} (hq : Bound q 2) (nu : Rat) (k : Nat) :
    Bound (numerator q nu k) k := by
  induction k with
  | zero => exact bound_one
  | succ k ih => exact bound_nextNum hq ih nu

def pow (q : Poly) : Nat → Poly
  | 0 => one
  | k + 1 => mul q (pow q k)

theorem bound_pow {q : Poly} (hq : Bound q 2) (k : Nat) : Bound (pow q k) (2 * k) := by
  induction k with
  | zero => exact bound_one
  | succ k ih =>
    have H := bound_mul hq ih
    simpa [pow, Nat.mul_succ, Nat.add_comm] using H

-- Clearing q_i^(N+j-1) from column i of W_j yields this entry in row k.
def clearedEntry (q : Poly) (nu : Rat) (j k : Nat) : Poly :=
  mul (pow q (j - 1 - k)) (numerator q nu k)

theorem bound_clearedEntry {q : Poly} (hq : Bound q 2) (nu : Rat) {j k : Nat} (hk : k < j) :
    Bound (clearedEntry q nu j k) (2 * j - 2 - k) := by
  apply bound_mono (bound_mul (bound_pow hq _) (bound_numerator hq nu k))
  omega

theorem bound_clearedEntry_coarse {q : Poly} (hq : Bound q 2) (nu : Rat) {j k : Nat} (hk : k < j) :
    Bound (clearedEntry q nu j k) (2 * j) := by
  apply bound_mono (bound_clearedEntry hq nu hk)
  omega

-- A determinant summand chooses one entry from each row. This bound holds
-- even without the permutation condition on chosen columns.
def prod (ps : List Poly) : Poly := ps.foldr mul one

theorem bound_prod_uniform (ps : List Poly) (k : Nat) (h : ∀ p ∈ ps, Bound p k) :
    Bound (prod ps) (ps.length * k) := by
  induction ps with
  | nil => simpa [prod] using bound_one
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    have H := bound_mul hp ht
    simpa [prod, Nat.succ_mul, Nat.add_comm] using H

def rowTerm (qs : Nat → Poly) (nu : Rat) (j : Nat) : Poly :=
  prod ((List.range j).map (fun k => clearedEntry (qs k) nu j k))

theorem bound_rowTerm (qs : Nat → Poly) (h : ∀ k, Bound (qs k) 2) (nu : Rat) (j : Nat) :
    Bound (rowTerm qs nu j) (2 * j * j) := by
  have H := bound_prod_uniform ((List.range j).map (fun k => clearedEntry (qs k) nu j k)) (2*j) (by
    intro p hp
    obtain ⟨k, hk, rfl⟩ := List.mem_map.mp hp
    exact bound_clearedEntry_coarse (h k) nu (List.mem_range.mp hk))
  simpa [rowTerm, Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc] using H

def sumPolys (ps : List Poly) : Poly := ps.flatten

theorem bound_sumPolys (ps : List Poly) (k : Nat) (h : ∀ p ∈ ps, Bound p k) :
    Bound (sumPolys ps) k := by
  intro t ht
  obtain ⟨p, hp, ht'⟩ := List.mem_flatten.mp ht
  exact h p hp t ht'

-- Any finite signed expansion into j-row terms (in particular the
-- Leibniz determinant expansion) has numerator degree <= 2*j*j.
def determinantExpansion (terms : List (Rat × (Nat → Poly))) (nu : Rat) (j : Nat) : Poly :=
  sumPolys (terms.map (fun t => scale t.1 (rowTerm t.2 nu j)))

theorem bound_determinantExpansion (terms : List (Rat × (Nat → Poly))) (nu : Rat) (j : Nat)
    (h : ∀ t ∈ terms, ∀ k, Bound (t.2 k) 2) :
    Bound (determinantExpansion terms nu j) (2*j*j) := by
  apply bound_sumPolys
  intro p hp
  obtain ⟨t, ht, rfl⟩ := List.mem_map.mp hp
  exact bound_scale _ (bound_rowTerm t.2 (h t ht) nu j)

-- Summing the degree bounds for all prefixes yields O(n^3) exceptional
-- roots. A coarse bound is enough for the line-selection clearance.
theorem prefixDegreeBudget (js : List Nat) (n : Nat)
    (h : ∀ j ∈ js, j ≤ n) :
    (js.map (fun j => 2*j*j)).sum ≤ js.length * (2*n*n) := by
  induction js with
  | nil => simp
  | cons j js ih =>
    have hj := h j (by simp)
    have ht := ih (fun k hk => h k (by simp [hk]))
    have Hj : 2*j*j ≤ 2*n*n := by
      exact Nat.mul_le_mul (Nat.mul_le_mul_left 2 hj) hj
    change 2*j*j + (js.map (fun k => 2*k*k)).sum ≤ (js.length+1)*(2*n*n)
    rw [Nat.add_mul, Nat.one_mul]
    exact Nat.le_trans (Nat.add_le_add Hj ht) (by omega)

#print axioms bound_nextNum
#print axioms bound_numerator
#print axioms bound_clearedEntry
#print axioms bound_determinantExpansion
#print axioms prefixDegreeBudget

end WronskianDegree46
