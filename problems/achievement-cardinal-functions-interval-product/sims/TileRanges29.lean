import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

def states : List Nat := [0,1,2,3,4]
def identity : List Nat := states
def compose (h f : List Nat) : List Nat := f.map (fun v => h[v]!)
def wordMap (fs : List (List Nat)) (w : List Nat) (id : List Nat) : List Nat := w.foldl (fun h b => compose h fs[b]!) id

def image (g s : List Nat) : List Nat := states.filter (fun v => (s.map (fun j => g[j]!)).contains v)
def stableImage (g : List Nat) : List Nat := (List.range 5).foldl (fun s _ => image g s) states

def coeff (n : Int) : Nat := if n == 4 then 2 else if n == 0 || n == 8 then 1 else 0
def countAt (h s : List Nat) (k : Nat) : Nat := (s.map (fun j => coeff ((k : Int) - Int.ofNat (h[j]!)))).sum

def blockDigits : List Nat := [0,3,12,15,18,21,30,33]
def carry (b v : Nat) : Nat := let d := (blockDigits.find? (fun d => (v+d)%8 == b)).getD 0; (v+d-b)/8

def fs : List (List Nat) := [[0, 2, 4, 3, 2], [4, 0, 2, 4, 3], [2, 4, 0, 2, 4], [0, 2, 4, 0, 2], [1, 0, 2, 4, 0], [2, 1, 0, 2, 4], [3, 2, 1, 0, 2], [1, 3, 2, 1, 0]]
def monoid : List (List Nat) := [[0, 1, 2, 3, 4], [0, 2, 4, 3, 2], [4, 0, 2, 4, 3], [2, 4, 0, 2, 4], [0, 2, 4, 0, 2], [1, 0, 2, 4, 0], [2, 1, 0, 2, 4], [3, 2, 1, 0, 2], [1, 3, 2, 1, 0], [0, 4, 2, 3, 4], [2, 0, 4, 2, 3], [4, 2, 0, 4, 2], [0, 4, 2, 0, 4], [2, 0, 4, 2, 0], [3, 4, 2, 0, 4], [2, 3, 4, 2, 0], [4, 2, 3, 4, 2], [3, 4, 2, 3, 4], [2, 3, 4, 2, 3], [1, 2, 0, 4, 2], [0, 1, 2, 0, 4], [2, 0, 1, 2, 0], [1, 2, 0, 1, 2], [0, 1, 2, 0, 1], [4, 2, 0, 1, 2], [0, 4, 2, 0, 1], [3, 1, 2, 0, 1], [2, 3, 1, 2, 0], [1, 2, 3, 1, 2], [3, 1, 2, 3, 1], [2, 3, 1, 2, 3], [0, 1, 2, 3, 1], [2, 0, 1, 2, 3], [4, 0, 2, 4, 0], [3, 2, 4, 0, 2], [4, 3, 2, 4, 0], [2, 4, 3, 2, 4], [3, 2, 4, 3, 2], [4, 3, 2, 4, 3], [0, 2, 1, 0, 2], [1, 0, 2, 1, 0], [2, 1, 0, 2, 1], [4, 0, 2, 1, 0], [2, 4, 0, 2, 1], [2, 1, 3, 2, 1], [3, 2, 1, 3, 2], [1, 3, 2, 1, 3], [0, 2, 1, 3, 2], [1, 0, 2, 1, 3]]
def liveMasks : List (List Nat) := [[0, 1, 2], [0, 1, 2, 3], [0, 1, 2, 4], [0, 2, 3, 4], [0, 2, 4], [1, 2, 3], [2, 3, 4]]

theorem exact_carry_maps : (List.range 8).map (fun b => states.map (carry b)) = fs := by decide

theorem residues_distinct : (blockDigits.map (fun d => d%8)) = [0,3,4,7,2,5,6,1] := by decide

theorem monoid_id : monoid.contains identity = true := by decide

theorem monoid_closed : monoid.all (fun h => fs.all (fun f => monoid.contains (compose h f))) = true := by decide

theorem monoid_no_nonempty_identity : monoid.all (fun h => fs.all (fun f => compose h f != identity)) = true := by decide

theorem all_period_masks : (monoid.filter (· != identity)).all (fun g => liveMasks.contains (stableImage g)) = true := by decide

theorem all_counts_at_most_five : monoid.all (fun h => liveMasks.all (fun s => (List.range 13).all (fun k => countAt h s k ≤ 5))) = true := by decide

theorem count_witnesses :
  countAt identity (stableImage fs[0]!) 0 = 1 ∧
  countAt identity (stableImage fs[0]!) 6 = 2 ∧
  countAt identity (stableImage fs[0]!) 4 = 3 ∧
  countAt (wordMap fs [0] identity) (stableImage fs[5]!) 6 = 4 ∧
  countAt (wordMap fs [1] identity) (stableImage fs[6]!) 8 = 5 := by decide

def fs3 : List (List Nat) := [[0,2,1],[1,0,2],[0,1,0],[1,0,1]]
def states3 : List Nat := [0,1,2]
def carry3 (b v : Nat) : Nat := let d := ([0,2,5,7].find? (fun d => (v+d)%4 == b)).getD 0; (v+d-b)/4

theorem exact_carry_maps3 : (List.range 4).map (fun b => states3.map (carry3 b)) = fs3 := by decide

theorem three_witnesses : (wordMap fs3 [] states3) = [0,1,2] ∧ (wordMap fs3 [2] states3) = [0,1,0] ∧ (wordMap fs3 [2,0,2] states3) = [0,0,0] := by decide

#print axioms exact_carry_maps
#print axioms residues_distinct
#print axioms monoid_id
#print axioms monoid_closed
#print axioms monoid_no_nonempty_identity
#print axioms all_period_masks
#print axioms all_counts_at_most_five
#print axioms count_witnesses
#print axioms exact_carry_maps3
#print axioms three_witnesses
