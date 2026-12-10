import Std

namespace WeightedTreePartition108

structure St where
  c : Rat
  p : Rat
  u : Rat
  deriving Repr

inductive Mode where | one | some
  deriving DecidableEq

inductive Kind where | x | y | steiner
  deriving DecidableEq

/-- The selected-child count is capped at 2; positive-root count is capped at
    1 in mode some and two positive contributions forbidden in mode one. -/
structure Agg where
  none : Rat
  one0 : Rat
  one1 : Rat
  many0 : Rat
  many1 : Rat
  deriving Repr

def start : Agg := ⟨1,0,0,0,0⟩

/-- Each child is closed or selected and open. A selected child pays one
    additional edge weight q. The closed products and selected subsets are
    disjoint; no cancellation or numerical approximation occurs. -/
def step (m : Mode) (q : Rat) (a : Agg) (b : St) : Agg :=
  let A := b.c
  let B := q*b.p
  let D := q*b.u
  let extra := if m = .some then (a.one1+a.many1)*D else 0
  ⟨a.none*A,
    a.one0*A+a.none*B,
    a.one1*A+a.none*D,
    a.many0*A+(a.one0+a.many0)*B,
    a.many1*A+(a.one1+a.many1)*B+(a.one0+a.many0)*D+extra⟩

def aggregate (m : Mode) (q : Rat) (xs : List St) : Agg := xs.foldl (step m q) start

def node (m : Mode) (q : Rat) (k : Kind) (xs : List St) : St :=
  let a := aggregate m q xs
  let positive := a.one1+a.many1
  let zero := a.none+a.one0+a.many0
  match k with
  | .steiner => ⟨a.none+a.many1,a.one0+a.many0,positive⟩
  | .x => ⟨positive,zero,positive⟩
  | .y =>
    let good := if m=.one then zero else zero+positive
    ⟨good,0,good⟩

def arm (q : Rat) : Nat → St
  | 0 => ⟨1,0,1⟩
  | n+1 => node .one q .x [arm q n]

theorem mark_step (m : Mode) (q : Rat) (s : St) : node m q .x [s] = ⟨q*s.u,s.c+q*s.p,q*s.u⟩ := by
  cases m <;> simp [node,aggregate,start,step] <;> congr 1 <;> grind

theorem arm_formula (q : Rat) (n : Nat) :
    (arm q n).c=q^n ∧ (arm q n).u=q^n ∧ q*(arm q n).p=(n:Rat)*q^n := by
  induction n with
  | zero => simp [arm,Rat.pow_zero]
  | succ n ih =>
    rw [arm,mark_step]
    obtain ⟨hc,hu,hp⟩ := ih
    simp only [Rat.pow_succ]
    constructor
    · simp [hu,Rat.mul_comm]
    · constructor
      · simp [hu,Rat.mul_comm]
      · change q*((arm q n).c+q*(arm q n).p) = ((n+1:Nat):Rat)*(q^n*q)
        rw [hc,hp,Rat.natCast_add]
        grind

theorem pow_add_rat (q : Rat) (a b : Nat) : q^(a+b)=q^a*q^b := by
  induction b with
  | zero => simp [Rat.pow_zero]
  | succ b ih => rw [Nat.add_succ,Rat.pow_succ,ih,Rat.pow_succ,Rat.mul_assoc]

/-- The three local child options (closed, rootless, rootful) on a path arm. -/
def opt (q : Rat) (n : Nat) : St := ⟨q^n,(n:Rat)*q^n,q*q^n⟩

def aggregateOpts (m : Mode) (xs : List St) : Agg := aggregate m 1 xs

theorem step_arm (m : Mode) (q : Rat) (a : Agg) (n : Nat) :
    step m q a (arm q n)=step m 1 a (opt q n) := by
  obtain ⟨hc,hu,hp⟩ := arm_formula q n
  simp [step,opt,hc,hu,hp]

theorem arm_options (m : Mode) (q : Rat) (a b c : Nat) :
    aggregate m q [arm q a,arm q b,arm q c] = aggregateOpts m [opt q a,opt q b,opt q c] := by
  simp [aggregate,aggregateOpts,List.foldl,step_arm]

/-- Independent arithmetic verification of the full weighted tripod formula.
    Let a,b,c count degree-two X vertices on the three Y arms. -/
theorem tripod_steiner_one (q : Rat) (a b c : Nat) :
    (node .one q .steiner [arm q a,arm q b,arm q c]).c =
      q^(a+b+c)*(1+q*(2*((a:Rat)+b+c)+(a:Rat)*b+(a:Rat)*c+(b:Rat)*c)) := by
  unfold node
  rw [arm_options]
  simp [aggregateOpts,aggregate,List.foldl,step,start,opt]
  rw [pow_add_rat,pow_add_rat]
  grind

theorem tripod_steiner_some (q : Rat) (a b c : Nat) :
    (node .some q .steiner [arm q a,arm q b,arm q c]).c =
      q^(a+b+c)*(1+q*(2*((a:Rat)+b+c)+(a:Rat)*b+(a:Rat)*c+(b:Rat)*c)+((a:Rat)+b+c+3)*q*q+q*q*q) := by
  unfold node
  rw [arm_options]
  simp [aggregateOpts,aggregate,List.foldl,step,start,opt]
  rw [pow_add_rat,pow_add_rat]
  grind

theorem tripod_mark_one (q : Rat) (a b c : Nat) :
    (node .one q .x [arm q a,arm q b,arm q c]).c =
      q^(a+b+c+1)*(3+2*((a:Rat)+b+c)+(a:Rat)*b+(a:Rat)*c+(b:Rat)*c) := by
  unfold node
  rw [arm_options]
  simp [aggregateOpts,aggregate,List.foldl,step,start,opt]
  rw [Rat.pow_succ,pow_add_rat,pow_add_rat]
  grind

theorem tripod_mark_some (q : Rat) (a b c : Nat) :
    (node .some q .x [arm q a,arm q b,arm q c]).c =
      q^(a+b+c+1)*(3+2*((a:Rat)+b+c)+(a:Rat)*b+(a:Rat)*c+(b:Rat)*c+((a:Rat)+b+c+3)*q+q*q) := by
  unfold node
  rw [arm_options]
  simp [aggregateOpts,aggregate,List.foldl,step,start,opt]
  rw [Rat.pow_succ,pow_add_rat,pow_add_rat]
  grind

theorem path_three_one (q : Rat) (a b : Nat) :
    (node .one q .y [arm q a,arm q b]).c = q^(a+b)*(1+(a:Rat))*(1+(b:Rat)) := by
  unfold node
  simp only [aggregate,List.foldl,step_arm]
  simp [step,opt,start,pow_add_rat]
  grind

theorem path_three_some (q : Rat) (a b : Nat) :
    (node .some q .y [arm q a,arm q b]).c = q^(a+b)*(1+(a:Rat)+q)*(1+(b:Rat)+q) := by
  unfold node
  simp only [aggregate,List.foldl,step_arm]
  simp [step,opt,start,pow_add_rat]
  grind

theorem path_two_one (q : Rat) (n : Nat) :
    (node .one q .y [arm q n]).c = q^n*(1+(n:Rat)) := by
  unfold node
  simp only [aggregate,List.foldl,step_arm]
  simp [step,opt,start]
  grind

theorem path_two_some (q : Rat) (n : Nat) :
    (node .some q .y [arm q n]).c = q^n*(1+(n:Rat)+q) := by
  unfold node
  simp only [aggregate,List.foldl,step_arm]
  simp [step,opt,start]
  grind

#print axioms mark_step
#print axioms arm_formula
#print axioms pow_add_rat
#print axioms arm_options
#print axioms tripod_steiner_one
#print axioms tripod_steiner_some
#print axioms tripod_mark_one
#print axioms tripod_mark_some
#print axioms path_three_one
#print axioms path_three_some
#print axioms path_two_one
#print axioms path_two_some
end WeightedTreePartition108
