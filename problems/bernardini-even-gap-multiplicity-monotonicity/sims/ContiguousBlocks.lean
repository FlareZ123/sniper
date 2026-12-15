import Std

/-!
  Arithmetic component of the all-start, all-length contiguous high-gap block
  theorem. Coefficients are natural numbers; `choose` is the coefficient of
  x^i in (1+x)^n, by Pascal recurrence. The two upper polynomials are exactly
  those specified in the manuscript (after removing a common A^(L-2)).
  This checks unbounded parameter inequalities, not a finite sample. The
  correspondence with normalized relative ideals is proved in the manuscript.
-/
namespace ContiguousBlocks

abbrev Poly := Nat → Nat

def choose : Nat → Nat → Nat
  | 0, 0 => 1
  | 0, _+1 => 0
  | _+1, 0 => 1
  | n+1, i+1 => choose n i + choose n (i+1)

@[simp] theorem choose_zero (n : Nat) : choose n 0 = 1 := by
  cases n <;> rfl

theorem choose_support (n i : Nat) (h : n < i) : choose n i = 0 := by
  induction n generalizing i with
  | zero =>
    cases i with
    | zero => omega
    | succ i => rfl
  | succ n ih =>
    cases i with
    | zero => omega
    | succ i =>
      change choose n i + choose n (i+1) = 0
      rw [ih i (by omega), ih (i+1) (by omega)]

theorem choose_pos (n i : Nat) (h : i ≤ n) : 1 ≤ choose n i := by
  induction n generalizing i with
  | zero =>
    have he : i = 0 := by omega
    subst i
    decide
  | succ n ih =>
    cases i with
    | zero => simp
    | succ i =>
      change 1 ≤ choose n i + choose n (i+1)
      have hp := ih i (by omega)
      omega

theorem choose_top (n : Nat) : choose n n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change choose n n + choose n (n+1) = 1
    rw [ih, choose_support n (n+1) (by omega)]

theorem choose_one (n : Nat) : choose n 1 = n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change choose n 0 + choose n 1 = n+1
    rw [choose_zero, ih, Nat.add_comm]

theorem choose_penultimate (n : Nat) : choose (n+1) n = n+1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change choose (n+1) n + choose (n+1) (n+1) = n+2
    rw [ih, choose_top]

theorem choose_interior (n i : Nat) (h0 : 0 < i) (h1 : i < n) : n ≤ choose n i := by
  induction n generalizing i with
  | zero => omega
  | succ n ih =>
    by_cases h : i = 1
    · subst i
      rw [choose_one]
      exact Nat.le_refl _
    · by_cases ht : i = n
      · subst i
        rw [choose_penultimate]
        exact Nat.le_refl _
      · cases i with
        | zero => omega
        | succ j =>
          change n+1 ≤ choose n j + choose n (j+1)
          have hA := ih j (by omega) (by omega)
          have hB := choose_pos n (j+1) (by omega)
          omega

-- A^n - x^H dominates A^(n-1) when 1 <= H <= n.
-- The subtraction is represented by putting the monomial on the RHS.
theorem binomial_reserve (n H i : Nat) (hh : 1 ≤ H) (hn : H ≤ n+1) :
    choose n i + (if i = H then 1 else 0) ≤ choose (n+1) i := by
  cases i with
  | zero => simp [show 0 ≠ H by omega]
  | succ i =>
    change choose n (i+1) + (if i+1 = H then 1 else 0) ≤ choose n i + choose n (i+1)
    split
    · rename_i h
      have hp := choose_pos n i (by omega)
      omega
    · omega

-- Initial N-term sum of coefficients.
def sumN (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sumN f n + f n

theorem sum_le_count (f : Nat → Nat) (h : ∀ i, f i ≤ 1) (N : Nat) :
    sumN f N ≤ N := by
  induction N with
  | zero => exact Nat.le_refl _
  | succ N ih =>
    change sumN f N + f N ≤ N+1
    have hb := h N
    omega

theorem sum_le_cut (f : Nat → Nat) (h : ∀ i, f i ≤ 1) (cut : Nat)
    (hz : ∀ i, cut ≤ i → f i = 0) (N : Nat) : sumN f N ≤ cut := by
  induction N with
  | zero => exact Nat.zero_le _
  | succ N ih =>
    change sumN f N + f N ≤ cut
    by_cases hn : cut ≤ N
    · rw [hz N hn, Nat.add_zero]
      exact ih
    · have hA := sum_le_count f h N
      have hB := h N
      omega

theorem sum_zero (f : Nat → Nat) (N : Nat) (h : ∀ k, k < N → f k = 0) :
    sumN f N = 0 := by
  induction N with
  | zero => rfl
  | succ N ih =>
    change sumN f N + f N = 0
    rw [ih (fun k hk => h k (by omega)), h N (by omega)]

-- Coefficient of x^k(1+x+...+x^(k+1)).
def longTerm (k i : Nat) : Nat := if k ≤ i ∧ i ≤ 2*k+1 then 1 else 0

def longUpper (K i : Nat) : Nat := sumN (fun k => longTerm k i) (K+1)

theorem longTerm_le (k i : Nat) : longTerm k i ≤ 1 := by
  unfold longTerm
  split <;> omega

theorem longUpper_count (K i : Nat) : longUpper K i ≤ K+1 :=
  sum_le_count _ (fun k => longTerm_le k i) _

theorem longUpper_degree_count (K i : Nat) : longUpper K i ≤ i+1 := by
  apply sum_le_cut _ (fun k => longTerm_le k i) (i+1)
  intro k hk
  simp [longTerm, show ¬k ≤ i by omega]

theorem longUpper_support (K i : Nat) (h : 2*K+1 < i) : longUpper K i = 0 := by
  apply sum_zero
  intro k hk
  simp [longTerm, show ¬i ≤ 2*k+1 by omega]

-- Coefficient of V_L = sum_{j=0}^{L-2} (j+1)x^j + L x^(L-1) (1+x).
def boundary (L n : Nat) : Nat :=
  if n+2 ≤ L then n+1 else if n+1 = L ∨ n = L then L else 0

-- Coefficient of V_L + x^L A^p.
def tailLower (L p n : Nat) : Nat :=
  boundary L n + if L ≤ n then choose p (n-L) else 0

theorem tail_low (L p n : Nat) (h : n+2 ≤ L) : n+1 ≤ tailLower L p n := by
  unfold tailLower boundary
  simp [h]

theorem tail_edge (L p n : Nat) (h : n+1 = L ∨ n = L) : L ≤ tailLower L p n := by
  have hn : ¬n+2 ≤ L := by omega
  simp [tailLower, boundary, hn, h]

theorem tail_high (L p n : Nat) (h0 : L < n) (h1 : n-L < p) : p ≤ tailLower L p n := by
  have hb := choose_interior p (n-L) (by omega) h1
  unfold tailLower
  split <;> omega

-- Long-block case r <= L+1. c = r-e, H = floor((L+e-1)/2).
-- Upper polynomial P_c = sum_{k=0}^{floor(c/2)} x^k Q_{k+1},
-- after telescoping and dropping the explicitly negative terms.
theorem long_dom (L r e i : Nat) (hL : 2 ≤ L) (he0 : 1 ≤ e) (he1 : e ≤ 2)
    (her : e ≤ r) (hr : r ≤ L+1) :
    longUpper ((r-e)/2) i ≤ tailLower L (r+1) ((L+e-1)/2+i) := by
  let c := r-e
  let K := c/2
  let H := (L+e-1)/2
  let n := H+i
  change longUpper K i ≤ tailLower L (r+1) n
  have hc : c ≤ L := by dsimp [c]; omega
  have hk : K+1 ≤ L := by dsimp [K]; omega
  have hh : H ≤ L-1 := by dsimp [H]; omega
  by_cases hn : n+2 ≤ L
  · have hA := longUpper_degree_count K i
    have hB := tail_low L (r+1) n hn
    dsimp [n] at *
    omega
  · by_cases he : n+1 = L ∨ n = L
    · have hA := longUpper_count K i
      have hB := tail_edge L (r+1) n he
      omega
    · by_cases hs : 2*K+1 < i
      · rw [longUpper_support K i hs]
        exact Nat.zero_le _
      · have h0 : L < n := by omega
        have hi : i ≤ c+1 := by dsimp [K] at hs; omega
        have hj : n-L < r+1 := by dsimp [n, c] at *; omega
        have hA := longUpper_count K i
        have hB := tail_high L (r+1) n h0 hj
        have hK : K+1 ≤ r+1 := by dsimp [K, c]; omega
        exact Nat.le_trans hA (Nat.le_trans hK hB)

-- Coefficient of A Q_{L-1}.
def shortBase (L i : Nat) : Nat :=
  (if i < L then 1 else 0) + (if 1 ≤ i ∧ i ≤ L then 1 else 0)

-- For k>=1, the two monomials of x^(2k+1) A, followed by
-- x^(2k+j+2) for 1<=j<=min(c-2k,L-k-1), form this contiguous interval.
def shortTerm (L c k i : Nat) : Nat :=
  if 2*k+1 ≤ i ∧ i ≤ 2*k+2+min (c-2*k) (L-k-1) then 1 else 0

def shortK (L c : Nat) : Nat := min (c/2) (L-1)

def shortUpper (L c i : Nat) : Nat :=
  shortBase L i + sumN (fun k => shortTerm L c (k+1) i) (shortK L c)

theorem shortBase_le (L i : Nat) : shortBase L i ≤ 2 := by
  unfold shortBase
  split <;> split <;> omega

theorem shortBase_support (L i : Nat) (h : L < i) : shortBase L i = 0 := by
  simp [shortBase, show ¬i < L by omega, show ¬i ≤ L by omega]

theorem shortTerm_le (L c k i : Nat) : shortTerm L c k i ≤ 1 := by
  unfold shortTerm
  split <;> omega

theorem shortUpper_count (L c i : Nat) : shortUpper L c i ≤ shortK L c+2 := by
  have hA := shortBase_le L i
  have hB := sum_le_count (fun k => shortTerm L c (k+1) i)
    (fun k => shortTerm_le L c (k+1) i) (shortK L c)
  unfold shortUpper
  omega

theorem shortUpper_degree_count (L c i : Nat) : shortUpper L c i ≤ i+1 := by
  have hA := shortBase_le L i
  have hB := sum_le_cut (fun k => shortTerm L c (k+1) i)
    (fun k => shortTerm_le L c (k+1) i) (i-1)
    (by intro k hk; simp [shortTerm, show ¬2*(k+1)+1 ≤ i by omega]) (shortK L c)
  by_cases h : i = 0
  · subst i
    have hb : shortBase L 0 ≤ 1 := by simp [shortBase]; split <;> omega
    unfold shortUpper
    omega
  · unfold shortUpper
    omega

theorem shortUpper_support_c (L c i : Nat) (hc : L ≤ c) (h : c+2 < i) :
    shortUpper L c i = 0 := by
  unfold shortUpper
  rw [shortBase_support L i (by omega)]
  have hz : sumN (fun k => shortTerm L c (k+1) i) (shortK L c) = 0 := by
    apply sum_zero
    intro k hk
    have hK : shortK L c ≤ c/2 := Nat.min_le_left _ _
    have hmin : min (c-2*(k+1)) (L-(k+1)-1) ≤ c-2*(k+1) := Nat.min_le_left _ _
    have ht : ¬i ≤ 2*(k+1)+2+min (c-2*(k+1)) (L-(k+1)-1) := by omega
    simp [shortTerm, ht]
  rw [hz]

theorem shortUpper_support_L (L c i : Nat) (h : 2*L < i) : shortUpper L c i = 0 := by
  unfold shortUpper
  rw [shortBase_support L i (by omega)]
  have hz : sumN (fun k => shortTerm L c (k+1) i) (shortK L c) = 0 := by
    apply sum_zero
    intro k hk
    have hK : shortK L c ≤ L-1 := Nat.min_le_right _ _
    have hmin : min (c-2*(k+1)) (L-(k+1)-1) ≤ L-(k+1)-1 := Nat.min_le_right _ _
    have ht : ¬i ≤ 2*(k+1)+2+min (c-2*(k+1)) (L-(k+1)-1) := by omega
    simp [shortTerm, ht]
  rw [hz]

-- Short-block case r >= L+2. The all-ones class supplies an extra
-- A^(L-2) x^L A^r lower bound after paying for its final pre-block jump.
-- The non-all-ones class has the exact boundary-only tail polynomial V_L.
theorem short_dom (L r e i : Nat) (hL : 2 ≤ L) (he0 : 1 ≤ e) (he1 : e ≤ 2)
    (hr : L+2 ≤ r) :
    shortUpper L (r-e) i ≤ tailLower L r ((L+e-1)/2+i) := by
  let c := r-e
  let H := (L+e-1)/2
  let n := H+i
  change shortUpper L c i ≤ tailLower L r n
  have hc : L ≤ c := by dsimp [c]; omega
  have hh0 : 1 ≤ H := by dsimp [H]; omega
  have hh1 : H ≤ L-1 := by dsimp [H]; omega
  by_cases hn : n+2 ≤ L
  · have hA := shortUpper_degree_count L c i
    have hB := tail_low L r n hn
    dsimp [n] at *
    omega
  · by_cases he : n+1 = L ∨ n = L
    · have hA := shortUpper_degree_count L c i
      have hB := tail_edge L r n he
      dsimp [n] at *
      omega
    · by_cases hs : c+2 < i
      · rw [shortUpper_support_c L c i hc hs]
        exact Nat.zero_le _
      · by_cases hsL : 2*L < i
        · rw [shortUpper_support_L L c i hsL]
          exact Nat.zero_le _
        · have h0 : L < n := by omega
          have hj : n-L < r := by
            by_cases hsmall : L = 2
            · dsimp [n, H] at *
              omega
            · by_cases he1' : e = 1
              · have hh2 : H ≤ L-2 := by dsimp [H]; omega
                dsimp [n, c] at *
                omega
              · have he2' : e = 2 := by omega
                dsimp [n, c] at *
                omega
          have hA := shortUpper_count L c i
          have hK : shortK L c ≤ L-1 := Nat.min_le_right _ _
          have hB := tail_high L r n h0 hj
          omega

#print axioms choose_interior
#print axioms binomial_reserve
#print axioms long_dom
#print axioms short_dom
end ContiguousBlocks
