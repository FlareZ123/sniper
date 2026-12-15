import Std

/- Independent finite certificate for the C3 exceptional cut table in
   A72's primitive-classification manuscript b31a5cede45a033fe74e4f57978b9023ad7677d3.
   No native_decide, external axioms, or imported author enumeration.
   Words are base-3 integers, first coordinate least significant.
   Cut k is 2*k in the six-port order (first port has color 0).
   This checks the finite case only; not the arbitrary-dimension proof. -/
namespace WhiteC3Agent7

set_option maxRecDepth 100000
set_option maxHeartbeats 0

def digit (w i : Nat) : Nat := w / 3^i % 3

def inside (d w p : Nat) : Bool :=
  (List.range d).all fun i => digit w i != digit p i

def mult (d : Nat) (ws : List Nat) (p : Nat) : Nat :=
  (ws.filter fun w => inside d w p).length

def skeletonAt (d : Nat) (ws : List Nat) (p : Nat) : Bool :=
  let n := mult d ws p
  n == 0 || n == 2

def isSkeleton (d : Nat) (ws : List Nat) : Bool :=
  (List.range (3^d)).all (skeletonAt d ws)

def V : List Nat := [0,12,7,22,17,20]

def bit (k i : Nat) : Nat := 2*k / 2^i % 2

def side (k c : Nat) : List Nat :=
  ((List.range 6).filter fun i => bit k i == c).map fun i => V.getD i 0

def forbidden (k : Nat) : List Nat :=
  let x := side k 0
  let y := side k 1
  (List.range 27).filter fun p => mult 3 x p == 2 || mult 3 y p == 2

def cross (k : Nat) : List Nat :=
  let x := side k 0
  let y := side k 1
  (List.range 27).filter fun p => mult 3 x p == 1 && mult 3 y p == 1

def allowed (k : Nat) : List Nat :=
  let f := forbidden k
  (List.range 27).filter fun z => f.all fun p => !(inside 3 z p)

def expected (k : Nat) : List Nat :=
  match k with
  | 1 => [12] | 2 => [7] | 4 => [22] | 7 => [1,14]
  | 8 => [17] | 11 => [9,25] | 13 => [4,11] | 14 => [15,19]
  | 16 => [20] | 19 => [5,10,24] | 21 => [3,26] | 22 => [16,18]
  | 25 => [2,13] | 26 => [6,23] | 28 => [8,21] | 31 => [0]
  | _ => []

def full (k : Nat) : List Nat :=
  side k 0 ++ (side k 1).map (fun w => w+27) ++
  (allowed k).map (fun z => z+54)

def C4 : List Nat := [0, 39, 7, 22, 67, 44, 47, 56]

def Q : List Nat := (List.range 3).flatMap fun a =>
  (List.range 3).map fun b => a + 3*b + 9*((a+b)%3) + 27*((a+2*b)%3)

structure Iso where
  coords : List Nat
  syms : List (List Nat)
  deriving Repr

def idIso : Iso := ⟨[0,1,2,3],[[0,1,2],[0,1,2],[0,1,2],[0,1,2]]⟩

def iso (k : Nat) : Iso := match k with
  | 7 => ⟨[0,2,1,3], [[0,1,2],[1,0,2],[1,0,2],[1,0,2]]⟩
  | 11 => ⟨[0,1,3,2], [[1,2,0],[1,2,0],[1,0,2],[2,0,1]]⟩
  | 13 => ⟨[0,1,3,2], [[0,1,2],[0,1,2],[0,1,2],[0,1,2]]⟩
  | 14 => ⟨[0,2,1,3], [[1,2,0],[2,1,0],[0,2,1],[0,1,2]]⟩
  | 19 => ⟨[0,1,2,3], [[0,1,2],[0,1,2],[0,1,2],[0,2,1]]⟩
  | 21 => ⟨[0,1,3,2], [[1,0,2],[2,1,0],[0,1,2],[0,2,1]]⟩
  | 22 => ⟨[0,1,2,3], [[1,2,0],[1,2,0],[2,0,1],[0,1,2]]⟩
  | 25 => idIso
  | 26 => ⟨[0,2,1,3], [[1,0,2],[1,2,0],[2,0,1],[0,1,2]]⟩
  | 28 => ⟨[0,1,2,3], [[1,0,2],[2,1,0],[0,2,1],[0,1,2]]⟩
  | _ => idIso

def permCheck (n : Nat) (xs : List Nat) : Bool :=
  xs.length == n && (List.range n).all (fun i => (xs.countP (· == i)) == 1)

def isoValid (f : Iso) : Bool :=
  permCheck 4 f.coords && f.syms.length == 4 && f.syms.all (permCheck 3)

def applyIso (f : Iso) (w : Nat) : Nat :=
  ((List.range 4).map fun i =>
    ((f.syms.getD i []).getD (digit w (f.coords.getD i 0)) 0) * 3^i).sum

def isoTo (f : Iso) (s t : List Nat) : Bool :=
  let image := s.map (applyIso f)
  isoValid f && image.length == t.length &&
    (List.range 81).all (fun w => image.countP (· == w) == t.countP (· == w))

def cutChecks (k : Nat) : Bool :=
  let zs := allowed k
  zs == expected k &&
  (if zs.isEmpty then
    (k == 0 || !(cross k).isEmpty)
  else
    (cross k).all (fun p => mult 3 zs p == 1) &&
    (full k).all (fun w => (full k).countP (· == w) == 1) &&
    isSkeleton 4 (full k) &&
    (if zs.length == 1 then
      (side k 0).length == 1 || (side k 1).length == 1
    else
      (side k 0).length == 3 && (side k 1).length == 3 &&
      (if zs.length == 2 then isoTo (iso k) (full k) C4
       else zs.length == 3 && isoTo (iso k) (full k) Q)))

-- Semantic bridges: these expose the literal box meaning without trusting
-- a checker, integer-weight/parity formula, or a separately supplied table.
theorem inside_iff {d w p : Nat} : inside d w p = true ↔
    ∀ i, i < d → digit w i ≠ digit p i := by
  simp [inside, List.all_eq_true, List.mem_range]

theorem isSkeleton_iff {d : Nat} {ws : List Nat} : isSkeleton d ws = true ↔
    ∀ p, p < 3^d → mult d ws p = 0 ∨ mult d ws p = 2 := by
  simp [isSkeleton, skeletonAt, List.all_eq_true, List.mem_range]

theorem allowed_iff {k z : Nat} : z ∈ allowed k ↔ z < 27 ∧
    ∀ p, p < 27 → (mult 3 (side k 0) p = 2 ∨ mult 3 (side k 1) p = 2) →
      inside 3 z p = false := by
  simp [allowed, forbidden, List.mem_filter, List.mem_range, List.all_eq_true]
  intro _
  constructor
  · intro h p hp hf
    rcases h p hp with hn | hy
    · rcases hf with he | he
      · exact False.elim (hn.1 he)
      · exact False.elim (hn.2 he)
    · exact hy
  · intro h p hp
    by_cases h0 : mult 3 (side k 0) p = 2
    · exact Or.inr (h p hp (Or.inl h0))
    · by_cases h1 : mult 3 (side k 1) p = 2
      · exact Or.inr (h p hp (Or.inr h1))
      · exact Or.inl ⟨h0,h1⟩

theorem literalC3 : isSkeleton 3 V = true := by decide

theorem allCuts : (List.range 32).all cutChecks = true := by decide

theorem cutComplete {k : Nat} (hk : k < 32) : cutChecks k = true :=
  List.all_eq_true.mp allCuts k (List.mem_range.mpr hk)

#print axioms inside_iff
#print axioms isSkeleton_iff
#print axioms allowed_iff
#print axioms literalC3
#print axioms allCuts
#print axioms cutComplete
end WhiteC3Agent7
