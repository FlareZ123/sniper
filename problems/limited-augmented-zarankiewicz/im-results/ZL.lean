import Std
namespace ZL
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- n-bit row masks; only bits indexed by columns are counted.
def weight (n r : Nat) : Nat := ((List.range n).filter r.testBit).length
def rowSum (n : Nat) (rows : List Nat) : Nat := (rows.map (weight n)).sum
def compatible (n r s : Nat) : Bool := weight n (r &&& s) <= 1

-- A normalized base has nondecreasing row masks and no two rows share >1 column.
def RowsValid (n : Nat) (lo : Nat) (prev : List Nat) : List Nat → Prop
  | [] => True
  | r :: rs => r < 2^n ∧ lo ≤ r ∧ prev.all (compatible n r) = true ∧ RowsValid n r (r :: prev) rs

def checkBases (n : Nat) (P : List Nat → Bool) : Nat → Nat → List Nat → Bool
  | 0, _, prev => P prev.reverse
  | k+1, lo, prev => (List.range (2^n)).all fun r =>
      if lo ≤ r ∧ prev.all (compatible n r) = true then
        checkBases n P k r (r :: prev)
      else true

theorem checkBases_sound (n : Nat) (P : List Nat → Bool) (rows : List Nat) :
    ∀ (lo : Nat) (prev : List Nat), RowsValid n lo prev rows →
      checkBases n P rows.length lo prev = true → P (prev.reverse ++ rows) = true := by
  induction rows with
  | nil => intro lo prev _ h; simpa [checkBases] using h
  | cons r rs ih =>
    intro lo prev hv h
    rcases hv with ⟨hr, hlo, hc, hv⟩
    have h' := (List.all_eq_true.mp (by simpa only [List.length_cons, checkBases] using h)) r (List.mem_range.mpr hr)
    simp only [hlo, hc, and_self, ite_true] at h'
    have h'' := ih r (r::prev) hv h'
    simpa [List.reverse_cons, List.append_assoc] using h''

-- A finite cell set is represented by a natural-number bit mask.
def cell (n i j : Nat) : Nat := 2^(i*n+j)
def baseMask (n : Nat) (rows : List Nat) : Nat :=
  (rows.zipIdx).foldl (fun acc (r,i) => acc ||| (r <<< (i*n))) 0

structure Edge where
  a : Nat
  b : Nat
  mask : Nat
  forbidden : List Nat
  deriving DecidableEq, Repr

def mkEdge (m n a b : Nat) : Edge :=
  let i := a/n; let j := a%n; let p := b/n; let q := b%n
  let opposite := if i ≠ p ∧ j ≠ q then [cell n i q ||| cell n p j] else []
  let five := (List.range m).flatMap fun k =>
    if k=i ∨ k=p then [] else
      ((List.range n).filter fun l => l != j && l != q).map fun l =>
        cell n k l ||| cell n k j ||| cell n k q ||| cell n i l ||| cell n p l
  ⟨a,b,2^a ||| 2^b,opposite++five⟩

def unionMask : List Edge → Nat
  | [] => 0
  | e::es => e.mask ||| unionMask es

def bitsLE (a b : Nat) : Prop := ∀ i, a.testBit i = true → b.testBit i = true

theorem bitsLE_refl (a : Nat) : bitsLE a a := fun _ h => h
theorem bitsLE_trans {a b c : Nat} (h₁ : bitsLE a b) (h₂ : bitsLE b c) : bitsLE a c :=
  fun i h => h₂ i (h₁ i h)

theorem bitsLE_or_left (a b : Nat) : bitsLE a (a ||| b) := by
  intro i h; simp [Nat.testBit_or,h]

theorem bitsLE_or_right (a b : Nat) : bitsLE b (a ||| b) := by
  intro i h; simp [Nat.testBit_or,h]

theorem bitsLE_or_mono {a b c d : Nat} (h₁ : bitsLE a c) (h₂ : bitsLE b d) : bitsLE (a|||b) (c|||d) := by
  intro i h
  rw [Nat.testBit_or, Bool.or_eq_true] at h ⊢
  exact h.elim (fun h => Or.inl (h₁ i h)) (fun h => Or.inr (h₂ i h))

theorem bitsLE_iff_and (a b : Nat) : bitsLE a b ↔ a &&& b = a := by
  constructor
  · intro h; apply Nat.eq_of_testBit_eq; intro i
    rw [Nat.testBit_and]; cases ha : a.testBit i
    · simp
    · simp [h i ha]
  · intro h i hi
    have h' := congrArg (fun x => Nat.testBit x i) h
    simpa [Nat.testBit_and, hi] using h'

theorem unionMask_sublist {s t : List Edge} (h : s.Sublist t) : bitsLE (unionMask s) (unionMask t) := by
  induction h with
  | slnil => exact bitsLE_refl 0
  | cons a h ih => exact bitsLE_trans ih (bitsLE_or_right _ _)
  | cons_cons a h ih => exact bitsLE_or_mono (bitsLE_refl _) ih

-- Pairwise disjoint halves, and no forbidden occupied cell pattern for any selected pair.
def valid (base : Nat) (es : List Edge) : Bool :=
  decide (es.Pairwise fun e f => e.mask &&& f.mask = 0) &&
  es.all (fun e => e.forbidden.all fun f => (f &&& (base ||| unionMask es)) != f)

theorem valid_sublist {base : Nat} {s t : List Edge} (hs : s.Sublist t) (ht : valid base t = true) : valid base s = true := by
  simp only [valid, Bool.and_eq_true, decide_eq_true_eq] at ht ⊢
  refine ⟨ht.1.sublist hs, ?_⟩
  apply List.all_eq_true.mpr; intro e he
  apply List.all_eq_true.mpr; intro f hf
  have h := List.all_eq_true.mp (List.all_eq_true.mp ht.2 e (hs.subset he)) f hf
  simp only [bne_iff_ne] at h ⊢
  intro contra
  apply h
  apply (bitsLE_iff_and _ _).mp
  exact bitsLE_trans ((bitsLE_iff_and _ _).mpr contra) (bitsLE_or_mono (bitsLE_refl _) (unionMask_sublist hs))

-- All unordered pairs of distinct base holes; individually impossible pairs are pruned.
def candidates (m n base : Nat) : List Edge :=
  (List.range (m*n)).flatMap fun a =>
    if base.testBit a then [] else
      ((List.range (m*n)).filter fun b => a < b && !base.testBit b).map (mkEdge m n a)

def search (base : Nat) : List Edge → List Edge → Nat → Bool
  | _, chosen, 0 => valid base chosen
  | [], _, _+1 => false
  | e::es, chosen, k+1 =>
    if valid base (chosen++[e]) then
      search base es (chosen++[e]) k || search base es chosen (k+1)
    else search base es chosen (k+1)

theorem search_complete (base : Nat) {s t : List Edge} (hs : s.Sublist t) :
    ∀ chosen : List Edge, valid base (chosen++s) = true → search base t chosen s.length = true := by
  induction hs with
  | slnil => intro chosen h; simpa [search] using h
  | @cons s t e hs ih =>
    intro chosen h
    cases s with
    | nil => simpa [search] using h
    | cons f fs =>
      have h' := ih chosen h
      simp only [List.length_cons] at h'
      simp only [List.length_cons, search]
      split
      · rw [h']; simp
      · exact h'
  | @cons_cons s t e hs ih =>
    intro chosen h
    have hpre : (chosen++[e]).Sublist (chosen++(e::s)) :=
      List.Sublist.append (List.Sublist.refl _) (List.Sublist.cons_cons _ (List.nil_sublist _))
    have hvalid := valid_sublist hpre h
    have h' := ih (chosen++[e]) (by simpa [List.append_assoc] using h)
    simp [search, hvalid, h']

def check (m n z k : Nat) (rows : List Nat) : Bool :=
  let w := rowSum n rows
  if w > z then false
  else if w < z then true
  else let b := baseMask n rows
       !search b (candidates m n b) [] k

-- The universal statement is for normalized row masks and an ordered sublist of all pairs.
theorem bound_from_check (m n z k : Nat) (hcheck : checkBases n (check m n z k) m 0 [] = true)
    (rows : List Nat) (hlen : rows.length = m) (hrows : RowsValid n 0 [] rows) :
    rowSum n rows ≤ z ∧ (rowSum n rows = z → ∀ es : List Edge,
      es.Sublist (candidates m n (baseMask n rows)) → valid (baseMask n rows) es = true → es.length < k) := by
  have hc := checkBases_sound n (check m n z k) rows 0 [] hrows (by simpa [hlen] using hcheck)
  simp only [List.reverse_nil,List.nil_append] at hc
  constructor
  · by_cases h : rowSum n rows ≤ z
    · exact h
    · have h' : rowSum n rows > z := by omega
      simp [check,h'] at hc
  · intro hz es hsub hv
    have hno : search (baseMask n rows) (candidates m n (baseMask n rows)) [] k = false := by
      simpa [check,hz] using hc
    by_cases h : es.length < k
    · exact h
    · have hle : k ≤ es.length := by omega
      have hs := List.take_sublist k es
      have hvalid := valid_sublist hs hv
      have hyes := search_complete (baseMask n rows) (hs.trans hsub) [] (by simpa using hvalid)
      simp [List.length_take, Nat.min_eq_left hle, hno] at hyes

-- Concrete exhaustive computation. Search cannot succeed for the first forbidden size.
theorem cert55 : checkBases 5 (check 5 5 12 4) 5 0 [] = true := by native_decide

def Upper (m n z k : Nat) : Prop := ∀ (rows : List Nat), rows.length = m → RowsValid n 0 [] rows →
    rowSum n rows ≤ z ∧ (rowSum n rows = z → ∀ es : List Edge,
      es.Sublist (candidates m n (baseMask n rows)) → valid (baseMask n rows) es = true → es.length < k)

theorem upper55 : Upper 5 5 12 4 := bound_from_check 5 5 12 4 cert55

theorem cert65 : checkBases 5 (check 6 5 14 4) 6 0 [] = true := by native_decide

theorem upper65 : Upper 6 5 14 4 := bound_from_check 6 5 14 4 cert65

theorem cert66 : checkBases 6 (check 6 6 16 5) 6 0 [] = true := by native_decide

theorem upper66 : Upper 6 6 16 5 := bound_from_check 6 6 16 5 cert66

#print axioms upper55
#print axioms upper65
#print axioms upper66

end ZL
