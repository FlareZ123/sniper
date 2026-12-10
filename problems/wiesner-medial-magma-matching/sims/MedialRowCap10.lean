import Std

namespace MedialRowCap10

-- All numbers are exact integers. Coverage increments scale 192,
-- bounds 1536, multipliers and tangent vectors 1000000.
structure Row where
  inherited : Nat
  ts : List Nat
  a : List Nat
  rhs : Int
  multiplier : Int
  deriving Repr, DecidableEq, Inhabited

structure Cap where
  i : Nat
  eta : Int
  v : List (Nat × Int)
  deriving Repr, DecidableEq, Inhabited

def rows : List Row := [
  ⟨1,[24,48,74],[43,83,66],1247,155816⟩,
  ⟨1,[34,57,79],[48,96,48],1201,32299⟩,
  ⟨1,[29,43,55,84],[47,23,72,50],1221,6945⟩,
  ⟨1,[23,39,44,65,78],[39,30,36,71,16],1266,113548⟩,
  ⟨1,[22,41,49,70,73,76,82,87],[38,39,27,48,10,2,9,19],1214,18372⟩,
  ⟨0,[28,41,70,83],[48,80,32,32],1283,21755⟩,
  ⟨1,[40,76],[96,96],1207,30300⟩,
  ⟨0,[56,80],[128,64],1152,19852⟩,
  ⟨0,[58,77],[128,64],1152,32216⟩,
  ⟨0,[61,71],[128,64],1152,43566⟩,
  ⟨0,[62,68],[128,64],1152,123742⟩,
  ⟨0,[33,43,73,84],[64,64,48,16],1280,71101⟩,
  ⟨0,[29,41,69,82],[48,80,32,32],1283,21563⟩,
  ⟨0,[28,43,68,81],[48,80,32,32],1283,30738⟩,
  ⟨0,[25,36,47,73],[32,32,64,64],1280,142885⟩,
  ⟨0,[36,48,72],[64,64,64],1280,135303⟩]

def caps : List Cap := [
  ⟨74,3287222,[(22,4793),(23,15366),(33,12608),(36,38407),(43,5971),(47,38122),(61,119963),(72,382084),(73,316226),(74,2353681)]⟩,
  ⟨75,2300530,[(22,4791),(23,15368),(33,12610),(36,38405),(43,5969),(47,38122),(61,119966),(72,382088),(73,237597),(75,1445615)]⟩,
  ⟨76,1702212,[(22,4790),(23,15369),(33,12610),(36,38405),(43,5970),(47,38121),(61,119966),(72,352665),(76,1114316)]⟩,
  ⟨77,1463669,[(21,1),(22,4788),(23,15370),(33,12608),(36,38408),(43,5968),(47,38122),(61,119964),(72,285571),(77,942869)]⟩,
  ⟨78,1302732,[(21,1),(22,4788),(23,15370),(33,12609),(36,38404),(43,5974),(47,38120),(61,119964),(72,230585),(78,836917)]⟩,
  ⟨79,1190691,[(21,1),(22,4790),(23,15368),(33,12610),(36,38405),(43,5969),(47,38123),(61,119965),(72,189182),(79,766280)]⟩,
  ⟨80,1107079,[(21,1),(22,4789),(23,15368),(33,12611),(36,38404),(43,5969),(47,38122),(61,119965),(72,155970),(80,715879)]⟩,
  ⟨81,1041508,[(22,4790),(23,15369),(33,12608),(36,38405),(43,5970),(47,38122),(61,119967),(72,128016),(81,678261)]⟩,
  ⟨82,988139,[(21,1),(22,4789),(23,15368),(33,12608),(36,38406),(43,5972),(47,38120),(61,119966),(72,103605),(82,649303)]⟩,
  ⟨83,944956,[(21,4),(22,4786),(23,15368),(33,12611),(36,38402),(43,5970),(47,38121),(61,119966),(72,82866),(83,626860)]⟩,
  ⟨84,909075,[(21,2),(22,4787),(23,15369),(33,12610),(36,38404),(43,5971),(47,38120),(61,119966),(72,64632),(84,609214)]⟩,
  ⟨85,886508,[(21,1),(22,4788),(23,15370),(33,12607),(36,38407),(43,5972),(47,38119),(61,119964),(72,54340),(85,596939)]⟩,
  ⟨86,857217,[(21,1),(22,4788),(23,15370),(33,12607),(36,38406),(43,5973),(47,38119),(61,119964),(72,36819),(86,585169)]⟩,
  ⟨87,833014,[(21,1),(22,4787),(23,15371),(33,12608),(36,38406),(43,5974),(47,38118),(61,119965),(72,21635),(87,576150)]⟩,
  ⟨88,815365,[(22,4788),(23,15370),(33,12606),(36,38407),(43,5973),(47,38118),(61,119965),(72,10223),(88,569912)]⟩,
  ⟨89,798722,[(22,4788),(23,15370),(33,12609),(36,38404),(43,5974),(47,38118),(61,119147),(89,564311)]⟩,
  ⟨90,784898,[(22,4787),(23,15371),(33,12609),(36,38404),(43,5973),(47,38118),(61,113608),(90,556027)]⟩,
  ⟨91,773443,[(22,4787),(23,15372),(33,12609),(36,38404),(43,5973),(47,38119),(61,108436),(91,549743)]⟩,
  ⟨92,764113,[(21,1),(22,4788),(23,15370),(33,12609),(36,38405),(43,5972),(47,38119),(61,103599),(92,545250)]⟩,
  ⟨93,756721,[(21,1),(22,4784),(23,15374),(33,12613),(36,38401),(43,5973),(47,38119),(61,99063),(93,542393)]⟩,
  ⟨94,751121,[(22,4785),(23,15373),(33,12610),(36,38403),(43,5972),(47,38120),(61,94804),(94,541052)]⟩,
  ⟨95,747207,[(21,4),(22,4781),(23,15374),(33,12608),(36,38404),(43,5972),(47,38119),(61,90796),(95,541147)]⟩,
  ⟨96,744907,[(21,4),(22,4782),(23,15374),(33,12605),(36,38411),(43,5972),(47,38115),(61,87016),(96,542628)]⟩]

def L : Int := 718766754945489455304472257065075294400

def ker (i j : Nat) : Int := 192 * (L / (max i j : Int))

def coeff (r : Row) (j : Nat) : Int :=
  ((r.ts.zip r.a).map (fun (t,w) => if t<j then (w:Int) else 0)).sum

def cNumer (j : Nat) : Int := (rows.map (fun r => r.multiplier * coeff r j)).sum

def bNumer : Int := (rows.map (fun r => r.multiplier * r.rhs)).sum

def rowValid (r : Row) : Bool :=
  decide (0<=r.multiplier ∧ 768<=r.rhs ∧ r.inherited<=1 ∧
      0<r.ts.length ∧ 1<=r.ts.head! ∧ r.ts.getLast!<96 ∧
      r.ts.length=r.a.length ∧ r.a.sum=192) &&
  ((r.ts.zip r.ts.tail).all (fun (a,b) => decide (a<b)))

def counts : List Nat → Nat → List (List Nat)
  | [], _ => [[]]
  | t::ts, n => (List.range (n/t+1)).flatMap (fun x => (counts ts (n-x*t)).map (fun a => x::a))

def stepCheck (r : Row) (a : List Nat) : Bool :=
  if a.sum<2 then true else
    let levels := (List.range r.a.length).map (fun i => (r.a.take (i+1)).sum)
    let va := levels.zip a
    let S : Int := (va.map (fun (v,x) => (v:Int)*x)).sum
    let Q : Int := (va.map (fun (v,x) => (v:Int)*v*x)).sum
    let M : Int := ((va.map (fun (v,x) => if 0<x then v else 0)).foldl max 0 : Nat)
    decide (S*S-Q<=(r.rhs-768)*(S-M))

def rowStepValid (r : Row) : Bool :=
  if r.inherited=0 then (counts r.ts 191).all (stepCheck r) else true

def capValid (c : Cap) : Bool :=
  let energy := (c.v.map (fun (j,v) => (c.v.map (fun (k,w) => v*w*ker j k)).sum)).sum
  decide (1<=c.i ∧ c.i<=96 ∧ 0<c.eta) &&
  c.v.all (fun (j,v) => decide (1<=j ∧ j<=c.i ∧ 0<=v)) &&
  (List.range c.i).all (fun j0 =>
    let j := j0+1
    let hv := (c.v.map (fun (k,w) => ker j k * w)).sum
    decide (5*L*c.eta*(8*cNumer j-bNumer) + 15360*c.eta*hv -
      8*L*c.eta*c.eta*21*(193-(c.i:Int)) - 7680*energy > 0))

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem coverage_rows_valid : rows.all rowValid = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem scalar_rows_valid : rows.all rowStepValid = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem lcm_valid : (List.range 96).all (fun j => decide (L % (j+1:Int)=0)) = true := by decide +kernel

-- Feasibility needs 192/i <= 21*(193-i)/960.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem all_feasible_caps_present : (List.range 96).all (fun j =>
    if 184320 <= 21*(j+1)*(192-j) then caps.any (fun c=>c.i=j+1) else true) = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cap_certificate_0 : ((caps.drop 0).take 4).all capValid = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cap_certificate_4 : ((caps.drop 4).take 4).all capValid = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cap_certificate_8 : ((caps.drop 8).take 4).all capValid = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cap_certificate_12 : ((caps.drop 12).take 4).all capValid = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cap_certificate_16 : ((caps.drop 16).take 4).all capValid = true := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem cap_certificate_20 : ((caps.drop 20).take 4).all capValid = true := by decide +kernel

#print axioms coverage_rows_valid
#print axioms scalar_rows_valid
#print axioms lcm_valid
#print axioms all_feasible_caps_present
#print axioms cap_certificate_0
#print axioms cap_certificate_4
#print axioms cap_certificate_8
#print axioms cap_certificate_12
#print axioms cap_certificate_16
#print axioms cap_certificate_20

end MedialRowCap10
