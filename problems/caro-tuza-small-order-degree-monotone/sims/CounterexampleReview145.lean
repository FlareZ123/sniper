import Std
set_option warningAsError true
namespace CaroTuza145
abbrev Vertex := Fin 24
-- The block label and its size are separate; two pairs of blocks have equal size.
def blocks : Array Nat := #[0,0,1,1,1,2,2,2,3,3,3,3,3,4,4,4,4,4,5,5,5,5,5,5]
def block (v : Vertex) : Nat := blocks[v.val]!
def pairs : List (Nat × Nat) := [(5,13),(6,18),(7,19),(14,20),(15,21),(16,22),(17,23)]
def missing (u v : Vertex) : Bool := pairs.contains (u.val,v.val) || pairs.contains (v.val,u.val)
def adjacent (u v : Vertex) : Bool := block u != block v && !missing u v
def degree (v : Vertex) : Nat := ((List.finRange 24).filter (fun w => adjacent v w)).length
def edges : Nat := ((List.finRange 24).map (fun v => ((List.finRange 24).filter (fun w => decide (v.val < w.val) && adjacent v w)).length)).sum
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem graph_data : (∀ v : Vertex, adjacent v v = false) ∧ (∀ u v : Vertex, adjacent u v = adjacent v u) ∧ (∀ v : Vertex, degree v = 22 - block v ∧ block v ≤ 5) ∧ edges = 227 := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem adjacent_degree_strict : ∀ u v : Vertex, adjacent u v = true → degree u ≠ degree v := by decide

def rising : List Vertex → Prop
  | [] => True
  | [_] => True
  | u :: v :: vs => adjacent u v = true ∧ degree u ≤ degree v ∧ rising (v :: vs)
def falling : List Vertex → Prop
  | [] => True
  | [_] => True
  | u :: v :: vs => adjacent u v = true ∧ degree v ≤ degree u ∧ falling (v :: vs)

theorem degree_bounds (v : Vertex) : 17 ≤ degree v ∧ degree v ≤ 22 := by
  obtain ⟨h, hb⟩ := graph_data.2.2.1 v
  omega

theorem rising_bound (u : Vertex) (xs : List Vertex) (h : rising (u :: xs)) : degree u + xs.length ≤ 22 := by
  induction xs generalizing u with
  | nil => simpa using (degree_bounds u).2
  | cons v vs ih =>
    simp only [rising] at h
    have H := ih v h.2.2
    have hne := adjacent_degree_strict u v h.1
    have hle := h.2.1
    simp only [List.length_cons]
    omega

theorem falling_bound (u : Vertex) (xs : List Vertex) (h : falling (u :: xs)) : 17 + xs.length ≤ degree u := by
  induction xs generalizing u with
  | nil => simpa using (degree_bounds u).1
  | cons v vs ih =>
    simp only [falling] at h
    have H := ih v h.2.2
    have hne := adjacent_degree_strict u v h.1
    have hle := h.2.1
    simp only [List.length_cons]
    omega

theorem all_mono_walks (xs : List Vertex) (h : rising xs ∨ falling xs) : xs.length ≤ 6 := by
  cases xs with
  | nil => simp
  | cons u us =>
    have hb := degree_bounds u
    rcases h with hr | hf
    · have hh := rising_bound u us hr
      simp only [List.length_cons]
      omega
    · have hh := falling_bound u us hf
      simp only [List.length_cons]
      omega

def choose2 (n : Nat) : Nat := n*(n-1)/2

theorem literal_partitions (a b c d e f : Nat)
    (ha : 1 ≤ a) (hab : a < b) (hbc : b < c) (hcd : c < d)
    (hde : d < e) (hef : e < f) (hs : a+b+c+d+e+f=24) :
    (a=1 ∧ b=2 ∧ c=3 ∧ d=5 ∧ e=6 ∧ f=7) ∨
    (a=1 ∧ b=2 ∧ c=3 ∧ d=4 ∧ e=6 ∧ f=8) ∨
    (a=1 ∧ b=2 ∧ c=3 ∧ d=4 ∧ e=5 ∧ f=9) := by omega

theorem universal_benchmark (a b c d e f : Nat)
    (ha : 1 ≤ a) (hab : a < b) (hbc : b < c) (hcd : c < d)
    (hde : d < e) (hef : e < f) (hs : a+b+c+d+e+f=24) :
    50 ≤ choose2 a + choose2 b + choose2 c + choose2 d + choose2 e + choose2 f := by
  rcases literal_partitions a b c d e f ha hab hbc hcd hde hef hs with h | h | h <;>
    obtain ⟨rfl,rfl,rfl,rfl,rfl,rfl⟩ := h <;> decide

theorem benchmark_attained : choose2 1 + choose2 2 + choose2 3 + choose2 5 + choose2 6 + choose2 7 = 50 := by decide

-- All admissible strictly positive part sizes (in increasing order) are covered by the quantifiers.
def CompletePartBenchmark (bound : Nat) : Prop :=
  ∀ a b c d e f : Nat, 1 ≤ a → a < b → b < c → c < d → d < e → e < f → a+b+c+d+e+f=24 →
    24*23/2 - (choose2 a + choose2 b + choose2 c + choose2 d + choose2 e + choose2 f) ≤ bound

theorem counterexample : CompletePartBenchmark 226 ∧ edges > 226 ∧
    (∀ v : Vertex, adjacent v v = false) ∧ (∀ u v : Vertex, adjacent u v = adjacent v u) ∧
    (∀ xs : List Vertex, rising xs ∨ falling xs → xs.length ≤ 6) := by
  refine ⟨?_, ?_, graph_data.1, graph_data.2.1, all_mono_walks⟩
  · intro a b c d e f ha hab hbc hcd hde hef hs
    have hb := universal_benchmark a b c d e f ha hab hbc hcd hde hef hs
    omega
  · rw [graph_data.2.2.2]
    decide

#print axioms graph_data
#print axioms adjacent_degree_strict
#print axioms all_mono_walks
#print axioms literal_partitions
#print axioms universal_benchmark
#print axioms benchmark_attained
#print axioms counterexample
end CaroTuza145
