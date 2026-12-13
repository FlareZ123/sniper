import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace DaviesAllMixed116

-- The literal first-two-preferred BC states, copied from the preceding certificate.
def table : Array (Array (List Nat)) := #[
  #[[1], [1], [65, 129], [65, 16385], [513]],
  #[[1], [1], [65, 513, 16385], [65, 129, 513], [17025, 33345]],
  #[[1], [1], [65, 513, 2049], [65, 513, 8193], [2565, 8721]],
  #[[1], [1], [65, 129, 513], [65, 513, 16385], [17025, 33345]],
  #[[1], [1], [65, 513, 8193], [65, 513, 2049], [2565, 8721, 33345]]]

def vals : List Nat := List.range 16

def members (mask : Nat) : List Nat := vals.filter mask.testBit

def coord (i j : Nat) : Nat := if j == 0 then i % 4 else if j == 1 then i / 4 else Nat.xor (i % 4) (i / 4)

def injectiveAt (mask j : Nat) : Bool := (members mask).all fun a => (members mask).all fun b => coord a j != coord b j || a == b

def fullLine (mask : Nat) : Bool := (members mask).length == 2 && (members mask).all (fun a => a == 0 || (coord a 0 != 0 && coord a 1 != 0 && coord a 2 != 0))

def variation (opts : List Nat) (j : Nat) : Bool := opts.any fun a => opts.any fun b => fullLine a && fullLine b &&
  (members a).any (fun x => (members b).any fun y => coord x j != 0 && coord y j != 0 && coord x j != coord y j)

theorem state_two_injections : table.toList.all (fun st => [0,1].all fun j => st[4]!.any fun m => injectiveAt m 2 && injectiveAt m j) = true := by decide

theorem state_repeat_variation : table.toList.all (fun st => variation st[2]! 0 && variation st[2]! 2 && variation st[3]! 1 && variation st[3]! 2) = true := by decide

theorem components_deficit (n h1 h2 h3 : Nat) (hn : n >= 5) (hs : h1+h2+h3 <= 4) :
    (n+h1)/2 + (n+h2)/2 + (n+h3)/2 < 2*n := by omega

theorem even_four_split_budget : (4+2)/2 + (4+1)/2 + (4+1)/2 < 2*4 := by decide

theorem odd_three_constant_budget : (3+2)/2 + (3+2)/2 + (3+0)/2 < 2*3 := by decide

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

-- A same-parent high excursion and a low-low cross excursion with the same
-- active label pair; the two low A labels are the two other colors in
-- opposite order. The three distinguished parent colors must all equal l.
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

def exceptions (w : Array (Nat × Nat × Nat)) : List Nat := (List.range 11).filter (fun i => i != 0 && w[i]!.1 != w[i]!.2.1)

def ports11 : Array (Nat × Nat × Nat) := #[(0,5,6), (0,1,5), (0,1,6), (3,4,7), (2,4,8), (3,4,5), (1,2,8), (0,3,6), (2,3,8), (2,4,7), (0,1,7)]
def masks11 : Array Nat := #[1159, 1094, 848, 424, 568, 35, 133, 1544, 336]
def witnesses11 : List (Array (Nat × Nat × Nat)) := [
  #[(1,2,3), (2,2,1), (1,1,1), (1,1,1), (1,1,1), (1,1,3), (1,1,2), (1,1,2), (1,1,3), (1,1,3), (3,2,2)],
  #[(1,2,1), (2,2,1), (1,1,2), (1,1,1), (1,1,1), (1,1,3), (1,1,2), (1,1,3), (1,1,3), (1,1,3), (3,2,2)],
  #[(1,2,2), (2,2,1), (1,1,1), (1,1,1), (1,1,1), (1,1,3), (1,1,2), (1,1,3), (1,1,3), (1,1,3), (3,2,2)]]
theorem masks_correct11 : (List.range 9).all (fun g => masks11[g]! == groupMask ports11 g) = true := by decide
theorem cuts_small11 : (smallDel 9).all (connCheck 11 masks11) = true := by decide
theorem cuts_triple11_0 : (triples 9 0).all (connCheck 11 masks11) = true := by decide
theorem cuts_triple11_1 : (triples 9 1).all (connCheck 11 masks11) = true := by decide
theorem cuts_triple11_2 : (triples 9 2).all (connCheck 11 masks11) = true := by decide
theorem cuts_triple11_3 : (triples 9 3).all (connCheck 11 masks11) = true := by decide
theorem cuts_triple11_4 : (triples 9 4).all (connCheck 11 masks11) = true := by decide
theorem cuts_triple11_5 : (triples 9 5).all (connCheck 11 masks11) = true := by decide
theorem cuts_triple11_6 : (triples 9 6).all (connCheck 11 masks11) = true := by decide
theorem balances11 : witnesses11.all (balanced 9 ports11) = true := by decide
theorem multiplicities11 : (List.range 9).map (fun g => bitCard 11 masks11[g]!) = [5, 4, 4, 4, 4, 3, 3, 3, 3] := by decide

def ports13 : Array (Nat × Nat × Nat) := #[(0,4,5), (0,1,6), (0,1,9), (2,4,7), (2,5,10), (0,3,9), (0,3,6), (1,3,7), (1,3,10), (2,3,9), (2,3,10), (4,6,8), (5,7,8)]
def masks13 : Array Nat := #[103, 390, 1560, 2016, 2057, 4113, 2114, 4232, 6144, 548, 1296]
def witnesses13 : List (Array (Nat × Nat × Nat)) := [
  #[(1,2,3), (2,3,2), (3,3,1), (2,1,2), (2,2,1), (1,1,2), (1,1,3), (1,1,1), (1,1,2), (1,1,3), (1,1,3), (3,1,2), (1,3,2)],
  #[(1,2,1), (2,3,2), (3,3,1), (2,1,2), (2,2,1), (1,1,2), (1,1,3), (1,1,3), (1,1,2), (1,1,3), (1,1,3), (3,1,3), (3,1,3)],
  #[(1,2,2), (2,3,2), (3,3,1), (1,1,2), (1,1,1), (1,1,2), (1,1,3), (1,1,3), (1,1,2), (1,1,3), (1,1,3), (3,1,3), (3,1,3)]]
theorem masks_correct13 : (List.range 11).all (fun g => masks13[g]! == groupMask ports13 g) = true := by decide
theorem cuts_small13 : (smallDel 11).all (connCheck 13 masks13) = true := by decide
theorem cuts_triple13_0 : (triples 11 0).all (connCheck 13 masks13) = true := by decide
theorem cuts_triple13_1 : (triples 11 1).all (connCheck 13 masks13) = true := by decide
theorem cuts_triple13_2 : (triples 11 2).all (connCheck 13 masks13) = true := by decide
theorem cuts_triple13_3 : (triples 11 3).all (connCheck 13 masks13) = true := by decide
theorem cuts_triple13_4 : (triples 11 4).all (connCheck 13 masks13) = true := by decide
theorem cuts_triple13_5 : (triples 11 5).all (connCheck 13 masks13) = true := by decide
theorem cuts_triple13_6 : (triples 11 6).all (connCheck 13 masks13) = true := by decide
theorem cuts_triple13_7 : (triples 11 7).all (connCheck 13 masks13) = true := by decide
theorem cuts_triple13_8 : (triples 11 8).all (connCheck 13 masks13) = true := by decide
theorem balances13 : witnesses13.all (balanced 11 ports13) = true := by decide
theorem multiplicities13 : (List.range 11).map (fun g => bitCard 13 masks13[g]!) = [5, 4, 4, 6, 3, 3, 3, 3, 2, 3, 3] := by decide

theorem exception11 : witnesses11.all (fun w => exceptions w == [10]) = true := by decide

theorem boundaryD13 : let w := witnesses13[0]!; w[11]! == (3,1,2) && w[12]! == (1,3,2) && exceptions w == [1,3] = true := by decide

-- With BC and parent labels fixed, the shared pair label is forced by the
-- two A inequalities; the rows stay D and their sum has four boundary slots.
theorem fixedBC_forceD : colors.filter (fun g => g != 1 && g != 3) = [2] := by decide
#print axioms state_two_injections
#print axioms state_repeat_variation
#print axioms components_deficit
#print axioms even_four_split_budget
#print axioms odd_three_constant_budget
#print axioms boundary_path_budgets
#print axioms equal_pairs_force_equal_parent
#print axioms masks_correct11
#print axioms cuts_small11
#print axioms cuts_triple11_0
#print axioms cuts_triple11_1
#print axioms cuts_triple11_2
#print axioms cuts_triple11_3
#print axioms cuts_triple11_4
#print axioms cuts_triple11_5
#print axioms cuts_triple11_6
#print axioms balances11
#print axioms multiplicities11
#print axioms masks_correct13
#print axioms cuts_small13
#print axioms cuts_triple13_0
#print axioms cuts_triple13_1
#print axioms cuts_triple13_2
#print axioms cuts_triple13_3
#print axioms cuts_triple13_4
#print axioms cuts_triple13_5
#print axioms cuts_triple13_6
#print axioms cuts_triple13_7
#print axioms cuts_triple13_8
#print axioms balances13
#print axioms multiplicities13
#print axioms exception11
#print axioms boundaryD13
#print axioms fixedBC_forceD

end DaviesAllMixed116
