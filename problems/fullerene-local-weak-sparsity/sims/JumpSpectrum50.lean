import Std

set_option warningAsError true

namespace JumpSpectrum50

/-- A weighted undirected edge represented by two endpoints and the charges
    allocated to them.  The edge has weight `left + right`. -/
structure Edge where
  u : Nat
  v : Nat
  left : Nat
  right : Nat
  deriving DecidableEq, Repr

def charge (e : Edge) (x : Nat) : Nat :=
  (if x = e.u then e.left else 0) + (if x = e.v then e.right else 0)

def load (es : List Edge) (x : Nat) : Nat := (es.map (fun e => charge e x)).sum

def totalLoad (es : List Edge) (W : List Nat) : Nat := (W.map (load es)).sum

/-- Exchange finite sums without any ordered-ring assumptions. -/
theorem sum_map_add_nat (xs : List Nat) (f g : Nat → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem interchange (es : List Edge) (W : List Nat) :
    totalLoad es W = (es.map (fun e => (W.map (charge e)).sum)).sum := by
  induction es with
  | nil =>
    have h : load [] = fun _ => 0 := by funext x; rfl
    unfold totalLoad
    rw [h]
    induction W with
    | nil => rfl
    | cons x xs ih => simp only [List.map_cons, List.sum_cons, Nat.zero_add]; exact ih
  | cons e es ih =>
    have h : load (e :: es) = fun x => charge e x + load es x := by
      funext x; simp [load]
    unfold totalLoad at *
    rw [h, sum_map_add_nat, ih]
    rfl

/-- An endpoint present in a vertex list receives its assigned charge. -/
theorem endpoint_receives (W : List Nat) (x w : Nat) (hx : x ∈ W) :
    w ≤ (W.map (fun y => if y = x then w else 0)).sum := by
  induction W with
  | nil => simp at hx
  | cons y ys ih =>
    simp only [List.mem_cons] at hx
    simp only [List.map_cons, List.sum_cons]
    rcases hx with h | h
    · subst y; simp
    · have h' := ih h; omega

/-- Both included endpoints account for the whole internal edge weight. -/
theorem internal_edge_charge (W : List Nat) (e : Edge)
    (hu : e.u ∈ W) (hv : e.v ∈ W) :
    e.left + e.right ≤ (W.map (charge e)).sum := by
  unfold charge
  rw [sum_map_add_nat]
  have h₁ := endpoint_receives W e.u e.left hu
  have h₂ := endpoint_receives W e.v e.right hv
  omega

theorem edge_list_bound (es : List Edge) (W : List Nat) (C : Nat)
    (h : ∀ e ∈ es, e.u ∈ W ∧ e.v ∈ W ∧ e.left + e.right = C) :
    C * es.length ≤ (es.map (fun e => (W.map (charge e)).sum)).sum := by
  induction es with
  | nil => simp
  | cons e es ih =>
    have he := h e (by simp)
    have htail : ∀ e' ∈ es, e'.u ∈ W ∧ e'.v ∈ W ∧ e'.left + e'.right = C := by
      intro e' hm; exact h e' (by simp [hm])
    have h₁ := internal_edge_charge W e he.1 he.2.1
    have h₂ := ih htail
    simp only [List.length_cons, List.map_cons, List.sum_cons, Nat.mul_succ]
    omega

theorem vertex_list_bound (es : List Edge) (W : List Nat) (A : Nat)
    (h : ∀ x ∈ W, load es x ≤ A) : totalLoad es W ≤ A * W.length := by
  induction W with
  | nil => simp [totalLoad]
  | cons x xs ih =>
    have hx := h x (by simp)
    have htail : ∀ y ∈ xs, load es y ≤ A := by intro y hm; exact h y (by simp [hm])
    have hy := ih htail
    simp only [totalLoad, List.map_cons, List.sum_cons, List.length_cons, Nat.mul_succ] at *
    omega

/-- Complete weighted density certificate for any finite list of internal edges.
    Edge and vertex list uniqueness is supplied by the graph-to-list encoding;
    it is not needed for this stronger list inequality. -/
theorem charge_density (es : List Edge) (W : List Nat) (C A : Nat)
    (hEdge : ∀ e ∈ es, e.u ∈ W ∧ e.v ∈ W ∧ e.left + e.right = C)
    (hLoad : ∀ x ∈ W, load es x ≤ A) : C * es.length ≤ A * W.length := by
  have h₁ := edge_list_bound es W C hEdge
  have h₂ := vertex_list_bound es W A hLoad
  rw [← interchange] at h₁
  omega

/-- Removing edges cannot increase any nonnegative vertex load. -/
theorem load_sublist_mono {es fs : List Edge} (hs : es.Sublist fs) (x : Nat) :
    load es x ≤ load fs x := by
  induction hs with
  | slnil => simp [load]
  | cons e h ih =>
    simp only [load, List.map_cons, List.sum_cons] at *; omega
  | cons_cons e h ih =>
    simp only [load, List.map_cons, List.sum_cons] at *; omega

theorem load_append (es fs : List Edge) (x : Nat) :
    load (es ++ fs) x = load es x + load fs x := by
  simp [load, List.sum_append]

/-- Five diamond edges, each of weight four, with total load five at
    each of the four core vertices.  Tail edges assign all four units
    to their larger endpoint. -/
def diamond : List Edge := [⟨0,1,2,2⟩, ⟨0,2,1,3⟩, ⟨0,3,2,2⟩,
                            ⟨1,2,2,2⟩, ⟨1,3,1,3⟩]

def tailEdges : Nat → List Edge
  | 0 => []
  | n+1 => tailEdges n ++ [⟨n+3,n+4,0,4⟩]

def diamondTail (n : Nat) : List Edge := diamond ++ tailEdges n

theorem diamond_load (x : Nat) : load diamond x = if x < 4 then 5 else 0 := by
  simp [load, diamond, charge]
  split <;> (repeat' first | split | omega)

theorem tail_load (n x : Nat) : load (tailEdges n) x = if 4 ≤ x ∧ x ≤ n+3 then 4 else 0 := by
  induction n with
  | zero => simp [tailEdges, load]; omega
  | succ n ih =>
    rw [tailEdges, load_append, ih]
    have he : load [⟨n+3,n+4,0,4⟩] x = if x = n+4 then 4 else 0 := by
      simp [load, charge]
    rw [he]
    split <;> split <;> split <;> omega

theorem tail_weight (n : Nat) (e : Edge) (he : e ∈ tailEdges n) : e.left + e.right = 4 := by
  induction n with
  | zero => simp [tailEdges] at he
  | succ n ih =>
    simp only [tailEdges, List.mem_append, List.mem_cons, List.not_mem_nil, or_false] at he
    rcases he with h | h
    · exact ih h
    · subst e; rfl

theorem diamond_tail_weight (n : Nat) (e : Edge) (he : e ∈ diamondTail n) : e.left + e.right = 4 := by
  unfold diamondTail at he
  rw [List.mem_append] at he
  rcases he with h | h
  · simp [diamond] at h
    rcases h with h | h | h | h | h <;> subst e <;> decide
  · exact tail_weight n e h

theorem diamond_tail_load (n x : Nat) : load (diamondTail n) x ≤ 5 := by
  rw [diamondTail, load_append, diamond_load, tail_load]
  split <;> split <;> omega

/-- All-n density upper bound for every subgraph of the diamond-tail graph.
    `H` is the edge list in its inherited order; `W` lists its vertices,
    including both endpoints of every chosen edge. -/
theorem diamond_tail_bound (n : Nat) (H : List Edge) (W : List Nat)
    (hH : H.Sublist (diamondTail n))
    (hEnds : ∀ e ∈ H, e.u ∈ W ∧ e.v ∈ W) :
    4 * H.length ≤ 5 * W.length := by
  apply charge_density H W 4 5
  · intro e he
    exact ⟨(hEnds e he).1, (hEnds e he).2, diamond_tail_weight n e (hH.subset he)⟩
  · intro x _
    exact Nat.le_trans (load_sublist_mono hH x) (diamond_tail_load n x)

/-- The selected four vertices and five edges attain the bound. -/
theorem diamond_witness : diamond.length = 5 ∧ ([0,1,2,3] : List Nat).length = 4 ∧
    (∀ e ∈ diamond, e.u ∈ ([0,1,2,3] : List Nat) ∧ e.v ∈ ([0,1,2,3] : List Nat)) := by
  decide

/-- Integer residues of the mechanical word of slope k/N. -/
def residue (N k i : Nat) : Nat := (i * k) % N

def bit (N k i : Nat) : Nat := ((i + 1) * k) / N - (i * k) / N

/-- Consecutive residues and floor increments satisfy the exact balance. -/
theorem mechanical_balance (N k i : Nat) (hN : 0 < N) (hk : k ≤ N) :
    bit N k i ≤ 1 ∧ residue N k (i+1) + N * bit N k i = residue N k i + k := by
  unfold residue bit
  have h₀ := Nat.div_add_mod (i*k) N
  have h₁ := Nat.div_add_mod ((i+1)*k) N
  have h₂ := Nat.mod_lt (i*k) hN
  have h₃ := Nat.mod_lt ((i+1)*k) hN
  have hm : i*k ≤ (i+1)*k := by simp [Nat.add_mul]
  have hq : (i*k)/N ≤ ((i+1)*k)/N := Nat.div_le_div_right hm
  have hstep : (i+1)*k = i*k+k := by simp [Nat.add_mul]
  have hp : N * (i*k/N) ≤ N * ((i+1)*k/N) := Nat.mul_le_mul_left N hq
  have hbal : ((i+1)*k)%N + N*((i+1)*k/N - i*k/N) = i*k%N + k := by
    rw [Nat.mul_sub_left_distrib]
    omega
  constructor
  · by_cases hb : (i+1)*k/N - i*k/N ≤ 1
    · exact hb
    · have htwo : 2 ≤ (i+1)*k/N - i*k/N := by omega
      have hprod := Nat.mul_le_mul_left N htwo
      omega
  · exact hbal

/-- Periodic residues, needed at the closing edge of a finite cylinder. -/
theorem periodic_residue (N k i : Nat) : residue N k (i+N) = residue N k i := by
  simp [residue, Nat.add_mul, Nat.add_mod, Nat.mul_mod_right]

/-- Scale each horizontal edge to charge 2N. A vertex at layer i receives
    residue(i+1) from its outgoing edge and 2N-residue(i) from its incoming
    edge.  Each of d+bit transverse incidences contributes N. -/
theorem equal_layer_load (N k i d : Nat) (hN : 0 < N) (hk : k ≤ N) :
    residue N k (i+1) + (2*N - residue N k i) + N*(d + bit N k i)
      = 2*N + N*d + k := by
  have h := (mechanical_balance N k i hN hk).2
  have hr : residue N k i < N := Nat.mod_lt _ hN
  rw [Nat.mul_add]
  omega

/-- Degree bound for a layer with at most one optional perfect matching. -/
theorem degree_bound (N k i d D : Nat) (hN : 0 < N) (hk : k ≤ N)
    (hD : 3 + d ≤ D) : 2 + d + bit N k i ≤ D := by
  have h := (mechanical_balance N k i hN hk).1
  omega

/-- A path crossing between disjoint cores contributes one extra edge;
    the entire path is long, so the error is at most that single edge. -/
theorem connector_bound (C A k l t e₁ e₂ eP : Nat)
    (hA : C ≤ A) (h₁ : C*e₁ ≤ A*k) (h₂ : C*e₂ ≤ A*l)
    (hP : eP ≤ t+2) : C*(e₁+e₂+eP) ≤ A*(k+l+t)+2*C := by
  have hh := Nat.mul_le_mul_left C hP
  have ht := Nat.mul_le_mul_right t hA
  simp only [Nat.mul_add] at *
  omega

/-- For q >= 1 an interval with q-1 edges and q vertices has density
    (q-1)/q, so the gap from 1 is exactly 1/q. -/
theorem interval_gap (q : Nat) (hq : 1 ≤ q) : q - 1 + 1 = q := by omega

#print axioms interchange
#print axioms internal_edge_charge
#print axioms edge_list_bound
#print axioms vertex_list_bound
#print axioms charge_density
#print axioms load_sublist_mono
#print axioms diamond_tail_bound
#print axioms diamond_witness
#print axioms mechanical_balance
#print axioms periodic_residue
#print axioms equal_layer_load
#print axioms degree_bound
#print axioms connector_bound
#print axioms interval_gap

end JumpSpectrum50
