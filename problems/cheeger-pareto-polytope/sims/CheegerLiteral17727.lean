import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace CheegerLiteral17727

/- An actual finite graph and every Boolean vertex subset. The exact
   root-conditioned affine certificates replace an exponential cut search.
   No axioms or native_decide declarations are added. -/

def truth (b : Bool) : Nat := if b then 1 else 0
def crossing (a b : Bool) : Nat := if a == b then 0 else 1
abbrev Edge := Nat × Nat
abbrev Option := Int × Int

def vertexCount (s : Nat → Bool) : List Nat → Nat
  | [] => 0
  | v :: vs => truth (s v) + vertexCount s vs

def edgeCost (s : Nat → Bool) : List Edge → Nat
  | [] => 0
  | (u,v) :: es => crossing (s u) (s v) + edgeCost s es

def leafEdges (x y : Nat) (vs : List Nat) : List Edge :=
  vs.flatMap (fun v => [(x,v),(y,v)])

def qEdges (x y a b c d : Nat) : List Edge :=
  [(x,a),(x,c),(x,56),(y,a),(y,b),(y,c),(y,d),(y,56),(y,57),(x,y)]

def rootData (s : Nat → Bool) : List Bool :=
  [s 0,s 1,s 8,s 9,s 16,s 17,s 24,s 25,s 56,s 57]
def rb (r : List Bool) (i : Nat) : Nat := truth (r.getD i false)
def rootSize (r : List Bool) : Int := (r.map (fun b => (truth b : Int))).foldr (· + ·) 0
def rootCost (r : List Bool) : Int :=
  ((crossing (r.getD 0 false) (r.getD 1 false) +
    crossing (r.getD 2 false) (r.getD 3 false) +
    crossing (r.getD 4 false) (r.getD 5 false) +
    crossing (r.getD 6 false) (r.getD 7 false) +
    crossing (r.getD 8 false) (r.getD 9 false) : Nat) : Int)
def rootMass (r : List Bool) : Int := 24 * (rb r 8 : Int) + 12 * (rb r 9 : Int)

def encode : List Bool → Nat
  | [] => 0
  | b :: bs => truth b + 2 * encode bs

def leafOptions (n t : Nat) : List Option :=
  (List.range (n+1)).map (fun (k : Nat) => ((k : Int), (((n-k)*t+k*(2-t) : Nat) : Int)))
def qOptions (a b : Nat) : List Option :=
  [(0,((a+b : Nat) : Int)),(1,((4-a+b : Nat) : Int)),
   (1,((7+a-b : Nat) : Int)),(2,((9-a-b : Nat) : Int))]
def qo (r : List Bool) (i j : Nat) : List Option :=
  qOptions (rb r i + rb r j + rb r 8)
    (rb r i + rb r (i+1) + rb r j + rb r (j+1) + rb r 8 + rb r 9)

def rootEdges : List Edge := [(0,1),(8,9),(16,17),(24,25),(56,57)]
def blocks : List (List Nat × List Edge) := [
  ([2, 3, 4, 5, 6, 7], leafEdges 0 1 [2, 3, 4, 5, 6, 7]),
  ([10, 11, 12, 13, 14, 15], leafEdges 8 9 [10, 11, 12, 13, 14, 15]),
  ([18, 19, 20, 21, 22, 23], leafEdges 16 17 [18, 19, 20, 21, 22, 23]),
  ([26, 27, 28, 29, 30, 31], leafEdges 24 25 [26, 27, 28, 29, 30, 31]),
  ([58, 59], leafEdges 56 57 [58, 59]),
  ([32,33], qEdges 32 33 0 1 8 9),
  ([34,35], qEdges 34 35 0 1 8 9),
  ([36,37], qEdges 36 37 0 1 16 17),
  ([38,39], qEdges 38 39 0 1 16 17),
  ([40,41], qEdges 40 41 0 1 24 25),
  ([42,43], qEdges 42 43 0 1 24 25),
  ([44,45], qEdges 44 45 8 9 16 17),
  ([46,47], qEdges 46 47 8 9 16 17),
  ([48,49], qEdges 48 49 8 9 24 25),
  ([50,51], qEdges 50 51 8 9 24 25),
  ([52,53], qEdges 52 53 16 17 24 25),
  ([54,55], qEdges 54 55 16 17 24 25)]
def vertices : List Nat := [0, 1, 8, 9, 16, 17, 24, 25, 56, 57] ++ blocks.flatMap (fun b => b.1)
def graphEdges : List Edge := rootEdges ++ blocks.flatMap (fun b => b.2)
def rows (r : List Bool) : List (List Option) := [
  leafOptions 6 (rb r 0 + rb r 1),
  leafOptions 6 (rb r 2 + rb r 3),
  leafOptions 6 (rb r 4 + rb r 5),
  leafOptions 6 (rb r 6 + rb r 7),
  leafOptions 2 (rb r 8 + rb r 9),
  qo r 0 2,
  qo r 0 2,
  qo r 0 4,
  qo r 0 4,
  qo r 0 6,
  qo r 0 6,
  qo r 2 4,
  qo r 2 4,
  qo r 2 6,
  qo r 2 6,
  qo r 4 6,
  qo r 4 6]
def choices (s : Nat → Bool) : List Option :=
  blocks.map (fun b => ((vertexCount s b.1 : Int),(edgeCost s b.2 : Int)))

def totalSize : List Option → Int
  | [] => 0
  | p :: ps => p.1 + totalSize ps

def totalCost : List Option → Int
  | [] => 0
  | p :: ps => p.2 + totalCost ps

def weight (lam slope : Int) (p : Option) : Int :=
  2 * p.2 + (lam-slope) * p.1

def weightedTotal (lam slope : Int) : List Option → Int
  | [] => 0
  | p :: ps => weight lam slope p + weightedTotal lam slope ps

def rowMin (lam slope : Int) : List Option → Int
  | [] => 1000
  | p :: ps => min (weight lam slope p) (rowMin lam slope ps)

def rowBound (lam slope : Int) : List (List Option) → Int
  | [] => 0
  | row :: rest => rowMin lam slope row + rowBound lam slope rest

inductive Chooses : List (List Option) → List Option → Prop
  | nil : Chooses [] []
  | cons {row : List Option} {rows : List (List Option)} {p : Option} {ps : List Option} :
      p ∈ row → Chooses rows ps → Chooses (row :: rows) (p :: ps)

theorem rowMin_le (lam slope : Int) (row : List Option) (p : Option)
    (hp : p ∈ row) : rowMin lam slope row ≤ weight lam slope p := by
  induction row with
  | nil => simp at hp
  | cons x xs ih =>
    simp only [List.mem_cons] at hp
    rcases hp with h | h
    · subst p
      simp only [rowMin]
      omega
    · have hrest := ih h
      simp only [rowMin]
      omega

theorem chosen_lower (lam slope : Int) {rows : List (List Option)}
    {ps : List Option} (h : Chooses rows ps) :
    rowBound lam slope rows ≤ weightedTotal lam slope ps := by
  induction h with
  | nil => simp [rowBound, weightedTotal]
  | @cons row rows p ps hp htail ih =>
    have hx := rowMin_le lam slope row p hp
    simp only [rowBound, weightedTotal]
    omega

theorem weighted_formula (lam slope : Int) (ps : List Option) :
    weightedTotal lam slope ps = 2 * totalCost ps + (lam-slope) * totalSize ps := by
  induction ps with
  | nil => simp [weightedTotal,totalCost,totalSize]
  | cons p ps ih =>
    simp only [weightedTotal,totalCost,totalSize,weight,ih,Int.mul_add]
    omega

theorem vertexCount_le (s : Nat → Bool) (vs : List Nat) : vertexCount s vs ≤ vs.length := by
  induction vs with
  | nil => simp [vertexCount]
  | cons v vs ih =>
    cases h : s v <;> simp [vertexCount,truth,h] <;> omega

theorem leaf_formula (s : Nat → Bool) (x y : Nat) (vs : List Nat) :
    edgeCost s (leafEdges x y vs) =
      (vs.length-vertexCount s vs)*(truth (s x)+truth (s y)) +
      vertexCount s vs*(2-(truth (s x)+truth (s y))) := by
  cases hx : s x <;> cases hy : s y
  all_goals
    induction vs with
    | nil => simp [leafEdges,edgeCost,vertexCount]
    | cons v vs ih =>
      have hc := vertexCount_le s vs
      cases hv : s v <;>
        simp [leafEdges,edgeCost,vertexCount,truth,crossing,hx,hy,hv] at * <;> omega

theorem leaf_supported (s : Nat → Bool) (x y : Nat) (vs : List Nat) :
    ((vertexCount s vs : Int),(edgeCost s (leafEdges x y vs) : Int)) ∈
      leafOptions vs.length (truth (s x)+truth (s y)) := by
  rw [leaf_formula]
  apply List.mem_map.mpr
  refine ⟨vertexCount s vs, ?_, rfl⟩
  exact List.mem_range.mpr (Nat.lt_succ_of_le (vertexCount_le s vs))

def qLocal (a b c d e f x y : Bool) : Option :=
  ((truth x+truth y : Nat),
   ((crossing x a+crossing x c+crossing x e+
     crossing y a+crossing y b+crossing y c+crossing y d+
     crossing y e+crossing y f+crossing x y : Nat) : Int))

theorem q_supported : ∀ a b c d e f x y : Bool,
    qLocal a b c d e f x y ∈
      qOptions (truth a+truth c+truth e)
        (truth a+truth b+truth c+truth d+truth e+truth f) := by
  decide

theorem choices_supported (s : Nat → Bool) : Chooses (rows (rootData s)) (choices s) := by
  unfold rows choices blocks
  apply Chooses.cons
  · simpa [rootData,rb] using leaf_supported s 0 1 [2, 3, 4, 5, 6, 7]
  apply Chooses.cons
  · simpa [rootData,rb] using leaf_supported s 8 9 [10, 11, 12, 13, 14, 15]
  apply Chooses.cons
  · simpa [rootData,rb] using leaf_supported s 16 17 [18, 19, 20, 21, 22, 23]
  apply Chooses.cons
  · simpa [rootData,rb] using leaf_supported s 24 25 [26, 27, 28, 29, 30, 31]
  apply Chooses.cons
  · simpa [rootData,rb] using leaf_supported s 56 57 [58, 59]
  apply Chooses.cons
  · simpa [qo,rootData,rb,qLocal,qEdges,vertexCount,edgeCost,Nat.add_assoc] using
      q_supported (s 0) (s 1) (s 8) (s 9) (s 56) (s 57) (s 32) (s 33)
  apply Chooses.cons
  · simpa [qo,rootData,rb,qLocal,qEdges,vertexCount,edgeCost,Nat.add_assoc] using
      q_supported (s 0) (s 1) (s 8) (s 9) (s 56) (s 57) (s 34) (s 35)
  apply Chooses.cons
  · simpa [qo,rootData,rb,qLocal,qEdges,vertexCount,edgeCost,Nat.add_assoc] using
      q_supported (s 0) (s 1) (s 16) (s 17) (s 56) (s 57) (s 36) (s 37)
  apply Chooses.cons
  · simpa [qo,rootData,rb,qLocal,qEdges,vertexCount,edgeCost,Nat.add_assoc] using
      q_supported (s 0) (s 1) (s 16) (s 17) (s 56) (s 57) (s 38) (s 39)
  apply Chooses.cons
  · simpa [qo,rootData,rb,qLocal,qEdges,vertexCount,edgeCost,Nat.add_assoc] using
      q_supported (s 0) (s 1) (s 24) (s 25) (s 56) (s 57) (s 40) (s 41)
  apply Chooses.cons
  · simpa [qo,rootData,rb,qLocal,qEdges,vertexCount,edgeCost,Nat.add_assoc] using
      q_supported (s 0) (s 1) (s 24) (s 25) (s 56) (s 57) (s 42) (s 43)
  apply Chooses.cons
  · simpa [qo,rootData,rb,qLocal,qEdges,vertexCount,edgeCost,Nat.add_assoc] using
      q_supported (s 8) (s 9) (s 16) (s 17) (s 56) (s 57) (s 44) (s 45)
  apply Chooses.cons
  · simpa [qo,rootData,rb,qLocal,qEdges,vertexCount,edgeCost,Nat.add_assoc] using
      q_supported (s 8) (s 9) (s 16) (s 17) (s 56) (s 57) (s 46) (s 47)
  apply Chooses.cons
  · simpa [qo,rootData,rb,qLocal,qEdges,vertexCount,edgeCost,Nat.add_assoc] using
      q_supported (s 8) (s 9) (s 24) (s 25) (s 56) (s 57) (s 48) (s 49)
  apply Chooses.cons
  · simpa [qo,rootData,rb,qLocal,qEdges,vertexCount,edgeCost,Nat.add_assoc] using
      q_supported (s 8) (s 9) (s 24) (s 25) (s 56) (s 57) (s 50) (s 51)
  apply Chooses.cons
  · simpa [qo,rootData,rb,qLocal,qEdges,vertexCount,edgeCost,Nat.add_assoc] using
      q_supported (s 16) (s 17) (s 24) (s 25) (s 56) (s 57) (s 52) (s 53)
  apply Chooses.cons
  · simpa [qo,rootData,rb,qLocal,qEdges,vertexCount,edgeCost,Nat.add_assoc] using
      q_supported (s 16) (s 17) (s 24) (s 25) (s 56) (s 57) (s 54) (s 55)
  exact Chooses.nil

def expansionMultipliers : Array Nat := #[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,3,0,0,0,0,0,3,0,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0,0,0,0,3,0,3,0,0,0,2,0,3,2,6,0,0,0,0,0,1,0,3,0,0,0,0,0,3,0,3,0,1,0,3,1,3,3,3,0,3,1,3,3,3,3,4,0,0,0,0,0,3,1,3,0,1,0,3,0,3,3,3,0,3,0,3,3,3,3,4,0,3,3,3,3,4,3,6,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0,0,0,0,3,1,3,0,1,0,3,0,3,3,3,0,0,0,0,0,1,0,3,0,0,0,2,0,3,2,3,0,0,0,2,0,3,3,3,0,3,2,3,2,3,3,6,0,0,0,0,0,3,0,3,0,0,0,2,0,3,2,6,0,3,0,3,3,3,3,4,0,3,3,3,3,4,3,6,0,0,0,2,0,3,3,3,0,3,2,3,2,3,3,6,0,3,2,6,3,4,3,6,2,3,3,6,6,6,6,7,0,0,0,0,0,1,0,3,0,0,0,0,0,3,0,4,0,1,0,3,1,3,3,3,0,3,3,3,3,3,3,4,0,0,0,0,0,3,3,3,0,3,2,3,0,3,3,4,0,3,0,4,3,3,3,4,0,3,3,4,4,4,4,7,0,1,0,3,1,3,3,3,0,3,3,3,3,3,3,4,1,3,3,3,3,3,3,5,3,3,3,4,3,5,4,7,0,3,3,3,3,3,3,4,3,3,3,4,3,4,4,7,3,3,3,4,3,5,4,7,3,4,4,7,4,7,7,8,0,0,0,0,0,3,3,3,0,3,2,3,0,3,3,4,0,3,3,3,3,3,3,4,3,3,3,4,3,4,4,7,0,3,2,3,3,3,3,4,2,3,3,3,3,4,3,6,0,3,3,4,3,4,4,7,3,4,3,6,4,7,6,7,0,3,0,4,3,3,3,4,0,3,3,4,4,4,4,7,3,3,3,4,3,5,4,7,3,4,4,7,4,7,7,8,0,3,3,4,3,4,4,7,3,4,3,6,4,7,6,7,4,4,4,7,4,7,7,8,4,7,6,7,7,8,7,10,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0,0,0,0,3,2,3,0,2,2,3,0,3,3,3,0,0,0,0,0,2,2,3,0,2,0,3,0,3,3,3,0,0,0,2,0,3,3,3,0,3,3,3,2,3,3,7,0,0,0,0,0,3,2,3,0,2,2,3,0,3,3,3,0,3,2,3,3,3,3,4,2,3,3,3,3,4,3,6,0,2,2,3,2,3,3,3,2,3,3,3,3,3,3,6,0,3,3,3,3,4,3,6,3,3,3,6,3,6,6,7,0,0,0,0,0,2,2,3,0,2,0,3,0,3,3,3,0,2,2,3,2,3,3,3,2,3,3,3,3,3,3,6,0,2,0,3,2,3,3,3,0,3,3,3,3,3,3,5,0,3,3,3,3,3,3,6,3,3,3,5,3,6,5,7,0,0,0,2,0,3,3,3,0,3,3,3,2,3,3,7,0,3,3,3,3,4,3,6,3,3,3,6,3,6,6,7,0,3,3,3,3,3,3,6,3,3,3,5,3,6,5,7,2,3,3,7,3,6,6,7,3,6,5,7,7,7,7,7,0,0,0,0,0,3,2,4,0,2,2,3,0,4,3,6,0,3,2,4,3,4,3,4,2,3,3,4,4,4,4,7,0,2,2,3,2,3,3,4,2,3,3,3,3,4,3,7,0,4,3,6,4,4,4,7,3,4,3,7,6,7,7,7,0,3,2,4,3,4,3,4,2,3,3,4,4,4,4,7,3,4,3,4,4,7,6,8,3,6,3,7,4,8,7,8,2,3,3,4,3,6,3,7,3,3,3,6,4,7,6,7,4,4,4,7,4,8,7,8,4,7,6,7,7,8,7,10,0,2,2,3,2,3,3,4,2,3,3,3,3,4,3,7,2,3,3,4,3,6,3,7,3,3,3,6,4,7,6,7,2,3,3,3,3,3,3,6,3,3,3,5,3,6,5,7,3,4,3,7,4,7,6,7,3,6,5,7,7,7,7,7,0,4,3,6,4,4,4,7,3,4,3,7,6,7,7,7,4,4,4,7,4,8,7,8,4,7,6,7,7,8,7,10,3,4,3,7,4,7,6,7,3,6,5,7,7,7,7,7,6,7,7,7,7,8,7,10,7,7,7,7,7,10,7,11]
def massMultipliers : Array Nat := #[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,1,0,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3,0,0,0,0,0,0,0,1,0,0,0,0,0,1,0,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3,0,0,0,3,0,1,0,3,0,0,0,3,3,3,3,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,1,1,1,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,2,0,0,0,1,0,2,1,4,0,0,0,0,0,0,0,1,0,0,0,1,0,1,1,4,0,0,0,1,0,2,1,4,0,1,1,4,1,4,4,5,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,1,0,1,1,4,0,0,0,0,0,0,0,1,0,0,0,0,0,1,0,3,0,0,0,1,0,1,1,4,0,1,0,3,1,4,3,4,0,0,0,1,0,0,0,1,0,0,0,1,1,1,1,4,0,0,0,1,0,2,1,4,0,1,1,4,1,4,4,5,0,0,0,1,0,1,1,4,0,1,0,3,1,4,3,4,1,1,1,4,1,4,4,5,1,4,3,4,4,5,4,7,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,1,0,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3,0,0,0,0,0,1,0,3,0,0,0,3,0,3,3,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0,0,0,0,0,0,3,0,0,0,2,0,3,2,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4,0,0,0,0,0,1,0,3,0,0,0,3,0,3,3,4,0,0,0,0,0,0,0,3,0,0,0,2,0,3,2,4,0,0,0,4,0,3,3,4,0,3,2,4,4,4,4,4,0,0,0,0,0,0,0,1,0,0,0,0,0,1,0,3,0,0,0,1,0,1,0,1,0,0,0,1,1,1,1,4,0,0,0,0,0,0,0,1,0,0,0,0,0,1,0,4,0,1,0,3,1,1,1,4,0,1,0,4,3,4,4,4,0,0,0,1,0,1,0,1,0,0,0,1,1,1,1,4,0,1,0,1,1,4,3,5,0,3,0,4,1,5,4,5,0,0,0,1,0,3,0,4,0,0,0,3,1,4,3,4,1,1,1,4,1,5,4,5,1,4,3,4,4,5,4,7,0,0,0,0,0,0,0,1,0,0,0,0,0,1,0,4,0,0,0,1,0,3,0,4,0,0,0,3,1,4,3,4,0,0,0,0,0,0,0,3,0,0,0,2,0,3,2,4,0,1,0,4,1,4,3,4,0,3,2,4,4,4,4,4,0,1,0,3,1,1,1,4,0,1,0,4,3,4,4,4,1,1,1,4,1,5,4,5,1,4,3,4,4,5,4,7,0,1,0,4,1,4,3,4,0,3,2,4,4,4,4,4,3,4,4,4,4,5,4,7,4,4,4,4,4,7,4,8]

def elam (r : List Bool) : Int := expansionMultipliers.getD (encode r) 0
def mlam (r : List Bool) : Int := massMultipliers.getD (encode r) 0

def expansionBound (r : List Bool) : Int :=
  2*rootCost r-3*rootSize r+rowBound (elam r) 3 (rows r)-elam r*(30-rootSize r)
def massBound (r : List Bool) : Int :=
  2*rootCost r-2*rootMass r+rowBound (mlam r) 0 (rows r)-mlam r*(30-rootSize r)

def Certified (r : List Bool) : Prop :=
  0 ≤ elam r ∧
  (0 ≤ expansionBound r ∨ (1 ≤ elam r ∧ -1 ≤ expansionBound r)) ∧
  0 ≤ mlam r ∧ 0 ≤ massBound r

theorem root_certificate : ∀ a b c d e f g h i j : Bool,
    Certified [a,b,c,d,e,f,g,h,i,j] := by
  unfold Certified
  decide

theorem rounded_expansion (boundary size lam : Int)
    (hsize : size ≤ 30) (hlam : 1 ≤ lam)
    (hbound : -1+lam*(30-size) ≤ 2*boundary-3*size) :
    3*size ≤ 2*boundary := by
  by_cases hlast : size = 30
  · subst size
    omega
  · have hgap : 0 ≤ 30-size := by omega
    have hp : 0 ≤ (lam-1)*(30-size) := Int.mul_nonneg (by omega) hgap
    rw [Int.sub_mul] at hp
    simp only [Int.one_mul] at hp
    omega

def card (s : Nat → Bool) : Int := rootSize (rootData s)+totalSize (choices s)
def boundary (s : Nat → Bool) : Int := rootCost (rootData s)+totalCost (choices s)

theorem all_cut_profiles (s : Nat → Bool) (hsize : card s ≤ 30) :
    3*card s ≤ 2*boundary s ∧ rootMass (rootData s) ≤ boundary s := by
  have hc : Certified (rootData s) :=
    root_certificate (s 0) (s 1) (s 8) (s 9) (s 16) (s 17) (s 24) (s 25) (s 56) (s 57)
  rcases hc with ⟨he, hec, hm, hmc⟩
  have hew := chosen_lower (elam (rootData s)) 3 (choices_supported s)
  have hmw := chosen_lower (mlam (rootData s)) 0 (choices_supported s)
  rw [weighted_formula] at hew hmw
  have hex : expansionBound (rootData s)+elam (rootData s)*(30-card s) ≤
      2*boundary s-3*card s := by
    simp only [expansionBound,card,boundary,Int.mul_add,Int.mul_sub,Int.sub_mul] at *
    omega
  have hmx : massBound (rootData s)+mlam (rootData s)*(30-card s) ≤
      2*boundary s-2*rootMass (rootData s) := by
    simp only [massBound,card,boundary,Int.mul_add,Int.mul_sub,Int.sub_mul] at *
    omega
  constructor
  · rcases hec with hzero | ⟨hpos,hminus⟩
    · have hp := Int.mul_nonneg he (show 0 ≤ 30-card s by omega)
      omega
    · apply rounded_expansion (boundary s) (card s) (elam (rootData s)) hsize hpos
      omega
  · have hp := Int.mul_nonneg hm (show 0 ≤ 30-card s by omega)
    omega

theorem vertex_append (s : Nat → Bool) (xs ys : List Nat) :
    vertexCount s (xs++ys)=vertexCount s xs+vertexCount s ys := by
  induction xs with
  | nil => simp [vertexCount]
  | cons x xs ih => simp [vertexCount,ih,Nat.add_assoc]

theorem edge_append (s : Nat → Bool) (xs ys : List Edge) :
    edgeCost s (xs++ys)=edgeCost s xs+edgeCost s ys := by
  induction xs with
  | nil => simp [edgeCost]
  | cons x xs ih => simp [edgeCost,ih,Nat.add_assoc]

theorem card_literal (s : Nat → Bool) : card s=(vertexCount s vertices : Int) := by
  simp [card,choices,vertices,blocks,rootSize,rootData,vertexCount,vertex_append,
    totalSize,Int.add_assoc]

theorem boundary_literal (s : Nat → Bool) : boundary s=(edgeCost s graphEdges : Int) := by
  simp [boundary,choices,graphEdges,blocks,rootEdges,rootCost,rootData,edgeCost,edge_append,
    totalCost,Int.add_assoc]

theorem all_cuts (s : Nat → Bool) (hsize : vertexCount s vertices ≤ 30) :
    3*vertexCount s vertices ≤ 2*edgeCost s graphEdges ∧
    24*truth (s 56)+12*truth (s 57) ≤ edgeCost s graphEdges := by
  have hi : card s ≤ 30 := by rw [card_literal]; omega
  have h := all_cut_profiles s hi
  rw [card_literal,boundary_literal] at h
  simp [rootMass,rootData,rb] at h
  omega

theorem vertices_exact : ∀ v : Fin 60, vertices.count v.val = 1 := by decide

theorem vertices_bounded : vertices.all (fun v => decide (v<60)) = true := by decide

theorem literal_simple_graph :
    graphEdges.length=177 ∧
    (graphEdges.map (fun e => (min e.1 e.2,max e.1 e.2))).eraseDups.length=177 ∧
    graphEdges.all (fun e => decide (e.1<60 ∧ e.2<60 ∧ e.1≠e.2))=true := by
  decide

def starVertices : List (List Nat) := [[0, 1, 2, 3, 4, 5, 6, 7, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 56, 57, 58, 59],[8, 9, 10, 11, 12, 13, 14, 15, 32, 33, 34, 35, 44, 45, 46, 47, 48, 49, 50, 51, 56, 57, 58, 59],[16, 17, 18, 19, 20, 21, 22, 23, 36, 37, 38, 39, 44, 45, 46, 47, 52, 53, 54, 55, 56, 57, 58, 59],[24, 25, 26, 27, 28, 29, 30, 31, 40, 41, 42, 43, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59]]
def star (i : Nat) (v : Nat) : Bool := (starVertices.getD i []).contains v

theorem stars_tight : ∀ i : Fin 4,
    vertexCount (star i.val) vertices = 24 ∧
    edgeCost (star i.val) graphEdges = 36 ∧
    24*truth (star i.val 56)+12*truth (star i.val 57)=36 := by
  decide

theorem stars_cover : ∀ v : Fin 60,
    (star 0 v.val || star 1 v.val || star 2 v.val || star 3 v.val) = true := by
  decide

theorem ratio_counts : 5*36 = 4*30*3/2 := by decide

#print axioms root_certificate
#print axioms choices_supported
#print axioms all_cuts
#print axioms vertices_exact
#print axioms literal_simple_graph
#print axioms stars_tight
#print axioms stars_cover

end CheegerLiteral17727
