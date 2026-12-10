import Std
namespace BridgeClasses77

-- Exact minimal zero-sum multisets in Z/10 of length 7 or 8.
-- Sorted nonempty residues. A zero-free prefix and total zero characterize
-- minimality, since any proper zero subset including the last term has a
-- nonempty zero complement in the prefix.
def rotate (m a : Nat) : Nat := ((m <<< a) &&& 1023) ||| (m >>> (10-a))
def prefixes : Nat → Nat → Nat → Nat → List (List Nat × Nat)
  | 0, _, _, sum => [([],sum)]
  | n+1, lo, m, sum => (List.range' lo (10-lo)).flatMap fun a =>
      let sh := rotate m a
      if sh.testBit 0 then [] else
        (prefixes n a (m ||| sh) ((sum+a)%10)).map fun (xs,s) => (a::xs,s)
def atoms (n : Nat) : List (List Nat) :=
  (prefixes (n-1) 1 1 0).filterMap fun (xs,s) =>
    let last := 10-s
    if s != 0 && xs.getLastD 1 ≤ last then some (xs++[last]) else none

def countR (xs : List Nat) (u r : Nat) : Nat :=
  xs.countP fun x => (u*x)%10 == r

def norm7 (xs : List Nat) : Bool := [1,3,7,9].any fun u =>
  (countR xs u 1==6 && countR xs u 4==1) ||
  (countR xs u 1==5 && countR xs u 2==1 && countR xs u 3==1) ||
  (countR xs u 1==4 && countR xs u 2==3)
def norm8 (xs : List Nat) : Bool := [1,3,7,9].any fun u =>
  (countR xs u 1==7 && countR xs u 3==1) ||
  (countR xs u 1==6 && countR xs u 2==2)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c10_seven : (atoms 7).all norm7 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c10_eight : (atoms 8).all norm8 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c10_seven_mark_counts : (atoms 7).all (fun xs =>
    let n := xs.countP fun x => x%2==1
    n==4 || n==6) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c10_eight_mark_counts : (atoms 8).all (fun xs =>
    let n := xs.countP fun x => x%2==1
    n==6 || n==8) = true := by decide

-- Puncture only unmarked coordinates; in a characteristic-five equality
-- the six nonzero coordinate classes have exactly u=3-s classes with
-- unmarked atoms, because those coordinates are linearly independent.
theorem pure_mark_singletons (s u pure singles marks : Nat)
    (hs : 1≤s) (hu : s+u=3) (hpure : pure+u=6)
    (hm : marks≤6) (hcount : singles+2*(pure-singles)≤marks)
    (hsp : singles≤pure) : 2*s≤singles := by omega

theorem active_rank_two_equality (pure singles : Nat)
    (hpure : pure=5) (hs : singles≤3) (hsp : singles≤pure)
    (hcount : singles+2*(pure-singles)≤6) : False := by omega

theorem rank_three_equality_loss (loss : Nat) (hlo : 3≤loss) (hhi : loss≤4) :
    loss=3 ∨ loss=4 := by omega

-- Length-eight class atom, with at most six original marks, has exactly
-- six odd classes. Then every marked position is in a separate class.
theorem six_odd_classes (odd marks : Nat) (hodd : odd=6 ∨ odd=8)
    (hm : marks=6) (hc : odd≤marks) : odd=marks := by omega

theorem four_pure_classes (pure unmarked : Nat) (h : pure+unmarked=8)
    (hu : unmarked=4) : pure=4 := by omega

-- Three or more pure singleton marked classes when there are four pure
-- classes and exactly four odd classes among seven total: if only two
-- pure singletons, the remaining two pure classes each use at least two
-- marks, so all six marks are used and only two classes can be odd.
theorem seven_classes_three_pure (single double multi rem odd : Nat)
    (hclasses : single+double+multi=4)
    (hmarks : single+2*double+3*multi+rem≤6)
    (hodd : odd≤single+multi+rem) (hfour : odd=4) : single≥3 := by omega

#eval (atoms 7).length
#eval (atoms 8).length
#print axioms c10_seven
#print axioms c10_eight
#print axioms c10_seven_mark_counts
#print axioms c10_eight_mark_counts
#print axioms pure_mark_singletons
#print axioms active_rank_two_equality
#print axioms rank_three_equality_loss
#print axioms six_odd_classes
#print axioms four_pure_classes
#print axioms seven_classes_three_pure
end BridgeClasses77
