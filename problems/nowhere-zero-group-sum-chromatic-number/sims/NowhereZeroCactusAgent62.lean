import Std

/- Exact four-element-group cactus block automaton. No native_decide or sorry.
   true = Klein four; false = cyclic four. A mask uses bit i for group element i.
   A profile S[b] lists possible total weights with external contribution b.
   A contribution C[w] lists possible internal incident sums for target weight w.
   Path relation rows index (nonzero incoming edge, previous total weight). -/
namespace NowhereZeroCactusAgent62

set_option maxRecDepth 8192
set_option maxHeartbeats 0

abbrev Mask := List Nat
abbrev Matrix := List Nat
abbrev GroupKind := Bool

def elems : List Nat := [0,1,2,3]
def nz : List Nat := [1,2,3]
def ids : List Nat := List.range 12
def add4 (g : GroupKind) (x y : Nat) : Nat := if g then x ^^^ y else (x+y)%4
def sub4 (g : GroupKind) (x y : Nat) : Nat := if g then x ^^^ y else (x+4-y)%4
def rowAt (l : List Nat) (i : Nat) : Nat := l[i]?.getD 0
def has (m i : Nat) : Bool := m.testBit i
def encode (l : List Nat) (f : Nat → Bool) : Nat :=
  ((l.filter f).map (fun i => 2^i)).foldl (· + ·) 0

def profile (g : GroupKind) (c : Mask) : Mask :=
  elems.map fun b => encode elems fun w => has (rowAt c w) (sub4 g w b)
def bridge (s : Mask) : Mask :=
  elems.map fun w => encode nz fun x => elems.any fun t => t != w && has (rowAt s x) t

def edge (i : Nat) : Nat := i/4+1
def wt (i : Nat) : Nat := i%4

def transition (g : GroupKind) (s : Mask) : Matrix :=
  ids.map fun i => encode ids fun j =>
    wt i != wt j && has (rowAt s (add4 g (edge i) (edge j))) (wt j)
def compose (a b : Matrix) : Matrix :=
  ids.map fun i => encode ids fun k => ids.any fun j => has (rowAt a i) j && has (rowAt b j) k

def closeCycle (g : GroupKind) (r : Matrix) : Mask :=
  elems.map fun w => encode elems fun c =>
    ids.any fun i => wt i == w && ids.any fun j =>
      wt j != w && has (rowAt r i) j && add4 g (edge i) (edge j) == c

def combine (g : GroupKind) (a b : Mask) : Mask :=
  elems.map fun w => encode elems fun c =>
    elems.any fun x => has (rowAt a w) x && has (rowAt b w) (sub4 g c x)

def leaf : Mask := [1,1,1,1]
def bad : Mask := [14,12,10,6]
def profiles (g : GroupKind) : List Mask :=
  if g then
    [
      [0, 13, 11, 7],
      [1, 2, 4, 8],
      [1, 13, 11, 7],
      [14, 13, 11, 7],
      [14, 15, 15, 15],
      [15, 3, 5, 9],
      [15, 15, 15, 15]
    ]
  else
    [
      [0, 13, 11, 7],
      [1, 2, 4, 8],
      [11, 7, 14, 13],
      [11, 15, 11, 15],
      [14, 13, 11, 7],
      [15, 11, 5, 11],
      [15, 11, 15, 11],
      [15, 15, 15, 15]
    ]
def blocks (g : GroupKind) : List Mask :=
  if g then
    [
      [14, 12, 10, 6],
      [14, 14, 14, 14],
      [14, 15, 15, 15],
      [15, 15, 15, 15]
    ]
  else
    [
      [11, 11, 11, 11],
      [14, 12, 10, 6],
      [14, 14, 14, 14],
      [15, 15, 15, 15]
    ]
def roots (g : GroupKind) : List Mask :=
  if g then
    [
      [1, 1, 1, 1],
      [14, 12, 10, 6],
      [14, 14, 14, 14],
      [14, 15, 15, 15],
      [15, 3, 5, 9],
      [15, 12, 10, 6],
      [15, 15, 15, 15]
    ]
  else
    [
      [1, 1, 1, 1],
      [11, 11, 11, 11],
      [14, 12, 10, 6],
      [14, 14, 14, 14],
      [15, 7, 5, 13],
      [15, 15, 5, 15],
      [15, 15, 10, 15],
      [15, 15, 15, 15]
    ]
def relations (g : GroupKind) : List Mask :=
  if g then
    [
      [816, 1968, 1680, 1440, 1285, 1545, 1805, 780, 153, 165, 60, 189],
      [828, 828, 828, 828, 1445, 1445, 1445, 1445, 1689, 1689, 1689, 1689],
      [828, 1980, 1980, 1980, 1445, 1965, 1965, 1965, 1689, 1725, 1725, 1725],
      [1439, 4095, 3943, 2811, 1017, 3958, 4095, 3295, 3893, 3066, 3535, 4095],
      [1439, 4095, 3959, 3067, 1017, 3959, 4095, 3551, 3893, 3067, 3551, 4095],
      [1969, 1981, 1725, 1965, 1821, 1725, 1981, 1980, 445, 1965, 1980, 1981],
      [1980, 1981, 1981, 1981, 1965, 1981, 1981, 1981, 1725, 1981, 1981, 1981],
      [1981, 1981, 1981, 1981, 1981, 1981, 1981, 1981, 1981, 1981, 1981, 1981],
      [2929, 4095, 2047, 4031, 3351, 2047, 4095, 4093, 475, 4031, 4093, 4095],
      [3551, 3551, 3551, 3551, 3067, 3067, 3067, 3067, 3959, 3959, 3959, 3959],
      [3551, 4095, 4095, 4095, 3067, 4095, 4095, 4095, 3959, 4095, 4095, 4095],
      [4093, 4093, 4093, 4093, 4031, 4031, 4031, 4031, 2047, 2047, 2047, 2047],
      [4093, 4095, 4095, 4095, 4031, 4095, 4095, 4095, 2047, 4095, 4095, 4095],
      [4095, 4095, 3951, 2815, 4095, 4086, 4095, 3327, 4095, 4090, 4047, 4095],
      [4095, 4095, 4079, 3839, 4095, 4094, 4095, 3839, 4095, 4094, 4079, 4095],
      [4095, 4095, 4095, 4095, 4095, 4095, 4095, 4095, 4095, 4095, 4095, 4095]
    ]
  else
    [
      [912, 1968, 1584, 1440, 1285, 780, 1805, 1545, 57, 165, 156, 189],
      [924, 924, 924, 924, 1445, 1445, 1445, 1445, 1593, 1593, 1593, 1593],
      [1343, 4095, 4039, 2811, 2547, 3191, 3575, 3542, 3989, 3066, 3439, 4095],
      [1593, 1593, 1593, 1593, 1445, 1445, 1445, 1445, 924, 924, 924, 924],
      [1977, 1981, 1725, 1981, 1981, 1981, 1981, 1981, 957, 1981, 1980, 1981],
      [1981, 1981, 1981, 1981, 1981, 1981, 1981, 1981, 1981, 1981, 1981, 1981],
      [3059, 4095, 2047, 4031, 1981, 4095, 4095, 4095, 2555, 4031, 4093, 4095],
      [3067, 4095, 4095, 4031, 4031, 4095, 4095, 4095, 3067, 4031, 4095, 4095],
      [3455, 3455, 3455, 3455, 3067, 3067, 3067, 3067, 4055, 4055, 4055, 4055],
      [3967, 4095, 4079, 2815, 4095, 3831, 4095, 3582, 4063, 4090, 4079, 4095],
      [4031, 4095, 3967, 4090, 3935, 2046, 4095, 3837, 4031, 2815, 4063, 4095],
      [4031, 4095, 4095, 3067, 3067, 4095, 4095, 4095, 4031, 3067, 4095, 4095],
      [4055, 4055, 4055, 4055, 3067, 3067, 3067, 3067, 3455, 3455, 3455, 3455],
      [4095, 4095, 4095, 4095, 3067, 3067, 3067, 3067, 4095, 4095, 4095, 4095],
      [4095, 4095, 4095, 4095, 4031, 4031, 4031, 4031, 4095, 4095, 4095, 4095],
      [4095, 4095, 4095, 4095, 4095, 4095, 4095, 4095, 4095, 4095, 4095, 4095]
    ]

-- All certificates below are closed finite propositions reduced by the kernel.
-- Explicit Bool and List membership are intentional; no external solver is trusted.

theorem leaf_mem (g : GroupKind) : leaf ∈ roots g := by cases g <;> decide

theorem root_profile (g : GroupKind) : ∀ c ∈ roots g, profile g c ∈ profiles g := by
  cases g <;> decide

theorem bridge_mem (g : GroupKind) : ∀ c ∈ roots g, bridge (profile g c) ∈ blocks g := by
  cases g <;> decide

theorem bridge_bad (g : GroupKind) : ∀ c ∈ roots g, bridge (profile g c) = bad → c = leaf := by
  cases g <;> decide

theorem pair_mem (g : GroupKind) : ∀ p ∈ profiles g, ∀ q ∈ profiles g,
    compose (transition g p) (transition g q) ∈ relations g := by
  cases g <;> decide

theorem extend_mem (g : GroupKind) : ∀ r ∈ relations g, ∀ p ∈ profiles g,
    compose r (transition g p) ∈ relations g := by
  cases g <;> decide

theorem cycle_mem (g : GroupKind) : ∀ r ∈ relations g, closeCycle g r ∈ blocks g := by
  cases g <;> decide

theorem cycle_not_bad (g : GroupKind) : ∀ r ∈ relations g, closeCycle g r ≠ bad := by
  cases g <;> decide

theorem combine_mem (g : GroupKind) : ∀ a ∈ roots g, ∀ b ∈ blocks g,
    combine g a b ∈ roots g := by cases g <;> decide

theorem combine_not_leaf (g : GroupKind) : ∀ a ∈ roots g, ∀ b ∈ blocks g,
    combine g a b ≠ leaf := by cases g <;> decide

theorem leaf_combine (g : GroupKind) : ∀ b ∈ blocks g, combine g leaf b = b := by
  cases g <;> decide

theorem block_good (g : GroupKind) : ∀ b ∈ blocks g, b ≠ bad → rowAt (profile g b) 0 ≠ 0 := by
  cases g <;> decide

theorem multi_good (g : GroupKind) : ∀ a ∈ roots g, ∀ b ∈ blocks g, a ≠ leaf →
    rowAt (profile g (combine g a b)) 0 ≠ 0 := by cases g <;> decide

/- Recursive graph decomposition, indexed by exact number of vertices.
   Root: n includes the distinguished root. Block: n excludes the root.
   Walk: rowAt least two rooted vertices (internal vertices of a simple cycle).
   Attaching blocks identifies only their root, so counts add as indicated. -/
mutual
inductive Root (g : GroupKind) : Nat → Mask → Prop where
  | leaf : Root g 1 NowhereZeroCactusAgent62.leaf
  | attach {n m a b} : Root g n a → Block g m b → Root g (n+m) (combine g a b)
inductive Block (g : GroupKind) : Nat → Mask → Prop where
  | bridge {n c} : Root g n c → Block g n (NowhereZeroCactusAgent62.bridge (profile g c))
  | cycle {n r} : Walk g n r → Block g n (closeCycle g r)
inductive Walk (g : GroupKind) : Nat → Matrix → Prop where
  | pair {n m a b} : Root g n a → Root g m b →
      Walk g (n+m) (compose (transition g (profile g a)) (transition g (profile g b)))
  | extend {n m r a} : Walk g n r → Root g m a →
      Walk g (n+m) (compose r (transition g (profile g a)))
end

def RootInv (g : GroupKind) (n : Nat) (c : Mask) : Prop :=
  c ∈ roots g ∧ 1 ≤ n ∧ (n = 1 → c = leaf) ∧ (c = leaf → n = 1) ∧
  (3 ≤ n → rowAt (profile g c) 0 ≠ 0)
def BlockInv (g : GroupKind) (n : Nat) (c : Mask) : Prop :=
  c ∈ blocks g ∧ 1 ≤ n ∧ (c = bad → n = 1)
def WalkInv (g : GroupKind) (n : Nat) (r : Matrix) : Prop := r ∈ relations g ∧ 2 ≤ n

theorem root_invariant {g : GroupKind} {n : Nat} {c : Mask} (h : Root g n c) : RootInv g n c := by
  apply Root.rec (motive_1 := fun n c _ => RootInv g n c)
    (motive_2 := fun n c _ => BlockInv g n c)
    (motive_3 := fun n r _ => WalkInv g n r) _ _ _ _ _ _ h
  · exact ⟨leaf_mem g, by decide, fun _ => rfl, fun _ => rfl, by omega⟩
  · intro n m a b ha hb ia ib
    obtain ⟨hma, hn, hleaf, hleaf', _⟩ := ia
    obtain ⟨hmb, hm, hbad⟩ := ib
    refine ⟨combine_mem g a hma b hmb, by omega, by omega, ?_, ?_⟩
    · intro he; exact False.elim (combine_not_leaf g a hma b hmb he)
    · intro hsz
      by_cases h : a = leaf
      · have hn1 := hleaf' h
        have hbne : b ≠ bad := by intro he; have := hbad he; omega
        rw [h, leaf_combine g b hmb]
        exact block_good g b hmb hbne
      · exact multi_good g a hma b hmb h
  · intro n c h ih
    obtain ⟨hc, hn, _, hleaf, _⟩ := ih
    exact ⟨bridge_mem g c hc, hn, fun he => hleaf (bridge_bad g c hc he)⟩
  · intro n r h ih
    obtain ⟨hr, hn⟩ := ih
    exact ⟨cycle_mem g r hr, by omega, fun he => False.elim (cycle_not_bad g r hr he)⟩
  · intro n m a b ha hb ia ib
    obtain ⟨hma, hn, _, _, _⟩ := ia
    obtain ⟨hmb, hm, _, _, _⟩ := ib
    exact ⟨pair_mem g _ (root_profile g a hma) _ (root_profile g b hmb), by omega⟩
  · intro n m r a hr ha ir ia
    obtain ⟨hmr, hn⟩ := ir
    obtain ⟨hma, hm, _, _, _⟩ := ia
    exact ⟨extend_mem g r hmr _ (root_profile g a hma), by omega⟩

/-- Every recursively decomposed cactus of rowAt least three vertices has a
    feasible root total weight rowAt external contribution zero, for both groups. -/
theorem cactus_four {g : GroupKind} {n : Nat} {c : Mask} (h : Root g n c) (hn : 3 ≤ n) :
    rowAt (profile g c) 0 ≠ 0 := (root_invariant h).2.2.2.2 hn

#print axioms pair_mem
#print axioms extend_mem
#print axioms root_invariant
#print axioms cactus_four
end NowhereZeroCactusAgent62
