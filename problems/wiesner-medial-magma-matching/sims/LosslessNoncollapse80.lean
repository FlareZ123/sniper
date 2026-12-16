import Std

namespace LosslessNoncollapse80

abbrev Ext (S : Type) (t : Nat) := Sum S (Option (Fin t))

def special {S : Type} {t : Nat} : Ext S t := Sum.inr none

def marked {S : Type} {t : Nat} : Ext S t → Bool
  | .inr none => true
  | _ => false

def image {S : Type} {t : Nat} (B : S → Prop) : Ext S t → Prop
  | .inl x => B x
  | .inr _ => True

variable {S : Type} {t : Nat} (op : S → S → S)
  (B : S → Prop) [DecidablePred B] (c : S) (f : S → Fin t)

def padding : Ext S t → Ext S t → Ext S t
  | .inl x, .inl y => .inl (op x y)
  | .inl x, .inr none => if B x then .inl c else .inr (some (f x))
  | .inr none, .inl x => if B x then .inl c else .inr (some (f x))
  | .inl x, .inr (some i) => if B x then .inl c else .inr (some i)
  | .inr (some i), .inl x => if B x then .inl c else .inr (some i)
  | .inr none, .inr none => special
  | .inr _, .inr _ => .inl c

theorem padding_comm (hcomm : ∀ x y, op x y = op y x)
    (x y : Ext S t) : padding op B c f x y = padding op B c f y x := by
  cases x with
  | inl x => cases y with
    | inl y => simp [padding, hcomm]
    | inr y => cases y <;> rfl
  | inr x => cases x <;> cases y <;> try rfl
             all_goals rename_i y; cases y <;> rfl

theorem marked_padding (x y : Ext S t) :
    marked (padding op B c f x y) = (marked x && marked y) := by
  cases x with
  | inl x => cases y with
    | inl y => rfl
    | inr y => cases y <;> by_cases hx : B x <;> simp [padding, marked, hx]
  | inr x => cases x with
    | none => cases y with
      | inl y => by_cases hy : B y <;> simp [padding, marked, hy]
      | inr y => cases y <;> rfl
    | some i => cases y with
      | inl y => by_cases hy : B y <;> simp [padding, marked, hy]
      | inr y => cases y <;> rfl

theorem output_image (hc : B c) (hop : ∀ x y, B (op x y))
    (x y : Ext S t) : image B (padding op B c f x y) := by
  cases x with
  | inl x => cases y with
    | inl y => exact hop x y
    | inr y => cases y <;> simp only [padding] <;> split <;> simp [image, hc]
  | inr x => cases x with
    | none => cases y with
      | inl y => simp only [padding]; split <;> simp [image, hc]
      | inr y => cases y <;> simp [padding, image, special, hc]
    | some i => cases y with
      | inl y => simp only [padding]; split <;> simp [image, hc]
      | inr y => cases y <;> simp [padding, image, hc]

theorem inner_formula (hcollapse : ∀ x y, B x → B y → op x y = c)
    (x y : Ext S t) (hx : image B x) (hy : image B y) :
    padding op B c f x y = (if marked x && marked y then special else .inl c) := by
  cases x with
  | inl x => cases y with
    | inl y => simp [padding, marked, hcollapse x y hx hy]
    | inr y => cases y <;> simp [padding, marked, show B x from hx]
  | inr x => cases x with
    | none => cases y with
      | inl y => simp [padding, marked, show B y from hy]
      | inr y => cases y <;> rfl
    | some i => cases y with
      | inl y => simp [padding, marked, show B y from hy]
      | inr y => cases y <;> rfl

theorem padding_medial (hc : B c) (hop : ∀ x y, B (op x y))
    (hcollapse : ∀ x y, B x → B y → op x y = c)
    (x y z w : Ext S t) :
    padding op B c f (padding op B c f x y) (padding op B c f z w) =
      padding op B c f (padding op B c f x z) (padding op B c f y w) := by
  rw [inner_formula op B c f hcollapse _ _ (output_image op B c f hc hop x y) (output_image op B c f hc hop z w),
      inner_formula op B c f hcollapse _ _ (output_image op B c f hc hop x z) (output_image op B c f hc hop y w)]
  simp only [marked_padding]
  cases marked x <;> cases marked y <;> cases marked z <;> cases marked w <;> rfl

theorem padding_exact_image (hc : B c) (hop : ∀ x y, B (op x y))
    (hexact : ∀ x, B x → ∃ y z, op y z = x) (a : S) (ha : ¬B a)
    (x : Ext S t) :
    image B x ↔ ∃ y z, padding op B c f y z = x := by
  constructor
  · intro hx
    cases x with
    | inl x =>
      obtain ⟨y,z,h⟩ := hexact x hx
      exact ⟨.inl y,.inl z,by simp [padding,h]⟩
    | inr x => cases x with
      | none => exact ⟨special,special,rfl⟩
      | some i => exact ⟨.inl a,.inr (some i),by simp [padding,ha]⟩
  · rintro ⟨y,z,rfl⟩
    exact output_image op B c f hc hop y z

theorem stable_core (hc : B c) (hcollapse : ∀ x y, B x → B y → op x y = c) :
    padding op B c f (.inl c) (.inl c) = .inl c ∧
    padding op B c f special special = special ∧
    padding op B c f (.inl c) special = .inl c ∧
    (special : Ext S t) ≠ .inl c := by
  exact ⟨by simp [padding,hcollapse c c hc hc], rfl, by simp [padding,special,hc], by simp [special]⟩

-- The only possible overlap contributions of the added rows reduce to these bounds.
theorem uniform_overhead (R m t q : Nat) (hm : m ≤ R) (ht : 2 ≤ t) :
    R+t+1 ≤ R+max (2*t+1) (t+q) ∧
    m+t+1 ≤ R+max (2*t+1) (t+q) ∧
    m+t+3 ≤ R+max (2*t+1) (t+q) ∧
    m+2*t+1 ≤ R+max (2*t+1) (t+q) ∧
    m+t+q ≤ R+max (2*t+1) (t+q) := by omega

-- For t ≥ sqrt(a) in the integral sense, the balanced largest part is at most t.
theorem square_padding (t q R : Nat) (hq : q ≤ t) :
    R+max (2*t+1) (t+q) ≤ R+2*t+1 := by omega

theorem strict_uniform_overhead (R m t q : Nat) (hm : m ≤ R) (ht : 2 ≤ t) :
    R+t+1 ≤ R+max (2*t+3) (t+1+q) ∧
    m+t+1 ≤ R+max (2*t+3) (t+1+q) ∧
    m+t+2 ≤ R+max (2*t+3) (t+1+q) ∧
    m+t+3 ≤ R+max (2*t+3) (t+1+q) ∧
    m+2*t+3 ≤ R+max (2*t+3) (t+1+q) ∧
    m+t+1+q ≤ R+max (2*t+3) (t+1+q) := by omega

theorem strict_square_padding (t q R : Nat) (hq : q ≤ t) :
    R+max (2*t+3) (t+1+q) ≤ R+2*t+3 := by omega

section Strict

variable [DecidableEq S] (a0 d : S)

def seed : Ext S t → Bool
  | .inl x => decide (x = a0)
  | .inr _ => false

def strictPadding : Ext S t → Ext S t → Ext S t
  | .inl x, .inl y => if x = a0 ∧ y = a0 then special else .inl (op x y)
  | .inl x, .inr none => if B x then .inl c else if x = a0 then .inl (op a0 a0) else .inr (some (f x))
  | .inr none, .inl x => if B x then .inl c else if x = a0 then .inl (op a0 a0) else .inr (some (f x))
  | .inl x, .inr (some i) => if B x then .inl c else .inr (some i)
  | .inr (some i), .inl x => if B x then .inl c else .inr (some i)
  | .inr none, .inr none => .inl d
  | .inr _, .inr _ => .inl c

theorem strict_comm (hcomm : ∀ x y, op x y = op y x)
    (x y : Ext S t) : strictPadding op B c f a0 d x y = strictPadding op B c f a0 d y x := by
  cases x with
  | inl x => cases y with
    | inl y => simp [strictPadding, and_comm, hcomm]
    | inr y => cases y <;> rfl
  | inr x => cases x <;> cases y <;> try rfl
             all_goals rename_i y; cases y <;> rfl

theorem strict_marked (x y : Ext S t) :
    marked (strictPadding op B c f a0 d x y) = (seed a0 x && seed a0 y) := by
  cases x with
  | inl x => cases y with
    | inl y => by_cases hx : x = a0 <;> by_cases hy : y = a0 <;> simp [strictPadding, marked, seed, special, hx, hy]
    | inr y => cases y <;> by_cases hx : B x <;> by_cases ha : x = a0 <;> simp_all [strictPadding, marked, seed]
  | inr x => cases x with
    | none => cases y with
      | inl y => by_cases hy : B y <;> by_cases ha : y = a0 <;> simp_all [strictPadding, marked, seed]
      | inr y => cases y <;> rfl
    | some i => cases y with
      | inl y => by_cases hy : B y <;> simp [strictPadding, marked, seed, hy]
      | inr y => cases y <;> rfl

theorem strict_output_image (hc : B c) (hd : B d) (hop : ∀ x y, B (op x y))
    (x y : Ext S t) : image B (strictPadding op B c f a0 d x y) := by
  cases x with
  | inl x => cases y with
    | inl y => by_cases hx : x = a0 ∧ y = a0 <;> simp [strictPadding, image, special, hx, hop]
    | inr y => cases y <;> by_cases hx : B x <;> by_cases ha : x = a0 <;> simp_all [strictPadding, image]
  | inr x => cases x with
    | none => cases y with
      | inl y => by_cases hy : B y <;> by_cases ha : y = a0 <;> simp_all [strictPadding, image]
      | inr y => cases y <;> simp [strictPadding, image, hc, hd]
    | some i => cases y with
      | inl y => by_cases hy : B y <;> simp [strictPadding, image, hy, hc]
      | inr y => cases y <;> simp [strictPadding, image, hc]

theorem strict_inner_formula (ha0 : ¬B a0) (hcollapse : ∀ x y, B x → B y → op x y = c)
    (x y : Ext S t) (hx : image B x) (hy : image B y) :
    strictPadding op B c f a0 d x y = (if marked x && marked y then .inl d else .inl c) := by
  cases x with
  | inl x => cases y with
    | inl y =>
      have hn : x ≠ a0 := fun h => ha0 (h ▸ hx)
      simp [strictPadding, marked, hn, hcollapse x y hx hy]
    | inr y => cases y <;> simp [strictPadding, marked, show B x from hx]
  | inr x => cases x with
    | none => cases y with
      | inl y => simp [strictPadding, marked, show B y from hy]
      | inr y => cases y <;> rfl
    | some i => cases y with
      | inl y => simp [strictPadding, marked, show B y from hy]
      | inr y => cases y <;> rfl

theorem strict_medial (ha0 : ¬B a0) (hc : B c) (hd : B d) (hop : ∀ x y, B (op x y))
    (hcollapse : ∀ x y, B x → B y → op x y = c)
    (x y z w : Ext S t) :
    strictPadding op B c f a0 d (strictPadding op B c f a0 d x y) (strictPadding op B c f a0 d z w) =
      strictPadding op B c f a0 d (strictPadding op B c f a0 d x z) (strictPadding op B c f a0 d y w) := by
  rw [strict_inner_formula op B c f a0 d ha0 hcollapse _ _ (strict_output_image op B c f a0 d hc hd hop x y) (strict_output_image op B c f a0 d hc hd hop z w),
      strict_inner_formula op B c f a0 d ha0 hcollapse _ _ (strict_output_image op B c f a0 d hc hd hop x z) (strict_output_image op B c f a0 d hc hd hop y w)]
  simp only [strict_marked]
  cases seed a0 x <;> cases seed a0 y <;> cases seed a0 z <;> cases seed a0 w <;> rfl

theorem strict_exact_image (ha0 : ¬B a0) (hc : B c) (hd : B d) (hop : ∀ x y, B (op x y))
    (hexact : ∀ x, B x → ∃ y z, op y z = x) (x : Ext S t) :
    image B x ↔ ∃ y z, strictPadding op B c f a0 d y z = x := by
  constructor
  · intro hx
    cases x with
    | inl x =>
      obtain ⟨y,z,h⟩ := hexact x hx
      by_cases hh : y = a0 ∧ z = a0
      · have hy : y = a0 := hh.1
        have hz : z = a0 := hh.2
        subst y
        subst z
        exact ⟨.inl a0,special,by simp [strictPadding,special,ha0,h]⟩
      · exact ⟨.inl y,.inl z,by simp [strictPadding,hh,h]⟩
    | inr x => cases x with
      | none => exact ⟨.inl a0,.inl a0,by simp [strictPadding,special]⟩
      | some i => exact ⟨.inl a0,.inr (some i),by simp [strictPadding,ha0]⟩
  · rintro ⟨y,z,rfl⟩
    exact strict_output_image op B c f a0 d hc hd hop y z

theorem strict_core (ha0 : ¬B a0) (hc : B c) (hd : B d) (hcd : c ≠ d)
    (hcollapse : ∀ x y, B x → B y → op x y = c) :
    strictPadding op B c f a0 d special special = .inl d ∧
    strictPadding op B c f a0 d (.inl c) (.inl c) = .inl c ∧
    strictPadding op B c f a0 d (.inl c) (.inl d) = .inl c ∧
    strictPadding op B c f a0 d (.inl d) (.inl d) = .inl c ∧
    (Sum.inl c : Ext S t) ≠ .inl d := by
  have hca : c ≠ a0 := fun h => ha0 (h ▸ hc)
  have hda : d ≠ a0 := fun h => ha0 (h ▸ hd)
  simp [strictPadding,special,hca,hda,hcollapse c c hc hc,hcollapse c d hc hd,hcollapse d d hd hd,hcd]

end Strict

#print axioms padding_comm
#print axioms marked_padding
#print axioms output_image
#print axioms inner_formula
#print axioms padding_medial
#print axioms padding_exact_image
#print axioms stable_core
#print axioms uniform_overhead
#print axioms square_padding
#print axioms strict_uniform_overhead
#print axioms strict_square_padding
#print axioms strict_comm
#print axioms strict_marked
#print axioms strict_output_image
#print axioms strict_inner_formula
#print axioms strict_medial
#print axioms strict_exact_image
#print axioms strict_core

end LosslessNoncollapse80
