import Std
namespace SevenRoundAgent12
set_option linter.unusedVariables false

-- All affine coefficients denote p*s+q, for integer slack s >= 1.
structure Aff where
  p : Int
  q : Int
  deriving DecidableEq, Repr, Inhabited

def Aff.add (a b : Aff) : Aff := ⟨a.p+b.p, a.q+b.q⟩
def Aff.sub (a b : Aff) : Aff := ⟨a.p-b.p, a.q-b.q⟩
def Aff.eval (a : Aff) (s : Int) : Int := a.p*s+a.q
def Aff.nn (a : Aff) : Bool := decide (0 ≤ a.p ∧ 0 ≤ a.p+a.q)
def Aff.le (a b : Aff) : Bool := (b.sub a).nn

theorem affine_nonnegative (a : Aff) (s : Int) (hs : 1 ≤ s)
    (h : a.nn = true) : 0 ≤ a.eval s := by
  have h' : 0 ≤ a.p ∧ 0 ≤ a.p+a.q := of_decide_eq_true h
  have hp := Int.mul_nonneg h'.1 (show 0 ≤ s-1 by omega)
  rw [Int.mul_sub, Int.mul_one] at hp
  unfold Aff.eval
  omega

-- The seven atom types are 0,1,2,5,9,10,14 in the source bitset
-- (A,B,X,Y with weights 1,2,4,8). Atom masks below use the
-- seven-bit indexing of these types, not the four-bit source bitset.
def capacities : List Aff := [⟨7,2⟩,⟨0,2⟩,⟨3,-1⟩,⟨3,1⟩,⟨3,-1⟩,⟨0,2⟩,⟨3,1⟩]
def k : Aff := ⟨6,2⟩
def full : Nat := 127
def sourceMasks : List Nat := [26,100,72,112]

def maskCap (m : Nat) (cs : List Aff) : Aff :=
  match cs with
  | [] => ⟨0,0⟩
  | c::rest => (if m%2 == 1 then c else ⟨0,0⟩).add (maskCap (m/2) rest)
def cap (m : Nat) : Aff := maskCap m capacities

abbrev Clause := Nat × Aff
abbrev Template := List Clause

def bounds : Template := [(0,⟨0,0⟩),(full,k)]
def manual (s : Nat) : Template := (full ^^^ s,⟨0,0⟩)::bounds

def rawForce (a b : Template) : Template := a.flatMap fun x => b.map fun y =>
  let m := full ^^^ (x.1 &&& y.1)
  (m, ((x.2.add y.2).add (cap m)).sub (k.add k))

def dominates (a b : Clause) : Bool := (a.2.add (cap (b.1 &&& (full ^^^ a.1)))).le b.2
def rankLE (a b : Template) : Bool := b.all fun y => a.any fun x => dominates x y
def rankEq (a b : Template) : Bool := rankLE a b && rankLE b a

def goodMasks (a : Template) : Bool := a.all fun c => decide (c.1 ≤ full)

inductive Reason where
  | source (i : Nat)
  | force (i j : Nat)
  deriving Repr, Inhabited
structure Step where
  round : Nat
  why : Reason
  clauses : Template
  deriving Inhabited

def steps : List Step := [
  ⟨1, .source 0, [(101,⟨0,0⟩)]⟩,
  ⟨2, .source 1, [(27,⟨0,0⟩)]⟩,
  ⟨3, .force 0 1, [(126,⟨0,0⟩), (127,⟨6,2⟩)]⟩,
  ⟨4, .force 0 2, [(26,⟨0,0⟩), (27,⟨1,0⟩), (127,⟨6,2⟩)]⟩,
  ⟨4, .force 1 2, [(100,⟨0,0⟩), (101,⟨1,0⟩), (127,⟨6,2⟩)]⟩,
  ⟨5, .force 3 4, [(0,⟨0,0⟩), (26,⟨1,0⟩), (100,⟨1,0⟩), (126,⟨2,0⟩), (127,⟨6,2⟩)]⟩,
  ⟨4, .source 3, [(15,⟨0,0⟩)]⟩,
  ⟨6, .force 6 5, [(112,⟨0,0⟩), (113,⟨3,0⟩), (117,⟨5,-1⟩), (123,⟨5,3⟩), (127,⟨6,2⟩)]⟩,
  ⟨7, .force 5 7, [(0,⟨0,0⟩), (4,⟨2,0⟩), (10,⟨2,0⟩), (15,⟨3,0⟩), (31,⟨5,-1⟩), (111,⟨5,3⟩), (127,⟨6,2⟩)]⟩,
  ⟨3, .source 2, [(55,⟨0,0⟩)]⟩,
  ⟨4, .force 9 2, [(72,⟨0,0⟩), (73,⟨1,0⟩), (127,⟨6,2⟩)]⟩,
  ⟨6, .force 10 5, [(0,⟨0,0⟩), (54,⟨1,0⟩), (55,⟨3,0⟩), (63,⟨5,1⟩), (119,⟨5,1⟩), (127,⟨6,2⟩)]⟩,
  ⟨7, .force 5 11, [(0,⟨0,0⟩), (1,⟨3,0⟩), (8,⟨2,0⟩), (64,⟨2,0⟩), (72,⟨3,0⟩), (73,⟨4,0⟩), (91,⟨6,1⟩), (109,⟨6,1⟩), (127,⟨6,2⟩)]⟩,
  ⟨5, .force 2 6, [(112,⟨0,0⟩), (113,⟨1,0⟩), (127,⟨6,2⟩)]⟩,
  ⟨6, .force 13 5, [(0,⟨0,0⟩), (14,⟨1,0⟩), (15,⟨3,0⟩), (31,⟨5,-1⟩), (111,⟨5,3⟩), (127,⟨6,2⟩)]⟩,
  ⟨7, .force 5 14, [(0,⟨0,0⟩), (1,⟨3,0⟩), (16,⟨2,0⟩), (96,⟨2,0⟩), (112,⟨3,0⟩), (113,⟨4,0⟩), (117,⟨6,-1⟩), (127,⟨6,2⟩)]⟩,
  ⟨5, .force 2 3, [(0,⟨0,0⟩), (101,⟨1,0⟩), (127,⟨6,2⟩)]⟩,
  ⟨6, .force 16 5, [(0,⟨0,0⟩), (26,⟨1,0⟩), (27,⟨3,0⟩), (127,⟨6,2⟩)]⟩,
  ⟨7, .force 7 17, [(0,⟨0,0⟩), (4,⟨2,0⟩), (10,⟨2,0⟩), (14,⟨3,0⟩), (100,⟨2,1⟩), (110,⟨3,1⟩), (111,⟨5,3⟩), (127,⟨6,2⟩)]⟩,
  ⟨7, .force 11 17, [(0,⟨0,0⟩), (8,⟨2,0⟩), (100,⟨2,-1⟩), (108,⟨3,-1⟩), (109,⟨6,1⟩), (127,⟨6,2⟩)]⟩,
  ⟨5, .force 2 4, [(0,⟨0,0⟩), (27,⟨1,0⟩), (127,⟨6,2⟩)]⟩,
  ⟨6, .force 20 5, [(0,⟨0,0⟩), (100,⟨1,0⟩), (101,⟨3,0⟩), (127,⟨6,2⟩)]⟩,
  ⟨7, .force 11 21, [(0,⟨0,0⟩), (26,⟨2,-1⟩), (64,⟨2,0⟩), (90,⟨3,-1⟩), (91,⟨6,1⟩), (127,⟨6,2⟩)]⟩,
  ⟨7, .force 14 21, [(0,⟨0,0⟩), (16,⟨2,0⟩), (26,⟨2,1⟩), (96,⟨2,0⟩), (112,⟨3,0⟩), (122,⟨3,1⟩), (127,⟨6,2⟩)]⟩,
  ⟨7, .force 17 21, [(0,⟨0,0⟩), (26,⟨3,0⟩), (100,⟨3,0⟩), (126,⟨6,0⟩), (127,⟨6,2⟩)]⟩,
  ⟨5, .force 2 10, [(0,⟨0,0⟩), (55,⟨1,0⟩), (127,⟨6,2⟩)]⟩,
  ⟨6, .force 10 25, [(0,⟨0,0⟩), (54,⟨1,0⟩), (72,⟨1,0⟩), (126,⟨2,0⟩), (127,⟨6,2⟩)]⟩,
  ⟨7, .force 7 26, [(0,⟨0,0⟩), (4,⟨2,0⟩), (10,⟨2,0⟩), (15,⟨3,0⟩), (63,⟨5,1⟩), (79,⟨5,1⟩), (127,⟨6,2⟩)]⟩,
  ⟨7, .force 14 26, [(0,⟨0,0⟩), (1,⟨3,0⟩), (16,⟨2,0⟩), (96,⟨2,0⟩), (112,⟨3,0⟩), (113,⟨4,0⟩), (119,⟨6,1⟩), (121,⟨6,1⟩), (127,⟨6,2⟩)]⟩,
  ⟨7, .force 17 26, [(0,⟨0,0⟩), (1,⟨3,0⟩), (100,⟨3,0⟩), (101,⟨4,0⟩), (109,⟨6,1⟩), (119,⟨6,1⟩), (127,⟨6,2⟩)]⟩,
  ⟨7, .force 21 26, [(0,⟨0,0⟩), (1,⟨3,0⟩), (26,⟨3,0⟩), (27,⟨4,0⟩), (63,⟨6,1⟩), (91,⟨6,1⟩), (127,⟨6,2⟩)]⟩,
  ⟨6, .force 5 25, [(0,⟨0,0⟩), (1,⟨3,0⟩), (72,⟨1,0⟩), (73,⟨4,0⟩), (91,⟨6,1⟩), (109,⟨6,1⟩), (127,⟨6,2⟩)]⟩,
  ⟨7, .force 5 31, [(0,⟨0,0⟩), (1,⟨3,0⟩), (18,⟨3,0⟩), (36,⟨3,0⟩), (55,⟨4,0⟩), (63,⟨6,1⟩), (119,⟨6,1⟩), (127,⟨6,2⟩)]⟩,
  ⟨7, .force 17 31, [(0,⟨0,0⟩), (18,⟨3,0⟩), (100,⟨3,-1⟩), (118,⟨4,-1⟩), (119,⟨6,1⟩), (126,⟨6,0⟩), (127,⟨6,2⟩)]⟩,
  ⟨7, .force 21 31, [(0,⟨0,0⟩), (26,⟨3,-1⟩), (36,⟨3,0⟩), (62,⟨4,-1⟩), (63,⟨6,1⟩), (126,⟨6,0⟩), (127,⟨6,2⟩)]⟩,
  ⟨7, .force 5 17, [(0,⟨0,0⟩), (101,⟨3,0⟩), (127,⟨6,2⟩)]⟩,
  ⟨7, .force 5 21, [(0,⟨0,0⟩), (27,⟨3,0⟩), (127,⟨6,2⟩)]⟩
]

def node (i : Nat) : Step := steps[i]!
def checkStep (i : Nat) : Bool :=
  let t := node i
  decide (t.round ≤ 7) && goodMasks t.clauses &&
  match t.why with
  | .source j => decide (j < sourceMasks.length ∧ t.round = j+1) &&
      rankEq t.clauses (manual sourceMasks[j]!)
  | .force j q => decide (j < i ∧ q < i ∧ (node j).round < t.round ∧ (node q).round < t.round) &&
      let raw := rawForce (node j).clauses (node q).clauses
      raw.all (fun c => c.2.nn) && rankEq t.clauses (raw ++ bounds)

theorem source_sizes : (sourceMasks.all fun m => decide (cap m = k)) = true := by decide
theorem ground_size : cap full = ⟨19,6⟩ := by decide
theorem capacity_nonnegative : (capacities.all Aff.nn) = true := by decide
theorem initial_disjoint : sourceMasks[0]! &&& sourceMasks[1]! = 0 := by decide
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem derivation_checked : ((List.range steps.length).all checkStep) = true := by decide

-- Actual occupancy constraints, directly referencing the checked DAG.
def maskSum (m : Nat) (xs : List Int) : Int :=
  match xs with
  | [] => 0
  | x::rest => (if m%2 == 1 then x else 0) + maskSum (m/2) rest

def Satisfies (s : Int) (xs : List Int) : Template → Prop
  | [] => True
  | c::rest => maskSum c.1 xs ≤ c.2.eval s ∧ Satisfies s xs rest

def ValidProfile (s a b c l i e m : Int) : Prop :=
  0 ≤ a ∧ 0 ≤ b ∧ 0 ≤ c ∧ 0 ≤ l ∧ 0 ≤ i ∧ 0 ≤ e ∧ 0 ≤ m ∧
  a ≤ 7*s+2 ∧ b ≤ 2 ∧ c ≤ 3*s-1 ∧ l ≤ 3*s+1 ∧ i ≤ 3*s-1 ∧ e ≤ 2 ∧ m ≤ 3*s+1 ∧
  a+b+c+l+i+e+m = 6*s+2

-- The tactic selects the indicated checked node, reduces its constraints,
-- and supplies ordinary Lean proof terms for each linear inequality.
macro "close_node " n:num : tactic => `(tactic| (
  refine ⟨$n, by decide, by decide, ?_⟩
  simp [Satisfies, maskSum, node, steps, Aff.eval]
  all_goals omega))

-- Every valid target is covered by some node at round <= 7.
theorem all_profiles_covered (s a b c l i e m : Int) (hs : 1 ≤ s)
    (hp : ValidProfile s a b c l i e m) :
    ∃ j : Nat, j < steps.length ∧ (node j).round ≤ 7 ∧
       Satisfies s [a,b,c,l,i,e,m] (node j).clauses := by
  unfold ValidProfile at hp
  obtain ⟨ha,hb,hc,hl,hi,he,hm,ha',hb',hc',hl',hi',he',hm',htotal⟩ := hp
  let x := b+l+i
  let y := c+e+m
  let R := b+i
  let N := c+e
  have hx : x = l+R := by omega
  have hy : y = m+N := by omega
  have hsum : a+x+y = 6*s+2 := by omega
  have hr0 : 0 ≤ R := by omega
  have hr1 : R ≤ 3*s+1 := by omega
  have hn0 : 0 ≤ N := by omega
  have hn1 : N ≤ 3*s+1 := by omega

  by_cases hxlarge : x ≥ 3*s+2
  · close_node 35
  · by_cases hylarge : y ≥ 3*s+2
    · close_node 36
    · by_cases hxfull : x = 3*s+1
      · by_cases hyfull : y = 3*s+1
        · by_cases hsmall : l ≤ 2*s ∧ m ≤ 2*s ∧ l+m ≤ 3*s
          · close_node 12
          · by_cases hLzero : l = 0
            · close_node 27
            · by_cases hMzero : m = 0
              · close_node 28
              · close_node 32
        · by_cases hyzero : y = 0
          · by_cases hLzero : l = 0
            · close_node 19
            · close_node 33
          · by_cases hLzero : l = 0
            · by_cases hMsmall : m ≤ 2*s
              · by_cases hNzero : N = 0
                · close_node 18
                · close_node 12
              · close_node 27
            · by_cases hLfull : l = 3*s+1
              · by_cases hMzero : m = 0
                · close_node 15
                · close_node 32
              · close_node 29
      · by_cases hyfull : y = 3*s+1
        · by_cases hxzero : x = 0
          · by_cases hMzero : m = 0
            · close_node 22
            · close_node 34
          · by_cases hMzero : m = 0
            · by_cases hLsmall : l ≤ 2*s
              · by_cases hRzero : R = 0
                · close_node 23
                · close_node 12
              · close_node 28
            · by_cases hMfull : m = 3*s+1
              · by_cases hLzero : l = 0
                · by_cases hxsmall : x ≤ 3*s-1
                  · close_node 34
                  · by_cases hisufficient : s+1 ≤ i
                    · close_node 27
                    · close_node 8
                · close_node 32
              · close_node 30
        · close_node 24

#print axioms affine_nonnegative
#print axioms derivation_checked
#print axioms all_profiles_covered
end SevenRoundAgent12
