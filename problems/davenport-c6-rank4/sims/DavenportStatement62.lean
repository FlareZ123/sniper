import Std

/-!
Source-statement bridge for D((Z/10Z)^4) = 37.

Selections are partitions of *indexed list occurrences*: two equal values at
different positions can be independently selected.  No deduplication occurs.
The file proves the negative-total minimal-atom bridge, instantiates actual
four-coordinate arithmetic modulo 10, verifies the length-36 lower witness,
and checks the coordinate CRT correspondence with (Z/2Z)^4 x (Z/5Z)^4.

The classification/exclusion of length-38 atoms is NOT assumed as a theorem
of this file.  It occurs as an explicit hypothesis of the final upper-bound
and exact-value statements.  There is no formalization of the finite search.
-/

set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 8000000

namespace DavenportStatement62

universe u v

structure AddModel (A : Type u) where
  zero : A
  add : A → A → A
  neg : A → A
  add_assoc : ∀ a b c, add (add a b) c = add a (add b c)
  add_comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  add_zero : ∀ a, add a zero = a
  neg_add : ∀ a, add (neg a) a = zero

def total {A : Type u} (M : AddModel A) : List A → A
  | [] => M.zero
  | x :: xs => M.add x (total M xs)

theorem AddModel.add_neg {A : Type u} (M : AddModel A) (a : A) :
    M.add a (M.neg a) = M.zero :=
  (M.add_comm a (M.neg a)).trans (M.neg_add a)

theorem AddModel.cancel_left {A : Type u} (M : AddModel A)
    (a b c : A) (h : M.add a b = M.add a c) : b = c := by
  calc
    b = M.add M.zero b := (M.zero_add b).symm
    _ = M.add (M.add (M.neg a) a) b := by rw [M.neg_add]
    _ = M.add (M.neg a) (M.add a b) := M.add_assoc _ _ _
    _ = M.add (M.neg a) (M.add a c) := congrArg (M.add (M.neg a)) h
    _ = M.add (M.add (M.neg a) a) c := (M.add_assoc _ _ _).symm
    _ = c := by rw [M.neg_add, M.zero_add]

theorem AddModel.complement_zero {A : Type u} (M : AddModel A)
    (a b : A) (h : M.add (M.neg (M.add a b)) a = M.zero) : b = M.zero := by
  have hab : M.add a b = a := by
    calc
      M.add a b = M.add (M.add a b) M.zero := (M.add_zero _).symm
      _ = M.add (M.add a b) (M.add (M.neg (M.add a b)) a) := by rw [h]
      _ = M.add (M.add (M.add a b) (M.neg (M.add a b))) a :=
        (M.add_assoc _ _ _).symm
      _ = a := by rw [M.add_neg, M.zero_add]
  exact M.cancel_left a b M.zero (hab.trans (M.add_zero a).symm)

/-- A partition of list occurrences into two order-preserving subsequences. -/
inductive OccSplit {A : Type u} : List A → List A → List A → Prop where
  | nil : OccSplit [] [] []
  | keep (x : A) (xs ys zs : List A) (rest : OccSplit xs ys zs) :
      OccSplit (x :: xs) (x :: ys) zs
  | skip (x : A) (xs ys zs : List A) (rest : OccSplit xs ys zs) :
      OccSplit (x :: xs) ys (x :: zs)

theorem OccSplit.swap {A : Type u} {xs ys zs : List A}
    (h : OccSplit xs ys zs) : OccSplit xs zs ys := by
  induction h with
  | nil => exact .nil
  | keep x xs ys zs h ih => exact .skip x xs zs ys ih
  | skip x xs ys zs h ih => exact .keep x xs zs ys ih

theorem OccSplit.all_right {A : Type u} (xs : List A) : OccSplit xs [] xs := by
  induction xs with
  | nil => exact .nil
  | cons x xs ih => exact .skip x xs [] xs ih

theorem OccSplit.append_right {A : Type u} {xs ys zs : List A}
    (h : OccSplit xs ys zs) (tail : List A) :
    OccSplit (xs ++ tail) ys (zs ++ tail) := by
  induction h with
  | nil => exact OccSplit.all_right tail
  | keep x xs ys zs h ih => exact .keep x (xs ++ tail) ys (zs ++ tail) ih
  | skip x xs ys zs h ih => exact .skip x (xs ++ tail) ys (zs ++ tail) ih

theorem OccSplit.map {A : Type u} {B : Type v} (f : A → B)
    {xs ys zs : List A} (h : OccSplit xs ys zs) :
    OccSplit (xs.map f) (ys.map f) (zs.map f) := by
  induction h with
  | nil => exact .nil
  | keep x xs ys zs h ih =>
      exact .keep (f x) (xs.map f) (ys.map f) (zs.map f) ih
  | skip x xs ys zs h ih =>
      exact .skip (f x) (xs.map f) (ys.map f) (zs.map f) ih

theorem OccSplit.length {A : Type u} {xs ys zs : List A}
    (h : OccSplit xs ys zs) : xs.length = ys.length + zs.length := by
  induction h with
  | nil => rfl
  | keep x xs ys zs h ih => simp only [List.length_cons]; omega
  | skip x xs ys zs h ih => simp only [List.length_cons]; omega

theorem OccSplit.sum_partition {A : Type u} (M : AddModel A)
    {xs ys zs : List A} (h : OccSplit xs ys zs) :
    total M xs = M.add (total M ys) (total M zs) := by
  induction h with
  | nil => exact (M.zero_add M.zero).symm
  | keep x xs ys zs h ih =>
      change M.add x (total M xs) = M.add (M.add x (total M ys)) (total M zs)
      rw [ih]
      exact (M.add_assoc _ _ _).symm
  | skip x xs ys zs h ih =>
      change M.add x (total M xs) = M.add (total M ys) (M.add x (total M zs))
      rw [ih]
      calc
        M.add x (M.add (total M ys) (total M zs)) =
            M.add (M.add x (total M ys)) (total M zs) := (M.add_assoc _ _ _).symm
        _ = M.add (M.add (total M ys) x) (total M zs) := by rw [M.add_comm x]
        _ = M.add (total M ys) (M.add x (total M zs)) := M.add_assoc _ _ _

theorem split_cons_cases {A : Type u} {x : A} {xs ys zs : List A}
    (h : OccSplit (x :: xs) ys zs) :
    (∃ ys', ys = x :: ys' ∧ OccSplit xs ys' zs) ∨
    (∃ zs', zs = x :: zs' ∧ OccSplit xs ys zs') := by
  cases h with
  | keep x xs ys zs h => exact Or.inl ⟨ys, rfl, h⟩
  | skip x xs ys zs h => exact Or.inr ⟨zs, rfl, h⟩

/-- Every split of a mapped list lifts to a split of its original occurrences.
No injectivity hypothesis is needed: the positions, rather than distinct values,
are split.  Both the selected and the complementary list are reconstructed. -/
theorem split_unmap {A : Type u} {B : Type v} (f : A → B)
    (xs : List A) (ys zs : List B) (h : OccSplit (xs.map f) ys zs) :
    ∃ ys' zs', OccSplit xs ys' zs' ∧ ys = ys'.map f ∧ zs = zs'.map f := by
  induction xs generalizing ys zs with
  | nil =>
      cases h
      exact ⟨[], [], .nil, rfl, rfl⟩
  | cons x xs ih =>
      rcases split_cons_cases h with ⟨leftTail, rfl, ht⟩ | ⟨rightTail, rfl, ht⟩
      · obtain ⟨leftLift, rightLift, hs, hl, hr⟩ := ih leftTail zs ht
        refine ⟨x :: leftLift, rightLift, .keep x xs leftLift rightLift hs, ?_, hr⟩
        exact congrArg (List.cons (f x)) hl
      · obtain ⟨leftLift, rightLift, hs, hl, hr⟩ := ih ys rightTail ht
        refine ⟨leftLift, x :: rightLift, .skip x xs leftLift rightLift hs, hl, ?_⟩
        exact congrArg (List.cons (f x)) hr

theorem map_empty_iff {A : Type u} {B : Type v} (f : A → B) (xs : List A) :
    xs.map f = [] ↔ xs = [] := by
  cases xs <;> simp

def ZeroFree {A : Type u} (M : AddModel A) (xs : List A) : Prop :=
  ∀ ys zs, OccSplit xs ys zs → total M ys = M.zero → ys = []

/-- A nonempty zero-sum sequence with no proper nonempty zero-sum subsequence. -/
def Atom {A : Type u} (M : AddModel A) (xs : List A) : Prop :=
  xs ≠ [] ∧ total M xs = M.zero ∧
  ∀ ys zs, OccSplit xs ys zs → total M ys = M.zero → ys = [] ∨ zs = []

def complete {A : Type u} (M : AddModel A) (xs : List A) : List A :=
  M.neg (total M xs) :: xs

theorem zeroFree_complete_atom {A : Type u} (M : AddModel A)
    (xs : List A) (hfree : ZeroFree M xs) : Atom M (complete M xs) := by
  refine ⟨(by intro h; cases h), M.neg_add (total M xs), ?_⟩
  intro ys zs hs hy
  rcases split_cons_cases hs with ⟨ys', rfl, htail⟩ | ⟨zs', rfl, htail⟩
  · have hpartition := htail.sum_partition M
    have hcancel :
        M.add (M.neg (M.add (total M ys') (total M zs))) (total M ys') = M.zero := by
      simpa only [total, hpartition] using hy
    have hz : total M zs = M.zero := M.complement_zero _ _ hcancel
    exact Or.inr (hfree zs ys' htail.swap hz)
  · exact Or.inl (hfree ys zs' htail hy)

theorem atom_tail_zeroFree {A : Type u} (M : AddModel A)
    (x : A) (xs : List A) (hatom : Atom M (x :: xs)) : ZeroFree M xs := by
  intro ys zs hs hy
  have h := hatom.2.2 ys (x :: zs) (.skip x xs ys zs hs) hy
  rcases h with h | h
  · exact h
  · cases h

def DavenportUpper {A : Type u} (M : AddModel A) (n : Nat) : Prop :=
  ∀ xs : List A, xs.length = n →
    ∃ ys zs, OccSplit xs ys zs ∧ ys ≠ [] ∧ total M ys = M.zero

def NoAtomLength {A : Type u} (M : AddModel A) (n : Nat) : Prop :=
  ∀ xs : List A, Atom M xs → xs.length ≠ n

theorem davenportUpper_iff_noAtomNext {A : Type u} (M : AddModel A) (n : Nat) :
    DavenportUpper M n ↔ NoAtomLength M (n + 1) := by
  constructor
  · intro hu xs ha hlen
    cases xs with
    | nil => exact ha.1 rfl
    | cons x xs =>
        have ht : xs.length = n := by
          simp only [List.length_cons] at hlen
          omega
        obtain ⟨ys, zs, hs, hne, hz⟩ := hu xs ht
        exact hne (atom_tail_zeroFree M x xs ha ys zs hs hz)
  · intro hn xs hlen
    apply Classical.byContradiction
    intro hnone
    have hf : ZeroFree M xs := by
      intro ys zs hs hz
      apply Classical.byContradiction
      intro hne
      exact hnone ⟨ys, zs, hs, hne, hz⟩
    have ha := zeroFree_complete_atom M xs hf
    have hc : (complete M xs).length = n + 1 := by
      simp only [complete, List.length_cons, hlen]
    exact hn (complete M xs) ha hc

theorem upper_for_all_lengths {A : Type u} (M : AddModel A) (n : Nat)
    (hu : DavenportUpper M n) (xs : List A) (hlen : n ≤ xs.length) :
    ∃ ys zs, OccSplit xs ys zs ∧ ys ≠ [] ∧ total M ys = M.zero := by
  have ht : (xs.take n).length = n := by
    simp only [List.length_take, Nat.min_eq_left hlen]
  obtain ⟨ys, zs, hs, hne, hz⟩ := hu (xs.take n) ht
  refine ⟨ys, zs ++ xs.drop n, ?_, hne, hz⟩
  have h := hs.append_right (xs.drop n)
  simpa only [List.take_append_drop] using h

def residue10 : AddModel (Fin 10) where
  zero := 0
  add := (· + ·)
  neg := (- ·)
  add_assoc := by decide
  add_comm := by decide
  zero_add := by decide
  add_zero := by decide
  neg_add := by decide

def residue2 : AddModel (Fin 2) where
  zero := 0
  add := (· + ·)
  neg := (- ·)
  add_assoc := by decide
  add_comm := by decide
  zero_add := by decide
  add_zero := by decide
  neg_add := by decide

def residue5 : AddModel (Fin 5) where
  zero := 0
  add := (· + ·)
  neg := (- ·)
  add_assoc := by decide
  add_comm := by decide
  zero_add := by decide
  add_zero := by decide
  neg_add := by decide

def pointwise {A : Type u} (M : AddModel A) (I : Type v) : AddModel (I → A) where
  zero := fun _ => M.zero
  add := fun a b i => M.add (a i) (b i)
  neg := fun a i => M.neg (a i)
  add_assoc := by intro a b c; funext i; exact M.add_assoc _ _ _
  add_comm := by intro a b; funext i; exact M.add_comm _ _
  zero_add := by intro a; funext i; exact M.zero_add _
  add_zero := by intro a; funext i; exact M.add_zero _
  neg_add := by intro a; funext i; exact M.neg_add _

abbrev V10 := Fin 4 → Fin 10
abbrev V2 := Fin 4 → Fin 2
abbrev V5 := Fin 4 → Fin 5
def group10 : AddModel V10 := pointwise residue10 (Fin 4)
def group2 : AddModel V2 := pointwise residue2 (Fin 4)
def group5 : AddModel V5 := pointwise residue5 (Fin 4)

theorem length37_zeroFree_completion (xs : List V10)
    (hlen : xs.length = 37) (hf : ZeroFree group10 xs) :
    Atom group10 (complete group10 xs) ∧ (complete group10 xs).length = 38 := by
  exact ⟨zeroFree_complete_atom group10 xs hf, by simp [complete, hlen]⟩

theorem length37_source_bridge :
    (∀ xs : List V10, Atom group10 xs → xs.length ≠ 38) ↔
    (∀ xs : List V10, xs.length = 37 →
      ∃ ys zs, OccSplit xs ys zs ∧ ys ≠ [] ∧ total group10 ys = group10.zero) :=
  (davenportUpper_iff_noAtomNext group10 37).symm

def weight {A : Type u} (w : A → Nat) : List A → Nat
  | [] => 0
  | x :: xs => w x + weight w xs

theorem OccSplit.weight_partition {A : Type u} (w : A → Nat)
    {xs ys zs : List A} (h : OccSplit xs ys zs) :
    weight w xs = weight w ys + weight w zs := by
  induction h with
  | nil => rfl
  | keep x xs ys zs h ih => simp only [weight]; omega
  | skip x xs ys zs h ih => simp only [weight]; omega

def NonzeroEntries {A : Type u} (M : AddModel A) : List A → Prop
  | [] => True
  | x :: xs => x ≠ M.zero ∧ NonzeroEntries M xs

theorem nonzero_append {A : Type u} (M : AddModel A) (xs ys : List A) :
    NonzeroEntries M xs → NonzeroEntries M ys → NonzeroEntries M (xs ++ ys) := by
  induction xs with
  | nil => intro _ hy; exact hy
  | cons x xs ih => intro hx hy; exact ⟨hx.1, ih hx.2 hy⟩

theorem nonzero_replicate {A : Type u} (M : AddModel A) (x : A)
    (hx : x ≠ M.zero) (n : Nat) : NonzeroEntries M (List.replicate n x) := by
  induction n with
  | zero => trivial
  | succ n ih => exact ⟨hx, ih⟩

theorem OccSplit.nonzero_left {A : Type u} (M : AddModel A)
    {xs ys zs : List A} (h : OccSplit xs ys zs) :
    NonzeroEntries M xs → NonzeroEntries M ys := by
  induction h with
  | nil => intro _; trivial
  | keep x xs ys zs h ih => intro hn; exact ⟨hn.1, ih hn.2⟩
  | skip x xs ys zs h ih => intro hn; exact ih hn.2

def basis (j : Fin 4) : V10 := fun i => if i = j then 1 else 0

theorem basis_nonzero (j : Fin 4) : basis j ≠ group10.zero := by
  intro h
  have hv := congrArg (fun v : V10 => (v j).val) h
  have h10 : (1 : Nat) = 0 := by
    simpa [basis, group10, pointwise, residue10] using hv
  omega

def lowerWitness : List V10 :=
  List.replicate 9 (basis 0) ++
  (List.replicate 9 (basis 1) ++
  (List.replicate 9 (basis 2) ++
  List.replicate 9 (basis 3)))

theorem lower_length : lowerWitness.length = 36 := by decide

theorem lower_coordinate (i : Fin 4) :
    weight (fun x : V10 => (x i).val) lowerWitness = 9 := by
  revert i
  decide

theorem lower_nonzero : NonzeroEntries group10 lowerWitness := by
  exact nonzero_append group10 _ _
    (nonzero_replicate group10 (basis 0) (basis_nonzero 0) 9)
    (nonzero_append group10 _ _
      (nonzero_replicate group10 (basis 1) (basis_nonzero 1) 9)
      (nonzero_append group10 _ _
        (nonzero_replicate group10 (basis 2) (basis_nonzero 2) 9)
        (nonzero_replicate group10 (basis 3) (basis_nonzero 3) 9)))

theorem total_coordinate (xs : List V10) (i : Fin 4) :
    (total group10 xs i).val = (weight (fun x : V10 => (x i).val) xs) % 10 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
      change ((x i).val + (total group10 xs i).val) % 10 =
        ((x i).val + weight (fun x : V10 => (x i).val) xs) % 10
      rw [ih]
      omega

theorem lower_zeroFree : ZeroFree group10 lowerWitness := by
  intro ys zs hs hz
  have hweights : ∀ i : Fin 4, weight (fun x : V10 => (x i).val) ys = 0 := by
    intro i
    have hp := hs.weight_partition (fun x : V10 => (x i).val)
    have hb := lower_coordinate i
    have hm := congrArg (fun v : V10 => (v i).val) hz
    rw [total_coordinate] at hm
    change (weight (fun x : V10 => (x i).val) ys) % 10 = 0 at hm
    omega
  have hn := hs.nonzero_left group10 lower_nonzero
  cases ys with
  | nil => rfl
  | cons y ys =>
      apply False.elim
      apply hn.1
      funext i
      apply Fin.ext
      have hw := hweights i
      change (y i).val + weight (fun x : V10 => (x i).val) ys = 0 at hw
      change (y i).val = 0
      omega

theorem any_upper_at_least37 (k : Nat) (hu : DavenportUpper group10 k) : 37 ≤ k := by
  by_cases h : 37 ≤ k
  · exact h
  · have hk : k ≤ lowerWitness.length := by rw [lower_length]; omega
    obtain ⟨ys, zs, hs, hne, hz⟩ := upper_for_all_lengths group10 k hu lowerWitness hk
    exact False.elim (hne (lower_zeroFree ys zs hs hz))

/-- A literal least-threshold conclusion, with the atom exclusion left explicit. -/
theorem exact37_of_no_atom38 (h : NoAtomLength group10 38) :
    DavenportUpper group10 37 ∧
    (∀ k : Nat, DavenportUpper group10 k → 37 ≤ k) := by
  exact ⟨(davenportUpper_iff_noAtomNext group10 37).2 h, any_upper_at_least37⟩

def crtScalar (a : Fin 10) : Fin 2 × Fin 5 :=
  (⟨a.val % 2, Nat.mod_lt _ (by decide)⟩,
   ⟨a.val % 5, Nat.mod_lt _ (by decide)⟩)

def uncrtScalar (a : Fin 2 × Fin 5) : Fin 10 :=
  ⟨(5 * a.1.val + 6 * a.2.val) % 10, Nat.mod_lt _ (by decide)⟩

theorem scalar_left_inverse : ∀ a : Fin 10, uncrtScalar (crtScalar a) = a := by decide

theorem scalar_right_inverse : ∀ a : Fin 2, ∀ b : Fin 5,
    crtScalar (uncrtScalar (a, b)) = (a, b) := by decide

theorem scalar_add : ∀ a b : Fin 10,
    crtScalar (a + b) =
      ((crtScalar a).1 + (crtScalar b).1, (crtScalar a).2 + (crtScalar b).2) := by decide

def productModel {A : Type u} {B : Type v} (M : AddModel A) (N : AddModel B) :
    AddModel (A × B) where
  zero := (M.zero, N.zero)
  add := fun a b => (M.add a.1 b.1, N.add a.2 b.2)
  neg := fun a => (M.neg a.1, N.neg a.2)
  add_assoc := by intro a b c; apply Prod.ext; exact M.add_assoc _ _ _; exact N.add_assoc _ _ _
  add_comm := by intro a b; apply Prod.ext; exact M.add_comm _ _; exact N.add_comm _ _
  zero_add := by intro a; apply Prod.ext; exact M.zero_add _; exact N.zero_add _
  add_zero := by intro a; apply Prod.ext; exact M.add_zero _; exact N.add_zero _
  neg_add := by intro a; apply Prod.ext; exact M.neg_add _; exact N.neg_add _

def group25 : AddModel (V2 × V5) := productModel group2 group5

def crt (a : V10) : V2 × V5 :=
  (fun i => (crtScalar (a i)).1, fun i => (crtScalar (a i)).2)

def uncrt (a : V2 × V5) : V10 := fun i => uncrtScalar (a.1 i, a.2 i)

theorem crt_left_inverse (a : V10) : uncrt (crt a) = a := by
  funext i
  exact scalar_left_inverse (a i)

theorem crt_right_inverse (a : V2 × V5) : crt (uncrt a) = a := by
  apply Prod.ext
  · funext i
    exact congrArg Prod.fst (scalar_right_inverse (a.1 i) (a.2 i))
  · funext i
    exact congrArg Prod.snd (scalar_right_inverse (a.1 i) (a.2 i))

theorem crt_injective (a b : V10) (h : crt a = crt b) : a = b := by
  have h' := congrArg uncrt h
  simpa only [crt_left_inverse] using h'

theorem crt_surjective (a : V2 × V5) : ∃ b : V10, crt b = a :=
  ⟨uncrt a, crt_right_inverse a⟩

theorem crt_add (a b : V10) :
    crt (group10.add a b) = group25.add (crt a) (crt b) := by
  apply Prod.ext
  · funext i
    exact congrArg Prod.fst (scalar_add (a i) (b i))
  · funext i
    exact congrArg Prod.snd (scalar_add (a i) (b i))

theorem crt_total (xs : List V10) :
    crt (total group10 xs) = total group25 (xs.map crt) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [total, List.map_cons, crt_add, ih]

theorem crt_zero_sum_iff (xs : List V10) :
    total group10 xs = group10.zero ↔ total group25 (xs.map crt) = group25.zero := by
  constructor
  · intro h
    rw [← crt_total, h]
    rfl
  · intro h
    apply crt_injective
    rw [crt_total, h]
    rfl

theorem crt_map_uncrt (xs : List (V2 × V5)) : (xs.map uncrt).map crt = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons, crt_right_inverse, ih]

theorem uncrt_map_crt (xs : List V10) : (xs.map crt).map uncrt = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons, crt_left_inverse, ih]

theorem crt_zeroFree_iff (xs : List V10) :
    ZeroFree group10 xs ↔ ZeroFree group25 (xs.map crt) := by
  constructor
  · intro hf ys zs hs hz
    obtain ⟨ys', zs', hs', hy, hz'⟩ := split_unmap crt xs ys zs hs
    have hzero : total group10 ys' = group10.zero :=
      (crt_zero_sum_iff ys').2 (by simpa only [hy] using hz)
    have hnil := hf ys' zs' hs' hzero
    exact hy.trans (congrArg (List.map crt) hnil)
  · intro hf ys zs hs hz
    have hnil := hf (ys.map crt) (zs.map crt) (hs.map crt) ((crt_zero_sum_iff ys).1 hz)
    exact (map_empty_iff crt ys).1 hnil

theorem crt_atom_iff (xs : List V10) : Atom group10 xs ↔ Atom group25 (xs.map crt) := by
  constructor
  · intro ha
    refine ⟨(fun hn => ha.1 ((map_empty_iff crt xs).1 hn)),
      (crt_zero_sum_iff xs).1 ha.2.1, ?_⟩
    intro ys zs hs hz
    obtain ⟨ys', zs', hs', hy, hz'⟩ := split_unmap crt xs ys zs hs
    have hzero : total group10 ys' = group10.zero :=
      (crt_zero_sum_iff ys').2 (by simpa only [hy] using hz)
    rcases ha.2.2 ys' zs' hs' hzero with hnil | hnil
    · exact Or.inl (hy.trans (congrArg (List.map crt) hnil))
    · exact Or.inr (hz'.trans (congrArg (List.map crt) hnil))
  · intro ha
    refine ⟨(fun hn => ha.1 ((map_empty_iff crt xs).2 hn)),
      (crt_zero_sum_iff xs).2 ha.2.1, ?_⟩
    intro ys zs hs hz
    have h := ha.2.2 (ys.map crt) (zs.map crt) (hs.map crt) ((crt_zero_sum_iff ys).1 hz)
    rcases h with h | h
    · exact Or.inl ((map_empty_iff crt ys).1 h)
    · exact Or.inr ((map_empty_iff crt zs).1 h)

/-- The upper-threshold assertion is equivalent for every arbitrary target list,
not merely for a target list accompanied by a chosen original preimage. -/
theorem davenportUpper_crt_iff (n : Nat) :
    DavenportUpper group10 n ↔ DavenportUpper group25 n := by
  constructor
  · intro hu xs hlen
    have hl : (xs.map uncrt).length = n := by simpa only [List.length_map] using hlen
    obtain ⟨ys, zs, hs, hne, hz⟩ := hu (xs.map uncrt) hl
    have hsplit := hs.map crt
    rw [crt_map_uncrt] at hsplit
    exact ⟨ys.map crt, zs.map crt, hsplit,
      (fun hn => hne ((map_empty_iff crt ys).1 hn)), (crt_zero_sum_iff ys).1 hz⟩
  · intro hu xs hlen
    have hl : (xs.map crt).length = n := by simpa only [List.length_map] using hlen
    obtain ⟨ys, zs, hs, hne, hz⟩ := hu (xs.map crt) hl
    obtain ⟨ys', zs', hs', hy, hz'⟩ := split_unmap crt xs ys zs hs
    have hne' : ys' ≠ [] := by
      intro hn
      exact hne (hy.trans (congrArg (List.map crt) hn))
    have hzero : total group10 ys' = group10.zero :=
      (crt_zero_sum_iff ys').2 (by simpa only [hy] using hz)
    exact ⟨ys', zs', hs', hne', hzero⟩

theorem noAtomLength_crt_iff (n : Nat) :
    NoAtomLength group10 n ↔ NoAtomLength group25 n := by
  constructor
  · intro hn xs ha hlen
    have hsource : Atom group10 (xs.map uncrt) :=
      (crt_atom_iff (xs.map uncrt)).2 (by simpa only [crt_map_uncrt] using ha)
    exact hn (xs.map uncrt) hsource (by simpa only [List.length_map] using hlen)
  · intro hn xs ha hlen
    exact hn (xs.map crt) ((crt_atom_iff xs).1 ha) (by simpa only [List.length_map] using hlen)

/-- Mapping to CRT coordinates preserves every selected occurrence and its length. -/
theorem crt_selected_occurrences (xs ys zs : List V10) (h : OccSplit xs ys zs) :
    OccSplit (xs.map crt) (ys.map crt) (zs.map crt) ∧
    (ys.map crt).length = ys.length ∧
    (total group10 ys = group10.zero ↔ total group25 (ys.map crt) = group25.zero) := by
  exact ⟨h.map crt, by simp only [List.length_map], crt_zero_sum_iff ys⟩

/-- The selected list is a standard Lean subsequence, with repetitions retained. -/
theorem OccSplit.sublist {A : Type u} {xs ys zs : List A}
    (h : OccSplit xs ys zs) : List.Sublist ys xs := by
  induction h with
  | nil => exact .slnil
  | keep x xs ys zs h ih => exact ih.cons_cons x
  | skip x xs ys zs h ih => exact ih.cons x

/-- Every standard subsequence has an occurrence-complement partition. -/
theorem sublist_split {A : Type u} {xs ys : List A}
    (h : List.Sublist ys xs) : ∃ zs, OccSplit xs ys zs := by
  induction h with
  | slnil => exact ⟨[], .nil⟩
  | @cons ys xs x h ih =>
      obtain ⟨zs, hs⟩ := ih
      exact ⟨x :: zs, .skip x xs ys zs hs⟩
  | @cons_cons ys xs x h ih =>
      obtain ⟨zs, hs⟩ := ih
      exact ⟨zs, .keep x xs ys zs hs⟩

theorem split_exists_iff_sublist {A : Type u} (xs ys : List A) :
    (∃ zs, OccSplit xs ys zs) ↔ List.Sublist ys xs := by
  constructor
  · intro h
    obtain ⟨zs, hs⟩ := h
    exact hs.sublist
  · exact sublist_split

theorem zeroFree_iff_sublist {A : Type u} (M : AddModel A) (xs : List A) :
    ZeroFree M xs ↔
      ∀ ys, List.Sublist ys xs → total M ys = M.zero → ys = [] := by
  constructor
  · intro hf ys hsub hz
    obtain ⟨zs, hs⟩ := sublist_split hsub
    exact hf ys zs hs hz
  · intro hf ys zs hs hz
    exact hf ys hs.sublist hz

/-- Minimality is exactly minimality among standard repeated-occurrence sublists. -/
theorem atom_iff_sublist {A : Type u} (M : AddModel A) (xs : List A) :
    Atom M xs ↔
      xs ≠ [] ∧ total M xs = M.zero ∧
      ∀ ys, List.Sublist ys xs → total M ys = M.zero → ys = [] ∨ ys = xs := by
  constructor
  · intro ha
    refine ⟨ha.1, ha.2.1, ?_⟩
    intro ys hsub hz
    obtain ⟨zs, hs⟩ := sublist_split hsub
    rcases ha.2.2 ys zs hs hz with hy | hnil
    · exact Or.inl hy
    · apply Or.inr
      apply hsub.eq_of_length
      have hlen := hs.length
      simp only [hnil, List.length_nil, Nat.add_zero] at hlen
      exact hlen.symm
  · intro ha
    refine ⟨ha.1, ha.2.1, ?_⟩
    intro ys zs hs hz
    rcases ha.2.2 ys hs.sublist hz with hy | heq
    · exact Or.inl hy
    · apply Or.inr
      have hlen := hs.length
      have heqlen := congrArg (fun l : List A => l.length) heq
      cases zs with
      | nil => rfl
      | cons z zs =>
          simp only [List.length_cons] at hlen
          omega

theorem davenportUpper_iff_sublist {A : Type u} (M : AddModel A) (n : Nat) :
    DavenportUpper M n ↔
      ∀ xs : List A, xs.length = n →
        ∃ ys, List.Sublist ys xs ∧ ys ≠ [] ∧ total M ys = M.zero := by
  constructor
  · intro hu xs hlen
    obtain ⟨ys, zs, hs, hne, hz⟩ := hu xs hlen
    exact ⟨ys, hs.sublist, hne, hz⟩
  · intro hu xs hlen
    obtain ⟨ys, hsub, hne, hz⟩ := hu xs hlen
    obtain ⟨zs, hs⟩ := sublist_split hsub
    exact ⟨ys, zs, hs, hne, hz⟩

/-- The fully expanded original statement uses only the standard List.Sublist
notion of a subsequence and literal four-coordinate arithmetic modulo ten. -/
theorem length37_sublist_source_bridge :
    (∀ xs : List V10,
      (xs ≠ [] ∧ total group10 xs = group10.zero ∧
        ∀ ys, List.Sublist ys xs → total group10 ys = group10.zero →
          ys = [] ∨ ys = xs) → xs.length ≠ 38) ↔
    (∀ xs : List V10, xs.length = 37 →
      ∃ ys, List.Sublist ys xs ∧ ys ≠ [] ∧ total group10 ys = group10.zero) := by
  have hleft :
      (∀ xs : List V10,
        (xs ≠ [] ∧ total group10 xs = group10.zero ∧
          ∀ ys, List.Sublist ys xs → total group10 ys = group10.zero →
            ys = [] ∨ ys = xs) → xs.length ≠ 38) ↔ NoAtomLength group10 38 := by
    constructor
    · intro hn xs ha
      exact hn xs ((atom_iff_sublist group10 xs).1 ha)
    · intro hn xs ha
      exact hn xs ((atom_iff_sublist group10 xs).2 ha)
  exact hleft.trans (length37_source_bridge.trans (davenportUpper_iff_sublist group10 37))

#print axioms length37_sublist_source_bridge
#print axioms zeroFree_complete_atom
#print axioms davenportUpper_iff_noAtomNext
#print axioms length37_zeroFree_completion
#print axioms length37_source_bridge
#print axioms lower_zeroFree
#print axioms any_upper_at_least37
#print axioms exact37_of_no_atom38
#print axioms crt_left_inverse
#print axioms crt_right_inverse
#print axioms crt_zero_sum_iff
#print axioms crt_selected_occurrences
#print axioms split_unmap
#print axioms crt_zeroFree_iff
#print axioms crt_atom_iff
#print axioms davenportUpper_crt_iff
#print axioms noAtomLength_crt_iff

end DavenportStatement62
