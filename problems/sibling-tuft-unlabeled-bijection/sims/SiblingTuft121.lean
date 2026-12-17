import Std

/-! Finite signed cancellation and finite subtraction, without Mathlib.
    These are the abstract path obligations of the sibling--tuft bijection.
    A complete list may contain repeats; no graph enumeration is used by the
    path itself. The list supplies a termination bound only. -/
namespace SiblingTuft121

variable {A : Type}

def it (f : A → A) : Nat → A → A
  | 0, x => x
  | n+1, x => f (it f n x)

@[simp] theorem it_zero (f : A → A) (x : A) : it f 0 x = x := rfl
@[simp] theorem it_succ (f : A → A) (n : Nat) (x : A) :
    it f (n+1) x = f (it f n x) := rfl

theorem it_add (f : A → A) (a b : Nat) (x : A) :
    it f (a+b) x = it f b (it f a x) := by
  induction b with
  | zero => rfl
  | succ b ih => simp only [Nat.add_succ, it_succ, ih]

theorem it_inj (f : A → A) (hf : Function.Injective f) (n : Nat) :
    Function.Injective (it f n) := by
  induction n with
  | zero => exact fun _ _ h => h
  | succ n ih => exact fun _ _ h => ih (hf h)

theorem finite_repeat (enum : List A) (complete : ∀ x : A, x ∈ enum)
    (seq : Nat → A) : ∃ i j : Nat, i < j ∧ j ≤ enum.length ∧ seq i = seq j := by
  classical
  apply Classical.byContradiction
  intro h
  let l := (List.range (enum.length+1)).map seq
  have hn : l.Nodup := by
    rw [List.nodup_iff_pairwise_ne, List.pairwise_iff_getElem]
    intro i j hi hj hij heq
    have hl : l.length = enum.length+1 := by simp [l]
    have he : seq i = seq j := by simpa [l] using heq
    exact h ⟨i,j,hij,by omega,he⟩
  have hs : l ⊆ enum := fun _ _ => complete _
  have hb := hn.length_le_of_subset hs
  simp [l] at hb
  omega

theorem finite_return (enum : List A) (complete : ∀ x : A, x ∈ enum)
    (f : A → A) (hf : Function.Injective f) (x : A) :
    ∃ k : Nat, 0 < k ∧ k ≤ enum.length ∧ it f k x = x := by
  obtain ⟨i,j,hij,hjb,h⟩ := finite_repeat enum complete (fun n => it f n x)
  have hji : j = (j-i)+i := by omega
  refine ⟨j-i,by omega,by omega,?_⟩
  have h' : it f i x = it f i (it f (j-i) x) := by
    calc
      it f i x = it f j x := h
      _ = it f ((j-i)+i) x := congrArg (fun n => it f n x) hji
      _ = _ := it_add f (j-i) i x
  exact ((it_inj f hf i) h').symm

theorem it_inverse (f g : A → A) (hg : Function.LeftInverse g f)
    (x : A) (n i : Nat) (hi : i ≤ n) : it g i (it f n x) = it f (n-i) x := by
  induction i with
  | zero => simp
  | succ i ih =>
    have hle : i ≤ n := by omega
    have hsub : n-i = (n-(i+1))+1 := by omega
    rw [it_succ, ih hle, hsub, it_succ, hg]

theorem first_true (P : Nat → Prop) (n : Nat) (hn : P n) :
    ∃ k : Nat, k ≤ n ∧ P k ∧ ∀ i, i < k → ¬P i := by
  classical
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : ∃ i, i < n ∧ P i
    · obtain ⟨i,hi,hpi⟩ := h
      obtain ⟨k,hki,hpk,hmin⟩ := ih i hi hpi
      exact ⟨k,by omega,hpk,hmin⟩
    · exact ⟨n,by omega,hn,fun i hi hpi => h ⟨i,hi,hpi⟩⟩

-- A permutation cannot remain forever in a region when the predecessor
-- of the starting point lies outside that region.
theorem finite_exit (enum : List A) (complete : ∀ x : A, x ∈ enum)
    (f g : A → A) (hg : Function.LeftInverse g f)
    (P : A → Prop) (x : A) (outside : ¬P (g x)) :
    ∃ k : Nat, k < enum.length ∧ ¬P (it f k x) := by
  have hf : Function.Injective f := fun _ _ h => by simpa [hg _] using congrArg g h
  obtain ⟨n,hn,hbound,hreturn⟩ := finite_return enum complete f hf x
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hn)
  have hp : it f k x = g x := by
    have h := congrArg g hreturn
    change g (f (it f k x)) = g x at h
    rw [hg] at h
    exact h
  exact ⟨k,by omega, hp ▸ outside⟩

-- Finite two-involution model.
structure Cancellation (A : Type) where
  J : A → A
  K : A → A
  positive : A → Bool
  Jinv : ∀ x, J (J x) = x
  Kinv : ∀ x, K (K x) = x
  Jfixed : ∀ x, J x = x → positive x = true
  Kfixed : ∀ x, K x = x → positive x = true
  Jflip : ∀ x, J x ≠ x → positive (J x) = !positive x
  Kflip : ∀ x, K x ≠ x → positive (K x) = !positive x

namespace Cancellation
variable (C : Cancellation A)

def f (x : A) : A := C.J (C.K x)
def g (x : A) : A := C.K (C.J x)

theorem gf : Function.LeftInverse C.g C.f := by
  intro x
  simp [f,g,C.Jinv,C.Kinv]

theorem fg : Function.LeftInverse C.f C.g := by
  intro x
  simp [f,g,C.Jinv,C.Kinv]

def swapped : Cancellation A where
  J := C.K
  K := C.J
  positive := C.positive
  Jinv := C.Kinv
  Kinv := C.Jinv
  Jfixed := C.Kfixed
  Kfixed := C.Jfixed
  Jflip := C.Kflip
  Kflip := C.Jflip

theorem one_step {x : A} (hp : C.positive x = true) (hk : C.K x ≠ x) :
    C.positive (C.f x) = true ∧ C.J (C.f x) ≠ C.f x := by
  have hn : C.positive (C.K x) = false := by simp [C.Kflip x hk,hp]
  have hj : C.J (C.K x) ≠ C.K x := by
    intro h
    have hh := C.Jfixed _ h
    rw [hn] at hh
    contradiction
  constructor
  · simp [f,C.Jflip _ hj,hn]
  · intro h
    have he : C.K x = C.J (C.K x) := by simpa [f,C.Jinv] using h
    exact hj he.symm

theorem prefix_positive (x : A) (n : Nat) (hx : C.positive x = true)
    (nostop : ∀ i, i < n → C.K (it C.f i x) ≠ it C.f i x) :
    C.positive (it C.f n x) = true := by
  induction n with
  | zero => exact hx
  | succ n ih =>
    exact (C.one_step (ih (fun i hi => nostop i (by omega))) (nostop n (by omega))).1

def Trace (x y : A) (n : Nat) : Prop :=
  y = it C.f n x ∧ C.K y = y ∧
  (∀ i, i < n → C.K (it C.f i x) ≠ it C.f i x)

-- Existence of a first endpoint, with at most |enumeration| pair-steps.
theorem trace_exists (enum : List A) (complete : ∀ x : A, x ∈ enum)
    (x : A) (hx : C.J x = x) :
    ∃ y n, n < enum.length ∧ C.Trace x y n := by
  classical
  have hlen : 0 < enum.length := List.length_pos_of_mem (complete x)
  by_cases hk : C.K x = x
  · exact ⟨x,0,hlen,rfl,hk,fun i hi => by omega⟩
  have hp := C.Jfixed x hx
  have hpred : ¬ C.positive (C.g x) = true := by
    simp [g,hx,C.Kflip x hk,hp]
  obtain ⟨m,hm,hneg⟩ := finite_exit enum complete C.f C.g C.gf
    (fun z => C.positive z = true) x hpred
  have hex : ∃ k, k < m ∧ C.K (it C.f k x) = it C.f k x := by
    apply Classical.byContradiction
    intro h
    apply hneg
    apply C.prefix_positive x m hp
    intro i hi heq
    exact h ⟨i,hi,heq⟩
  obtain ⟨k,hkm,hkfix⟩ := hex
  obtain ⟨n,hn,hfix,hfirst⟩ := first_true
    (fun i => C.K (it C.f i x) = it C.f i x) k hkfix
  exact ⟨it C.f n x,n,by omega,rfl,hfix,hfirst⟩

theorem trace_unique {x y z : A} {m n : Nat} (a : C.Trace x y m)
    (b : C.Trace x z n) : m = n ∧ y = z := by
  obtain ⟨rfl,ha,ha'⟩ := a
  obtain ⟨rfl,hb,hb'⟩ := b
  have he : m = n := by
    apply Classical.byContradiction
    intro h
    rcases Nat.lt_or_gt_of_ne h with h | h
    · exact hb' m h ha
    · exact ha' n h hb
  exact ⟨he,by rw [he]⟩

-- Reversing the path gives exactly the algorithm with the colors exchanged.
theorem trace_reverse {x y : A} {n : Nat} (hx : C.J x = x)
    (tr : C.Trace x y n) : C.swapped.Trace y x n := by
  obtain ⟨hy,hend,hfirst⟩ := tr
  have hp := C.Jfixed x hx
  change x = it C.g n y ∧ C.J x = x ∧
    (∀ i, i < n → C.J (it C.g i y) ≠ it C.g i y)
  refine ⟨?_,hx,?_⟩
  · rw [hy, it_inverse C.f C.g C.gf x n n (by omega), Nat.sub_self, it_zero]
  · intro i hi
    rw [hy,it_inverse C.f C.g C.gf x n i (by omega)]
    have hsub : n-i = (n-i-1)+1 := by omega
    rw [hsub,it_succ]
    apply (C.one_step (C.prefix_positive x (n-i-1) hp (fun j hj => hfirst j (by omega)))
      (hfirst (n-i-1) (by omega))).2

-- The bounded algorithm is a bijection on the two positive fixed loci.
theorem signed_cancellation (enum : List A) (complete : ∀ x : A, x ∈ enum) :
    (∀ x, C.J x = x → ∃ y, C.K y = y ∧ ∃ n, C.Trace x y n) ∧
    (∀ y, C.K y = y → ∃ x, C.J x = x ∧ ∃ n, C.Trace x y n) ∧
    (∀ x y z n m, C.Trace x y n → C.Trace x z m → y = z) ∧
    (∀ x z y n m, C.J x = x → C.J z = z →
      C.Trace x y n → C.Trace z y m → x = z) := by
  refine ⟨?_,?_,?_,?_⟩
  · intro x hx
    obtain ⟨y,n,_,tr⟩ := C.trace_exists enum complete x hx
    exact ⟨y,tr.2.1,n,tr⟩
  · intro y hy
    obtain ⟨x,n,_,tr⟩ := C.swapped.trace_exists enum complete y hy
    exact ⟨x,tr.2.1,n,C.swapped.trace_reverse hy tr⟩
  · intro x y z n m h1 h2
    exact (C.trace_unique h1 h2).2
  · intro x z y n m hx hz tr1 tr2
    exact (C.swapped.trace_unique (C.trace_reverse hx tr1) (C.trace_reverse hz tr2)).2

end Cancellation

-- Finite subtraction: B is a full matching of the two tagged sides;
-- L is a lower-stratum matching, fixing precisely the unmatched points.
structure Subtraction (A : Type) where
  B : A → A
  L : A → A
  side : A → Bool
  Binv : ∀ x, B (B x) = x
  Linv : ∀ x, L (L x) = x
  Bflip : ∀ x, side (B x) = !side x
  Lflip : ∀ x, L x ≠ x → side (L x) = !side x

namespace Subtraction
variable (C : Subtraction A)

def f (x : A) : A := C.L (C.B x)
def g (x : A) : A := C.B (C.L x)

theorem gf : Function.LeftInverse C.g C.f := by
  intro x
  simp [f,g,C.Binv,C.Linv]

theorem fg : Function.LeftInverse C.f C.g := by
  intro x
  simp [f,g,C.Binv,C.Linv]

theorem one_step {x : A} (h : C.L (C.B x) ≠ C.B x) :
    C.side (C.f x) = C.side x ∧ C.L (C.f x) ≠ C.f x := by
  constructor
  · simp [f,C.Lflip _ h,C.Bflip]
  · intro he
    have he' : C.B x = C.L (C.B x) := by simpa [f,C.Linv] using he
    exact h he'.symm

theorem prefix_side (x : A) (n : Nat)
    (nostop : ∀ i, i < n → C.L (C.B (it C.f i x)) ≠ C.B (it C.f i x)) :
    C.side (it C.f n x) = C.side x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [it_succ, (C.one_step (nostop n (by omega))).1]
    exact ih (fun i hi => nostop i (by omega))

def Trace (x y : A) (n : Nat) : Prop :=
  y = C.B (it C.f n x) ∧ C.L y = y ∧
  (∀ i, i < n → C.L (C.B (it C.f i x)) ≠ C.B (it C.f i x))

theorem trace_exists (enum : List A) (complete : ∀ x : A, x ∈ enum)
    (x : A) (hx : C.L x = x) :
    ∃ y n, n < enum.length ∧ C.Trace x y n := by
  classical
  have hpred : ¬ C.side (C.g x) = C.side x := by
    simp only [g,hx,C.Bflip]
    cases C.side x <;> decide
  obtain ⟨m,hm,hneg⟩ := finite_exit enum complete C.f C.g C.gf
    (fun z => C.side z = C.side x) x hpred
  have hex : ∃ k, k < m ∧ C.L (C.B (it C.f k x)) = C.B (it C.f k x) := by
    apply Classical.byContradiction
    intro h
    apply hneg
    apply C.prefix_side x m
    intro i hi heq
    exact h ⟨i,hi,heq⟩
  obtain ⟨k,hkm,hfix⟩ := hex
  obtain ⟨n,hn,hend,hfirst⟩ := first_true
    (fun i => C.L (C.B (it C.f i x)) = C.B (it C.f i x)) k hfix
  exact ⟨C.B (it C.f n x),n,by omega,rfl,hend,hfirst⟩

theorem trace_unique {x y z : A} {m n : Nat} (a : C.Trace x y m)
    (b : C.Trace x z n) : m = n ∧ y = z := by
  obtain ⟨rfl,ha,ha'⟩ := a
  obtain ⟨rfl,hb,hb'⟩ := b
  have he : m = n := by
    apply Classical.byContradiction
    intro h
    rcases Nat.lt_or_gt_of_ne h with h | h
    · exact hb' m h ha
    · exact ha' n h hb
  exact ⟨he,by rw [he]⟩

theorem it_conjugate (x : A) (n : Nat) :
    it C.f n (C.B x) = C.B (it C.g n x) := by
  induction n with
  | zero => rfl
  | succ n ih => simp [f,g,ih,C.Binv]

theorem trace_reverse {x y : A} {n : Nat} (hx : C.L x = x)
    (tr : C.Trace x y n) : C.Trace y x n := by
  obtain ⟨hy,hend,hfirst⟩ := tr
  refine ⟨?_,hx,?_⟩
  · rw [hy,C.it_conjugate,C.Binv,it_inverse C.f C.g C.gf x n n (by omega),Nat.sub_self,it_zero]
  · intro i hi
    rw [hy,C.it_conjugate,C.Binv,it_inverse C.f C.g C.gf x n i (by omega)]
    have hsub : n-i = (n-i-1)+1 := by omega
    rw [hsub,it_succ]
    exact (C.one_step (hfirst (n-i-1) (by omega))).2

theorem trace_side {x y : A} {n : Nat} (tr : C.Trace x y n) :
    C.side y = !C.side x := by
  rw [tr.1,C.Bflip,C.prefix_side x n tr.2.2]

-- A unique, reversible alternating path pairs the unmatched points, with
-- no cardinality comparison or ranking of the ambient set.
theorem finite_subtraction (enum : List A) (complete : ∀ x : A, x ∈ enum) :
    (∀ x, C.L x = x → ∃ y, C.L y = y ∧ C.side y = !C.side x ∧ ∃ n, C.Trace x y n) ∧
    (∀ x y z n m, C.Trace x y n → C.Trace x z m → y = z) ∧
    (∀ x y n, C.L x = x → C.Trace x y n → C.Trace y x n) := by
  refine ⟨?_,?_,?_⟩
  · intro x hx
    obtain ⟨y,n,_,tr⟩ := C.trace_exists enum complete x hx
    exact ⟨y,tr.2.1,C.trace_side tr,n,tr⟩
  · intro x y z n m h1 h2
    exact (C.trace_unique h1 h2).2
  · intro x y n hx tr
    exact C.trace_reverse hx tr

end Subtraction

-- A homomorphism commuting with a walk transports every iterate. If
-- injective, it also transports the first-stop condition, not just endpoints.
theorem it_transport {B : Type} (h : A → B) (f : A → A) (g : B → B)
    (commute : ∀ x, h (f x) = g (h x)) (x : A) (n : Nat) :
    h (it f n x) = it g n (h x) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [it_succ,it_succ,commute,ih]

theorem cancellation_equivariant {B : Type} (C : Cancellation A) (D : Cancellation B)
    (h : A → B) (inj : Function.Injective h)
    (commJ : ∀ x, h (C.J x) = D.J (h x))
    (commK : ∀ x, h (C.K x) = D.K (h x))
    {x y : A} {n : Nat} (tr : C.Trace x y n) : D.Trace (h x) (h y) n := by
  have comm : ∀ x, h (C.f x) = D.f (h x) := by
    intro x
    simp [Cancellation.f,commJ,commK]
  refine ⟨?_,?_,?_⟩
  · rw [tr.1,it_transport h C.f D.f comm]
  · rw [←commK,tr.2.1]
  · intro i hi he
    have ht := it_transport h C.f D.f comm x i
    rw [← ht,←commK] at he
    exact tr.2.2 i hi (inj he)

theorem subtraction_equivariant {B : Type} (C : Subtraction A) (D : Subtraction B)
    (h : A → B) (inj : Function.Injective h)
    (commB : ∀ x, h (C.B x) = D.B (h x))
    (commL : ∀ x, h (C.L x) = D.L (h x))
    {x y : A} {n : Nat} (tr : C.Trace x y n) : D.Trace (h x) (h y) n := by
  have comm : ∀ x, h (C.f x) = D.f (h x) := by
    intro x
    simp [Subtraction.f,commB,commL]
  refine ⟨?_,?_,?_⟩
  · rw [tr.1,commB,it_transport h C.f D.f comm]
  · rw [←commL,tr.2.1]
  · intro i hi he
    have ht := it_transport h C.f D.f comm x i
    rw [←ht,←commB,←commL] at he
    exact tr.2.2 i hi (inj he)

#print axioms Cancellation.signed_cancellation
#print axioms Cancellation.trace_exists
#print axioms Cancellation.trace_reverse
#print axioms Subtraction.finite_subtraction
#print axioms Subtraction.trace_exists
#print axioms Subtraction.trace_reverse
#print axioms cancellation_equivariant
#print axioms subtraction_equivariant
end SiblingTuft121
