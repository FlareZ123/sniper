import Std

namespace Francis48

abbrev C := Fin 4
abbrev M := Fin 16
abbrev P := Fin 24

def incl (s : Nat) (c : C) : Bool := s.testBit c.val
def size (s : Nat) : Nat := ((List.range 4).filter (fun i => s.testBit i)).length
def put (s : Nat) (c : C) : Nat := s ||| (1 <<< c.val)

-- All 24 palette permutations, checked below for injectivity.
def permArray : Array (Array C) := #[
  #[0,1,2,3],
  #[0,1,3,2],
  #[0,2,1,3],
  #[0,2,3,1],
  #[0,3,1,2],
  #[0,3,2,1],
  #[1,0,2,3],
  #[1,0,3,2],
  #[1,2,0,3],
  #[1,2,3,0],
  #[1,3,0,2],
  #[1,3,2,0],
  #[2,0,1,3],
  #[2,0,3,1],
  #[2,1,0,3],
  #[2,1,3,0],
  #[2,3,0,1],
  #[2,3,1,0],
  #[3,0,1,2],
  #[3,0,2,1],
  #[3,1,0,2],
  #[3,1,2,0],
  #[3,2,0,1],
  #[3,2,1,0]
]
def perm (p : P) (c : C) : C := permArray[p.val]![c.val]!
def image (p : P) (s : Nat) : Nat :=
  (List.finRange 4).foldl (fun acc c => if incl s c then put acc (perm p c) else acc) 0

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem permutation_injective : ∀ (p : P) (x y : C), perm p x = perm p y → x = y := by decide +kernel

-- The two palettes may be independently relabelled; check all A,B directly.
-- S,T are the neighbor color sets at bridge endpoints when repair is needed,
-- or empty masks for endpoints already seeing >= 3 colors.
def bridgeOK (a b : C) (s t : M) (p : P) : Bool :=
  !incl s.val (perm p b) && !incl (image p t.val) a

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem bridge_glue : ∀ (a b : C) (s t : M), size s.val ≤ 2 → size t.val ≤ 2 →
    ∃ p : P, bridgeOK a b s t p = true := by decide +kernel

-- At a cut vertex each two-element neighbor color set must remain distinct
-- after a palette permutation fixing the already matched vertex color.
def cutOK (a : C) (s t : M) (p : P) : Bool :=
  perm p a == a && size (s.val ||| image p t.val) >= 3

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem cut_glue : ∀ (a : C) (s t : M), size s.val = 2 → size t.val = 2 →
    ∃ p : P, cutOK a s t p = true := by decide +kernel

-- A degree-two vertex v followed by a degree-three boundary vertex b:
-- the retained vertices a,w are adjacent, and the replacement ear forces
-- their colors distinct. The required target at w is t<=3.
def pairHyp (a w : C) (sa sw : M) (t : Fin 4) : Bool :=
  a != w && incl sa.val w && incl sw.val a && size sw.val + 1 >= t.val

def pairOK (a w : C) (sa sw : M) (t : Fin 4) (v b : C) : Bool :=
  b != a && b != w && v != a && v != w &&
  size (put (put sa.val v) b) >= 3 && size (put sw.val b) >= t.val

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem degree_two_three_repair : ∀ (a w : C) (sa sw : M) (t : Fin 4),
    pairHyp a w sa sw t = true → ∃ v b : C, pairOK a w sa sw t v b = true := by decide +kernel

#print axioms permutation_injective
#print axioms bridge_glue
#print axioms cut_glue
#print axioms degree_two_three_repair
end Francis48
