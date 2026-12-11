import Lean

set_option maxRecDepth 100000
set_option maxHeartbeats 0

abbrev Pair := Int × Int
abbrev Row := Int × Int × Int

def residualPairs58 : List Pair := [
  (0,51),(1,49),(2,57),(3,56),(4,53),(5,47),(6,62),(7,61),
  (9,59),(10,48),(11,50),(12,64),(13,58),(14,55),(15,41),(16,63),
  (17,42),(18,54),(19,46),(20,52),(21,37),(22,36),(23,38),(24,43),
  (25,60),(26,44),(27,32),(28,45),(29,39),(30,34),(31,40),(33,35),
  (65,111),(66,106),(67,110),(68,112),(69,103),(70,100),(71,93),(72,109),
  (73,101),(74,107),(75,98),(76,105),(77,108),(78,102),(79,99),(80,92),
  (81,88),(82,90),(83,104),(84,97),(85,96),(86,87),(89,95),(91,94)]

def interval58 (n : Nat) (a : Int) : List Int := (List.range n).map (fun i => a+Int.ofNat i)
def insert58 (a : Int) : List Int → List Int
  | [] => [a]
  | b::bs => if a ≤ b then a::b::bs else b::insert58 a bs
def sorted58 : List Int → List Int
  | [] => []
  | a::as => insert58 a (sorted58 as)

def residualRows58 : List Row := [(8,8,0)] ++ residualPairs58.flatMap
  (fun p => [(p.1,p.2,p.1-p.2),(p.2,p.1,p.2-p.1)])

theorem residual58_count : residualPairs58.length = 56 ∧ residualRows58.length = 113 := by decide

theorem residual58_groups : residualPairs58.all (fun p =>
    p.1 < p.2 && ((0 ≤ p.1 && p.2 ≤ 64) || (65 ≤ p.1 && p.2 ≤ 112))) = true := by decide

theorem residual58_coordinates :
  sorted58 (residualRows58.map Prod.fst) = interval58 113 0 ∧
  sorted58 (residualRows58.map (fun x => x.2.1)) = interval58 113 0 ∧
  sorted58 (residualRows58.map (fun x => x.2.2)) = interval58 113 (-56) := by decide

theorem residual58_sums : residualRows58.all (fun x => x.1-x.2.1==x.2.2) = true := by decide

theorem split58_dimensions (U Rf T R s r : Int)
    (hU : U=2*Rf+1) (hT : T=113*U) (hR : R=56*U+Rf)
    (hs : s=8*U+Rf) (hr : r=82*T+R) :
    T=2*R+1 ∧ R+s+1=65*U ∧ R-s=48*U ∧ 2*r+1=165*T ∧ 2*s=17*U-1 := by omega

theorem split58_bound (U T R s r t D : Int)
    (hT : T=113*U) (hr : r=82*T+R) (hR : T=2*R+1)
    (hs : 2*s=17*U-1) (hD : D ≤ 2*r+2*s-68*(T-2*t)) :
    113*D ≤ (97*113+17)*T+113*136*t-226 := by omega

theorem split58_coefficient : 165*113*1996 = 1695*(2*(97*113+17)) := by decide

#print axioms residual58_count
#print axioms residual58_groups
#print axioms residual58_coordinates
#print axioms residual58_sums
#print axioms split58_dimensions
#print axioms split58_bound
#print axioms split58_coefficient
