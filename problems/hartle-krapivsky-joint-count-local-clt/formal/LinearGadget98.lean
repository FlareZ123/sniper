import Std

/- A rose tree with an additional external nonleaf parent at its root.
   All other nodes have a nonleaf parent. Consequently a node with
   children c has undirected type (1+length c, number of leaf children). -/
mutual
inductive Rose where
  | node : Grove → Rose
inductive Grove where
  | nil : Grove
  | cons : Rose → Grove → Grove
end

abbrev Coord := Nat × Nat

def kids : Grove → Nat
  | .nil => 0
  | .cons _ g => 1 + kids g

def isLeaf : Rose → Nat
  | .node .nil => 1
  | .node (.cons _ _) => 0

def leafKids : Grove → Nat
  | .nil => 0
  | .cons t g => isLeaf t + leafKids g

def append : Grove → Grove → Grove
  | .nil, g => g
  | .cons t g, h => .cons t (append g h)

def repeatTree : Nat → Rose → Grove
  | 0, _ => .nil
  | n+1, t => .cons t (repeatTree n t)

def visible (K : Nat) (x y : Coord) : Nat :=
  if 0 < x.1 ∧ x.1 ≤ K ∧ x.2 < x.1 ∧ x = y then 1 else 0

mutual
def tally (K : Nat) (x : Coord) : Rose → Nat
  | .node g => visible K (1 + kids g, leafKids g) x + tallyGrove K x g
def tallyGrove (K : Nat) (x : Coord) : Grove → Nat
  | .nil => 0
  | .cons t g => tally K x t + tallyGrove K x g
end

mutual
def nodes : Rose → Nat
  | .node g => 1 + nodesGrove g
def nodesGrove : Grove → Nat
  | .nil => 0
  | .cons t g => nodes t + nodesGrove g
end

@[simp] theorem kids_append (g h : Grove) : kids (append g h) = kids g + kids h := by
  cases g with
  | nil => simp [append, kids]
  | cons t g => simp [append, kids, kids_append g h, Nat.add_assoc]
termination_by sizeOf g

@[simp] theorem leafKids_append (g h : Grove) :
    leafKids (append g h) = leafKids g + leafKids h := by
  cases g with
  | nil => simp [append, leafKids]
  | cons t g => simp [append, leafKids, leafKids_append g h, Nat.add_assoc]
termination_by sizeOf g

@[simp] theorem tally_append (K : Nat) (x : Coord) (g h : Grove) :
    tallyGrove K x (append g h) = tallyGrove K x g + tallyGrove K x h := by
  cases g with
  | nil => simp [append, tallyGrove]
  | cons t g => simp [append, tallyGrove, tally_append K x g h, Nat.add_assoc]
termination_by sizeOf g

@[simp] theorem nodes_append (g h : Grove) :
    nodesGrove (append g h) = nodesGrove g + nodesGrove h := by
  cases g with
  | nil => simp [append, nodesGrove]
  | cons t g => simp [append, nodesGrove, nodes_append g h, Nat.add_assoc]
termination_by sizeOf g

@[simp] theorem kids_repeat (n : Nat) (t : Rose) : kids (repeatTree n t) = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [repeatTree, kids, ih, Nat.add_comm]

@[simp] theorem leafKids_repeat (n : Nat) (t : Rose) :
    leafKids (repeatTree n t) = n * isLeaf t := by
  induction n with
  | zero => simp [repeatTree, leafKids]
  | succ n ih => simp [repeatTree, leafKids, ih, Nat.succ_mul, Nat.add_comm]

@[simp] theorem tally_repeat (K : Nat) (x : Coord) (n : Nat) (t : Rose) :
    tallyGrove K x (repeatTree n t) = n * tally K x t := by
  induction n with
  | zero => simp [repeatTree, tallyGrove]
  | succ n ih => simp [repeatTree, tallyGrove, ih, Nat.succ_mul, Nat.add_comm]

@[simp] theorem nodes_repeat (n : Nat) (t : Rose) :
    nodesGrove (repeatTree n t) = n * nodes t := by
  induction n with
  | zero => simp [repeatTree, nodesGrove]
  | succ n ih => simp [repeatTree, nodesGrove, ih, Nat.succ_mul, Nat.add_comm]

def leaf : Rose := .node .nil
def stem : Rose := .node (.cons leaf .nil)
def reservoir (K : Nat) : Rose := .node (repeatTree K leaf)

def baseline (K : Nat) : Rose :=
  .node (append (repeatTree K leaf)
    (append (repeatTree K stem) (.cons (reservoir K) .nil)))

def target (k l : Nat) : Rose :=
  .node (append (repeatTree l leaf) (repeatTree (k-1-l) stem))

def variant (K k l : Nat) : Rose :=
  .node (append (repeatTree (2*K-l) leaf)
    (append (repeatTree (K-(k-1-l)) stem) (.cons (target k l) .nil)))

@[simp] theorem nodes_leaf : nodes leaf = 1 := rfl
@[simp] theorem nodes_stem : nodes stem = 2 := rfl
@[simp] theorem leaf_leaf : isLeaf leaf = 1 := rfl
@[simp] theorem leaf_stem : isLeaf stem = 0 := rfl

theorem excluded_degree (K k l : Nat) (x : Coord) (h : K < k) :
    visible K (k,l) x = 0 := by
  simp [visible, Nat.not_le.mpr h]

theorem baseline_size (K : Nat) : nodes (baseline K) = 4*K+2 := by
  simp [baseline, nodes, nodesGrove, reservoir]
  omega

theorem variant_size (K k l : Nat) (_hk : 1 ≤ k) (hK : k ≤ K) (hl : l < k) :
    nodes (variant K k l) = 4*K+2 := by
  simp [variant, target, nodes, nodesGrove]
  omega

theorem target_coord (k l : Nat) (_hk : 1 ≤ k) (hl : l < k) :
    1+kids (append (repeatTree l leaf) (repeatTree (k-1-l) stem)) = k ∧
    leafKids (append (repeatTree l leaf) (repeatTree (k-1-l) stem)) = l := by
  simp
  omega

theorem baseline_tally (K : Nat) (x : Coord) (_hK : 1 ≤ K) :
    tally K x (baseline K) = 2*K * tally K x leaf + K * tally K x stem := by
  have hr : K < 1+(K+(K+1)) := by omega
  have hu : K < 1+K := by omega
  simp only [baseline, tally, kids_append, kids_repeat, kids, leafKids_append, leafKids_repeat,
    leafKids, leaf_leaf, leaf_stem, tally_append, tally_repeat, tallyGrove, reservoir]
  simp [excluded_degree K _ _ x hr, excluded_degree K _ _ x hu]
  grind

theorem target_tally (K k l : Nat) (x : Coord) (hk : 1 ≤ k) (hl : l < k) :
    tally K x (target k l) = visible K (k,l) x + l*tally K x leaf + (k-1-l)*tally K x stem := by
  have ht := target_coord k l hk hl
  simp only [target, tally, ht.1, ht.2, tally_append, tally_repeat]
  omega

theorem variant_tally (K k l : Nat) (x : Coord)
    (hk : 1 ≤ k) (hK : k ≤ K) (hl : l < k) :
    tally K x (variant K k l) = 2*K * tally K x leaf + K * tally K x stem
      + visible K (k,l) x := by
  have hr : K < 1+((2*K-l)+((K-(k-1-l))+1)) := by omega
  have hL : (2*K-l)+l = 2*K := by omega
  have hS : (K-(k-1-l))+(k-1-l) = K := by omega
  have eL := congrArg (fun n => n * tally K x leaf) hL
  have eS := congrArg (fun n => n * tally K x stem) hS
  simp only [Nat.add_mul] at eL eS
  simp only [variant, tally, kids_append, kids_repeat, kids, leafKids_append, leafKids_repeat,
    leafKids, leaf_leaf, leaf_stem, tally_append, tally_repeat, tallyGrove, Nat.add_zero]
  rw [excluded_degree K _ _ x hr]
  simp only [Nat.zero_add]
  rw [target_tally K k l x hk hl]
  omega

theorem gadget_delta (K k l : Nat) (x : Coord)
    (hk : 1 ≤ k) (hK : k ≤ K) (hl : l < k) :
    tally K x (variant K k l) = tally K x (baseline K) + (if (k,l)=x then 1 else 0) := by
  rw [variant_tally K k l x hk hK hl, baseline_tally K x (by omega)]
  simp [visible, show 0 < k by omega, hK, hl]

#print axioms baseline_size
#print axioms variant_size
#print axioms target_coord
#print axioms baseline_tally
#print axioms variant_tally
#print axioms gadget_delta
