import Std
namespace Rank144Agent44

def F : Nat := 0x2a6a80c0
def G : Nat := 0xea6a40c0
def MISS : Nat := 0x5000a
def bit (f x : Nat) : Nat := (f / 2^x) % 2
def par (x : Nat) : Nat := ((bit x 0)+(bit x 1)+(bit x 2)+(bit x 3)+(bit x 4))%2
def scalar (x y : Nat) : Nat := par (x &&& y)
def supported (s : Nat) : Bool := s != 0 && bit MISS s == 0
def affineWord (f p : Nat) : Int :=
  ((List.range 32).filter supported |>.map fun s => if bit f s == scalar s p then (1 : Int) else -1).sum

def m (f : Nat) : List Int := (List.range 32).map fun p => (affineWord f p + 9) / 4

def histogram (f : Nat) : List Nat :=
  (List.range 6).map fun j => ((m f).filter fun z => z == Int.ofNat j).length

def zeroPoints (f : Nat) : List Nat :=
  (List.range 32).filter fun p => (m f)[p]! == 0

def maxPoints (f : Nat) : List Nat :=
  (List.range 32).filter fun p => (m f)[p]! == 5

structure Row where
  a : Nat
  b : Nat
  images : List Nat
  phase : Nat

def cert : List Row := [
  ⟨1,9,[2,4,9,18],8⟩,
  ⟨2,2,[1,4,8,16],0⟩,
  ⟨3,7,[3,6,8,16],2⟩,
  ⟨4,4,[1,2,8,16],0⟩,
  ⟨5,1,[4,2,8,18],0⟩,
  ⟨6,10,[1,10,4,16],2⟩,
  ⟨7,15,[10,26,5,3],10⟩,
  ⟨8,8,[1,2,4,16],0⟩,
  ⟨9,13,[9,2,12,16],0⟩,
  ⟨10,3,[3,8,12,16],0⟩,
  ⟨11,6,[7,6,14,16],7⟩,
  ⟨12,12,[1,2,15,16],9⟩,
  ⟨13,5,[8,2,13,18],8⟩,
  ⟨14,11,[3,10,20,16],0⟩,
  ⟨15,14,[11,10,28,16],0⟩,
  ⟨16,16,[1,2,4,9],0⟩,
  ⟨17,17,[17,2,4,25],8⟩,
  ⟨18,26,[1,18,23,25],11⟩,
  ⟨19,18,[19,1,22,8],4⟩,
  ⟨20,20,[1,2,21,8],4⟩,
  ⟨21,21,[17,2,5,8],0⟩,
  ⟨22,19,[18,3,4,8],0⟩,
  ⟨23,27,[17,18,7,27],14⟩,
  ⟨24,24,[1,2,4,25],8⟩,
  ⟨25,25,[17,2,4,9],0⟩,
  ⟨26,30,[1,18,21,11],7⟩,
  ⟨27,22,[19,1,7,26],6⟩,
  ⟨28,28,[1,2,22,27],12⟩,
  ⟨29,29,[17,2,22,11],4⟩,
  ⟨30,23,[18,3,23,26],3⟩,
  ⟨31,31,[17,18,5,9],2⟩]

def hyperBasis (a : Nat) : List Nat :=
  let p := if a >= 16 then 4 else if a >= 8 then 3 else if a >= 4 then 2 else if a >= 2 then 1 else 0
  ((List.range 5).filter (· != p)).map fun j => (2^j) ^^^ ((bit a j) * 2^p)

def expand (ws : List Nat) (t : Nat) : Nat :=
  ((ws.zipIdx).map fun q => if bit t q.2 == 1 then q.1 else 0).foldl (· ^^^ ·) 0

def rowOK (r : Row) : Bool :=
  let u := (List.range 16).map (expand (hyperBasis r.a))
  let v := (List.range 16).map (expand r.images)
  r.images.length == 4 && u.eraseDups.length == 16 && v.eraseDups.length == 16 &&
  u.all (fun x => x < 32 && scalar r.a x == 0) &&
  v.all (fun x => x < 32 && scalar r.b x == 0) &&
  (List.range 16).all (fun t =>
    let x := expand (hyperBasis r.a) t
    let y := expand r.images t
    supported x == supported y && (!supported x || (bit F x + bit G y)%2 == scalar r.phase t))

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem certificate_valid : cert.all rowOK = true ∧
  cert.length = 31 ∧
  (List.range 31).all (fun i => (cert.map (·.a)).contains (i+1)) = true ∧
  (List.range 31).all (fun i => (cert.map (·.b)).contains (i+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem same_hist : histogram F = [3,7,8,8,5,1] ∧
    histogram G = [3,7,8,8,5,1] := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem integral_nonnegative :
  ((List.range 32).all fun p => (affineWord F p + 9) % 4 == 0 && affineWord F p >= -9) = true ∧
  ((List.range 32).all fun p => (affineWord G p + 9) % 4 == 0 && affineWord G p >= -9) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem ranks : (m F).sum  = 72 ∧ (m G).sum  = 72 := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem inequivalent_invariant : zeroPoints F = [8,19,22] ∧
  zeroPoints G = [6,7,17] ∧ maxPoints F = [1] ∧ maxPoints G = [16] ∧
  (8 ^^^ 19 ^^^ 22 : Nat) ≠ 1 ∧ (6 ^^^ 7 ^^^ 17 : Nat) = 16 := by decide

#print axioms certificate_valid
#print axioms same_hist
#print axioms integral_nonnegative
#print axioms ranks
#print axioms inequivalent_invariant
end Rank144Agent44
