import Std

namespace DaviesIsolatedTriple10

/-- Hall's count after at most three deleted incidences. -/
theorem hall_count (s n e lost : Nat) (hs : 2 ≤ s) (hl : lost ≤ 3)
    (he : 3*s ≤ e+lost) (hc : e ≤ 2*n) : s ≤ n := by omega

theorem singleton_isolation (e lost : Nat) (he : 3 ≤ e+lost) (hl : lost < 3) : 0 < e := by omega

abbrev Pattern := Fin 3

/-- A pattern k means k is the singleton label; the other two labels agree.
    A direct conflict can only involve two pair-block variables, and such
    conflicts are a matching. A Hall isolation can only occur when k is
    the sole triple-block variable. These are the only two obstructions. -/
def bad (direct iso : Pattern → Bool) (k : Pattern) : Bool := direct k || iso k

theorem bad_unique (pair direct iso : Pattern → Bool)
    (hd : ∀ i j, direct i = true → direct j = true → i = j)
    (hdt : ∀ i, direct i = true → ∀ j, j ≠ i → pair j = true)
    (hit : ∀ i, iso i = true → pair i = false ∧ ∀ j, j ≠ i → pair j = true) :
    ∀ i j, bad direct iso i = true → bad direct iso j = true → i = j := by
  intro i j hi hj
  simp [bad] at hi hj
  rcases hi with hi | hi <;> rcases hj with hj | hj
  · exact hd i j hi hj
  · by_cases h : i = j
    · exact h
    · have h1 := hdt i hi j (Ne.symm h)
      have h2 := (hit j hj).1
      simp_all
  · by_cases h : i = j
    · exact h
    · have h1 := hdt j hj i h
      have h2 := (hit i hi).1
      simp_all
  · by_cases h : i = j
    · exact h
    · have h1 := (hit j hj).2 i h
      have h2 := (hit i hi).1
      simp_all

theorem two_sided_pattern (left right : Pattern → Bool)
    (hl : ∀ i j, left i = true → left j = true → i = j)
    (hr : ∀ i j, right i = true → right j = true → i = j) :
    ∃ k, left k = false ∧ right k = false := by
  have other_false (f : Pattern → Bool)
      (hf : ∀ i j, f i = true → f j = true → i = j)
      (i j : Pattern) (hij : i ≠ j) (hi : f i = true) : f j = false := by
    cases hj : f j with
    | false => rfl
    | true => exact False.elim (hij (hf i j hi hj))
  by_cases hL : left 0 = true
  · have l1 := other_false left hl 0 1 (by decide) hL
    have l2 := other_false left hl 0 2 (by decide) hL
    by_cases hR : right 1 = true
    · exact ⟨2,l2,other_false right hr 1 2 (by decide) hR⟩
    · exact ⟨1,l1,by simpa using hR⟩
  · by_cases hR : right 0 = true
    · have r1 := other_false right hr 0 1 (by decide) hR
      have r2 := other_false right hr 0 2 (by decide) hR
      by_cases hL1 : left 1 = true
      · exact ⟨2,other_false left hl 1 2 (by decide) hL1,r2⟩
      · exact ⟨1,by simpa using hL1,r1⟩
    · exact ⟨0,by simpa using hL,by simpa using hR⟩

abbrev Color := Fin 3
abbrev Perm := Fin 6
abbrev Vec := BitVec 2

def value (c : Color) : Vec := BitVec.ofNat 2 (c.val+1)

def act (p : Perm) (c : Color) : Color :=
  match p.val with
  | 0 => c
  | 1 => if c = 0 then 1 else if c = 1 then 0 else 2
  | 2 => if c = 0 then 2 else if c = 2 then 0 else 1
  | 3 => if c = 1 then 2 else if c = 2 then 1 else 0
  | 4 => if c = 0 then 1 else if c = 1 then 2 else 0
  | _ => if c = 0 then 2 else if c = 2 then 1 else 0

def ext (p : Perm) (v : Vec) : Vec :=
  if v = 0 then 0 else if v = 1 then value (act p 0)
  else if v = 2 then value (act p 1) else value (act p 2)

theorem act_inj : ∀ (p : Perm) (a b : Color), act p a = act p b → a = b := by decide

theorem align_one : ∀ (a b : Color), ∃ p : Perm, act p a = b := by decide

theorem align_two : ∀ (a b c d : Color), a ≠ b → c ≠ d →
    ∃ p : Perm, act p a = c ∧ act p b = d := by decide

theorem ext_xor : ∀ (p : Perm) (a b : Vec), ext p (a ^^^ b) = ext p a ^^^ ext p b := by decide

theorem ext_value : ∀ (p : Perm) (a : Color), ext p (value a) = value (act p a) := by decide

theorem singleton_nonzero : ∀ (a : Color), value a ≠ 0 := by decide

theorem double_nonzero : ∀ (a b : Color), a ≠ b → value a ^^^ value b ≠ 0 := by decide

def tripleTuple (k : Pattern) (a b : Color) (i : Fin 3) : Color := if i = k then b else a

theorem triple_total : ∀ (k : Pattern) (a b : Color),
    value (tripleTuple k a b 0) ^^^ (value (tripleTuple k a b 1) ^^^ value (tripleTuple k a b 2)) = value b := by decide

inductive Shape where
  | one
  | two
  | three (k : Pattern)
  deriving DecidableEq

inductive Port where
  | one (a : Color)
  | two (a b : Color)
  | three (k : Pattern) (a b : Color)
  deriving DecidableEq

def Port.good : Port → Prop
  | .one _ => True
  | .two a b => a ≠ b
  | .three _ a b => a ≠ b

def Port.shape : Port → Shape
  | .one _ => .one
  | .two _ _ => .two
  | .three k _ _ => .three k

def Port.map (p : Perm) : Port → Port
  | .one a => .one (act p a)
  | .two a b => .two (act p a) (act p b)
  | .three k a b => .three k (act p a) (act p b)

def Port.total : Port → Vec
  | .one a => value a
  | .two a b => value a ^^^ value b
  | .three k a b => value (tripleTuple k a b 0) ^^^
      (value (tripleTuple k a b 1) ^^^ value (tripleTuple k a b 2))

theorem port_good_map (p : Perm) (q : Port) (h : q.good) : (q.map p).good := by
  cases q with
  | one a => trivial
  | two a b => exact fun he => h (act_inj p a b he)
  | three k a b => exact fun he => h (act_inj p a b he)

theorem port_shape_map (p : Perm) (q : Port) : (q.map p).shape = q.shape := by cases q <;> rfl

theorem port_nonzero (q : Port) (h : q.good) : q.total ≠ 0 := by
  cases q with
  | one a => exact singleton_nonzero a
  | two a b => exact double_nonzero a b h
  | three k a b =>
    change value (tripleTuple k a b 0) ^^^
      (value (tripleTuple k a b 1) ^^^ value (tripleTuple k a b 2)) ≠ 0
    rw [triple_total]
    exact singleton_nonzero b

theorem port_align (q r : Port) (hq : q.good) (hr : r.good) (hw : q.shape = r.shape) :
    ∃ p : Perm, q.map p = r := by
  cases q with
  | one a =>
    cases r with
    | one b =>
      obtain ⟨p,hp⟩ := align_one a b
      exact ⟨p, by simp [Port.map,hp]⟩
    | two b c => simp [Port.shape] at hw
    | three k b c => simp [Port.shape] at hw
  | two a b =>
    cases r with
    | one c => simp [Port.shape] at hw
    | two c d =>
      obtain ⟨p,hp,hp'⟩ := align_two a b c d hq hr
      exact ⟨p, by simp [Port.map,hp,hp']⟩
    | three k c d => simp [Port.shape] at hw
  | three k a b =>
    cases r with
    | one c => simp [Port.shape] at hw
    | two c d => simp [Port.shape] at hw
    | three l c d =>
      have hkl : k = l := by simpa [Port.shape] using hw
      subst l
      obtain ⟨p,hp,hp'⟩ := align_two a b c d hq hr
      exact ⟨p, by simp [Port.map,hp,hp']⟩

/-- The selected common triple pattern is part of shape, so the arbitrary
    finite-tree gluing remains valid, not just for bounded trees. -/
theorem tree_alignment (parent : Nat → Nat) (incoming outgoing : Nat → Port)
    (hp : ∀ i, i > 0 → parent i < i)
    (hi : ∀ i, (incoming i).good) (ho : ∀ i, (outgoing i).good)
    (hw : ∀ i, (incoming i).shape = (outgoing i).shape) :
    ∀ n : Nat, ∃ p : Nat → Perm,
      ∀ i, 0 < i → i < n → (incoming i).map (p i) = (outgoing i).map (p (parent i)) := by
  intro n
  induction n with
  | zero => exact ⟨fun _ => 0, by omega⟩
  | succ n ih =>
    obtain ⟨old,hold⟩ := ih
    by_cases hn : n = 0
    · exact ⟨old, by omega⟩
    have hpos : 0 < n := by omega
    obtain ⟨pn,hpn⟩ := port_align (incoming n) ((outgoing n).map (old (parent n)))
      (hi n) (port_good_map _ _ (ho n)) (by rw [port_shape_map, hw])
    let next : Nat → Perm := fun i => if i = n then pn else old i
    refine ⟨next, ?_⟩
    intro i hip hin
    by_cases he : i = n
    · subst i
      have hne : parent n ≠ n := by have := hp n hpos; omega
      simpa [next,hne] using hpn
    · have hlt : i < n := by omega
      have hne : parent i ≠ n := by have := hp i hip; omega
      simpa [next,he,hne] using hold i hip hlt

#print axioms hall_count
#print axioms singleton_isolation
#print axioms bad_unique
#print axioms two_sided_pattern
#print axioms triple_total
#print axioms ext_xor
#print axioms port_nonzero
#print axioms port_align
#print axioms tree_alignment

end DaviesIsolatedTriple10
