import Lean
namespace CenterStability97

def anchorRows : List (List Int) := [
  [576,396,396,21296,21296,8448,1152,30976,61952,12288,180224,262144],
  [0,0,0,1458,1458,0,0,2916,5832,0,23328,46656],
  [0,0,0,-1458,-1458,0,0,0,0,0,0,0],
  [0,-36,-20,-630,-854,0,0,0,0,0,0,0],
  [0,-9,-2,-198,-737,0,0,0,0,0,0,0],
  [36,0,0,2662,2662,792,0,4356,8712,1296,28512,46656],
  [100,72,72,3456,3456,1440,216,5184,10368,2160,31104,46656],
  [9,0,0,-2,-2,18,0,9,18,-81,-162,729],
  [4,4,-12,0,-64,16,8,0,64,-16,-64,64],
  [1,-6,-42,-56,-344,8,6,7,50,-1,-8,1],
  [0,0,0,0,1,0,0,0,4,0,16,64],
  [0,0,0,-432,-432,0,0,36,72,0,-12,1]]
def anchorWeights : List Int := [9301565074725,4070090607672,6235508039525,1452442851225,5160554550000,120615266160,252312440400,102074463360,62575209450,1621160114400,3577785027476400,120052443168]
def anchorTarget : List Int := [5390065007785800,3593376671857200,3593376671857200,194042340280288800,194042340280288800,79054286780858400,10780130015571600,301843640436004800,618060787559438400,114988053499430400,1839808855990886400,2874701337485760000]
def bridgeRows : List (List Int) := [
  [289,204,204,9826,9826,4046,588,14161,28322,5831,81634,117649],
  [36,0,0,2,2,-48,0,16,32,-384,512,4096],
  [9,2,-2,0,0,0,-18,-9,18,-81,0,729],
  [81,0,0,-1458,-1458,162,0,81,162,-9,-18,1],
  [4,4,-12,0,-64,16,8,0,64,-16,-64,64],
  [0,0,0,6,-26,0,0,-12,40,0,-32,64],
  [0,0,0,-432,-432,0,0,36,72,0,-12,1],
  [0,-36,-20,-630,-854,0,0,0,0,0,0,0],
  [0,-9,-2,-198,-737,0,0,0,0,0,0,0],
  [0,0,0,0,1,0,0,0,4,0,16,64],
  [16,12,12,432,432,192,32,576,1152,256,3072,4096],
  [0,0,0,-2,-2,0,0,0,0,0,0,0]]
def bridgeWeights : List Int := [213044845115592,8932552450992,32752584706896,1902540896520,1912909743054,86755468512120,865378242912,7712198779115,5460244892944,7569205739761872,617671053903240,8825636746584855]
def bridgeTarget : List Int := [72230799703046040,50619576498721020,50619576498721020,2334012106067102160,2334012106067102160,980482341350584800,144461599406092080,3371698920114235872,6780528532445298624,1394257492741849344,19411925890957092864,28145064700354775040]
def zeroRows : List (List Int) := [
  [0,-2916,-2916,-11664,-11664],
  [0,0,0,-1458,-1458],
  [0,-9,-2,-198,-737],
  [0,-4,-2,-48,-72],
  [64,36,36,-432,-432]]
def weightedCol (rows : List (List Int)) (weights : List Int) (k : Nat) : Int :=
  (List.zipWith (fun row w => row[k]! * w) rows weights).sum

def fullRank : Nat → List (List Int) → Bool
  | 0, rows => rows.isEmpty
  | n+1, rows =>
    match rows.find? (fun row => row.head! % 101 != 0) with
    | none => false
    | some pivot => fullRank n ((rows.erase pivot).map (fun row =>
       List.zipWith (fun a b => (pivot.head! * a - row.head! * b) % 101) row.tail pivot.tail))

theorem anchor_positive : anchorWeights.all (fun w => w > 0) = true := by decide
theorem anchor_exact : (List.range 12).all (fun k => weightedCol anchorRows anchorWeights k == anchorTarget[k]!) = true := by decide
theorem anchor_rank : fullRank 12 anchorRows = true := by decide
theorem bridge_positive : bridgeWeights.all (fun w => w > 0) = true := by decide
theorem bridge_exact : (List.range 12).all (fun k => weightedCol bridgeRows bridgeWeights k == bridgeTarget[k]!) = true := by decide
theorem bridge_rank : fullRank 12 bridgeRows = true := by decide
theorem zero_rank : fullRank 5 zeroRows = true := by decide
#print axioms anchor_positive
#print axioms anchor_exact
#print axioms anchor_rank
#print axioms bridge_positive
#print axioms bridge_exact
#print axioms bridge_rank
#print axioms zero_rank
end CenterStability97
