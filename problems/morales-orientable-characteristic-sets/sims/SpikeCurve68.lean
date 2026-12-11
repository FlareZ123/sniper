import Std

/-! Algebraic cores for arbitrary-atom fixed-curve spike models.
These theorems check support isolation, splitting by a commutator
endomorphism, and torsion obstructions. The algebraic-group structure
theorems and geometric stabilizer construction remain mathematical. -/
namespace SpikeCurve68

def leftComm {α : Type} (e : α) (c : α → α → α) : List α → α
  | [] => e
  | x :: xs => xs.foldl c x

theorem foldl_absorbing {α : Type} (e : α) (c : α → α → α)
    (h : ∀ a, c e a = e) (l : List α) : l.foldl c e = e := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [List.foldl, h, ih]

theorem foldl_zero_mem {α : Type} (e : α) (c : α → α → α)
    (hl : ∀ a, c e a = e) (hr : ∀ a, c a e = e)
    (l : List α) (a : α) (hm : e ∈ l) : l.foldl c a = e := by
  induction l generalizing a with
  | nil => simp at hm
  | cons b l ih =>
    simp only [List.mem_cons] at hm
    rcases hm with he | hm
    · subst b
      simp [List.foldl, hr, foldl_absorbing e c hl l]
    · exact ih (c a b) hm

theorem comm_zero_mem {α : Type} (e : α) (c : α → α → α)
    (hl : ∀ a, c e a = e) (hr : ∀ a, c a e = e)
    (l : List α) (hm : e ∈ l) : leftComm e c l = e := by
  cases l with
  | nil => simp [leftComm]
  | cons a l =>
    simp only [List.mem_cons] at hm
    rcases hm with he | hm
    · subst a
      exact foldl_absorbing e c hl l
    · exact foldl_zero_mem e c hl hr l a hm

/-- If every outside coordinate has an input supported away from it,
the left-normed commutator has support only in the atom. -/
theorem atom_support {α ι : Type} (e : α) (c : α → α → α)
    (hl : ∀ a, c e a = e) (hr : ∀ a, c a e = e)
    (l : List (ι → α)) (A : ι → Prop)
    (h : ∀ i, ¬ A i → ∃ f ∈ l, f i = e) :
    ∀ i, ¬ A i → leftComm e c (l.map (fun f => f i)) = e := by
  intro i hi
  obtain ⟨f, hf, he⟩ := h i hi
  apply comm_zero_mem e c hl hr
  exact List.mem_map.mpr ⟨f, hf, he⟩

/-- The diagonal commutator map on the B coordinates is invertible
and surjective on the B-supported subgroup. Subtracting a B-supported
preimage leaves the original A coordinate and zero B coordinate. -/
theorem split_by_commutator {A B : Type} (zeroA : A) (zeroB : B)
    (H : A → B → Prop) (subB : B → B → B)
    (d : B → B)
    (inj : Function.Injective d)
    (pres : ∀ a b, H a b → H zeroA (d b))
    (surjB : ∀ b, H zeroA b → ∃ v, H zeroA v ∧ d v = b)
    (sub_closed : ∀ a b v, H a b → H zeroA v → H a (subB b v))
    (sub_self : ∀ b, subB b b = zeroB)
    (a : A) (b : B) (hab : H a b) :
    H a zeroB ∧ H zeroA b := by
  obtain ⟨v,hv,hd⟩ := surjB (d b) (pres a b hab)
  have he : v = b := inj hd
  subst v
  constructor
  · simpa [sub_self] using sub_closed a b b hab hv
  · exact hv

def iter {α : Type} (f : α → α) : Nat → α → α
  | 0, x => x
  | n+1, x => f (iter f n x)

theorem iter_surjective {α : Type} (f : α → α)
    (h : Function.Surjective f) (n : Nat) :
    Function.Surjective (iter f n) := by
  induction n with
  | zero => intro y; exact ⟨y,rfl⟩
  | succ n ih =>
    intro y
    obtain ⟨z,hz⟩ := h y
    obtain ⟨x,hx⟩ := ih z
    exact ⟨x, by simp only [iter, hx, hz]⟩

/-- If a commutator operator is onto and its nth iterate is killed in a
nilpotent quotient, the entire subgroup is killed in that quotient. -/
theorem nilpotent_quotient_kills {α β : Type} (f : α → α)
    (h : Function.Surjective f) (q : α → β) (e : β) (n : Nat)
    (kill : ∀ x, q (iter f n x) = e) : ∀ x, q x = e := by
  intro x
  obtain ⟨y,hy⟩ := iter_surjective f h n x
  simpa only [hy] using kill y

def bit (x : Bool) : Int := if x then 1 else 0

def rowSum {ι : Type} (l : List (Int × (ι → Bool))) (i : ι) : Int :=
  (l.map (fun a => a.1 * bit (a.2 i))).sum

/-- Incidence columns equal on every row remain equal in every integer
linear combination. -/
theorem rowSum_equal {ι : Type} (l : List (Int × (ι → Bool))) (i j : ι)
    (h : ∀ a ∈ l, a.2 i = a.2 j) : rowSum l i = rowSum l j := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have ha := h a (by simp)
    have ht : ∀ b ∈ l, b.2 i = b.2 j := by
      intro b hb
      exact h b (by simp [hb])
    have hh := ih ht
    simp only [rowSum, List.map_cons, List.sum_cons] at hh ⊢
    rw [ha, hh]

/-- Every nonzero multiple of an independent indicator lying in the
row lattice must itself be constant on each incidence atom. -/
theorem atom_constant_of_multiple (d : Int) (hd : d ≠ 0) (x y : Bool)
    (h : d * bit x = d * bit y) : x = y := by
  cases x <;> cases y <;> simp [bit] at h ⊢ <;> omega

end SpikeCurve68

#print axioms SpikeCurve68.atom_support
#print axioms SpikeCurve68.split_by_commutator
#print axioms SpikeCurve68.iter_surjective
#print axioms SpikeCurve68.nilpotent_quotient_kills
#print axioms SpikeCurve68.rowSum_equal
#print axioms SpikeCurve68.atom_constant_of_multiple
