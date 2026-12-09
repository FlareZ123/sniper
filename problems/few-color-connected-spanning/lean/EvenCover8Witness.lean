import Std
namespace EvenCover8Witness

set_option maxHeartbeats 0
set_option maxRecDepth 10000

-- Every mask of the indicated Hamming weight on an eight-element ground set.
def subsets (k : Nat) : List (BitVec 8) :=
  ((List.range 256).map (BitVec.ofNat 8)).filter (fun x => x.cpop.toNat == k)

def covered (h : List (BitVec 8)) : Bool :=
  (subsets 3).all (fun t => h.any (fun b => t &&& b == t))

def noComplement (h : List (BitVec 8)) : Bool :=
  h.all (fun a => h.all (fun b => (a ||| b) != 255))

def valid (h : List (BitVec 8)) : Bool :=
  (h.all (fun b => b.cpop.toNat == 4)) && covered h && noComplement h

def witness : List (BitVec 8) :=
  [39,75,147,141,85,57,225,46,150,102,154,178,210,92,116,228,232]

theorem masks_complete : ∀ t : BitVec 8, t ∈ subsets 3 ↔ t.cpop.toNat = 3 := by decide

theorem witness_valid : valid witness = true := by decide

theorem witness_card : witness.length = 17 ∧ witness.Nodup := by decide

theorem semantic_cover (t : BitVec 8) (ht : t.cpop.toNat = 3) :
    ∃ b ∈ witness, t &&& b = t := by
  have hw : covered witness = true := by decide
  have h := List.all_eq_true.mp hw t ((masks_complete t).mpr ht)
  obtain ⟨b,hb,hsub⟩ := List.any_eq_true.mp h
  exact ⟨b,hb,beq_iff_eq.mp hsub⟩

theorem semantic_intersection (a b : BitVec 8) (ha : a ∈ witness) (hb : b ∈ witness) :
    (a ||| b) ≠ 255 := by
  have hw : noComplement witness = true := by decide
  have h := List.all_eq_true.mp (List.all_eq_true.mp hw a ha) b hb
  exact fun h' => by simpa [h'] using h

#print axioms masks_complete
#print axioms witness_valid
#print axioms witness_card
#print axioms semantic_cover
#print axioms semantic_intersection
end EvenCover8Witness
