import Std

/-! Independent chronological formulation. A round is a list of undirected calls;
    pairwise disjoint endpoints give exactly the matching condition. Every update
    uses only the prior state's knowledge. The universal odd-order lower bound
    does not assume adjacency or maximal matchings. -/
namespace Gossip80
abbrev Vertex (n : Nat) := Fin n
abbrev Round (n : Nat) := List (Vertex n × Vertex n)
abbrev State (n : Nat) := Vertex n → List (Vertex n)

def endpoints (r : Round n) : List (Vertex n) := r.flatMap (fun e => [e.1,e.2])
def matching (r : Round n) : Prop := (endpoints r).Nodup
instance (r : Round n) : Decidable (matching r) := inferInstanceAs (Decidable (endpoints r).Nodup)

def caller (r : Round n) (v : Vertex n) : Option (Vertex n) :=
  match r with
  | [] => none
  | (a,b)::tail => if v = a then some b else if v = b then some a else caller tail v

def update (r : Round n) (K : State n) : State n := fun v =>
  match caller r v with
  | none => K v
  | some w => K v ++ K w

def run (s : List (Round n)) : State n := s.foldl (fun K r => update r K) (fun v => [v])
def complete (s : List (Round n)) : Prop := ∀ v w : Vertex n, w ∈ run s v

theorem endpoints_length (r : Round n) : (endpoints r).length = 2*r.length := by
  induction r with
  | nil => rfl
  | cons e r ih =>
    change (e.1 :: e.2 :: endpoints r).length = 2 * (e :: r).length
    simp [ih]
    omega

theorem caller_none (r : Round n) (v : Vertex n) (h : v ∉ endpoints r) : caller r v = none := by
  induction r with
  | nil => rfl
  | cons e r ih =>
    rcases e with ⟨a,b⟩
    change v ∉ a :: b :: endpoints r at h
    simp only [List.mem_cons, not_or] at h
    simp [caller,h.1,h.2.1,ih h.2.2]

theorem odd_idle (r : Round n) (hm : matching r) (ho : n % 2 = 1) : ∃ v, v ∉ endpoints r := by
  apply Classical.byContradiction
  intro h
  have sub : List.finRange n ⊆ endpoints r := by
    intro v _
    apply Classical.byContradiction
    intro hv
    exact h ⟨v,hv⟩
  have sub' : endpoints r ⊆ List.finRange n := by
    intro v _
    exact List.mem_finRange v
  have a := (List.nodup_finRange n).length_le_of_subset sub
  have b := hm.length_le_of_subset sub'
  simp only [List.length_finRange, endpoints_length] at a b
  omega

theorem step_bound (r : Round n) (K : State n) (B : Nat)
    (h : ∀ v, (K v).length ≤ B) (v : Vertex n) : (update r K v).length ≤ 2*B := by
  unfold update
  split
  · have := h v; omega
  · rename_i w _
    rw [List.length_append]
    have := h v
    have := h w
    omega

theorem fold_bound (s : List (Round n)) (K : State n) (B : Nat)
    (h : ∀ v, (K v).length ≤ B) (v : Vertex n) :
    ((s.foldl (fun K r => update r K) K) v).length ≤ 2^s.length * B := by
  induction s generalizing K B with
  | nil => simpa using h v
  | cons r s ih =>
    simp only [List.foldl_cons, List.length_cons]
    calc
      _ ≤ 2^s.length * (2*B) := ih (update r K) (2*B) (step_bound r K B h)
      _ = 2^(s.length+1)*B := by rw [Nat.pow_succ, Nat.mul_assoc]

theorem run_bound (s : List (Round n)) (v : Vertex n) : (run s v).length ≤ 2^s.length := by
  have h := fold_bound s (fun v => [v]) 1 (by intro w; simp) v
  simpa [run] using h

theorem complete_lower (s : List (Round n)) (h : complete s) (v : Vertex n) :
    n ≤ (run s v).length := by
  have sub : List.finRange n ⊆ run s v := fun w _ => h v w
  simpa using (List.nodup_finRange n).length_le_of_subset sub

theorem run_append_round (s : List (Round n)) (r : Round n) : run (s++[r]) = update r (run s) := by
  simp [run,List.foldl_append]

-- Strong universal lower bound: for positive-length gossip on odd n,
-- n is at most 2^(number of rounds minus one).
theorem odd_last_bound (s : List (Round n)) (ho : n % 2 = 1)
    (hm : ∀ r ∈ s, matching r) (hc : complete s) (hs : s ≠ []) : n ≤ 2^(s.length-1) := by
  cases hrev : s.reverse with
  | nil =>
    have hh : s = [] := by simpa using congrArg List.reverse hrev
    exact False.elim (hs hh)
  | cons r tail =>
    have hs' : s = tail.reverse ++ [r] := by
      simpa [List.reverse_cons] using congrArg List.reverse hrev
    have hmr := hm r (by rw [hs']; simp)
    obtain ⟨v,hv⟩ := odd_idle r hmr ho
    have heq : run s v = run tail.reverse v := by rw [hs',run_append_round]; simp [update,caller_none r v hv]
    have hlow := complete_lower s hc v
    rw [heq] at hlow
    have hup := run_bound tail.reverse v
    have hlen : s.length-1 = tail.reverse.length := by rw [hs']; simp
    rw [hlen]
    omega

-- The literal C5 square C5 adjacency, coordinates encoded by x+5*y.
def torusAdj (u v : Fin 25) : Prop :=
  (u.val / 5 = v.val / 5 ∧ ((u.val % 5 + 1) % 5 = v.val % 5 ∨ (v.val % 5 + 1) % 5 = u.val % 5)) ∨
  (u.val % 5 = v.val % 5 ∧ ((u.val / 5 + 1) % 5 = v.val / 5 ∨ (v.val / 5 + 1) % 5 = u.val / 5))
instance (u v : Fin 25) : Decidable (torusAdj u v) := by unfold torusAdj; infer_instance

-- A concrete coordinate bijection and the literal Cartesian-product adjacency.
abbrev Cell := Fin 5 × Fin 5
def encode (c : Cell) : Fin 25 := ⟨c.1.val + 5*c.2.val, by
  have := c.1.isLt
  have := c.2.isLt
  omega⟩
def decode (v : Fin 25) : Cell := (⟨v.val % 5, by omega⟩, ⟨v.val / 5, by have := v.isLt; omega⟩)
theorem encode_decode (v : Fin 25) : encode (decode v) = v := by
  apply Fin.ext
  simp [encode, decode]
  omega
theorem decode_encode (c : Cell) : decode (encode c) = c := by
  apply Prod.ext <;> apply Fin.ext <;> simp [encode, decode]
  · have := c.1.isLt; omega

def cellEdge (c d : Cell) : Prop :=
  (c.1 = d.1 ∧ (c.2+1=d.2 ∨ d.2+1=c.2)) ∨
  (c.2 = d.2 ∧ (c.1+1=d.1 ∨ d.1+1=c.1))
theorem torus_literal (u v : Fin 25) : torusAdj u v ↔ cellEdge (decode u) (decode v) := by
  simp only [torusAdj, cellEdge, decode, Fin.ext_iff, Fin.val_add, Fin.val_one]
  exact or_comm

def legal (r : Round 25) : Prop := matching r ∧ ∀ e ∈ r, torusAdj e.1 e.2

def schedule69 : List (Round 25) := [
[(0,1),(2,7),(3,4),(5,10),(6,11),(8,13),(9,14),(12,17),(15,16),(18,23),(19,24),(20,21)],
[(0,4),(1,6),(3,8),(5,9),(7,12),(10,11),(13,14),(15,20),(16,21),(17,22),(18,19),(23,24)],
[(0,5),(1,21),(2,22),(3,23),(4,9),(10,15),(11,16),(12,17),(13,18),(14,19)],
[(0,20),(1,2),(3,4),(5,10),(6,11),(7,8),(9,14),(12,13),(15,19),(16,17),(21,22),(23,24)],
[(0,4),(1,6),(2,3),(5,9),(8,13),(10,15),(11,12),(14,19),(17,18),(20,24),(22,23)],
[(0,1),(3,4),(5,6),(7,12),(8,9),(10,11),(13,14),(15,16),(17,22),(18,19),(20,21),(23,24)]]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem schedule69_legal : ∀ r ∈ schedule69, legal r := by
  have H : schedule69.all (fun r => decide (matching r) && r.all (fun e => decide (torusAdj e.1 e.2))) = true := by decide
  intro r hr
  have h := List.all_eq_true.mp H r hr
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1, fun e he => of_decide_eq_true (List.all_eq_true.mp h.2 e he)⟩

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem schedule69_complete : complete schedule69 := by
  have h : (List.finRange 25).all (fun v => (List.finRange 25).all (fun w => decide (w ∈ run schedule69 v))) = true := by decide
  intro v w
  exact of_decide_eq_true (List.all_eq_true.mp (List.all_eq_true.mp h v (List.mem_finRange v)) w (List.mem_finRange w))

theorem schedule69_calls : (schedule69.map List.length).sum = 69 := by decide

theorem six_lower (s : List (Round 25)) (hm : ∀ r ∈ s, legal r) (hc : complete s) : 6 ≤ s.length := by
  have hs : s ≠ [] := by
    intro h
    subst s
    have h' := hc (0 : Fin 25) (1 : Fin 25)
    simp [run] at h'
  have H := odd_last_bound s (by decide) (fun r hr => (hm r hr).1) hc hs
  apply Classical.byContradiction
  intro h
  have hlen : s.length - 1 ≤ 4 := by omega
  have hpow : 2^(s.length-1) ≤ 16 := Nat.pow_le_pow_right (by decide) hlen
  omega

theorem exact_six_with_69_calls :
    (∃ s : List (Round 25), (∀ r ∈ s, legal r) ∧ complete s ∧ s.length = 6 ∧ (s.map List.length).sum = 69) ∧
    (∀ s : List (Round 25), (∀ r ∈ s, legal r) → complete s → 6 ≤ s.length) :=
    ⟨⟨schedule69,schedule69_legal,schedule69_complete,rfl,schedule69_calls⟩,six_lower⟩
#print axioms encode_decode
#print axioms decode_encode
#print axioms torus_literal
#print axioms odd_last_bound
#print axioms schedule69_legal
#print axioms schedule69_complete
#print axioms exact_six_with_69_calls
end Gossip80
