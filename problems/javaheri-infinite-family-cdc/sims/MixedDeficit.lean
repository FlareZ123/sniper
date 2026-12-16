import Std
namespace MixedDeficit
-- State 3 is the external start/end. Ring edges j=(j,j+1 mod 6).
structure Piece where
  src : Nat
  dst : Nat
  ring : List Nat
  deriving DecidableEq, Repr, Inhabited

def B : List Piece := [⟨3,0,[0,1,4,5]⟩,⟨3,0,[2,3]⟩,⟨3,1,[0,1,5]⟩,
  ⟨3,1,[2,3,4]⟩,⟨3,2,[0,1,2,3,5]⟩,⟨3,2,[4]⟩]
def C : List Piece := [⟨0,3,[1,2,3,4,5]⟩,⟨0,3,[0]⟩,⟨1,3,[3,4,5]⟩,
  ⟨1,3,[0,1,2]⟩,⟨2,3,[0,3,4,5]⟩,⟨2,3,[1,2]⟩]
def cheap : Piece := ⟨1,1,[2,5]⟩
def T : List Piece := [⟨0,0,[1,4,5]⟩,⟨0,1,[1,5]⟩,⟨0,2,[1,2,3,5]⟩,
  ⟨1,0,[0,1,3]⟩,⟨1,0,[2,4,5]⟩,⟨1,1,[0,1,3,4]⟩,cheap,⟨1,2,[3,5]⟩,
  ⟨2,0,[1,3]⟩,⟨2,0,[0,2,4,5]⟩,⟨2,1,[1,3,4]⟩,⟨2,1,[0,2,5]⟩,⟨2,2,[0,3,5]⟩]
def U : List Piece := T.filter (· != cheap)
def matchEdges (p : Nat) : List Nat :=
  if p==0 then [6,7] else if p==1 then [6,8] else if p==2 then [7,8] else []
def edges (t : Piece) : List Nat := t.ring ++ matchEdges t.src
def plen (t : Piece) : Nat := (edges t).length
def len (w : List Piece) : Nat := (w.map plen).sum
-- First six coefficients are ring prices; final three negative matching prices.
def prices (k : Int) (r : Nat) : List Int :=
  if r==0 then [k-3,k-3,2,k-2,k-3,2*k-7,1-k,4-k,2-k]
  else if r==1 then [k-3,k-2,2,k-2,k-3,2*k-6,1-k,4-k,1-k]
  else [k-2,k-2,2,k-2,k-2,2*k-6,1-k,3-k,1-k]
def cost (w : List Piece) (k : Int) (r : Nat) : Int :=
  ((w.flatMap edges).map fun e => (prices k r)[e]!).sum
def slope (w : List Piece) (r : Nat) : Int := cost w 1 r - cost w 0 r
-- All simple paths on three states have length <=2.
def paths (a b : Nat) : List (List Piece) :=
  if a==b then [[]] else
  ((U.filter fun t => t.src==a && t.dst==b).map fun t => [t]) ++
  (U.flatMap fun t => (U.filter fun u => t.src==a && t.dst != a && t.dst != b &&
    u.src==t.dst && u.dst==b).map fun u => [t,u])
def cycles : List (List Piece) := U.flatMap fun t => (paths t.dst t.src).map (t :: ·)
def simpleSkeletons : List (List Piece) := B.flatMap fun b => C.flatMap fun c =>
  (paths b.dst c.src).map fun p => [b]++p++[c]
def markedSkeletons : List (List Piece) := B.flatMap fun b => C.flatMap fun c =>
  (paths b.dst 1).flatMap fun p => (paths 1 c.src).map fun q => [b]++p++q++[c]
def d (w : List Piece) (r : Nat) : Nat := (len w + 3 - r)/4
def k0 (w : List Piece) (r : Nat) : Nat := max 5 (d w r)
def checkCycle (r : Nat) (w : List Piece) : Bool :=
  decide (0<=slope w r) && decide (0<=cost w 5 r)
def checkSimple (r : Nat) (w : List Piece) : Bool :=
  decide (0<=slope w r) && decide (0<=cost w (k0 w r) r)
def checkMarked (r : Nat) (w : List Piece) : Bool :=
  decide (2<=slope w r) && decide (0<=cost w (k0 w r) r - 2*((k0 w r : Int)-d w r))
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem dual_cert : (List.range 4).all (fun r =>
    cycles.all (checkCycle r) && simpleSkeletons.all (checkSimple r) &&
    markedSkeletons.all (checkMarked r)) = true := by decide

set_option maxRecDepth 100000 in
theorem table_counts : cycles.length=33 ∧ simpleSkeletons.length=100 ∧ markedSkeletons.length=256 := by decide

theorem cheap_cost (k : Int) (r : Nat) : cost [cheap] k r = -2 := by
  by_cases h0 : r=0
  · subst r
    simp [cost, cheap, edges, matchEdges, prices]
    change 2 + ((2*k-7) + ((1-k) + (2-k))) = -2
    omega
  · by_cases h1 : r=1
    · subst r
      simp [cost, cheap, edges, matchEdges, prices]
      change 2 + ((2*k-6) + ((1-k) + (1-k))) = -2
      omega
    · simp [cost, cheap, edges, matchEdges, prices, h0, h1]
      change 2 + ((2*k-6) + ((1-k) + (1-k))) = -2
      omega

-- The checked inequalities concern affine functions and extend to arbitrary k.
theorem affine_nonnegative (a b k k₀ : Int) (ha : 0<=a) (hb : 0<=a*k₀+b) (hk : k₀<=k) :
    0<=a*k+b := by
  have h := Int.mul_nonneg ha (Int.sub_nonneg.mpr hk)
  rw [Int.mul_sub] at h
  omega

theorem marked_nonnegative (a b k k₀ d m : Int) (ha : 2<=a)
    (hb : 0<=a*k₀+b-2*(k₀-d)) (hk : k₀<=k) (hm : m<=k-d) :
    0<=a*k+b-2*m := by
  have h := affine_nonnegative (a-2) (b+2*d) k k₀ (by omega) (by
    rw [Int.sub_mul]; omega) hk
  rw [Int.sub_mul] at h
  omega

-- Parametric primal: a template is prefix, k-offset repetitions of cheap, suffix.
structure Template where
  pre : List Piece
  offset : Int
  post : List Piece
  deriving Repr

def s : Piece := ⟨3,2,[4]⟩
def f : Piece := ⟨0,3,[0]⟩
def u : Piece := ⟨2,0,[1,3]⟩
def v : Piece := ⟨0,1,[1,5]⟩
def z : Piece := ⟨1,2,[3,5]⟩
def g : Piece := ⟨2,1,[0,2,5]⟩
def h : Piece := ⟨1,0,[2,4,5]⟩
def S : List Piece := [s,u,f]
def A : Template := ⟨[⟨3,1,[2,3,4]⟩],2,[⟨1,3,[0,1,2]⟩]⟩
def B0 : Template := ⟨[s,g],4,[h,f]⟩
def C0 : Template := ⟨[s,u,v],5,[z,u,f]⟩
def B1 : Template := ⟨[s,u,v],4,[h,f]⟩
def C1 : Template := ⟨[s,g],4,[z,u,f]⟩
def A2 : Template := ⟨[⟨3,0,[2,3]⟩,v],3,[⟨1,0,[0,1,3]⟩,f]⟩
def B2 : Template := ⟨[s,g],3,[h,f]⟩
def C2 : Template := ⟨[s,⟨2,1,[1,3,4]⟩],3,[z,⟨2,3,[1,2]⟩]⟩
def templates (r : Nat) : List Template := if r==0 then [A,B0,C0] else if r==1 then [A,B1,C1] else [A2,B2,C2]
def counted (t : Piece) : List Nat := edges t ++ (if t.src<3 then [9+t.src] else [])
def cnt (w : List Piece) (e : Nat) : Int := ((w.flatMap counted).count e : Nat)
def tc (t : Template) (k : Int) (e : Nat) : Int := cnt (t.pre++t.post) e + (k-t.offset)*cnt [cheap] e
def D (k : Int) (r : Nat) : Int := 3*k-7+min r 2
def num (k : Int) (r e : Nat) : Int := (D k r-4)*cnt S e + ((templates r).map fun t => tc t k e).sum
def target (k : Int) (r e : Nat) : Int := if e<6 then D k r else if e<9 then 2*(D k r-1) else D k r-1
def compatible : List Piece → Bool
  | [] => true
  | [_] => true
  | a::b::xs => (a.dst==b.src) && compatible (b::xs)
def legal (w : List Piece) : Bool := compatible w &&
  (B.contains w.head!) && (C.contains w.getLast!) &&
  ((w.drop 1).dropLast.all T.contains)
def checkTemplate (r : Nat) (t : Template) : Bool :=
  decide (0<=t.offset ∧ t.offset<=5) && legal (t.pre++[cheap]++t.post) &&
  decide ((len (t.pre++t.post) : Int) - 4*t.offset <= r)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem primal_cert : legal S = true ∧ len S=8 ∧
  (List.range 4).all (fun r => (templates r).all (checkTemplate r) &&
    (List.range 12).all (fun e => num 5 r e == target 5 r e && num 6 r e == target 6 r e)) = true := by decide
-- Both sides of the checked identities are affine by their explicit formulas.
theorem affine_identity (a b c d : Int) (h5 : 5*a+b=5*c+d) (h6 : 6*a+b=6*c+d) (k : Int) :
    k*a+b=k*c+d := by
  have h : a=c := by omega
  subst c
  have h' : b=d := by omega
  subst d
  rfl

#print axioms dual_cert
#print axioms table_counts
#print axioms cheap_cost
#print axioms affine_nonnegative
#print axioms marked_nonnegative
#print axioms primal_cert
#print axioms affine_identity
end MixedDeficit
