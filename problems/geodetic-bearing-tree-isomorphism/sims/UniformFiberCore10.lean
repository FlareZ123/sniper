import Std
namespace UniformFiberCore10

-- Exact double-counting core.  The lists may be arbitrary; no graph-library
-- theorem or finiteness axiom is used.  In the application they enumerate the
-- high-degree and peripheral vertex sets without repetitions.
theorem sum_map_add {A : Type} (xs : List A) (f g : A → Nat) :
    (xs.map (fun x => f x + g x)).sum = (xs.map f).sum + (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons, ih]; omega

theorem transpose_sum {A B : Type} (as : List A) (bs : List B) (f : A → B → Nat) :
    (as.map (fun a => (bs.map (f a)).sum)).sum =
      (bs.map (fun b => (as.map (fun a => f a b)).sum)).sum := by
  induction as with
  | nil =>
    induction bs with
    | nil => simp
    | cons b bs ih => simpa using ih
  | cons a as ih =>
    simp only [List.map_cons, List.sum_cons] at *
    rw [ih]
    exact (sum_map_add bs (f a) (fun b => (as.map (fun a => f a b)).sum)).symm

theorem sum_const {A : Type} (xs : List A) (f : A → Nat) (t : Nat)
    (h : ∀ x ∈ xs, f x = t) : (xs.map f).sum = xs.length * t := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    rw [h x (by simp), ih (fun y hy => h y (by simp [hy])), Nat.add_mul]
    omega

theorem length_le_sum {A : Type} (xs : List A) (f : A → Nat)
    (h : ∀ x ∈ xs, 0 < f x) : xs.length ≤ (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons,List.sum_cons,List.length_cons]
    omega

theorem eq_one_of_positive_sum {A : Type} (xs : List A) (f : A → Nat)
    (h : ∀ x ∈ xs, 0 < f x) (hs : (xs.map f).sum = xs.length) :
    ∀ x ∈ xs, f x = 1 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hp : ∀ y ∈ xs, 0 < f y := fun y hy => h y (by simp [hy])
    have hl := length_le_sum xs f hp
    simp only [List.map_cons,List.sum_cons,List.length_cons] at hs
    have hx1 : f x = 1 := by omega
    have hs' : (xs.map f).sum = xs.length := by omega
    intro y hy
    rcases List.mem_cons.mp hy with hxy|hy
    · simpa [hxy] using hx1
    · exact ih hp hs' y hy

-- Every high vertex has exactly t low neighbors, the low population has
-- |high|*t vertices, and every low vertex is covered. Then every low vertex
-- has exactly one high neighbor.  f can be the 0/1 incidence function.
theorem unique_column {A B : Type} (as : List A) (bs : List B) (f : A → B → Nat) (t : Nat)
    (rows : ∀ a ∈ as, (bs.map (f a)).sum = t)
    (size : bs.length = as.length * t)
    (covered : ∀ b ∈ bs, 0 < (as.map (fun a => f a b)).sum) :
    ∀ b ∈ bs, (as.map (fun a => f a b)).sum = 1 := by
  apply eq_one_of_positive_sum bs (fun b => (as.map (fun a => f a b)).sum) covered
  rw [← transpose_sum as bs f, sum_const as (fun a => (bs.map (f a)).sum) t rows, ← size]

-- A metric interface for an undirected geodetic graph: the graph/distance
-- bridge is mathematical (unique geodesic supplies unique predecessor).
structure Geo {X : Type} (adj : X → X → Prop) (d : X → X → Nat) : Prop where
  sym : ∀ u v, adj u v → adj v u
  zero : ∀ u v, d u v = 0 ↔ u = v
  edge : ∀ u v, adj u v ↔ d u v = 1
  lip : ∀ r u v, adj u v → d r v ≤ d r u + 1
  pred_unique : ∀ r v u w, adj v u → adj v w →
    d r v = d r u + 1 → d r v = d r w + 1 → u = w

-- Distances from core roots to peripheral vertices are exactly the core
-- distance to their unique attachment plus one, as seen in the bearing tree.
-- No edge can join two different attachment fibers.
theorem no_cross {X : Type} {adj : X → X → Prop} {d : X → X → Nat}
    (G : Geo adj d) (core : X → Prop) (hub : X → X)
    (hubcore : ∀ x, ¬ core x → core (hub x))
    (hubedge : ∀ x, ¬ core x → adj x (hub x))
    (hubdist : ∀ r x, core r → ¬ core x → d r x = d r (hub x) + 1)
    (x y : X) (hx : ¬ core x) (hy : ¬ core y) (e : adj x y) : hub x = hub y := by
  classical
  by_cases hh : hub x = hub y
  · exact hh
  · have hpos : 0 < d (hub x) (hub y) := by
      have hn : d (hub x) (hub y) ≠ 0 := fun h => hh ((G.zero _ _).mp h)
      omega
    have hx1 : d (hub x) x = 1 := (G.edge _ _).mp (G.sym _ _ (hubedge x hx))
    have hyD := hubdist (hub x) y (hubcore x hx) hy
    have hb := G.lip (hub x) x y e
    have h1 : d (hub x) (hub y) = 1 := by omega
    have p : d (hub x) y = d (hub x) x + 1 := by omega
    have q : d (hub x) y = d (hub x) (hub y) + 1 := hyD
    have eq := G.pred_unique (hub x) y x (hub y) (G.sym _ _ e) (hubedge y hy) p q
    exact False.elim (hx (eq ▸ hubcore y hy))

-- Inside a common neighborhood every connected component is a clique:
-- an induced two-edge path would give two length-two geodesics via h and y.
theorem neighbor_transitive {X : Type} {adj : X → X → Prop} {d : X → X → Nat}
    (G : Geo adj d) (h x y z : X)
    (hx : adj h x) (hz : adj h z) (xy : adj x y) (yz : adj y z)
    (xz : x ≠ z) (yh : y ≠ h) : adj x z := by
  classical
  by_cases e : adj x z
  · exact e
  · have hzero : d x z ≠ 0 := fun hh => xz ((G.zero _ _).mp hh)
    have hone : d x z ≠ 1 := fun hh => e ((G.edge _ _).mpr hh)
    have dh : d x h = 1 := (G.edge _ _).mp (G.sym _ _ hx)
    have dy : d x y = 1 := (G.edge _ _).mp xy
    have b := G.lip x y z yz
    have p : d x z = d x y + 1 := by omega
    have q : d x z = d x h + 1 := by omega
    exact False.elim (yh (G.pred_unique x z y h (G.sym _ _ yz) (G.sym _ _ hz) p q))

#print axioms transpose_sum
#print axioms unique_column
#print axioms no_cross
#print axioms neighbor_transitive
end UniformFiberCore10
