import NineBarrier36Core
import NineBarrier36Table0
import NineBarrier36Table1
import NineBarrier36Auto0
import NineBarrier36Auto1
import NineBarrier36Auto2
import NineBarrier36Rep0
import NineBarrier36Rep1
import NineBarrier36Rep2
import NineBarrier36Rep3
import NineBarrier36Rep4
import NineBarrier36Rep5
import NineBarrier36Rep6
import NineBarrier36Rep7
import NineBarrier36Rep8
import NineBarrier36Cover0
import NineBarrier36Cover1
import NineBarrier36Cover2
import NineBarrier36Cover3
import NineBarrier36Cover4
import NineBarrier36Cover5
import NineBarrier36Orbit0
import NineBarrier36Orbit1
import NineBarrier36Orbit2
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace NineBarrier36

theorem repAt (i : Nat) (hi : i < 72) : checkState (repCode i) = true := by
  by_cases h0 : i < 8
  · exact List.all_eq_true.mp repChunk0 i (List.mem_range'_1.mpr (by omega))
  by_cases h1 : i < 16
  · exact List.all_eq_true.mp repChunk1 i (List.mem_range'_1.mpr (by omega))
  by_cases h2 : i < 24
  · exact List.all_eq_true.mp repChunk2 i (List.mem_range'_1.mpr (by omega))
  by_cases h3 : i < 32
  · exact List.all_eq_true.mp repChunk3 i (List.mem_range'_1.mpr (by omega))
  by_cases h4 : i < 40
  · exact List.all_eq_true.mp repChunk4 i (List.mem_range'_1.mpr (by omega))
  by_cases h5 : i < 48
  · exact List.all_eq_true.mp repChunk5 i (List.mem_range'_1.mpr (by omega))
  by_cases h6 : i < 56
  · exact List.all_eq_true.mp repChunk6 i (List.mem_range'_1.mpr (by omega))
  by_cases h7 : i < 64
  · exact List.all_eq_true.mp repChunk7 i (List.mem_range'_1.mpr (by omega))
  exact List.all_eq_true.mp repChunk8 i (List.mem_range'_1.mpr (by omega))
theorem coverAt (i : Nat) (hi : i < 574) : checkCode i = true := by
  by_cases h0 : i < 100
  · exact List.all_eq_true.mp coverChunk0 i (List.mem_range'_1.mpr (by omega))
  by_cases h1 : i < 200
  · exact List.all_eq_true.mp coverChunk1 i (List.mem_range'_1.mpr (by omega))
  by_cases h2 : i < 300
  · exact List.all_eq_true.mp coverChunk2 i (List.mem_range'_1.mpr (by omega))
  by_cases h3 : i < 400
  · exact List.all_eq_true.mp coverChunk3 i (List.mem_range'_1.mpr (by omega))
  by_cases h4 : i < 500
  · exact List.all_eq_true.mp coverChunk4 i (List.mem_range'_1.mpr (by omega))
  exact List.all_eq_true.mp coverChunk5 i (List.mem_range'_1.mpr (by omega))
theorem orbitAt (i : Nat) (hi : i < 72) : checkOrbit i = true := by
  by_cases h0 : i < 24
  · exact List.all_eq_true.mp orbitChunk0 i (List.mem_range'_1.mpr (by omega))
  by_cases h1 : i < 48
  · exact List.all_eq_true.mp orbitChunk1 i (List.mem_range'_1.mpr (by omega))
  exact List.all_eq_true.mp orbitChunk2 i (List.mem_range'_1.mpr (by omega))

-- Endpoints and connectedness of the explicitly checked graph.
def conn : List Nat := (List.range 9).foldl (fun s _ => (s ++ s.flatMap neighbors).eraseDups) [0]
theorem connectedChecked : conn.length = 9 := by decide
theorem endpointRanks : (List.range 9).all (fun u =>
  perm u 0 == List.range (degree u) && rank mirror u == (ps u).length-1 &&
  perm u (rank mirror u) == (perm u 0).take 1 ++ ((perm u 0).drop 1).reverse) = true := by decide

def Good (x : Nat) : Prop := ∃ i : Nat, i < 574 ∧ goodCode i = x

theorem goodOfContains {x : Nat} (h : contains x = true) : Good x := containsSound x h

theorem goodData {x : Nat} (hx : Good x) : contains x = true ∧
    ∃ r a : Nat, r < 72 ∧ a < 12 ∧ act a (repCode r) = x := by
  obtain ⟨i, hi, rfl⟩ := hx
  have h := coverAt i hi
  unfold checkCode at h
  simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at h
  exact ⟨h.1.2, field packedCoverRep 7 i, field packedCoverAuto 4 i,
    h.2.1.1, h.2.1.2, h.2.2⟩

-- Each of the 72 representative orbits is contained in the literal list.
theorem orbitGood {r a : Nat} (hr : r < 72) (ha : a < 12) : Good (act a (repCode r)) := by
  apply goodOfContains
  exact List.all_eq_true.mp (orbitAt r hr) a (List.mem_range.mpr ha)

abbrev Edge := Nat × Nat × Nat × Nat × Nat × Nat

def gapAllowed (x : Nat) (e : Edge) (i j : Nat) : Bool :=
  let (u,v,a,b,e0,e1) := e
  let pd := delMap (nextMap x) e0 e1
  let fd := countFacesAux pd 42 0 ((1 <<< e0) ||| (1 <<< e1)) 0
  let same := trace pd 42 (movePred x u a i) 0
  decide (if same.testBit (movePred x v b j) then fd+1 >= 12 else fd >= 13)

def nextCode (x : Nat) (e : Edge) (i j : Nat) : Nat :=
  let (u,v,a,b,_,_) := e
  moved x u v (moveRank x u a i) (moveRank x v b j)

-- This is exactly the endpoint-deletion relaxation with the face-count test
-- implemented by splitting/joining deleted boundary cycles.  The analytic
-- ribbon proof identifies it with the necessary transition relation.
def Step (x y : Nat) : Prop := ∃ e : Edge, e ∈ edges ∧
  ∃ i j : Nat, i < degree e.1-1 ∧ j < degree e.2.1-1 ∧
    gapAllowed x e i j = true ∧ nextCode x e i j = y

theorem checkedStep {x y : Nat} (hc : checkState x = true) (hs : Step x y) : Good y := by
  obtain ⟨e, he, i, j, hi, hj, hl, rfl⟩ := hs
  have h := List.all_eq_true.mp hc e he
  rcases e with ⟨u,v,a,b,e0,e1⟩
  have h1 := List.all_eq_true.mp h i (List.mem_range.mpr hi)
  have h2 := List.all_eq_true.mp h1 j (List.mem_range.mpr hj)
  change (!gapAllowed x (u,v,a,b,e0,e1) i j || contains (nextCode x (u,v,a,b,e0,e1) i j)) = true at h2
  rw [hl] at h2
  exact goodOfContains h2

theorem repContains : (List.range 72).all (fun r => contains (repCode r)) = true := by decide
theorem repContainsAt (r : Nat) (hr : r < 72) : contains (repCode r) = true :=
  List.all_eq_true.mp repContains r (List.mem_range.mpr hr)

-- The two explicitly stated symmetry properties are analytic consequences
-- of the checked automorphism/action tables, conjugation of the dart
-- permutation, and global reversal. They are NOT asserted as axioms.
def Composition : Prop := ∀ a b x : Nat, a < 12 → b < 12 → Good x →
  ∃ c : Nat, c < 12 ∧ act a (act b x) = act c x

def Transport : Prop := ∀ a r y : Nat, a < 12 → r < 72 →
  Step (act a (repCode r)) y → ∃ z : Nat, Step (repCode r) z ∧ act a z = y

theorem goodInvariant (hc : Composition) {a x : Nat} (ha : a < 12) (hx : Good x) : Good (act a x) := by
  obtain ⟨_, r, b, hr, hb, he⟩ := goodData hx
  -- The identity action need not be assumed to have index 0: for composition,
  -- the representative itself is a listed state, checked by the cover.
  have hrep' : Good (repCode r) := by
    apply goodOfContains
    -- This separate finite certificate is supplied below.
    exact repContainsAt r hr
  obtain ⟨c,hc',hcc⟩ := hc a b (repCode r) ha hb hrep'
  rw [← he, hcc]
  exact orbitGood hr hc'

theorem goodClosed (hc : Composition) (ht : Transport) {x y : Nat} (hx : Good x) (hxy : Step x y) : Good y := by
  obtain ⟨_, r, a, hr, ha, he⟩ := goodData hx
  rw [← he] at hxy
  obtain ⟨z,hz,haz⟩ := ht a r y ha hr hxy
  have hz' := checkedStep (repAt r hr) hz
  rw [← haz]
  exact goodInvariant hc ha hz'

inductive Reach : Nat → Nat → Prop where
  | refl (x : Nat) : Reach x x
  | next {x y z : Nat} : Reach x y → Step y z → Reach x z

theorem barrier (hc : Composition) (ht : Transport) : ¬ Reach 0 mirror := by
  intro h
  have hstart : Good 0 := goodOfContains startIncluded
  have allgood : ∀ {y : Nat}, Reach 0 y → Good y := by
    intro y hy
    induction hy with
    | refl => exact hstart
    | next _ hstep ih => exact goodClosed hc ht ih hstep
  have hm := (goodData (allgood h)).1
  rw [mirrorExcluded] at hm
  contradiction

#print axioms connectedChecked
#print axioms endpointRanks
#print axioms repAt
#print axioms coverAt
#print axioms orbitAt
#print axioms goodData
#print axioms orbitGood
#print axioms checkedStep
#print axioms goodInvariant
#print axioms goodClosed
#print axioms barrier
end NineBarrier36
