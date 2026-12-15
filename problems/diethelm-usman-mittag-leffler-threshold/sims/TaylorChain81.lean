
import Std
set_option warningAsError true
set_option linter.unusedSectionVars false
open Lean.Grind

namespace TaylorChain81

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

theorem iter_zero (T : EndLin K M) (n : Nat) : iter T n 0 = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iter, ih]; exact T.zero

theorem iter_sub (T : EndLin K M) (n : Nat) (x y : M) :
    iter T n (x-y) = iter T n x - iter T n y := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [iter, ih]; exact T.sub _ _

def comb (v : Nat → M) : Nat → (Nat → K) → M
  | 0, _ => 0
  | n+1, a => a 0 • v 0 + comb (fun j => v (j+1)) n (fun j => a (j+1))

theorem comb_congr (v w : Nat → M) (a b : Nat → K) (n : Nat)
    (hv : ∀ j, j < n → v j = w j) (ha : ∀ j, j < n → a j = b j) :
    comb v n a = comb w n b := by
  induction n generalizing v w a b with
  | zero => rfl
  | succ n ih =>
    rw [comb, comb, hv 0 (by omega), ha 0 (by omega)]
    rw [ih (fun j => v (j+1)) (fun j => w (j+1))
      (fun j => a (j+1)) (fun j => b (j+1))
      (fun j hj => hv (j+1) (by omega)) (fun j hj => ha (j+1) (by omega))]

theorem comb_snoc (v : Nat → M) (a : Nat → K) (n : Nat) :
    comb v (n+1) a = comb v n a + a n • v n := by
  induction n generalizing v a with
  | zero =>
    simp only [comb, AddCommMonoid.add_zero, AddCommMonoid.zero_add]
  | succ n ih =>
    rw [comb, ih (fun j => v (j+1)) (fun j => a (j+1))]
    change a 0 • v 0 + (comb (fun j => v (j+1)) n (fun j => a (j+1)) +
      a (n+1) • v (n+1)) =
      (a 0 • v 0 + comb (fun j => v (j+1)) n (fun j => a (j+1))) + a (n+1) • v (n+1)
    rw [AddCommMonoid.add_assoc]

theorem map_comb (T : EndLin K M) (v : Nat → M) (a : Nat → K) (n : Nat) :
    T (comb v n a) = comb (fun j => T (v j)) n a := by
  induction n generalizing v a with
  | zero => exact T.zero
  | succ n ih =>
    rw [comb, T.add, T.scalar, ih]
    rfl

theorem q_comb_zero (q : FuncLin K M) (v : Nat → M) (a : Nat → K) (n : Nat)
    (hq : ∀ j, j<n → q (v j)=0) : q (comb v n a)=0 := by
  induction n generalizing v a with
  | zero => exact q.zero
  | succ n ih =>
    rw [comb, q.add, q.scalar, hq 0 (by omega), Semiring.mul_zero,
      ih (fun j => v (j+1)) (fun j => a (j+1)) (fun j hj => hq (j+1) (by omega)),
      AddCommMonoid.add_zero]

theorem map_shift (T : EndLin K M) (v : Nat → M) (a : Nat → K) (n : Nat)
    (hstep : ∀ j, j < n → T (v (j+1)) = v j) :
    T (comb (fun j => v (j+1)) n a) = comb v n a := by
  rw [map_comb]
  exact comb_congr _ _ _ _ n hstep (fun _ _ => rfl)

theorem iter_chain_zero (T : EndLin K M) (v : Nat → M)
    (hbase : T (v 0) = 0) (n j : Nat)
    (hj : j < n) (hstep : ∀ k, k+1 < n → T (v (k+1)) = v k) :
    iter T n (v j) = 0 := by
  induction n generalizing j with
  | zero => omega
  | succ n ih =>
    cases j with
    | zero =>
      change T (iter T n (v 0)) = 0
      rw [← iter_apply T n (v 0), hbase, iter_zero]
    | succ j =>
      change T (iter T n (v (j+1))) = 0
      rw [← iter_apply T n (v (j+1)), hstep j (by omega)]
      exact ih j (by omega) (fun k hk => hstep k (by omega))

theorem iter_comb (T : EndLin K M) (v : Nat → M) (a : Nat → K) (n k : Nat) :
    iter T k (comb v n a) = comb (fun j => iter T k (v j)) n a := by
  induction k with
  | zero => rfl
  | succ k ih => rw [iter, ih, map_comb]; rfl

theorem comb_zero_vectors (v : Nat → M) (a : Nat → K) (n : Nat)
    (h : ∀ j, j<n → v j=0) (smul_zero : ∀ a : K, a • (0:M)=0) :
    comb v n a = 0 := by
  induction n generalizing v a with
  | zero => rfl
  | succ n ih =>
    rw [comb, h 0 (by omega), smul_zero, ih (fun j => v (j+1)) (fun j => a (j+1))
      (fun j hj => h (j+1) (by omega)), AddCommMonoid.add_zero]

theorem combo_in_kernel (T : EndLin K M) (v : Nat → M) (a : Nat → K) (n : Nat)
    (hbase : T (v 0) = 0)
    (hstep : ∀ j, j+1 < n → T (v (j+1)) = v j)
    (smul_zero : ∀ a : K, a • (0:M)=0) :
    iter T n (comb v n a) = 0 := by
  rw [iter_comb]
  exact comb_zero_vectors _ a n
    (fun j hj => iter_chain_zero T v hbase n j hj hstep) smul_zero

-- The inductive range proof: a chain and a one-dimensional kernel span
-- each successive kernel, without any characteristic-determinant theorem.
theorem kernel_in_combo (T : EndLin K M) (v : Nat → M) (n : Nat)
    (hker : ∀ x, T x = 0 → ∃ a : K, x = a • v 0)
    (hstep : ∀ j, j+1 < n → T (v (j+1)) = v j)
    (x : M) (hx : iter T n x = 0) :
    ∃ a : Nat → K, x = comb v n a := by
  induction n generalizing x with
  | zero => exact ⟨fun _ => 0, hx⟩
  | succ n ih =>
    have hTx : iter T n (T x) = 0 := by rw [iter_apply]; exact hx
    obtain ⟨b,hb⟩ := ih (fun j hj => hstep j (by omega)) (T x) hTx
    let y := comb (fun j => v (j+1)) n b
    have hy : T y = T x := by
      change T (comb (fun j => v (j+1)) n b) = T x
      rw [map_shift T v b n (fun j hj => hstep j (by omega)), hb]
    have hz : T (x-y) = 0 := by rw [T.sub, hy, AddCommGroup.sub_self]
    obtain ⟨c,hc⟩ := hker (x-y) hz
    let a : Nat → K := fun j => if j=0 then c else b (j-1)
    refine ⟨a, ?_⟩
    have htail : comb (fun j => v (j+1)) n (fun j => a (j+1)) = y := by
      apply comb_congr _ _ _ _ n
      · intro j hj; rfl
      · intro j hj; simp [a]
    rw [comb, show a 0 = c from rfl, htail, ← hc, AddCommGroup.sub_add_cancel]

-- Terminal Taylor coefficient: qT=0, q(u)≠0, d_m≠0.
theorem terminal_nonzero (T : EndLin K M) (q : FuncLin K M) (u z next : M)
    (d : K) (ht : T next = z - d • u)
    (hq : ∀ x, q (T x)=0) (hu : q u ≠ 0) (hd : d ≠ 0) :
    q z ≠ 0 := by
  have he := hq next
  rw [ht, q.sub, q.scalar] at he
  intro hz
  rw [hz] at he
  have hh : d * q u = 0 := by grind
  rcases Field.of_mul_eq_zero hh with h0 | h0
  · exact hd h0
  · exact hu h0

theorem stabilize (T : EndLin K M) (q : FuncLin K M) (v : Nat → M) (m : Nat)
    (hm : 0 < m)
    (hbase : T (v 0) = 0)
    (hker : ∀ x, T x = 0 → ∃ a : K, x = a • v 0)
    (hstep : ∀ j, j+1 < m → T (v (j+1)) = v j)
    (hq : ∀ x, q (T x)=0)
    (hterminal : q (v (m-1)) ≠ 0)
    (smul_zero : ∀ a : K, a • (0:M)=0)
    (zero_smul : ∀ x : M, (0:K) • x=0)
    (x : M) (hx : iter T (m+1) x=0) : iter T m x=0 := by
  obtain ⟨n, hn⟩ : ∃ n, m=n+1 := ⟨m-1, by omega⟩
  subst m
  have hTx : iter T (n+1) (T x)=0 := by rw [iter_apply]; exact hx
  obtain ⟨a,ha⟩ := kernel_in_combo T v (n+1) hker hstep (T x) hTx
  have hqv : ∀ j, j<n → q (v j)=0 := by
    intro j hj
    rw [← hstep j (by omega), hq]
  have hlast : a n * q (v n) = 0 := by
    have he := hq x
    rw [ha, comb_snoc, q.add, q.scalar, q_comb_zero q v a n hqv,
      AddCommMonoid.zero_add] at he
    exact he
  have han : a n=0 := by
    rcases Field.of_mul_eq_zero hlast with h0 | h0
    · exact h0
    · exact False.elim (hterminal (by simpa using h0))
  rw [comb_snoc, han, zero_smul, AddCommMonoid.add_zero] at ha
  have ht : iter T n (T x)=0 := by
    rw [ha]
    exact combo_in_kernel T v a n hbase (fun j hj => hstep j (by omega)) smul_zero
  rw [iter_apply] at ht
  exact ht

theorem all_later_stabilize (T : EndLin K M) (m : Nat)
    (h : ∀ x, iter T (m+1) x=0 → iter T m x=0)
    (k : Nat) (x : M) (hx : iter T (m+k) x=0) : iter T m x=0 := by
  induction k generalizing x with
  | zero => exact hx
  | succ k ih =>
    have ht : iter T (m+k) (T x)=0 := by rw [iter_apply]; exact hx
    have hh := ih (T x) ht
    rw [iter_apply] at hh
    exact h x hh

#print axioms terminal_nonzero
#print axioms kernel_in_combo
#print axioms combo_in_kernel
#print axioms stabilize
#print axioms all_later_stabilize

theorem iter_add_vec (T : EndLin K M) (n : Nat) (x y : M) :
    iter T n (x+y)=iter T n x+iter T n y := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iter, ih, T.add]; rfl

theorem iter_smul (T : EndLin K M) (n : Nat) (a : K) (x : M) :
    iter T n (a • x) = a • iter T n x := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iter, ih, T.scalar]; rfl

theorem iter_top (T : EndLin K M) (v : Nat → M) (n : Nat)
    (hstep : ∀ j, j<n → T (v (j+1))=v j) :
    iter T n (v n)=v 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change T (iter T n (v (n+1))) = v 0
    rw [← iter_apply T n (v (n+1)), hstep n (by omega)]
    exact ih (fun j hj => hstep j (by omega))

theorem comb_injective (T : EndLin K M) (l : FuncLin K M)
    (v : Nat → M) (n : Nat) (a b : Nat → K)
    (hbase : T (v 0)=0) (hl : l (v 0)=1)
    (hstep : ∀ j, j+1<n → T (v (j+1))=v j)
    (smul_zero : ∀ a : K, a • (0:M)=0)
    (he : comb v n a=comb v n b) :
    ∀ j, j<n → a j=b j := by
  induction n with
  | zero => intro j hj; omega
  | succ n ih =>
    have hp := congrArg (fun x => iter T n x) he
    rw [comb_snoc, comb_snoc, iter_add_vec, iter_add_vec,
        combo_in_kernel T v a n hbase (fun j hj => hstep j (by omega)) smul_zero,
        combo_in_kernel T v b n hbase (fun j hj => hstep j (by omega)) smul_zero,
        iter_smul, iter_smul, iter_top T v n (fun j hj => hstep j (by omega)),
        AddCommMonoid.zero_add, AddCommMonoid.zero_add] at hp
    have hc := congrArg l hp
    rw [l.scalar, l.scalar, hl, Semiring.mul_one, Semiring.mul_one] at hc
    intro j hj
    by_cases hjn : j=n
    · subst j; exact hc
    · have hsmall : j<n := by omega
      rw [comb_snoc, comb_snoc, hc] at he
      have hh : comb v n a=comb v n b := by
        have e := congrArg (fun z : M => z - b n • v n) he
        rw [AddCommGroup.add_sub_cancel, AddCommGroup.add_sub_cancel] at e
        exact e
      exact ih (fun j hj => hstep j (by omega)) hh j hsmall

theorem iter_add_nat (T : EndLin K M) (n k : Nat) (x : M) :
    iter T (n+k) x=iter T k (iter T n x) := by
  induction k with
  | zero => rfl
  | succ k ih => change T (iter T (n+k) x) = _; rw [ih]; rfl

theorem generalized_kernel (T : EndLin K M) (m : Nat)
    (h : ∀ x, iter T (m+1) x=0 → iter T m x=0) (x : M) :
    (∃ k : Nat, iter T k x=0) ↔ iter T m x=0 := by
  constructor
  · intro hx
    obtain ⟨k,hk⟩ := hx
    by_cases hle : k≤m
    · have he : m=k+(m-k) := by omega
      rw [he, iter_add_nat, hk, iter_zero]
    · have he : k=m+(k-m) := by omega
      rw [he] at hk
      exact all_later_stabilize T m h (k-m) x hk
  · intro hx; exact ⟨m,hx⟩

def extend (n : Nat) (a : Fin n → K) (j : Nat) : K :=
  if h : j<n then a ⟨j,h⟩ else 0

-- Exact finite-coordinate parameterization of the entire generalized
-- eigenspace from the coefficient equations and last range obstruction.
theorem exact_coordinates (T : EndLin K M) (q l : FuncLin K M)
    (u : M) (v : Nat → M) (m : Nat) (d : K)
    (hm : 0<m) (hbase : T (v 0)=0) (hl : l (v 0)=1)
    (hker : ∀ x, T x=0 → ∃ a : K, x=a • v 0)
    (hstep : ∀ j, j+1<m → T (v (j+1))=v j)
    (ht : T (v m)=v (m-1)-d • u)
    (hq : ∀ x, q (T x)=0) (hu : q u ≠ 0) (hd : d ≠ 0)
    (smul_zero : ∀ a : K, a • (0:M)=0)
    (zero_smul : ∀ x : M, (0:K) • x=0) :
    ∃ f : (Fin m → K) → {x : M // ∃ k : Nat, iter T k x=0},
      Function.Injective f ∧ Function.Surjective f ∧
      ∀ a, (f a).val = comb v m (extend m a) := by
  have hn := terminal_nonzero T q u (v (m-1)) (v m) d ht hq hu hd
  have hs : ∀ x, iter T (m+1) x=0 → iter T m x=0 :=
    stabilize T q v m hm hbase hker hstep hq hn smul_zero zero_smul
  let f : (Fin m → K) → {x : M // ∃ k : Nat, iter T k x=0} :=
    fun a => ⟨comb v m (extend m a), ⟨m, combo_in_kernel T v _ m hbase hstep smul_zero⟩⟩
  refine ⟨f, ?_, ?_, fun _ => rfl⟩
  · intro a b hab
    have he := congrArg Subtype.val hab
    change comb v m (extend m a)=comb v m (extend m b) at he
    funext j
    have hj := comb_injective T l v m (extend m a) (extend m b) hbase hl hstep smul_zero he j.val j.isLt
    simpa [extend, j.isLt] using hj
  · intro x
    have hx := (generalized_kernel T m hs x.val).mp x.property
    obtain ⟨a,ha⟩ := kernel_in_combo T v m hker hstep x.val hx
    refine ⟨fun j => a j.val, Subtype.ext ?_⟩
    change comb v m (extend m (fun j => a j.val)) = x.val
    rw [ha]
    apply comb_congr _ _ _ _ m (fun _ _ => rfl)
    intro j hj
    simp [extend, hj]

#print axioms comb_injective
#print axioms generalized_kernel
#print axioms exact_coordinates

end TaylorChain81
