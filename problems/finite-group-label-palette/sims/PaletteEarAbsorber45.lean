import Std

namespace PaletteEar45

set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Offset := Fin 4

def bit (x : Bool) : Nat := if x then 1 else 0

def allowed (a b : Offset) (x z : Bool) : Prop :=
  (a.val + bit x) % 4 ≠ (b.val + bit z) % 4

instance (a b : Offset) (x z : Bool) : Decidable (allowed a b x z) :=
  inferInstanceAs (Decidable ((a.val + bit x) % 4 ≠ (b.val + bit z) % 4))

def good (a b : Offset) (x : Bool) : Bool :=
  xor x (decide ((a.val + b.val + 1) % 2 = 1))

-- The shared middle edge cancels exactly, including all wraparound cases.
theorem shared_cancel : ∀ (a b : Offset) (x y z : Bool),
    ((a.val + bit x + bit y) % 4 ≠ (b.val + bit y + bit z) % 4) ↔
    allowed a b x z := by decide

theorem good_allowed : ∀ (a b : Offset) (x : Bool),
    allowed a b x (good a b x) := by decide

theorem good_complement : ∀ (a b : Offset) (x : Bool),
    good a b (!x) = !(good a b x) := by decide

theorem good_involution : ∀ (a b : Offset) (x : Bool),
    good a b (good a b x) = x := by decide

theorem equal_deterministic : ∀ (a : Offset) (x z : Bool),
    allowed a a x z ↔ z = good a a x := by decide

theorem change_alternative : ∀ (a b : Offset), a ≠ b →
    ∃ x : Bool, allowed a b x (!(good a b x)) := by decide

abbrev Step := Offset × Offset

def output : List Step → Bool → Bool
  | [], x => x
  | ab :: xs, x => output xs (good ab.1 ab.2 x)

def reach : List Step → Bool → Bool → Prop
  | [], x, y => y = x
  | ab :: xs, x, y => ∃ z : Bool, allowed ab.1 ab.2 x z ∧ reach xs z y

theorem output_complement (xs : List Step) (x : Bool) :
    output xs (!x) = !(output xs x) := by
  induction xs generalizing x with
  | nil => rfl
  | cons ab xs ih =>
    simp only [output, good_complement, ih]

theorem output_reachable (xs : List Step) (x : Bool) : reach xs x (output xs x) := by
  induction xs generalizing x with
  | nil => rfl
  | cons ab xs ih =>
    exact ⟨good ab.1 ab.2 x, good_allowed _ _ _, ih _⟩

theorem deterministic_chain (xs : List Step) (h : ∀ ab ∈ xs, ab.1 = ab.2)
    (x y : Bool) : reach xs x y ↔ y = output xs x := by
  induction xs generalizing x y with
  | nil => rfl
  | cons ab xs ih =>
    have he : ab.1 = ab.2 := h ab (by simp)
    have ht : ∀ q ∈ xs, q.1 = q.2 := by
      intro q hq
      exact h q (by simp [hq])
    constructor
    · intro hr
      obtain ⟨z, hz, hz'⟩ := hr
      have hz0 : z = good ab.1 ab.2 x := by
        rw [← he] at hz ⊢
        exact (equal_deterministic _ _ _).mp hz
      subst z
      exact (ih ht _ _).mp hz'
    · intro hy
      rw [hy]
      exact output_reachable _ _

theorem alternative_chain (xs : List Step) (h : ∃ ab ∈ xs, ab.1 ≠ ab.2) :
    ∃ x : Bool, reach xs x (!(output xs x)) := by
  induction xs with
  | nil => simp at h
  | cons ab xs ih =>
    by_cases he : ab.1 = ab.2
    · have ht : ∃ q ∈ xs, q.1 ≠ q.2 := by
        obtain ⟨q,hq,hneq⟩ := h
        rcases List.mem_cons.mp hq with hq | hq
        · subst q; contradiction
        · exact ⟨q,hq,hneq⟩
      obtain ⟨z,hz⟩ := ih ht
      let x := good ab.1 ab.2 z
      have hx : good ab.1 ab.2 x = z := good_involution _ _ _
      refine ⟨x, good ab.1 ab.2 x, good_allowed _ _ _, ?_⟩
      simp only [output, hx]
      exact hz
    · obtain ⟨x,hx⟩ := change_alternative _ _ he
      refine ⟨x, !(good ab.1 ab.2 x), hx, ?_⟩
      simp only [output, ← output_complement]
      exact output_reachable _ _

theorem chain_iff (xs : List Step) :
    (∃ x : Bool, reach xs x (!(output xs x))) ↔ (∃ ab ∈ xs, ab.1 ≠ ab.2) := by
  constructor
  · intro h
    classical
    by_cases hn : ∃ ab ∈ xs, ab.1 ≠ ab.2
    · exact hn
    · exfalso
      have he : ∀ ab ∈ xs, ab.1 = ab.2 := by
        intro ab ha
        by_cases heq : ab.1 = ab.2
        · exact heq
        · exact False.elim (hn ⟨ab,ha,heq⟩)
      obtain ⟨x,hx⟩ := h
      have hbad := (deterministic_chain xs he _ _).mp hx
      cases hval : output xs x <;> simp [hval] at hbad
  · exact alternative_chain xs

-- Two parity chains have independent start bits: the left proper middle bit
-- can be chosen to realize either xor relation between them.
theorem choose_two_starts : ∀ (x y : Bool) (a : Offset),
    ∃ c : Bool, y = xor x (xor (!c) (decide (a.val % 2 = 1))) := by decide

-- Boolean 8-state transfer. The state is (incoming edge bit, preceding residue).
abbrev Matrix := Fin 8 → Fin 8 → Bool

def ident : Matrix := fun i j => decide (i = j)

def mul (A B : Matrix) : Matrix := fun i j =>
  decide (∃ k : Fin 8, A i k = true ∧ B k j = true)

theorem mul_assoc (A B C : Matrix) : mul (mul A B) C = mul A (mul B C) := by
  funext i j
  apply Bool.eq_iff_iff.mpr
  simp only [mul, decide_eq_true_eq]
  constructor
  · rintro ⟨k, ⟨l, h1, h2⟩, h3⟩
    exact ⟨l, h1, k, h2, h3⟩
  · rintro ⟨l, h1, k, h2, h3⟩
    exact ⟨k, ⟨l, h1, h2⟩, h3⟩

theorem mul_id (A : Matrix) : mul A ident = A := by
  funext i j
  apply Bool.eq_iff_iff.mpr
  simp [mul, ident]

theorem id_mul (A : Matrix) : mul ident A = A := by
  funext i j
  apply Bool.eq_iff_iff.mpr
  simp [mul, ident]

def trans (a : Offset) (flex : Bool := false) : Matrix := fun i j =>
  let x := i.val / 4
  let r := i.val % 4
  let y := j.val / 4
  let u := j.val % 4
  decide (u ≠ r) &&
    (decide (u = (a.val + x + y) % 4) ||
      (flex && decide (u = (a.val + 2 + x + y) % 4)))

def pow (A : Matrix) : Nat → Matrix
  | 0 => ident
  | n+1 => mul A (pow A n)

theorem pow_add (A : Matrix) (m n : Nat) : pow A (m+n) = mul (pow A m) (pow A n) := by
  induction m with
  | zero => simp [pow, id_mul]
  | succ m ih =>
    rw [show m+1+n=m+n+1 by omega, pow, ih, pow, mul_assoc]

theorem frozen_period_base : ∀ (a : Offset) (i j : Fin 8),
    pow (trans a false) 5 i j = trans a false i j := by decide

theorem frozen_period (a : Offset) (n : Nat) (hn : 1 ≤ n) :
    pow (trans a false) (n+4) = pow (trans a false) n := by
  have h5 : pow (trans a false) 5 = trans a false := by
    funext i j
    exact frozen_period_base a i j
  obtain ⟨m, hm⟩ : ∃ m : Nat, n = m+1 := ⟨n-1, by omega⟩
  rw [hm, show m+1+4=m+5 by omega, pow_add, h5, pow_add]
  simp [pow, mul_id]

-- Endpoint check in the sector opposite the ordinary parity-propagation xor.
-- n is the number of interior vertices, pa their offset sum modulo 2.
def robustCore (W : Matrix) (n pa : Nat) : Bool := decide (
  ∃ (c x : Fin 2),
    let y := (x.val + 1 + n*c.val + (n+1)/2 + pa) % 2
    ∀ (r s : Fin 4),
      r.val % 2 = c.val → s.val % 2 = (c.val+n+1)%2 →
      ∃ (u : Fin 4), u ≠ s ∧
        W ⟨4*x.val+r.val, by omega⟩ ⟨4*y+u.val, by omega⟩ = true)

-- Only the length mod 4 and offset parity enter the xor sector.
def robust (W : Matrix) (n pa : Nat) : Bool :=
  robustCore W (n % 4) (pa % 2)

theorem robust_congr (W V : Matrix) (n m p q : Nat)
    (hW : W = V) (hn : n % 4 = m % 4) (hp : p % 2 = q % 2) :
    robust W n p = robust V m q := by
  subst V
  simp only [robust, hn, hp]

-- Flexible even rows have the same allowed offset set {0,2}.
def E : Matrix := trans 0 true

def O (a : Offset) : Matrix := trans a false

-- Two flexible endpoints, even at distance one.
theorem E_pair : robust (mul E E) 2 0 = true := by decide

theorem E_run_E_finite : ∀ (a : Offset) (k : Fin 4), a.val % 2 = 1 →
    robust (mul E (mul (pow (O a) (k.val+1)) E)) (k.val+3) ((k.val+1)*a.val) = true := by decide

theorem E_run_change_finite : ∀ (a b : Offset) (k : Fin 4),
    a.val % 2 = 1 → b.val % 2 = 1 → a ≠ b →
    robust (mul E (mul (pow (O a) (k.val+1)) (O b)))
      (k.val+3) ((k.val+1)*a.val+b.val) = true := by decide

theorem E_run_rigid_finite : ∀ (a : Offset) (k : Fin 4), a.val % 2 = 1 →
    robust (mul E (pow (O a) (k.val+1))) (k.val+2) ((k.val+1)*a.val) = false := by decide

theorem E_single_rigid : robust E 1 0 = false := by decide

-- An arbitrary positive run reduces to its length representative 1..4.
theorem reduce_run (a : Offset) (k : Nat) (hk : 1 ≤ k) :
    pow (O a) k = pow (O a) ((k-1)%4+1) := by
  induction k using Nat.strongRecOn with
  | ind k ih =>
    by_cases h : k ≤ 4
    · have he : (k-1)%4+1 = k := by omega
      rw [he]
    · have h1 : 1 ≤ k-4 := by omega
      have h2 : k-4 < k := by omega
      calc
        pow (O a) k = pow (O a) (k-4) := by
          have hp := frozen_period a (k-4) h1
          change pow (O a) (k-4+4) = pow (O a) (k-4) at hp
          rwa [show k-4+4=k by omega] at hp
        _ = pow (O a) ((k-4-1)%4+1) := ih (k-4) h2 h1
        _ = pow (O a) ((k-1)%4+1) := by
          congr 1
          omega

theorem E_run_E (a : Offset) (k : Nat) (hk : 1 ≤ k) (ha : a.val % 2 = 1) :
    robust (mul E (mul (pow (O a) k) E)) (k+2) (k*a.val) = true := by
  let j : Fin 4 := ⟨(k-1)%4, by omega⟩
  have he := E_run_E_finite a j ha
  have hw := reduce_run a k hk
  refine (robust_congr _ _ _ _ _ _ ?_ ?_ ?_).trans he
  · rw [hw]
  · dsimp [j]; omega
  · have hm : k%2 = (j.val+1)%2 := by dsimp [j]; omega
    rw [Nat.mul_mod, Nat.mul_mod (j.val+1), hm]

theorem E_run_change (a b : Offset) (k : Nat) (hk : 1 ≤ k)
    (ha : a.val % 2 = 1) (hb : b.val % 2 = 1) (hab : a ≠ b) :
    robust (mul E (mul (pow (O a) k) (O b))) (k+2) (k*a.val+b.val) = true := by
  let j : Fin 4 := ⟨(k-1)%4, by omega⟩
  have he := E_run_change_finite a b j ha hb hab
  have hw := reduce_run a k hk
  refine (robust_congr _ _ _ _ _ _ ?_ ?_ ?_).trans he
  · rw [hw]
  · dsimp [j]; omega
  · have hm : k%2 = (j.val+1)%2 := by dsimp [j]; omega
    rw [Nat.add_mod, Nat.add_mod ((j.val+1)*a.val), Nat.mul_mod, Nat.mul_mod (j.val+1), hm]

theorem E_run_rigid (a : Offset) (k : Nat) (hk : 1 ≤ k) (ha : a.val % 2 = 1) :
    robust (mul E (pow (O a) k)) (k+1) (k*a.val) = false := by
  let j : Fin 4 := ⟨(k-1)%4, by omega⟩
  have he := E_run_rigid_finite a j ha
  have hw := reduce_run a k hk
  refine (robust_congr _ _ _ _ _ _ ?_ ?_ ?_).trans he
  · rw [hw]
  · dsimp [j]; omega
  · have hm : k%2 = (j.val+1)%2 := by dsimp [j]; omega
    rw [Nat.mul_mod, Nat.mul_mod (j.val+1), hm]

#print axioms shared_cancel
#print axioms good_allowed
#print axioms good_complement
#print axioms good_involution
#print axioms equal_deterministic
#print axioms change_alternative
#print axioms chain_iff
#print axioms choose_two_starts
#print axioms mul_assoc
#print axioms pow_add
#print axioms frozen_period
#print axioms E_pair
#print axioms E_run_E_finite
#print axioms E_run_change_finite
#print axioms E_run_rigid_finite
#print axioms E_single_rigid
#print axioms reduce_run
#print axioms E_run_E
#print axioms E_run_change
#print axioms E_run_rigid

end PaletteEar45
