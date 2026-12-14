import Std
set_option warningAsError true
set_option maxRecDepth 10000
set_option maxHeartbeats 0
namespace Rank3PathBridge53

-- A path is an ordered four-vertex list.  The edge relation is symmetric;
-- its weakly monotone orientations represent one unoriented path.
structure Quad where
  a : Nat
  b : Nat
  c : Nat
  d : Nat
  deriving DecidableEq, Repr

def Quad.rev (p : Quad) : Quad := ⟨p.d,p.c,p.b,p.a⟩
def distinct (p : Quad) : Prop :=
  p.a ≠ p.b ∧ p.a ≠ p.c ∧ p.a ≠ p.d ∧
  p.b ≠ p.c ∧ p.b ≠ p.d ∧ p.c ≠ p.d

def chain (E : Nat → Nat → Bool) (p : Quad) : Prop :=
  E p.a p.b = true ∧ E p.b p.c = true ∧ E p.c p.d = true

def inc (g : Nat → Nat) (p : Quad) : Prop :=
  g p.a ≤ g p.b ∧ g p.b ≤ g p.c ∧ g p.c ≤ g p.d

def allEq (g : Nat → Nat) (p : Quad) : Prop :=
  g p.a = g p.b ∧ g p.b = g p.c ∧ g p.c = g p.d

def selected (g : Nat → Nat) (p : Quad) : Prop :=
  inc g p ∧ (g p.a < g p.d ∨ p.a < p.d)

def valid (E : Nat → Nat → Bool) (g : Nat → Nat) (p : Quad) : Prop :=
  distinct p ∧ chain E p ∧ (inc g p ∨ inc g p.rev)

def counted (E : Nat → Nat → Bool) (g : Nat → Nat) (p : Quad) : Prop :=
  distinct p ∧ chain E p ∧ selected g p

theorem rev_involution (p : Quad) : p.rev.rev = p := by cases p; rfl

theorem distinct_rev (p : Quad) : distinct p.rev ↔ distinct p := by
  cases p
  simp only [Quad.rev, distinct]
  omega

theorem chain_rev (E : Nat → Nat → Bool) (hs : ∀ a b, E a b = E b a)
    (p : Quad) : chain E p.rev ↔ chain E p := by
  constructor
  · intro h
    rcases h with ⟨h1,h2,h3⟩
    exact ⟨(hs p.a p.b).trans h3,(hs p.b p.c).trans h2,(hs p.c p.d).trans h1⟩
  · intro h
    rcases h with ⟨h1,h2,h3⟩
    exact ⟨(hs p.d p.c).trans h3,(hs p.c p.b).trans h2,(hs p.b p.a).trans h1⟩

theorem both_increasing_iff_all_equal (g : Nat → Nat) (p : Quad) :
    inc g p ∧ inc g p.rev ↔ allEq g p := by
  simp only [inc, allEq, Quad.rev]
  omega

theorem orientation_exact (g : Nat → Nat) (p : Quad) (hd : distinct p) :
    (inc g p ∨ inc g p.rev) ↔
    ((selected g p ∧ ¬ selected g p.rev) ∨ (selected g p.rev ∧ ¬ selected g p)) := by
  simp only [distinct, inc, selected, Quad.rev] at *
  omega

theorem counted_exactly_one (E : Nat → Nat → Bool) (g : Nat → Nat)
    (hs : ∀ a b, E a b = E b a) (p : Quad) :
    valid E g p ↔
    ((counted E g p ∧ ¬ counted E g p.rev) ∨
     (counted E g p.rev ∧ ¬ counted E g p)) := by
  unfold valid counted
  rw [distinct_rev, chain_rev E hs]
  constructor
  · rintro ⟨hd,hc,hi⟩
    rcases (orientation_exact g p hd).mp hi with h|h
    · exact Or.inl ⟨⟨hd,hc,h.1⟩,fun h' => h.2 h'.2.2⟩
    · exact Or.inr ⟨⟨hd,hc,h.1⟩,fun h' => h.2 h'.2.2⟩
  · rintro (⟨⟨hd,hc,h⟩,_⟩|⟨⟨hd,hc,h⟩,_⟩)
    · exact ⟨hd,hc,Or.inl h.1⟩
    · exact ⟨hd,hc,Or.inr h.1⟩

-- A middle-edge extension is determined by the two other endpoints.
-- When middle labels differ, both sets are disjoint automatically.
theorem strict_middle_distinct (g : Nat → Nat) (p : Quad)
    (hab : p.a ≠ p.b) (hbc : p.b ≠ p.c) (hcd : p.c ≠ p.d)
    (hlo : g p.a ≤ g p.b) (hm : g p.b < g p.c) (hhi : g p.c ≤ g p.d) :
    distinct p := by
  unfold distinct
  have hac : p.a ≠ p.c := by intro h; rw [h] at hlo; omega
  have had : p.a ≠ p.d := by intro h; rw [h] at hlo; omega
  have hbd : p.b ≠ p.d := by intro h; rw [← h] at hhi; omega
  exact ⟨hab,hac,had,hbc,hbd,hcd⟩

theorem equal_middle_distinct_iff (p : Quad)
    (hab : p.a ≠ p.b) (hac : p.a ≠ p.c) (hbc : p.b ≠ p.c)
    (hbd : p.b ≠ p.d) (hcd : p.c ≠ p.d) :
    distinct p ↔ p.a ≠ p.d := by
  unfold distinct
  simp [hab,hac,hbc,hbd,hcd]

-- Finite graph constructor. Part labels and the explicit internal edges
-- determine adjacency, not an externally supplied degree sequence.
def part (A B v : Nat) : Nat := if v < A then 0 else if v < A+B then 1 else 2

def adj (A B : Nat) (added : List (Nat × Nat)) (v w : Nat) : Bool :=
  v != w && (part A B v != part A B w || added.any (fun e =>
    (e.1 == v && e.2 == w) || (e.1 == w && e.2 == v)))

theorem adj_symm (A B : Nat) (added : List (Nat × Nat)) (v w : Nat) :
    adj A B added v w = adj A B added w v := by
  unfold adj
  rw [show (v != w) = (w != v) from bne_comm,
    show (part A B v != part A B w) = (part A B w != part A B v) from bne_comm]
  congr 2
  congr 1
  funext e
  rw [Bool.or_comm]

theorem adj_irrefl (A B : Nat) (added : List (Nat × Nat)) (v : Nat) :
    adj A B added v v = false := by simp [adj]

def deg (n : Nat) (E : Nat → Nat → Bool) (v : Nat) : Nat :=
  (List.range n).countP (E v)

def tally {α : Type} (f : α → Nat) : List α → Nat
  | [] => 0
  | x :: xs => f x + tally f xs

def vertices : Nat → List Nat
  | 0 => []
  | n+1 => n :: vertices n

theorem vertices_mem (n v : Nat) : v ∈ vertices n ↔ v < n := by
  induction n with
  | zero => simp [vertices]
  | succ n ih => simp only [vertices,List.mem_cons,ih]; omega

theorem vertices_nodup (n : Nat) : (vertices n).Nodup := by
  induction n with
  | zero => simp [vertices]
  | succ n ih => simp [vertices, List.nodup_cons, vertices_mem, ih]

def graphCounts (A B C : Nat) (added : List (Nat × Nat)) : Nat × Nat × Nat :=
  let n := A+B+C
  let E := adj A B added
  let vs := vertices n
  let V := vs.map (fun v => (v, tally (fun w => if E v w then 1 else 0) vs))
  let edges := tally (fun a => tally (fun b => if a.1 < b.1 && E a.1 b.1 then 1 else 0) V) V
  let ties := tally (fun a => tally (fun b => if a.1 < b.1 && E a.1 b.1 && a.2 == b.2 then 1 else 0) V) V
  let paths := tally (fun a => tally (fun b =>
    if E a.1 b.1 && a.2 ≤ b.2 then tally (fun c =>
      if c.1 != a.1 && E b.1 c.1 && b.2 ≤ c.2 then tally (fun d =>
        if d.1 != a.1 && d.1 != b.1 && E c.1 d.1 && c.2 ≤ d.2 &&
          (a.2 < d.2 || a.1 < d.1) then 1 else 0) V else 0) V else 0) V) V
  (edges,paths,ties)

def star : List (Nat × Nat) := [(0,1),(1,2)]
def sharpnessEdges : List (Nat × Nat) := [(9,10),(10,11),(12,13),(13,14)]

-- Concrete, fully explicit adjacency evaluation.
theorem sharpness_literal : graphCounts 4 5 8 sharpnessEdges = (96,80,0) := by decide

theorem canonical_six_literal :
    graphCounts 5 6 7 star = (109,84,0) ∧
    graphCounts 5 6 8 star = (120,96,0) ∧
    graphCounts 5 7 8 star = (133,112,0) ∧
    graphCounts 6 7 8 star = (148,112,0) ∧
    graphCounts 6 7 9 star = (161,126,0) ∧
    graphCounts 6 8 9 star = (176,144,0) := by decide

#print axioms adj_symm
#print axioms adj_irrefl
#print axioms vertices_mem
#print axioms vertices_nodup
#print axioms rev_involution
#print axioms both_increasing_iff_all_equal
#print axioms counted_exactly_one
#print axioms strict_middle_distinct
#print axioms equal_middle_distinct_iff
#print axioms sharpness_literal
#print axioms canonical_six_literal
end Rank3PathBridge53
