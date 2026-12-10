import Std

namespace ExtremalTransport64

theorem saturatedDeficitRoom (k : Nat) (hk : k >= 2) :
    2*k+(k-2)=3*k-2 ∧ k-2 < 2*k ∧ 0 < 2*k-1 := by omega

theorem saturatedBaselineRoom (k : Nat) (hk : k >= 2) :
    2*k+(k-1)=3*k-1 ∧ k-1 < 2*k ∧ 0 < 2*k-1 := by omega

theorem spareSameRow (m : Nat) (hm : 1 <= m) : m+2 <= 2*m+1 := by omega

theorem twoMixedPairRoom (m : Nat) (hm : 2 <= m) : 4+(m-1) <= 2*m+1 := by omega

theorem noExteriorSaturation (k : Nat) (hk : 3 <= k) :
    2*k-1 < 3*k ∧ 2 < 3*k := by omega

theorem projectedBudget (k : Nat) (hk : 2 <= k) :
    8*k-3-2*k=6*k-3 ∧ 3*(2*k)-(6*k-3)=3 := by omega

abbrev V := Int × Int × Int

def coord (v : V) (i : Nat) : Int := if i=0 then v.1 else if i=1 then v.2.1 else v.2.2

def form (e : Int) (i j k : Nat) : Int :=
  let a := min i (min j k)
  let c := max i (max j k)
  let b := i+j+k-a-c
  if a == 0 && b == 0 && c == 0 then 2
  else if a == 0 && b == 0 && c == 1 then e
  else if a == 1 && b == 1 && c == 1 then e
  else if a == 1 && b == 2 && c == 2 then -e else 0

def contraction (e : Int) (u v : V) : V :=
  let entry := fun i => (List.range 3).foldl (fun acc j => acc + (List.range 3).foldl (fun acc k => acc + form e i j k * coord u j * coord v k) 0) 0
  (entry 0, entry 1, entry 2)

def label (e : Int) (r i : Nat) : V :=
  let s : Int := if i<2 then 1 else -1
  if r=0 then (1,s,0) else if r=1 then (1,0,s) else (0,e,-e*s)

def det (u v w : V) : Int :=
  u.1*(v.2.1*w.2.2-v.2.2*w.2.1)-v.1*(u.2.1*w.2.2-u.2.2*w.2.1)+w.1*(u.2.1*v.2.2-u.2.2*v.2.1)

def goodPairs (e : Int) (r i : Nat) : List V :=
  let same := (List.range 4).flatMap (fun j => (List.range 4).filterMap (fun k => if j < k && j != i && k != i then some (contraction e (label e r j) (label e r k)) else none))
  let b := if r=0 then 1 else 0
  let c := if r=2 then 1 else 2
  same ++ (List.range 4).map (fun j => contraction e (label e b j) (label e c (i ^^^ j)))

def goodDet (e : Int) (r i : Nat) : Bool :=
  let pairs := goodPairs e r i
  pairs.any (fun u => pairs.any (fun v => pairs.any (fun w => let x := det u v w; x ==4 || x == -4 || x ==12 || x == -12)))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem allPlaneGoodPairWitnesses :
    ([-1,1] : List Int).all (fun e => (List.range 3).all (fun r => (List.range 4).all (goodDet e r))) = true := by decide

end ExtremalTransport64
#print axioms ExtremalTransport64.saturatedDeficitRoom
#print axioms ExtremalTransport64.saturatedBaselineRoom
#print axioms ExtremalTransport64.spareSameRow
#print axioms ExtremalTransport64.twoMixedPairRoom
#print axioms ExtremalTransport64.noExteriorSaturation
#print axioms ExtremalTransport64.projectedBudget
#print axioms ExtremalTransport64.allPlaneGoodPairWitnesses
