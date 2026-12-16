import Std

namespace OmegaHilbert114

abbrev Counts (n : Nat) := Fin n → Nat

def Below {n : Nat} (u v : Counts n) : Prop := ∀ i, u i ≤ v i

def total {n : Nat} (v : Counts n) : Nat := (List.ofFn v).sum

def zeroV {n : Nat} : Counts n := fun _ => 0

def addV {n : Nat} (u v : Counts n) : Counts n := fun i => u i + v i

def subV {n : Nat} (v u : Counts n) : Counts n := fun i => v i - u i

def eraseOne {n : Nat} (v : Counts n) (i : Fin n) : Counts n :=
  fun j => if j = i then v j - 1 else v j

theorem total_succ {n : Nat} (v : Counts (n+1)) :
    total v = v 0 + total (fun i : Fin n => v i.succ) := by
  simp [total, List.ofFn_succ]

theorem total_mono {n : Nat} (u v : Counts n) (h : Below u v) : total u ≤ total v := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    rw [total_succ, total_succ]
    exact Nat.add_le_add (h 0) (ih _ _ (fun i => h i.succ))

theorem total_strict {n : Nat} (u v : Counts n) (h : Below u v) (hne : u ≠ v) :
    total u < total v := by
  induction n with
  | zero =>
    exact False.elim (hne (funext fun i => Fin.elim0 i))
  | succ n ih =>
    rw [total_succ, total_succ]
    let ut : Counts n := fun i => u i.succ
    let vt : Counts n := fun i => v i.succ
    by_cases h0 : u 0 = v 0
    · have htail : ut ≠ vt := by
        intro he
        apply hne
        funext i
        exact Fin.cases h0 (fun j => congrFun he j) i
      exact Nat.add_lt_add_of_le_of_lt (h 0) (ih ut vt (fun i => h i.succ) htail)
    · exact Nat.add_lt_add_of_lt_of_le (Nat.lt_of_le_of_ne (h 0) h0)
        (total_mono ut vt (fun i => h i.succ))

theorem below_refl {n : Nat} (u : Counts n) : Below u u := fun _ => Nat.le_refl _

theorem below_trans {n : Nat} {u v w : Counts n} (hu : Below u v) (hv : Below v w) : Below u w :=
  fun i => Nat.le_trans (hu i) (hv i)

theorem erase_below {n : Nat} (v : Counts n) (i : Fin n) : Below (eraseOne v i) v := by
  intro j
  simp only [eraseOne]
  split <;> omega

theorem erase_ne {n : Nat} (v : Counts n) (i : Fin n) (hp : 0 < v i) : eraseOne v i ≠ v := by
  intro h
  have h' := congrFun h i
  simp [eraseOne] at h'
  omega

def Upward {n : Nat} (D : Counts n → Prop) : Prop :=
  ∀ ⦃u v⦄, D u → Below u v → D v

def Minimal {n : Nat} (D : Counts n → Prop) (v : Counts n) : Prop :=
  D v ∧ ∀ u, D u → Below u v → u = v

def Bullet {n : Nat} (D : Counts n → Prop) (v : Counts n) : Prop :=
  D v ∧ ∀ i, 0 < v i → ¬ D (eraseOne v i)

theorem minimal_iff_bullet {n : Nat} (D : Counts n → Prop) (up : Upward D) (v : Counts n) :
    Minimal D v ↔ Bullet D v := by
  constructor
  · intro hm
    refine ⟨hm.1, ?_⟩
    intro i hi hd
    exact erase_ne v i hi (hm.2 _ hd (erase_below v i))
  · intro hb
    refine ⟨hb.1, ?_⟩
    intro u hu huv
    classical
    apply Classical.byContradiction
    intro hn
    have hx : ∃ i, u i ≠ v i := by
      apply Classical.byContradiction
      intro hx
      apply hn
      funext i
      apply Classical.byContradiction
      intro hi
      exact hx ⟨i, hi⟩
    obtain ⟨i, hi⟩ := hx
    have hlt : u i < v i := Nat.lt_of_le_of_ne (huv i) hi
    have hdec : Below u (eraseOne v i) := by
      intro j
      by_cases hj : j = i
      · subst j
        simp [eraseOne]
        omega
      · simp [eraseOne, hj]
        exact huv j
    exact hb.2 i (by omega) (up hu hdec)

theorem exists_minimal_below {n : Nat} (D : Counts n → Prop) (v : Counts n) (hv : D v) :
    ∃ u, Minimal D u ∧ Below u v := by
  classical
  let P := fun m : Nat => ∀ v : Counts n, total v = m → D v → ∃ u, Minimal D u ∧ Below u v
  have all : ∀ m, P m := by
    intro m
    induction m using Nat.strongRecOn with
    | ind m ih =>
      intro v hmv hv
      by_cases hm : Minimal D v
      · exact ⟨v, hm, below_refl v⟩
      · have hx : ∃ w, D w ∧ Below w v ∧ w ≠ v := by
          apply Classical.byContradiction
          intro hh
          apply hm
          refine ⟨hv, ?_⟩
          intro w hw hle
          apply Classical.byContradiction
          intro hne
          exact hh ⟨w, hw, hle, hne⟩
        obtain ⟨w, hw, hle, hne⟩ := hx
        have hs : total w < m := hmv ▸ total_strict w v hle hne
        obtain ⟨u, hu, huw⟩ := ih (total w) hs w rfl hw
        exact ⟨u, hu, below_trans huw hle⟩
  exact all (total v) v rfl hv

-- Literal source Definition 5.6, abstracted over the divisible-vector upset.
def Bound {n : Nat} (D : Counts n → Prop) (m : Nat) : Prop :=
  ∀ v, D v → ∃ u, Below u v ∧ D u ∧ total u ≤ m

theorem bound_iff_bullets {n : Nat} (D : Counts n → Prop) (up : Upward D) (m : Nat) :
    Bound D m ↔ ∀ v, Bullet D v → total v ≤ m := by
  constructor
  · intro hm v hb
    obtain ⟨u, huv, hu, hsize⟩ := hm v hb.1
    have he := ((minimal_iff_bullet D up v).mpr hb).2 u hu huv
    simpa [he] using hsize
  · intro hb v hv
    obtain ⟨u, hu, huv⟩ := exists_minimal_below D v hv
    exact ⟨u, huv, hu.1, hb u ((minimal_iff_bullet D up u).mp hu)⟩

theorem max_bullet_exact_bound {n : Nat} (D : Counts n → Prop) (up : Upward D)
    (b : Nat) (all : ∀ v, Bullet D v → total v ≤ b) (hit : ∃ v, Bullet D v ∧ total v = b)
    (m : Nat) : Bound D m ↔ b ≤ m := by
  rw [bound_iff_bullets D up m]
  constructor
  · intro h
    obtain ⟨v, hv, he⟩ := hit
    simpa [he] using h v hv
  · intro hm v hv
    exact Nat.le_trans (all v hv) hm

theorem least_positive_bound {n : Nat} (D : Counts n → Prop) (up : Upward D)
    (b : Nat) (all : ∀ v, Bullet D v → total v ≤ b) (hit : ∃ v, Bullet D v ∧ total v = b)
    (m : Nat) : (0 < m ∧ Bound D m) ↔ max 1 b ≤ m := by
  rw [max_bullet_exact_bound D up b all hit]
  omega

-- Distinct counted levels (not distinct witness bullets).
def Level {n : Nat} (D : Counts n → Prop) (positiveConvention : Bool) (j : Nat) : Prop :=
  0 < j ∧ ((positiveConvention = true ∧ j = 1) ∨ ∃ v, Bullet D v ∧ j ≤ total v)

theorem levels_exact {n : Nat} (D : Counts n → Prop) (b : Nat)
    (all : ∀ v, Bullet D v → total v ≤ b) (hit : ∃ v, Bullet D v ∧ total v = b)
    (pc : Bool) (j : Nat) :
    Level D pc j ↔ 0 < j ∧ j ≤ (if pc then max 1 b else b) := by
  have hb : (∃ v, Bullet D v ∧ j ≤ total v) ↔ j ≤ b := by
    constructor
    · rintro ⟨v, hv, hj⟩
      exact Nat.le_trans hj (all v hv)
    · intro hj
      obtain ⟨v, hv, he⟩ := hit
      exact ⟨v, hv, he.symm ▸ hj⟩
  cases pc <;> simp [Level, hb] <;> omega

-- A fully kernel-checked form of Dickson's lemma, with no imported WQO library.
theorem step_mono (f : Nat → Nat) (hs : ∀ i, f i ≤ f (i+1)) :
    ∀ a b, a ≤ b → f a ≤ f b := by
  intro a b
  induction b with
  | zero =>
    intro hab
    have he : a = 0 := by omega
    simp [he]
  | succ b ih =>
    intro hab
    by_cases h : a = b+1
    · simp [h]
    · exact Nat.le_trans (ih (by omega)) (hs b)

theorem step_strict (f : Nat → Nat) (hs : ∀ i, f i < f (i+1)) :
    ∀ a b, a < b → f a < f b := by
  intro a b
  induction b with
  | zero => omega
  | succ b ih =>
    intro hab
    by_cases h : a = b
    · simpa [h] using hs b
    · exact Nat.lt_trans (ih (by omega)) (hs b)

theorem nat_nondecreasing_subseq (f : Nat → Nat) :
    ∃ s : Nat → Nat, (∀ a b, a < b → s a < s b) ∧
      (∀ a b, a ≤ b → f (s a) ≤ f (s b)) := by
  classical
  by_cases hrepeat : ∃ c : Nat, ∀ N : Nat, ∃ i, N ≤ i ∧ f i = c
  · obtain ⟨c, hc⟩ := hrepeat
    let next : Nat → Nat := fun i => Classical.choose (hc (i+1))
    have hnext (i : Nat) : i < next i ∧ f (next i) = c := by
      have h := Classical.choose_spec (hc (i+1))
      exact ⟨h.1, h.2⟩
    let s : Nat → Nat := fun n => Nat.rec (Classical.choose (hc 0)) (fun _ x => next x) n
    have hstep (i : Nat) : s i < s (i+1) := hnext (s i) |>.1
    have hcval : ∀ i, f (s i) = c := by
      intro i
      cases i with
      | zero => exact (Classical.choose_spec (hc 0)).2
      | succ i => exact (hnext (s i)).2
    exact ⟨s, step_strict s hstep, fun a b _ => by rw [hcval a, hcval b]; exact Nat.le_refl c⟩
  · have hlast (c : Nat) : ∃ N : Nat, ∀ i, N ≤ i → f i ≠ c := by
      apply Classical.byContradiction
      intro hno
      apply hrepeat
      refine ⟨c, ?_⟩
      intro N
      apply Classical.byContradiction
      intro hN
      apply hno
      refine ⟨N, ?_⟩
      intro i hi he
      exact hN ⟨i, hi, he⟩
    have htail : ∀ B : Nat, ∃ N : Nat, ∀ i, N ≤ i → B < f i := by
      intro B
      induction B with
      | zero =>
        obtain ⟨N, hN⟩ := hlast 0
        exact ⟨N, fun i hi => by have h := hN i hi; omega⟩
      | succ B ih =>
        obtain ⟨N, hN⟩ := ih
        obtain ⟨M, hM⟩ := hlast (B+1)
        refine ⟨max N M, ?_⟩
        intro i hi
        have a := hN i (by omega)
        have b := hM i (by omega)
        omega
    have hmore (i : Nat) : ∃ j, i < j ∧ f i < f j := by
      obtain ⟨N, hN⟩ := htail (f i)
      exact ⟨max (i+1) N, by omega, hN _ (by omega)⟩
    let next : Nat → Nat := fun i => Classical.choose (hmore i)
    have hnext (i : Nat) : i < next i ∧ f i < f (next i) := Classical.choose_spec (hmore i)
    let s : Nat → Nat := fun n => Nat.rec 0 (fun _ x => next x) n
    have hstep (i : Nat) : s i < s (i+1) := (hnext (s i)).1
    have hvals (i : Nat) : f (s i) ≤ f (s (i+1)) := Nat.le_of_lt (hnext (s i)).2
    exact ⟨s, step_strict s hstep, step_mono (fun i => f (s i)) hvals⟩

theorem dickson_sequence {n : Nat} (f : Nat → Counts n) :
    ∃ a b, a < b ∧ Below (f a) (f b) := by
  induction n with
  | zero => exact ⟨0, 1, by omega, fun i => Fin.elim0 i⟩
  | succ n ih =>
    obtain ⟨s, hstrict, hmono⟩ := nat_nondecreasing_subseq (fun i => f i 0)
    obtain ⟨a, b, hab, htail⟩ := ih (fun j i => f (s j) i.succ)
    exact ⟨s a, s b, hstrict a b hab, fun i =>
      Fin.cases (hmono a b (Nat.le_of_lt hab)) (fun j => htail j) i⟩

theorem dickson_finite_minimals {n : Nat} (D : Counts n → Prop) :
    ∃ L : List (Counts n), ∀ v, Minimal D v → v ∈ L := by
  classical
  apply Classical.byContradiction
  intro hno
  have hnew (L : List (Counts n)) : ∃ v, Minimal D v ∧ v ∉ L := by
    apply Classical.byContradiction
    intro h
    apply hno
    refine ⟨L, ?_⟩
    intro v hv
    apply Classical.byContradiction
    intro hn
    exact h ⟨v, hv, hn⟩
  let next : List (Counts n) → Counts n := fun L => Classical.choose (hnew L)
  have hnext (L : List (Counts n)) : Minimal D (next L) ∧ next L ∉ L := Classical.choose_spec (hnew L)
  let history : Nat → List (Counts n) := fun j => Nat.rec [] (fun _ L => next L :: L) j
  let f : Nat → Counts n := fun j => next (history j)
  have hf (j : Nat) : Minimal D (f j) ∧ f j ∉ history j := hnext (history j)
  have earlier : ∀ a b, a < b → f a ∈ history b := by
    intro a b
    induction b with
    | zero => omega
    | succ b ih =>
      intro hab
      change f a ∈ next (history b) :: history b
      by_cases h : a = b
      · subst a
        exact List.mem_cons_self
      · exact List.mem_cons_of_mem _ (ih (by omega))
  obtain ⟨a, b, hab, hle⟩ := dickson_sequence f
  have he : f a = f b := (hf b).1.2 _ (hf a).1.1 hle
  exact (hf b).2 (he ▸ earlier a b hab)

-- Finite maxima without relying on classical finite-set APIs.
theorem max_on_nonempty_list {α : Type} (P : α → Prop) (w : α → Nat) (L : List α)
    (hit : ∃ x, x ∈ L ∧ P x) :
    ∃ m, (∀ x, x ∈ L → P x → w x ≤ m) ∧ ∃ x, x ∈ L ∧ P x ∧ w x = m := by
  classical
  induction L with
  | nil =>
    obtain ⟨x, hx, _⟩ := hit
    cases hx
  | cons a L ih =>
    by_cases ht : ∃ x, x ∈ L ∧ P x
    · obtain ⟨m, hm, x, hx, hp, hw⟩ := ih ht
      by_cases ha : P a ∧ m < w a
      · refine ⟨w a, ?_, a, List.mem_cons_self, ha.1, rfl⟩
        intro y hy hyP
        rcases List.mem_cons.mp hy with h | h
        · simp [h]
        · exact Nat.le_trans (hm y h hyP) (Nat.le_of_lt ha.2)
      · refine ⟨m, ?_, x, List.mem_cons_of_mem _ hx, hp, hw⟩
        intro y hy hyP
        rcases List.mem_cons.mp hy with h | h
        · subst y
          apply Classical.byContradiction
          intro hnot
          exact ha ⟨hyP, by omega⟩
        · exact hm y h hyP
    · have ha : P a := by
        obtain ⟨x, hx, hp⟩ := hit
        rcases List.mem_cons.mp hx with h | h
        · simpa [h] using hp
        · exact False.elim (ht ⟨x, h, hp⟩)
      refine ⟨w a, ?_, a, List.mem_cons_self, ha, rfl⟩
      intro y hy hyP
      rcases List.mem_cons.mp hy with h | h
      · simp [h]
      · exact False.elim (ht ⟨y, h, hyP⟩)

theorem finite_bullet_maximum {n : Nat} (D : Counts n → Prop) (up : Upward D)
    (nonempty : ∃ v, D v) :
    ∃ b, (∀ v, Bullet D v → total v ≤ b) ∧ ∃ v, Bullet D v ∧ total v = b := by
  obtain ⟨L, hL⟩ := dickson_finite_minimals D
  obtain ⟨v, hv⟩ := nonempty
  obtain ⟨u, hu, _⟩ := exists_minimal_below D v hv
  have hhit : ∃ x, x ∈ L ∧ Minimal D x := ⟨u, hL u hu, hu⟩
  obtain ⟨b, hb, x, _, hx, hs⟩ := max_on_nonempty_list (Minimal D) total L hhit
  refine ⟨b, ?_, x, (minimal_iff_bullet D up x).mp hx, hs⟩
  intro v hv
  have hmin := (minimal_iff_bullet D up v).mpr hv
  exact hb v (hL v hmin) hmin

-- Semantic bridge from an additive cancellative monoid to literal divisibility.
structure AddModel (G : Type) where
  zero : G
  add : G → G → G
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  zero_add : ∀ a, add zero a = a
  add_zero : ∀ a, add a zero = a
  cancel_left : ∀ a b c, add a b = add a c → b = c

structure CountHom {G : Type} (A : AddModel G) (n : Nat) where
  map : Counts n → G
  map_zero : map zeroV = A.zero
  map_add : ∀ u v, map (addV u v) = A.add (map u) (map v)

theorem add_sub_of_below {n : Nat} {u v : Counts n} (h : Below u v) :
    addV u (subV v u) = v := by
  funext i
  have hi := h i
  simp [addV, subV]
  omega

theorem total_zero {n : Nat} : total (zeroV (n := n)) = 0 := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    rw [total_succ]
    change 0 + total (zeroV (n := n)) = 0
    rw [ih]

theorem total_add {n : Nat} (u v : Counts n) :
    total (addV u v) = total u + total v := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    rw [total_succ, total_succ, total_succ]
    change u 0 + v 0 + total (addV (fun i : Fin n => u i.succ) (fun i : Fin n => v i.succ)) = _
    rw [ih]
    omega

theorem total_pos_of_ne_zero {n : Nat} (v : Counts n) (h : v ≠ zeroV) : 0 < total v := by
  have hb : Below zeroV v := fun i => Nat.zero_le _
  have hs := total_strict zeroV v hb (Ne.symm h)
  simpa [total_zero] using hs

def Divisible {G : Type} {A : AddModel G} {n : Nat} (φ : CountHom A n)
    (Γ : G → Prop) (α : G) (v : Counts n) : Prop :=
  ∃ e, Γ e ∧ φ.map v = A.add α e

theorem divisible_upward {G : Type} {A : AddModel G} {n : Nat} (φ : CountHom A n)
    (Γ : G → Prop) (hclosed : ∀ x y, Γ x → Γ y → Γ (A.add x y))
    (hmap : ∀ v, Γ (φ.map v)) (α : G) : Upward (Divisible φ Γ α) := by
  intro u v hu hle
  obtain ⟨e, he, heq⟩ := hu
  refine ⟨A.add e (φ.map (subV v u)), hclosed _ _ he (hmap _), ?_⟩
  calc
    φ.map v = φ.map (addV u (subV v u)) := congrArg φ.map (add_sub_of_below hle).symm
    _ = A.add (φ.map u) (φ.map (subV v u)) := φ.map_add _ _
    _ = A.add (A.add α e) (φ.map (subV v u)) := by rw [heq]
    _ = A.add α (A.add e (φ.map (subV v u))) := A.assoc _ _ _

theorem divisible_nonempty {G : Type} {A : AddModel G} {n : Nat} (φ : CountHom A n)
    (Γ : G → Prop) (hzero : Γ A.zero) (α : G) (repr : ∃ v, φ.map v = α) :
    ∃ v, Divisible φ Γ α v := by
  obtain ⟨v, hv⟩ := repr
  exact ⟨v, A.zero, hzero, hv.trans (A.add_zero α).symm⟩

theorem source_omega_exists {G : Type} {A : AddModel G} {n : Nat} (φ : CountHom A n)
    (Γ : G → Prop) (hclosed : ∀ x y, Γ x → Γ y → Γ (A.add x y))
    (hzero : Γ A.zero) (hmap : ∀ v, Γ (φ.map v)) (α : G) (repr : ∃ v, φ.map v = α) :
    ∃ b, (∀ m, Bound (Divisible φ Γ α) m ↔ b ≤ m) ∧
      (∀ m, (0 < m ∧ Bound (Divisible φ Γ α) m) ↔ max 1 b ≤ m) ∧
      (∀ pc j, Level (Divisible φ Γ α) pc j ↔ 0 < j ∧ j ≤ (if pc then max 1 b else b)) := by
  have up := divisible_upward φ Γ hclosed hmap α
  obtain ⟨b, hb, hit⟩ := finite_bullet_maximum _ up (divisible_nonempty φ Γ hzero α repr)
  exact ⟨b, max_bullet_exact_bound _ up b hb hit, least_positive_bound _ up b hb hit,
    levels_exact _ b hb hit⟩

-- Affine solution sets are finite unions of translates of a finitely generated
-- nonnegative homogeneous solution monoid. This is the alternative proof's core.
def sumV {n : Nat} : List (Counts n) → Counts n
  | [] => zeroV
  | a :: L => addV a (sumV L)

theorem map_sum_kernel {G : Type} {A : AddModel G} {n : Nat} (φ : CountHom A n)
    (L : List (Counts n)) (h : ∀ v, v ∈ L → φ.map v = A.zero) :
    φ.map (sumV L) = A.zero := by
  induction L with
  | nil => exact φ.map_zero
  | cons a L ih =>
    change φ.map (addV a (sumV L)) = A.zero
    rw [φ.map_add, h a List.mem_cons_self, ih (fun v hv => h v (List.mem_cons_of_mem _ hv))]
    exact A.zero_add A.zero

theorem residual_kernel {G : Type} {A : AddModel G} {n : Nat} (φ : CountHom A n)
    {u v : Counts n} (h : Below u v) (he : φ.map u = φ.map v) :
    φ.map (subV v u) = A.zero := by
  apply A.cancel_left (φ.map u)
  rw [← φ.map_add, add_sub_of_below h, A.add_zero, he]

theorem finite_kernel_generators {G : Type} {A : AddModel G} {n : Nat} (φ : CountHom A n) :
    ∃ H : List (Counts n), ∀ v, φ.map v = A.zero ↔
      ∃ L : List (Counts n), (∀ u, u ∈ L → u ∈ H ∧ φ.map u = A.zero) ∧ sumV L = v := by
  classical
  let D : Counts n → Prop := fun v => φ.map v = A.zero ∧ v ≠ zeroV
  obtain ⟨H, hH⟩ := dickson_finite_minimals D
  refine ⟨H, ?_⟩
  intro v
  constructor
  · intro hk
    let P := fun m : Nat => ∀ v : Counts n, total v = m → φ.map v = A.zero →
      ∃ L : List (Counts n), (∀ u, u ∈ L → u ∈ H ∧ φ.map u = A.zero) ∧ sumV L = v
    have hall : ∀ m, P m := by
      intro m
      induction m using Nat.strongRecOn with
      | ind m ih =>
        intro v hv hk
        by_cases hz : v = zeroV
        · exact ⟨[], fun u hu => False.elim (List.not_mem_nil hu), hz.symm⟩
        · obtain ⟨u, hmin, huv⟩ := exists_minimal_below D v ⟨hk, hz⟩
          have hu := hmin.1
          have hres := residual_kernel φ huv (hu.1.trans hk.symm)
          have hpos := total_pos_of_ne_zero u hu.2
          have hsum := congrArg total (add_sub_of_below huv)
          rw [total_add] at hsum
          have hlt : total (subV v u) < m := by omega
          obtain ⟨L, hL, hEq⟩ := ih _ hlt _ rfl hres
          refine ⟨u :: L, ?_, ?_⟩
          · intro w hw
            rcases List.mem_cons.mp hw with he | hm
            · subst w
              exact ⟨hH u hmin, hu.1⟩
            · exact hL w hm
          · change addV u (sumV L) = v
            rw [hEq, add_sub_of_below huv]
    exact hall (total v) v rfl hk
  · rintro ⟨L, hL, he⟩
    rw [← he]
    exact map_sum_kernel φ L (fun u hu => (hL u hu).2)

theorem finite_affine_translates {G : Type} {A : AddModel G} {n : Nat} (φ : CountHom A n) (b : G) :
    ∃ B H : List (Counts n), ∀ v, φ.map v = b ↔
      ∃ base : Counts n, base ∈ B ∧ φ.map base = b ∧
        ∃ L : List (Counts n), (∀ u, u ∈ L → u ∈ H ∧ φ.map u = A.zero) ∧
          addV base (sumV L) = v := by
  obtain ⟨B, hB⟩ := dickson_finite_minimals (fun v => φ.map v = b)
  obtain ⟨H, hH⟩ := finite_kernel_generators φ
  refine ⟨B, H, ?_⟩
  intro v
  constructor
  · intro hv
    obtain ⟨base, hmin, hle⟩ := exists_minimal_below (fun v => φ.map v = b) v hv
    have hres := residual_kernel φ hle (hmin.1.trans hv.symm)
    obtain ⟨L, hL, he⟩ := (hH _).mp hres
    refine ⟨base, hB base hmin, hmin.1, L, hL, ?_⟩
    rw [he, add_sub_of_below hle]
  · rintro ⟨base, _, hb, L, hL, he⟩
    rw [← he, φ.map_add, hb, map_sum_kernel φ L (fun u hu => (hL u hu).2), A.add_zero]

#print axioms source_omega_exists
#print axioms finite_kernel_generators
#print axioms finite_affine_translates
#print axioms dickson_sequence
#print axioms dickson_finite_minimals
#print axioms finite_bullet_maximum
#print axioms minimal_iff_bullet
#print axioms exists_minimal_below
#print axioms bound_iff_bullets
#print axioms max_bullet_exact_bound
#print axioms least_positive_bound
#print axioms levels_exact

end OmegaHilbert114
