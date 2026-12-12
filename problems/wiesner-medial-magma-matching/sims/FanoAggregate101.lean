import Std
import Std.Tactic

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace FanoAggregate101

-- A row of mass 19 with star count 1.  The four Hall inequalities below
-- follow if its two specified AA cells both take a color from {1,5}.
def admissibleDouble (a b c d e f : Nat) : Bool :=
  decide (1 <= a) &&
  decide (4 <= a+c+d+e) &&
  decide (4 <= a+b+d+e) &&
  decide (4 <= a+c+d+f) &&
  -- Five anchored A rows, star contribution = 1.
  decide (1 + min a 6 + min b 6 + min d 4 <= 9) &&
  decide (1 + min a 2 + min b 4 + min c 6 + min e 4 <= 9) &&
  decide (1 + min a 13 + min b 1 + min d 1 + min f 3 <= 9) &&
  decide (1 + min a 4 + min c 5 + min d 4 + min f 5 <= 9) &&
  decide (1 + min a 5 + min c 1 + min e 10 + min f 2 <= 9) &&
  -- B rows 2,3,4,5,6; B rows 0,1 not needed.
  decide (1 + min b 8 + min c 2 + min f 2 <= 9) &&
  decide (1 + min c 8 + min d 2 <= 9) &&
  decide (1 + min a 2 + min d 8 + min f 2 <= 9) &&
  decide (1 + min b 2 + min d 2 + min e 8 <= 9) &&
  decide (1 + min e 2 + min f 8 <= 9)

-- All six-part weak compositions of 18, no coordinate cap needed.
def scan : Bool :=
  (List.range 19).all fun a =>
  (List.range (19-a)).all fun b =>
  (List.range (19-a-b)).all fun c =>
  (List.range (19-a-b-c)).all fun d =>
  (List.range (19-a-b-c-d)).all fun e =>
  !admissibleDouble a b c d e (18-a-b-c-d-e)

theorem scan_ok : scan = true := by decide

-- Completeness of the scan for arbitrary natural counts, not merely
-- a numerical example or a test of a list supplied by the search.
theorem no_double (a b c d e f : Nat)
    (mass : a+b+c+d+e+f=18)
    (ok : admissibleDouble a b c d e f = true) : False := by
  have ha : a ∈ List.range 19 := List.mem_range.mpr (by omega)
  have hb : b ∈ List.range (19-a) := List.mem_range.mpr (by omega)
  have hc : c ∈ List.range (19-a-b) := List.mem_range.mpr (by omega)
  have hd : d ∈ List.range (19-a-b-c) := List.mem_range.mpr (by omega)
  have he : e ∈ List.range (19-a-b-c-d) := List.mem_range.mpr (by omega)
  have h := scan_ok
  unfold scan at h
  have h1 := List.all_eq_true.mp h a ha
  have h2 := List.all_eq_true.mp h1 b hb
  have h3 := List.all_eq_true.mp h2 c hc
  have h4 := List.all_eq_true.mp h3 d hd
  have h5 := List.all_eq_true.mp h4 e he
  have hf : 18-a-b-c-d-e=f := by omega
  rw [hf,ok] at h5
  contradiction

-- Scalar capacity lemma used by the directed incidence cut.
theorem shared_budget (x y demand slots : Nat)
    (hxy : x+y <= demand) (hslot : x+y <= slots) :
    x+y <= min demand slots := Nat.le_min.mpr ⟨hxy,hslot⟩

-- With 5 known targets, 4 star-zero targets and 3 star-one targets,
-- at most 10+8+3 AA incidences can be in {1,5}; six mixed incidences
-- are possible at most.  Two anchored rows demand 13+15.
theorem witness_capacity (known zero one mixed : Nat)
    (hk : known <= 10) (hz : zero <= 8) (ho : one <= 3)
    (hm : mixed <= 6) : known+zero+one+mixed < 28 := by omega

#print axioms scan_ok
#print axioms no_double
#print axioms shared_budget
#print axioms witness_capacity
end FanoAggregate101
