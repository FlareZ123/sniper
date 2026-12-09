import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace Gap39

def fac (n : Nat) : Nat := (List.range n).foldl (fun x i => x * (i+1)) 1

def binom (n k : Nat) : Nat := if k <= n then fac n / (fac k * fac (n-k)) else 0

def sampled (k : Nat) : Int := (Int.ofNat k)^31 * (2*(Int.ofNat k)-5)^2

def coef (k : Nat) : Int := (List.range (k+1)).foldl
  (fun s i => s + (-1 : Int)^i * Int.ofNat (binom 34 i) * sampled (k-i)) 0

def coeffs : List Int := (List.range 34).map coef

def scaledEval (p q : Int) : Int :=
  ((coeffs.reverse).foldl (fun (v, qp) c => (-p*v+c*qp, qp*q)) (0,1)).1

-- Fold above gives q^33 S(-p/q), starting with leading coefficient.
def grid : List (Int × Int) := [
 (1,1208925819614629174706176),(19,4294967296),(23,4194304),(21,2097152),
 (15,32768),(11,4096),(17,2048),(21,1024),(5,128),(9,128),(7,64),
 (21,128),(31,128),(11,32),(15,32),(5,8),(27,32),(9,8),(3,2),
 (17,8),(11,4),(31,8),(11,2),(17,2),(13,1),(22,1),(42,1),(92,1),
 (248,1),(1088,1),(9216,1),(425984,1),(3623878656,1)]

theorem coefficient_endpoints : coef 0 = 0 ∧ coef 1 = 9 ∧ coef 33 = 49 := by decide

theorem grid_size : grid.length = 33 := by decide

theorem grid_positive : grid.all (fun x => 0 < x.1 && 0 < x.2) = true := by decide

theorem grid_order : (grid.zip (grid.drop 1)).all (fun (x,y) => x.1*y.2 < y.1*x.2) = true := by decide

theorem alternating_signs : grid.zipIdx.all (fun ((p,q),i) => 0 < (-1 : Int)^(i+1) * scaledEval p q) = true := by decide

#print axioms coefficient_endpoints
#print axioms grid_size
#print axioms grid_positive
#print axioms grid_order
#print axioms alternating_signs

end Gap39
