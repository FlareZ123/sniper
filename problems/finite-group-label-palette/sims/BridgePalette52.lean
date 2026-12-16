import Std

namespace Agent52

abbrev Edge := Nat × Nat

def incidence (v : Nat) (e : Edge) : Nat :=
  (if v = e.1 then 1 else 0) + (if v = e.2 then 1 else 0)

def degree (edges : List Edge) (v : Nat) : Nat :=
  (edges.map (incidence v)).sum

def cross (s : Nat → Bool) (e : Edge) : Nat :=
  if s e.1 != s e.2 then 1 else 0

def inside (s : Nat → Bool) (e : Edge) : Nat :=
  if s e.1 && s e.2 then 1 else 0

-- A finite vertex list, with every endpoint occurring exactly once.
def complete (vertices : List Nat) (edges : List Edge) : Prop :=
  vertices.Nodup ∧ ∀ e ∈ edges, e.1 ∈ vertices ∧ e.2 ∈ vertices

private theorem sum_map_add (l : List Nat) (f g : Nat → Nat) :
    (l.map (fun v => f v + g v)).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih]; omega

private theorem indicator_sum (l : List Nat) (v : Nat) (h : l.Nodup) :
    (l.map (fun w => if w = v then 1 else 0)).sum = if v ∈ l then 1 else 0 := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have h' := List.nodup_cons.mp h
    simp only [List.map_cons, List.sum_cons, List.mem_cons, ih h'.2]
    by_cases av : a = v
    · subst v; simp [h'.1]
    · have va : v ≠ a := Ne.symm av
      simp [av,va]

private theorem incidence_sum (vertices : List Nat) (s : Nat → Bool) (e : Edge)
    (hn : vertices.Nodup) (hu : e.1 ∈ vertices) (hv : e.2 ∈ vertices) :
    ((vertices.filter s).map (fun v => incidence v e)).sum =
      2 * inside s e + cross s e := by
  have hfn : (vertices.filter s).Nodup := hn.filter _
  have i1 := indicator_sum (vertices.filter s) e.1 hfn
  have i2 := indicator_sum (vertices.filter s) e.2 hfn
  simp [List.mem_filter,hu,hv] at i1 i2
  unfold incidence
  rw [sum_map_add, i1, i2]
  cases h1 : s e.1 <;> cases h2 : s e.2 <;> simp [inside,cross,h1,h2]

theorem cut_handshake (vertices : List Nat) (edges : List Edge)
    (s : Nat → Bool) (h : complete vertices edges) :
    ((vertices.filter s).map (degree edges)).sum =
      2 * (edges.map (inside s)).sum + (edges.map (cross s)).sum := by
  induction edges with
  | nil =>
    change ((vertices.filter s).map (fun _ => 0)).sum = 0
    induction vertices.filter s with
    | nil => rfl
    | cons a l ih => simp [ih]
  | cons e edges ih =>
    have he := h.2 e (by simp)
    have hrest : complete vertices edges := ⟨h.1,fun f hf => h.2 f (by simp [hf])⟩
    have hsum := incidence_sum vertices s e h.1 he.1 he.2
    simp only [List.map_cons, List.sum_cons]
    change ((vertices.filter s).map (fun v => incidence v e + (edges.map (incidence v)).sum)).sum = _
    rw [sum_map_add, hsum]
    have hh := ih hrest
    unfold degree at hh
    omega

private theorem sum_mod2 (l : List Nat) : l.sum % 2 = (l.map (fun x => x % 2)).sum % 2 := by
  induction l with
  | nil => simp
  | cons a l ih => simp only [List.sum_cons, List.map_cons]; omega

private theorem sum_indicator_filter (l : List Nat) (p : Nat → Bool) :
    (l.map (fun x => if p x then 1 else 0)).sum = (l.filter p).length := by
  induction l with
  | nil => simp
  | cons a l ih =>
    cases h : p a <;> simp [h,ih,Nat.add_comm]

private theorem mod2_degree (l : List Nat) (edges : List Edge) :
    ((l.map (degree edges)).sum) % 2 =
    (l.filter (fun v => degree edges v % 2 == 1)).length % 2 := by
  rw [sum_mod2]
  have heq : ((l.map (degree edges)).map (fun x => x % 2)) =
      l.map (fun v => if degree edges v % 2 == 1 then 1 else 0) := by
    rw [List.map_map]
    apply List.map_congr_left
    intro v hv
    simp only [Function.comp_apply, beq_iff_eq]
    split <;> omega
  rw [heq, sum_indicator_filter]

theorem odd_degree_cut (vertices : List Nat) (edges : List Edge)
    (s : Nat → Bool) (h : complete vertices edges) :
    ((vertices.filter s).filter (fun v => degree edges v % 2 == 1)).length % 2 =
      (edges.map (cross s)).sum % 2 := by
  have hc := cut_handshake vertices edges s h
  have hp := mod2_degree (vertices.filter s) edges
  omega

-- Each part is a list of odd-degree vertices in one component. The partition
-- premise below says that these are exactly the odd vertices of the cut side;
-- component monochromaticity is obtained from the absence of an odd-odd edge
-- crossing the cut, by graph connectivity (formalized separately below).
private theorem even_concat (parts : List (List Nat))
    (h : ∀ p ∈ parts, p.length % 2 = 0) : parts.flatten.length % 2 = 0 := by
  induction parts with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun p hp => h p (by simp [hp]))
    simp only [List.flatten_cons, List.length_append]
    omega

-- A path is a vertex walk with each adjacent pair linked by an undirected edge.
inductive Walk (edges : List Edge) : Nat → Nat → Prop where
  | nil (v : Nat) : Walk edges v v
  | cons {a b c : Nat} : ((a,b) ∈ edges ∨ (b,a) ∈ edges) → Walk edges b c → Walk edges a c

private theorem walk_const (edges : List Edge) (s : Nat → Bool)
    (h : ∀ e ∈ edges, s e.1 = s e.2) {a b : Nat} (w : Walk edges a b) : s a = s b := by
  induction w with
  | nil => rfl
  | @cons a b c he _ ih =>
    have hh : s a = s b := by
      rcases he with he | he
      · exact h (a,b) he
      · exact (h (b,a) he).symm
    exact hh.trans ih

def oddEdges (edges : List Edge) : List Edge :=
  edges.filter (fun e => degree edges e.1 % 2 == 1 && degree edges e.2 % 2 == 1)

-- A list of even odd-degree components partitioning the graph's odd vertices.
-- Ordered representatives avoid any need for a library-specific finite-set type.
def oddComponentPartition (vertices : List Nat) (edges : List Edge)
    (parts : List (List Nat)) : Prop :=
  parts.flatten.Perm (vertices.filter (fun v => degree edges v % 2 == 1)) ∧
  ∀ p ∈ parts, p.length % 2 = 0 ∧
    ∀ a ∈ p, ∀ b ∈ p, Walk (oddEdges edges) a b

private theorem filter_whole (p : List Nat) (s : Nat → Bool)
    (h : ∀ a ∈ p, ∀ b ∈ p, s a = s b) :
    p.filter s = p ∨ p.filter s = [] := by
  cases p with
  | nil => simp
  | cons a l =>
    have hh : ∀ b ∈ a :: l, s b = s a := fun b hb => h b hb a (by simp)
    cases ha : s a
    · right
      apply List.filter_eq_nil_iff.mpr
      intro b hb
      rw [hh b hb,ha]
      decide
    · left
      apply List.filter_eq_self.mpr
      intro b hb
      rw [hh b hb,ha]

private theorem even_filtered_parts (parts : List (List Nat)) (s : Nat → Bool)
    (h : ∀ p ∈ parts, p.length % 2 = 0 ∧ (∀ a ∈ p, ∀ b ∈ p, s a = s b)) :
    (parts.flatten.filter s).length % 2 = 0 := by
  induction parts with
  | nil => simp
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun p hp => h p (by simp [hp]))
    have hh := filter_whole a s ha.2
    simp only [List.flatten_cons,List.filter_append,List.length_append]
    rcases hh with hh | hh <;> rw [hh] <;> simp_all <;> omega

theorem odd_cut_has_odd_edge (vertices : List Nat) (edges : List Edge)
    (parts : List (List Nat)) (s : Nat → Bool)
    (hc : complete vertices edges) (hp : oddComponentPartition vertices edges parts)
    (hcut : (edges.map (cross s)).sum % 2 = 1) :
    ∃ e ∈ oddEdges edges, s e.1 ≠ s e.2 := by
  classical
  by_cases hx : ∃ e ∈ oddEdges edges, s e.1 ≠ s e.2
  · exact hx
  exfalso
  have hn : ∀ e ∈ oddEdges edges, s e.1 = s e.2 := by
    intro e he
    by_cases h : s e.1 = s e.2
    · exact h
    · exact False.elim (hx ⟨e,he,h⟩)
  have hw : ∀ p ∈ parts, p.length % 2 = 0 ∧ ∀ a ∈ p, ∀ b ∈ p, s a = s b := by
    intro p hpm
    have hpp := hp.2 p hpm
    exact ⟨hpp.1,fun a ha b hb => walk_const (oddEdges edges) s hn (hpp.2 a ha b hb)⟩
  have he := even_filtered_parts parts s hw
  have hperm := (hp.1.filter s).length_eq
  have hswap : ((vertices.filter (fun v => degree edges v % 2 == 1)).filter s) =
      ((vertices.filter s).filter (fun v => degree edges v % 2 == 1)) := by
    simp [List.filter_filter, Bool.and_comm]
  rw [hswap] at hperm
  have hh := odd_degree_cut vertices edges s hc
  omega

-- If the cut has exactly one edge, that edge has two odd endpoints.
-- "cut has exactly one edge" is given in its literal edge-list form.
theorem bridge_odd_endpoints (vertices : List Nat) (edges : List Edge)
    (parts : List (List Nat)) (s : Nat → Bool) (b : Edge)
    (hc : complete vertices edges) (hp : oddComponentPartition vertices edges parts)
    (hcut : (edges.map (cross s)).sum = 1)
    (hb : ∀ e ∈ edges, s e.1 ≠ s e.2 → e = b) :
    degree edges b.1 % 2 = 1 ∧ degree edges b.2 % 2 = 1 := by
  have hodd := odd_cut_has_odd_edge vertices edges parts s hc hp (by omega)
  obtain ⟨e,he,hcross⟩ := hodd
  simp only [oddEdges,List.mem_filter, Bool.and_eq_true,beq_iff_eq] at he
  have h := hb e he.1 hcross
  subst b
  exact he.2

-- Mod-eight half-degree repair at an even vertex, stated in Nat to use
-- literal incident weights, no modular signed-arithmetic assumptions.
theorem half_weight (d r : Nat) (he : d % 2 = 0) (hr : 2*r = d) :
    (d+2*r)%8 = 2*d%8 := by omega

theorem mixed_even_half_distinct (d e r t : Nat)
    (hd : d%2=0) (he : e%2=0) (hr : 2*r=d) (ht : 2*t=e)
    (hm : d%4 ≠ e%4) : (d+2*r)%8 ≠ (e+2*t)%8 := by omega

-- The all-subquartic bad-case counting argument.
theorem odd_degree_two_count (n2 n3 n4 : Nat)
    (hodd : n3%2=0) (hbad : (n2+n3+2*n4)%2=1) : n2%2=1 := by omega

#print axioms cut_handshake
#print axioms odd_degree_cut
#print axioms odd_cut_has_odd_edge
#print axioms bridge_odd_endpoints
#print axioms half_weight
#print axioms mixed_even_half_distinct
#print axioms odd_degree_two_count
end Agent52
