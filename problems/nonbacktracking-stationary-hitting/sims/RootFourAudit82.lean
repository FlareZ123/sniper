import Std
namespace RootFourAudit82

def V : List Nat := List.range 9

def adj (u v : Nat) : Bool :=
  if u == v then false
  else if u == 0 then v >= 1 && v <= 4
  else if v == 0 then u >= 1 && u <= 4
  else !((u == 5 && v == 6) || (u == 6 && v == 5) ||
         (u == 7 && v == 8) || (u == 8 && v == 7))

def treeAdj (u v : Nat) : Bool :=
  (u == 0 && (v == 1 || v == 2)) ||
  (v == 0 && (u == 1 || u == 2)) ||
  (u == 1 && v >= 3 && v <= 8) ||
  (v == 1 && u >= 3 && u <= 8)

def deg (a : Nat → Nat → Bool) (u : Nat) : Nat :=
  (V.filter (a u)).length

def cut (a : Nat → Nat → Bool) (S : Nat) : Nat :=
  (V.filter (fun u => S.testBit u)).foldl
    (fun n u => n + (V.filter (fun v => !S.testBit v && a u v)).length) 0

def shores : List Nat := [5,4,8,16,32,64,128,256]

theorem graph_degrees : V.map (deg adj) = [4,8,8,8,8,6,6,6,6] := by decide +kernel

theorem graph_internal_cuts :
    (List.range 512).all (fun s =>
      if s != 0 && s != 510 && !s.testBit 0 then cut adj s >= 6 else true) = true := by
  decide +kernel

theorem tree_is_subgraph :
    V.all (fun u => V.all (fun v => !treeAdj u v || adj u v)) = true := by decide +kernel

theorem tree_degree_and_size :
    deg treeAdj 0 = 2 ∧ (V.map (deg treeAdj)).foldl (· + ·) 0 = 16 := by decide +kernel

theorem fundamental_shores :
    shores.map (cut treeAdj) = [1,1,1,1,1,1,1,1] ∧
    shores.map (cut adj) = [10,8,8,8,6,6,6,6] := by decide +kernel

theorem root_deleted_count_fails :
    (shores.filter (fun s => cut adj s <= 10)).length > (V.length - 1) - 1 := by
  decide +kernel

def w0 : Rat := 2/15
def cutFloor (K : Nat) : Rat := 168 / (26 * ((K : Rat)/2) * (14-(K : Rat)/2)-14)
def e (K : Nat) : Rat := cutFloor K - w0
def W4 : Rat := 1/2 - 1/3

theorem four_cut_penalty : e 6 = 208/3165 ∧ e 4 = 26/183 ∧
    e 6 + W4 = 1471/6330 ∧ W4 <= 3*(e 4-e 6) := by decide +kernel

#print axioms graph_degrees
#print axioms graph_internal_cuts
#print axioms tree_is_subgraph
#print axioms tree_degree_and_size
#print axioms fundamental_shores
#print axioms root_deleted_count_fails
#print axioms four_cut_penalty

def gmin : Rat := 23114296047704853123605298127/2619425722517534321015625000000
def groot : Rat := 6380416590556426992433/41223050947875396600000
def eta : Rat := 4556832159546464298258254242048130948189/65959331968572292714867201842011718750000
def Vcap : Rat := 19628256228930043030526386433356165926811/65959331968572292714867201842011718750000
def sigp : Rat := 233393172237733/662171636948640
def theta : Rat := 181/10000
def zeta : Rat := 11/26
def D3 : Rat := 30401069515/377659207926
def D70 : Rat := 1057516997929583/1637152666359210
def Rreq : Rat := 7051948571/11619048000
def alpha : Rat := 3/7
def sb4 : Rat := 2830361131/11619048000
def gamma : Rat := 11/30
def tail3 : Rat := groot+2*gmin+D3-zeta-theta-1471/6330
def tail70 : Rat := groot+69*gmin+D70-zeta-theta-1471/6330

theorem scalar_tails :
    0 < gmin ∧ 0 < eta ∧ Vcap < sigp ∧
    Rreq < tail70 ∧ alpha < tail70-Vcap ∧
    Rreq < tail3+17*eta ∧ alpha < tail3+17*eta-Vcap ∧
    alpha+sigp < tail3+22*(sigp-Vcap) ∧
    Rreq < 2*sb4+3*gamma ∧ alpha < 2*sb4 := by
  decide +kernel

#print axioms scalar_tails
end RootFourAudit82
