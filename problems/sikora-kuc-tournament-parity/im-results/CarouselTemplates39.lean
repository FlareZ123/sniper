import Std

/-! Independent all-order transition witnesses for BLP Conjecture 3.
    Old vertices are ordered with arc s_i*s_j for i<j, and the fields x,y,z
    are the arcs FROM the respective exterior vertex TO this old vertex.
    Weights zero omit a vertex. There is no finite cutoff. -/
namespace CarouselTemplates39

structure V where
  s : Int
  w : Nat
  x : Int
  y : Int
  z : Int
  deriving DecidableEq, Repr

structure E where
  wx : Nat
  wy : Nat
  wz : Nat
  zy : Int -- z -> y; y -> x = +1 and z -> x = +1
  deriving DecidableEq, Repr

def flip (v : V) : V := ⟨-v.s,v.w,-v.x,-v.y,-v.z⟩

def pairs : Nat → V → List V
  | 0, _ => []
  | n+1, v => v :: flip v :: pairs n v

def weighted (f : V → Int) : List V → Int
  | [] => 0
  | v::t => f v * (v.w : Int) + weighted f t

def signed := weighted V.s

def outside (e : E) (v : V) : Int :=
  v.x * (e.wx : Int) + v.y * (e.wy : Int) + v.z * (e.wz : Int)

-- Given the signed weight P of preceding old vertices, the old row payoff
-- is s_v*(signed weight of the later vertices - P) minus outside payoff.
def rows (e : E) : Int → List V → Prop
  | _, [] => True
  | p, v::t => (0 < v.w → v.s * (signed t - p) - outside e v = 0) ∧
               rows e (p + v.s * (v.w : Int)) t

def extRows (e : E) (l : List V) : Prop :=
  (0 < e.wx → weighted V.x l - (e.wy : Int) - (e.wz : Int) = 0) ∧
  (0 < e.wy → weighted V.y l + (e.wx : Int) - e.zy * (e.wz : Int) = 0) ∧
  (0 < e.wz → weighted V.z l + (e.wx : Int) + e.zy * (e.wy : Int) = 0)

def countOld : List V → Nat
  | [] => 0
  | v::t => (if 0 < v.w then 1 else 0) + countOld t

def countExt (e : E) : Nat :=
  (if 0 < e.wx then 1 else 0) + (if 0 < e.wy then 1 else 0) +
  (if 0 < e.wz then 1 else 0)

def weights (e : E) (l : List V) : List Nat :=
  e.wx :: e.wy :: e.wz :: l.map V.w

def valid (m : Nat) (e : E) (l : List V) : Prop :=
  rows e 0 l ∧ extRows e l ∧ countOld l + countExt e = m ∧
  1 ∈ weights e l ∧ 3 ∈ weights e l

theorem weighted_pairs_append (f : V → Int) (n : Nat) (v : V) (t : List V)
    (hf : f (flip v) = -f v) : weighted f (pairs n v ++ t) = weighted f t := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [pairs, List.cons_append, weighted, hf, ih]
    change f v * (v.w : Int) + ((-f v) * (v.w : Int) + weighted f t) = weighted f t
    rw [Int.neg_mul]
    omega

-- All four signed sums are invariant under inserting any number of pairs.
@[simp] theorem signed_pairs_append (n : Nat) (v : V) (t : List V) :
    signed (pairs n v ++ t) = signed t := by
  apply weighted_pairs_append
  simp [flip]

@[simp] theorem x_pairs_append (n : Nat) (v : V) (t : List V) :
    weighted V.x (pairs n v ++ t) = weighted V.x t := by
  apply weighted_pairs_append
  simp [flip]

@[simp] theorem y_pairs_append (n : Nat) (v : V) (t : List V) :
    weighted V.y (pairs n v ++ t) = weighted V.y t := by
  apply weighted_pairs_append
  simp [flip]

@[simp] theorem z_pairs_append (n : Nat) (v : V) (t : List V) :
    weighted V.z (pairs n v ++ t) = weighted V.z t := by
  apply weighted_pairs_append
  simp [flip]

-- Pair insertion is an all-order theorem.  The two explicitly stated row
-- equations only involve the fixed signed prefix/suffix and the pair data.
theorem rows_pairs_append (e : E) (p : Int) (n : Nat) (v : V) (t : List V)
    (h1 : 0 < v.w → v.s * ((-v.s) * (v.w : Int) + signed t - p) - outside e v = 0)
    (h2 : 0 < v.w → (-v.s) * (signed t - (p + v.s * (v.w : Int))) - outside e (flip v) = 0)
    (ht : rows e p t) : rows e p (pairs n v ++ t) := by
  induction n with
  | zero => exact ht
  | succ n ih =>
    change rows e p (v :: flip v :: (pairs n v ++ t))
    simp only [rows, signed, weighted, flip]
    -- Restore signed tail in the two row conditions, and use cancellation.
    change (0 < v.w → v.s * ((-v.s) * (v.w : Int) + signed (pairs n v ++ t) - p) - outside e v = 0) ∧
      (0 < v.w → (-v.s) * (signed (pairs n v ++ t) - (p + v.s * (v.w : Int))) - outside e (flip v) = 0) ∧
      rows e (p + v.s * (v.w : Int) + (-v.s) * (v.w : Int)) (pairs n v ++ t)
    rw [signed_pairs_append]
    have hp : p + v.s * (v.w : Int) + (-v.s) * (v.w : Int) = p := by
      rw [Int.neg_mul]
      omega
    rw [hp]
    exact ⟨h1,h2,ih⟩

@[simp] theorem count_pairs_append (n : Nat) (v : V) (t : List V) :
    countOld (pairs n v ++ t) = (if 0 < v.w then 2*n else 0) + countOld t := by
  induction n with
  | zero => simp [pairs]
  | succ n ih =>
    simp only [pairs, List.cons_append, countOld, flip, ih]
    split <;> omega

@[simp] theorem signed_nil : signed [] = 0 := rfl
@[simp] theorem signed_cons (v : V) (t : List V) :
    signed (v::t) = v.s * (v.w : Int) + signed t := rfl

-- Convenient named old vertices; fields encode the literal transition rows.
def v0 (w : Nat) (e a : Int) : V := ⟨1,w,1,e,a⟩
def v1 (w : Nat) (z : Int) : V := ⟨-1,w,1,-1,z⟩
def vj (w : Nat) : V := ⟨1,w,1,1,-1⟩
def left (w : Nat) (z : Int) : V := ⟨1,w,-1,1,z⟩
def right (w : Nat) (z : Int) : V := ⟨-1,w,-1,-1,z⟩

-- l=0, e=-1, r=2*(q+1), no correcting vertex needed.
def base (q : Nat) : List V :=
  v0 1 (-1) 0 :: v1 0 0 :: vj 0 :: pairs (q+1) (right 3 0)

def eb : E := ⟨1,1,0,0⟩

-- l=2*(p+1), r=2*q.  Kind B, either e and a0.
def B (p q : Nat) (e a : Int) : List V :=
  v0 0 e a :: v1 0 1 ::
  (pairs (p+1) (left 3 (-1)) ++ (vj 1 :: pairs q (right 1 1)))

def eB : E := ⟨1,0,1,1⟩

-- Kind A, r>0.  Both e and a0 allowed.
def Apos (p q : Nat) (e a : Int) : List V :=
  v0 0 e a :: v1 0 (-1) ::
  (pairs (p+1) (left 1 1) ++ (vj 1 :: pairs (q+1) (right 3 (-1))))

def eA : E := ⟨1,0,1,-1⟩

-- Kind D (any r), and kind A when r=0.  a0=-1.
-- First old left vertex is omitted; all remaining old left vertices have w=1.
def neg (p q : Nat) (e : Int) : List V :=
  v0 1 e (-1) :: v1 0 (-1) :: left 0 1 :: flip (left 1 1) ::
  (pairs p (left 1 1) ++ (vj 1 :: pairs q (right 1 1)))

def eNeg (zy : Int) : E := ⟨3,0,3,zy⟩

-- Kind D (any r), and kind A when r=0.  a0=+1.
-- Last old left vertex is omitted, the old j and right block have w=3.
def pos (p q : Nat) (e : Int) : List V :=
  v0 1 e 1 :: v1 0 (-1) ::
  (pairs p (left 1 1) ++
   (left 1 1 :: flip (left 0 1) :: vj 3 :: pairs q (right 3 1)))

def ePos (zy : Int) : E := ⟨1,0,3,zy⟩


-- Expose weighted/count sums for nonempty lists while keeping pairs opaque.
@[simp] theorem weighted_nil (f : V → Int) : weighted f [] = 0 := rfl
@[simp] theorem weighted_cons (f : V → Int) (v : V) (t : List V) :
    weighted f (v::t) = f v * (v.w : Int) + weighted f t := rfl
@[simp] theorem count_nil : countOld [] = 0 := rfl
@[simp] theorem count_cons (v : V) (t : List V) :
    countOld (v::t) = (if 0 < v.w then 1 else 0) + countOld t := rfl

-- A positive first member of a repeated pair occurs whenever the pair count
-- is a successor, without any bound on the number of copies.
theorem weight_in_pairs_succ (n : Nat) (v : V) (t : List V) :
    v.w ∈ (pairs (n+1) v ++ t).map V.w := by
  simp [pairs]

theorem weight_in_tail_pairs (n : Nat) (v : V) (t : List V) (w : Nat)
    (h : w ∈ t.map V.w) : w ∈ (pairs n v ++ t).map V.w := by
  simp [List.map_append, h]

@[simp] theorem signed_pairs (n : Nat) (v : V) : signed (pairs n v) = 0 := by
  simpa using signed_pairs_append n v []
@[simp] theorem x_pairs (n : Nat) (v : V) : weighted V.x (pairs n v) = 0 := by
  simpa using x_pairs_append n v []
@[simp] theorem y_pairs (n : Nat) (v : V) : weighted V.y (pairs n v) = 0 := by
  simpa using y_pairs_append n v []
@[simp] theorem z_pairs (n : Nat) (v : V) : weighted V.z (pairs n v) = 0 := by
  simpa using z_pairs_append n v []
@[simp] theorem count_pairs (n : Nat) (v : V) :
    countOld (pairs n v) = if 0 < v.w then 2*n else 0 := by
  simpa using count_pairs_append n v []

theorem rows_pairs (e : E) (p : Int) (n : Nat) (v : V)
    (h1 : 0 < v.w → v.s * ((-v.s) * (v.w : Int) - p) - outside e v = 0)
    (h2 : 0 < v.w → (-v.s) * (-(p + v.s * (v.w : Int))) - outside e (flip v) = 0) :
    rows e p (pairs n v) := by
  have h := rows_pairs_append e p n v []
  simp only [signed_nil, Int.add_zero, Int.zero_sub, List.append_nil] at h
  exact h h1 h2 trivial

theorem weight_in_pairs (n : Nat) (v : V) : v.w ∈ (pairs (n+1) v).map V.w := by
  simpa using weight_in_pairs_succ n v []

-- The special r>0 direct obstruction: all pair rows have signed prefix 1.
theorem base_valid (q : Nat) : valid (2*(q+1)+3) eb (base q) := by
  refine ⟨?_,?_,?_,?_,?_⟩
  · have h : rows eb 1 (pairs (q+1) (right 3 0)) := by
      apply rows_pairs <;> decide
    unfold base
    simp only [rows]
    refine ⟨?_,?_,?_,?_⟩
    · simp [v0,v1,vj,eb,outside]
    · simp [v1]
    · simp [vj]
    · exact h
  · simp [extRows,base,eb,v0,v1,vj,right]
  · simp [base,countExt,eb,v0,v1,vj,right] <;> omega
  · simp [weights,eb]
  · have h : 3 ∈ (pairs (q+1) (right 3 0)).map V.w := weight_in_pairs q (right 3 0)
    simp [weights,base,eb,v0,v1,vj,h]


-- B: the left block is weighted 3 and all retained other vertices 1.
theorem B_valid (p q : Nat) (e a : Int) : valid (2*(p+1)+2*q+3) eB (B p q e a) := by
  refine ⟨?_,?_,?_,?_,?_⟩
  · have hr : rows eB 1 (pairs q (right 1 1)) := by
      apply rows_pairs <;> decide
    have hj : rows eB 0 (vj 1 :: pairs q (right 1 1)) := by
      refine ⟨?_, hr⟩
      simp [vj,eB,outside]
    have hl : rows eB 0 (pairs (p+1) (left 3 (-1)) ++ (vj 1 :: pairs q (right 1 1))) := by
      apply rows_pairs_append
      · simp [left,vj,eB,outside]
      · simp [left,vj,eB,outside,flip]
      · exact hj
    unfold B
    refine ⟨?_,?_,hl⟩ <;> simp [v0,v1]
  · simp [extRows,B,eB,v0,v1,vj,left,right]
  · simp [B,countExt,eB,v0,v1,vj,left,right] <;> omega
  · simp [weights,eB]
  · have h : 3 ∈ (pairs (p+1) (left 3 (-1)) ++ (vj 1 :: pairs q (right 1 1))).map V.w :=
      weight_in_pairs_succ p (left 3 (-1)) _
    exact List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ (List.mem_cons_of_mem _ h))))

-- A with positive right block: exchange weights 1 and 3 on the two blocks.
theorem Apos_valid (p q : Nat) (e a : Int) : valid (2*(p+1)+2*(q+1)+3) eA (Apos p q e a) := by
  refine ⟨?_,?_,?_,?_,?_⟩
  · have hr : rows eA 1 (pairs (q+1) (right 3 (-1))) := by
      apply rows_pairs <;> decide
    have hj : rows eA 0 (vj 1 :: pairs (q+1) (right 3 (-1))) := by
      refine ⟨?_, hr⟩
      simp [vj,eA,outside]
    have hl : rows eA 0 (pairs (p+1) (left 1 1) ++ (vj 1 :: pairs (q+1) (right 3 (-1)))) := by
      apply rows_pairs_append
      · simp [left,vj,eA,outside]
      · simp [left,vj,eA,outside,flip]
      · exact hj
    unfold Apos
    refine ⟨?_,?_,hl⟩ <;> simp [v0,v1]
  · simp [extRows,Apos,eA,v0,v1,vj,left,right]
  · simp [Apos,countExt,eA,v0,v1,vj,left,right] <;> omega
  · simp [weights,eA]
  · have h : 3 ∈ (pairs (q+1) (right 3 (-1))).map V.w := weight_in_pairs q _
    simp [weights,Apos,eA,v0,v1,vj,List.map_append,h]

-- D (any right length), or A when right block is empty; a0=-1.
theorem neg_valid (p q : Nat) (e zy : Int) : valid (2*(p+1)+2*q+3) (eNeg zy) (neg p q e) := by
  refine ⟨?_,?_,?_,?_,?_⟩
  · have hr : rows (eNeg zy) 1 (pairs q (right 1 1)) := by
      apply rows_pairs <;> simp [eNeg,right,outside,flip]
    have hj : rows (eNeg zy) 0 (vj 1 :: pairs q (right 1 1)) := by
      refine ⟨?_, hr⟩
      simp [vj,eNeg,outside]
    have hl : rows (eNeg zy) 0 (pairs p (left 1 1) ++ (vj 1 :: pairs q (right 1 1))) := by
      apply rows_pairs_append
      · simp [left,vj,eNeg,outside]
      · simp [left,vj,eNeg,outside,flip]
      · exact hj
    unfold neg
    refine ⟨?_,?_,?_,?_,hl⟩
    · simp [v0,v1,vj,left,eNeg,outside,flip]
    · simp [v1]
    · simp [left]
    · simp [v0,v1,vj,left,eNeg,outside,flip]
  · simp [extRows,neg,eNeg,v0,v1,vj,left,right,flip]
  · simp [neg,countExt,eNeg,v0,v1,vj,left,right,flip] <;> omega
  · simp [weights,neg,eNeg,v0]
  · simp [weights,eNeg]

-- D (any right length), or A when right block is empty; a0=+1.
theorem pos_valid (p q : Nat) (e zy : Int) : valid (2*(p+1)+2*q+3) (ePos zy) (pos p q e) := by
  refine ⟨?_,?_,?_,?_,?_⟩
  · have hr : rows (ePos zy) 5 (pairs q (right 3 1)) := by
      apply rows_pairs <;> simp [ePos,right,outside,flip]
    have hj : rows (ePos zy) 2 (vj 3 :: pairs q (right 3 1)) := by
      refine ⟨?_, hr⟩
      simp [vj,ePos,outside]
    have hm : rows (ePos zy) 1 (left 1 1 :: flip (left 0 1) :: vj 3 :: pairs q (right 3 1)) := by
      refine ⟨?_,?_,hj⟩
      · simp [left,vj,ePos,outside,flip]
      · simp [left,flip]
    have hl : rows (ePos zy) 1 (pairs p (left 1 1) ++ (left 1 1 :: flip (left 0 1) :: vj 3 :: pairs q (right 3 1))) := by
      apply rows_pairs_append
      · simp [left,vj,ePos,outside,flip]
      · simp [left,vj,ePos,outside,flip]
      · exact hm
    unfold pos
    refine ⟨?_,?_,hl⟩
    · simp [v0,v1,vj,left,ePos,outside,flip]
    · simp [v1]
  · simp [extRows,pos,ePos,v0,v1,vj,left,right,flip]
  · simp [pos,countExt,ePos,v0,v1,vj,left,right,flip] <;> omega
  · simp [weights,ePos]
  · simp [weights,ePos]

#print axioms weighted_pairs_append
#print axioms rows_pairs_append
#print axioms base_valid
#print axioms B_valid
#print axioms Apos_valid
#print axioms neg_valid
#print axioms pos_valid
end CarouselTemplates39
