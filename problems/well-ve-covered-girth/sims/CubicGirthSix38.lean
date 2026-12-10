import Std

namespace CubicGirthSix38
abbrev Edge := Nat × Nat

def adjacent (es : List Edge) (u v : Nat) : Bool :=
  es.any fun e => (e.1 == u && e.2 == v) || (e.1 == v && e.2 == u)

def covered (es : List Edge) (s : List Nat) (v : Nat) : Bool :=
  s.any fun u => u == v || adjacent es u v

def coversEdge (es : List Edge) (s : List Nat) (e : Edge) : Bool :=
  covered es s e.1 || covered es s e.2

def isolating (es : List Edge) (s : List Nat) : Bool := es.all (coversEdge es s)

def independent (es : List Edge) (s : List Nat) : Bool :=
  es.all fun e => !(s.contains e.1 && s.contains e.2)

def essential (es : List Edge) (s : List Nat) (v : Nat) : Bool :=
  es.any fun e => coversEdge es [v] e && !(coversEdge es (s.filter (· != v)) e)

def minimalIndependent (es : List Edge) (s : List Nat) : Bool :=
  independent es s && isolating es s && s.eraseDups.length == s.length && s.all (essential es s)

def stars (n : Nat) : List Edge := (List.range n).flatMap fun i =>
  [1,2,3].map fun j => (4*i,4*i+j)

-- Three consecutive blocks of a double-neighbor cycle of length >= 7.
-- The two horizontal paths carry the double ports; the remaining port
-- forms the edge between blocks 0 and 2. Exterior cross edges meet only
-- retained centers' blocks and are not needed as private edges.
def triplePatch : List Edge := stars 3 ++ [(1,5),(2,6),(5,9),(6,10),(3,11)]
def tripleSelect : List Nat := [2,7,9,11]

theorem triple_witness : minimalIndependent triplePatch tripleSelect = true := by decide

theorem triple_size : tripleSelect.length = 4 := by decide

-- A four-block twisted double cycle, with the remaining two opposite
-- port edges. The selected three cycle vertices have cyclic gaps 2,3,3.
def fourPatch : List Edge := stars 4 ++
  [(1,5),(2,6),(5,9),(6,10),(9,13),(10,14),(13,2),(14,1),(3,11),(7,15)]
def fourSelect : List Nat := [1,9,6,3,7]

theorem four_witness : minimalIndependent fourPatch fourSelect = true := by decide

theorem four_size : fourSelect.length = 5 := by decide

-- At a double/triple joined pair, selecting two leaves on one side and
-- the remaining leaf on the other side gives an internally essential 3-set.
def doublePair : List Edge := stars 2 ++ [(1,5),(2,6)]
def triplePair : List Edge := doublePair ++ [(3,7)]
theorem pair_witness_double : minimalIndependent doublePair [1,2,7] = true := by decide
theorem pair_witness_triple : minimalIndependent triplePair [1,2,7] = true := by decide

-- Three services on a fixed unordered triple at a blocker cannot all
-- occur. The analytic port rule proves the premise ! (a && b && c).
def bval (b : Bool) : Nat := if b then 1 else 0

theorem service_cap (a b c : Bool) (h : !(a && b && c) = true) :
    bval a + bval b + bval c <= 2 := by
  cases a <;> cases b <;> cases c <;> simp_all [bval]

theorem sum_cap (xs : List Nat) (h : ∀ x ∈ xs, x <= 2) : xs.sum <= 2 * xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x <= 2 := h x (by simp)
    have hr : ∀ y ∈ xs, y <= 2 := fun y hy => h y (by simp [hy])
    have hh := ih hr
    simp only [List.sum_cons, List.length_cons]
    omega

-- Exactly 2^3 triples choose one of the two vertices from each port.
-- The product formula here is independent of the graph labels.
def choices : List (Fin 2 × Fin 2 × Fin 2) :=
  ([0,1] : List (Fin 2)).flatMap fun a =>
  ([0,1] : List (Fin 2)).flatMap fun b =>
  ([0,1] : List (Fin 2)).map fun c => (a,b,c)

theorem eight_choices : choices.length = 8 ∧ choices.Nodup := by decide

def services (f : Fin 2 × Fin 2 × Fin 2 → Bool × Bool × Bool) : Nat :=
  (choices.map fun t => bval (f t).1 + bval (f t).2.1 + bval (f t).2.2).sum

theorem blocker_bound (f : Fin 2 × Fin 2 × Fin 2 → Bool × Bool × Bool)
    (h : ∀ t, !((f t).1 && (f t).2.1 && (f t).2.2) = true) :
    services f <= 16 := by
  unfold services
  have hs : ∀ x ∈ choices.map (fun t => bval (f t).1 + bval (f t).2.1 + bval (f t).2.2), x <= 2 := by
    intro x hx
    obtain ⟨t, _, rfl⟩ := List.mem_map.mp hx
    exact service_cap _ _ _ (h t)
  have hh := sum_cap _ hs
  rw [List.length_map, eight_choices.1] at hh
  exact hh

-- 7 centers, 12 cross-port pairs per center, two services required;
-- 7 blockers, 8 possible unordered triples, at most two services each.
theorem clique_impossible (total : Nat) (lower : 7 * 12 * 2 <= total)
    (upper : total <= 7 * 16) : False := by omega

#print axioms triple_witness
#print axioms triple_size
#print axioms four_witness
#print axioms four_size
#print axioms pair_witness_double
#print axioms pair_witness_triple
#print axioms service_cap
#print axioms sum_cap
#print axioms eight_choices
#print axioms blocker_bound
#print axioms clique_impossible
end CubicGirthSix38
