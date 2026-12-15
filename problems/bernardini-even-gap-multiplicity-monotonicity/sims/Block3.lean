import Std

namespace Block3

abbrev Poly := Nat → Nat

def one : Poly := fun n => if n = 0 then 1 else 0

def plus (p q : Poly) : Poly := fun n => p n + q n

def X (p : Poly) : Poly
  | 0 => 0
  | n+1 => p n

def A (p : Poly) : Poly := plus p (X p)

def K (p : Poly) : Poly := X (A (A p))

def le (p q : Poly) : Prop := ∀ n, p n ≤ q n

theorem plus_le {p q r s : Poly} (h : le p q) (g : le r s) :
    le (plus p r) (plus q s) := fun n => Nat.add_le_add (h n) (g n)

theorem X_le {p q : Poly} (h : le p q) : le (X p) (X q) := by
  intro n
  cases n with
  | zero => exact Nat.le_refl _
  | succ n => exact h n

theorem A_le {p q : Poly} (h : le p q) : le (A p) (A q) := plus_le h (X_le h)

theorem K_le {p q : Poly} (h : le p q) : le (K p) (K q) := X_le (A_le (A_le h))

theorem X_plus (p q : Poly) : X (plus p q) = plus (X p) (X q) := by
  funext n
  cases n <;> rfl

theorem X_A (p : Poly) : X (A p) = A (X p) := by
  unfold A
  rw [X_plus]

theorem A_plus (p q : Poly) : A (plus p q) = plus (A p) (A q) := by
  unfold A
  rw [X_plus]
  funext n
  unfold plus
  omega

theorem K_plus (p q : Poly) : K (plus p q) = plus (K p) (K q) := by
  unfold K
  rw [A_plus, A_plus, X_plus]

theorem K_X (p : Poly) : K (X p) = X (K p) := by
  unfold K
  rw [← X_A, ← X_A]

theorem K_A (p : Poly) : K (A p) = A (K p) := by
  unfold K
  rw [X_A]

structure Row where
  p : Poly
  q : Poly
  r : Poly

def initial : Row := ⟨one, A one, A (A one)⟩

def step (s : Row) : Row :=
  ⟨plus s.p (X s.q), plus s.p (X s.r), plus s.p (X (A s.r))⟩

def rk (s : Row) : Row := ⟨K s.p, K s.q, K s.r⟩

def rle (s t : Row) : Prop := le s.p t.p ∧ le s.q t.q ∧ le s.r t.r

def rows : Nat → Row
  | 0 => initial
  | n+1 => step (rows n)

def tailEval (s : Row) : Poly :=
  plus (plus (plus s.p (X (A s.p))) (X s.q)) (X (X (A (A s.r))))

def tail (n : Nat) : Poly := tailEval (rows n)

-- n = L - 2 for a block of length L >= 2.
-- p0 = 1 + x(1+x); p1 = x; p2 = x^2(1+x)^2.

theorem step_le {s t : Row} (h : rle s t) : rle (step s) (step t) :=
  ⟨plus_le h.1 (X_le h.2.1), plus_le h.1 (X_le h.2.2),
    plus_le h.1 (X_le (A_le h.2.2))⟩

theorem step_rk (s : Row) : step (rk s) = rk (step s) := by
  cases s
  simp [step, rk, K_plus, K_X, K_A]

theorem tailEval_le {s t : Row} (h : rle s t) : le (tailEval s) (tailEval t) :=
  plus_le (plus_le (plus_le h.1 (X_le (A_le h.1))) (X_le h.2.1))
    (X_le (X_le (A_le (A_le h.2.2))))

theorem tailEval_rk (s : Row) : tailEval (rk s) = K (tailEval s) := by
  simp [tailEval, rk, K_plus, K_X, K_A]

-- A finite support certificate. No native evaluator or extra axioms.
def support (p : Poly) (N : Nat) : Prop := ∀ n, N ≤ n → p n = 0

theorem support_one : support one 1 := by
  intro n h
  simp [one, show n ≠ 0 by omega]

theorem support_mono {p : Poly} {N M : Nat} (h : support p N) (hm : N ≤ M) :
    support p M := fun n hn => h n (Nat.le_trans hm hn)

theorem support_plus {p q : Poly} {N : Nat} (hp : support p N) (hq : support q N) :
    support (plus p q) N := by
  intro n h
  simp [plus, hp n h, hq n h]

theorem support_X {p : Poly} {N : Nat} (hp : support p N) : support (X p) (N+1) := by
  intro n h
  cases n with
  | zero => rfl
  | succ n => exact hp n (by omega)

theorem support_A {p : Poly} {N : Nat} (hp : support p N) : support (A p) (N+1) :=
  support_plus (support_mono hp (by omega)) (support_X hp)

theorem support_K {p : Poly} {N : Nat} (hp : support p N) : support (K p) (N+3) :=
  support_X (support_A (support_A hp))

def rsupport (s : Row) (N : Nat) : Prop := support s.p N ∧ support s.q N ∧ support s.r N

theorem support_rows (n : Nat) : rsupport (rows n) (2*n+3) := by
  induction n with
  | zero =>
    exact ⟨support_mono support_one (by decide),
      support_mono (support_A support_one) (by decide), support_A (support_A support_one)⟩
  | succ n ih =>
    refine ⟨?_, ?_, ?_⟩
    · exact support_plus (support_mono ih.1 (by omega))
        (support_mono (support_X ih.2.1) (by omega))
    · exact support_plus (support_mono ih.1 (by omega))
        (support_mono (support_X ih.2.2) (by omega))
    · exact support_plus (support_mono ih.1 (by omega))
        (support_mono (support_X (support_A ih.2.2)) (by omega))

theorem le_of_fin {p q : Poly} {N : Nat} (hp : support p N)
    (h : ∀ i : Fin N, p i.val ≤ q i.val) : le p q := by
  intro n
  by_cases hn : n < N
  · exact h ⟨n, hn⟩
  · rw [hp n (by omega)]
    exact Nat.zero_le _

-- Exact coefficientwise positivity of w B^5 - x(1+x)^2 w B^3.
theorem row_base : rle (rk (rows 3)) (rows 5) := by
  have h := support_rows 3
  refine ⟨le_of_fin (support_K h.1) ?_, le_of_fin (support_K h.2.1) ?_,
    le_of_fin (support_K h.2.2) ?_⟩ <;> decide

theorem row_growth (n : Nat) : rle (rk (rows (n+3))) (rows (n+5)) := by
  induction n with
  | zero => exact row_base
  | succ n ih =>
    change rle (rk (step (rows (n+3)))) (step (rows (n+5)))
    rw [← step_rk]
    exact step_le ih

theorem tail_growth (n : Nat) : le (K (tail (n+3))) (tail (n+5)) := by
  have h := tailEval_le (row_growth n)
  rw [tailEval_rk] at h
  exact h

-- The two last pre-block polynomials. H1 = 1+x+x^2;
-- H2 = 1+2x+2x^2+2x^3+x^4.
def H1 : Poly := plus one (X (A one))
def H2 : Poly := plus (A one) (plus (X (A one)) (X (X (A (A one)))))

def powA : Nat → Poly → Poly
  | 0, p => p
  | n+1, p => A (powA n p)

def powX : Nat → Poly → Poly
  | 0, p => p
  | n+1, p => X (powX n p)

def boundOdd (n : Nat) : Poly := powX ((n+2)/2) (powA n H2)
def boundEven (n : Nat) : Poly := powX ((n+3)/2) (powA (n+1) H1)

theorem powX_A (n : Nat) (p : Poly) : powX n (A p) = A (powX n p) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [powX, ih, X_A]

theorem boundOdd_step (n : Nat) : boundOdd (n+2) = K (boundOdd n) := by
  unfold boundOdd
  rw [show (n+2+2)/2 = (n+2)/2+1 by omega]
  simp only [powA, powX, powX_A, K]

theorem boundEven_step (n : Nat) : boundEven (n+2) = K (boundEven n) := by
  unfold boundEven
  rw [show (n+2+3)/2 = (n+3)/2+1 by omega]
  simp only [powA, powX, powX_A, K]

theorem support_H1 : support H1 3 := support_plus
  (support_mono support_one (by decide)) (support_X (support_A support_one))

theorem support_H2 : support H2 5 := support_plus
  (support_mono (support_A support_one) (by decide))
  (support_plus (support_mono (support_X (support_A support_one)) (by decide))
    (support_X (support_X (support_A (support_A support_one)))))

theorem support_powA (n N : Nat) (p : Poly) (h : support p N) :
    support (powA n p) (N+n) := by
  induction n with
  | zero => exact h
  | succ n ih => exact support_A ih

theorem support_powX (n N : Nat) (p : Poly) (h : support p N) :
    support (powX n p) (N+n) := by
  induction n with
  | zero => exact h
  | succ n ih => exact support_X ih

theorem support_boundOdd (n : Nat) : support (boundOdd n) (5+n+(n+2)/2) :=
  support_powX _ _ _ (support_powA _ _ _ support_H2)

theorem support_boundEven (n : Nat) : support (boundEven n) (3+(n+1)+(n+3)/2) :=
  support_powX _ _ _ (support_powA _ _ _ support_H1)

-- P2 >= (1+x) P1 proves the only adjacent pre-block comparison.
theorem preblock_comparison : le (A H1) H2 := by
  exact le_of_fin (support_A support_H1) (by decide)

-- Five base values n=0,...,4, i.e. L=2,...,6.
theorem baseOdd (n : Nat) (h : n ≤ 4) : le (boundOdd n) (tail n) := by
  have hs : n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 := by omega
  rcases hs with h0 | h1 | h2 | h3 | h4 <;> subst n <;>
    exact le_of_fin (support_boundOdd _) (by decide)

theorem baseEven (n : Nat) (h : n ≤ 4) : le (boundEven n) (tail n) := by
  have hs : n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 := by omega
  rcases hs with h0 | h1 | h2 | h3 | h4 <;> subst n <;>
    exact le_of_fin (support_boundEven _) (by decide)

theorem le_trans {p q r : Poly} (h : le p q) (g : le q r) : le p r :=
  fun n => Nat.le_trans (h n) (g n)

-- All-length polynomial comparisons, no finite-range assumption.
theorem odd_bound (n : Nat) : le (boundOdd n) (tail n) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n ≤ 4
    · exact baseOdd n h
    · let j := n-5
      have hn : n = j+5 := by dsimp [j]; omega
      have ih' := ih (j+3) (by omega)
      rw [hn, show j+5 = (j+3)+2 by omega, boundOdd_step]
      exact le_trans (K_le ih') (tail_growth j)

theorem even_bound (n : Nat) : le (boundEven n) (tail n) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : n ≤ 4
    · exact baseEven n h
    · let j := n-5
      have hn : n = j+5 := by dsimp [j]; omega
      have ih' := ih (j+3) (by omega)
      rw [hn, show j+5 = (j+3)+2 by omega, boundEven_step]
      exact le_trans (K_le ih') (tail_growth j)

#print axioms preblock_comparison
#print axioms odd_bound
#print axioms even_bound
end Block3
