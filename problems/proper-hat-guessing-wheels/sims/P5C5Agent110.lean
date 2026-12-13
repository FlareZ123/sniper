import Std
namespace P5C5Agent110
-- Rows in left-to-right observation order; 9 marks an unused view.
def rows : Array (Array (Array Nat)) := #[
  #[#[9,5,6,7,2,1,4,1,3],
    #[6,9,4,6,7,8,2,3,5],
    #[4,7,9,8,6,0,5,8,4],
    #[8,5,8,9,7,8,0,1,7],
    #[6,7,5,6,9,8,2,3,5]],
  #[#[9,9,9,9,9,9,9,9,9,9,8,3,2,2,8,3,8,4,9,8,3,7,8,8,3,8,7,9,4,5,2,2,8,5,6,6,9,2,5,7,8,8,5,8,1,9,7,3,2,7,6,3,6,6,9,8,5,5,7,1,4,8,1,9,8,6,2,2,8,5,6,1,9,7,3,7,2,6,3,6,4],
    #[7,9,3,7,2,6,3,3,6,9,9,9,9,9,9,9,9,9,3,9,5,5,7,0,5,3,0,4,9,4,5,8,6,4,8,4,7,9,3,5,7,6,3,3,6,7,9,4,7,2,0,4,3,4,5,9,4,7,8,8,5,8,4,5,9,5,5,8,6,3,8,6,2,9,4,2,7,6,4,3,6],
    #[4,8,9,5,8,7,4,8,4,4,6,9,0,0,6,4,6,4,9,9,9,9,9,9,9,9,9,5,0,9,0,0,0,5,1,6,5,7,9,7,6,7,5,6,0,4,8,9,0,0,7,3,8,0,7,7,9,5,0,7,5,1,0,4,6,9,0,0,0,5,3,4,4,6,9,0,0,0,4,1,4],
    #[7,7,5,9,2,6,5,1,1,5,8,5,9,8,0,5,8,0,7,8,7,9,0,0,4,8,0,9,9,9,9,9,9,9,9,9,7,6,0,9,2,6,2,1,1,7,7,7,9,8,0,4,1,4,5,8,7,9,8,0,2,8,1,5,8,6,9,2,6,5,6,0,6,7,7,9,2,6,5,6,1],
    #[5,8,7,1,9,3,2,8,2,6,6,6,7,9,0,2,6,2,5,7,5,5,9,1,5,1,1,1,6,6,5,9,1,2,1,1,9,9,9,9,9,9,9,9,9,6,6,6,7,9,8,2,6,0,7,7,5,7,9,8,5,1,2,6,6,5,5,9,0,2,8,2,7,6,6,2,9,1,2,1,1]],
  #[#[9,9,9,9,9,9,9,9,9,9,3,3,2,2,3,4,4,3,9,8,6,7,7,8,7,8,5,9,8,5,1,8,8,5,1,5,9,2,3,1,7,3,5,3,3,9,8,3,7,8,8,7,8,7,9,3,3,2,2,3,2,1,3,9,6,5,2,2,8,2,8,5,9,3,3,2,2,3,2,6,3],
    #[6,9,3,7,8,8,2,8,2,9,9,9,9,9,9,9,9,9,3,9,5,6,8,0,5,0,6,5,9,4,4,5,8,5,8,4,7,9,5,7,3,8,7,6,5,7,9,4,4,7,8,8,8,4,7,9,4,4,3,3,7,3,4,6,9,6,6,8,8,5,8,6,6,9,6,6,3,3,5,3,6],
    #[7,7,9,6,7,6,7,6,6,4,6,9,0,6,4,0,6,4,9,9,9,9,9,9,9,9,9,4,0,9,5,8,0,0,0,5,5,7,9,5,5,3,5,3,5,4,7,9,7,8,1,7,1,4,4,8,9,7,3,0,0,0,0,4,8,9,4,8,6,8,6,4,5,6,9,5,5,0,0,0,5],
    #[1,6,6,9,6,1,7,1,7,5,0,5,9,5,0,5,0,5,1,0,7,9,0,0,7,0,5,9,9,9,9,9,9,9,9,9,1,0,0,9,7,1,7,1,7,1,8,7,9,7,4,8,8,7,5,0,4,9,8,4,8,8,4,8,6,5,9,6,4,8,8,6,5,0,5,9,6,0,5,6,5],
    #[2,7,7,1,9,2,2,6,2,2,6,6,6,9,2,2,6,2,5,7,5,1,9,1,5,1,7,1,7,0,7,9,1,7,8,7,9,9,9,9,9,9,9,9,9,8,7,6,1,9,1,7,1,0,8,8,5,0,9,8,5,8,5,5,8,6,6,9,2,5,6,5,2,6,6,6,9,2,2,0,2]],
  #[#[9,9,9,9,9,9,9,9,9,9,6,6,2,2,8,8,2,6,9,8,8,7,5,7,7,3,1,9,7,8,7,1,2,2,2,6,9,2,5,6,7,7,7,1,6,9,3,3,7,7,4,3,3,1,9,8,5,4,5,7,7,4,5,9,4,5,2,5,2,2,2,5,9,6,3,2,2,6,2,2,6],
    #[8,9,3,8,3,3,8,3,2,9,9,9,9,9,9,9,9,9,3,9,5,8,7,8,8,5,5,6,9,6,6,0,6,8,6,0,6,9,6,7,5,6,5,5,5,7,9,4,4,3,7,7,4,4,7,9,4,7,7,4,5,5,4,8,9,8,8,2,8,8,5,4,6,9,6,6,3,3,3,3,6],
    #[4,3,9,4,8,4,3,8,4,4,4,9,0,6,4,3,8,4,9,9,9,9,9,9,9,9,9,8,0,9,8,1,0,0,8,6,7,6,9,6,7,7,7,6,6,1,7,9,7,7,1,7,1,7,4,5,9,4,5,7,8,5,5,4,5,9,4,5,4,5,8,5,3,0,9,1,0,0,0,6,0],
    #[8,4,8,9,2,8,8,8,2,8,6,6,9,8,8,8,6,6,1,4,7,9,0,7,1,4,4,9,9,9,9,9,9,9,9,9,1,7,0,9,6,1,1,1,7,7,6,7,9,2,7,1,8,6,8,0,5,9,8,0,0,8,0,5,0,4,9,2,0,0,5,0,5,5,5,9,5,6,2,5,5],
    #[2,6,6,1,9,2,2,6,6,2,8,8,6,9,2,2,8,2,7,7,1,1,9,8,8,1,7,1,6,6,6,9,7,0,0,7,9,9,9,9,9,9,9,9,9,1,7,1,1,9,7,1,1,7,5,5,8,5,9,8,8,0,5,3,5,5,5,9,0,5,0,5,2,3,6,6,9,2,3,3,2]],
  #[#[9,6,8,5,8,6,7,2,7],
    #[3,9,5,8,6,3,4,8,4],
    #[7,4,9,0,7,0,5,6,5],
    #[4,8,7,9,6,6,0,6,1],
    #[2,5,1,8,9,7,5,6,3]]]
def guess (i h a b : Nat) : Nat :=
  ((rows[i]!).getD h #[]).getD (if i==0 then b else if i==4 then a else 9*a+b) 9
def Q := List.range 9
def active := List.range 5
def legal : Bool := active.all fun h => Q.all fun a => Q.all fun b =>
  if h==a || h==b then true else
    (List.range 5).all fun i =>
      let x := guess i h a b
      x<9 && x != h && (i==0 || x != a) && (i==4 || x != b)
def hit (h a b c d e : Nat) : Bool :=
  guess 0 h 0 b == a || guess 1 h a c == b || guess 2 h b d == c ||
  guess 3 h c e == d || guess 4 h d 0 == e
def separatedStart (h a : Nat) : Bool :=
  let k := (h+1)%5
  let D := Q.filter (fun x => x != h && x != k)
  if a==h || a==k then true else
    D.all fun b => if a==b then true else
    D.all fun c => if b==c then true else
    D.all fun d => if c==d then true else
    D.all fun e => if d==e then true else hit h a b c d e || hit k a b c d e
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem legal_all : legal = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_0_2 : separatedStart 0 2 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_0_3 : separatedStart 0 3 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_0_4 : separatedStart 0 4 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_0_5 : separatedStart 0 5 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_0_6 : separatedStart 0 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_0_7 : separatedStart 0 7 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_0_8 : separatedStart 0 8 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_1_0 : separatedStart 1 0 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_1_3 : separatedStart 1 3 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_1_4 : separatedStart 1 4 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_1_5 : separatedStart 1 5 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_1_6 : separatedStart 1 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_1_7 : separatedStart 1 7 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_1_8 : separatedStart 1 8 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_2_0 : separatedStart 2 0 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_2_1 : separatedStart 2 1 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_2_4 : separatedStart 2 4 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_2_5 : separatedStart 2 5 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_2_6 : separatedStart 2 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_2_7 : separatedStart 2 7 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_2_8 : separatedStart 2 8 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_3_0 : separatedStart 3 0 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_3_1 : separatedStart 3 1 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_3_2 : separatedStart 3 2 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_3_5 : separatedStart 3 5 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_3_6 : separatedStart 3 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_3_7 : separatedStart 3 7 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_3_8 : separatedStart 3 8 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_4_1 : separatedStart 4 1 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_4_2 : separatedStart 4 2 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_4_3 : separatedStart 4 3 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_4_5 : separatedStart 4 5 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_4_6 : separatedStart 4 6 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_4_7 : separatedStart 4 7 = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 10000000 in
theorem sep_4_8 : separatedStart 4 8 = true := by decide

#print axioms legal_all
#print axioms sep_0_2
#print axioms sep_0_3
#print axioms sep_0_4
#print axioms sep_0_5
#print axioms sep_0_6
#print axioms sep_0_7
#print axioms sep_0_8
#print axioms sep_1_0
#print axioms sep_1_3
#print axioms sep_1_4
#print axioms sep_1_5
#print axioms sep_1_6
#print axioms sep_1_7
#print axioms sep_1_8
#print axioms sep_2_0
#print axioms sep_2_1
#print axioms sep_2_4
#print axioms sep_2_5
#print axioms sep_2_6
#print axioms sep_2_7
#print axioms sep_2_8
#print axioms sep_3_0
#print axioms sep_3_1
#print axioms sep_3_2
#print axioms sep_3_5
#print axioms sep_3_6
#print axioms sep_3_7
#print axioms sep_3_8
#print axioms sep_4_1
#print axioms sep_4_2
#print axioms sep_4_3
#print axioms sep_4_5
#print axioms sep_4_6
#print axioms sep_4_7
#print axioms sep_4_8
end P5C5Agent110
