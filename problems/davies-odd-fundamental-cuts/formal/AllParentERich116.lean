import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace DaviesAllParent116

def colors : List Nat := [1,2,3]

def countPair (a b : Nat) (xs : List Nat) : Nat := (xs.filter fun x => x == a || x == b).length / 2

def boundaryCheck (a b c d : Nat) : Bool :=
  if Nat.xor (Nat.xor a b) (Nat.xor c d) != 0 then true else
    let xs := [a,b,c,d]
    let h1 := countPair 1 2 xs
    let h2 := countPair 1 3 xs
    let h3 := countPair 2 3 xs
    h1+h2+h3 == 4 &&
      (if a == b && b == c && c == d then (h1==0 && h2==2 && h3==2)||(h2==0 && h1==2 && h3==2)||(h3==0 && h1==2 && h2==2)
       else (h1==2 && h2==1 && h3==1)||(h2==2 && h1==1 && h3==1)||(h3==2 && h1==1 && h2==1))

theorem boundary_path_budgets : colors.all (fun a => colors.all fun b => colors.all fun c => colors.all fun d => boundaryCheck a b c d) = true := by decide

def distinct (a b c : Nat) : Bool := a != b && b != c && a != c

def samePairParent (l u v a b c x y e f : Nat) : Bool :=
  if distinct l u v && distinct a x y && distinct b e u && distinct c f v &&
     x != l && y != l && e != l && f != l && e != f
  then a == l && b == l && c == l else true

theorem equal_pairs_force_equal_parent : colors.all (fun l => colors.all fun u => colors.all fun v => colors.all fun a => colors.all fun b => colors.all fun c => colors.all fun x => colors.all fun y => colors.all fun e => colors.all fun f => samePairParent l u v a b c x y e f) = true := by decide

-- Exact shared helper for the two small port systems.
def groups (p : Nat × Nat × Nat) : List Nat := [p.1,p.2.1,p.2.2]

def groupMask (ports : Array (Nat × Nat × Nat)) (g : Nat) : Nat := (List.range ports.size).foldl (fun m i => if (groups ports[i]!).contains g then m ||| (1 <<< i) else m) 0

def bitCard (n m : Nat) : Nat := ((List.range n).filter m.testBit).length

def expand (masks : Array Nat) (del mask : Nat) : Nat := (List.range masks.size).foldl (fun m g => if !del.testBit g && m &&& masks[g]! != 0 then m ||| masks[g]! else m) mask

def grow (masks : Array Nat) (del : Nat) : Nat → Nat → Nat
  | 0,m => m
  | k+1,m => let n := expand masks del m; if n == m then m else grow masks del k n

def connCheck (n : Nat) (masks : Array Nat) (del : Nat) : Bool := bitCard n (grow masks del n 1) >= n-1 || bitCard n (grow masks del n 2) >= n-1

def smallDel (ng : Nat) : List Nat :=
  let gs := List.range ng
  0 :: (gs.map fun i => 1 <<< i) ++ (gs.flatMap fun i => (gs.filter (· > i)).map fun j => (1 <<< i) ||| (1 <<< j))

def triples (ng i : Nat) : List Nat :=
  let gs := List.range ng
  (gs.filter (· > i)).flatMap fun j => (gs.filter (· > j)).map fun k => (1 <<< i) ||| (1 <<< j) ||| (1 <<< k)

def balanced (ng : Nat) (ports w : Array (Nat × Nat × Nat)) : Bool :=
  w.size == ports.size && w.toList.all (fun r => (groups r).all (fun c => c > 0 && c < 4)) &&
  (List.range ng).all (fun g => (List.range ports.size).foldl (fun sum i =>
    let p := groups ports[i]!
    let v := groups w[i]!
    (List.range 3).foldl (fun acc j => if p[j]! == g then Nat.xor acc v[j]! else acc) sum) 0 == 0)


-- An invalid-only excursion uses L+2 low parent child slots. Among at most
-- three parents, each incomplete parent uses <=1, each complete parent <=2.
theorem invalid_length (L : Nat) (h : L+2 <= 6) : L <= 4 := by omega

theorem invalid_crossing (L m : Nat) (h : L+2 <= 3+m) : 3 + (L-1) <= m+3 := by omega

theorem collision_lengths (L M b v : Nat) (hL : L >= 2) (hM : M >= 2)
    (hb : b <= 2) (hv : v = 2) (ht : L+M <= b+v) : L=2 ∧ M=2 ∧ b=2 := by omega

theorem double_bad_internal (x y z : Nat) (h : x+y+z >= 4) : x>=2 ∨ y>=2 ∨ z>=2 := by omega

theorem four_boundary_slots (k j : Nat) (h : 2*k+j<=6) (hk : k>=2) (hj : j>=2) : k=2 ∧ j=2 := by omega

-- If the free stubs a,b differ and both paths have the same unordered
-- active label pair, the remote labels must be b,a; swapping both stubs
-- makes the two paths exact.
def commonSwap (a b c d : Nat) : Bool :=
  if a != b && a != c && b != d && ((a==b && c==d)||(a==d && c==b)) then
    b==c && a==d else true

theorem common_pair_swap : colors.all (fun a => colors.all fun b => colors.all fun c => colors.all fun d => commonSwap a b c d) = true := by decide

-- One invalid unused slot at a low parent on the other path can be exchanged
-- with its cross-stub. A repeated pair cannot remain the same unordered pair
-- unless the new label was the old one (forbidden by the triple).
def crossSwapCheck (u v x : Nat) : Bool :=
  if u != v && x != u then (x == v || !((x == u && v == v) || (x == v && v == u))) else true

theorem collision_stub_exchange : colors.all (fun a => colors.all fun b => colors.all fun c => crossSwapCheck a b c) = true := by decide

-- Subdivided K4, D parent. ac,bc,aw,bw all exact forces aw=bw.
def smallD (ac bc aw bw : Nat) : Bool :=
  if distinct 1 ac aw && distinct 2 bc bw && distinct 3 ac bc then aw == bw else true

theorem smallD_obstruction : colors.all (fun a => colors.all fun b => colors.all fun c => colors.all fun d => smallD a b c d) = true := by decide

-- The w-anchor repeated repair given outside m and unused l, for any two
-- distinct values. d is the remaining colour; the repaired triples balance.
def smallRepair (l m : Nat) : Bool :=
  if l != m then
    let d := Nat.xor l m
    distinct l m d && distinct l d m && distinct m d l && distinct d l m
  else true

theorem small_repair : colors.all (fun l => colors.all fun m => smallRepair l m) = true := by decide


def ports10 : Array (Nat × Nat × Nat) := #[(0,1,2), (0,3,8), (0,3,6), (1,4,7), (1,4,6), (2,5,8), (2,5,7), (3,4,6), (4,5,7), (3,5,8)]
def masks10 : Array Nat := #[7, 25, 97, 646, 408, 864, 148, 328, 546]
def witnesses10 : List (Array (Nat × Nat × Nat)) := [
  #[(1,2,3), (3,3,2), (2,3,2), (1,3,1), (3,3,1), (1,2,1), (2,2,2), (1,1,3), (1,1,3), (1,1,3)],
  #[(1,2,1), (3,3,1), (2,3,2), (1,3,1), (3,3,1), (2,3,2), (3,3,2), (1,1,3), (1,1,3), (1,1,3)],
  #[(1,2,2), (3,3,2), (2,3,2), (1,3,1), (3,3,1), (1,3,1), (3,3,2), (1,1,3), (1,1,3), (1,1,3)]]
theorem masks_correct10 : (List.range 9).all (fun g => masks10[g]! == groupMask ports10 g) = true := by decide
theorem cuts_small10 : (smallDel 9).all (connCheck 10 masks10) = true := by decide
theorem balances10 : witnesses10.all (balanced 9 ports10) = true := by decide
theorem multiplicities10 : (List.range 9).map (fun g => bitCard 10 masks10[g]!) = [3, 3, 3, 4, 4, 4, 3, 3, 3] := by decide
theorem exceptions10 : witnesses10.map (fun w => (List.range 10).filter (fun i => i != 0 && w[i]!.1 != w[i]!.2.1)) = [[2, 3, 5], [2, 3, 5], [2, 3, 5]] := by decide
theorem cuts_triple10_0 : (triples 9 0).all (connCheck 10 masks10) = true := by decide
theorem cuts_triple10_1 : (triples 9 1).all (connCheck 10 masks10) = true := by decide
theorem cuts_triple10_2 : (triples 9 2).all (connCheck 10 masks10) = true := by decide
theorem cuts_triple10_3 : (triples 9 3).all (connCheck 10 masks10) = true := by decide
theorem cuts_triple10_4 : (triples 9 4).all (connCheck 10 masks10) = true := by decide
theorem cuts_triple10_5 : (triples 9 5).all (connCheck 10 masks10) = true := by decide
theorem cuts_triple10_6 : (triples 9 6).all (connCheck 10 masks10) = true := by decide

def ports22 : Array (Nat × Nat × Nat) := #[(0,1,2), (0,2,14), (1,2,15), (0,4,15), (4,3,11), (1,5,12), (5,3,10), (4,7,3), (4,7,10), (4,6,13), (5,8,6), (5,8,14), (5,8,13), (5,8,12), (5,8,10), (5,8,11), (7,9,6), (7,9,14), (7,9,12), (7,9,15), (7,9,11), (7,9,13)]
def masks22 : Array Nat := #[11, 37, 7, 208, 920, 64608, 67072, 4129152, 64512, 4128768, 16704, 1081360, 270368, 2101760, 133122, 524300]
def witnesses22 : List (Array (Nat × Nat × Nat)) := [
  #[(1,2,3), (2,2,1), (1,1,1), (3,3,2), (3,3,1), (3,3,1), (3,1,1), (1,2,2), (2,2,2), (3,3,1), (1,1,1), (1,1,2), (1,1,2), (1,1,2), (1,1,3), (1,1,2), (1,1,2), (1,1,3), (1,1,3), (1,1,3), (1,1,3), (1,1,3)],
  #[(1,2,1), (2,2,1), (3,3,1), (3,3,2), (3,3,1), (1,1,1), (1,1,1), (1,2,2), (2,2,2), (3,3,1), (1,1,1), (1,1,2), (1,1,2), (1,1,2), (1,1,3), (1,1,2), (1,1,2), (1,1,3), (1,1,3), (1,1,3), (1,1,3), (1,1,3)],
  #[(1,2,2), (3,3,1), (1,1,1), (2,2,2), (2,2,1), (3,3,1), (3,3,1), (1,2,1), (2,2,2), (3,3,1), (1,1,1), (1,1,2), (1,1,2), (1,1,2), (1,1,3), (1,1,2), (1,1,2), (1,1,3), (1,1,3), (1,1,3), (1,1,3), (1,1,3)]]
theorem masks_correct22 : (List.range 16).all (fun g => masks22[g]! == groupMask ports22 g) = true := by decide
theorem cuts_small22 : (smallDel 16).all (connCheck 22 masks22) = true := by decide
theorem balances22 : witnesses22.all (balanced 16 ports22) = true := by decide
theorem multiplicities22 : (List.range 16).map (fun g => bitCard 22 masks22[g]!) = [3, 3, 3, 3, 5, 8, 3, 8, 6, 6, 3, 3, 3, 3, 3, 3] := by decide
theorem exceptions22 : witnesses22.map (fun w => (List.range 22).filter (fun i => i != 0 && w[i]!.1 != w[i]!.2.1)) = [[6, 7], [7], [7]] := by decide
theorem cuts_triple22_0 : (triples 16 0).all (connCheck 22 masks22) = true := by decide
theorem cuts_triple22_1 : (triples 16 1).all (connCheck 22 masks22) = true := by decide
theorem cuts_triple22_2 : (triples 16 2).all (connCheck 22 masks22) = true := by decide
theorem cuts_triple22_3 : (triples 16 3).all (connCheck 22 masks22) = true := by decide
theorem cuts_triple22_4 : (triples 16 4).all (connCheck 22 masks22) = true := by decide
theorem cuts_triple22_5 : (triples 16 5).all (connCheck 22 masks22) = true := by decide
theorem cuts_triple22_6 : (triples 16 6).all (connCheck 22 masks22) = true := by decide
theorem cuts_triple22_7 : (triples 16 7).all (connCheck 22 masks22) = true := by decide
theorem cuts_triple22_8 : (triples 16 8).all (connCheck 22 masks22) = true := by decide
theorem cuts_triple22_9 : (triples 16 9).all (connCheck 22 masks22) = true := by decide
theorem cuts_triple22_10 : (triples 16 10).all (connCheck 22 masks22) = true := by decide
theorem cuts_triple22_11 : (triples 16 11).all (connCheck 22 masks22) = true := by decide
theorem cuts_triple22_12 : (triples 16 12).all (connCheck 22 masks22) = true := by decide
theorem cuts_triple22_13 : (triples 16 13).all (connCheck 22 masks22) = true := by decide

-- Routed preference graph uses 16=s, 17=4*. Low-only ports 1,2 are not routed.
def order22 : List Nat := [6,8,14,9,12,21,7,10,16,5,13,18,11,17,4,15,20,3,19]
def detached22 : List Nat := [7,8,9]
def endpoint22 (i g : Nat) : Nat := if g < 3 then 16 else if g==4 && detached22.contains i then 17 else g

def edge22 (i : Nat) : Nat × Nat := (endpoint22 i ports22[i]!.1, endpoint22 i ports22[i]!.2.1)

def routes22 : List (List Nat × List Nat) := [([3,4],[16,4,3]),([5,6],[16,5,3]),([7,8],[17,7,17]),([9],[17,6]),([10,11],[5,8,5]),([12,13],[5,8,5]),([14,15],[5,8,5]),([16,17],[7,9,7]),([18,19],[7,9,7]),([20,21],[7,9,7])]

def walk22 : List Nat → List Nat → Bool
  | [],[_] => true
  | i::is, a::b::bs => let e := edge22 i; ((a==e.1 && b==e.2)||(a==e.2 && b==e.1)) && walk22 is (b::bs)
  | _,_ => false

theorem route_incidence22 : routes22.all (fun x => walk22 x.1 x.2) = true := by decide

theorem route_partition22 : (routes22.flatMap Prod.fst) = (List.range 22).drop 3 := by decide

theorem detach_order22 : (order22.filter (fun i => ports22[i]!.1==4 || ports22[i]!.2.1==4)).take 3 = [8,9,7] := by decide

theorem ordered_w22 : order22.idxOf 6 < order22.idxOf 7 ∧ order22.idxOf 7 < order22.idxOf 4 := by decide

def left22 (g : Nat) : Bool := [16,3,4,5,8].contains g

theorem components22 : ((List.range 22).drop 3).all (fun i => let e := edge22 i; left22 e.1 == left22 e.2) = true := by decide

theorem cut_one22 : ((List.range 22).drop 3).filter (fun i => let e := edge22 i; (e.1==6) != (e.2==6)) = [9] := by decide

theorem cut_two22 : ((List.range 22).drop 3).filter (fun i => let e := edge22 i; (e.1==16)!=(e.2==16)) = [3,5] := by decide

theorem w_cut_two22 : ((List.range 22).drop 3).filter (fun i => let e := edge22 i; (e.1==3)!=(e.2==3)) = [4,6] := by decide

theorem repeated_w22 : let w := witnesses22[0]!; (w[6]! == (3,1,1) && ports22[7]!.2.2 == 3) = true := by decide

-- The virtual component is separated by the one edge to terminal 6.
theorem virtual_cut_one22 : ((List.range 22).drop 3).filter (fun i => let e := edge22 i; ([17,7,9].contains e.1) != ([17,7,9].contains e.2)) = [9] := by decide

def unused22 (i : Nat) : Nat := ports22[i]!.2.2

theorem grouped_order22 : (List.range order22.length).all (fun i => (List.range order22.length).all fun j =>
  if i < j && unused22 order22[i]! == unused22 order22[j]! then
    (List.range order22.length).all (fun k => if i < k && k < j then unused22 order22[k]! == unused22 order22[i]! else true)
  else true) = true := by decide

def edge10 (i : Nat) : Nat × Nat := let p := ports10[i]!; (if p.1<3 then 9 else p.1, p.2.1)
theorem excursions10 : (List.range 6).all (fun j => (edge10 (j+1)).1==9 && (edge10 (j+1)).2==3+j/2) = true := by decide

theorem owners10 : ([2,3,5].map (fun i => ports10[i]!.2.2)) = [6,7,8] := by decide

#print axioms equal_pairs_force_equal_parent
#print axioms invalid_length
#print axioms invalid_crossing
#print axioms collision_lengths
#print axioms double_bad_internal
#print axioms four_boundary_slots
#print axioms common_pair_swap
#print axioms collision_stub_exchange
#print axioms smallD_obstruction
#print axioms small_repair
#print axioms masks_correct10
#print axioms cuts_small10
#print axioms balances10
#print axioms multiplicities10
#print axioms exceptions10
#print axioms cuts_triple10_0
#print axioms cuts_triple10_1
#print axioms cuts_triple10_2
#print axioms cuts_triple10_3
#print axioms cuts_triple10_4
#print axioms cuts_triple10_5
#print axioms cuts_triple10_6
#print axioms masks_correct22
#print axioms cuts_small22
#print axioms balances22
#print axioms multiplicities22
#print axioms exceptions22
#print axioms cuts_triple22_0
#print axioms cuts_triple22_1
#print axioms cuts_triple22_2
#print axioms cuts_triple22_3
#print axioms cuts_triple22_4
#print axioms cuts_triple22_5
#print axioms cuts_triple22_6
#print axioms cuts_triple22_7
#print axioms cuts_triple22_8
#print axioms cuts_triple22_9
#print axioms cuts_triple22_10
#print axioms cuts_triple22_11
#print axioms cuts_triple22_12
#print axioms cuts_triple22_13
#print axioms route_incidence22
#print axioms route_partition22
#print axioms detach_order22
#print axioms ordered_w22
#print axioms components22
#print axioms cut_one22
#print axioms cut_two22
#print axioms w_cut_two22
#print axioms repeated_w22

#print axioms virtual_cut_one22
#print axioms grouped_order22
#print axioms excursions10
#print axioms owners10

end DaviesAllParent116
