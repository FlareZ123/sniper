import Std

namespace ArmCounting23
-- Vertex numbers: root=0, a=1, b=2, terminal v=3.
-- Arc numbers: ra=0, rb=1, ab=2, av=3, bv=4.
def arcs : List (Nat × Nat) := [(0,1),(0,2),(1,2),(1,3),(2,3)]
-- bFromA controls the parent of b. vParent=0 means an external
-- parent; 1 means a, and 2 means b. The parent of a is always ra.
def removed (bFromA : Bool) (vParent : Nat) (i : Nat) : Bool :=
  i == 0 || i == (if bFromA then 2 else 1) ||
    (vParent == 1 && i == 3) || (vParent == 2 && i == 4)
def residual (bFromA : Bool) (vParent : Nat) : List (Nat × Nat) :=
  (arcs.zipIdx.filter fun p => !removed bFromA vParent p.2).map Prod.fst

def neighbors (es : List (Nat × Nat)) (vs : List Nat) : List Nat :=
  (es.flatMap fun (u,v) => (if vs.contains u then [v] else []) ++
    (if vs.contains v then [u] else [])) ++ vs

def reachable (es : List (Nat × Nat)) (s : Nat) : List Nat :=
  (neighbors es) ((neighbors es) ((neighbors es) [s]))

def valid (bFromA : Bool) (vp : Nat) : Bool :=
  let es := residual bFromA vp
  let rs := (reachable es 0) ++ (reachable es 3)
  rs.contains 1 && rs.contains 2

def joined (bFromA : Bool) (vp : Nat) : Bool :=
  (reachable (residual bFromA vp) 0).contains 3

-- All six local configurations. No branch count uses a configuration in
-- which a component of private vertices is isolated from both terminals.
theorem local_configuration_table :
  ([(false,0),(true,0),(false,1),(false,2),(true,1),(true,2)].map
    fun (b,v) => (valid b v, joined b v)) =
  [(true,false),(true,true),(true,false),(true,false),(false,true),(true,false)] := by
  decide +kernel

theorem external_count :
  ([false,true].filter fun b => valid b 0).length = 2 := by decide +kernel

theorem internal_count :
  ([(false,1),(false,2),(true,1),(true,2)].filter fun (b,v) => valid b v).length = 3 := by decide +kernel

theorem external_nonjoin_count :
  ([false,true].filter fun b => valid b 0 && !joined b 0).length = 1 := by decide +kernel

theorem internal_nonjoin_count :
  ([(false,1),(false,2),(true,1),(true,2)].filter fun (b,v) => valid b v && !joined b v).length = 3 := by decide +kernel

-- Integer core of the no-join ratio bound.
theorem nojoin_inequality (d k : Nat) : d + 3*k ≤ 2*d + 3*k := by omega

-- Exact rounding from below: if the gap to A is less than B/2 then
-- (2*C+B)/(2*B) recovers A. Here B is 2^(k*n).
theorem exact_round (A B C : Nat) (hB : 0 < B) (hC : C ≤ A*B)
    (hgap : 2*(A*B-C) < B) : (2*C+B)/(2*B) = A := by
  apply Nat.div_eq_of_lt_le
  · rw [← Nat.mul_assoc, Nat.mul_comm A 2, Nat.mul_assoc]
    omega
  · rw [← Nat.mul_assoc, Nat.mul_comm (A+1) 2, Nat.mul_assoc, Nat.add_mul]
    simp
    omega

#print axioms local_configuration_table
#print axioms external_count
#print axioms internal_count
#print axioms external_nonjoin_count
#print axioms internal_nonjoin_count
#print axioms nojoin_inequality
#print axioms exact_round
end ArmCounting23
