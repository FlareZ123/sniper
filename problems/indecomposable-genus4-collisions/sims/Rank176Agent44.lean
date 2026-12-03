import Std
namespace Rank176Agent44

def F : Nat := 0x4eeeb000
def G : Nat := 0x66682228
def bit (f x : Nat) : Nat := (f / 2^x) % 2
def par (x : Nat) : Nat := ((bit x 0)+(bit x 1)+(bit x 2)+(bit x 3)+(bit x 4))%2
def scalar (x y : Nat) : Nat := par (x &&& y)
def affineWord (f p : Nat) : Int :=
  ((List.range 32).map fun s => if bit f s == scalar s p then (1 : Int) else -1).sum

def m (f : Nat) : List Int := (List.range 32).map fun p => (affineWord f p + 10) / 4

def histogram (f : Nat) : List Nat :=
  (List.range 7).map fun j => ((m f).filter fun z => z == Int.ofNat j).length

def triples (f : Nat) : List Nat :=
  ((List.range 31).map fun i => ((List.range 32).map fun x =>
    (bit f (i+1) + bit f x + bit f ((i+1) ^^^ x)) % 2).sum)

def tripleHistogram (f : Nat) : List Nat :=
  (List.range 33).map fun j => ((triples f).filter fun x => x == j).length

structure Row where
  a : Nat
  b : Nat
  images : List Nat
  phase : Nat

def cert : List Row := [
  ⟨1,4,[1,10,16,2],0⟩,
  ⟨2,22,[20,6,29,19],12⟩,
  ⟨3,23,[20,6,13,3],12⟩,
  ⟨4,2,[4,8,16,1],0⟩,
  ⟨5,20,[20,8,10,1],0⟩,
  ⟨6,21,[20,28,25,19],12⟩,
  ⟨7,24,[4,24,5,3],12⟩,
  ⟨8,3,[4,8,16,3],8⟩,
  ⟨9,25,[24,4,6,17],0⟩,
  ⟨10,28,[20,24,13,3],12⟩,
  ⟨11,29,[12,20,29,19],12⟩,
  ⟨12,18,[4,8,9,18],0⟩,
  ⟨13,19,[4,8,17,18],4⟩,
  ⟨14,8,[6,1,2,22],12⟩,
  ⟨15,12,[1,15,2,30],12⟩,
  ⟨16,1,[4,8,2,24],0⟩,
  ⟨17,5,[8,16,5,15],5⟩,
  ⟨18,9,[4,16,9,15],6⟩,
  ⟨19,13,[12,16,9,7],7⟩,
  ⟨20,6,[7,8,9,16],4⟩,
  ⟨21,7,[5,8,11,16],0⟩,
  ⟨22,10,[11,4,5,16],6⟩,
  ⟨23,11,[9,4,7,16],2⟩,
  ⟨24,14,[11,12,16,13],8⟩,
  ⟨25,15,[9,12,16,15],0⟩,
  ⟨26,16,[4,8,10,1],2⟩,
  ⟨27,17,[4,8,10,17],3⟩,
  ⟨28,26,[24,4,1,19],8⟩,
  ⟨29,27,[24,4,17,3],9⟩,
  ⟨30,30,[20,12,1,19],10⟩,
  ⟨31,31,[20,12,17,3],11⟩]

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
  (List.range 16).all (fun t => (bit F (expand (hyperBasis r.a) t) + bit G (expand r.images t)) % 2 == scalar r.phase t)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem certificate_valid : cert.all rowOK = true ∧
  cert.length = 31 ∧
  (List.range 31).all (fun i => (cert.map (·.a)).contains (i+1)) = true ∧
  (List.range 31).all (fun i => (cert.map (·.b)).contains (i+1)) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem same_hist : histogram F = [3,2,7,12,5,2,1] ∧
    histogram G = [3,2,7,12,5,2,1] := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem integral_nonnegative :
  ((List.range 32).all fun p => (affineWord F p + 10) % 4 == 0 && affineWord F p >= -10) = true ∧
  ((List.range 32).all fun p => (affineWord G p + 10) % 4 == 0 && affineWord G p >= -10) = true := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem ranks : (m F).sum = 88 ∧ (m G).sum = 88 := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem inequivalent_invariant : tripleHistogram F ≠ tripleHistogram G := by decide

#print axioms certificate_valid
#print axioms same_hist
#print axioms integral_nonnegative
#print axioms ranks
#print axioms inequivalent_invariant
end Rank176Agent44
