import Std
namespace AURankSeven87

def mulAux (q p : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | n+1, a, b =>
    let t := a * 2
    let t := if t >= q then Nat.xor t p else t
    Nat.xor (if b % 2 == 1 then a else 0) (mulAux q p n t (b / 2))
def mul (m p a b : Nat) : Nat := mulAux (2^m) p m a b
def add3 (a b c : Nat) : Nat := Nat.xor a (Nat.xor b c)
def det (m p : Nat) (u v w : Nat × Nat × Nat) : Nat :=
  let times := mul m p
  let (a,b,c) := u
  let (d,e,f) := v
  let (g,h,i) := w
  add3 (times a (Nat.xor (times e i) (times f h)))
       (times b (Nat.xor (times d i) (times f g)))
       (times c (Nat.xor (times d h) (times e g)))
def col (m p : Nat) (b : List Nat) (d v : Nat) : Nat × Nat × Nat :=
  let x := (List.range 7).foldl (fun x i => if v.testBit i then Nat.xor x (b[i]!) else x) 0
  let x2 := mul m p x x
  (x,x2,Nat.xor (mul m p x2 x2) (if v.testBit 6 then d else 0))
def rows (i j k pivot : Nat) : List Nat :=
  (List.range 128).filter fun x =>
    x % (2^pivot) == 0 && x.testBit pivot &&
      (pivot == i || !x.testBit i) && (pivot == j || !x.testBit j) && (pivot == k || !x.testBit k)
def pivots : List (Nat × Nat × Nat) := (List.range 7).flatMap fun i =>
  (List.range 7).flatMap fun j => (List.range 7).filterMap fun k =>
    if i < j && j < k then some (i,j,k) else none
def bases : List (Nat × Nat × Nat) := pivots.flatMap fun (i,j,k) =>
  (rows i j k i).flatMap fun x => (rows i j k j).flatMap fun y =>
  (rows i j k k).map fun z => (x,y,z)
def fieldCheck (m p : Nat) (b : List Nat) (d : Nat) (ex : Nat × Nat × Nat) : Bool :=
  let cs := (List.range 128).map (col m p b d) |>.toArray
  bases.all fun (x,y,z) => (det m p cs[x]! cs[y]! cs[z]! == 0) == ((x,y,z) == ex)
def remAux (p d : Nat) : Nat → Nat → Nat
  | 0, n => n
  | k+1, n => remAux p d k (if n.testBit (d+k) then Nat.xor n (p * 2^k) else n)
def irreducibleCheck (m p : Nat) : Bool :=
  (2^m ≤ p && p < 2^(m+1)) &&
  (List.range (m/2)).all fun i =>
    let d := i+1
    (List.range (2^d)).all fun a => remAux (2^d+a) d (m-d+1) p != 0
def independentCheck (b : List Nat) : Bool :=
  let vals := (List.range 128).map (fun v => (List.range 7).foldl (fun x i => if v.testBit i then Nat.xor x (b[i]!) else x) 0)
  vals.eraseDups.length == 128

def exceptionalCheck (m p : Nat) (b : List Nat) (d : Nat) (x y z : Nat) : Bool :=
  det m p (col m p b d x) (col m p b d y) (col m p b d z) == 0
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem basis_count : bases.length = 11811 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem moduli : [(7,131),(8,283),(9,515),(10,1033),(11,2053),(12,4105),(13,8219)].all
    (fun (m,p) => irreducibleCheck m p) = true := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem independence : [[1,933,250,197,193,370,625], [1,791,31,1747,1188,556,591], [1,2417,1415,3534,2444,2934,2193], [1,4979,737,4389,7834,786,2391]].all independentCheck = true := by decide
theorem exceptional10 : exceptionalCheck 10 1033 [1,933,250,197,193,370,625] 209 113 10 92 = true := by decide
theorem exceptional11 : exceptionalCheck 11 2053 [1,791,31,1747,1188,556,591] 91 41 58 108 = true := by decide
theorem exceptional12 : exceptionalCheck 12 4105 [1,2417,1415,3534,2444,2934,2193] 5 34 20 64 = true := by decide
theorem exceptional13 : exceptionalCheck 13 8219 [1,4979,737,4389,7834,786,2391] 8 7 56 64 = true := by decide
#print axioms basis_count
#print axioms moduli
#print axioms independence
#print axioms exceptional10
#print axioms exceptional11
#print axioms exceptional12
#print axioms exceptional13
end AURankSeven87
