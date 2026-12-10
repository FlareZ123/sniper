import «CorankScalar11»
open CorankScalar11
namespace CorankRank8Prep11
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- At least one of h=b+1 paths has length >=3; count subsets containing it separately.
def thetaNonuniformTest (N D b a den : Nat) : Bool :=
  let h := b+1
  let M := 2*h+1
  let raw := (List.range (h-1)).foldl (fun s i =>
    let j := i+2
    s+(List.range (j-1)).foldl (fun t x =>
      t+choose b j*weight N D M (2*j-(x+1))+choose b (j-1)*weight N D M (2*j+1-(x+1))) 0) 0
  raw < N^M && den*(N^M-raw) ≥ a*N^M && den*(N*N-D*D)^b ≥ a*N^(2*b)

theorem thetaExterior8 : schur 373 100 (thetaRev 9) = -1 := by decide

#print axioms thetaExterior8

theorem thetaNonuniform8_7 : thetaNonuniformTest 373 100 7 141114003893 1000000000000 = true := by decide

#print axioms thetaNonuniform8_7

theorem thetaUniform8_7 : inverseTest 373 100 [1, 0, 0, 28, 56, 14, -14, 42, 36, -35, -21, 21, 7, -7, -1, 1] 1 141114003893 1000000000000 = true := by decide

#print axioms thetaUniform8_7

theorem anchorPartitions8 : partitionTest [1000000000000, 928124258781, 861414639738, 477211796246, 375335120643, 270777479892, 116101217898, 42371750627] [1000000, 928124, 861414, 477211, 375335, 270777, 116101, 42371] = true := by decide

#print axioms anchorPartitions8

end CorankRank8Prep11
