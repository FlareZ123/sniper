import Std

namespace RelayCubicCyclic27
-- For a cubic vertex of odd offset, an even incidence-z vector
-- with exactly two ones has its unique minority at the zero port.
def safe (kind a z0 z1 z2 : Nat) : Bool :=
  kind == 0 || (if kind == a then z0 == 0 && z1 == 1 && z2 == 1
    else !(z0 == 0 && z1 == 1 && z2 == 1))

def actualSafe (kind a z0 z1 z2 y : Nat) : Bool :=
  let b0 := (z0+y)%2
  let b1 := (z1+y)%2
  let b2 := (z2+y)%2
  let r := (a+b0+b1+b2)%4
  kind == 0 || (r != (kind+2*b0)%4 && r != (kind+1+2*b0)%4)

def localTable : Bool :=
  [1,3].all fun a => [0,1,3].all fun t => [0,1].all fun y =>
    [(0,0,0),(0,1,1),(1,0,1),(1,1,0)].all fun z =>
      actualSafe t a z.1 z.2.1 z.2.2 y == safe t a z.1 z.2.1 z.2.2

theorem incidence_safety : localTable = true := by decide

-- A free center with both internal z=1 is safe on its external port
-- if that port is majority or free; a marked mixed center with z=0
-- on its two internal ports is safe on its exceptional port.
def armTable : Bool :=
  [1,3].all fun a => [0,1].all fun y =>
    actualSafe a a 0 1 1 y && actualSafe 0 a 0 1 1 y &&
    actualSafe (4-a) a 0 0 0 y && actualSafe (4-a) a 1 1 0 y &&
    actualSafe a a 0 1 1 y && actualSafe (4-a) a 1 0 1 y

theorem path_and_star_boundary : armTable = true := by decide

-- With a cubic vertex having i pin neighbours and j free neighbours
-- in Z, its weighted internal degree is 2*i+j <= 5, except at i=3.
theorem weighted_internal_degree (i j : Nat) (h : i+j <= 3) :
    2*i+j <= 5 + (if i == 3 then 1 else 0) := by
  by_cases hi : i = 3
  · simp [hi] at *; omega
  · simp [hi] ; omega

-- Bookkeeping after the Hall injection into pins unpaired in Z.
theorem cut_bound (delta p q m x y q3 : Int)
    (hdeg : delta = 3*(p+q)-2*m-2*x-2*y)
    (hfree : 2*x+2*y <= 5*q+q3)
    (hhall : q3 <= p-2*m) : 2*(p-q) <= delta := by omega

-- A counted complement singleton can move to S or T at zero deficit
-- cost except the two misaligned free cases. t counts its T-neighbours.
def low (c pin : Nat) : Nat := if pin == 1 then 1+c else c
def high (c pin : Nat) : Nat := if pin == 1 then 1+c else 2+c

def singleTable : Bool :=
  [0,1].all fun c => [0,1].all fun pin => (List.range 4).all fun t =>
    if (high c pin+t)%2 == 1 then
      let moveS : Int := (high c pin : Int)-t+1
      let moveT : Int := -(low c pin : Int)+t+1
      (moveS <= 0 || moveT <= 0) ==
        (!(pin == 0 && ((c == 0 && t == 1) || (c == 1 && t == 2))))
    else true

theorem singleton_moves : singleTable = true := by decide

-- A remaining counted singleton has two wrong-side neighbours;
-- at most one nonblocked edge, so at least one is a misalignment.
theorem counted_singleton_charge (wrong nonblocked misaligned : Nat)
    (hw : wrong = 2) (hn : nonblocked <= 1)
    (hcover : wrong <= nonblocked+misaligned) : 1 <= misaligned := by omega

-- Nontrivial 3-cuts excluded: every counted nonsingleton component
-- has boundary >=4; each remaining singleton charges a misalignment.
theorem cyclic_deficit (eta e delta tau p q a s : Int)
    (he : 0 <= e) (ha : 0 <= a)
    (hdef : 2*eta = 2*e+delta-2*tau+q-p+2*a)
    (hcut : 2*(p-q) <= delta)
    (hconn : 4*tau <= delta+s) (hcharge : s <= 3*a) : 0 <= eta := by omega

-- A connected incidence subgraph of centres and unpaired pins,
-- with each pin degree <=2, is deficient only at equality: a tree
-- with one more centre than pins, all pins of degree exactly two.
theorem deficient_tree_counts (centres pins edges : Nat)
    (hdef : pins < centres) (hcon : centres+pins <= edges+1)
    (hdeg : edges <= 2*pins) : centres = pins+1 ∧ edges = 2*pins := by omega

-- A cubic tree after suppressing degree-two vertices has L=B+2.
-- Thus some branch is incident with two leaf paths if B>0.
theorem cherry_count (leaves branches : Nat) (h : leaves = branches+2) :
    ¬ leaves <= branches := by omega

#print axioms incidence_safety
#print axioms path_and_star_boundary
#print axioms weighted_internal_degree
#print axioms cut_bound
#print axioms singleton_moves
#print axioms counted_singleton_charge
#print axioms cyclic_deficit
#print axioms deficient_tree_counts
#print axioms cherry_count
end RelayCubicCyclic27
