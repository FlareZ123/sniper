import R32CombinedAgent49
namespace R32Agent49

def combinedN1 : List Nat := (combinedData.getD 1 ([],[])).1
def combinedW1 : List Int := (combinedData.getD 1 ([],[])).2

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
theorem combined_profile1 : profileTest combinedN1 = true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
theorem combined_row1 : combinedTest combinedN1 combinedW1 = true := by decide +kernel

-- The actual indexed exact-32 subset sums cannot biject onto C_N for this
-- projected label profile. No incidence identity is an additional hypothesis.
theorem final_cyclic1_impossible (a : Nat → Int)
    (h : ∀ j < 64, a j %42 = (qlabel combinedN1 j:Int)) :
    ¬ PerfectCyclic a (List.range 64) cofactor :=
  combined_profile_impossible combinedN1 combinedW1 combined_profile1 combined_row1 a h

#print axioms final_cyclic1_impossible
end R32Agent49
