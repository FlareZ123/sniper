import Std

set_option warningAsError true
namespace GraphTensor24

/-- Boolean occupation vectors; each position is a vertex. -/
def assignments : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (assignments n).flatMap fun s => [false::s, true::s]

theorem assignment_length (n : Nat) (s : List Bool) (h : s ∈ assignments n) :
    s.length = n := by
  induction n generalizing s with
  | zero => simp [assignments] at h; subst s; rfl
  | succ n ih =>
    simp [assignments, List.mem_flatMap] at h
    rcases h with ⟨t, ht, h | h⟩ <;> subst s <;> simp [ih t ht]

theorem assignments_complete (s : List Bool) : s ∈ assignments s.length := by
  induction s with
  | nil => simp [assignments]
  | cons b s ih =>
    cases b <;> simp [assignments, List.mem_flatMap, ih]

theorem assignments_nodup (n : Nat) : (assignments n).Nodup := by
  induction n with
  | zero => simp [assignments]
  | succ n ih =>
    -- Induct on the source list; two distinct tails give disjoint pairs.
    unfold assignments
    generalize he : assignments n = xs at ih
    clear he
    induction xs with
    | nil => simp
    | cons a xs step =>
      have hn : a ∉ xs := (List.nodup_cons.mp ih).1
      have hx := (List.nodup_cons.mp ih).2
      have hr := step hx
      simp only [List.flatMap_cons, List.cons_append, List.nil_append, List.nodup_cons]
      constructor
      · intro h
        exact hn (by simpa [List.mem_flatMap] using h)
      · constructor
        · intro h
          exact hn (by simpa [List.mem_flatMap] using h)
        · exact hr

abbrev Edge := Nat × Nat

/-- A graph with n labelled vertices is valid when endpoints are in range,
    there are no loops and each unordered edge is listed exactly once. -/
def Valid (n : Nat) (es : List Edge) : Prop :=
  es.Nodup ∧ ∀ e ∈ es, e.1 < e.2 ∧ e.2 < n

def occupied (s : List Bool) (i : Nat) : Bool := s[i]?.getD false

def allowed (s : List Bool) (e : Edge) : Bool := !(occupied s e.1 && occupied s e.2)

def independent (es : List Edge) (s : List Bool) : Bool := es.all (allowed s)

def vertexFactor (x : Nat) (b : Bool) : Nat := if b then x else 1

def edgeFactor (s : List Bool) (e : Edge) : Nat := if allowed s e then 1 else 0

def vertexProduct (x : Nat) (s : List Bool) : Nat := (s.map (vertexFactor x)).prod

def edgeProduct (es : List Edge) (s : List Bool) : Nat := (es.map (edgeFactor s)).prod

theorem vertexProduct_eq (x : Nat) (s : List Bool) :
    vertexProduct x s = x ^ s.count true := by
  induction s with
  | nil => simp [vertexProduct]
  | cons b s ih =>
    unfold vertexProduct at ih ⊢
    cases b <;> simp [vertexFactor, Nat.pow_succ, Nat.mul_comm, ih]

theorem edgeProduct_eq (es : List Edge) (s : List Bool) :
    edgeProduct es s = if independent es s then 1 else 0 := by
  induction es with
  | nil => simp [edgeProduct, independent]
  | cons e es ih =>
    change edgeFactor s e * edgeProduct es s =
      (if allowed s e && independent es s then 1 else 0)
    rw [ih]
    cases h : allowed s e <;> simp [edgeFactor, h]

/-- Exact evaluation of the graph's independence generating function. -/
def independenceEval (n : Nat) (es : List Edge) (x : Nat) : Nat :=
  (((assignments n).filter (independent es)).map fun s => x ^ s.count true).sum

def tensorEval (n : Nat) (f : List Bool → Nat) : Nat := ((assignments n).map f).sum

theorem filter_weight_eq {A : Type} (p : A → Bool) (f : A → Nat) (xs : List A) :
    ((xs.filter p).map f).sum = (xs.map fun a => if p a then f a else 0).sum := by
  induction xs with
  | nil => simp
  | cons a xs ih => cases h : p a <;> simp [h, ih]

/-- The factor graph with one vertex factor per position and one edge factor
    per actual graph edge computes exactly the independent-set polynomial
    at every natural-number evaluation point. -/
theorem graph_tensor_exact (n : Nat) (es : List Edge) (x : Nat) :
    independenceEval n es x = tensorEval n (fun s => vertexProduct x s * edgeProduct es s) := by
  unfold independenceEval tensorEval
  rw [filter_weight_eq]
  congr 1
  apply List.map_congr_left
  intro s _
  rw [vertexProduct_eq, edgeProduct_eq]
  cases independent es s <;> simp

/-- Summing weights over all full assignments can eliminate the first
    occupation bit before enumerating any remaining occupations. -/
theorem tensor_eliminate_head (n : Nat) (f : List Bool → Nat) :
    tensorEval (n+1) f = tensorEval n (fun s => f (false::s)+f (true::s)) := by
  unfold tensorEval
  simp only [assignments]
  generalize assignments n = xs
  induction xs with
  | nil => simp
  | cons a xs ih => simp [ih, Nat.add_assoc]

/-- Exact coefficient definition: the number of independent k-subsets of
    the labelled graph. No floating roots or rational-root restriction. -/
def coefficient (n : Nat) (es : List Edge) (k : Nat) : Nat :=
  (((assignments n).filter (independent es)).filter fun s => s.count true == k).length

/-- A coefficient can be computed by summing a 0/1 indicator on all
    occupation vectors, which is the coefficient-level interpretation of
    the weighted partition function. -/
theorem coefficient_indicator (n : Nat) (es : List Edge) (k : Nat) :
    coefficient n es k = tensorEval n (fun s => if independent es s && (s.count true == k) then 1 else 0) := by
  unfold coefficient tensorEval
  rw [List.filter_filter]
  generalize assignments n = xs
  have he : (fun a : List Bool => (a.count true == k) && independent es a) =
      (fun a => independent es a && (a.count true == k)) := by
    funext a
    exact Bool.and_comm _ _
  rw [he]
  induction xs with
  | nil => simp
  | cons a xs ih =>
    let p : List Bool → Bool := fun a => independent es a && (a.count true == k)
    change ((a::xs).filter p).length = ((a::xs).map fun s => if p s then 1 else 0).sum
    change (xs.filter p).length = (xs.map fun s => if p s then 1 else 0).sum at ih
    cases h : p a <;> simp [h, ih, Nat.add_comm]

#print axioms assignment_length
#print axioms assignments_complete
#print axioms assignments_nodup
#print axioms vertexProduct_eq
#print axioms edgeProduct_eq
#print axioms filter_weight_eq
#print axioms graph_tensor_exact
#print axioms tensor_eliminate_head
#print axioms coefficient_indicator
end GraphTensor24
