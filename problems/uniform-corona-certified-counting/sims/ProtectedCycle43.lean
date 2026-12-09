import Std

namespace ProtectedCycle43

def count : List Bool → Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + count bs

def pathOK : List Bool → Prop
  | [] => True
  | [_] => True
  | a :: b :: bs => (a = false ∨ b = false) ∧ pathOK (b :: bs)

def alternating : Bool → List Bool → Prop
  | _, [] => True
  | b, c :: cs => c = b ∧ alternating (!b) cs

-- Each independent subset of a path uses at most ceiling(length/2) vertices.
theorem path_bound (s : List Bool) (h : pathOK s) : 2 * count s ≤ s.length + 1 := by
  match s with
  | [] => simp [count]
  | [a] => cases a <;> simp [count]
  | a :: b :: t =>
    have ht : pathOK t := by
      cases t with
      | nil => trivial
      | cons c cs => exact h.2.2
    have ih := path_bound t ht
    have hpair := h.1
    cases a <;> cases b <;> simp_all [count, List.length_cons] <;> omega
termination_by s.length

-- Odd paths have exactly one maximum independent set: alternating from true.
theorem odd_max_unique (s : List Bool) (h : pathOK s)
    (heq : 2 * count s = s.length + 1) : alternating true s := by
  match s with
  | [] => simp [count] at heq
  | [a] => cases a <;> simp_all [count, alternating]
  | a :: b :: t =>
    have ht : pathOK t := by
      cases t with
      | nil => trivial
      | cons c cs => exact h.2.2
    have hb := path_bound t ht
    have hp := h.1
    cases a <;> cases b
    · simp [count, List.length_cons] at heq; omega
    · have hteq : 2 * count t = t.length + 1 := by
        simp [count, List.length_cons] at heq; omega
      have ih := odd_max_unique t ht hteq
      cases t with
      | nil => simp [count] at hteq
      | cons c cs =>
        have hc : c = false := by simpa [pathOK] using h.2.1
        have hc' : c = true := ih.1
        simp_all
    · have hteq : 2 * count t = t.length + 1 := by
        simp [count, List.length_cons] at heq; omega
      have ih := odd_max_unique t ht hteq
      simp [alternating, ih]
    · simp at hp
termination_by s.length

-- Removing the first bit leaves a valid path.
theorem tail_path (a : Bool) (s : List Bool) (h : pathOK (a :: s)) : pathOK s := by
  cases s with
  | nil => trivial
  | cons b bs => exact h.2

-- Removing the last bit leaves a valid path.
theorem prefix_path (s : List Bool) (a : Bool) (h : pathOK (s ++ [a])) : pathOK s := by
  match s with
  | [] => trivial
  | [_] => trivial
  | b :: c :: t =>
    have h' : pathOK (c :: t ++ [a]) := h.2
    exact ⟨h.1, prefix_path (c :: t) a h'⟩
termination_by s.length

theorem count_append (s t : List Bool) : count (s ++ t) = count s + count t := by
  induction s with
  | nil => simp [count]
  | cons a as ih => simp [count, ih, Nat.add_assoc]

-- If a path of odd length has an omitted vertex of its unique optimum parity,
-- its count is at least one below the maximum.
theorem odd_path_loss (s : List Bool) (m : Nat) (h : pathOK s)
    (hlen : s.length + 1 = 2*m) (hn : ¬ alternating true s) : count s + 1 ≤ m := by
  have hb := path_bound s h
  by_cases ht : count s + 1 ≤ m
  · exact ht
  · have heq : 2 * count s = s.length + 1 := by omega
    exact False.elim (hn (odd_max_unique s h heq))

-- A cycle with maximum count on 2k vertices has one of the two alternating parities.
-- We present it as a first bit, middle list, and last bit, with the cyclic closing condition.
theorem cycle_max_unique (a b : Bool) (s : List Bool) (k : Nat)
    (h : pathOK (a :: (s ++ [b]))) (hc : a = false ∨ b = false)
    (hlen : s.length + 2 = 2*k) (hcount : count (a :: (s ++ [b])) = k) :
    (a = false ∧ alternating true (s ++ [b])) ∨
    (b = false ∧ alternating true (a :: s)) := by
  cases a with
  | false =>
    have h' := tail_path false (s ++ [b]) h
    have heq : 2*count (s ++ [b]) = (s ++ [b]).length + 1 := by
      simp [count] at hcount
      simp; omega
    exact Or.inl ⟨rfl, odd_max_unique _ h' heq⟩
  | true =>
    have hb : b = false := by simpa using hc
    subst b
    have h' := prefix_path (true :: s) false h
    have heq : 2*count (true :: s) = (true :: s).length + 1 := by
      rw [show (true :: (s ++ [false])) = (true :: s) ++ [false] from rfl, count_append] at hcount
      simp [count] at hcount
      simp [count]; omega
    have halt := odd_max_unique _ h' heq
    exact Or.inr ⟨rfl, halt⟩

-- With a selected bonus, removing its two false-neighbor cut vertices leaves
-- two odd paths. Omitting a true port in each costs at least two cycle vertices.
theorem two_protected_arcs (s t : List Bool) (m : Nat)
    (hs : pathOK s) (ht : pathOK t)
    (ls : s.length + 1 = 2*m) (lt : t.length + 1 = 2*m)
    (ns : ¬ alternating true s) (nt : ¬ alternating true t) :
    count s + count t + 1 < 2*m := by
  have h1 := odd_path_loss s m hs ls ns
  have h2 := odd_path_loss t m ht lt nt
  omega

-- The block upper-bound and equality argument uses only this integer inequality.
theorem exact_score (base full extra alpha : Nat)
    (hfull : full ≤ alpha) (hscore : extra ≤ base + full)
    (hattain : base + alpha ≤ extra) : full = alpha ∧ extra = base + alpha := by omega

#print axioms path_bound
#print axioms odd_max_unique
#print axioms odd_path_loss
#print axioms cycle_max_unique
#print axioms two_protected_arcs
#print axioms exact_score

end ProtectedCycle43

namespace TwoPortCap43

def edges : List (Nat × Nat) := [(0,9),(0,14),(0,19),(1,2),(1,3),(1,20),(2,19),(3,15),(4,16),(4,17),(4,18),(5,8),(5,19),(5,21),(6,7),(6,11),(6,18),(7,11),(7,13),(8,10),(8,20),(9,14),(9,16),(10,20),(10,21),(11,13),(12,13),(12,15),(12,18),(14,21),(15,17),(16,17)]
def edge (u v : Nat) : Bool := edges.any fun (a,b) => (a == u && b == v) || (a == v && b == u)
def degree (v : Nat) : Nat := (edges.filter fun (a,b) => a == v || b == v).length
def cliques : List (List Nat) := [[2,19],[1,3],[5,21],[12,15],[6,18],[0,9,14],[4,16,17],[7,11,13],[8,10,20]]
def transversals : List (List Nat) → List Nat
| [] => [0]
| c :: cs => c.flatMap fun v => (transversals cs).map fun m => 2^v + m
def independent (m : Nat) : Bool := edges.all fun (u,v) => !(m.testBit u && m.testBit v)
def witness : Nat := 2663250

theorem shape : edges.length = 32 ∧ (List.range 22).all (fun v => degree v == (if v == 2 || v == 3 then 2 else 3)) = true := by decide

theorem partition : (List.range 22).all (fun v => (cliques.flatten.filter (· == v)).length == 1) = true ∧ cliques.flatten.length = 22 := by decide

theorem cliqueCheck : cliques.all (fun c => c.all (fun u => c.all (fun v => u == v || edge u v))) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem unique : (transversals cliques).filter independent = [witness] := by decide

theorem witnessCheck : independent witness = true ∧ ((List.range 22).filter witness.testBit).length = 9 ∧ witness.testBit 2 = false ∧ witness.testBit 3 = false := by decide

-- A connected union of these explicit cycles covers every edge.
def cycles : List (List Nat) := [[14,21,5,19,0],[8,10,21,5],[8,20,10],[2,1,20,10,21,5,19],[4,16,17],[9,16,17,15,3,1,20,10,21,5,19,0],[12,18,4,17,15],[7,11,6],[7,13,11],[12,13,11,6,18],[9,14,0]]
def pairs : List Nat → List (Nat × Nat)
| a :: b :: t => (a,b) :: pairs (b::t)
| _ => []
def cycleEdges (c : List Nat) : List (Nat × Nat) := pairs (c ++ c.take 1)
def cyclePairs := cycles.flatMap cycleEdges

theorem cycleCheck : cycles.all (fun c => c.length >= 3 && c.eraseDups.length == c.length) = true ∧ cyclePairs.all (fun (u,v) => edge u v) = true ∧ edges.all (fun (u,v) => cyclePairs.any (fun (a,b) => (a == u && b == v) || (a == v && b == u))) = true := by decide

#print axioms shape
#print axioms partition
#print axioms cliqueCheck
#print axioms unique
#print axioms witnessCheck
#print axioms cycleCheck

end TwoPortCap43
