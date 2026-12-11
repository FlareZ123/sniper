import Std

namespace BatalOrder16
abbrev V := Fin 16
abbrev Gamma := BitVec 4

def row (v : V) : BitVec 16 :=
  match v.val with
  | 0 => 0x9816
  | 1 => 0x46a1
  | 2 => 0x3309
  | 3 => 0x60b4
  | 4 => 0xa149
  | 5 => 0x4c4a
  | 6 => 0x0db0
  | 7 => 0x8a4a
  | 8 => 0x4654
  | 9 => 0x9186
  | 10 => 0x3162
  | 11 => 0x90e1
  | 12 => 0x2e05
  | 13 => 0x541c
  | 14 => 0xa12a
  | _ => 0x4a91

def allV : List V := [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]
def nbrs (v : V) : List V := allV.filter (fun w => (row v).getLsbD w.val)
def Adj (v w : V) : Prop := w ∈ nbrs v
instance (v w : V) : Decidable (Adj v w) := inferInstanceAs (Decidable (w ∈ nbrs v))

theorem simple_regular : (∀ v : V, ¬ Adj v v) ∧ (∀ v w : V, Adj v w ↔ Adj w v) ∧ (∀ v : V, (nbrs v).Nodup ∧ (nbrs v).length = 6) := by decide

def label (v : V) : Nat := v.val + 1

theorem ordinary_distance_magic :
  (∀ v : V, 1 ≤ label v ∧ label v ≤ 16) ∧
  (∀ v w : V, label v = label w → v = w) ∧
  (∀ t : Fin 16, ∃ v : V, label v = t.val + 1) ∧
  (∀ v : V, ((nbrs v).map label).sum = 51) := by decide

def bsum (x : V → Bool) (v : V) : Bool := (nbrs v).foldr (fun w a => x w ^^ a) false
def BMagic (x : V → Bool) : Prop := ∀ v : V, bsum x v = bsum x 0

def dotList (m : BitVec 16) (x : V → Bool) (l : List V) : Bool :=
  l.foldr (fun w a => ((m.getLsbD w.val && x w) ^^ a)) false

def dot (m : BitVec 16) (x : V → Bool) : Bool := dotList m x allV

private theorem xor_distribute : ∀ a b c d e : Bool,
    (((a ^^ b) && c) ^^ (d ^^ e)) = (((a && c) ^^ d) ^^ ((b && c) ^^ e)) := by decide

theorem dotList_xor (a b : BitVec 16) (x : V → Bool) (l : List V) :
    dotList (a ^^^ b) x l = (dotList a x l ^^ dotList b x l) := by
  induction l with
  | nil => rfl
  | cons w l ih =>
    change (((a ^^^ b).getLsbD w.val && x w) ^^ dotList (a ^^^ b) x l) =
      (((a.getLsbD w.val && x w) ^^ dotList a x l) ^^ ((b.getLsbD w.val && x w) ^^ dotList b x l))
    rw [BitVec.getLsbD_xor, ih, xor_distribute]

theorem dot_zero (x : V → Bool) : dot 0 x = false := by
  have hz : ∀ l : List V, dotList 0 x l = false := by
    intro l
    induction l with
    | nil => rfl
    | cons w l ih =>
      change (((0 : BitVec 16).getLsbD w.val && x w) ^^ dotList 0 x l) = false
      simp
      exact ih
  exact hz allV

theorem dotList_filter (m : BitVec 16) (x : V → Bool) (l : List V) :
  dotList m x l = (l.filter (fun w => m.getLsbD w.val)).foldr (fun w a => x w ^^ a) false := by
  induction l with
  | nil => rfl
  | cons w l ih =>
    change ((m.getLsbD w.val && x w) ^^ dotList m x l) =
      ((w :: l).filter (fun w => m.getLsbD w.val)).foldr (fun w a => x w ^^ a) false
    cases h : m.getLsbD w.val
    · simp only [h, Bool.false_and, Bool.false_xor, List.filter_cons, Bool.false_eq_true, ite_false, ih]
    · simp only [h, Bool.true_and, List.filter_cons, ite_true, List.foldr_cons, ih]

theorem dot_row (x : V → Bool) (v : V) : dot (row v) x = bsum x v := dotList_filter _ _ _

def diff (v : V) : BitVec 16 := row v ^^^ row 0

theorem diff_zero (x : V → Bool) (h : BMagic x) (v : V) : dot (diff v) x = false := by
  unfold diff dot
  rw [dotList_xor]
  change (dot (row v) x ^^ dot (row 0) x) = false
  rw [dot_row, dot_row, h v, Bool.xor_self]

def mix (l : List V) : BitVec 16 := l.foldr (fun v a => diff v ^^^ a) 0

theorem mix_zero (x : V → Bool) (h : BMagic x) (l : List V) : dot (mix l) x = false := by
  induction l with
  | nil => exact dot_zero x
  | cons v l ih =>
    change dot (diff v ^^^ mix l) x = false
    unfold dot at *
    rw [dotList_xor, ih]
    exact Bool.xor_false _ |>.trans (diff_zero x h v)

-- These 13 independent rows are literal XORs of original row differences.
def cert (j : Fin 13) : List V :=
  match j.val with
  | 0 => [1,3,5,8,13]
  | 1 => [1,3,4,5,6,7,9,10,13]
  | 2 => [3,5,7,8,9,10]
  | 3 => [2,4,8,13]
  | 4 => [3,5,9,10,13]
  | 5 => [2,3,7,8,9,12]
  | 6 => [1,3,4,5,6,7,8,11,12,13]
  | 7 => [1,2,3,4,6,7,8,9,11,13]
  | 8 => [1,2,3,13]
  | 9 => [1,2,4,5,7,11]
  | 10 => [1,2,4,11]
  | 11 => [3,4,5,6,7,8,9,10,11,13]
  | _ => [3,4,6,8,12,13]

def rmask (j : Fin 13) : BitVec 16 :=
  match j.val with
  | 0 => 0xe001
  | 1 => 0x2002
  | 2 => 0x4004
  | 3 => 0x8008
  | 4 => 0x4010
  | 5 => 0x2020
  | 6 => 0xe040
  | 7 => 0x2080
  | 8 => 0x4100
  | 9 => 0x8200
  | 10 => 0x4400
  | 11 => 0x2800
  | _ => 0xf000

theorem cert_eq : ∀ j : Fin 13, mix (cert j) = rmask j := by decide

theorem pivot_zero (x : V → Bool) (h : BMagic x) (j : Fin 13) : dot (rmask j) x = false := by
  rw [← cert_eq j]
  exact mix_zero x h (cert j)

private theorem eq_of_xor_zero : ∀ a b : Bool, (a ^^ b) = false → a = b := by decide

def coeff (v : V) : Bool × Bool × Bool :=
  match v.val with
  | 0 => (true,true,true)
  | 1 => (true,false,false)
  | 2 => (false,true,false)
  | 3 => (false,false,true)
  | 4 => (false,true,false)
  | 5 => (true,false,false)
  | 6 => (true,true,true)
  | 7 => (true,false,false)
  | 8 => (false,true,false)
  | 9 => (false,false,true)
  | 10 => (false,true,false)
  | 11 => (true,false,false)
  | 12 => (true,true,true)
  | 13 => (true,false,false)
  | 14 => (false,true,false)
  | _ => (false,false,true)

def linBool (a b c : Bool) (s t u : Bool) : Bool := (s && a) ^^ ((t && b) ^^ (u && c))

theorem binary_representation (x : V → Bool) (h : BMagic x) :
    ∀ v, x v = linBool (x 13) (x 14) (x 15) (coeff v).1 (coeff v).2.1 (coeff v).2.2 := by
  intro v
  have hv : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 ∨ v = 11 ∨ v = 12 ∨ v = 13 ∨ v = 14 ∨ v = 15 := (by decide : ∀ v : V, v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨ v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 ∨ v = 11 ∨ v = 12 ∨ v = 13 ∨ v = 14 ∨ v = 15) v
  rcases hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change x 0 = linBool (x 13) (x 14) (x 15) true true true
    have hp := pivot_zero x h 0
    rw [dot, dotList_filter] at hp
    change (x 0 ^^ (x 13 ^^ (x 14 ^^ (x 15 ^^ false)))) = false at hp
    apply eq_of_xor_zero
    simpa [linBool] using hp
  · change x 1 = linBool (x 13) (x 14) (x 15) true false false
    have hp := pivot_zero x h 1
    rw [dot, dotList_filter] at hp
    change (x 1 ^^ (x 13 ^^ false)) = false at hp
    apply eq_of_xor_zero
    simpa [linBool] using hp
  · change x 2 = linBool (x 13) (x 14) (x 15) false true false
    have hp := pivot_zero x h 2
    rw [dot, dotList_filter] at hp
    change (x 2 ^^ (x 14 ^^ false)) = false at hp
    apply eq_of_xor_zero
    simpa [linBool] using hp
  · change x 3 = linBool (x 13) (x 14) (x 15) false false true
    have hp := pivot_zero x h 3
    rw [dot, dotList_filter] at hp
    change (x 3 ^^ (x 15 ^^ false)) = false at hp
    apply eq_of_xor_zero
    simpa [linBool] using hp
  · change x 4 = linBool (x 13) (x 14) (x 15) false true false
    have hp := pivot_zero x h 4
    rw [dot, dotList_filter] at hp
    change (x 4 ^^ (x 14 ^^ false)) = false at hp
    apply eq_of_xor_zero
    simpa [linBool] using hp
  · change x 5 = linBool (x 13) (x 14) (x 15) true false false
    have hp := pivot_zero x h 5
    rw [dot, dotList_filter] at hp
    change (x 5 ^^ (x 13 ^^ false)) = false at hp
    apply eq_of_xor_zero
    simpa [linBool] using hp
  · change x 6 = linBool (x 13) (x 14) (x 15) true true true
    have hp := pivot_zero x h 6
    rw [dot, dotList_filter] at hp
    change (x 6 ^^ (x 13 ^^ (x 14 ^^ (x 15 ^^ false)))) = false at hp
    apply eq_of_xor_zero
    simpa [linBool] using hp
  · change x 7 = linBool (x 13) (x 14) (x 15) true false false
    have hp := pivot_zero x h 7
    rw [dot, dotList_filter] at hp
    change (x 7 ^^ (x 13 ^^ false)) = false at hp
    apply eq_of_xor_zero
    simpa [linBool] using hp
  · change x 8 = linBool (x 13) (x 14) (x 15) false true false
    have hp := pivot_zero x h 8
    rw [dot, dotList_filter] at hp
    change (x 8 ^^ (x 14 ^^ false)) = false at hp
    apply eq_of_xor_zero
    simpa [linBool] using hp
  · change x 9 = linBool (x 13) (x 14) (x 15) false false true
    have hp := pivot_zero x h 9
    rw [dot, dotList_filter] at hp
    change (x 9 ^^ (x 15 ^^ false)) = false at hp
    apply eq_of_xor_zero
    simpa [linBool] using hp
  · change x 10 = linBool (x 13) (x 14) (x 15) false true false
    have hp := pivot_zero x h 10
    rw [dot, dotList_filter] at hp
    change (x 10 ^^ (x 14 ^^ false)) = false at hp
    apply eq_of_xor_zero
    simpa [linBool] using hp
  · change x 11 = linBool (x 13) (x 14) (x 15) true false false
    have hp := pivot_zero x h 11
    rw [dot, dotList_filter] at hp
    change (x 11 ^^ (x 13 ^^ false)) = false at hp
    apply eq_of_xor_zero
    simpa [linBool] using hp
  · change x 12 = linBool (x 13) (x 14) (x 15) true true true
    have hp := pivot_zero x h 12
    rw [dot, dotList_filter] at hp
    change (x 12 ^^ (x 13 ^^ (x 14 ^^ (x 15 ^^ false)))) = false at hp
    apply eq_of_xor_zero
    simpa [linBool] using hp
  · change x 13 = linBool (x 13) (x 14) (x 15) true false false
    simp [linBool]
  · change x 14 = linBool (x 13) (x 14) (x 15) false true false
    simp [linBool]
  · change x 15 = linBool (x 13) (x 14) (x 15) false false true
    simp [linBool]

def zero : Gamma := 0

def add (a b : Gamma) : Gamma := a ^^^ b

def gsum (f : V → Gamma) (l : List V) : Gamma := l.foldr (fun w a => add (f w) a) zero

def Magic (f : V → Gamma) : Prop := ∀ v, gsum f (nbrs v) = gsum f (nbrs 0)

theorem gsum_bit (f : V → Gamma) (l : List V) (i : Nat) :
    (gsum f l).getLsbD i = l.foldr (fun w a => (f w).getLsbD i ^^ a) false := by
  induction l with
  | nil => simp [gsum, zero]
  | cons w l ih =>
    change (add (f w) (gsum f l)).getLsbD i = ((f w).getLsbD i ^^ l.foldr (fun w a => (f w).getLsbD i ^^ a) false)
    rw [add, BitVec.getLsbD_xor, ih]

def lin (a b c : Gamma) (s t u : Bool) : Gamma := (if s then a else zero) ^^^ ((if t then b else zero) ^^^ (if u then c else zero))

theorem lin_bit (a b c : Gamma) (s t u : Bool) (i : Nat) :
  (lin a b c s t u).getLsbD i = linBool (a.getLsbD i) (b.getLsbD i) (c.getLsbD i) s t u := by
  cases s <;> cases t <;> cases u <;> simp [lin, linBool, zero, BitVec.getLsbD_xor]

theorem group_representation (f : V → Gamma) (h : Magic f) (v : V) :
    f v = lin (f 13) (f 14) (f 15) (coeff v).1 (coeff v).2.1 (coeff v).2.2 := by
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  have hm : BMagic (fun v => (f v).getLsbD i) := by
    intro w
    have hw := congrArg (fun z : Gamma => z.getLsbD i) (h w)
    simpa [gsum_bit, bsum] using hw
  rw [lin_bit]
  exact binary_representation _ hm v

-- Explicit list of the eight possible linear combinations.
def spanList (a b c : Gamma) : List Gamma :=
  [lin a b c false false false, lin a b c false false true,
   lin a b c false true false, lin a b c false true true,
   lin a b c true false false, lin a b c true false true,
   lin a b c true true false, lin a b c true true true]

def InSpan (a b c g : Gamma) : Prop := ∃ s t u : Bool, g = lin a b c s t u

theorem span_mem (a b c g : Gamma) : InSpan a b c g → g ∈ spanList a b c := by
  rintro ⟨s,t,u,rfl⟩
  cases s <;> cases t <;> cases u <;> simp [spanList]

theorem span_zero (a b c : Gamma) : InSpan a b c zero := by
  exact ⟨false,false,false, by simp [lin, zero]⟩

private theorem linBool_add : ∀ a b c s t u s' t' u' : Bool,
    linBool a b c (s ^^ s') (t ^^ t') (u ^^ u') = (linBool a b c s t u ^^ linBool a b c s' t' u') := by
  decide

theorem span_add (a b c g h : Gamma) : InSpan a b c g → InSpan a b c h → InSpan a b c (add g h) := by
  rintro ⟨s,t,u,rfl⟩ ⟨s',t',u',rfl⟩
  refine ⟨s ^^ s',t ^^ t',u ^^ u',?_⟩
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  simp only [add, BitVec.getLsbD_xor, lin_bit]
  exact (linBool_add _ _ _ _ _ _ _ _ _).symm

def allElements : List Gamma := (List.range 16).map (BitVec.ofNat 4)

theorem span_proper (a b c : Gamma) : ¬ ∀ g, InSpan a b c g := by
  intro h
  have hsub : allElements ⊆ spanList a b c := by
    intro g hg
    exact span_mem a b c g (h g)
  have hn : allElements.Nodup := by decide
  have hl := hn.length_le_of_subset hsub
  change 16 ≤ 8 at hl
  omega

-- In F2^4, every element is its own negative.
inductive Generated (f : V → Gamma) : Gamma → Prop
  | label (v : V) : Generated f (f v)
  | zero : Generated f zero
  | add {g h : Gamma} : Generated f g → Generated f h → Generated f (add g h)
  | neg {g : Gamma} : Generated f g → Generated f g

theorem generated_in_span (f : V → Gamma) (h : Magic f) (g : Gamma) (hg : Generated f g) : InSpan (f 13) (f 14) (f 15) g := by
  induction hg with
  | label v => exact ⟨(coeff v).1, (coeff v).2.1, (coeff v).2.2, group_representation f h v⟩
  | zero => exact span_zero _ _ _
  | add _ _ h1 h2 => exact span_add _ _ _ _ _ h1 h2
  | neg _ ih => exact ih

theorem no_generating_magic_map (f : V → Gamma) (h : Magic f) : ¬ ∀ g, Generated f g := by
  intro hall
  exact span_proper (f 13) (f 14) (f 15) (fun g => generated_in_span f h g (hall g))

theorem counterexample :
    (∀ v : V, ((nbrs v).map label).sum = 51) ∧
    ¬ ∃ f : V → Gamma, Magic f ∧ (∀ g, Generated f g) := by
  refine ⟨ordinary_distance_magic.2.2.2, ?_⟩
  rintro ⟨f,hm,hg⟩
  exact no_generating_magic_map f hm hg

#print axioms simple_regular
#print axioms ordinary_distance_magic
#print axioms cert_eq
#print axioms binary_representation
#print axioms no_generating_magic_map
#print axioms counterexample
end BatalOrder16
