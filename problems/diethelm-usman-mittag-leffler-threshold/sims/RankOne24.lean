import Std

set_option warningAsError true
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
open Lean.Grind

namespace RankOne24

variable {K M : Type} [Field K] [AddCommGroup M] [SMul K M]

structure EndLin (K M : Type) [Field K] [AddCommGroup M] [SMul K M] where
  app : M → M
  zero : app 0 = 0
  add (x y : M) : app (x+y) = app x + app y
  sub (x y : M) : app (x-y) = app x - app y
  scalar (a : K) (x : M) : app (a • x) = a • app x

structure FuncLin (K M : Type) [Field K] [AddCommGroup M] [SMul K M] where
  app : M → K
  zero : app 0 = 0
  add (x y : M) : app (x+y) = app x + app y
  sub (x y : M) : app (x-y) = app x - app y
  scalar (a : K) (x : M) : app (a • x) = a * app x

instance : CoeFun (EndLin K M) (fun _ => M → M) := ⟨EndLin.app⟩
instance : CoeFun (FuncLin K M) (fun _ => M → K) := ⟨FuncLin.app⟩

def iter (f : M → M) : Nat → M → M
  | 0, x => x
  | n+1, x => f (iter f n x)

theorem iter_apply (f : M → M) (n : Nat) (x : M) :
    iter f n (f x) = f (iter f n x) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [iter, ih]

theorem iter_zero (N : EndLin K M) (n : Nat) : iter N n 0 = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iter, ih]; exact N.zero

theorem iter_sub (N : EndLin K M) (n : Nat) (x y : M) :
    iter N n (x-y) = iter N n x - iter N n y := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [iter, ih]; exact N.sub _ _

theorem iter_scalar (N : EndLin K M) (n : Nat) (a : K) (x : M) :
    iter N n (a • x) = a • iter N n x := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [iter, ih]; exact N.scalar _ _

variable (T N : EndLin K M) (l : FuncLin K M) (v : M)
variable (h : ∀ x : M, N (T x) = x - l x • v)
include h

def moment (j : Nat) : K := l (iter N j v)

theorem moment_recurrence (j : Nat) (x : M) :
    l (iter N (j+1) (T x)) = l (iter N j x) - l x * moment N l v j := by
  change l (N (iter N j (T x))) = _
  rw [← iter_apply N j (T x), h x, iter_sub, iter_scalar, l.sub, l.scalar]
  rfl

theorem image_moment_zero (hv : l v = 1) (x : M) : l (N (T x)) = 0 := by
  rw [h x, l.sub, l.scalar, hv, Semiring.mul_one, AddCommGroup.sub_self]

theorem kernel_line (x : M) (hx : T x = 0) : x = l x • v := by
  have hz : x - l x • v = 0 := by rw [← h x, hx]; exact N.zero
  exact AddCommGroup.sub_eq_zero_iff.mp hz

theorem v_nonzero (hv : l v = 1) : v ≠ 0 := by
  intro z
  rw [z, l.zero] at hv
  exact Field.zero_ne_one hv

theorem v_kernel (hinj : Function.Injective N) (one_smul : ∀ x : M, (1 : K) • x = x)
    (hv : l v = 1) : T v = 0 := by
  apply hinj
  rw [h v, hv, one_smul, AddCommGroup.sub_self]
  exact N.zero.symm

theorem chain_step (hinj : Function.Injective N) (zero_smul : ∀ x : M, (0 : K) • x = 0)
    (j : Nat) (hj : moment N l v (j+1) = 0) :
    T (iter N (j+1) v) = iter N j v := by
  apply hinj
  rw [h, show l (iter N (j+1) v) = 0 from hj, zero_smul]
  have hs : ∀ x : M, x - 0 = x := by intro x; rw [AddCommGroup.sub_eq_add_neg, AddCommGroup.neg_zero, AddCommMonoid.add_zero]
  rw [hs]
  rfl

-- If the first m-1 positive moments vanish, L_m annihilates the image of T^m.
theorem higher_image_moment_zero (hv : l v = 1) (m : Nat) (hm : 0 < m)
    (hvan : ∀ j, 0 < j → j < m → moment N l v j = 0) (x : M) :
    l (iter N m (iter T m x)) = 0 := by
  induction m with
  | zero => omega
  | succ n ih =>
    by_cases hn : n = 0
    · subst n
      exact image_moment_zero T N l v h hv x
    · have hpos : 0 < n := by omega
      have hmom : moment N l v n = 0 := hvan n hpos (by omega)
      change l (iter N (n+1) (T (iter T n x))) = 0
      rw [moment_recurrence T N l v h, hmom, Semiring.mul_zero]
      have hz := ih hpos (fun j hj hlt => hvan j hj (by omega))
      have hs : ∀ a : K, a - 0 = a := by intro a; grind
      rw [hs, hz]

-- Exact obstruction: no longer chain can arise at a zero of exact order m.
theorem exact_stabilization (hv : l v = 1) (m : Nat) (hm : 0 < m)
    (hvan : ∀ j, 0 < j → j < m → moment N l v j = 0)
    (hnon : moment N l v m ≠ 0) (zero_smul : ∀ x : M, (0 : K) • x = 0)
    (x : M) (hx : iter T (m+1) x = 0) : iter T m x = 0 := by
  let y := iter T m x
  have hy : T y = 0 := hx
  have he : y = l y • v := kernel_line T N l v h y hy
  have hz : l (iter N m y) = 0 := higher_image_moment_zero T N l v h hv m hm hvan x
  have heq : l (iter N m y) = l y * moment N l v m := by
    calc
      l (iter N m y) = l (iter N m (l y • v)) := congrArg (fun z => l (iter N m z)) he
      _ = _ := by rw [iter_scalar, l.scalar]; rfl
  have hp : l y * moment N l v m = 0 := heq.symm.trans hz
  have hl : l y = 0 := by
    rcases Field.of_mul_eq_zero hp with h0 | h0
    · exact h0
    · exact False.elim (hnon h0)
  exact he.trans (by rw [hl, zero_smul])

-- Canonical chain has length exactly m: the (m-1)-th chain vector survives m-1 iterates.
theorem chain_iter (hinj : Function.Injective N) (zero_smul : ∀ x : M, (0 : K) • x = 0)
    (n : Nat) (hvan : ∀ j, 0 < j → j ≤ n → moment N l v j = 0) :
    iter T n (iter N n v) = v := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change T (iter T n (iter N (n+1) v)) = v
    rw [← iter_apply T n (iter N (n+1) v)]
    rw [chain_step T N l v h hinj zero_smul n (hvan (n+1) (by omega) (by omega))]
    exact ih (fun j hj hle => hvan j hj (by omega))

-- Canonical generalized-eigenvector expansion, written in Horner form.
def expand (n : Nat) (a : Nat → K) : M :=
  match n with
  | 0 => 0
  | j+1 => a 0 • v + N (expand j (fun i => a (i+1)))

-- All kernels have this expansion, independently of the moment assumptions.
theorem kernel_expansion (n : Nat) (x : M) (hx : iter T n x = 0) :
    x = expand N v n (fun i => l (iter T i x)) := by
  induction n generalizing x with
  | zero => exact hx
  | succ n ih =>
    have ht : iter T n (T x) = 0 := by
      rw [iter_apply]; exact hx
    have he := ih (T x) ht
    have hs : (fun i => l (iter T (i+1) x)) = (fun i => l (iter T i (T x))) := by
      funext i; rw [iter_apply]; rfl
    change x = l x • v + N (expand N v n (fun i => l (iter T (i+1) x)))
    rw [hs, ← he, h x]
    rw [AddCommMonoid.add_comm, AddCommGroup.sub_add_cancel]

omit h

-- Linear-functional coordinates of a Horner expansion.
theorem expansion_moment (n j : Nat) (a : Nat → K) :
    l (iter N j (expand N v n a)) =
      if n = 0 then 0 else a 0 * moment N l v j +
        l (iter N (j+1) (expand N v (n-1) (fun i => a (i+1)))) := by
  cases n with
  | zero => simp [expand, iter_zero, l.zero]
  | succ n =>
    have ia : ∀ (x y : M), iter N j (x+y) = iter N j x + iter N j y := by
      induction j with
      | zero => intros; rfl
      | succ j ih => intros; simp only [iter, ih]; exact N.add _ _
    simp only [expand, Nat.succ_ne_zero, ite_false, Nat.add_one_sub_one]
    rw [ia, iter_scalar, l.add, l.scalar, iter_apply]
    rfl

-- All moments of the expansion vanish when the relevant window of chain
-- moments vanishes; otherwise its zeroth moment extracts coefficient zero.
theorem expansion_window_zero (n j : Nat) (a : Nat → K)
    (hz : ∀ k, j ≤ k → k < j+n → moment N l v k = 0) :
    l (iter N j (expand N v n a)) = 0 := by
  induction n generalizing j a with
  | zero => simp [expand, iter_zero, l.zero]
  | succ n ih =>
    rw [expansion_moment, ite_eq_right (by omega : n+1 ≠ 0)]
    have hj : moment N l v j = 0 := hz j (by omega) (by omega)
    rw [hj, Semiring.mul_zero]
    have ht := ih (j+1) (fun i => a (i+1)) (fun k h1 h2 => hz k (by omega) (by omega))
    rw [Nat.add_one_sub_one, ht, AddCommMonoid.add_zero]

theorem expansion_first (n : Nat) (a : Nat → K) (hv : l v = 1)
    (hz : ∀ j, 0 < j → j ≤ n → moment N l v j = 0) :
    l (expand N v (n+1) a) = a 0 := by
  have he := expansion_moment N l v (n+1) 0 a
  simp only [iter, Nat.succ_ne_zero, ite_false, Nat.zero_add, Nat.add_one_sub_one] at he
  have ht := expansion_window_zero N l v n 1 (fun i => a (i+1))
    (fun k h1 h2 => hz k (by omega) (by omega))
  change l (N (expand N v n (fun i => a (i+1)))) = 0 at ht
  rw [he, ht, AddCommMonoid.add_zero]
  change a 0 * l v = a 0
  rw [hv, Semiring.mul_one]

include h

-- The action of T shifts coefficients. This gives exactly the nilpotent
-- Jordan block, not just a lower bound on the chain length.
theorem expansion_shift (hinj : Function.Injective N) (n : Nat) (a : Nat → K)
    (hv : l v = 1) (hz : ∀ j, 0 < j → j ≤ n → moment N l v j = 0) :
    T (expand N v (n+1) a) = expand N v n (fun i => a (i+1)) := by
  apply hinj
  rw [h, expansion_first N l v n a hv hz]
  rw [expand, AddCommMonoid.add_comm, AddCommGroup.add_sub_cancel]

-- Each coordinate is recovered uniquely by the functional after T-iteration.
theorem expansion_coordinate (hinj : Function.Injective N) (n j : Nat) (a : Nat → K)
    (hv : l v = 1) (hz : ∀ k, 0 < k → k < n → moment N l v k = 0)
    (hj : j < n) : l (iter T j (expand N v n a)) = a j := by
  induction j generalizing n a with
  | zero =>
    cases n with
    | zero => omega
    | succ n => exact expansion_first N l v n a hv (fun k h1 h2 => hz k h1 (by omega))
  | succ j ih =>
    cases n with
    | zero => omega
    | succ n =>
      change l (T (iter T j (expand N v (n+1) a))) = a (j+1)
      rw [← iter_apply T _ _, expansion_shift T N l v h hinj n a hv (fun k h1 h2 => hz k h1 (by omega))]
      exact ih n (fun i => a (i+1)) (fun k h1 h2 => hz k h1 (by omega)) (by omega)

theorem expansion_nilpotent (hinj : Function.Injective N) (n : Nat) (a : Nat → K)
    (hv : l v = 1) (hz : ∀ k, 0 < k → k < n → moment N l v k = 0) :
    iter T n (expand N v n a) = 0 := by
  induction n generalizing a with
  | zero => rfl
  | succ n ih =>
    change T (iter T n (expand N v (n+1) a)) = 0
    rw [← iter_apply T _ _, expansion_shift T N l v h hinj n a hv (fun k h1 h2 => hz k h1 (by omega))]
    exact ih (fun i => a (i+1)) (fun k h1 h2 => hz k h1 (by omega))

-- The generalized eigenspace is the kernel at the exact stabilization index.
theorem all_higher_stabilize (hv : l v = 1) (m : Nat) (hm : 0 < m)
    (hvan : ∀ j, 0 < j → j < m → moment N l v j = 0)
    (hnon : moment N l v m ≠ 0) (zero_smul : ∀ x : M, (0 : K) • x = 0)
    (n : Nat) (x : M) (hx : iter T (m+n) x = 0) : iter T m x = 0 := by
  induction n generalizing x with
  | zero => exact hx
  | succ n ih =>
    have hs : iter T (m+n) (T x) = 0 := by rw [iter_apply]; exact hx
    have ht := ih (T x) hs
    rw [iter_apply] at ht
    exact exact_stabilization T N l v h hv m hm hvan hnon zero_smul x ht

-- Existence and uniqueness of all m scalar coordinates: a finite function
-- space over K is isomorphic (as a set, and by linearity as a vector space)
-- to the generalized eigenspace. Explicit coefficient retrieval is formalized.
theorem expansion_injective (hinj : Function.Injective N) (n : Nat) (a b : Nat → K)
    (hv : l v = 1) (hz : ∀ k, 0 < k → k < n → moment N l v k = 0)
    (he : expand N v n a = expand N v n b) : ∀ j, j < n → a j = b j := by
  intro j hj
  have ha := expansion_coordinate T N l v h hinj n j a hv hz hj
  have hb := expansion_coordinate T N l v h hinj n j b hv hz hj
  rw [he, hb] at ha
  exact ha.symm

omit h

theorem iter_add (f : M → M) (n k : Nat) (x : M) :
    iter f (n+k) x = iter f k (iter f n x) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    change f (iter f (n+k) x) = f (iter f k (iter f n x))
    rw [ih]

-- Only the first n coordinates enter an n-term Horner expansion.
theorem expand_congr (n : Nat) (a b : Nat → K)
    (he : ∀ j, j < n → a j = b j) : expand N v n a = expand N v n b := by
  induction n generalizing a b with
  | zero => rfl
  | succ n ih =>
    rw [expand, expand, he 0 (by omega)]
    rw [ih (fun i => a (i+1)) (fun i => b (i+1)) (fun j hj => he (j+1) (by omega))]

def extend (n : Nat) (a : Fin n → K) (j : Nat) : K :=
  if h : j < n then a ⟨j,h⟩ else 0

include h

theorem generalized_kernel (hv : l v = 1) (m : Nat) (hm : 0 < m)
    (hvan : ∀ j, 0 < j → j < m → moment N l v j = 0)
    (hnon : moment N l v m ≠ 0) (zero_smul : ∀ x : M, (0 : K) • x = 0)
    (x : M) : (∃ n : Nat, iter T n x = 0) ↔ iter T m x = 0 := by
  constructor
  · intro hx
    obtain ⟨n, hn⟩ := hx
    by_cases hle : n ≤ m
    · have hnm : m = n + (m-n) := by omega
      rw [hnm, iter_add, hn, iter_zero]
    · have hnm : n = m + (n-m) := by omega
      rw [hnm] at hn
      exact all_higher_stabilize T N l v h hv m hm hvan hnon zero_smul (n-m) x hn
  · intro hx; exact ⟨m,hx⟩

-- Exact finite-coordinate parameterization, including surjectivity and
-- injectivity; no appeal to a dimension-count theorem is required.
theorem finite_coordinates (hinj : Function.Injective N) (m : Nat)
    (hv : l v = 1) (hz : ∀ k, 0 < k → k < m → moment N l v k = 0) :
    ∃ f : (Fin m → K) → {x : M // iter T m x = 0},
      Function.Injective f ∧ Function.Surjective f ∧
      ∀ a j, l (iter T j.val (f a).val) = a j := by
  let f : (Fin m → K) → {x : M // iter T m x = 0} :=
    fun a => ⟨expand N v m (extend m a), expansion_nilpotent T N l v h hinj m _ hv hz⟩
  have hc : ∀ (a : Fin m → K) (j : Fin m), l (iter T j.val (f a).val) = a j := by
    intro a j
    change l (iter T j.val (expand N v m (extend m a))) = a j
    rw [expansion_coordinate T N l v h hinj m j.val _ hv hz j.isLt]
    simp [extend, j.isLt]
  refine ⟨f, ?_, ?_, hc⟩
  · intro a b hab
    funext j
    rw [← hc a j, ← hc b j, hab]
  · intro x
    let a : Fin m → K := fun j => l (iter T j.val x.val)
    refine ⟨a, Subtype.ext ?_⟩
    change expand N v m (extend m a) = x.val
    calc
      _ = expand N v m (fun i => l (iter T i x.val)) := by
        apply expand_congr
        intro j hj
        simp [extend, hj, a]
      _ = x.val := (kernel_expansion T N l v h m x.val x.property).symm

#print axioms generalized_kernel
#print axioms finite_coordinates
#print axioms exact_stabilization
#print axioms chain_iter
#print axioms kernel_line
#print axioms kernel_expansion
#print axioms expansion_coordinate
#print axioms expansion_nilpotent
#print axioms all_higher_stabilize
#print axioms expansion_injective

end RankOne24
