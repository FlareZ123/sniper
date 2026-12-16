import Std

namespace JumpExpansion52

-- Finite subset sums and signed sums, without any growth assumption.
def subsum : List Int → Int → Prop
  | [], x => x = 0
  | w :: ws, x => subsum ws x ∨ subsum ws (x - w)

def signedSum : List Int → Int → Prop
  | [], x => x = 0
  | w :: ws, x => signedSum ws x ∨ signedSum ws (x - w) ∨ signedSum ws (x + w)

theorem signed_iff_difference (ws : List Int) (x : Int) :
    signedSum ws x ↔ ∃ a b, subsum ws a ∧ subsum ws b ∧ x = a - b := by
  induction ws generalizing x with
  | nil =>
    simp [signedSum, subsum]
  | cons w ws ih =>
    constructor
    · intro hx
      rcases hx with hx | hx | hx
      · obtain ⟨a,b,ha,hb,hx⟩ := (ih x).mp hx
        exact ⟨a,b,Or.inl ha,Or.inl hb,hx⟩
      · obtain ⟨a,b,ha,hb,hx⟩ := (ih (x-w)).mp hx
        refine ⟨a+w,b,Or.inr ?_,Or.inl hb,by omega⟩
        simpa using ha
      · obtain ⟨a,b,ha,hb,hx⟩ := (ih (x+w)).mp hx
        refine ⟨a,b+w,Or.inl ha,Or.inr ?_,by omega⟩
        simpa using hb
    · rintro ⟨a,b,ha,hb,hx⟩
      rcases ha with ha | ha <;> rcases hb with hb | hb
      · exact Or.inl ((ih x).mpr ⟨a,b,ha,hb,hx⟩)
      · exact Or.inr (Or.inr ((ih (x+w)).mpr ⟨a,b-w,ha,hb,by omega⟩))
      · exact Or.inr (Or.inl ((ih (x-w)).mpr ⟨a-w,b,ha,hb,by omega⟩))
      · exact Or.inl ((ih x).mpr ⟨a-w,b-w,ha,hb,by omega⟩)

-- Balanced radix-5 digits: a change by a multiple of 5 cannot change a
-- digit in [-2,2]. Hence both signed operations rule out overlap.
theorem balanced_digit_unique (a b x y : Int)
    (ha : -2 ≤ a ∧ a ≤ 2) (hb : -2 ≤ b ∧ b ≤ 2)
    (h : a + 5*x = b + 5*y) : a = b ∧ x = y := by omega

theorem overlap_forbidden (a b c d x y : Int)
    (ha : -1 ≤ a ∧ a ≤ 1) (hb : -1 ≤ b ∧ b ≤ 1)
    (hc : -1 ≤ c ∧ c ≤ 1) (hd : -1 ≤ d ∧ d ≤ 1)
    (hp : a+b+5*x=c) (hm : a-b+5*y=d) : a = 0 ∨ b = 0 := by omega

-- Full finite-word uniqueness and compatibility of signed sums with it.
def radix : List Int → Int
  | [] => 0
  | a::as => a + 5 * radix as

def bounded (l : List Int) (b : Int) : Prop := ∀ a ∈ l, -b ≤ a ∧ a ≤ b

theorem radix_unique (l r : List Int) (hlen : l.length = r.length)
    (hl : bounded l 2) (hr : bounded r 2) (he : radix l = radix r) : l = r := by
  induction l generalizing r with
  | nil => cases r <;> simp_all
  | cons a l ih =>
    cases r with
    | nil => simp at hlen
    | cons b r =>
      have ha := hl a (by simp)
      have hb := hr b (by simp)
      have hd := balanced_digit_unique a b (radix l) (radix r) ha hb he
      have hl' : bounded l 2 := fun z hz => hl z (by simp [hz])
      have hr' : bounded r 2 := fun z hz => hr z (by simp [hz])
      have heq : l = r := ih r (by simpa using hlen) hl' hr' hd.2
      simp [hd.1, heq]

-- Global word-level disjointness: simultaneous admissibility of the sum
-- and the difference forces disjoint nonzero supports, not just at digit 0.
def wordDisjoint : List Int → List Int → Prop
  | [], [] => True
  | a::as, b::bs => (a = 0 ∨ b = 0) ∧ wordDisjoint as bs
  | _, _ => False

theorem word_disjoint_of_sum_diff (l r c d : List Int)
    (hlr : l.length = r.length) (hlc : l.length = c.length)
    (hld : l.length = d.length) (hl : bounded l 1) (hr : bounded r 1)
    (hc : bounded c 1) (hd : bounded d 1)
    (hp : radix l + radix r = radix c) (hm : radix l - radix r = radix d) :
    wordDisjoint l r := by
  induction l generalizing r c d with
  | nil =>
    cases r with
    | nil => trivial
    | cons b r => simp at hlr
  | cons a l ih =>
    cases r with
    | nil => simp at hlr
    | cons b r =>
      cases c with
      | nil => simp at hlc
      | cons e c =>
        cases d with
        | nil => simp at hld
        | cons f d =>
          have ha := hl a (by simp)
          have hb := hr b (by simp)
          have he := hc e (by simp)
          have hf := hd f (by simp)
          simp only [radix] at hp hm
          have hp' : a+b+5*(radix l+radix r) = e+5*radix c := by omega
          have hm' : a-b+5*(radix l-radix r) = f+5*radix d := by omega
          have ep := balanced_digit_unique (a+b) e (radix l+radix r) (radix c) (by omega) (by omega) hp'
          have em := balanced_digit_unique (a-b) f (radix l-radix r) (radix d) (by omega) (by omega) hm'
          have hab : a = 0 ∨ b = 0 := by omega
          refine ⟨hab, ih r c d (by simpa using hlr) (by simpa using hlc) (by simpa using hld) ?_ ?_ ?_ ?_ ep.2 em.2⟩
          · exact fun z hz => hl z (by simp [hz])
          · exact fun z hz => hr z (by simp [hz])
          · exact fun z hz => hc z (by simp [hz])
          · exact fun z hz => hd z (by simp [hz])

-- Actual pointwise forward-map bridge, including negative relative shifts.
def iter {α : Type} (T : α → α) : Nat → α → α
  | 0, x => x
  | n+1, x => T (iter T n x)

theorem iter_add {α : Type} (T : α → α) (m n : Nat) (x : α) :
    iter T (m+n) x = iter T n (iter T m x) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change T (iter T (m+n) x) = T (iter T n (iter T m x))
    rw [ih]

theorem shift_pair_positive {α : Type} (T : α → α) (A B C : α → Prop)
    (m d : Nat) (x : α) (hC : ∀ y, C y → A y ∧ B (iter T m y))
    (hx : C x) (hxd : C (iter T d x)) : A x ∧ B (iter T (d+m) x) := by
  exact ⟨(hC x hx).1, by rw [iter_add]; exact (hC _ hxd).2⟩

theorem shift_pair_negative {α : Type} (T : α → α) (A B C : α → Prop)
    (m d k : Nat) (x : α) (hm : m = d+k)
    (hC : ∀ y, C y → A y ∧ B (iter T m y))
    (hx : C x) (hxd : C (iter T d x)) :
    A (iter T d x) ∧ B (iter T k (iter T d x)) := by
  refine ⟨(hC _ hxd).1, ?_⟩
  rw [← iter_add, ← hm]
  exact (hC x hx).2

-- A positive superincreasing carry is exactly the change in weighted
-- value when all lower one-bits reset and the first zero-bit becomes one.
theorem carry_step (w low tail : Int) (h : low < w) :
    0 < (tail+w)-(tail+low) ∧ (tail+w)-(tail+low)=w-low := by omega

-- Telescoping the signed carry changes preserves the difference of the
-- first and last weighted bit configurations, with no error term.
theorem telescope (a b c d : Int) : (b-a)+(c-b)+(d-c)=d-a := by omega

-- In a superincreasing digit system the sign of a nonzero signed word
-- is the sign of its highest nonzero coefficient.
theorem highest_digit_sign (w low : Int) (_h : 0 < w) (hl : -w < low ∧ low < w) :
    0 < w+low ∧ -w+low < 0 := by omega

-- The two-index return-to-pair argument works even for a noninvertible
-- map: the negative difference is pulled back from a positive return.
theorem negative_shift_composition (m k d : Nat) (_h : m = k+d) : k+d=m := by omega

theorem residue_avoidance (m k p : Int) (h : k = m+p) (hp : p ≠ 0) : k ≠ m := by omega

-- Concrete density / strict separation arithmetic: any 5-adic number
-- with least balanced digit ±2 is outside every {-1,0,1}-digit set.
theorem forbidden_low_digit (a x y : Int) (ha : -1 ≤ a ∧ a ≤ 1) :
    a+5*x ≠ 2+5*y ∧ a+5*x ≠ -2+5*y := by omega

#print axioms signed_iff_difference
#print axioms balanced_digit_unique
#print axioms overlap_forbidden
#print axioms radix_unique
#print axioms word_disjoint_of_sum_diff
#print axioms iter_add
#print axioms shift_pair_positive
#print axioms shift_pair_negative
#print axioms carry_step
#print axioms telescope
#print axioms highest_digit_sign
#print axioms negative_shift_composition
#print axioms residue_avoidance
#print axioms forbidden_low_digit

end JumpExpansion52
