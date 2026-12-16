import Std

set_option maxRecDepth 20000
set_option maxHeartbeats 0

namespace AUBalancedTensor64

/-- A union of two proper additive subspaces does not cover the ambient
    space. The statement only uses cancellation via a supplied subtraction. -/
theorem union_two_proper_not_cover {α : Type} (add sub : α → α → α)
    (P Q : α → Prop)
    (pclosed : ∀ a b, P a → P b → P (sub a b))
    (qclosed : ∀ a b, Q a → Q b → Q (sub a b))
    (cancel₁ : ∀ a b, sub (add a b) b = a)
    (cancel₂ : ∀ a b, sub (add a b) a = b)
    (hp : ∃ a, ¬ P a) (hq : ∃ b, ¬ Q b) :
    ∃ c, ¬ P c ∧ ¬ Q c := by
  classical
  obtain ⟨a, ha⟩ := hp
  obtain ⟨b, hb⟩ := hq
  by_cases hqa : Q a
  · by_cases hpb : P b
    · refine ⟨add a b, ?_, ?_⟩
      · intro h
        have h' := pclosed _ _ h hpb
        rw [cancel₁] at h'
        exact ha h'
      · intro h
        have h' := qclosed _ _ h hqa
        rw [cancel₂] at h'
        exact hb h'
    · exact ⟨b, hpb, hb⟩
  · exact ⟨a, ha, hqa⟩

/-- All 35 triples of labels; exactly seven lines in a labeled Fano plane. -/
def triples : List (Nat × Nat × Nat) :=
  (List.range 7).flatMap fun i =>
    (List.range 7).flatMap fun j =>
      (List.range 7).filterMap fun k =>
        if i < j && j < k then some (i,j,k) else none

def insertEverywhere (x : Nat) : List Nat → List (List Nat)
  | [] => [[x]]
  | y :: ys => (x :: y :: ys) :: (insertEverywhere x ys).map (fun zs => y :: zs)

def perms : List Nat → List (List Nat)
  | [] => [[]]
  | x :: xs => (perms xs).flatMap (insertEverywhere x)

def planeMask (p : List Nat) : Nat :=
  triples.foldl (fun acc (i,j,k) =>
    if (p[i]! ^^^ p[j]! ^^^ p[k]!) == 0 then
      acc ||| (1 <<< ((1 <<< i) ||| (1 <<< j) ||| (1 <<< k)))
    else acc) 0

-- Modulo GL(3,2), the first two labels can be 1,2. If the third
-- is their sum 3, normalize the fourth to 4; otherwise normalize the
-- third to 4. Every labeling has exactly one such representative.
def normalizedLabels : List (List Nat) :=
  ((perms [5,6,7]).map (fun p => [1,2,3,4] ++ p)) ++
  ((perms [3,5,6,7]).map (fun p => [1,2,4] ++ p))

def distinctMasks : List Nat :=
  (normalizedLabels.map planeMask).eraseDups

theorem fano_labelings : distinctMasks.length = 30 := by decide

theorem triple_occurrences :
    triples.all (fun (i,j,k) =>
      (distinctMasks.filter (fun m => m.testBit ((1 <<< i) ||| (1 <<< j) ||| (1 <<< k)))).length == 6) = true := by decide

/-- GF(8) in the basis 1,T,T², with T³=T+1. -/
def timesT (a : Nat) : Nat :=
  let b := a <<< 1
  if b.testBit 3 then b ^^^ 11 else b

def mul8 (a b : Nat) : Nat :=
  ((if b.testBit 0 then a else 0) ^^^
   (if b.testBit 1 then timesT a else 0) ^^^
   (if b.testBit 2 then timesT (timesT a) else 0))

def additive8 (a b c x : Nat) : Nat :=
  (if x.testBit 0 then a else 0) ^^^
  (if x.testBit 1 then b else 0) ^^^
  (if x.testBit 2 then c else 0)

def commutes8 (a b c t : Nat) : Bool :=
  [1,2,4].all fun x =>
    additive8 a b c (mul8 t x) == mul8 t (additive8 a b c x)

def scalar8 (a b c : Nat) : Bool :=
  [1,2,4].all fun x => additive8 a b c x == mul8 a x

def centralizerCheck : Bool :=
  (List.range 8).all fun a => (List.range 8).all fun b =>
  (List.range 8).all fun c =>
  (List.range 6).all fun u => !(commutes8 a b c (u+2)) || scalar8 a b c

theorem nonbinary_scalar_centralizer : centralizerCheck = true := by decide

#print axioms union_two_proper_not_cover
#print axioms fano_labelings
#print axioms triple_occurrences
#print axioms nonbinary_scalar_centralizer

end AUBalancedTensor64
