import Std

/-! Block-count and restricted grammar certificates for ordinary cacti.
The graph-to-block-tree theorem and ring-module operations are analytic.
`odd k` represents a cycle of length 2*k+3;
`even k` represents a cycle of length 2*k+4. -/
namespace CactusBudget72

inductive Block where
  | bridge
  | odd (k : Nat)
  | even (k : Nat)
  deriving DecidableEq, Repr

def added : Block → Nat
  | .bridge => 1
  | .odd k => 2*k+2
  | .even k => 2*k+3

def oddCount : Block → Nat
  | .odd _ => 1
  | _ => 0

def extra : Block → Nat
  | .bridge => 1
  | .odd k => 2*k
  | .even k => 2*k+3

def total (f : Block → Nat) : List Block → Nat
  | [] => 0
  | a::as => f a + total f as

theorem block_account (b : Block) : added b = 2*oddCount b + extra b := by
  cases b <;> simp [added, oddCount, extra] <;> omega

theorem total_account (bs : List Block) :
    total added bs = 2*total oddCount bs + total extra bs := by
  induction bs with
  | nil => simp [total]
  | cons b bs ih => simp only [total, block_account b, ih]; omega

theorem component_le_total (bs : List Block) (b : Block) (f : Block → Nat)
    (h : b ∈ bs) : f b ≤ total f bs := by
  induction bs with
  | nil => simp at h
  | cons a as ih =>
    simp only [List.mem_cons] at h
    rcases h with rfl | h
    · simp [total]
    · have h' := ih h
      simp only [total]
      omega

theorem small_witness_budget (bs : List Block)
    (hO : 8 ≤ total oddCount bs) (hV : 1 + total added bs ≤ 19) :
    (total oddCount bs = 8 ∨ total oddCount bs = 9) ∧ total extra bs ≤ 2 ∧
      (total oddCount bs = 9 → total extra bs = 0) := by
  have h := total_account bs
  constructor
  · omega
  constructor
  · omega
  · intro hn; omega

theorem small_block (b : Block) (h : extra b ≤ 2) :
    b = .bridge ∨ b = .odd 0 ∨ b = .odd 1 := by
  cases b with
  | bridge => simp
  | odd k =>
    simp [extra] at h
    have hk : k = 0 ∨ k = 1 := by omega
    rcases hk with rfl | rfl <;> simp
  | even k => simp [extra] at h

theorem small_witness_blocks (bs : List Block)
    (hO : 8 ≤ total oddCount bs) (hV : 1 + total added bs ≤ 19) :
    ∀ b ∈ bs, b = .bridge ∨ b = .odd 0 ∨ b = .odd 1 := by
  intro b hb
  have h := (small_witness_budget bs hO hV).2.1
  exact small_block b (Nat.le_trans (component_le_total bs b extra hb) h)

theorem zero_extra_triangle (b : Block) (h : extra b = 0) : b = .odd 0 := by
  cases b with
  | bridge => simp [extra] at h
  | odd k =>
    simp [extra] at h
    have hk : k = 0 := by omega
    simp [hk]
  | even k => simp [extra] at h

theorem nine_odd_all_triangles (bs : List Block)
    (hO : total oddCount bs = 9) (hV : 1 + total added bs ≤ 19) :
    ∀ b ∈ bs, b = .odd 0 := by
  intro b hb
  have h := total_account bs
  have he : total extra bs = 0 := by omega
  have hb' := component_le_total bs b extra hb
  exact zero_extra_triangle b (by omega)

def countBridge : Block → Nat
  | .bridge => 1
  | _ => 0

def countPentagon : Block → Nat
  | .odd 1 => 1
  | _ => 0

theorem block_extra_bound (b : Block) :
    countBridge b + 2*countPentagon b ≤ extra b := by
  cases b with
  | bridge => decide
  | odd k => cases k with
    | zero => decide
    | succ k => cases k <;> simp [countBridge, countPentagon, extra] <;> omega
  | even k => simp [countBridge, countPentagon, extra]

theorem total_extra_bound (bs : List Block) :
    total countBridge bs + 2*total countPentagon bs ≤ total extra bs := by
  induction bs with
  | nil => simp [total]
  | cons b bs ih =>
    have hb := block_extra_bound b
    simp only [total]
    omega

theorem small_witness_three_cases (bs : List Block)
    (hO : 8 ≤ total oddCount bs) (hV : 1 + total added bs ≤ 19) :
    (total countPentagon bs = 0 ∧ total countBridge bs ≤ 2) ∨
    (total countPentagon bs = 1 ∧ total countBridge bs = 0) := by
  have h := (small_witness_budget bs hO hV).2.1
  have h' := total_extra_bound bs
  omega

-- The actual finite grammar used by the independent state DP.  A state
-- has an upper bound on its realization cost; decreasing either cost is
-- safe for an exclusion search and never increases the vertex count.
inductive Tree where
  | vertex
  | fuse (a b : Tree)
  | edge (a : Tree)
  | tri (a b : Tree)
  | pent (a b c d : Tree)
  deriving Repr

def budget : Tree → Nat × Nat
  | .vertex => (0,0)
  | .fuse a b => ( (budget a).1 + (budget b).1, (budget a).2 + (budget b).2 )
  | .edge a => ((budget a).1, (budget a).2+1)
  | .tri a b => ((budget a).1+(budget b).1+1, (budget a).2+(budget b).2)
  | .pent a b c d => ((budget a).1+(budget b).1+(budget c).1+(budget d).1+1,
      (budget a).2+(budget b).2+(budget c).2+(budget d).2+2)

def vertices : Tree → Nat
  | .vertex => 1
  | .fuse a b => vertices a + vertices b - 1
  | .edge a => vertices a + 1
  | .tri a b => vertices a + vertices b + 1
  | .pent a b c d => vertices a + vertices b + vertices c + vertices d + 1

theorem vertices_budget (t : Tree) : vertices t = 1 + 2*(budget t).1 + (budget t).2 := by
  induction t with
  | vertex => rfl
  | fuse a b ha hb => simp only [vertices,budget]; omega
  | edge a ha => simp only [vertices,budget]; omega
  | tri a b ha hb => simp only [vertices,budget]; omega
  | pent a b c d ha hb hc hd => simp only [vertices,budget]; omega

-- Pareto dominance used when an actual direct summand was already
-- represented at a componentwise smaller budget.
def dominates (a b : Nat × Nat) : Prop := a.1 ≤ b.1 ∧ a.2 ≤ b.2

def plus (a b : Nat × Nat) : Nat × Nat := (a.1+b.1,a.2+b.2)

theorem dominance_add {a b c d : Nat × Nat} (h : dominates a b) (h' : dominates c d) :
    dominates (plus a c) (plus b d) := by
  rcases h with ⟨h1,h2⟩
  rcases h' with ⟨h3,h4⟩
  constructor <;> simp only [plus] <;> omega

theorem dominance_vertices {a b : Nat × Nat} (h : dominates a b) :
    1+2*a.1+a.2 ≤ 1+2*b.1+b.2 := by
  rcases h with ⟨h1,h2⟩; omega

def witnessBlocks : List Block := List.replicate 8 (.odd 0) ++ [.even 0]

theorem witness_count : total oddCount witnessBlocks = 8 ∧
    1 + total added witnessBlocks = 20 := by decide

#print axioms block_account
#print axioms total_account
#print axioms component_le_total
#print axioms small_witness_budget
#print axioms small_block
#print axioms small_witness_blocks
#print axioms zero_extra_triangle
#print axioms nine_odd_all_triangles
#print axioms block_extra_bound
#print axioms total_extra_bound
#print axioms small_witness_three_cases
#print axioms vertices_budget
#print axioms dominance_add
#print axioms dominance_vertices
#print axioms witness_count
end CactusBudget72
