import Std

/-! Supporting exact combinatorics for the multi-separator theorem.
The automata realizations, polynomial-growth reduction and moment-cone
application are proved in the accompanying manuscript, not asserted here. -/
namespace CommutativeTransfer76

structure Interval where
  lo : Nat
  hi : Nat
  deriving DecidableEq, Repr

def Contains (a : Interval) (x : Nat) : Prop := a.lo ≤ x ∧ x < a.hi

def Subinterval (a b : Interval) : Prop := b.lo ≤ a.lo ∧ a.hi ≤ b.hi

def Disjoint (a b : Interval) : Prop := a.hi ≤ b.lo ∨ b.hi ≤ a.lo

-- A selected block from another partition crosses exactly one boundary.
theorem crossing_sides {a b : Interval} {x : Nat}
    (ha : Contains a x) (hb : Contains b x)
    (hab : ¬ Subinterval a b) (hba : ¬ Subinterval b a) :
    (b.lo < a.lo ∧ a.lo < b.hi ∧ b.hi < a.hi) ∨
    (a.lo < b.lo ∧ b.lo < a.hi ∧ a.hi < b.hi) := by
  unfold Contains at ha hb
  unfold Subinterval at hab hba
  omega

-- Two distinct left-crossing blocks cannot be disjoint; they share a.lo.
theorem left_crossing_not_disjoint {a b c : Interval} {x y : Nat}
    (hx : Contains a x) (hy : Contains a y)
    (hbx : Contains b x) (hcy : Contains c y)
    (hb : b.lo < a.lo) (hc : c.lo < a.lo) : ¬ Disjoint b c := by
  unfold Contains at hx hy hbx hcy
  unfold Disjoint
  omega

-- Analogous right-side uniqueness, using the common last position of a.
theorem right_crossing_not_disjoint {a b c : Interval} {x y : Nat}
    (hx : Contains a x) (hy : Contains a y)
    (hbx : Contains b x) (hcy : Contains c y)
    (hb : a.hi < b.hi) (hc : a.hi < c.hi) : ¬ Disjoint b c := by
  unfold Contains at hx hy hbx hcy
  unfold Disjoint
  omega

-- Exact finite tag collision criterion within an inclusion-maximal interval.
-- F models the selected blocks of one competing partition.
def Shares (_a : Interval) (F : Interval → Prop) (x y : Nat) : Prop :=
  ∃ b, F b ∧ Contains b x ∧ Contains b y

def SameSide (a : Interval) (F : Interval → Prop) (x y : Nat) : Prop :=
  ∃ b c, F b ∧ F c ∧ Contains b x ∧ Contains c y ∧
    ((b.lo < a.lo ∧ c.lo < a.lo) ∨ (a.hi < b.hi ∧ a.hi < c.hi))

theorem overlap_tags_exact (a : Interval) (F : Interval → Prop) (x y : Nat)
    (hx : Contains a x) (hy : Contains a y)
    (hcross : ∀ b, F b → ¬ Subinterval a b ∧ ¬ Subinterval b a)
    (hpartition : ∀ b c, F b → F c → b ≠ c → Disjoint b c) :
    Shares a F x y ↔ SameSide a F x y := by
  constructor
  · rintro ⟨b, hb, hbx, hby⟩
    obtain ⟨hab,hba⟩ := hcross b hb
    rcases crossing_sides hx hbx hab hba with h | h
    · exact ⟨b,b,hb,hb,hbx,hby,Or.inl ⟨h.1,h.1⟩⟩
    · exact ⟨b,b,hb,hb,hbx,hby,Or.inr ⟨h.2.2,h.2.2⟩⟩
  · rintro ⟨b,c,hb,hc,hbx,hcy,hside⟩
    by_cases he : b = c
    · subst c; exact ⟨b,hb,hbx,hcy⟩
    · have hd := hpartition b c hb hc he
      rcases hside with ⟨hl,hr⟩ | ⟨hl,hr⟩
      · exact False.elim (left_crossing_not_disjoint hx hy hbx hcy hl hr hd)
      · exact False.elim (right_crossing_not_disjoint hx hy hbx hcy hl hr hd)

-- Arbitrary buffer exponents give a direct eventual-constant subsequence,
-- not merely a comparison at equal exponents. The polynomial interpolation
-- step from an arithmetic subsequence to its residue polynomial is in prose.
theorem anchored_subsequence_constant {α : Type} (f : Nat → α) (L : Nat)
    (h : ∀ r k, L ≤ r → L ≤ k → f r = f (r+k+1)) :
    ∀ r s, L ≤ r → L ≤ s → f r = f s := by
  intro r s hr hs
  have h1 := h r (s+L) hr (by omega)
  have h2 := h s (r+L) hs (by omega)
  have he : r+(s+L)+1 = s+(r+L)+1 := by omega
  rw [he] at h1
  exact h1.trans h2.symm

-- A finite capped-count congruence: exact below n, residue at/above n.
def CapEq (n p a b : Nat) : Prop :=
  (a = b ∧ a < n) ∨ (n ≤ a ∧ n ≤ b ∧ a % p = b % p)

theorem cap_eq_support {n p a b : Nat} (hn : 0 < n)
    (h : CapEq n p a b) : (a = 0 ↔ b = 0) := by
  unfold CapEq at h
  omega

theorem cap_eq_residue {n p a b : Nat} (h : CapEq n p a b) :
    a % p = b % p := by
  rcases h with ⟨rfl,_⟩ | ⟨_,_,h⟩
  · rfl
  · exact h

theorem cap_eq_add {n p a b c d : Nat}
    (h₁ : CapEq n p a b) (h₂ : CapEq n p c d) :
    CapEq n p (a+c) (b+d) := by
  have hr₁ := cap_eq_residue h₁
  have hr₂ := cap_eq_residue h₂
  have hr : (a+c)%p=(b+d)%p := by
    rw [Nat.add_mod, Nat.add_mod b d, hr₁, hr₂]
  unfold CapEq at h₁ h₂ ⊢
  rcases h₁ with ⟨rfl,ha⟩ | ⟨ha,hb,_⟩ <;>
    rcases h₂ with ⟨rfl,hc⟩ | ⟨hc,hd,_⟩
  · by_cases h : a+c<n
    · exact Or.inl ⟨rfl,h⟩
    · exact Or.inr ⟨by omega,by omega,rfl⟩
  · exact Or.inr ⟨by omega,by omega,hr⟩
  · exact Or.inr ⟨by omega,by omega,hr⟩
  · exact Or.inr ⟨by omega,by omega,hr⟩

-- The first positive-low coordinate is unique. This validates the residual
-- allocation to one separator family, regardless of other coordinates.
theorem first_low_unique (low : Nat → Prop) (a b : Nat)
    (ha : low a) (hb : low b)
    (hma : ∀ i, i < a → ¬ low i)
    (hmb : ∀ i, i < b → ¬ low i) : a = b := by
  by_cases hab : a < b
  · exact False.elim (hmb a hab ha)
  · by_cases hba : b < a
    · exact False.elim (hma b hba hb)
    · omega

-- Fixed-sum curvature for the CFP obstruction, using integer arithmetic.
theorem positive_curvature (a b c h k : Int) (ha : 0 < a) (hh : 0 < h) :
    let Q := fun x => a*x*x + b*x + c
    0 < Q (k+2*h) + Q k - 2*Q (k+h) := by
  dsimp
  have hh2 : 0 < h*h := Int.mul_pos hh hh
  have hp : 0 < a*(h*h) := Int.mul_pos ha hh2
  -- A direct distributive expansion is normalized by `simp`/`omega`
  -- after the ring identity is isolated below.
  have eq : a*(k+2*h)*(k+2*h)+b*(k+2*h)+c + (a*k*k+b*k+c) -
      2*(a*(k+h)*(k+h)+b*(k+h)+c) = 2*(a*(h*h)) := by
    grind
  rw [eq]
  omega

#print axioms crossing_sides
#print axioms left_crossing_not_disjoint
#print axioms right_crossing_not_disjoint
#print axioms overlap_tags_exact
#print axioms anchored_subsequence_constant
#print axioms cap_eq_support
#print axioms cap_eq_residue
#print axioms cap_eq_add
#print axioms first_low_unique
#print axioms positive_curvature
end CommutativeTransfer76
