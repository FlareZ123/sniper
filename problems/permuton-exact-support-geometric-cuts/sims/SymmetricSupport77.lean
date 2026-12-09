import Std

namespace SymmetricSupport77

-- All matrices are finitely indexed, and masses are nonnegative integers.
-- Scaling by two makes the symmetric completion integral.
def sumFin : (n : Nat) → (Fin n → Nat) → Nat
  | 0, _ => 0
  | n+1, f => f 0 + sumFin n (fun i => f i.succ)

theorem sumFin_add (n : Nat) (f g : Fin n → Nat) :
    sumFin n (fun i => f i + g i) = sumFin n f + sumFin n g := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumFin, ih]; omega

theorem sumFin_zero (n : Nat) : sumFin n (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumFin, ih]

theorem sumFin_le (n : Nat) (f g : Fin n → Nat) (h : ∀ i, f i ≤ g i) :
    sumFin n f ≤ sumFin n g := by
  induction n with
  | zero => exact Nat.le_refl _
  | succ n ih =>
    simp only [sumFin]
    have h0 := h 0
    have ht := ih (fun i => f i.succ) (fun i => g i.succ) (fun i => h i.succ)
    omega

theorem sumFin_ext (n : Nat) (f g : Fin n → Nat) (h : ∀ i, f i ≤ g i)
    (he : sumFin n f = sumFin n g) : ∀ i, f i = g i := by
  induction n with
  | zero => intro i; exact Fin.elim0 i
  | succ n ih =>
    simp only [sumFin] at he
    have h0 := h 0
    have ht := sumFin_le n (fun i => f i.succ) (fun i => g i.succ) (fun i => h i.succ)
    have he0 : f 0 = g 0 := by omega
    have het : sumFin n (fun i => f i.succ) = sumFin n (fun i => g i.succ) := by omega
    intro i
    refine Fin.cases he0 (fun j => ?_) i
    exact ih _ _ (fun j => h j.succ) het j

theorem sumFin_delta (n : Nat) (j : Fin n) (a : Nat) :
    sumFin n (fun i => if i=j then a else 0) = a := by
  induction n with
  | zero => exact Fin.elim0 j
  | succ n ih =>
    refine Fin.cases ?_ (fun j => ?_) j
    · simp only [sumFin]
      have hz : (fun i : Fin n => if i.succ=(0:Fin (n+1)) then a else 0) = fun _ => 0 := by
        funext i; simp [Fin.succ_ne_zero]
      rw [hz,sumFin_zero]; simp
    · simp only [sumFin,Fin.succ_inj]
      have hz : (0:Fin (n+1)) ≠ j.succ := Ne.symm (Fin.succ_ne_zero j)
      rw [ite_eq_right hz,ih]; omega

theorem sumFin_swap (n m : Nat) (f : Fin n → Fin m → Nat) :
    sumFin n (fun i => sumFin m (f i)) = sumFin m (fun j => sumFin n (fun i => f i j)) := by
  induction n with
  | zero => simp [sumFin,sumFin_zero]
  | succ n ih =>
    simp only [sumFin]
    rw [sumFin_add, ← ih (fun i j => f i.succ j)]

abbrev Mat (n : Nat) := Fin n → Fin n → Nat

def row {n : Nat} (p : Mat n) (i : Fin n) : Nat := sumFin n (p i)
def col {n : Nat} (p : Mat n) (j : Fin n) : Nat := sumFin n (fun i => p i j)

def fill {n : Nat} (cap : Fin n → Nat) (p : Mat n) (i j : Fin n) : Nat :=
  p i j + p j i + (if i=j then cap i - (row p i + col p i) else 0)

theorem fill_symmetric {n : Nat} (cap : Fin n → Nat) (p : Mat n) (i j : Fin n) :
    fill cap p i j = fill cap p j i := by
  by_cases h : i=j
  · subst j; rfl
  · have hh := Ne.symm h
    simp [fill,h,hh]; omega

theorem fill_row {n : Nat} (cap : Fin n → Nat) (p : Mat n)
    (h : ∀ i, row p i + col p i ≤ cap i) (i : Fin n) :
    row (fill cap p) i = cap i := by
  unfold row fill
  rw [sumFin_add,sumFin_add]
  have he : (fun j : Fin n => if i=j then cap i - (row p i + col p i) else 0) =
      (fun j : Fin n => if j=i then cap i - (row p i + col p i) else 0) := by
    funext j; by_cases e : i=j
    · subst j; rfl
    · simp [e,Ne.symm e]
  rw [he,sumFin_delta]
  change row p i + col p i + (cap i - (row p i + col p i)) = cap i
  have hh := h i
  omega

theorem fill_col {n : Nat} (cap : Fin n → Nat) (p : Mat n)
    (h : ∀ i, row p i + col p i ≤ cap i) (i : Fin n) :
    col (fill cap p) i = cap i := by
  have he : (fun j => fill cap p j i) = (fun j => fill cap p i j) := by
    funext j; exact fill_symmetric cap p j i
  unfold col
  rw [he]
  exact fill_row cap p h i

theorem fill_dom {n : Nat} (cap : Fin n → Nat) (p : Mat n) (i j : Fin n) :
    p i j ≤ fill cap p i j := by unfold fill; omega

theorem fill_support {n : Nat} (cap : Fin n → Nat) (p : Mat n)
    (S : Fin n → Fin n → Prop) (diag : ∀ i, S i i) (symm : ∀ i j, S i j → S j i)
    (hp : ∀ i j, ¬ S i j → p i j=0) (i j : Fin n) (h : ¬ S i j) :
    fill cap p i j=0 := by
  have hji : ¬ S j i := fun hs => h (symm j i hs)
  have hij : i≠j := fun e => h (e ▸ diag i)
  simp [fill,hij,hp i j h,hp j i hji]

theorem fill_double {n : Nat} (cap : Fin n → Nat) (p : Mat n)
    (hr : ∀ i, row p i ≤ cap i) (hc : ∀ i, col p i ≤ cap i) (i : Fin n) :
    row (fill (fun j => 2 * cap j) p) i = 2 * cap i ∧
    col (fill (fun j => 2 * cap j) p) i = 2 * cap i := by
  have h : ∀ j, row p j + col p j ≤ 2 * cap j := by
    intro j; have h1 := hr j; have h2 := hc j; omega
  exact ⟨fill_row _ p h i, fill_col _ p h i⟩

-- If the row and column supports are disjoint, the unscaled fill is exact.
theorem disjoint_fill {n : Nat} (cap : Fin n → Nat) (p : Mat n)
    (hr : ∀ i, row p i ≤ cap i) (hc : ∀ i, col p i ≤ cap i)
    (disj : ∀ i, row p i=0 ∨ col p i=0) (i : Fin n) :
    row (fill cap p) i = cap i ∧ col (fill cap p) i = cap i := by
  have h : ∀ j, row p j + col p j ≤ cap j := by
    intro j; rcases disj j with h|h
    · simpa [h] using hc j
    · simpa [h] using hr j
  exact ⟨fill_row cap p h i,fill_col cap p h i⟩

-- Deterministic support D union graph(f): push-forward and meet iteration.
def push {n : Nat} (f : Fin n → Fin n) (v : Fin n → Nat) (i : Fin n) : Nat :=
  sumFin n (fun j => if f j=i then v j else 0)

theorem push_le {n : Nat} (f : Fin n → Fin n) (u v : Fin n → Nat)
    (h : ∀ i, u i ≤ v i) (i : Fin n) : push f u i ≤ push f v i := by
  apply sumFin_le
  intro j; by_cases e : f j=i <;> simp [e,h j]

theorem push_mass {n : Nat} (f : Fin n → Fin n) (v : Fin n → Nat) :
    sumFin n (push f v) = sumFin n v := by
  unfold push
  rw [sumFin_swap]
  congr 1
  funext j
  have he : (fun i : Fin n => if f j=i then v j else 0) = (fun i : Fin n => if i=f j then v j else 0) := by
    funext i; by_cases e : f j=i
    · subst i; rfl
    · simp [e,Ne.symm e]
  rw [he,sumFin_delta]

def trim {n : Nat} (f : Fin n → Fin n) (cap v : Fin n → Nat) (i : Fin n) : Nat :=
  min (cap i) (push f v i)

def trimIter {n : Nat} (f : Fin n → Fin n) (cap : Fin n → Nat) : Nat → Fin n → Nat
  | 0 => cap
  | k+1 => trim f cap (trimIter f cap k)

theorem trim_mono {n : Nat} (f : Fin n → Fin n) (cap u v : Fin n → Nat)
    (h : ∀ i, u i ≤ v i) (i : Fin n) : trim f cap u i ≤ trim f cap v i := by
  unfold trim
  have hh := push_le f u v h i
  omega

theorem trim_desc {n : Nat} (f : Fin n → Fin n) (cap : Fin n → Nat) (k : Nat) (i : Fin n) :
    trimIter f cap (k+1) i ≤ trimIter f cap k i := by
  induction k generalizing i with
  | zero => exact Nat.min_le_left _ _
  | succ k ih => exact trim_mono f cap _ _ ih i

theorem invariant_below_iter {n : Nat} (f : Fin n → Fin n) (cap v : Fin n → Nat)
    (hcap : ∀ i, v i ≤ cap i) (hinv : ∀ i, push f v i = v i) (k : Nat) (i : Fin n) :
    v i ≤ trimIter f cap k i := by
  induction k generalizing i with
  | zero => exact hcap i
  | succ k ih =>
    change v i ≤ min (cap i) (push f (trimIter f cap k) i)
    have hh := push_le f v (trimIter f cap k) ih i
    rw [hinv] at hh
    exact Nat.le_min.mpr ⟨hcap i,hh⟩

theorem fixed_is_invariant {n : Nat} (f : Fin n → Fin n) (cap v : Fin n → Nat)
    (h : ∀ i, trim f cap v i = v i) : ∀ i, push f v i = v i := by
  have hv : ∀ i, v i ≤ push f v i := by
    intro i; rw [← h i]; exact Nat.min_le_right _ _
  intro i
  exact (sumFin_ext n v (push f v) hv (push_mass f v).symm i).symm


theorem trim_stabilizes {n : Nat} (f : Fin n → Fin n) (cap : Fin n → Nat) :
    ∃ k, k ≤ sumFin n cap ∧ ∀ i, trimIter f cap (k+1) i = trimIter f cap k i := by
  classical
  apply Classical.byContradiction
  intro h
  have strict : ∀ k, k ≤ sumFin n cap →
      sumFin n (trimIter f cap (k+1)) < sumFin n (trimIter f cap k) := by
    intro k hk
    have hl := sumFin_le n _ _ (trim_desc f cap k)
    by_cases he : sumFin n (trimIter f cap (k+1)) = sumFin n (trimIter f cap k)
    · exact False.elim (h ⟨k,hk,sumFin_ext n _ _ (trim_desc f cap k) he⟩)
    · omega
  have bound : ∀ k, k ≤ sumFin n cap + 1 →
      sumFin n (trimIter f cap k) + k ≤ sumFin n cap := by
    intro k
    induction k with
    | zero => intro _; simp [trimIter]
    | succ k ih =>
      intro hk
      have hk0 : k ≤ sumFin n cap := by omega
      have hi := ih (by omega)
      have hs := strict k hk0
      omega
  have bad := bound (sumFin n cap + 1) (Nat.le_refl _)
  omega

theorem finite_maximal {n : Nat} (f : Fin n → Fin n) (cap : Fin n → Nat) :
    ∃ v : Fin n → Nat, (∀ i, v i ≤ cap i) ∧ (∀ i, push f v i = v i) ∧
      ∀ u : Fin n → Nat, (∀ i, u i ≤ cap i) → (∀ i, push f u i = u i) → ∀ i, u i ≤ v i := by
  have below : ∀ k i, trimIter f cap k i ≤ cap i := by
    intro k i
    induction k with
    | zero => exact Nat.le_refl _
    | succ k ih => exact Nat.le_trans (trim_desc f cap k i) ih
  obtain ⟨k,_,h⟩ := trim_stabilizes f cap
  refine ⟨trimIter f cap k,below k,?_,?_⟩
  · exact fixed_is_invariant f cap _ h
  · intro u hu hi i
    exact invariant_below_iter f cap u hu hi k i

#print axioms fill_symmetric
#print axioms fill_row
#print axioms fill_col
#print axioms fill_support
#print axioms fill_double
#print axioms disjoint_fill
#print axioms push_mass
#print axioms trim_desc
#print axioms invariant_below_iter
#print axioms fixed_is_invariant
#print axioms trim_stabilizes
#print axioms finite_maximal

end SymmetricSupport77
