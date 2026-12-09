import Std
namespace HenonBitmap57

abbrev Point := Nat × Nat

def step (x : Point) : Point :=
  (x.2, (x.2*x.2+1+65537-x.1)%65537)

def inverse (x : Point) : Point :=
  ((x.1*x.1+1+65537-x.2)%65537, x.1)

def safeWalk (seed : Point) : Nat → Point → Option Point
  | 0, x => some x
  | n+1, x =>
    let y := step x
    if y == seed then none else safeWalk seed n y

theorem walk_join (seed x : Point) (n m : Nat) :
    safeWalk seed (n+m) x = (safeWalk seed n x).bind (safeWalk seed m) := by
  induction n generalizing x with
  | zero => simp [safeWalk]
  | succ n ih =>
    rw [Nat.succ_add]
    simp only [safeWalk]
    split <;> simp [ih]

theorem merge_walk (seed x y z : Point) (n m : Nat)
    (h : safeWalk seed n x = some y)
    (h' : safeWalk seed m y = some z) :
    safeWalk seed (n+m) x = some z := by
  rw [walk_join, h]
  exact h'

def iter : Nat → Point → Point
  | 0, x => x
  | n+1, x => iter n (step x)

theorem walk_state (seed x z : Point) (n : Nat)
    (h : safeWalk seed n x = some z) : iter n x = z := by
  induction n generalizing x with
  | zero => simpa [safeWalk, iter] using h
  | succ n ih =>
    simp only [safeWalk] at h
    split at h
    · contradiction
    · exact ih (step x) h

theorem walk_avoids (seed x z : Point) (n : Nat)
    (h : safeWalk seed n x = some z) :
    ∀ k, 0 < k → k ≤ n → iter k x ≠ seed := by
  induction n generalizing x with
  | zero => intro k hk hkn; omega
  | succ n ih =>
    simp only [safeWalk] at h
    split at h
    · contradiction
    · rename_i hne
      intro k hk hkn
      cases k with
      | zero => omega
      | succ k =>
        cases k with
        | zero =>
          simp [iter]
          exact fun hEq => hne (by simp [hEq])
        | succ k =>
          exact ih (step x) h (k+1) (by omega) (by omega)

theorem iter_succ_right (n : Nat) (x : Point) :
    iter (n+1) x = step (iter n x) := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => exact ih (step x)

theorem period_from_walk (seed z : Point) (n : Nat)
    (h : safeWalk seed n seed = some z) (hclose : step z = seed) :
    iter (n+1) seed = seed ∧ ∀ k, 0 < k → k < n+1 → iter k seed ≠ seed := by
  constructor
  · rw [iter_succ_right, walk_state seed seed z n h, hclose]
  · intro k hk hkn
    exact walk_avoids seed seed z n h k hk (by omega)

def Valid (x : Point) : Prop := x.1 < 65537 ∧ x.2 < 65537

theorem step_valid (x : Point) (h : Valid x) : Valid (step x) := by
  exact ⟨h.2, Nat.mod_lt _ (by decide)⟩

theorem inverse_valid (x : Point) (h : Valid x) : Valid (inverse x) := by
  exact ⟨Nat.mod_lt _ (by decide), h.1⟩

theorem mod_sub_table (a b : Nat) (hb : b < 65537) :
    (a+65537-b)%65537 = (a%65537+65537-b)%65537 := by omega

theorem inverse_mod_sub (a b : Nat) (hb : b < 65537) :
    (a+65537-(a+65537-b)%65537)%65537 = b := by omega

theorem inv_step (x : Point) (h : Valid x) : inverse (step x) = x := by
  rcases x with ⟨a,b⟩
  simp only [Valid] at h
  simp only [step, inverse, Prod.mk.injEq, and_true]
  exact inverse_mod_sub (b*b+1) a h.1

theorem step_inv (x : Point) (h : Valid x) : step (inverse x) = x := by
  rcases x with ⟨a,b⟩
  simp only [Valid] at h
  simp only [step, inverse, Prod.mk.injEq, true_and]
  exact inverse_mod_sub (a*a+1) b h.2

def iterInv : Nat → Point → Point
  | 0, x => x
  | n+1, x => iterInv n (inverse x)

theorem iterInv_succ_right (n : Nat) (x : Point) :
    iterInv (n+1) x = inverse (iterInv n x) := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => exact ih (inverse x)

theorem iter_valid (n : Nat) (x : Point) (h : Valid x) :
    Valid (iter n x) := by
  induction n generalizing x with
  | zero => exact h
  | succ n ih => exact ih (step x) (step_valid x h)

theorem iterInv_valid (n : Nat) (x : Point) (h : Valid x) :
    Valid (iterInv n x) := by
  induction n generalizing x with
  | zero => exact h
  | succ n ih => exact ih (inverse x) (inverse_valid x h)

theorem cancel_inv (n : Nat) (x : Point) (h : Valid x) :
    iter n (iterInv n x) = x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    rw [iter_succ_right]
    change step (iter n (iterInv n (inverse x))) = x
    rw [ih (inverse x) (inverse_valid x h), step_inv x h]

theorem cancel_forward (n : Nat) (x : Point) (h : Valid x) :
    iterInv n (iter n x) = x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih =>
    rw [iterInv_succ_right]
    change inverse (iterInv n (iter n (step x))) = x
    rw [ih (step x) (step_valid x h), inv_step x h]

theorem period_iff_inverse (n : Nat) (x : Point) (h : Valid x) :
    iter n x = x ↔ iterInv n x = x := by
  constructor
  · intro hn
    have hc := cancel_forward n x h
    rw [hn] at hc
    exact hc
  · intro hn
    have hc := cancel_inv n x h
    rw [hn] at hc
    exact hc

theorem invIter_add (n m : Nat) (x : Point) :
    iterInv (n+m) x = iterInv m (iterInv n x) := by
  induction n generalizing x with
  | zero => simp [iterInv]
  | succ n ih => rw [Nat.succ_add]; exact ih (inverse x)

theorem iterInv_inj (n : Nat) (x y : Point)
    (hx : Valid x) (hy : Valid y)
    (heq : iterInv n x = iterInv n y) : x = y := by
  have hc := congrArg (iter n) heq
  simpa only [cancel_inv n x hx, cancel_inv n y hy] using hc

/-- A first repeated inverse-orbit state cannot be a noninitial state:
    cancellation of i earlier steps produces an earlier seed return. -/
theorem inverse_repeat (i j : Nat) (x : Point) (hx : Valid x)
    (hij : i ≤ j) (heq : iterInv i x = iterInv j x) :
    iterInv (j-i) x = x := by
  have hj : j = (j-i)+i := by omega
  have heq' : iterInv i x = iterInv i (iterInv (j-i) x) := by
    calc
      iterInv i x = iterInv j x := heq
      _ = iterInv ((j-i)+i) x := by rw [← hj]
      _ = iterInv i (iterInv (j-i) x) := invIter_add _ _ _
  exact (iterInv_inj i x (iterInv (j-i) x) hx
    (iterInv_valid _ _ hx) heq').symm

/-- Earlier complete cycles are closed under the forward map.
    Thus inverse traversal from an unmarked seed cannot enter them. -/
theorem inverse_avoids_old (old : Point → Prop)
    (closed : ∀ x, Valid x → old x → old (step x))
    (x : Point) (hx : Valid x) (hnew : ¬ old x) (n : Nat) :
    ¬ old (iterInv n x) := by
  intro hn
  have propagate : ∀ (m : Nat) (y : Point), Valid y → old y → old (iter m y) := by
    intro m
    induction m with
    | zero => intro y hy ho; exact ho
    | succ m ih =>
      intro y hy ho
      exact ih (step y) (step_valid y hy) (closed y hy ho)
  have hc := propagate n (iterInv n x) (iterInv_valid n x hx) hn
  rw [cancel_inv n x hx] at hc
  exact hnew hc

def encode (x : Point) : Nat := x.1*65537+x.2

theorem encode_bound (x : Point) (h : Valid x) :
    encode x < 4295098369 := by
  rcases x with ⟨a,b⟩
  simp only [Valid,encode] at *
  omega

theorem encode_injective (x y : Point) (hx : Valid x) (hy : Valid y)
    (h : encode x = encode y) : x=y := by
  rcases x with ⟨a,b⟩
  rcases y with ⟨c,d⟩
  simp only [Valid,encode,Prod.mk.injEq] at *
  omega

theorem decode_encode (x : Point) (h : Valid x) :
    (encode x / 65537, encode x % 65537) = x := by
  rcases x with ⟨a,b⟩
  simp only [Valid,encode,Prod.mk.injEq] at *
  omega

theorem word_bit_bound (x : Point) (h : Valid x) :
    encode x / 64 < 67110913 ∧ encode x % 64 < 64 := by
  have hc := encode_bound x h
  omega

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem prime_trial : ∀ d : Fin 257, 2 ≤ d.val → 65537 % d.val ≠ 0 := by decide

theorem prime_factorization (a b : Nat) (h : a*b = 65537) : a=1 ∨ b=1 := by
  by_cases ha1 : a=1
  · exact Or.inl ha1
  by_cases hb1 : b=1
  · exact Or.inr hb1
  exfalso
  have ha : 2 ≤ a := by
    by_cases h0 : a=0
    · simp [h0] at h
    · omega
  have hb : 2 ≤ b := by
    by_cases h0 : b=0
    · simp [h0] at h
    · omega
  by_cases hasmall : a < 257
  · have hnot := prime_trial ⟨a,hasmall⟩ ha
    change 65537 % a ≠ 0 at hnot
    rw [← h, Nat.mul_mod_right] at hnot
    exact hnot rfl
  · have hbsmall : b < 257 := by
      by_cases hbs : b < 257
      · exact hbs
      · have ha' : 257 ≤ a := by omega
        have hb' : 257 ≤ b := by omega
        have hmul := Nat.mul_le_mul ha' hb'
        omega
    have hnot := prime_trial ⟨b,hbsmall⟩ hb
    change 65537 % b ≠ 0 at hnot
    rw [← h, Nat.mul_mod_left] at hnot
    exact hnot rfl

#print axioms mod_sub_table
#print axioms inv_step
#print axioms step_inv
#print axioms period_iff_inverse
#print axioms inverse_repeat
#print axioms inverse_avoids_old
#print axioms encode_bound
#print axioms encode_injective
#print axioms decode_encode
#print axioms word_bit_bound
#print axioms prime_factorization
#print axioms period_from_walk

end HenonBitmap57
