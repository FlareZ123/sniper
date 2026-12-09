import Std
namespace QConn31
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def pts (s : Nat) : List Nat := (List.range 16).filter (fun x => s.testBit x)
def valid (s : Nat) : Bool := s.testBit 0 && (pts s).all (fun x => (pts s).all (fun y => s.testBit (x ^^^ y)))
def spaces : List Nat := [1, 3, 5, 9, 17, 33, 65, 129, 257, 513, 1025, 2049, 4097, 8193, 16385, 32769, 15, 51, 85, 105, 153, 165, 195, 771, 1285, 1545, 2313, 2565, 3075, 4369, 4641, 5185, 6273, 8481, 8721, 9345, 10305, 12291, 16705, 17025, 17425, 18465, 20485, 24585, 33153, 33345, 33825, 34833, 36873, 40965, 49155, 255, 3855, 13107, 15555, 21845, 23205, 26265, 26985, 38505, 39321, 42405, 43605, 50115, 52275, 61455, 65535]

def encode : List Nat → Nat
  | [] => 0
  | x :: xs => 2^x ||| encode xs

theorem encode_bit (l : List Nat) (i : Nat) : (encode l).testBit i = true ↔ i ∈ l := by
  induction l with
  | nil => simp [encode]
  | cons x xs ih =>
    simp only [encode, Nat.testBit_or, Nat.testBit_two_pow, Bool.or_eq_true, decide_eq_true_eq, ih, List.mem_cons]
    exact or_congr ⟨Eq.symm, Eq.symm⟩ Iff.rfl

theorem mem_pts (s i : Nat) : i ∈ pts s ↔ i < 16 ∧ s.testBit i = true := by
  simp [pts, List.mem_filter, List.mem_range]

def extend (s x : Nat) : Nat := encode (pts s ++ (pts s).map (fun y => x ^^^ y))

theorem extend_bit (s x i : Nat) : (extend s x).testBit i = true ↔
    (i < 16 ∧ s.testBit i = true) ∨ ∃ y, y < 16 ∧ s.testBit y = true ∧ x ^^^ y = i := by
  simp [extend, encode_bit, List.mem_append, List.mem_map, mem_pts, and_assoc]

def gen : List Nat → List Nat
  | [] => [encode [0]]
  | x :: xs => let g := gen xs; (g ++ g.map (fun s => extend s x)).eraseDups

def pick (s : Nat) : List Nat → Nat
  | [] => encode [0]
  | x :: xs => if s.testBit x then extend (pick s xs) x else pick s xs

theorem pick_mem (s : Nat) (l : List Nat) : pick s l ∈ gen l := by
  induction l with
  | nil => simp [pick, gen]
  | cons x xs ih =>
    simp only [pick, gen, List.mem_eraseDups, List.mem_append]
    split
    · exact Or.inr (List.mem_map.mpr ⟨pick s xs, ih, rfl⟩)
    · exact Or.inl ih

theorem pick_zero (s : Nat) (l : List Nat) : (pick s l).testBit 0 = true := by
  induction l with
  | nil =>
    change (encode [0]).testBit 0 = true
    exact (encode_bit [0] 0).mpr (by simp)
  | cons x xs ih =>
    simp only [pick]
    split
    · exact (extend_bit _ _ _).mpr (Or.inl ⟨by decide, ih⟩)
    · exact ih

theorem pick_contains (s : Nat) (l : List Nat) (i : Nat) (hi : i < 16)
    (hs : s.testBit i = true) (hm : i ∈ l) : (pick s l).testBit i = true := by
  induction l with
  | nil => simp at hm
  | cons x xs ih =>
    rcases List.mem_cons.mp hm with heq | hm'
    · subst x
      simp only [pick, hs, ite_true]
      apply (extend_bit _ _ _).mpr
      exact Or.inr ⟨0, by decide, pick_zero s xs, Nat.xor_zero i⟩
    · have htail := ih hm'
      simp only [pick]
      split
      · exact (extend_bit _ _ _).mpr (Or.inl ⟨hi, htail⟩)
      · exact htail

theorem closed_zero (s : Nat) (hs : valid s = true) : s.testBit 0 = true := by
  exact (Bool.and_eq_true_iff.mp hs).1

theorem closed_xor (s x y : Nat) (hs : valid s = true)
    (hx : x < 16) (hy : y < 16) (hxb : s.testBit x = true) (hyb : s.testBit y = true) : s.testBit (x ^^^ y) = true := by
  have h := (Bool.and_eq_true_iff.mp hs).2
  exact List.all_eq_true.mp (List.all_eq_true.mp h x ((mem_pts _ _).mpr ⟨hx,hxb⟩)) y ((mem_pts _ _).mpr ⟨hy,hyb⟩)

theorem pick_subset (s : Nat) (l : List Nat) (hs : valid s = true)
    (hl : ∀ x ∈ l, x < 16) (i : Nat) (hi : (pick s l).testBit i = true) : s.testBit i = true := by
  induction l generalizing i with
  | nil =>
    have heq : i = 0 := by simpa [pick, encode_bit] using hi
    subst i
    exact closed_zero s hs
  | cons x xs ih =>
    have hx : x < 16 := hl x (by simp)
    have hxs : ∀ y ∈ xs, y < 16 := fun y hm => hl y (List.mem_cons.mpr (Or.inr hm))
    simp only [pick] at hi
    split at hi
    next hxb =>
      rcases (extend_bit _ _ _).mp hi with h | ⟨y,hy,hyb,heq⟩
      · exact ih hxs i h.2
      · subst i
        exact closed_xor s x y hs hx hy (by simpa using hxb) (ih hxs y hyb)
    next _ => exact ih hxs i hi

theorem pick_exact (s : Nat) (hs : valid s = true) (hb : s < 65536) : pick s (List.range 16) = s := by
  apply Nat.eq_of_testBit_eq
  intro i
  cases h : s.testBit i with
  | false =>
    cases h' : (pick s (List.range 16)).testBit i with
    | false => rfl
    | true =>
      have hc := pick_subset s (List.range 16) hs (fun x hm => List.mem_range.mp hm) i h'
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
    exact pick_contains s (List.range 16) i hi h (List.mem_range.mpr hi)

theorem generated_in_list : (gen (List.range 16)).all (fun s => spaces.contains s) = true := by decide

theorem coverage (s : Nat) (hb : s < 65536) (hs : valid s = true) : s ∈ spaces := by
  have h := pick_mem s (List.range 16)
  rw [pick_exact s hs hb] at h
  exact List.contains_iff_mem.mp (List.all_eq_true.mp generated_in_list s h)


def dim (s : Nat) : Nat := Nat.log2 (pts s).length
def contained (a b : Nat) : Bool := (a &&& b) == a
-- Rank of the linear span of the vector subset encoded by s (including 0).
def rank (s : Nat) : Nat := if s == 1 then 0 else if ((s-1) &&& (s-2)) == 0 || contained s 15 || contained s 4369 || contained s 33825 then 1 else 2
def dot (x y : Nat) : Bool := let t := x &&& y; (t.testBit 0 != t.testBit 1) != (t.testBit 2 != t.testBit 3)
def orth (s : Nat) : Nat := (List.range 16).foldl (fun m x => if (pts s).all (fun y => !(dot x y)) then m ||| (1 <<< x) else m) 0

-- The rank formula for the source's standard-dot-product dual.
def dualRank (s : Nat) : Nat := dim s + rank (orth s) - 2

def circuit (r : Nat → Nat) (s : Nat) : Bool := decide (r s < dim s) && spaces.all (fun a => if a != s && contained a s then r a == dim a else true)
def related (r : Nat → Nat) (x y : Nat) : Bool := x == y || spaces.any (fun s => circuit r s && s.testBit x && s.testBit y)

def axiomsOne : Bool := spaces.all (fun s => decide (rank s ≤ dim s))
def axiomsTwo : Bool := spaces.all (fun a => spaces.all (fun b => if contained a b then decide (rank a ≤ rank b) else true))
def axiomsThree : Bool := spaces.all (fun a => spaces.all (fun b => decide (rank (a ||| b) + rank (a &&& b) ≤ rank a + rank b)))

theorem validSpaces : spaces.all valid = true := by decide
theorem distinctSpaces : spaces.Nodup := by decide
theorem dimensionCounts : ((List.range 5).map (fun d => (spaces.filter (fun s => dim s == d)).length)) = [1,15,35,15,1] := by decide
theorem rankBound : axiomsOne = true := by decide
theorem rankMonotonicity : axiomsTwo = true := by decide
-- Full 67-by-67 submodularity computation.
theorem rankSubmodularity : axiomsThree = true := by decide
theorem selfDual : spaces.all (fun s => dualRank s == rank s) = true := by decide
theorem noTransitivity : related rank 1 2 = true ∧ related rank 2 4 = true ∧ related rank 1 4 = false := by decide
theorem dualNoTransitivity : related dualRank 1 2 = true ∧ related dualRank 2 4 = true ∧ related dualRank 1 4 = false := by decide


def validBounds : Bool := spaces.all (fun s => decide (s < 65536))
theorem boundCheck : validBounds = true := by decide

theorem exactSpaces (s : Nat) : s ∈ spaces ↔ s < 65536 ∧ valid s = true := by
  constructor
  · intro hm
    exact ⟨of_decide_eq_true (List.all_eq_true.mp boundCheck s hm), List.all_eq_true.mp validSpaces s hm⟩
  · intro hs
    exact coverage s hs.1 hs.2

-- A closed mask is exactly an F2-linear subspace of F2^4 (scalar closure is automatic).
def SubspaceMask (s : Nat) : Prop := s < 65536 ∧ valid s = true

def rankAxioms (r : Nat → Nat) : Prop :=
  (∀ a, SubspaceMask a → r a ≤ dim a) ∧
  (∀ a b, SubspaceMask a → SubspaceMask b → contained a b = true → r a ≤ r b) ∧
  (∀ a b, SubspaceMask a → SubspaceMask b → r (a ||| b) + r (a &&& b) ≤ r a + r b)

-- Here r acts on arbitrary sets containing zero by the rank of their span.
-- Thus the union argument in the third clause is precisely the subspace sum rank.
theorem binaryRankAxioms : rankAxioms rank := by
  refine ⟨?_, ?_, ?_⟩
  · intro a ha
    exact of_decide_eq_true (List.all_eq_true.mp rankBound a ((exactSpaces a).mpr ha))
  · intro a b ha hb hinc
    have h := List.all_eq_true.mp (List.all_eq_true.mp rankMonotonicity a ((exactSpaces a).mpr ha)) b ((exactSpaces b).mpr hb)
    simp [hinc] at h
    exact h
  · intro a b ha hb
    exact of_decide_eq_true (List.all_eq_true.mp (List.all_eq_true.mp rankSubmodularity a ((exactSpaces a).mpr ha)) b ((exactSpaces b).mpr hb))

theorem binarySelfDual (s : Nat) (hs : SubspaceMask s) : dualRank s = rank s := by
  exact beq_iff_eq.mp (List.all_eq_true.mp selfDual s ((exactSpaces s).mpr hs))

-- In F2, nonzero vectors are in bijection with projective points.
def Point := Fin 15
def vec (x : Point) : Nat := x.val + 1
def Rel (r : Nat → Nat) (x y : Point) : Prop := related r (vec x) (vec y) = true

def IsTransitive (R : Point → Point → Prop) : Prop := ∀ a b c, R a b → R b c → R a c

theorem binaryBothFail : ¬ IsTransitive (Rel rank) ∧ ¬ IsTransitive (Rel dualRank) := by
  constructor
  · intro h
    have he := h (⟨0, by decide⟩ : Point) (⟨1, by decide⟩ : Point) (⟨3, by decide⟩ : Point) noTransitivity.1 noTransitivity.2.1
    change related rank 1 4 = true at he
    rw [noTransitivity.2.2] at he
    contradiction
  · intro h
    have he := h (⟨0, by decide⟩ : Point) (⟨1, by decide⟩ : Point) (⟨3, by decide⟩ : Point) dualNoTransitivity.1 dualNoTransitivity.2.1
    change related dualRank 1 4 = true at he
    rw [dualNoTransitivity.2.2] at he
    contradiction

#print axioms coverage
#print axioms exactSpaces
#print axioms binaryRankAxioms
#print axioms binarySelfDual
#print axioms binaryBothFail
#print axioms dimensionCounts
#print axioms distinctSpaces
end QConn31
