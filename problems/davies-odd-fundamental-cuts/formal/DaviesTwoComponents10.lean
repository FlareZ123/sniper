import Std

namespace DaviesTwoComponents10

abbrev Color := Fin 3
abbrev Perm := Fin 6
abbrev Vec := BitVec 2

def value (c : Color) : Vec := BitVec.ofNat 2 (c.val + 1)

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

theorem ext_value : ∀ (p : Perm) (a : Color), ext p (value a) = value (act p a) := by decide

theorem ext_xor : ∀ (p : Perm) (a b : Vec), ext p (a ^^^ b) = ext p a ^^^ ext p b := by decide

theorem ext_zero : ∀ (p : Perm) (a : Vec), ext p a = 0 ↔ a = 0 := by decide

theorem pair_zero : ∀ (a : Color), value a ^^^ value a = 0 := by decide

theorem triple_zero : ∀ (a b c : Color), a ≠ b → a ≠ c → b ≠ c →
    value a ^^^ (value b ^^^ value c) = 0 := by decide

theorem singleton_nonzero : ∀ (a : Color), value a ≠ 0 := by decide

theorem double_nonzero : ∀ (a b : Color), a ≠ b → value a ^^^ value b ≠ 0 := by decide

def sum : List Vec → Vec
  | [] => 0
  | a :: xs => a ^^^ sum xs

theorem sum_append (xs ys : List Vec) : sum (xs ++ ys) = sum xs ^^^ sum ys := by
  induction xs with
  | nil => simp [sum]
  | cons a xs ih => simp [sum, ih, BitVec.xor_assoc]

theorem sum_map_ext (p : Perm) (xs : List Vec) : sum (xs.map (ext p)) = ext p (sum xs) := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [sum, ih, ext_xor]

inductive Block where
  | pair (a b : Color)
  | triple (a b c : Color)

def Block.good : Block → Prop
  | .pair a b => a = b
  | .triple a b c => a ≠ b ∧ a ≠ c ∧ b ≠ c

def Block.values : Block → List Vec
  | .pair a b => [value a, value b]
  | .triple a b c => [value a, value b, value c]

theorem block_zero (b : Block) (h : b.good) : sum b.values = 0 := by
  cases b with
  | pair a b =>
    simp [Block.good] at h
    subst b
    simp [Block.values, sum]
  | triple a b c =>
    simp [Block.good] at h
    simpa [Block.values, sum] using triple_zero a b c h.1 h.2.1 h.2.2

theorem group_balance (bs : List Block) (h : ∀ b ∈ bs, b.good) :
    sum (bs.flatMap Block.values) = 0 := by
  induction bs with
  | nil => rfl
  | cons b bs ih =>
    have hb : b.good := h b (by simp)
    have ht : ∀ b ∈ bs, b.good := fun x hx => h x (by simp [hx])
    simp [List.flatMap_cons, sum_append, block_zero b hb, ih ht]

inductive Port where
  | one (a : Color)
  | two (a b : Color)
  deriving DecidableEq, Repr

def Port.good : Port → Prop
  | .one _ => True
  | .two a b => a ≠ b

def Port.width : Port → Nat
  | .one _ => 1
  | .two _ _ => 2

def Port.map (p : Perm) : Port → Port
  | .one a => .one (act p a)
  | .two a b => .two (act p a) (act p b)

def Port.total : Port → Vec
  | .one a => value a
  | .two a b => value a ^^^ value b

theorem port_good_map (p : Perm) (q : Port) (h : q.good) : (q.map p).good := by
  cases q with
  | one a => trivial
  | two a b => exact fun he => h (act_inj p a b he)

theorem port_width_map (p : Perm) (q : Port) : (q.map p).width = q.width := by cases q <;> rfl

theorem port_total_map (p : Perm) (q : Port) : (q.map p).total = ext p q.total := by
  cases q with
  | one a => exact (ext_value p a).symm
  | two a b => simp [Port.map, Port.total, ext_xor, ext_value]

theorem port_nonzero (q : Port) (h : q.good) : q.total ≠ 0 := by
  cases q with
  | one a => exact singleton_nonzero a
  | two a b => exact double_nonzero a b h

theorem port_align (q r : Port) (hq : q.good) (hr : r.good) (hw : q.width = r.width) :
    ∃ p : Perm, q.map p = r := by
  cases q with
  | one a =>
    cases r with
    | one b =>
      obtain ⟨p,hp⟩ := align_one a b
      exact ⟨p, by simp [Port.map,hp]⟩
    | two b c => simp [Port.width] at hw
  | two a b =>
    cases r with
    | one c => simp [Port.width] at hw
    | two c d =>
      obtain ⟨p,hp,hp'⟩ := align_two a b c d hq hr
      exact ⟨p, by simp [Port.map,hp,hp']⟩

-- A finite rooted tree numbered parent-before-child. incoming i is the
-- child's local pattern on its parent edge, outgoing i is the parent's local
-- pattern on the same edge, with the same fixed group order at both ends.
-- The root (0) has no parent-edge constraint. Local group balance can be
-- retained under every chosen permutation by sum_map_ext and ext_zero.
theorem tree_alignment (parent : Nat → Nat) (incoming outgoing : Nat → Port)
    (hp : ∀ i, i > 0 → parent i < i)
    (hi : ∀ i, (incoming i).good) (ho : ∀ i, (outgoing i).good)
    (hw : ∀ i, (incoming i).width = (outgoing i).width) :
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
      (hi n) (port_good_map _ _ (ho n)) (by rw [port_width_map, hw])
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

-- If all four colors occur evenly in a cut, XOR of their bit-vector labels
-- is zero. The statement below works with arbitrary finite cut lists and
-- literal color labels, not just local ports.
def count (c : Vec) (xs : List Vec) : Nat := xs.count c

def evenCounts (xs : List Vec) : Prop := ∀ c : Vec, count c xs % 2 = 0

-- A direct induction on cuts: sum equals the XOR of the four parity labels.
def parityLabel (c : Vec) (xs : List Vec) : Vec :=
  if count c xs % 2 = 1 then c else 0

def paritySum (xs : List Vec) : Vec :=
  parityLabel 0 xs ^^^ (parityLabel 1 xs ^^^ (parityLabel 2 xs ^^^ parityLabel 3 xs))

theorem parityLabel_cons (c a : Vec) (xs : List Vec) :
    parityLabel c (a :: xs) = (if a = c then c else 0) ^^^ parityLabel c xs := by
  by_cases h : a = c
  · subst a
    unfold parityLabel count
    simp only [List.count_cons_self]
    have hm : xs.count c % 2 = 0 ∨ xs.count c % 2 = 1 := by omega
    rcases hm with hm|hm
    · have h1 : (xs.count c + 1) % 2 = 1 := by omega
      simp [hm,h1]
    · have h0 : (xs.count c + 1) % 2 = 0 := by omega
      simp [hm,h0]
  · simp [parityLabel,count,h] <;> rfl

theorem four_labels (a : Vec) :
    (if a = 0 then 0 else 0) ^^^ ((if a = 1 then 1 else 0) ^^^
    ((if a = 2 then 2 else 0) ^^^ (if a = 3 then 3 else 0))) = a := by
  revert a
  decide

theorem sum_parity (xs : List Vec) : sum xs = paritySum xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    rw [sum, ih]
    unfold paritySum
    simp only [parityLabel_cons]
    calc
      a ^^^ (parityLabel 0 xs ^^^ (parityLabel 1 xs ^^^ (parityLabel 2 xs ^^^ parityLabel 3 xs))) =
          ((if a = 0 then 0 else 0) ^^^ ((if a = 1 then 1 else 0) ^^^
          ((if a = 2 then 2 else 0) ^^^ (if a = 3 then 3 else 0)))) ^^^
          (parityLabel 0 xs ^^^ (parityLabel 1 xs ^^^ (parityLabel 2 xs ^^^ parityLabel 3 xs))) :=
        congrArg (fun v => v ^^^ (parityLabel 0 xs ^^^ (parityLabel 1 xs ^^^
          (parityLabel 2 xs ^^^ parityLabel 3 xs)))) (four_labels a).symm
      _ = _ := by ac_rfl

theorem even_counts_zero (xs : List Vec) (h : evenCounts xs) : sum xs = 0 := by
  rw [sum_parity]
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  have h3 := h 3
  unfold paritySum parityLabel
  rw [h0,h1,h2,h3]
  decide

theorem nonzero_cut_odd (xs : List Vec) (h : sum xs ≠ 0) :
    ∃ c : Vec, count c xs % 2 = 1 := by
  by_cases hn : ∃ c : Vec, count c xs % 2 = 1
  · exact hn
  · exfalso
    apply h
    apply even_counts_zero
    intro c
    have hh : count c xs % 2 ≠ 1 := fun hc => hn ⟨c,hc⟩
    omega

#print axioms align_two
#print axioms ext_xor
#print axioms group_balance
#print axioms port_nonzero
#print axioms port_align
#print axioms tree_alignment
#print axioms sum_map_ext
#print axioms nonzero_cut_odd

end DaviesTwoComponents10
