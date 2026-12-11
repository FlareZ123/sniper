import Std

namespace Batal40
set_option maxRecDepth 8192
set_option maxHeartbeats 0

/-- Bit j of row i encodes membership of vertex j in the open neighborhood. -/
def adj {n : Nat} (rows : Fin n → BitVec n) (i j : Fin n) : Bool := (rows i).getLsbD j.val

def weight {n : Nat} (rows : Fin n → BitVec n) (i : Fin n) : Nat :=
  (List.range n).foldl (fun s j => s + if (rows i).getLsbD j then j+1 else 0) 0

def degree {n : Nat} (rows : Fin n → BitVec n) (i : Fin n) : Nat :=
  (List.range n).foldl (fun s j => s + if (rows i).getLsbD j then 1 else 0) 0

def dotOn {n : Nat} (a x : BitVec n) : List Nat → Bool
  | [] => false
  | i :: is => (a.getLsbD i && x.getLsbD i) ^^ dotOn a x is

def dot {n : Nat} (a x : BitVec n) : Bool := dotOn a x (List.range n)

/-- The actual constant open-neighborhood sums, in the field of two elements. -/
def Magic {n : Nat} (rows : Fin n → BitVec n) (base : Fin n) (x : BitVec n) : Prop :=
  ∀ i : Fin n, dot (rows i) x = dot (rows base) x

theorem dotOn_xor_left {n : Nat} (a b x : BitVec n) (l : List Nat) :
    dotOn (a ^^^ b) x l = (dotOn a x l ^^ dotOn b x l) := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp only [dotOn, BitVec.getLsbD_xor, ih]
    cases a.getLsbD i <;> cases b.getLsbD i <;> cases x.getLsbD i <;>
      cases dotOn a x l <;> cases dotOn b x l <;> rfl

theorem dotOn_xor_right {n : Nat} (a x y : BitVec n) (l : List Nat) :
    dotOn a (x ^^^ y) l = (dotOn a x l ^^ dotOn a y l) := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp only [dotOn, BitVec.getLsbD_xor, ih]
    cases a.getLsbD i <;> cases x.getLsbD i <;> cases y.getLsbD i <;>
      cases dotOn a x l <;> cases dotOn a y l <;> rfl

theorem dot_xor_left {n : Nat} (a b x : BitVec n) : dot (a ^^^ b) x = (dot a x ^^ dot b x) := dotOn_xor_left a b x _
theorem dot_xor_right {n : Nat} (a x y : BitVec n) : dot a (x ^^^ y) = (dot a x ^^ dot a y) := dotOn_xor_right a x y _

theorem dotOn_zero {n : Nat} (x : BitVec n) (l : List Nat) : dotOn (0#n) x l = false := by
  induction l with
  | nil => rfl
  | cons i l ih => simp only [dotOn, BitVec.getLsbD_zero, Bool.false_and, Bool.false_xor]; exact ih

theorem dotOn_zero_right {n : Nat} (a : BitVec n) (l : List Nat) : dotOn a (0#n) l = false := by
  induction l with
  | nil => rfl
  | cons i l ih => simp only [dotOn, BitVec.getLsbD_zero, Bool.and_false, Bool.false_xor]; exact ih

theorem magic_zero {n : Nat} (rows : Fin n → BitVec n) (base : Fin n) : Magic rows base 0 := by
  intro i
  change dotOn (rows i) (0#n) (List.range n) = dotOn (rows base) (0#n) (List.range n)
  rw [dotOn_zero_right, dotOn_zero_right]

theorem magic_xor {n : Nat} (rows : Fin n → BitVec n) (base : Fin n) (x y : BitVec n)
    (hx : Magic rows base x) (hy : Magic rows base y) : Magic rows base (x ^^^ y) := by
  intro i
  rw [dot_xor_right, dot_xor_right, hx i, hy i]

def comb {n : Nat} (rows : Fin n → BitVec n) (base : Fin n) : List (Fin n) → BitVec n
  | [] => 0
  | i :: is => (rows i ^^^ rows base) ^^^ comb rows base is

theorem comb_zero {n : Nat} (rows : Fin n → BitVec n) (base : Fin n) (x : BitVec n)
    (h : Magic rows base x) (is : List (Fin n)) : dot (comb rows base is) x = false := by
  induction is with
  | nil => exact dotOn_zero x _
  | cons i is ih => simp [comb, dot_xor_left, h i, ih]

theorem dotOn_all_zero {n : Nat} (a x : BitVec n) (l : List Nat)
    (h : ∀ i ∈ l, (a.getLsbD i && x.getLsbD i) = false) : dotOn a x l = false := by
  induction l with
  | nil => rfl
  | cons i l ih =>
    simp only [dotOn]
    rw [h i (by simp), ih (fun j hj => h j (by simp [hj]))]
    rfl

theorem dotOn_only {n : Nat} (a x : BitVec n) (p : Nat) (l : List Nat)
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

/-- A checked reduced-row-echelon certificate suffices to determine every
    scalar magic labeling from its free vertex coordinates. -/
theorem free_zero_of_certificate {n r : Nat} (rows : Fin n → BitVec n) (base : Fin n)
    (rm : Fin r → BitVec n) (pivot : Fin r → Nat) (coeff : Fin r → List (Fin n))
    (free : List Nat)
    (hc : ∀ j, comb rows base (coeff j) = rm j)
    (hlt : ∀ j, pivot j < n)
    (hbit : ∀ j, (rm j).getLsbD (pivot j) = true)
    (hs : ∀ (j : Fin r) (i : Fin n), (rm j).getLsbD i.val = true → i.val = pivot j ∨ i.val ∈ free)
    (hcover : ∀ i : Fin n, i.val ∈ free ∨ ∃ j, i.val = pivot j)
    (x : BitVec n) (h : Magic rows base x) (hf : ∀ i ∈ free, x.getLsbD i = false) : x = 0 := by
  have hp (j : Fin r) : x.getLsbD (pivot j) = false := by
    have hh := comb_zero rows base x h (coeff j)
    rw [hc j] at hh
    unfold dot at hh
    rw [dotOn_only (rm j) x (pivot j) (List.range n) (List.nodup_range) (by simpa using hlt j)] at hh
    · simpa [hbit] using hh
    · intro i hi hin
      have ilt : i < n := by simpa using hi
      cases hbi : (rm j).getLsbD i with
      | false => rfl
      | true =>
        rcases hs j ⟨i, ilt⟩ hbi with he | hmem
        · exact False.elim (hin he)
        · simp [hf i hmem]
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  rcases hcover ⟨i,hi⟩ with hfree | ⟨j,hj⟩
  · simpa using hf i hfree
  · change i = pivot j at hj
    simpa [hj] using hp j

/-- Generic coordinatewise binary group generation, not injectivity or affine generation. -/
def label {n k : Nat} (xs : Fin k → BitVec n) (v : Fin n) : Fin k → Bool :=
  fun j => (xs j).getLsbD v.val

def sumLabels {n k : Nat} (xs : Fin k → BitVec n) : List (Fin n) → Fin k → Bool
  | [] => fun _ => false
  | v :: vs => fun j => label xs v j ^^ sumLabels xs vs j

def Generates {n k : Nat} (xs : Fin k → BitVec n) : Prop :=
  ∀ target : Fin k → Bool, ∃ vs : List (Fin n), sumLabels xs vs = target

def select {n k : Nat} (xs : Fin k → BitVec n) (c : BitVec k) (i : Fin k) : BitVec n :=
  if c.getLsbD i.val then xs i else 0

def combineOn {n k : Nat} (xs : Fin k → BitVec n) (c : BitVec k) : List (Fin k) → BitVec n
  | [] => 0
  | i :: is => select xs c i ^^^ combineOn xs c is

def combine {n k : Nat} (xs : Fin k → BitVec n) (c : BitVec k) : BitVec n := combineOn xs c (List.finRange k)

theorem select_xor {n k : Nat} (xs : Fin k → BitVec n) (c d : BitVec k) (i : Fin k) :
    select xs (c ^^^ d) i = select xs c i ^^^ select xs d i := by
  simp only [select, BitVec.getLsbD_xor]
  cases c.getLsbD i.val <;> cases d.getLsbD i.val <;> simp

theorem xor_four {n : Nat} (a b c d : BitVec n) : (a ^^^ b) ^^^ (c ^^^ d) = (a ^^^ c) ^^^ (b ^^^ d) := by
  rw [BitVec.xor_assoc, ← BitVec.xor_assoc b c d, BitVec.xor_comm b c,
    BitVec.xor_assoc c b d, ← BitVec.xor_assoc a c (b ^^^ d)]

theorem combineOn_xor {n k : Nat} (xs : Fin k → BitVec n) (c d : BitVec k) (is : List (Fin k)) :
    combineOn xs (c ^^^ d) is = combineOn xs c is ^^^ combineOn xs d is := by
  induction is with
  | nil => simp [combineOn]
  | cons i is ih => simp only [combineOn, select_xor, ih, xor_four]

theorem combine_xor {n k : Nat} (xs : Fin k → BitVec n) (c d : BitVec k) :
    combine xs (c ^^^ d) = combine xs c ^^^ combine xs d := combineOn_xor xs c d _

theorem combineOn_magic {n k : Nat} (rows : Fin n → BitVec n) (base : Fin n)
    (xs : Fin k → BitVec n) (h : ∀ i, Magic rows base (xs i)) (c : BitVec k) (is : List (Fin k)) :
    Magic rows base (combineOn xs c is) := by
  induction is with
  | nil => exact magic_zero rows base
  | cons i is ih =>
    simp only [combineOn]
    apply magic_xor rows base _ _ _ ih
    unfold select
    split
    · exact h i
    · exact magic_zero rows base

theorem nodup_map_inj {α β : Type} (f : α → β) (hf : Function.Injective f) (l : List α) (hl : l.Nodup) :
    (l.map f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.nodup_cons, List.map_cons] at hl ⊢
    refine ⟨?_, ih hl.2⟩
    intro hm
    obtain ⟨b, hb, hba⟩ := List.mem_map.mp hm
    exact hl.1 (hf hba ▸ hb)

-- The actual pigeonhole direction (larger source than target).
theorem no_inj_larger (m k : Nat) (h : k < m) (f : Fin m → Fin k) : ¬ Function.Injective f := by
  intro hi
  have hn := nodup_map_inj f hi (List.finRange m) (List.nodup_finRange m)
  have hs : (List.finRange m).map f ⊆ List.finRange k := by
    intro a ha
    exact List.mem_finRange a
  have hlen := hn.length_le_of_subset hs
  simp at hlen
  omega

theorem dependent_magic {n k m : Nat} (rows : Fin n → BitVec n) (base : Fin n)
    (restr : BitVec n → BitVec m)
    (hmk : 2^m < 2^k)
    (hinj : ∀ x y, Magic rows base x → Magic rows base y → restr x = restr y → x = y)
    (xs : Fin k → BitVec n) (h : ∀ i, Magic rows base (xs i)) :
    ∃ c : BitVec k, c ≠ 0 ∧ combine xs c = 0 := by
  classical
  apply Classical.byContradiction
  intro hn
  let f : Fin (2^k) → Fin (2^m) := fun c => (restr (combine xs (BitVec.ofFin c))).toFin
  apply no_inj_larger _ _ hmk f
  intro c d hcd
  have hr : restr (combine xs (BitVec.ofFin c)) = restr (combine xs (BitVec.ofFin d)) := BitVec.toFin_inj.mp hcd
  have he : combine xs (BitVec.ofFin c) = combine xs (BitVec.ofFin d) :=
    hinj _ _ (combineOn_magic rows base xs h _ _) (combineOn_magic rows base xs h _ _) hr
  have hz : combine xs ((BitVec.ofFin c : BitVec k) ^^^ BitVec.ofFin d) = 0 := by
    rw [combine_xor, he, BitVec.xor_self]
    rfl
  have hc : (BitVec.ofFin c : BitVec k) ^^^ BitVec.ofFin d = 0 := by
    apply Classical.byContradiction
    intro hc
    exact hn ⟨_, hc, hz⟩
  exact congrArg BitVec.toFin (BitVec.xor_eq_zero_iff.mp hc)

def evalOn {k : Nat} (c : BitVec k) (y : Fin k → Bool) : List (Fin k) → Bool
  | [] => false
  | i :: is => (c.getLsbD i.val && y i) ^^ evalOn c y is

def evaluate {k : Nat} (c : BitVec k) (y : Fin k → Bool) : Bool := evalOn c y (List.finRange k)

theorem combineOn_get {n k : Nat} (xs : Fin k → BitVec n) (c : BitVec k) (v : Fin n) (is : List (Fin k)) :
    (combineOn xs c is).getLsbD v.val = evalOn c (label xs v) is := by
  induction is with
  | nil => simp [combineOn, evalOn]
  | cons i is ih =>
    simp only [combineOn, BitVec.getLsbD_xor, ih, evalOn, select, label]
    cases c.getLsbD i.val <;> simp

theorem evalOn_xor {k : Nat} (c : BitVec k) (y z : Fin k → Bool) (is : List (Fin k)) :
    evalOn c (fun i => y i ^^ z i) is = (evalOn c y is ^^ evalOn c z is) := by
  induction is with
  | nil => rfl
  | cons i is ih =>
    simp only [evalOn, ih]
    cases c.getLsbD i.val <;> cases y i <;> cases z i <;>
      cases evalOn c y is <;> cases evalOn c z is <;> rfl

theorem evalOn_zero {k : Nat} (c : BitVec k) (is : List (Fin k)) : evalOn c (fun _ => false) is = false := by
  induction is with
  | nil => rfl
  | cons i is ih => simp [evalOn, ih]

theorem eval_sumLabels_zero {n k : Nat} (xs : Fin k → BitVec n) (c : BitVec k)
    (h : ∀ v : Fin n, evaluate c (label xs v) = false) (vs : List (Fin n)) :
    evaluate c (sumLabels xs vs) = false := by
  induction vs with
  | nil => exact evalOn_zero c _
  | cons v vs ih =>
    simp only [sumLabels, evaluate, evalOn_xor]
    have hv := h v
    change evalOn c (label xs v) (List.finRange k) = false at hv
    change evalOn c (sumLabels xs vs) (List.finRange k) = false at ih
    rw [hv, ih]
    rfl

def basisLabel {k : Nat} (j : Fin k) : Fin k → Bool := fun i => decide (i = j)

theorem evalOn_basis_absent {k : Nat} (c : BitVec k) (j : Fin k) (is : List (Fin k)) (h : j ∉ is) :
    evalOn c (basisLabel j) is = false := by
  induction is with
  | nil => rfl
  | cons i is ih =>
    have hn : i ≠ j := by intro he; exact h (by simp [he])
    have ht : j ∉ is := fun hm => h (by simp [hm])
    simp [evalOn, basisLabel, hn, ih ht]

theorem evalOn_basis_present {k : Nat} (c : BitVec k) (j : Fin k) (is : List (Fin k))
    (hn : is.Nodup) (hm : j ∈ is) : evalOn c (basisLabel j) is = c.getLsbD j.val := by
  induction is with
  | nil => simp at hm
  | cons i is ih =>
    simp only [List.nodup_cons] at hn
    by_cases he : i = j
    · subst i
      simp [evalOn, basisLabel, evalOn_basis_absent c j is hn.1]
    · have ht : j ∈ is := by simpa [List.mem_cons, Ne.symm he] using hm
      simp [evalOn, basisLabel, he, ih hn.2 ht]

theorem eval_basis {k : Nat} (c : BitVec k) (j : Fin k) : evaluate c (basisLabel j) = c.getLsbD j.val :=
  evalOn_basis_present c j _ (List.nodup_finRange k) (List.mem_finRange j)

theorem nonzero_coeff {k : Nat} (c : BitVec k) (h : c ≠ 0) : ∃ j : Fin k, c.getLsbD j.val = true := by
  apply Classical.byContradiction
  intro hn
  apply h
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  change c.getLsbD i = (0#k).getLsbD i
  rw [BitVec.getLsbD_zero]
  cases hb : c.getLsbD i
  · rfl
  · exact False.elim (hn ⟨⟨i,hi⟩,hb⟩)

theorem dependence_prevents_generation {n k : Nat} (xs : Fin k → BitVec n) (c : BitVec k)
    (hc : c ≠ 0) (hcz : combine xs c = 0) : ¬ Generates xs := by
  intro hg
  have hann (v : Fin n) : evaluate c (label xs v) = false := by
    rw [evaluate, ← combineOn_get, ← combine, hcz]
    change (0#n).getLsbD v.val = false
    exact BitVec.getLsbD_zero
  obtain ⟨j,hj⟩ := nonzero_coeff c hc
  obtain ⟨vs,hvs⟩ := hg (basisLabel j)
  have hh := eval_sumLabels_zero xs c hann vs
  rw [hvs, eval_basis, hj] at hh
  contradiction

theorem no_generating_of_restriction {n k m : Nat} (rows : Fin n → BitVec n) (base : Fin n)
    (restr : BitVec n → BitVec m) (hmk : 2^m < 2^k)
    (hinj : ∀ x y, Magic rows base x → Magic rows base y → restr x = restr y → x = y)
    (xs : Fin k → BitVec n) (h : ∀ i, Magic rows base (xs i)) : ¬ Generates xs := by
  obtain ⟨c,hc,hcz⟩ := dependent_magic rows base restr hmk hinj xs h
  exact dependence_prevents_generation xs c hc hcz


def rows12 (i : Fin 12) : BitVec 12 := (#[0x136, 0x509, 0x491, 0x292, 0x42d, 0x851, 0x4a0, 0x44c, 0xa03, 0x908, 0xd6, 0x320] : Array (BitVec 12))[i.val]!
theorem simple12 : ∀ i : Fin 12, adj rows12 i i = false := by decide
theorem symmetric12 : ∀ i j : Fin 12, adj rows12 i j = adj rows12 j i := by decide
theorem magicIdentity12 : ∀ i : Fin 12, weight rows12 i = 25 := by decide
def rm12 (i : Fin 11) : BitVec 12 := (#[0x401, 0x2, 0x404, 0x8, 0x410, 0x20, 0x440, 0x80, 0x500, 0x200, 0x800] : Array (BitVec 12))[i.val]!
def piv12 (i : Fin 11) : Nat := (#[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 11] : Array Nat)[i.val]!
def coeff12 (i : Fin 11) : List (Fin 12) := (#[[3, 4, 5, 6, 7, 8], [2, 3, 4, 6, 7, 10, 11], [2, 3, 6, 7, 8, 9, 10], [1, 2, 4, 6, 8, 9, 11], [3, 4, 5, 9, 10, 11], [2, 7, 8, 9, 10, 11], [2, 3, 5, 6, 7, 9, 10, 11], [1, 4, 5, 8, 10, 11], [1, 3, 4, 6, 11], [3, 5, 8, 10, 11], [1, 3, 4, 5, 6, 7, 8, 9]] : Array (List (Fin 12)))[i.val]!
def free12 : List Nat := [10]
theorem cert12 : ∀ j : Fin 11, comb rows12 0 (coeff12 j) = rm12 j := by decide
theorem pivLt12 : ∀ j : Fin 11, piv12 j < 12 := by decide
theorem pivBit12 : ∀ j : Fin 11, (rm12 j).getLsbD (piv12 j) = true := by decide
theorem support12 : ∀ (j : Fin 11) (i : Fin 12), (rm12 j).getLsbD i.val = true → i.val = piv12 j ∨ i.val ∈ free12 := by decide
theorem cover12 : ∀ i : Fin 12, i.val ∈ free12 ∨ ∃ j : Fin 11, i.val = piv12 j := by decide
theorem freeZero12 (x : BitVec 12) (h : Magic rows12 0 x) (hf : ∀ i ∈ free12, x.getLsbD i = false) : x = 0 :=
  free_zero_of_certificate rows12 0 rm12 piv12 coeff12 free12 cert12 pivLt12 pivBit12 support12 cover12 x h hf
def restriction12 (x : BitVec 12) : BitVec 1 := BitVec.ofBool (x.getLsbD 10)
theorem restriction_eq_free12 (x y : BitVec 12) (h : restriction12 x = restriction12 y) : ∀ i ∈ free12, x.getLsbD i = y.getLsbD i := by
  intro i hi
  simp [free12] at hi
  subst i
  have hh := congrArg (fun (v : BitVec 1) => v.getLsbD 0) h
  simpa [restriction12, BitVec.getLsbD_concat, BitVec.getLsbD_ofBool] using hh
theorem restrInj12 (x y : BitVec 12) (hx : Magic rows12 0 x) (hy : Magic rows12 0 y) (h : restriction12 x = restriction12 y) : x = y := by
  have hh := freeZero12 (x ^^^ y) (magic_xor rows12 0 x y hx hy) (by intro i hi; simp [BitVec.getLsbD_xor, restriction_eq_free12 x y h i hi])
  exact BitVec.xor_eq_zero_iff.mp hh
theorem noGenerating12 (xs : Fin 2 → BitVec 12) (h : ∀ i, Magic rows12 0 (xs i)) : ¬ Generates xs :=
  no_generating_of_restriction rows12 0 restriction12 (by decide) restrInj12 xs h
#print axioms simple12
#print axioms symmetric12
#print axioms magicIdentity12
#print axioms cert12
#print axioms freeZero12
#print axioms noGenerating12

def rows16 (i : Fin 16) : BitVec 16 := (#[0x5826, 0x6445, 0x9303, 0xbd0, 0x15a8, 0xa0d1, 0x8c2a, 0x2a38, 0x621c, 0x858c, 0x3252, 0xc0c9, 0xc415, 0x45a2, 0x3903, 0x1a64] : Array (BitVec 16))[i.val]!
theorem simple16 : ∀ i : Fin 16, adj rows16 i i = false := by decide
theorem symmetric16 : ∀ i j : Fin 16, adj rows16 i j = adj rows16 j i := by decide
theorem magicIdentity16 : ∀ i : Fin 16, weight rows16 i = 51 := by decide
theorem regular16 : ∀ i : Fin 16, degree rows16 i = 6 := by decide
def rm16 (i : Fin 13) : BitVec 16 := (#[0x101, 0xc102, 0x104, 0xc108, 0x110, 0xc120, 0x140, 0x8080, 0x8200, 0x4400, 0x8800, 0x5000, 0xa000] : Array (BitVec 16))[i.val]!
def piv16 (i : Fin 13) : Nat := (#[0, 1, 2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13] : Array Nat)[i.val]!
def coeff16 (i : Fin 13) : List (Fin 16) := (#[[1, 2, 10, 12], [1, 2, 3, 4, 5, 7, 8, 11], [3, 4, 5, 6, 7, 9, 12], [1, 3, 6, 7, 8, 9, 10, 11, 13], [1, 4, 5, 7, 8, 9, 13], [2, 3, 7, 9, 10, 12], [3, 5, 6, 7, 8, 9, 10, 12, 13], [1, 2, 3, 4, 5, 6, 9, 11], [1, 7, 8, 10, 12], [1, 2, 4, 8, 9, 11, 12, 13], [2, 4, 5, 6, 7, 8, 10], [2, 5, 6, 9, 10], [3, 4, 6, 10]] : Array (List (Fin 16)))[i.val]!
def free16 : List Nat := [8, 14, 15]
theorem cert16 : ∀ j : Fin 13, comb rows16 0 (coeff16 j) = rm16 j := by decide
theorem pivLt16 : ∀ j : Fin 13, piv16 j < 16 := by decide
theorem pivBit16 : ∀ j : Fin 13, (rm16 j).getLsbD (piv16 j) = true := by decide
theorem support16 : ∀ (j : Fin 13) (i : Fin 16), (rm16 j).getLsbD i.val = true → i.val = piv16 j ∨ i.val ∈ free16 := by decide
theorem cover16 : ∀ i : Fin 16, i.val ∈ free16 ∨ ∃ j : Fin 13, i.val = piv16 j := by decide
theorem freeZero16 (x : BitVec 16) (h : Magic rows16 0 x) (hf : ∀ i ∈ free16, x.getLsbD i = false) : x = 0 :=
  free_zero_of_certificate rows16 0 rm16 piv16 coeff16 free16 cert16 pivLt16 pivBit16 support16 cover16 x h hf
def restriction16 (x : BitVec 16) : BitVec 3 := ((BitVec.ofBool (x.getLsbD 15)).concat (x.getLsbD 14)).concat (x.getLsbD 8)
theorem restriction_eq_free16 (x y : BitVec 16) (h : restriction16 x = restriction16 y) : ∀ i ∈ free16, x.getLsbD i = y.getLsbD i := by
  intro i hi
  simp [free16] at hi
  rcases hi with rfl | rfl | rfl
  · have hh := congrArg (fun (v : BitVec 3) => v.getLsbD 0) h
    simpa [restriction16, BitVec.getLsbD_concat, BitVec.getLsbD_ofBool] using hh
  · have hh := congrArg (fun (v : BitVec 3) => v.getLsbD 1) h
    simpa [restriction16, BitVec.getLsbD_concat, BitVec.getLsbD_ofBool] using hh
  · have hh := congrArg (fun (v : BitVec 3) => v.getLsbD 2) h
    simpa [restriction16, BitVec.getLsbD_concat, BitVec.getLsbD_ofBool] using hh
theorem restrInj16 (x y : BitVec 16) (hx : Magic rows16 0 x) (hy : Magic rows16 0 y) (h : restriction16 x = restriction16 y) : x = y := by
  have hh := freeZero16 (x ^^^ y) (magic_xor rows16 0 x y hx hy) (by intro i hi; simp [BitVec.getLsbD_xor, restriction_eq_free16 x y h i hi])
  exact BitVec.xor_eq_zero_iff.mp hh
theorem noGenerating16 (xs : Fin 4 → BitVec 16) (h : ∀ i, Magic rows16 0 (xs i)) : ¬ Generates xs :=
  no_generating_of_restriction rows16 0 restriction16 (by decide) restrInj16 xs h
#print axioms simple16
#print axioms symmetric16
#print axioms magicIdentity16
#print axioms regular16
#print axioms cert16
#print axioms freeZero16
#print axioms noGenerating16

def rows32 (i : Fin 32) : BitVec 32 := (#[0x5aac2b72, 0xb133d195, 0x4e399c72, 0x91575eb0, 0xc5e4a60f, 0x879a790d, 0xdbe3985, 0x46e9c74a, 0xe14e70e3, 0x94ade499, 0x3947e29c, 0xb269d06d, 0x6f14296e, 0x76831771, 0x78d08faa, 0xaa5a4e96, 0xb8562e8e, 0x6a55a56a, 0x7c831759, 0xaf808be5, 0x7863d06e, 0xeb500ad7, 0x16b3cd98, 0x2f4c62f1, 0x5ea8157a, 0x85eab8a5, 0x93cc32f4, 0x81bfd445, 0xc5556e0b, 0x40bffd02, 0xb1367195, 0x5e298b3a] : Array (BitVec 32))[i.val]!
theorem simple32 : ∀ i : Fin 32, adj rows32 i i = false := by decide
theorem symmetric32 : ∀ i j : Fin 32, adj rows32 i j = adj rows32 j i := by decide
theorem magicIdentity32 : ∀ i : Fin 32, weight rows32 i = 264 := by decide
theorem regular32 : ∀ i : Fin 32, degree rows32 i = 16 := by decide
def rm32 (i : Fin 28) : BitVec 32 := (#[0xe0000001, 0x64000002, 0xa4000004, 0x20000008, 0x4000010, 0x64000020, 0x40000040, 0xc4000080, 0x4000100, 0x64000200, 0x4000400, 0xc4000800, 0xe0001000, 0x80002000, 0x4004000, 0x64008000, 0x4010000, 0x64020000, 0xe0040000, 0x64080000, 0xa4100000, 0xc4200000, 0xe0400000, 0x64800000, 0xe1000000, 0x66000000, 0x28000000, 0x50000000] : Array (BitVec 32))[i.val]!
def piv32 (i : Fin 28) : Nat := (#[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 27, 28] : Array Nat)[i.val]!
def coeff32 (i : Fin 28) : List (Fin 32) := (#[[1, 2, 3, 5, 9, 10, 12, 13, 15, 18, 19, 20, 23, 26], [1, 6, 8, 9, 10, 12, 13, 15, 16, 18, 19, 20, 21, 22, 24, 25, 26, 27], [2, 5, 6, 8, 11, 13, 18, 19, 20, 22, 23, 26, 27, 28], [1, 2, 4, 6, 7, 13, 15, 17, 19, 20, 21, 22, 25, 26, 27], [4, 6, 8, 9, 11, 12, 13, 15, 16, 18, 19, 20, 21, 22, 24, 25, 26, 27, 28], [1, 3, 4, 8, 9, 10, 11, 13, 15, 18, 24, 27], [3, 5, 8, 9, 14, 18, 23, 24, 26, 28], [5, 6, 7, 9, 12, 13, 14, 21, 24, 26, 27], [3, 5, 7, 12, 13, 18, 19, 21, 23], [2, 3, 5, 10, 11, 13, 14, 15, 16, 20, 22, 28], [1, 3, 6, 8, 10, 12, 14, 20, 21, 22, 23, 24, 26, 27], [2, 3, 4, 6, 8, 11, 12, 15, 19, 22, 23, 24, 26, 27, 28], [1, 4, 7, 8, 10, 11, 14, 15, 20, 22, 24], [3, 10, 11, 14, 17, 20, 22, 23, 26], [1, 2, 3, 4, 9, 11, 12, 17, 20, 23, 27], [2, 5, 6, 7, 9, 10, 12, 13, 17, 20, 25, 28], [2, 3, 6, 7, 9, 10, 11, 13, 18, 24, 27], [5, 6, 8, 9, 16, 17, 19, 20, 21, 22, 23, 25, 26], [1, 2, 4, 5, 6, 8, 16, 20, 23, 25, 27], [6, 7, 8, 10, 13, 20, 21, 22, 25, 27], [6, 7, 9, 11, 12, 14, 15, 18, 19, 21, 22, 24, 25, 27], [1, 4, 5, 6, 7, 9, 10, 13, 14, 15, 16, 17, 21, 25, 26], [3, 5, 7, 8, 12, 13, 14, 15, 16, 21, 24, 25, 26, 27], [2, 3, 5, 9, 10, 11, 15, 16, 17, 18, 19, 20, 22, 23, 24, 25, 26, 27], [1, 4, 5, 6, 7, 10, 11, 12, 16, 20, 22, 23, 27, 28], [2, 6, 7, 10, 11, 13, 15, 18, 19, 20, 28], [3, 8, 9, 15, 17, 18, 21, 22, 24, 25, 26, 28], [1, 5, 6, 7, 8, 10, 14, 16, 17, 19, 20, 21, 23, 24, 26, 27]] : Array (List (Fin 32)))[i.val]!
def free32 : List Nat := [26, 29, 30, 31]
theorem cert32 : ∀ j : Fin 28, comb rows32 0 (coeff32 j) = rm32 j := by decide
theorem pivLt32 : ∀ j : Fin 28, piv32 j < 32 := by decide
theorem pivBit32 : ∀ j : Fin 28, (rm32 j).getLsbD (piv32 j) = true := by decide
theorem support32 : ∀ (j : Fin 28) (i : Fin 32), (rm32 j).getLsbD i.val = true → i.val = piv32 j ∨ i.val ∈ free32 := by decide
theorem cover32 : ∀ i : Fin 32, i.val ∈ free32 ∨ ∃ j : Fin 28, i.val = piv32 j := by decide
theorem freeZero32 (x : BitVec 32) (h : Magic rows32 0 x) (hf : ∀ i ∈ free32, x.getLsbD i = false) : x = 0 :=
  free_zero_of_certificate rows32 0 rm32 piv32 coeff32 free32 cert32 pivLt32 pivBit32 support32 cover32 x h hf
def restriction32 (x : BitVec 32) : BitVec 4 := (((BitVec.ofBool (x.getLsbD 31)).concat (x.getLsbD 30)).concat (x.getLsbD 29)).concat (x.getLsbD 26)
theorem restriction_eq_free32 (x y : BitVec 32) (h : restriction32 x = restriction32 y) : ∀ i ∈ free32, x.getLsbD i = y.getLsbD i := by
  intro i hi
  simp [free32] at hi
  rcases hi with rfl | rfl | rfl | rfl
  · have hh := congrArg (fun (v : BitVec 4) => v.getLsbD 0) h
    simpa [restriction32, BitVec.getLsbD_concat, BitVec.getLsbD_ofBool] using hh
  · have hh := congrArg (fun (v : BitVec 4) => v.getLsbD 1) h
    simpa [restriction32, BitVec.getLsbD_concat, BitVec.getLsbD_ofBool] using hh
  · have hh := congrArg (fun (v : BitVec 4) => v.getLsbD 2) h
    simpa [restriction32, BitVec.getLsbD_concat, BitVec.getLsbD_ofBool] using hh
  · have hh := congrArg (fun (v : BitVec 4) => v.getLsbD 3) h
    simpa [restriction32, BitVec.getLsbD_concat, BitVec.getLsbD_ofBool] using hh
theorem restrInj32 (x y : BitVec 32) (hx : Magic rows32 0 x) (hy : Magic rows32 0 y) (h : restriction32 x = restriction32 y) : x = y := by
  have hh := freeZero32 (x ^^^ y) (magic_xor rows32 0 x y hx hy) (by intro i hi; simp [BitVec.getLsbD_xor, restriction_eq_free32 x y h i hi])
  exact BitVec.xor_eq_zero_iff.mp hh
theorem noGenerating32 (xs : Fin 5 → BitVec 32) (h : ∀ i, Magic rows32 0 (xs i)) : ¬ Generates xs :=
  no_generating_of_restriction rows32 0 restriction32 (by decide) restrInj32 xs h
#print axioms simple32
#print axioms symmetric32
#print axioms magicIdentity32
#print axioms regular32
#print axioms cert32
#print axioms freeZero32
#print axioms noGenerating32

/-- Encoding arbitrary functions on the finite vertex set (not just chosen labels). -/
def encode {n : Nat} (f : Fin n → Bool) : BitVec n :=
  (BitVec.ofBoolListLE (List.ofFn f)).cast (by simp)

theorem encode_bit {n : Nat} (f : Fin n → Bool) (v : Fin n) :
    (encode f).getLsbD v.val = f v := by
  simp only [encode, BitVec.getLsbD_cast, BitVec.getLsbD_ofBoolListLE, List.getD_eq_getElem?_getD, List.getElem?_ofFn]
  simp [v.isLt]

/-- The actual sum of the j-th binary coordinate over the open neighborhood. -/
def binarySumOn {n k : Nat} (rows : Fin n → BitVec n) (f : Fin n → Fin k → Bool)
    (v : Fin n) (j : Fin k) : List Nat → Bool
  | [] => false
  | u :: us => (if h : u < n then adj rows v ⟨u,h⟩ && f ⟨u,h⟩ j else false) ^^ binarySumOn rows f v j us

def binarySum {n k : Nat} (rows : Fin n → BitVec n) (f : Fin n → Fin k → Bool)
    (v : Fin n) (j : Fin k) : Bool := binarySumOn rows f v j (List.range n)

theorem dotOn_encode {n k : Nat} (rows : Fin n → BitVec n) (f : Fin n → Fin k → Bool)
    (v : Fin n) (j : Fin k) (us : List Nat) (h : ∀ u ∈ us, u < n) :
    dotOn (rows v) (encode (fun u => f u j)) us = binarySumOn rows f v j us := by
  induction us with
  | nil => rfl
  | cons u us ih =>
    have hu := h u (by simp)
    have ht : ∀ w ∈ us, w < n := fun w hw => h w (by simp [hw])
    simp only [dotOn, binarySumOn, dite_eq_left hu, adj, ih ht]
    rw [show (encode (fun w => f w j)).getLsbD u = f ⟨u,hu⟩ j from encode_bit _ ⟨u,hu⟩]

theorem dot_encode {n k : Nat} (rows : Fin n → BitVec n) (f : Fin n → Fin k → Bool)
    (v : Fin n) (j : Fin k) : dot (rows v) (encode (fun u => f u j)) = binarySum rows f v j :=
  dotOn_encode rows f v j _ (by intro u hu; simpa using hu)

def sumMap {n k : Nat} (f : Fin n → Fin k → Bool) : List (Fin n) → Fin k → Bool
  | [] => fun _ => false
  | v :: vs => fun j => f v j ^^ sumMap f vs j

theorem sumMap_encode {n k : Nat} (f : Fin n → Fin k → Bool) (vs : List (Fin n)) :
    sumLabels (fun j => encode (fun v => f v j)) vs = sumMap f vs := by
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    funext j
    simp only [sumLabels, sumMap, label, encode_bit, ih]

def GeneratesMap {n k : Nat} (f : Fin n → Fin k → Bool) : Prop :=
  ∀ y : Fin k → Bool, ∃ vs : List (Fin n), sumMap f vs = y

theorem noGeneratingMap {n k : Nat} (rows : Fin n → BitVec n) (base : Fin n)
    (obstruction : ∀ xs : Fin k → BitVec n, (∀ j, Magic rows base (xs j)) → ¬ Generates xs)
    (f : Fin n → Fin k → Bool)
    (hm : ∀ j v, binarySum rows f v j = binarySum rows f base j) : ¬ GeneratesMap f := by
  intro hg
  let xs : Fin k → BitVec n := fun j => encode (fun v => f v j)
  apply obstruction xs
  · intro j v
    change dot (rows v) (encode (fun u => f u j)) = dot (rows base) (encode (fun u => f u j))
    rw [dot_encode, dot_encode]
    exact hm j v
  · intro y
    obtain ⟨vs,hvs⟩ := hg y
    exact ⟨vs, (sumMap_encode f vs).trans hvs⟩

/-- Full order-12 group, isomorphic to C2 × C6. The ternary coordinate
    is unrestricted in the obstruction (projection preserves generation). -/
abbrev G12 := (Fin 2 → Bool) × Fin 3

def sumFull12 (f : Fin 12 → G12) (vs : List (Fin 12)) : G12 :=
  (sumMap (fun v => (f v).1) vs, vs.foldr (fun v a => (f v).2 + a) 0)

def ternarySumOn (f : Fin 12 → G12) (v : Fin 12) : List (Fin 12) → Fin 3
  | [] => 0
  | u :: us => (if adj rows12 v u then (f u).2 else 0) + ternarySumOn f v us

def MagicFull12 (f : Fin 12 → G12) : Prop :=
  (∀ j v, binarySum rows12 (fun u => (f u).1) v j = binarySum rows12 (fun u => (f u).1) 0 j) ∧
  (∀ v, ternarySumOn f v (List.finRange 12) = ternarySumOn f 0 (List.finRange 12))

def GeneratesFull12 (f : Fin 12 → G12) : Prop :=
  ∀ y : G12, ∃ vs : List (Fin 12), sumFull12 f vs = y

theorem noGeneratingFull12 (f : Fin 12 → G12) (hm : MagicFull12 f) : ¬ GeneratesFull12 f := by
  intro hg
  apply noGeneratingMap rows12 0 noGenerating12 (fun v => (f v).1) hm.1
  intro y
  obtain ⟨vs,hvs⟩ := hg (y,0)
  exact ⟨vs, congrArg Prod.fst hvs⟩

theorem noGeneratingMap16 (f : Fin 16 → Fin 4 → Bool)
    (hm : ∀ j v, binarySum rows16 f v j = binarySum rows16 f 0 j) : ¬ GeneratesMap f :=
  noGeneratingMap rows16 0 noGenerating16 f hm

theorem noGeneratingMap32 (f : Fin 32 → Fin 5 → Bool)
    (hm : ∀ j v, binarySum rows32 f v j = binarySum rows32 f 0 j) : ¬ GeneratesMap f :=
  noGeneratingMap rows32 0 noGenerating32 f hm

#print axioms noGeneratingFull12
#print axioms noGeneratingMap16
#print axioms noGeneratingMap32

end Batal40
