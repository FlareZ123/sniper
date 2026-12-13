import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
set_option linter.unusedSimpArgs false
namespace FoldedCube57
abbrev Point := BitVec 8

def gen : List Point := [1,2,4,8,16,32,64,128,255]
def parityN (x : Point) : Nat → Bool
  | 0 => false
  | n+1 => parityN x n ^^ x.getLsbD n
def parity (x : Point) : Bool := parityN x 8
/-- Quotient coordinates of the even parity extension of an ordinary Q8 word. -/
def codeMap (x : Point) : Point := x ^^^ (if parity x then 255#8 else 0#8)
/-- Quotient coordinates of the odd parity extension (demand side). -/
def demandMap (x : Point) : Point := x ^^^ (if parity x then 0#8 else 255#8)
def hd (x y : Point) : Nat := ((x ^^^ y).cpop).toNat

def adj (x y : Point) : Prop := (x ^^^ y) ∈ gen

def closedBall (x y : Point) : Prop := hd x y ≤ 1

theorem xorCross (a b c d : Bool) : ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c) ^^ (b ^^ d)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem parityN_xor (x y : Point) (n : Nat) : parityN (x ^^^ y) n = (parityN x n ^^ parityN y n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [parityN, ih, BitVec.getLsbD_xor]
    exact xorCross _ _ _ _

theorem parity_xor (x y : Point) : parity (x ^^^ y) = (parity x ^^ parity y) := parityN_xor x y 8

theorem codeMap_involutive (x : Point) : codeMap (codeMap x) = x := by
  have p0 : parity (0#8) = false := by decide
  have p255 : parity (255#8) = false := by decide
  unfold codeMap
  rw [parity_xor]
  cases hx : parity x <;> simp [hx,p0,p255,BitVec.xor_assoc]

theorem demandMap_involutive (x : Point) : demandMap (demandMap x) = x := by
  have p0 : parity (0#8) = false := by decide
  have p255 : parity (255#8) = false := by decide
  unfold demandMap
  rw [parity_xor]
  cases hx : parity x <;> simp [hx,p0,p255,BitVec.xor_assoc]

theorem bxLeftComm (x y z : Point) : x ^^^ (y ^^^ z) = y ^^^ (x ^^^ z) := by
  rw [← BitVec.xor_assoc, BitVec.xor_comm x y, BitVec.xor_assoc]

/-- The membership equivalence can be reduced from all pairs to their XOR. -/
theorem mapDifference (x y : Point) : codeMap x ^^^ demandMap y = (x ^^^ y) ^^^ (if parity (x ^^^ y) then 0#8 else 255#8) := by
  rw [parity_xor]
  unfold codeMap demandMap
  cases hx : parity x <;> cases hy : parity y <;> simp [hx,hy,BitVec.xor_assoc,BitVec.xor_comm,bxLeftComm,BitVec.xor_self]

theorem differenceBall : ∀ u : Point, ((u ^^^ (if parity u then 0#8 else 255#8)) ∈ gen) ↔ u.cpop.toNat ≤ 1 := by decide

theorem exactBallBridge (x y : Point) : adj (codeMap x) (demandMap y) ↔ closedBall x y := by
  unfold adj closedBall hd
  rw [mapDifference]
  exact differenceBall (x ^^^ y)

def G (f : Point → Int) (x : Point) : Int := (gen.map (fun g => f (x ^^^ g))).sum

def G2 (f : Point → Bool) (x : Point) : Bool := (gen.map (fun g => f (x ^^^ g))).foldl (· ^^ ·) false

theorem xorFoldAcc (l : List Bool) (a : Bool) : l.foldl (· ^^ ·) a = (a ^^ l.foldl (· ^^ ·) false) := by
  induction l generalizing a with
  | nil => simp
  | cons b l ih =>
    change l.foldl (· ^^ ·) (a ^^ b) = (a ^^ l.foldl (· ^^ ·) (false ^^ b))
    rw [ih (a ^^ b), ih (false ^^ b)]
    simp [Bool.false_xor, Bool.xor_assoc]

theorem foldNested (l : List Point) (F : Point → List Bool) (a : Bool) :
    (l.map (fun g => (F g).foldl (· ^^ ·) false)).foldl (· ^^ ·) a = (l.flatMap F).foldl (· ^^ ·) a := by
  induction l generalizing a with
  | nil => rfl
  | cons g l ih =>
    simp only [List.map_cons, List.foldl_cons, List.flatMap_cons, List.foldl_append]
    rw [xorFoldAcc (F g) a, ih]

def Klist : List Point := gen.flatMap (fun g => gen.map (fun h => g ^^^ h))
def pairHalf : List Point := [0,0,0,0] ++ gen.flatMap (fun g => (gen.filter (fun h => g.toNat < h.toNat)).map (fun h => g ^^^ h))
def pairedK : List Point := 0#8 :: pairHalf.flatMap (fun u => [u,u])
theorem kernelPermutation : Klist.Perm pairedK := by decide

theorem foldPairs (l : List Point) (f : Point → Bool) (a : Bool) :
    ((l.flatMap (fun u => [u,u])).map f).foldl (· ^^ ·) a = a := by
  induction l generalizing a with
  | nil => rfl
  | cons u l ih =>
    simp only [List.flatMap_cons, List.map_append, List.foldl_append, List.map_cons, List.map_nil, List.foldl_cons, List.foldl_nil, Bool.xor_assoc, Bool.xor_self, Bool.xor_false]
    exact ih a

/-- XOR convolution by the nine folded generators is self-inverse on
    arbitrary Boolean functions. Not a finite census of functions. -/
theorem parityInversion (f : Point → Bool) (x : Point) : G2 (G2 f) x = f x := by
  unfold G2
  rw [foldNested]
  have he : gen.flatMap (fun g => gen.map (fun h => f ((x ^^^ g) ^^^ h))) = Klist.map (fun u => f (x ^^^ u)) := by
    simp only [Klist,List.map_flatMap,List.map_map,Function.comp_def,BitVec.xor_assoc]
  rw [he]
  have hp := kernelPermutation.map (fun u => f (x ^^^ u))
  rw [hp.foldl_eq' (fun a _ b _ c => by simp only [Bool.xor_assoc]; rw [Bool.xor_comm a b]) false]
  simp only [pairedK,List.map_cons,List.foldl_cons,BitVec.xor_zero,Bool.false_xor]
  exact foldPairs pairHalf (fun u => f (x ^^^ u)) (f x)

/-- Folded distance is the lesser of the two weights of the nine-bit
    representatives: the 8-bit quotient uses ninth coordinate zero. -/
def distance (u : Point) : Nat := min u.cpop.toNat (9-u.cpop.toNat)
def K (u : Point) : Int := match distance u with
  | 0 => 128 | 1 => 35 | 2 => -16 | 3 => -10 | _ => 8

theorem inverseAtDifference : ∀ u : Point, G K u = (if u=0 then 315 else 0) := by decide

theorem inverseConvolution (x y : Point) : G (fun z => K (z ^^^ y)) x = (if x=y then 315 else 0) := by
  have h := inverseAtDifference (x ^^^ y)
  unfold G at h ⊢
  have he : ∀ g : Point, (x ^^^ g) ^^^ y = (x ^^^ y) ^^^ g := by
    intro g; rw [BitVec.xor_assoc x g y, BitVec.xor_comm g y, ← BitVec.xor_assoc]
  simp only [he]
  simpa [BitVec.xor_eq_zero_iff] using h

#print axioms codeMap_involutive
#print axioms demandMap_involutive
#print axioms parity_xor
#print axioms mapDifference
#print axioms differenceBall
#print axioms exactBallBridge
#print axioms parityInversion
#print axioms inverseAtDifference
#print axioms inverseConvolution
end FoldedCube57
