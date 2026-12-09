import Std
namespace AUQuadratic89
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def fm (a b : Nat) : Nat :=
  (#[#[0,0,0,0],#[0,1,2,3],#[0,2,3,1],#[0,3,1,2]])[a]![b]!
def digit (m i : Nat) : Nat := (m >>> (2*i)) &&& 3

def applyMap (m v : Nat) : Nat :=
  let x := v &&& 3
  let y := (v >>> 2) &&& 3
  (fm (digit m 0) x ^^^ fm (digit m 1) y ^^^ fm x x) |||
    ((fm (digit m 2) x ^^^ fm (digit m 3) y ^^^ fm y y) <<< 2)

def low (m : Nat) : Bool :=
  ((List.range 16).filter (fun v => applyMap m v == 0)).length >= 4
def bad : List Nat := [20,40,60,65,66,67,69,75,78,81,99,114,129,130,131,135,138,141,147,162,177,193,194,195,198,201,207,210,225,243]
theorem exact_bad : (List.range 256).filter low = bad := by decide
def td (a : Nat) : Nat := (#[0,3,1,2])[a]!
def full (m : Nat) : Bool :=
  fm (td (digit m 0)) (td (digit m 3)) != fm (td (digit m 1)) (td (digit m 2))
def parity (n : Nat) : Nat :=
  (((n ^^^ (n >>> 4)) ^^^ ((n ^^^ (n >>> 4)) >>> 2)) ^^^ (((n ^^^ (n >>> 4)) ^^^ ((n ^^^ (n >>> 4)) >>> 2)) >>> 1)) &&& 1
def rank : Nat → List Nat → Nat
  | 0, _ => 0
  | k+1, xs =>
    match xs.find? (fun x => ((x >>> k) &&& 1) == 1) with
    | none => rank k xs
    | some p => 1 + rank k (xs.map (fun x => if ((x >>> k) &&& 1) == 1 then x ^^^ p else x))
def sliceRank (a b : Nat) : Nat :=
  let xs := bad.filter (fun m => parity (a &&& m) == b)
  match xs with
  | [] => 0
  | p :: ps => rank 8 (ps.map (fun x => x ^^^ p))
def check (start len : Nat) : Bool :=
  (List.range len).all fun i =>
    let a := start+i
    !full a || (sliceRank a 0 == 7 && sliceRank a 1 == 7)

theorem check_0 : check 0 16 = true := by decide
theorem check_16 : check 16 16 = true := by decide
theorem check_32 : check 32 16 = true := by decide
theorem check_48 : check 48 16 = true := by decide
theorem check_64 : check 64 16 = true := by decide
theorem check_80 : check 80 16 = true := by decide
theorem check_96 : check 96 16 = true := by decide
theorem check_112 : check 112 16 = true := by decide
theorem check_128 : check 128 16 = true := by decide
theorem check_144 : check 144 16 = true := by decide
theorem check_160 : check 160 16 = true := by decide
theorem check_176 : check 176 16 = true := by decide
theorem check_192 : check 192 16 = true := by decide
theorem check_208 : check 208 16 = true := by decide
theorem check_224 : check 224 16 = true := by decide
theorem check_240 : check 240 16 = true := by decide
#print axioms exact_bad
#print axioms check_0
#print axioms check_240
end AUQuadratic89
