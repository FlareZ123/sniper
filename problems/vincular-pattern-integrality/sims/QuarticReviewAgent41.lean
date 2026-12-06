import Std.Tactic

/-! Independent Agent41 Lean core for Agent39's exact quartic obstruction.
The table theorem permits all 16 pairs, not just the eight active edges.
The flow lemma checks the doubled span is even for arbitrary nonnegative counts.
No finite search bound on table entries or word length is assumed. -/
namespace A41QuarticReview

abbrev Bits := Fin 4 → Bool
abbrev Tables := Fin 4 → Fin 4 → Bool → Bool → Nat

def b (x : Bool) : Nat := if x then 1 else 0

def neq (x y : Bool) : Nat := b (x != y)
def eqb (x y : Bool) : Nat := b (x == y)

def doubleK (x y : Bits) : Nat :=
  neq (x 0) (y 0) + neq (x 0) (y 1) + neq (x 1) (y 0) + eqb (x 1) (y 1) +
  neq (x 2) (y 2) + neq (x 2) (y 3) + neq (x 3) (y 2) + eqb (x 3) (y 3)

def eval (M : Tables) (x y : Bits) : Nat :=
  M 0 0 (x 0) (y 0) +
  M 0 1 (x 0) (y 1) +
  M 0 2 (x 0) (y 2) +
  M 0 3 (x 0) (y 3) +
  M 1 0 (x 1) (y 0) +
  M 1 1 (x 1) (y 1) +
  M 1 2 (x 1) (y 2) +
  M 1 3 (x 1) (y 3) +
  M 2 0 (x 2) (y 0) +
  M 2 1 (x 2) (y 1) +
  M 2 2 (x 2) (y 2) +
  M 2 3 (x 2) (y 3) +
  M 3 0 (x 3) (y 0) +
  M 3 1 (x 3) (y 1) +
  M 3 2 (x 3) (y 2) +
  M 3 3 (x 3) (y 3)

def const (x : Bool) : Bits := fun _ => x

def one (i : Fin 4) : Bits := fun j => j == i


def active (i j : Fin 4) : Bool := (i==0 || i==1) == (j==0 || j==1)
def diag (i j : Fin 4) : Bool := ((i==1) && (j==1)) || ((i==3) && (j==3))
def off (i j : Fin 4) : Bool := active i j && !(diag i j)

-- A sparse certificate: only 24 bit assignments are required.
structure Checks (M : Tables) : Prop where
  ff : 2 * eval M (const false) (const false) = doubleK (const false) (const false)
  ft : 2 * eval M (const false) (const true) = doubleK (const false) (const true)
  tf : 2 * eval M (const true) (const false) = doubleK (const true) (const false)
  tt : 2 * eval M (const true) (const true) = doubleK (const true) (const true)
  xf : ∀ i : Fin 4, 2 * eval M (one i) (const false) = doubleK (one i) (const false)
  fx : ∀ j : Fin 4, 2 * eval M (const false) (one j) = doubleK (const false) (one j)
  xy : ∀ i j : Fin 4, active i j = true → 2 * eval M (one i) (one j) = doubleK (one i) (one j)
  xt : ∀ i : Fin 4, i.val < 2 → 2 * eval M (one i) (const true) = doubleK (one i) (const true)
  tx : ∀ j : Fin 4, j.val < 2 → 2 * eval M (const true) (one j) = doubleK (const true) (one j)

def mass (M : Tables) (i j : Fin 4) : Nat :=
  M i j false false + M i j false true + M i j true false + M i j true true

set_option linter.unusedSimpArgs false

def row (M : Tables) (i : Fin 4) (x : Bool) : Nat :=
  M i 0 x false + M i 0 x true + M i 1 x false + M i 1 x true + M i 2 x false + M i 2 x true + M i 3 x false + M i 3 x true

def col (M : Tables) (j : Fin 4) (y : Bool) : Nat :=
  M 0 j false y + M 0 j true y + M 1 j false y + M 1 j true y + M 2 j false y + M 2 j true y + M 3 j false y + M 3 j true y

private theorem fin4_cases (i : Fin 4) : i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by
  have := i.isLt
  omega

private theorem rect (M : Tables) (i j : Fin 4) :
  eval M (const false) (const false) + eval M (one i) (one j) +
    M i j false true + M i j true false =
  eval M (one i) (const false) + eval M (const false) (one j) +
    M i j false false + M i j true true := by
  rcases fin4_cases i with rfl | rfl | rfl | rfl <;>
    rcases fin4_cases j with rfl | rfl | rfl | rfl <;>
    simp [eval, const, one] <;> omega

private theorem all_mass (M : Tables) :
  eval M (const false) (const false) + eval M (const false) (const true) +
  eval M (const true) (const false) + eval M (const true) (const true) =
  mass M 0 0 + mass M 0 1 + mass M 0 2 + mass M 0 3 +
  mass M 1 0 + mass M 1 1 + mass M 1 2 + mass M 1 3 +
  mass M 2 0 + mass M 2 1 + mass M 2 2 + mass M 2 3 +
  mass M 3 0 + mass M 3 1 + mass M 3 2 + mass M 3 3 := by
  simp [eval, mass, const]
  omega

private theorem row_flip (M : Tables) (i : Fin 4) :
  eval M (const false) (const false) + eval M (const false) (const true) + row M i true =
  eval M (one i) (const false) + eval M (one i) (const true) + row M i false := by
  rcases fin4_cases i with rfl | rfl | rfl | rfl <;> simp [eval,row,const,one] <;> omega

private theorem col_flip (M : Tables) (j : Fin 4) :
  eval M (const false) (const false) + eval M (const true) (const false) + col M j true =
  eval M (const false) (one j) + eval M (const true) (one j) + col M j false := by
  rcases fin4_cases j with rfl | rfl | rfl | rfl <;> simp [eval,col,const,one] <;> omega


-- The exact mixed difference on each of the eight active edges.
private theorem mixed (M : Tables) (h : Checks M) (i j : Fin 4)
    (ha : active i j = true) :
  M i j false false + M i j true true + b (off i j) =
  M i j false true + M i j true false + b (diag i j) := by
  have h00 := h.ff
  have h10 := h.xf i
  have h01 := h.fx j
  have h11 := h.xy i j ha
  have hr := rect M i j
  clear h
  rcases fin4_cases i with rfl | rfl | rfl | rfl <;>
    rcases fin4_cases j with rfl | rfl | rfl | rfl <;>
    simp [doubleK, neq, eqb, b, const, one, off, diag, active] at h00 h10 h01 h11 ha ⊢ <;> omega

private theorem mass_sum (M : Tables) (h : Checks M) :
  mass M 0 0 + mass M 0 1 + mass M 0 2 + mass M 0 3 +
  mass M 1 0 + mass M 1 1 + mass M 1 2 + mass M 1 3 +
  mass M 2 0 + mass M 2 1 + mass M 2 2 + mass M 2 3 +
  mass M 3 0 + mass M 3 1 + mass M 3 2 + mass M 3 3 = 8 := by
  have h00 := h.ff
  have h01 := h.ft
  have h10 := h.tf
  have h11 := h.tt
  simp [doubleK, neq, eqb, b, const] at h00 h01 h10 h11
  have hr := all_mass M
  clear h
  omega

private theorem mass_ge (M : Tables) (h : Checks M) (i j : Fin 4)
    (ha : active i j = true) : 1 ≤ mass M i j := by
  have hd := mixed M h i j ha
  clear h
  rcases fin4_cases i with rfl | rfl | rfl | rfl <;>
    rcases fin4_cases j with rfl | rfl | rfl | rfl <;>
    simp [mass, off, active, diag, b] at ha hd ⊢ <;> omega

private theorem mass_exact (M : Tables) (h : Checks M) (i j : Fin 4) :
    mass M i j = b (active i j) := by
  have m00 := mass_ge M h 0 0 (by decide)
  have m01 := mass_ge M h 0 1 (by decide)
  have m10 := mass_ge M h 1 0 (by decide)
  have m11 := mass_ge M h 1 1 (by decide)
  have m22 := mass_ge M h 2 2 (by decide)
  have m23 := mass_ge M h 2 3 (by decide)
  have m32 := mass_ge M h 3 2 (by decide)
  have m33 := mass_ge M h 3 3 (by decide)
  have hs := mass_sum M h
  clear h
  rcases fin4_cases i with rfl | rfl | rfl | rfl <;>
    rcases fin4_cases j with rfl | rfl | rfl | rfl <;>
    simp [active,b] <;> omega

private theorem row_bal (M : Tables) (h : Checks M) (i : Fin 4) (hi : i.val < 2) : row M i false = row M i true := by
  have h00 := h.ff
  have h01 := h.ft
  have h10 := h.xf i
  have h11 := h.xt i hi
  have hr := row_flip M i
  clear h
  rcases fin4_cases i with rfl | rfl | rfl | rfl <;>
    simp [doubleK, neq, eqb, b, const, one] at h00 h01 h10 h11 <;> omega

private theorem col_bal (M : Tables) (h : Checks M) (j : Fin 4) (hj : j.val < 2) : col M j false = col M j true := by
  have h00 := h.ff
  have h01 := h.fx j
  have h10 := h.tf
  have h11 := h.tx j hj
  have hr := col_flip M j
  clear h
  rcases fin4_cases j with rfl | rfl | rfl | rfl <;>
    simp [doubleK, neq, eqb, b, const, one] at h00 h01 h10 h11 <;> omega

private theorem nonedge_zero (M : Tables) (h : Checks M) (i j : Fin 4)
    (ha : active i j = false) : M i j false false = 0 ∧ M i j false true = 0 ∧ M i j true false = 0 ∧ M i j true true = 0 := by
  have hh := mass_exact M h i j
  clear h
  simp [mass, ha, b] at hh
  omega

-- Use the mass and mixed-difference constraints on just the first square.
-- All cross-square tables are zero.  The integer contradiction is a parity
-- obstruction, not enumeration up to an assumed entry bound.
theorem no_integer_tables_sparse (M : Tables)
    (h : Checks M) : False := by
  have e00 := mass_exact M h 0 0
  have e01 := mass_exact M h 0 1
  have e10 := mass_exact M h 1 0
  have e11 := mass_exact M h 1 1
  have d00 := mixed M h 0 0 (by decide)
  have d01 := mixed M h 0 1 (by decide)
  have d10 := mixed M h 1 0 (by decide)
  have d11 := mixed M h 1 1 (by decide)
  have u02 := nonedge_zero M h 0 2 (by decide)
  have u03 := nonedge_zero M h 0 3 (by decide)
  have u12 := nonedge_zero M h 1 2 (by decide)
  have u13 := nonedge_zero M h 1 3 (by decide)
  have u20 := nonedge_zero M h 2 0 (by decide)
  have u21 := nonedge_zero M h 2 1 (by decide)
  have u30 := nonedge_zero M h 3 0 (by decide)
  have u31 := nonedge_zero M h 3 1 (by decide)
  have r0 := row_bal M h 0 (by decide)
  have r1 := row_bal M h 1 (by decide)
  have c0 := col_bal M h 0 (by decide)
  have c1 := col_bal M h 1 (by decide)
  clear h
  simp [mass,b,active] at e00 e01 e10 e11
  simp [off,diag,active,b] at d00 d01 d10 d11
  simp [row] at r0 r1
  simp [col] at c0 c1
  omega

-- In particular the full table representation is impossible.
theorem no_integer_tables (M : Tables)
    (h : ∀ x y, 2 * eval M x y = doubleK x y) : False := by
  apply no_integer_tables_sparse M
  exact ⟨h _ _, h _ _, h _ _, h _ _, fun i => h _ _, fun j => h _ _,
    fun i j _ => h _ _, fun i _ => h _ _, fun j _ => h _ _⟩

/- Literal count parity.  A count pair stores the number of zero and one bits. -/
structure CountPair where
  zero : Nat
  one : Nat

def CountPair.total (a : CountPair) : Nat := a.zero + a.one

def miss (a b : CountPair) : Nat := a.zero*b.one + a.one*b.zero
def agree (a b : CountPair) : Nat := a.zero*b.zero + a.one*b.one

def component (a b c d : CountPair) : Nat := miss a c + miss a d + miss b c + agree b d

private theorem miss_id (a b : CountPair) :
    miss a b + 2*(a.one*b.one) = a.one*b.total + a.total*b.one := by
  simp [miss, CountPair.total, Nat.mul_add, Nat.add_mul]
  omega

private theorem agree_miss (a b : CountPair) :
    agree a b + miss a b = a.total*b.total := by
  simp [agree, miss, CountPair.total, Nat.mul_add, Nat.add_mul]
  omega

private theorem component_mod (a b c d : CountPair) (h1 : a.total = b.total)
    (h2 : c.total = d.total) : component a b c d % 2 = (a.total*c.total) % 2 := by
  have m1 := miss_id a c
  have m2 := miss_id a d
  have m3 := miss_id b c
  have m4 := miss_id b d
  have m5 := agree_miss b d
  rw [← h1] at m3 m4 m5
  rw [← h2] at m2 m4 m5
  unfold component
  omega

def doubledCounts (x y : Fin 4 → CountPair) : Nat :=
  component (x 0) (x 1) (y 0) (y 1) + component (x 2) (x 3) (y 2) (y 3)

theorem balanced_counts_even (x y : Fin 4 → CountPair)
    (hx : ∀ i, (x i).total = (x 0).total)
    (hy : ∀ i, (y i).total = (y 0).total) : doubledCounts x y % 2 = 0 := by
  have a := component_mod (x 0) (x 1) (y 0) (y 1) (hx 1).symm (hy 1).symm
  have b := component_mod (x 2) (x 3) (y 2) (y 3) ((hx 2).trans (hx 3).symm) ((hy 2).trans (hy 3).symm)
  rw [hx 2, hy 2] at b
  unfold doubledCounts
  omega

/-! Seven-category figure-eight paths.  Vertices 0,...,6.  Edge numbering
    0:0->1, 1:1->2, 2:2->3, 3:3->0,
    4:0->4, 5:4->5, 6:5->6, 7:6->0.
    The shortest paths are unique here; the table below is the exact path rule
    of the reviewed manuscript (including the empty paths). -/
abbrev Vertex := Fin 7
abbrev Edge := Fin 8

def path (u v : Vertex) : List Edge :=
  match u.val, v.val with
  | 0, 1 => [0]
  | 0, 2 => [0, 1]
  | 0, 3 => [0, 1, 2]
  | 0, 4 => [4]
  | 0, 5 => [4, 5]
  | 0, 6 => [4, 5, 6]
  | 1, 0 => [1, 2, 3]
  | 1, 2 => [1]
  | 1, 3 => [1, 2]
  | 1, 4 => [1, 2, 3, 4]
  | 1, 5 => [1, 2, 3, 4, 5]
  | 1, 6 => [1, 2, 3, 4, 5, 6]
  | 2, 0 => [2, 3]
  | 2, 1 => [2, 3, 0]
  | 2, 3 => [2]
  | 2, 4 => [2, 3, 4]
  | 2, 5 => [2, 3, 4, 5]
  | 2, 6 => [2, 3, 4, 5, 6]
  | 3, 0 => [3]
  | 3, 1 => [3, 0]
  | 3, 2 => [3, 0, 1]
  | 3, 4 => [3, 4]
  | 3, 5 => [3, 4, 5]
  | 3, 6 => [3, 4, 5, 6]
  | 4, 0 => [5, 6, 7]
  | 4, 1 => [5, 6, 7, 0]
  | 4, 2 => [5, 6, 7, 0, 1]
  | 4, 3 => [5, 6, 7, 0, 1, 2]
  | 4, 5 => [5]
  | 4, 6 => [5, 6]
  | 5, 0 => [6, 7]
  | 5, 1 => [6, 7, 0]
  | 5, 2 => [6, 7, 0, 1]
  | 5, 3 => [6, 7, 0, 1, 2]
  | 5, 4 => [6, 7, 4]
  | 5, 6 => [6]
  | 6, 0 => [7]
  | 6, 1 => [7, 0]
  | 6, 2 => [7, 0, 1]
  | 6, 3 => [7, 0, 1, 2]
  | 6, 4 => [7, 4]
  | 6, 5 => [7, 4, 5]
  | _, _ => []

-- The internal vertex numbered k+1 has the indicated unique incoming edge.
def intVertex (k : Fin 6) : Vertex := ⟨k.val+1, by omega⟩
def intIn (k : Fin 6) : Edge := ⟨if k.val<3 then k.val else k.val+1, by split <;> omega⟩
def intOut (k : Fin 6) : Edge := ⟨(intIn k).val+1, by simp [intIn]; split <;> omega⟩
def indicator (u v : Vertex) : Nat := if u=v then 1 else 0

-- The path identity is checked for all 7*7*6 triples by kernel reduction.
theorem path_balance : ∀ (u v : Vertex) (k : Fin 6),
    (path u v).count (intIn k) + indicator u (intVertex k) =
    (path u v).count (intOut k) + indicator v (intVertex k) := by decide

abbrev Flow := Edge → Bool → Nat

def flowTotal (F : Flow) (e : Edge) : Nat := F e false + F e true

def contribution (u v : Vertex) (b : Bool) : Flow := fun e c => if b=c then (path u v).count e else 0

private theorem contribution_total (u v : Vertex) (b : Bool) (e : Edge) :
    flowTotal (contribution u v b) e = (path u v).count e := by
  cases b <;> simp [flowTotal, contribution]

def walkFlow (u : Vertex) : List (Bool × Vertex) → Flow
  | [] => fun _ _ => 0
  | (b,v)::rest => fun e c => contribution u v b e c + walkFlow v rest e c

def walkEnd (u : Vertex) : List (Bool × Vertex) → Vertex
  | [] => u
  | (_,v)::rest => walkEnd v rest

-- Arbitrary word length, arbitrary bit labels; no bounded search.
theorem walk_balance (u : Vertex) (steps : List (Bool × Vertex)) (k : Fin 6) :
    flowTotal (walkFlow u steps) (intIn k) + indicator u (intVertex k) =
    flowTotal (walkFlow u steps) (intOut k) + indicator (walkEnd u steps) (intVertex k) := by
  induction steps generalizing u with
  | nil => simp [walkFlow, walkEnd, flowTotal]
  | cons step rest ih =>
    rcases step with ⟨b,v⟩
    have hp := path_balance u v k
    have hi := ih v
    have p1 := contribution_total u v b (intIn k)
    have p2 := contribution_total u v b (intOut k)
    simp [walkFlow, walkEnd, flowTotal] at *
    omega

private theorem zero_internal (k : Fin 6) : indicator 0 (intVertex k) = 0 := by
  unfold indicator intVertex
  split
  next h => have := congrArg Fin.val h; simp at this
  next => rfl

def leftCounts (F : Flow) (i : Fin 4) : CountPair :=
  let e : Edge := ⟨i.val, by omega⟩
  ⟨F e false,F e true⟩
def rightCounts (F : Flow) (i : Fin 4) : CountPair :=
  let e : Edge := ⟨i.val+4, by omega⟩
  ⟨F e false,F e true⟩

-- Closed walks at the root give equal traversal totals on all four edges of
-- each cycle.  The two cycle totals need not be equal to one another.
theorem closed_walk_even (steps : List (Bool × Vertex))
    (h : walkEnd 0 steps = 0) :
    doubledCounts (leftCounts (walkFlow 0 steps)) (rightCounts (walkFlow 0 steps)) % 2 = 0 := by
  have w0 := walk_balance 0 steps 0
  have w1 := walk_balance 0 steps 1
  have w2 := walk_balance 0 steps 2
  have w3 := walk_balance 0 steps 3
  have w4 := walk_balance 0 steps 4
  have w5 := walk_balance 0 steps 5
  rw [h] at w0 w1 w2 w3 w4 w5
  simp [zero_internal] at w0 w1 w2 w3 w4 w5
  change flowTotal (walkFlow 0 steps) 0 = flowTotal (walkFlow 0 steps) 1 at w0
  change flowTotal (walkFlow 0 steps) 1 = flowTotal (walkFlow 0 steps) 2 at w1
  change flowTotal (walkFlow 0 steps) 2 = flowTotal (walkFlow 0 steps) 3 at w2
  change flowTotal (walkFlow 0 steps) 4 = flowTotal (walkFlow 0 steps) 5 at w3
  change flowTotal (walkFlow 0 steps) 5 = flowTotal (walkFlow 0 steps) 6 at w4
  change flowTotal (walkFlow 0 steps) 6 = flowTotal (walkFlow 0 steps) 7 at w5
  apply balanced_counts_even
  · intro i
    have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by
      have := i.isLt
      omega
    rcases hi with rfl | rfl | rfl | rfl
    · rfl
    · exact w0.symm
    · exact (w0.trans w1).symm
    · exact (w0.trans (w1.trans w2)).symm
  · intro i
    have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 := by
      have := i.isLt
      omega
    rcases hi with rfl | rfl | rfl | rfl
    · rfl
    · exact w3.symm
    · exact (w3.trans w4).symm
    · exact (w3.trans (w4.trans w5)).symm


/-! Literal rank-word realization.  The six anchors are precisely the first
six letters of the span, and the remaining nonempty suffix is X.  Category
number is the number of anchors below the letter.  The bit of each transition
is the comparison of the source with its immediately preceding letter. -/
structure Anchors where
  a0 : Nat
  a1 : Nat
  a2 : Nat
  a3 : Nat
  a4 : Nat
  a5 : Nat

def Anchors.increasing (p : Anchors) : Prop :=
  p.a0 < p.a1 ∧ p.a1 < p.a2 ∧ p.a2 < p.a3 ∧ p.a3 < p.a4 ∧ p.a4 < p.a5

instance (p : Anchors) : Decidable p.increasing := by
  unfold Anchors.increasing
  infer_instance

def category (p : Anchors) (z : Nat) : Vertex :=
  ⟨(if p.a0 < z then 1 else 0) + (if p.a1 < z then 1 else 0) +
   (if p.a2 < z then 1 else 0) + (if p.a3 < z then 1 else 0) +
   (if p.a4 < z then 1 else 0) + (if p.a5 < z then 1 else 0), by
    have hb (a : Nat) : (if a < z then 1 else 0) ≤ 1 := by split <;> omega
    have h0 := hb p.a0; have h1 := hb p.a1; have h2 := hb p.a2
    have h3 := hb p.a3; have h4 := hb p.a4; have h5 := hb p.a5
    omega⟩

-- The strict root condition in the manuscript is literal (<, not ≤).
theorem category_root (p : Anchors) (z : Nat) (hp : p.increasing) (hz : z < p.a0) :
    category p z = 0 := by
  rcases hp with ⟨h0,h1,h2,h3,h4⟩
  have hn0 : ¬ p.a0 < z := by omega
  have hn1 : ¬ p.a1 < z := by omega
  have hn2 : ¬ p.a2 < z := by omega
  have hn3 : ¬ p.a3 < z := by omega
  have hn4 : ¬ p.a4 < z := by omega
  have hn5 : ¬ p.a5 < z := by omega
  apply Fin.ext
  simp [category, hn0, hn1, hn2, hn3, hn4, hn5]

def stepsOf (p : Anchors) (prev cur : Nat) : List Nat → List (Bool × Vertex)
  | [] => []
  | nxt::rest => (decide (prev > cur), category p nxt)::stepsOf p cur nxt rest

def lastLetter (cur : Nat) : List Nat → Nat
  | [] => cur
  | nxt::rest => lastLetter nxt rest

theorem steps_end (p : Anchors) (prev cur : Nat) (rest : List Nat) :
    walkEnd (category p cur) (stepsOf p prev cur rest) = category p (lastLetter cur rest) := by
  induction rest generalizing prev cur with
  | nil => rfl
  | cons nxt rest ih => simpa [stepsOf, walkEnd, lastLetter] using ih cur nxt

def span2Core (p : Anchors) (first : Nat) (rest : List Nat) : Nat :=
  let F := walkFlow (category p first) (stepsOf p p.a5 first rest)
  doubledCounts (leftCounts F) (rightCounts F)

-- This definition agrees with the doubled span of the manuscript on every
-- distinct-rank word; it is total, including short and ineligible words.
def literalSpan2 : List Nat → Nat
  | a0::a1::a2::a3::a4::a5::first::next::tail =>
    let p : Anchors := ⟨a0,a1,a2,a3,a4,a5⟩
    if p.increasing ∧ first < a0 ∧ lastLetter first (next::tail) < a0 then
      span2Core p first (next::tail)
    else 0
  | _ => 0

theorem span2Core_even (p : Anchors) (first : Nat) (rest : List Nat)
    (hp : p.increasing) (hfirst : first < p.a0)
    (hlast : lastLetter first rest < p.a0) : span2Core p first rest % 2 = 0 := by
  have hstart := category_root p first hp hfirst
  have hend := category_root p (lastLetter first rest) hp hlast
  have h := steps_end p p.a5 first rest
  rw [hstart, hend] at h
  unfold span2Core
  rw [hstart]
  exact closed_walk_even _ h

-- All natural-rank words, not only permutations of a bounded size.
theorem literal_span_even (w : List Nat) : literalSpan2 w % 2 = 0 := by
  unfold literalSpan2
  split
  next a0 a1 a2 a3 a4 a5 first next tail =>
    dsimp
    split
    next h => exact span2Core_even _ _ _ h.1 h.2.1 h.2.2
    next => rfl
  next => rfl

-- A nonnegative integer span exists literally (rather than only a congruence).
theorem literal_span_integer (w : List Nat) : ∃ n : Nat, literalSpan2 w = 2*n := by
  have h := literal_span_even w
  exact ⟨literalSpan2 w / 2, by omega⟩

end A41QuarticReview

#print axioms A41QuarticReview.no_integer_tables
#print axioms A41QuarticReview.no_integer_tables_sparse
#print axioms A41QuarticReview.balanced_counts_even
#print axioms A41QuarticReview.path_balance
#print axioms A41QuarticReview.walk_balance
#print axioms A41QuarticReview.closed_walk_even
#print axioms A41QuarticReview.category_root
#print axioms A41QuarticReview.steps_end
#print axioms A41QuarticReview.literal_span_integer
