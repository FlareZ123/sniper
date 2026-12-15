import Std

namespace RankSevenCritic
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- All numbers are binary vectors; addition is bitwise XOR.
def reduceVec (basis : List Nat) (x : Nat) : Nat :=
  basis.foldl (fun y b => min y (y ^^^ b)) x

def insertSorted (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x > y then x :: y :: ys else y :: insertSorted x ys

def extendBasis (basis : List Nat) (x : Nat) : List Nat :=
  let y := reduceVec basis x
  if y == 0 then basis else insertSorted y basis

def basisOf (xs : List Nat) : List Nat := xs.foldl extendBasis []

def spanList (bs : List Nat) : List Nat :=
  bs.foldl (fun s b => s ++ s.map (fun x => x ^^^ b)) [0]

-- Option lists contain coordinate pairs (x,c+x) in the selected ambient span.
def noSplit : List (List (Nat × Nat)) → List Nat → List Nat → Bool
  | [], _, _ => false
  | opts :: rest, a, b => opts.all fun (x,y) =>
      let aa := extendBasis a x
      let bb := extendBasis b y
      if aa.length > 5 || bb.length > 5 then true else noSplit rest aa bb

-- Independent proposition for successful choices, with the cap checked at each prefix.
def CapPath : List (List (Nat × Nat)) → List Nat → List Nat → Prop
  | [], _, _ => True
  | opts :: rest, a, b => ∃ p ∈ opts,
      (extendBasis a p.1).length ≤ 5 ∧ (extendBasis b p.2).length ≤ 5 ∧
      CapPath rest (extendBasis a p.1) (extendBasis b p.2)

theorem noSplit_spec (opts : List (List (Nat × Nat))) (a b : List Nat) :
    noSplit opts a b = true ↔ ¬ CapPath opts a b := by
  induction opts generalizing a b with
  | nil => simp [noSplit, CapPath]
  | cons head tail ih =>
    simp only [noSplit, CapPath, List.all_eq_true, not_exists]
    constructor
    · intro h p hp
      obtain ⟨x,y⟩ := p
      obtain ⟨hm,ha,hb,hpath⟩ := hp
      have hh := h (x,y) hm
      simp [Nat.not_lt.mpr ha, Nat.not_lt.mpr hb] at hh
      exact (ih _ _).mp hh hpath
    · intro h p hp
      obtain ⟨x,y⟩ := p
      by_cases ha : (extendBasis a x).length ≤ 5
      · by_cases hb : (extendBasis b y).length ≤ 5
        · have hh : ¬ CapPath tail (extendBasis a x) (extendBasis b y) :=
            fun ht => h (x,y) ⟨hp,ha,hb,ht⟩
          simp [Nat.not_lt.mpr ha, Nat.not_lt.mpr hb, (ih _ _).mpr hh]
        · have hb' : 5 < (extendBasis b y).length := by omega
          simp [hb']
      · have ha' : 5 < (extendBasis a x).length := by omega
        simp [ha']

-- Rows of the literal 14-by-14 witness, in little-endian bit order.
def rowMasks : List Nat := [11426,12466,15433,16256,11368,13736,14928,12408,3143,5511,1446,118,1388,4948]
def columnMasks : List Nat := [772,3843,16128,4276,10434,7347,14804,1579,13864,8264,5949,349,8942,255]

def submask (x c : Nat) : Bool := x &&& c == x

def complementBasis (bs : List Nat) : List Nat :=
  (List.range 14).filterMap fun j =>
    if bs.any (fun b => 2^j ≤ b && b < 2^(j+1)) then none else some (2^j)

def insertOptions (x : List (Nat × Nat)) : List (List (Nat × Nat)) → List (List (Nat × Nat))
  | [] => [x]
  | y :: ys => if x.length ≤ y.length then x :: y :: ys else y :: insertOptions x ys

def sortOptions (xs : List (List (Nat × Nat))) : List (List (Nat × Nat)) :=
  xs.foldr insertOptions []

def extensionOptions (cols : List Nat) (e : Nat) : List (List (Nat × Nat)) :=
  let w := spanList (basisOf cols)
  let h := if e == 0 then w else w ++ w.map (fun x => x ^^^ e)
  let opts := cols.map fun c =>
    let i := w.idxOf c
    (h.zipIdx).filterMap fun (x,j) =>
      if submask x c then some (j,i ^^^ j) else none
  sortOptions opts

def extensionRejected (cols : List Nat) (i : Nat) : Bool :=
  let es := spanList (complementBasis (basisOf cols))
  noSplit (extensionOptions cols (es[i]!)) [] []

-- The rank, span and exact quotient cardinalities are checked from the masks.
theorem rowRankSeven : (basisOf rowMasks).length = 7 := by decide +kernel
theorem columnRankSeven : (basisOf columnMasks).length = 7 := by decide +kernel
theorem rowExtensions : (spanList (complementBasis (basisOf rowMasks))).length = 128 := by decide +kernel
theorem columnExtensions : (spanList (complementBasis (basisOf columnMasks))).length = 128 := by decide +kernel

-- Exact literal witness masks and row dependencies are checked independently by Python.
-- This is a genuine kernel reduction for one ambient case, not a whole-search proof.
theorem columnZeroRejected : extensionRejected columnMasks 0 = true := by decide +kernel
-- The two complete finite searches use the compiled evaluator (native_decide).
-- Their printed native axiom is NOT a strict kernel-only proof certificate.
theorem columnsAllRejected : (List.range 128).all (extensionRejected columnMasks) = true := by native_decide
theorem rowsAllRejected : (List.range 128).all (extensionRejected rowMasks) = true := by native_decide
#print axioms noSplit_spec
#print axioms rowRankSeven
#print axioms columnRankSeven
#print axioms rowExtensions
#print axioms columnExtensions
#print axioms columnZeroRejected
#print axioms columnsAllRejected
#print axioms rowsAllRejected
end RankSevenCritic
