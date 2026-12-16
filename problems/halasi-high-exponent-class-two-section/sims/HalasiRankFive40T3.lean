import HalasiRankFive40
set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace HalasiRankFive40
theorem ternary_01_18_9 : (planeSlice 3 0 1 18 9).all (pairGood 3 b3 g3)=true := by decide
#print axioms ternary_01_18_9
end HalasiRankFive40
