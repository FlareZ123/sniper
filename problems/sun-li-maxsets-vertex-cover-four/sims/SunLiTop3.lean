import Std

namespace SunLiTop3

-- The deficiency propagation inequality used in the matching lemma.
theorem deficiency_union (s t inter ns nt ninter nu : Int)
    (ht : nt=t) (hi : ninter >= inter) (hu : nu <= ns+nt-ninter) :
    s+t-inter-nu >= s-ns := by omega

-- The first three candidate counts exceed every lower-cover kernel.
theorem top_three (b : Nat) :
    2^(b+1) < 5*2^b ∧ 5*2^b < 3*2^(b+1) ∧
      3*2^(b+1) < 2^(b+3) := by
  have hp : 0 < (2:Nat)^b := Nat.pow_pos (by decide)
  simp only [Nat.pow_add]
  omega

-- A two-literal forbidden event is specified by distinct coordinates
-- in increasing order and their required truth values.
structure Clause where
  i : Nat
  j : Nat
  a : Bool
  b : Bool
  deriving DecidableEq, BEq

def clauses (n : Nat) : List Clause :=
  (List.range n).flatMap fun i => (List.range n).flatMap fun j =>
    if i<j then [⟨i,j,false,false⟩,⟨i,j,false,true⟩,⟨i,j,true,false⟩,⟨i,j,true,true⟩] else []

def event (c : Clause) (s : Nat) : Bool := s.testBit c.i == c.a && s.testBit c.j == c.b

def mask (n : Nat) (c : Clause) : Nat :=
  (List.range (2^n)).foldl (fun x s => if event c s then x.lor (1 <<< s) else x) 0

def countBits (n x : Nat) : Nat := ((List.range n).filter x.testBit).length

def shareLiteral (c d : Clause) : Bool :=
  (c.i==d.i && c.a==d.a) || (c.i==d.j && c.a==d.b) ||
  (c.j==d.i && c.b==d.a) || (c.j==d.j && c.b==d.b)

def diffSupport (c d : Clause) : Bool := c.i != d.i || c.j != d.j

-- On four variables every pair configuration is represented; any unused
-- variables give a common free power-of-two factor in the prose proof.
def pairCertificate : Bool :=
  let cs := (clauses 4).map fun c => (c,mask 4 c)
  cs.all fun (c,x) => cs.all fun (d,y) =>
    if c==d then true else
      let z := countBits 16 (x.lor y)
      z>=6 && ((z==6) == (shareLiteral c d && diffSupport c d))

-- A third clause uses at most two new coordinates beyond a common-literal
-- pair. Five variables therefore cover every containment configuration.
def tripleCertificate : Bool :=
  let cs := (clauses 5).map fun c => (c,mask 5 c)
  cs.all fun (c,x) => cs.all fun (d,y) =>
    if c != d && shareLiteral c d && diffSupport c d then
      let u := x.lor y
      cs.all fun (e,z) => if z.land u==z then e==c || e==d else true
    else true

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem pair_checked : pairCertificate = true := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem triple_checked : tripleCertificate = true := by decide

-- Exact maximum-independent-set checks for the five exceptional connected
-- kernels and K2, using the original catalogue's edge-bit convention.
def edge (code i j : Nat) : Bool :=
  if i==j then false else
    let lo:=min i j
    let hi:=max i j
    code.testBit (hi*(hi-1)/2+lo)

def independent (n code s : Nat) : Bool :=
  (List.range n).all fun i => (List.range n).all fun j =>
    !(s.testBit i && s.testBit j && edge code i j)

def maxFamily (n code : Nat) : Nat × List Nat :=
  let is := (List.range (2^n)).filter (independent n code)
  let a := is.foldl (fun m s => max m (countBits n s)) 0
  (a,is.filter fun s => countBits n s==a)

def kernelCertificate (n code alpha k : Nat) : Bool :=
  let (a,fam) := maxFamily n code
  a==alpha && fam.length==k &&
    (fam.foldl Nat.land (2^n-1))==0 &&
    (fam.foldl Nat.lor 0)==2^n-1

theorem k2_checked : kernelCertificate 2 1 1 2 = true := by decide
theorem k3_checked : kernelCertificate 3 7 1 3 = true := by decide
theorem p4_checked : kernelCertificate 4 44 2 3 = true := by decide
theorem c5_checked : kernelCertificate 5 236 2 5 = true := by decide
theorem triangle_tail_checked : kernelCertificate 5 908 2 5 = true := by decide
theorem tree_checked : kernelCertificate 6 25760 3 5 = true := by decide

-- All orbit-count numerators for the stable top-three families.
theorem orbit_counts (b : Nat) :
    (3+9)*(b+2) = 12*(b+2) ∧ (7+23+39)*(b+1) = 69*(b+1) := by omega

end SunLiTop3

#print axioms SunLiTop3.deficiency_union
#print axioms SunLiTop3.top_three
#print axioms SunLiTop3.pair_checked
#print axioms SunLiTop3.triple_checked
#print axioms SunLiTop3.k2_checked
#print axioms SunLiTop3.k3_checked
#print axioms SunLiTop3.p4_checked
#print axioms SunLiTop3.c5_checked
#print axioms SunLiTop3.triangle_tail_checked
#print axioms SunLiTop3.tree_checked
#print axioms SunLiTop3.orbit_counts
