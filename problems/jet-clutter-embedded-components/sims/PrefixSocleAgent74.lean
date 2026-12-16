import Std

/-! Algebraic/combinatorial cores of the all-associated-primes test.
    The commutative-algebra flatness/completion and splitting algebra
    arguments are given in the accompanying manuscript. -/
namespace PrefixSocleAgent74
universe u

section Triangular
variable {R : Type u} [Zero R] [One R] [Add R] [Mul R] [Sub R]

-- Reversed coefficients of a monic polynomial: p 0 = 1.
-- Given arbitrary prescribed leading coefficients x, solve the coefficients
-- of its complementary factor in descending degree order.
def tailCoeff (p q : Nat → R) (n : Nat) : R :=
  ((List.range n).map (fun i => p (i+1) * q (n-(i+1)))).sum

def solve (p x : Nat → R) (n : Nat) : R :=
  x n - ((List.range n).attach.map (fun i =>
    p (i.val+1) * solve p x (n-(i.val+1)))).sum
termination_by n
decreasing_by
  have h := List.mem_range.mp i.property
  omega

theorem solve_equation (p x : Nat → R) (n : Nat) :
    solve p x n = x n - tailCoeff p (solve p x) n := by
  rw [solve, tailCoeff]
  congr 1
  exact congrArg List.sum (List.attach_map_val (l := List.range n)
    (f := fun i => p (i+1) * solve p x (n-(i+1))))

def conv (p q : Nat → R) (n : Nat) : R :=
  ((List.range (n+1)).map (fun i => p i * q (n-i))).sum

theorem conv_head (p q : Nat → R) (n : Nat) :
    conv p q n = p 0*q n + tailCoeff p q n := by
  unfold conv tailCoeff
  rw [List.range_succ_eq_map, List.map_cons, List.sum_cons, List.map_map]
  simp [Function.comp_def, Nat.succ_eq_add_one]

theorem solve_correct (p x : Nat → R) (hp : p 0=1)
    (one_mul : ∀ a : R, 1*a=a) (sub_add_cancel : ∀ a b : R, (a-b)+b=a) :
    conv p (solve p x) = x := by
  funext n
  rw [conv_head, hp, one_mul, solve_equation]
  exact sub_add_cancel _ _

-- Only the finitely many requested leading coefficients matter.
-- Any other factor matching these coefficients is forced to coincide there.
theorem solve_unique_prefix (p x q : Nat → R) (m : Nat) (hp : p 0=1)
    (one_mul : ∀ a : R, 1*a=a)
    (sub_add_cancel : ∀ a b : R, (a-b)+b=a)
    (right_cancel : ∀ a b c : R, a+c=b+c → a=b)
    (h : ∀ n, n<m → conv p q n=x n) :
    ∀ n, n<m → q n=solve p x n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn
    have he := (h n hn).trans (congrFun (solve_correct p x hp one_mul sub_add_cancel) n).symm
    rw [conv_head, conv_head, hp, one_mul, one_mul] at he
    have ht : tailCoeff p q n = tailCoeff p (solve p x) n := by
      unfold tailCoeff
      congr 1
      apply List.map_congr_left
      intro i hi
      have hil := List.mem_range.mp hi
      rw [ih (n-(i+1)) (by omega) (by omega)]
    rw [ht] at he
    exact right_cancel _ _ _ he
end Triangular

section MonomialBound
-- A finitely generated monomial ideal, described by exponent vectors on
-- Fin N. If a standard monomial is a socle corner, its exponent in each
-- coordinate is one less than the exponent of an initial-ideal generator.
def Divides {N : Nat} (a b : Fin N → Nat) : Prop := ∀ i, a i ≤ b i

def bump {N : Nat} (m : Fin N → Nat) (i : Fin N) : Fin N → Nat :=
  fun j => m j + if j=i then 1 else 0

def degree {N : Nat} (m : Fin N → Nat) : Nat :=
  (List.ofFn m).sum

theorem corner_coordinate {N : Nat} (m g : Fin N → Nat) (i : Fin N)
    (h : Divides g (bump m i)) (hn : ¬ Divides g m) : g i = m i+1 := by
  have hle := h i
  simp [bump] at hle
  by_cases he : g i = m i+1
  · exact he
  · have hle' : g i ≤ m i := by omega
    exfalso
    apply hn
    intro j
    by_cases hj : j=i
    · simpa only [hj] using hle'
    · have hh := h j
      simpa [bump, hj] using hh

theorem sum_le_mul_length (xs : List Nat) (D : Nat)
    (h : ∀ x ∈ xs, x≤D) : xs.sum ≤ xs.length*D := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hr := ih (fun x hx => h x (by simp [hx]))
    simp [Nat.add_mul]
    omega

theorem degree_bound_of_coordinates {N : Nat} (m : Fin N → Nat) (D : Nat)
    (h : ∀ i, m i ≤ D) : degree m ≤ N*D := by
  unfold degree
  have hh : ∀ x ∈ List.ofFn m, x≤D := by
    intro x hx
    rw [List.mem_ofFn] at hx
    obtain ⟨i, hi⟩ := hx
    rw [← hi]
    exact h i
  simpa using sum_le_mul_length (List.ofFn m) D hh

theorem socle_degree_bound {N : Nat} (G : List (Fin N → Nat)) (m : Fin N → Nat)
    (D : Nat) (hD : 1≤D)
    (generatorBound : ∀ g ∈ G, ∀ i, g i≤D)
    (standard : ∀ g ∈ G, ¬ Divides g m)
    (corner : ∀ i, ∃ g ∈ G, Divides g (bump m i)) :
    degree m ≤ N*(D-1) := by
  apply degree_bound_of_coordinates
  intro i
  obtain ⟨g, hg, hd⟩ := corner i
  have he := corner_coordinate m g i hd (standard g hg)
  have hb := generatorBound g hg i
  omega
end MonomialBound

#print axioms solve_correct
#print axioms solve_unique_prefix
#print axioms corner_coordinate
#print axioms socle_degree_bound
end PrefixSocleAgent74
