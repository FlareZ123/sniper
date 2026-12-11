import Std

/-! Concrete counterexample to Batal Conjecture 4.4. No mathlib dependency. -/
namespace Batal

set_option maxRecDepth 8192
set_option maxHeartbeats 0

private def masks : Array (BitVec 32) := #[
  0x5aac2b72, 0xb133d195, 0x4e399c72, 0x91575eb0,
  0xc5e4a60f, 0x879a790d, 0x0dbe3985, 0x46e9c74a,
  0xe14e70e3, 0x94ade499, 0x3947e29c, 0xb269d06d,
  0x6f14296e, 0x76831771, 0x78d08faa, 0xaa5a4e96,
  0xb8562e8e, 0x6a55a56a, 0x7c831759, 0xaf808be5,
  0x7863d06e, 0xeb500ad7, 0x16b3cd98, 0x2f4c62f1,
  0x5ea8157a, 0x85eab8a5, 0x93cc32f4, 0x81bfd445,
  0xc5556e0b, 0x40bffd02, 0xb1367195, 0x5e298b3a
]
def row (i : Fin 32) : BitVec 32 := masks[i.val]!
def diff (i : Fin 31) : BitVec 32 := row ⟨i.val+1, by omega⟩ ^^^ row 0

private def pivotMasks : Array (BitVec 32) := #[
  0xe0000001, 0x64000002, 0xa4000004, 0x20000008,
  0x04000010, 0x64000020, 0x40000040, 0xc4000080,
  0x04000100, 0x64000200, 0x04000400, 0xc4000800,
  0xe0001000, 0x80002000, 0x04004000, 0x64008000,
  0x04010000, 0x64020000, 0xe0040000, 0x64080000,
  0xa4100000, 0xc4200000, 0xe0400000, 0x64800000,
  0xe1000000, 0x66000000, 0x28000000, 0x50000000
]
private def pivotIndices : Array Nat := #[
  0, 1, 2, 3,
  4, 5, 6, 7,
  8, 9, 10, 11,
  12, 13, 14, 15,
  16, 17, 18, 19,
  20, 21, 22, 23,
  24, 25, 27, 28
]
private def coeffs : Array (List (Fin 31)) := #[
  [0, 1, 2, 4, 8, 9, 11, 12, 14, 17, 18, 19, 22, 25],
  [0, 5, 7, 8, 9, 11, 12, 14, 15, 17, 18, 19, 20, 21, 23, 24, 25, 26],
  [1, 4, 5, 7, 10, 12, 17, 18, 19, 21, 22, 25, 26, 27],
  [0, 1, 3, 5, 6, 12, 14, 16, 18, 19, 20, 21, 24, 25, 26],
  [3, 5, 7, 8, 10, 11, 12, 14, 15, 17, 18, 19, 20, 21, 23, 24, 25, 26, 27],
  [0, 2, 3, 7, 8, 9, 10, 12, 14, 17, 23, 26],
  [2, 4, 7, 8, 13, 17, 22, 23, 25, 27],
  [4, 5, 6, 8, 11, 12, 13, 20, 23, 25, 26],
  [2, 4, 6, 11, 12, 17, 18, 20, 22],
  [1, 2, 4, 9, 10, 12, 13, 14, 15, 19, 21, 27],
  [0, 2, 5, 7, 9, 11, 13, 19, 20, 21, 22, 23, 25, 26],
  [1, 2, 3, 5, 7, 10, 11, 14, 18, 21, 22, 23, 25, 26, 27],
  [0, 3, 6, 7, 9, 10, 13, 14, 19, 21, 23],
  [2, 9, 10, 13, 16, 19, 21, 22, 25],
  [0, 1, 2, 3, 8, 10, 11, 16, 19, 22, 26],
  [1, 4, 5, 6, 8, 9, 11, 12, 16, 19, 24, 27],
  [1, 2, 5, 6, 8, 9, 10, 12, 17, 23, 26],
  [4, 5, 7, 8, 15, 16, 18, 19, 20, 21, 22, 24, 25],
  [0, 1, 3, 4, 5, 7, 15, 19, 22, 24, 26],
  [5, 6, 7, 9, 12, 19, 20, 21, 24, 26],
  [5, 6, 8, 10, 11, 13, 14, 17, 18, 20, 21, 23, 24, 26],
  [0, 3, 4, 5, 6, 8, 9, 12, 13, 14, 15, 16, 20, 24, 25],
  [2, 4, 6, 7, 11, 12, 13, 14, 15, 20, 23, 24, 25, 26],
  [1, 2, 4, 8, 9, 10, 14, 15, 16, 17, 18, 19, 21, 22, 23, 24, 25, 26],
  [0, 3, 4, 5, 6, 9, 10, 11, 15, 19, 21, 22, 26, 27],
  [1, 5, 6, 9, 10, 12, 14, 17, 18, 19, 27],
  [2, 7, 8, 14, 16, 17, 20, 21, 23, 24, 25, 27],
  [0, 4, 5, 6, 7, 9, 13, 15, 16, 18, 19, 20, 22, 23, 25, 26]
]

def rm (j : Fin 28) : BitVec 32 := pivotMasks[j.val]!
def pivot (j : Fin 28) : Nat := pivotIndices[j.val]!
def coeff (j : Fin 28) : List (Fin 31) := coeffs[j.val]!
def free : List Nat := [26,29,30,31]

def adj (i j : Fin 32) : Bool := (row i).getLsbD j.val

def degree (i : Fin 32) : Nat := (List.range 32).foldl (fun s j => s + if (row i).getLsbD j then 1 else 0) 0
def neighborSum (i : Fin 32) : Nat := (List.range 32).foldl (fun s j => s + if (row i).getLsbD j then j+1 else 0) 0

theorem noLoops : ∀ i : Fin 32, adj i i = false := by decide
theorem symmetric : ∀ i j : Fin 32, adj i j = adj j i := by decide
theorem regular : ∀ i : Fin 32, degree i = 16 := by decide
theorem magicIdentity : ∀ i : Fin 32, neighborSum i = 264 := by decide

def dotOn (a x : BitVec 32) : List Nat → Bool
  | [] => false
  | i :: is => (a.getLsbD i && x.getLsbD i) ^^ dotOn a x is

def dot (a x : BitVec 32) : Bool := dotOn a x (List.range 32)

theorem dotOn_xor_left (a b x : BitVec 32) (l : List Nat) :
    dotOn (a ^^^ b) x l = (dotOn a x l ^^ dotOn b x l) := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp only [dotOn, BitVec.getLsbD_xor, ih]
    cases a.getLsbD i <;> cases b.getLsbD i <;> cases x.getLsbD i <;>
      cases dotOn a x l <;> cases dotOn b x l <;> rfl

theorem dotOn_xor_right (a x y : BitVec 32) (l : List Nat) :
    dotOn a (x ^^^ y) l = (dotOn a x l ^^ dotOn a y l) := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp only [dotOn, BitVec.getLsbD_xor, ih]
    cases a.getLsbD i <;> cases x.getLsbD i <;> cases y.getLsbD i <;>
      cases dotOn a x l <;> cases dotOn a y l <;> rfl

theorem dot_xor_left (a b x : BitVec 32) : dot (a ^^^ b) x = (dot a x ^^ dot b x) := dotOn_xor_left a b x _
theorem dot_xor_right (a x y : BitVec 32) : dot a (x ^^^ y) = (dot a x ^^ dot a y) := dotOn_xor_right a x y _

theorem dotOn_zero (x : BitVec 32) (l : List Nat) : dotOn (0#32) x l = false := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp only [dotOn, BitVec.getLsbD_zero, Bool.false_and, Bool.false_xor]
    exact ih

def comb : List (Fin 31) → BitVec 32
  | [] => 0
  | i :: is => diff i ^^^ comb is

def Magic (x : BitVec 32) : Prop := ∀ i : Fin 31, dot (diff i) x = false

theorem rowCertificate : ∀ j : Fin 28, comb (coeff j) = rm j := by decide

theorem comb_zero (x : BitVec 32) (h : Magic x) (is : List (Fin 31)) : dot (comb is) x = false := by
  induction is with
  | nil => exact dotOn_zero x _
  | cons i is ih => simp [comb, dot_xor_left, h i, ih]

theorem pivot_zero (x : BitVec 32) (h : Magic x) (j : Fin 28) : dot (rm j) x = false := by
  rw [← rowCertificate j]
  exact comb_zero x h _

theorem pivot_lt : ∀ j : Fin 28, pivot j < 32 := by decide
theorem pivot_bit : ∀ j : Fin 28, (rm j).getLsbD (pivot j) = true := by decide
theorem pivot_support : ∀ (j : Fin 28) (i : Fin 32), (rm j).getLsbD i.val = true → i.val = pivot j ∨ i.val ∈ free := by decide
theorem pivot_cover : ∀ i : Fin 32, i.val ∈ free ∨ ∃ j : Fin 28, i.val = pivot j := by decide

theorem dotOn_all_zero (a x : BitVec 32) (l : List Nat)
    (h : ∀ i ∈ l, (a.getLsbD i && x.getLsbD i) = false) : dotOn a x l = false := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp only [dotOn]
    rw [h i (by simp), ih (fun j hj => h j (by simp [hj]))]
    rfl

theorem dotOn_only (a x : BitVec 32) (p : Nat) (l : List Nat)
    (hn : l.Nodup) (hp : p ∈ l)
    (h : ∀ i ∈ l, i ≠ p → (a.getLsbD i && x.getLsbD i) = false) :
    dotOn a x l = (a.getLsbD p && x.getLsbD p) := by
  induction l with
  | nil => simp at hp
  | cons i l ih =>
    simp only [List.nodup_cons] at hn
    simp only [dotOn]
    by_cases hip : i = p
    · subst i
      rw [dotOn_all_zero a x l (fun j hj => h j (by simp [hj]) (fun hjp => hn.1 (hjp ▸ hj)))]
      simp
    · have hpl : p ∈ l := by simpa [List.mem_cons, Ne.symm hip] using hp
      rw [h i (by simp) hip, ih hn.2 hpl (fun j hj => h j (by simp [hj]))]
      simp

theorem magic_zero_of_free (x : BitVec 32) (h : Magic x)
    (hf : ∀ i ∈ free, x.getLsbD i = false) : x = 0 := by
  have hp (j : Fin 28) : x.getLsbD (pivot j) = false := by
    have hh := pivot_zero x h j
    unfold dot at hh
    rw [dotOn_only (rm j) x (pivot j) (List.range 32) (by decide) (by simpa using pivot_lt j)] at hh
    · simpa [pivot_bit] using hh
    · intro i hi hin
      have ilt : i < 32 := by simpa using hi
      cases hbit : (rm j).getLsbD i with
      | false => rfl
      | true =>
        have hmem := pivot_support j ⟨i, ilt⟩ hbit
        rcases hmem with he | hmem
        · exact False.elim (hin he)
        · simp [hf i hmem]
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  have hc := pivot_cover ⟨i,hi⟩
  rcases hc with hfree | ⟨j,hj⟩
  · simpa using hf i hfree
  · change i = pivot j at hj
    simpa [hj] using hp j

theorem magic_xor (x y : BitVec 32) (hx : Magic x) (hy : Magic y) : Magic (x ^^^ y) := by
  intro i
  simp [dot_xor_right, hx i, hy i]

theorem magic_free_injective (x y : BitVec 32) (hx : Magic x) (hy : Magic y)
    (hf : ∀ i ∈ free, x.getLsbD i = y.getLsbD i) : x = y := by
  have h := magic_zero_of_free (x ^^^ y) (magic_xor x y hx hy) (by intro i hi; simp [BitVec.getLsbD_xor, hf i hi])
  exact BitVec.xor_eq_zero_iff.mp h

#print axioms noLoops
#print axioms symmetric
#print axioms regular
#print axioms magicIdentity
#print axioms rowCertificate
#print axioms magic_free_injective


def restriction (x : BitVec 32) : BitVec 4 :=
  (((BitVec.ofBool (x.getLsbD 31)).concat (x.getLsbD 30)).concat (x.getLsbD 29)).concat (x.getLsbD 26)

theorem restriction_eq_free (x y : BitVec 32) (h : restriction x = restriction y) :
    ∀ i ∈ free, x.getLsbD i = y.getLsbD i := by
  intro i hi
  simp [free] at hi
  rcases hi with rfl | rfl | rfl | rfl
  · have hh := congrArg (fun (v : BitVec 4) => v.getLsbD 0) h
    simpa [restriction, BitVec.getLsbD_concat] using hh
  · have hh := congrArg (fun (v : BitVec 4) => v.getLsbD 1) h
    simpa [restriction, BitVec.getLsbD_concat] using hh
  · have hh := congrArg (fun (v : BitVec 4) => v.getLsbD 2) h
    simpa [restriction, BitVec.getLsbD_concat] using hh
  · have hh := congrArg (fun (v : BitVec 4) => v.getLsbD 3) h
    simpa [restriction, BitVec.getLsbD_concat, BitVec.getLsbD_ofBool] using hh

def select (xs : Fin 5 → BitVec 32) (c : BitVec 5) (i : Fin 5) : BitVec 32 :=
  if c.getLsbD i.val then xs i else 0#32

def combineOn (xs : Fin 5 → BitVec 32) (c : BitVec 5) : List (Fin 5) → BitVec 32
  | [] => 0#32
  | i :: is => select xs c i ^^^ combineOn xs c is

def combine (xs : Fin 5 → BitVec 32) (c : BitVec 5) : BitVec 32 := combineOn xs c (List.finRange 5)

theorem select_xor (xs : Fin 5 → BitVec 32) (c d : BitVec 5) (i : Fin 5) :
    select xs (c ^^^ d) i = select xs c i ^^^ select xs d i := by
  simp only [select, BitVec.getLsbD_xor]
  cases c.getLsbD i.val <;> cases d.getLsbD i.val <;> simp

theorem xor_four (a b c d : BitVec 32) : (a ^^^ b) ^^^ (c ^^^ d) = (a ^^^ c) ^^^ (b ^^^ d) := by
  rw [BitVec.xor_assoc, ← BitVec.xor_assoc b c d, BitVec.xor_comm b c,
    BitVec.xor_assoc c b d, ← BitVec.xor_assoc a c (b ^^^ d)]

theorem combineOn_xor (xs : Fin 5 → BitVec 32) (c d : BitVec 5) (is : List (Fin 5)) :
    combineOn xs (c ^^^ d) is = combineOn xs c is ^^^ combineOn xs d is := by
  induction is with
  | nil => simp [combineOn]
  | cons i is ih => simp only [combineOn, select_xor, ih, xor_four]

theorem combine_xor (xs : Fin 5 → BitVec 32) (c d : BitVec 5) :
    combine xs (c ^^^ d) = combine xs c ^^^ combine xs d := combineOn_xor xs c d _

theorem magic_zero : Magic (0#32) := by
  intro i
  unfold dot
  induction List.range 32 with
  | nil => rfl
  | cons j l ih => simp only [dotOn, BitVec.getLsbD_zero, Bool.and_false, Bool.false_xor]; exact ih

theorem combineOn_magic (xs : Fin 5 → BitVec 32) (h : ∀ i, Magic (xs i)) (c : BitVec 5) (is : List (Fin 5)) :
    Magic (combineOn xs c is) := by
  induction is with
  | nil => exact magic_zero
  | cons i is ih =>
    simp only [combineOn]
    apply magic_xor _ _ _ ih
    unfold select
    split
    · exact h i
    · exact magic_zero

theorem combine_magic (xs : Fin 5 → BitVec 32) (h : ∀ i, Magic (xs i)) (c : BitVec 5) : Magic (combine xs c) := combineOn_magic xs h c _

theorem nodup_map_inj {α β : Type} (f : α → β) (hf : Function.Injective f) (l : List α) (hl : l.Nodup) :
    (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.nodup_cons, List.map_cons] at hl ⊢
    refine ⟨?_, ih hl.2⟩
    intro hm
    obtain ⟨b, hb, hba⟩ := List.mem_map.mp hm
    have he := hf hba
    exact hl.1 (he ▸ hb)

theorem no_inj_32_16 (f : Fin 32 → Fin 16) : ¬ Function.Injective f := by
  intro h
  have hn := nodup_map_inj f h (List.finRange 32) (List.nodup_finRange 32)
  have hs : (List.finRange 32).map f ⊆ List.finRange 16 := by
    intro a ha
    exact List.mem_finRange a
  have hlen := hn.length_le_of_subset hs
  simp at hlen

theorem no_five_independent_magic (xs : Fin 5 → BitVec 32) (h : ∀ i, Magic (xs i)) :
    ∃ c : BitVec 5, c ≠ 0#5 ∧ combine xs c = 0#32 := by
  classical
  apply Classical.byContradiction
  intro hn
  let f : Fin 32 → Fin 16 := fun c => (restriction (combine xs (BitVec.ofFin c))).toFin
  apply no_inj_32_16 f
  intro c d hcd
  have hr : restriction (combine xs (BitVec.ofFin c)) = restriction (combine xs (BitVec.ofFin d)) :=
    BitVec.toFin_inj.mp hcd
  have he := magic_free_injective _ _ (combine_magic xs h _) (combine_magic xs h _) (restriction_eq_free _ _ hr)
  have hz : combine xs ((BitVec.ofFin c : BitVec 5) ^^^ BitVec.ofFin d) = 0#32 := by
    rw [combine_xor, he, BitVec.xor_self]
  have hc : (BitVec.ofFin c : BitVec 5) ^^^ BitVec.ofFin d = 0#5 := by
    apply Classical.byContradiction
    intro hc
    exact hn ⟨_, hc, hz⟩
  have hcd' := BitVec.xor_eq_zero_iff.mp hc
  exact congrArg BitVec.toFin hcd'

#print axioms no_five_independent_magic


theorem bool_xor_zero_iff (a b : Bool) : (a ^^ b) = false ↔ a = b := by
  cases a <;> cases b <;> decide

theorem magic_iff_constant (x : BitVec 32) : Magic x ↔ ∀ i : Fin 32, dot (row i) x = dot (row 0) x := by
  constructor
  · intro h i
    by_cases hi : i.val = 0
    · have he : i = 0 := Fin.ext hi
      rw [he]
    · let j : Fin 31 := ⟨i.val-1, by omega⟩
      have he : (⟨j.val+1, by omega⟩ : Fin 32) = i := Fin.ext (by dsimp [j]; omega)
      have hh := h j
      unfold diff at hh
      rw [he, dot_xor_left] at hh
      exact (bool_xor_zero_iff _ _).mp hh
  · intro h j
    unfold diff
    rw [dot_xor_left, h, Bool.xor_self]

/-- Coefficient functional on a five-coordinate binary label. -/
def evalOn (c : BitVec 5) (y : Fin 5 → Bool) : List (Fin 5) → Bool
  | [] => false
  | i :: is => (c.getLsbD i.val && y i) ^^ evalOn c y is

def evaluate (c : BitVec 5) (y : Fin 5 → Bool) : Bool := evalOn c y (List.finRange 5)

def label (xs : Fin 5 → BitVec 32) (v : Fin 32) : Fin 5 → Bool := fun i => (xs i).getLsbD v.val

theorem combineOn_get (xs : Fin 5 → BitVec 32) (c : BitVec 5) (v : Fin 32) (is : List (Fin 5)) :
    (combineOn xs c is).getLsbD v.val = evalOn c (label xs v) is := by
  induction is with
  | nil => simp [combineOn, evalOn]
  | cons i is ih =>
    simp only [combineOn, BitVec.getLsbD_xor, ih, evalOn, select, label]
    cases c.getLsbD i.val <;> simp

theorem combine_get (xs : Fin 5 → BitVec 32) (c : BitVec 5) (v : Fin 32) :
    (combine xs c).getLsbD v.val = evaluate c (label xs v) := combineOn_get xs c v _

theorem evalOn_xor (c : BitVec 5) (y z : Fin 5 → Bool) (is : List (Fin 5)) :
    evalOn c (fun i => y i ^^ z i) is = (evalOn c y is ^^ evalOn c z is) := by
  induction is with
  | nil => rfl
  | cons i is ih =>
    simp only [evalOn, ih]
    cases c.getLsbD i.val <;> cases y i <;> cases z i <;>
      cases evalOn c y is <;> cases evalOn c z is <;> rfl

theorem eval_xor (c : BitVec 5) (y z : Fin 5 → Bool) :
    evaluate c (fun i => y i ^^ z i) = (evaluate c y ^^ evaluate c z) := evalOn_xor c y z _

theorem evalOn_zero (c : BitVec 5) (is : List (Fin 5)) : evalOn c (fun _ => false) is = false := by
  induction is with
  | nil => rfl
  | cons i is ih => simp [evalOn, ih]

/-- A finite sum of vertex labels; repetition is allowed and is harmless in F₂. -/
def vertexSum (xs : Fin 5 → BitVec 32) : List (Fin 32) → Fin 5 → Bool
  | [] => fun _ => false
  | v :: vs => fun i => label xs v i ^^ vertexSum xs vs i

def Generates (xs : Fin 5 → BitVec 32) : Prop := ∀ y : Fin 5 → Bool, ∃ vs : List (Fin 32), vertexSum xs vs = y

theorem eval_vertexSum_zero (xs : Fin 5 → BitVec 32) (c : BitVec 5)
    (h : ∀ v : Fin 32, evaluate c (label xs v) = false) (vs : List (Fin 32)) :
    evaluate c (vertexSum xs vs) = false := by
  induction vs with
  | nil => exact evalOn_zero c _
  | cons v vs ih => simp [vertexSum, eval_xor, h v, ih]

def basisLabel (j : Fin 5) : Fin 5 → Bool := fun i => decide (i = j)

theorem eval_basis_finite : ∀ (k : Fin 32) (j : Fin 5), evaluate (BitVec.ofFin k : BitVec 5) (basisLabel j) = (BitVec.ofFin k : BitVec 5).getLsbD j.val := by decide

theorem eval_basis (c : BitVec 5) (j : Fin 5) : evaluate c (basisLabel j) = c.getLsbD j.val := by
  simpa using eval_basis_finite c.toFin j

theorem nonzero_coeff (c : BitVec 5) (h : c ≠ 0#5) : ∃ j : Fin 5, c.getLsbD j.val = true := by
  apply Classical.byContradiction
  intro hn
  apply h
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  rw [BitVec.getLsbD_zero]
  cases hb : c.getLsbD i
  · rfl
  · exact False.elim (hn ⟨⟨i,hi⟩,hb⟩)

theorem no_generating_magic (xs : Fin 5 → BitVec 32)
    (h : ∀ i : Fin 5, ∀ v : Fin 32, dot (row v) (xs i) = dot (row 0) (xs i)) : ¬ Generates xs := by
  intro hg
  obtain ⟨c, hc, hcz⟩ := no_five_independent_magic xs (fun i => (magic_iff_constant _).mpr (h i))
  have hann (v : Fin 32) : evaluate c (label xs v) = false := by
    rw [← combine_get, hcz, BitVec.getLsbD_zero]
  obtain ⟨j,hj⟩ := nonzero_coeff c hc
  obtain ⟨vs,hvs⟩ := hg (basisLabel j)
  have hh := eval_vertexSum_zero xs c hann vs
  rw [hvs, eval_basis, hj] at hh
  contradiction

#print axioms magic_iff_constant
#print axioms no_generating_magic

end Batal
