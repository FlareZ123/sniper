import Std

/-! Elementary cores of the commuting-family classification of spike
algebraic characteristic spectra. The geometric completion and formal-group
arguments are separate mathematical proofs in the accompanying manuscript. -/
namespace SpikeCommuting68

def zeroRow {ι : Type} : ι → Bool := fun _ => false
def bit (b : Bool) : Int := if b then 1 else 0

def diff {ι : Type} (x y : ι → Bool) : ι → Int :=
  fun i => bit (x i) - bit (y i)

/-- Distinct, used incidence columns give a difference of dependent rows
whose coefficient at i is 1 and whose coefficient at j is 0. -/
theorem distinguish_column {ι : Type} (D : (ι → Bool) → Prop)
    (hz : D zeroRow) (i j : ι)
    (used : ∃ x, D x ∧ x i = true)
    (distinct : ∃ x, D x ∧ x i ≠ x j) :
    ∃ x y, D x ∧ D y ∧ diff x y i = 1 ∧ diff x y j = 0 := by
  obtain ⟨x, hx, hi⟩ := used
  cases hj : x j with
  | false =>
    exact ⟨x, zeroRow, hx, hz, by simp [diff, bit, hi, zeroRow],
      by simp [diff, bit, hj, zeroRow]⟩
  | true =>
    obtain ⟨y, hy, hd⟩ := distinct
    cases yi : y i <;> cases yj : y j
    · exact False.elim (hd (by simp [yi, yj]))
    · exact ⟨x, y, hx, hy, by simp [diff, bit, hi, yi],
        by simp [diff, bit, hj, yj]⟩
    · exact ⟨y, zeroRow, hy, hz, by simp [diff, bit, yi, zeroRow],
        by simp [diff, bit, yj, zeroRow]⟩
    · exact False.elim (hd (by simp [yi, yj]))

def splice {ι : Type} (a x y : ι → Bool) : ι → Bool :=
  fun i => if a i then x i else y i

def comp {ι : Type} (a : ι → Bool) : ι → Bool := fun i => !(a i)
def inter {ι : Type} (a b : ι → Bool) : ι → Bool := fun i => a i && b i
def union {ι : Type} (a b : ι → Bool) : ι → Bool := fun i => a i || b i

def Cut {ι : Type} (D : (ι → Bool) → Prop) (a : ι → Bool) : Prop :=
  ∀ x y, D x → D y → D (splice a x y)

def restrict {ι : Type} (a x : ι → Bool) : ι → Bool :=
  splice a x zeroRow

theorem cut_complement {ι : Type} {D : (ι → Bool) → Prop}
    {a : ι → Bool} (ha : Cut D a) : Cut D (comp a) := by
  intro x y hx hy
  have he : splice (comp a) x y = splice a y x := by
    funext i
    cases h : a i <;> simp [splice, comp, h]
  rw [he]
  exact ha y x hy hx

theorem cut_intersection {ι : Type} {D : (ι → Bool) → Prop}
    {a b : ι → Bool} (ha : Cut D a) (hb : Cut D b) :
    Cut D (inter a b) := by
  intro x y hx hy
  have he : splice (inter a b) x y = splice a (splice b x y) y := by
    funext i
    cases h : a i <;> cases g : b i <;> simp [splice, inter, h, g]
  rw [he]
  exact ha _ _ (hb _ _ hx hy) hy

theorem cut_union {ι : Type} {D : (ι → Bool) → Prop}
    {a b : ι → Bool} (ha : Cut D a) (hb : Cut D b) :
    Cut D (union a b) := by
  intro x y hx hy
  have he : splice (union a b) x y = splice a x (splice b x y) := by
    funext i
    cases h : a i <;> cases g : b i <;> simp [splice, union, h, g]
  rw [he]
  exact ha _ _ hx (hb _ _ hx hy)

theorem cut_factorization {ι : Type} {D : (ι → Bool) → Prop}
    {a : ι → Bool} (hz : D zeroRow) (ha : Cut D a) (x : ι → Bool) :
    D x ↔ D (restrict a x) ∧ D (restrict (comp a) x) := by
  constructor
  · intro hx
    exact ⟨ha x zeroRow hx hz,
      cut_complement ha x zeroRow hx hz⟩
  · rintro ⟨h1,h2⟩
    have he : splice a (restrict a x) (restrict (comp a) x) = x := by
      funext i
      cases h : a i <;> simp [splice, restrict, comp, h]
    rw [← he]
    exact ha _ _ h1 h2

theorem cut_of_factorization {ι : Type} {D : (ι → Bool) → Prop}
    {a : ι → Bool}
    (hf : ∀ x, D x ↔ D (restrict a x) ∧ D (restrict (comp a) x)) :
    Cut D a := by
  intro x y hx hy
  apply (hf _).2
  have h1 : restrict a (splice a x y) = restrict a x := by
    funext i
    cases h : a i <;> simp [restrict, splice, h]
  have h2 : restrict (comp a) (splice a x y) = restrict (comp a) y := by
    funext i
    cases h : a i <;> simp [restrict, splice, comp, h]
  rw [h1,h2]
  exact ⟨((hf x).1 hx).1, ((hf y).1 hy).2⟩

/-- Abstract height splitting: multiplication by p kills the first factor;
on the second, membership in the stabilizer is saturated under p.
Power, subtraction and recombination are the only group facts needed. -/
theorem height_split {A B : Type} (H : A → B → Prop)
    (a0 : A) (b0 : B) (pA : A → A) (pB : B → B)
    (power : ∀ a b, H a b → H (pA a) (pB b))
    (kill : ∀ a, pA a = a0)
    (sat : ∀ b, H a0 (pB b) → H a0 b)
    (subtract : ∀ a b, H a b → H a0 b → H a b0)
    (combine : ∀ a b, H a b0 → H a0 b → H a b)
    (a : A) (b : B) : H a b ↔ H a b0 ∧ H a0 b := by
  constructor
  · intro h
    have hp := power a b h
    rw [kill a] at hp
    have hb := sat b hp
    exact ⟨subtract a b h hb, hb⟩
  · rintro ⟨ha,hb⟩
    exact combine a b ha hb

def image {α : Type} (f : α → α) (S : α → Prop) : α → Prop :=
  fun x => ∃ y, S y ∧ f y = x

theorem image_monotone {α : Type} (f : α → α) {S T : α → Prop}
    (h : ∀ x, S x → T x) : ∀ x, image f S x → image f T x := by
  intro x hx
  obtain ⟨y,hy,he⟩ := hx
  exact ⟨y,h y hy,he⟩

theorem image_injective {α : Type} (f : α → α)
    (inj : ∀ x y, f x = f y → x = y) {S T : α → Prop}
    (h : image f S = image f T) : S = T := by
  funext x
  apply propext
  constructor
  · intro hx
    have hfx : image f S (f x) := ⟨x,hx,rfl⟩
    rw [h] at hfx
    obtain ⟨y,hy,he⟩ := hfx
    have hyx := inj y x he
    simpa [hyx] using hy
  · intro hx
    have hfx : image f T (f x) := ⟨x,hx,rfl⟩
    rw [← h] at hfx
    obtain ⟨y,hy,he⟩ := hfx
    have hyx := inj y x he
    simpa [hyx] using hy

def iterImage {α : Type} (f : α → α) (S : α → Prop) :
    Nat → (α → Prop)
  | 0 => S
  | n+1 => image f (iterImage f S n)

/-- Closed forward-invariant subset of a Noetherian space under a closed
injective map is invariant with equality. This is the exact topological
step in radical saturation for the finite-height formal group. -/
theorem noetherian_image_eq {α : Type} (Closed : (α → Prop) → Prop)
    (dcc : ∀ F : Nat → (α → Prop), (∀ n, Closed (F n)) →
      (∀ n x, F (n+1) x → F n x) → ∃ n, F (n+1) = F n)
    (f : α → α) (inj : ∀ x y, f x = f y → x = y)
    (closed_image : ∀ S, Closed S → Closed (image f S))
    (S : α → Prop) (hS : Closed S)
    (forward : ∀ x, image f S x → S x) :
    image f S = S := by
  have hclosed : ∀ n, Closed (iterImage f S n) := by
    intro n
    induction n with
    | zero => exact hS
    | succ n ih => exact closed_image _ ih
  have hdesc : ∀ n x, iterImage f S (n+1) x → iterImage f S n x := by
    intro n
    induction n with
    | zero => exact forward
    | succ n ih => exact image_monotone f ih
  obtain ⟨n,hn⟩ := dcc (iterImage f S) hclosed hdesc
  have cancel : ∀ m, iterImage f S (m+1) = iterImage f S m →
      image f S = S := by
    intro m
    induction m with
    | zero => exact fun h => h
    | succ m ih =>
      intro h
      exact ih (image_injective f inj h)
  exact cancel n hn

end SpikeCommuting68

#print axioms SpikeCommuting68.distinguish_column
#print axioms SpikeCommuting68.cut_complement
#print axioms SpikeCommuting68.cut_intersection
#print axioms SpikeCommuting68.cut_union
#print axioms SpikeCommuting68.cut_factorization
#print axioms SpikeCommuting68.cut_of_factorization
#print axioms SpikeCommuting68.height_split
#print axioms SpikeCommuting68.noetherian_image_eq
