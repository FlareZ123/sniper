import Std
namespace QConn8
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Literal 4-bit vectors and 16-bit membership masks.
def vectors (s : Nat) := (List.range 16).filter (fun x => s.testBit x)
def closed (s : Nat) := s.testBit 0 && (vectors s).all (fun x => (vectors s).all (fun y => s.testBit (x ^^^ y)))
def catalogue : List Nat := [1,3,5,9,15,17,33,51,65,85,105,129,153,165,195,255,257,513,771,1025,1285,1545,2049,2313,2565,3075,3855,4097,4369,4641,5185,6273,8193,8481,8721,9345,10305,12291,13107,15555,16385,16705,17025,17425,18465,20485,21845,23205,24585,26265,26985,32769,33153,33345,33825,34833,36873,38505,39321,40965,42405,43605,49155,50115,52275,61455,65535]

-- Adjoin a vector to a linear space; explicitly add all its translates.
def encode : List Nat → Nat
  | [] => 0
  | x :: xs => 2^x ||| encode xs

theorem encode_bit (l : List Nat) (i : Nat) : (encode l).testBit i = true ↔ i ∈ l := by
  induction l with
  | nil => simp [encode]
  | cons x xs ih =>
    simp only [encode, Nat.testBit_or, Nat.testBit_two_pow, Bool.or_eq_true, decide_eq_true_eq, ih, List.mem_cons]
    exact or_congr ⟨Eq.symm, Eq.symm⟩ Iff.rfl

theorem mem_vectors (s i : Nat) : i ∈ vectors s ↔ i < 16 ∧ s.testBit i = true := by
  simp [vectors, List.mem_filter, List.mem_range]

def adjoin (s x : Nat) := encode (vectors s ++ (vectors s).map (fun y => x ^^^ y))

theorem adjoin_bit (s x i : Nat) : (adjoin s x).testBit i = true ↔
    (i < 16 ∧ s.testBit i = true) ∨ ∃ y, y < 16 ∧ s.testBit y = true ∧ x ^^^ y = i := by
  simp [adjoin, encode_bit, List.mem_append, List.mem_map, mem_vectors, and_assoc]

-- A finite family containing zero and closed under adjoining every vector
-- necessarily contains every linear subspace. Check closure, not 65536 masks.
theorem closureTable : catalogue.all (fun s => (List.range 16).all (fun x => catalogue.contains (adjoin s x))) = true := by decide

theorem closed_zero (s : Nat) (h : closed s = true) : s.testBit 0 = true := (Bool.and_eq_true_iff.mp h).1

theorem closed_xor (s x y : Nat) (h : closed s = true) (hx : x < 16) (hy : y < 16)
    (hxs : s.testBit x = true) (hys : s.testBit y = true) : s.testBit (x ^^^ y) = true := by
  exact List.all_eq_true.mp (List.all_eq_true.mp (Bool.and_eq_true_iff.mp h).2 x ((mem_vectors _ _).mpr ⟨hx,hxs⟩)) y ((mem_vectors _ _).mpr ⟨hy,hys⟩)

def build (s : Nat) : List Nat → Nat
  | [] => 1
  | x :: xs => if s.testBit x then adjoin (build s xs) x else build s xs

theorem build_catalogue (s : Nat) (l : List Nat) (h : ∀ x ∈ l, x < 16) : build s l ∈ catalogue := by
  induction l with
  | nil => change 1 ∈ catalogue; decide
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [build]
    split
    · exact List.contains_iff_mem.mp (List.all_eq_true.mp (List.all_eq_true.mp closureTable (build s xs) ht) x (List.mem_range.mpr hx))
    · exact ht

theorem build_zero (s : Nat) (l : List Nat) : (build s l).testBit 0 = true := by
  induction l with
  | nil => change (1 : Nat).testBit 0 = true; decide
  | cons x xs ih =>
    simp only [build]
    split
    · exact (adjoin_bit _ _ _).mpr (Or.inl ⟨by decide,ih⟩)
    · exact ih

theorem build_contains (s : Nat) (l : List Nat) (i : Nat) (hi : i < 16)
    (hs : s.testBit i = true) (hm : i ∈ l) : (build s l).testBit i = true := by
  induction l with
  | nil => simp at hm
  | cons x xs ih =>
    rcases List.mem_cons.mp hm with he | ht
    · subst x
      simp only [build,hs,ite_true]
      exact (adjoin_bit _ _ _).mpr (Or.inr ⟨0,by decide,build_zero s xs,Nat.xor_zero i⟩)
    · have htail := ih ht
      simp only [build]
      split
      · exact (adjoin_bit _ _ _).mpr (Or.inl ⟨hi,htail⟩)
      · exact htail

theorem build_subset (s : Nat) (l : List Nat) (hs : closed s = true)
    (hl : ∀ x ∈ l, x < 16) (i : Nat) (hi : (build s l).testBit i = true) : s.testBit i = true := by
  induction l generalizing i with
  | nil =>
    have he : i = 0 := by
      change (1 : Nat).testBit i = true at hi
      by_cases h : i = 0
      · exact h
      · have hp : 2^1 ≤ 2^i := Nat.pow_le_pow_right (by decide) (by omega)
        have hlt : 1 < 2^i := by omega
        rw [Nat.testBit_lt_two_pow hlt] at hi
        contradiction
    subst i
    exact closed_zero s hs
  | cons x xs ih =>
    have hx := hl x (by simp)
    have hxs : ∀ y ∈ xs, y < 16 := fun y hy => hl y (by simp [hy])
    simp only [build] at hi
    split at hi
    next hxb =>
      rcases (adjoin_bit _ _ _).mp hi with h | ⟨y,hy,hyb,he⟩
      · exact ih hxs i h.2
      · subst i
        exact closed_xor s x y hs hx hy (by simpa using hxb) (ih hxs y hyb)
    next _ => exact ih hxs i hi

theorem build_exact (s : Nat) (hs : closed s = true) (hb : s < 65536) : build s (List.range 16) = s := by
  apply Nat.eq_of_testBit_eq
  intro i
  cases h : s.testBit i with
  | false =>
    cases h' : (build s (List.range 16)).testBit i with
    | false => rfl
    | true =>
      have hc := build_subset s (List.range 16) hs (fun x hm => List.mem_range.mp hm) i h'
      rw [h] at hc
      contradiction
  | true =>
    have hi : i < 16 := by
      by_cases hn : i < 16
      · exact hn
      · have hp : 2^16 ≤ 2^i := Nat.pow_le_pow_right (by decide) (by omega)
        have hlt : s < 2^i := by omega
        have hc := Nat.testBit_lt_two_pow hlt
        rw [h] at hc
        contradiction
    exact build_contains s (List.range 16) i hi h (List.mem_range.mpr hi)

theorem catalogueValid : catalogue.all (fun s => decide (s < 65536) && closed s) = true := by decide

theorem exactSpaces (s : Nat) : s ∈ catalogue ↔ s < 65536 ∧ closed s = true := by
  constructor
  · intro hm
    have h := Bool.and_eq_true_iff.mp (List.all_eq_true.mp catalogueValid s hm)
    exact ⟨of_decide_eq_true h.1,h.2⟩
  · intro ⟨hb,hs⟩
    have h := build_catalogue s (List.range 16) (fun x hm => List.mem_range.mp hm)
    rw [build_exact s hs hb] at h
    exact h

def dim (s : Nat) := Nat.log2 (vectors s).length
def inc (a b : Nat) := (a &&& b) == a
def ex (s : Nat) := s == 15 || s == 4369 || s == 33825
def r (s : Nat) : Nat := if ex s then 1 else min 2 (dim s)
-- Span of a set containing zero: rank 0 exactly {0}, rank 1 exactly
-- a nonzero subset of a special plane or a single nonzero vector.
def spanRank (s : Nat) := if s == 1 then 0 else if ((s-1) &&& (s-2)) == 0 || inc s 15 || inc s 4369 || inc s 33825 then 1 else 2

def dot (x y : Nat) := ((List.range 4).filter (fun i => x.testBit i && y.testBit i)).length % 2 == 1
def orth (s : Nat) := (List.range 16).foldl (fun m x => if (vectors s).all (fun y => !(dot x y)) then m ||| (1 <<< x) else m) 0
def dual (s : Nat) := dim s + r (orth s) - 2

def circuit (f : Nat → Nat) (s : Nat) := decide (f s < dim s) && catalogue.all (fun a => if a != s && inc a s then f a == dim a else true)
def related (f : Nat → Nat) (x y : Nat) := x == y || catalogue.any (fun s => circuit f s && s.testBit x && s.testBit y)
def transitive (f : Nat → Nat) : Prop := ∀ x y z : Fin 15, related f (x.val+1) (y.val+1) = true → related f (y.val+1) (z.val+1) = true → related f (x.val+1) (z.val+1) = true

def rankAxioms (f : Nat → Nat) : Prop :=
  (∀ a, a ∈ catalogue → f a ≤ dim a) ∧
  (∀ a b, a ∈ catalogue → b ∈ catalogue → inc a b = true → f a ≤ f b) ∧
  (∀ a b, a ∈ catalogue → b ∈ catalogue → spanRank (a ||| b) + f (a &&& b) ≤ f a + f b)

-- Direct rank on closed masks agrees with the rank-of-span formula.
theorem spanAgrees : catalogue.all (fun s => spanRank s == r s) = true := by decide

theorem checks :
  (catalogue.all (fun a => decide (r a ≤ dim a))) = true ∧
  (catalogue.all (fun a => catalogue.all (fun b => if inc a b then decide (r a ≤ r b) else true))) = true ∧
  (catalogue.all (fun a => catalogue.all (fun b => decide (spanRank (a ||| b) + r (a &&& b) ≤ r a + r b)))) = true := by decide

theorem actualRank : rankAxioms r := by
  refine ⟨?_, ?_, ?_⟩
  · intro a ha
    exact of_decide_eq_true (List.all_eq_true.mp checks.1 a ha)
  · intro a b ha hb h
    have g := List.all_eq_true.mp (List.all_eq_true.mp checks.2.1 a ha) b hb
    simp [h] at g
    exact g
  · intro a b ha hb
    exact of_decide_eq_true (List.all_eq_true.mp (List.all_eq_true.mp checks.2.2 a ha) b hb)

theorem selfDualCheck : catalogue.all (fun a => dual a == r a) = true := by decide
theorem dualFormula (s : Nat) (hs : s ∈ catalogue) : dual s = r s := by
  exact beq_iff_eq.mp (List.all_eq_true.mp selfDualCheck s hs)

theorem witness : related r 1 2 = true ∧ related r 2 4 = true ∧ related r 1 4 = false := by decide
theorem witnessDual : related dual 1 2 = true ∧ related dual 2 4 = true ∧ related dual 1 4 = false := by decide

theorem literalC54 : rankAxioms r ∧ r 65535 = 2 ∧
    (∀ s, s < 65536 → closed s = true → dual s = r s) ∧ ¬ transitive r ∧ ¬ transitive dual := by
  refine ⟨actualRank, by decide, ?_, ?_, ?_⟩
  · intro s hs hc
    exact dualFormula s ((exactSpaces s).mpr ⟨hs,hc⟩)
  · intro h
    have he := h 0 1 3 witness.1 witness.2.1
    change related r 1 4 = true at he
    rw [witness.2.2] at he
    contradiction
  · intro h
    have he := h 0 1 3 witnessDual.1 witnessDual.2.1
    change related dual 1 4 = true at he
    rw [witnessDual.2.2] at he
    contradiction

#print axioms closureTable
#print axioms exactSpaces
#print axioms spanAgrees
#print axioms literalC54
end QConn8
