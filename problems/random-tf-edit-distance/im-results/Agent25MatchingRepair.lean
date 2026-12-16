import Std

namespace Agent25

variable {V : Type} [DecidableEq V]

def Twin (A : V → V → Bool) (x y : V) : Prop :=
  ∀ z, A x z = A y z

def flip (A : V → V → Bool) (m : V → V) (x y : V) : Bool :=
  if m x = y ∧ x ≠ y then !(A x y) else A x y

omit [DecidableEq V] in
theorem mate_iff (m : V → V) (hinv : ∀ x, m (m x) = x) (x y : V) :
    m x = y ↔ m y = x := by
  constructor <;> intro h
  · rw [← h, hinv]
  · rw [← h, hinv]

theorem flip_symm (A : V → V → Bool) (m : V → V)
    (hs : ∀ x y, A x y = A y x) (hinv : ∀ x, m (m x) = x) :
    ∀ x y, flip A m x y = flip A m y x := by
  intro x y
  unfold flip
  rw [hs x y]
  by_cases h : m x = y ∧ x ≠ y
  · have h' : m y = x ∧ y ≠ x := ⟨(mate_iff m hinv x y).mp h.1, Ne.symm h.2⟩
    simp [h,h']
  · have h' : ¬(m y = x ∧ y ≠ x) := by
      intro hp
      exact h ⟨(mate_iff m hinv x y).mpr hp.1, Ne.symm hp.2⟩
    simp [h,h']

theorem flip_diag (A : V → V → Bool) (m : V → V)
    (hd : ∀ x, A x x = false) : ∀ x, flip A m x x = false := by
  intro x
  simp [flip,hd]

theorem flip_at_mate (A : V → V → Bool) (m : V → V)
    (x : V) (h : m x ≠ x) : flip A m x (m x) = !(A x (m x)) := by
  simp [flip, Ne.symm h]

theorem flip_off_mate (A : V → V → Bool) (m : V → V)
    (x y : V) (h : m x ≠ y) : flip A m x y = A x y := by
  simp [flip,h]

theorem flip_fixed (A : V → V → Bool) (m : V → V)
    (x : V) (h : m x = x) : ∀ y, flip A m x y = A x y := by
  intro y
  simp [flip,h]

theorem internal_unique (A : V → V → Bool) (m : V → V)
    (hs : ∀ x y, A x y = A y x) (hd : ∀ x, A x x = false)
    (hinv : ∀ x, m (m x) = x)
    (x : V) (hmove : m x ≠ x) (ht : Twin A x (m x)) :
    ∀ y, Twin (flip A m) x y → y = x := by
  intro y hnew
  by_cases hy : y = x
  · exact hy
  · have hxm : A x (m x) = false := (ht (m x)).trans (hd (m x))
    have hxnew : flip A m x (m x) = true := by
      rw [flip_at_mate A m x hmove, hxm]
      rfl
    have hynew : flip A m y (m x) = true := (hnew (m x)).symm.trans hxnew
    have hym : y ≠ m x := by
      intro heq
      rw [heq,flip_diag A m hd] at hynew
      contradiction
    have hmy : m y ≠ m x := by
      intro heq
      have hxy := congrArg m heq
      rw [hinv,hinv] at hxy
      exact hy hxy
    have hya : A y (m x) = true := (flip_off_mate A m y (m x) hmy).symm.trans hynew
    have hxy : A x y = true := (ht y).trans ((hs (m x) y).trans hya)
    have hxynew : flip A m x y = true := (flip_off_mate A m x y (Ne.symm hym)).trans hxy
    have hyy : flip A m y y = false := flip_diag A m hd y
    have hbad := (hnew y).symm.trans hxynew
    rw [hyy] at hbad
    contradiction

theorem cross_unique (A : V → V → Bool) (m : V → V)
    (hs : ∀ x y, A x y = A y x)
    (hinv : ∀ x, m (m x) = x)
    (x r : V) (hmove : m x ≠ x) (hr : m r = r) (hrm : r ≠ m x)
    (ht : Twin A (m x) r) : ∀ y, Twin (flip A m) x y → y = x := by
  intro y hnew
  by_cases hy : y = x
  · exact hy
  · have hxmate : flip A m x (m x) = !(A x (m x)) := flip_at_mate A m x hmove
    have hxrep : flip A m x r = A x r := flip_off_mate A m x r (Ne.symm hrm)
    have hmy : m y ≠ m x := by
      intro heq
      have heq' := congrArg m heq
      rw [hinv,hinv] at heq'
      exact hy heq'
    have hsym := flip_symm A m hs hinv
    have hymate : flip A m y (m x) = A y (m x) := flip_off_mate A m y (m x) hmy
    have hyrep : flip A m y r = A y r := by
      rw [hsym y r,flip_fixed A m r hr,hs r y]
    have horig (z : V) : A z (m x) = A z r := (hs z (m x)).trans ((ht z).trans (hs r z))
    have hyagree : flip A m y (m x) = flip A m y r := by
      rw [hymate,hyrep,horig y]
    have hxagree : flip A m x (m x) = flip A m x r :=
      (hnew (m x)).trans (hyagree.trans (hnew r).symm)
    rw [hxmate,hxrep,← horig x] at hxagree
    cases h : A x (m x) <;> simp [h] at hxagree

theorem matching_repair (A : V → V → Bool) (m : V → V)
    (hs : ∀ x y, A x y = A y x) (hd : ∀ x, A x x = false)
    (hinv : ∀ x, m (m x) = x)
    (hfixed : ∀ x y, m x = x → m y = y → Twin A x y → x = y)
    (hcross : ∀ x, m x ≠ x → ¬ Twin A x (m x) →
      ∃ r, m r = r ∧ r ≠ m x ∧ Twin A (m x) r) :
    ∀ x y, Twin (flip A m) x y → x = y := by
  intro x y ht
  have unique_moved : ∀ a b, m a ≠ a → Twin (flip A m) a b → b = a := by
    intro a b hm hab
    by_cases hi : Twin A a (m a)
    · exact internal_unique A m hs hd hinv a hm hi b hab
    · obtain ⟨r,hr,hrm,hrt⟩ := hcross a hm hi
      exact cross_unique A m hs hinv a r hm hr hrm hrt b hab
  by_cases hx : m x = x
  · by_cases hy : m y = y
    · apply hfixed x y hx hy
      intro z
      simpa [flip_fixed A m x hx z,flip_fixed A m y hy z] using ht z
    · exact unique_moved y x hy (fun z => (ht z).symm)
  · exact (unique_moved x y hx ht).symm

#print axioms matching_repair
#print axioms flip_symm
#print axioms flip_diag

end Agent25
