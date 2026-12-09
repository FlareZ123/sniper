import R32CombinedAgent49
namespace R32Agent49

def combinedN0 : List Nat := (combinedData.getD 0 ([],[])).1
def combinedW0 : List Int := (combinedData.getD 0 ([],[])).2

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
theorem combined_profile0 : profileTest combinedN0 = true := by decide +kernel

set_option maxHeartbeats 0 in
set_option maxRecDepth 1000000 in
theorem combined_row0 : combinedTest combinedN0 combinedW0 = true := by decide +kernel

-- The actual indexed exact-32 subset sums cannot biject onto C_N for this
-- projected label profile. No incidence identity is an additional hypothesis.
theorem final_cyclic0_impossible (a : Nat → Int)
    (h : ∀ j < 64, a j %42 = (qlabel combinedN0 j:Int)) :
    ¬ PerfectCyclic a (List.range 64) cofactor :=
  combined_profile_impossible combinedN0 combinedW0 combined_profile0 combined_row0 a h

#print axioms final_cyclic0_impossible
end R32Agent49
