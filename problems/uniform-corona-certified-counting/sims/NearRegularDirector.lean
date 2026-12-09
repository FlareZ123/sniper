import Std

namespace NearRegularDirector

structure Arc (V : Type) where
  tail : V
  head : V
  weight : Nat

variable {V : Type} [DecidableEq V]

def isum {A : Type} (xs : List A) (f : A → Int) : Int := (xs.map f).sum

def divContribution (v : V) (e : Arc V) : Int :=
  (if v = e.tail then (e.weight : Int) else 0) -
  (if v = e.head then (e.weight : Int) else 0)

def divergence (es : List (Arc V)) (v : V) : Int :=
  isum es (divContribution v)

def crossWeight (vs : List V) (es : List (Arc V)) : Int :=
  isum es fun e => if e.tail ∈ vs ∧ e.head ∉ vs then (e.weight : Int) else 0

def crossCount (vs : List V) (es : List (Arc V)) : Int :=
  isum es fun e => if e.tail ∈ vs ∧ e.head ∉ vs then 1 else 0

theorem isum_add {A : Type} (xs : List A) (f g : A → Int) :
    isum xs (fun x => f x + g x) = isum xs f + isum xs g := by
  induction xs with
  | nil => simp [isum]
  | cons x xs ih =>
    simp only [isum, List.map_cons, List.sum_cons] at ih ⊢
    omega

theorem isum_sub {A : Type} (xs : List A) (f g : A → Int) :
    isum xs (fun x => f x - g x) = isum xs f - isum xs g := by
  induction xs with
  | nil => simp [isum]
  | cons x xs ih =>
    simp only [isum, List.map_cons, List.sum_cons] at ih ⊢
    omega

theorem isum_mono {A : Type} (xs : List A) (f g : A → Int)
    (h : ∀ x ∈ xs, f x ≤ g x) : isum xs f ≤ isum xs g := by
  induction xs with
  | nil => simp [isum]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [isum, List.map_cons, List.sum_cons] at ht ⊢
    omega

theorem isum_swap {A B : Type} (xs : List A) (ys : List B) (f : A → B → Int) :
    isum xs (fun x => isum ys (f x)) = isum ys (fun y => isum xs (fun x => f x y)) := by
  induction xs with
  | nil =>
    change 0 = isum ys (fun _ => 0)
    induction ys with
    | nil => rfl
    | cons y ys ih =>
      change 0 = 0 + isum ys (fun _ => 0)
      omega
  | cons x xs ih =>
    change isum ys (f x) + isum xs (fun x => isum ys (f x)) =
      isum ys (fun y => f x y + isum xs (fun x => f x y))
    rw [isum_add, ih]

theorem incidence (vs : List V) (nd : vs.Nodup) (v : V) (w : Int) :
    isum vs (fun u => if u = v then w else 0) = if v ∈ vs then w else 0 := by
  induction vs with
  | nil => simp [isum]
  | cons x xs ih =>
    have hh := List.nodup_cons.mp nd
    change (if x = v then w else 0) + isum xs (fun u => if u = v then w else 0) =
      if v ∈ x :: xs then w else 0
    rw [ih hh.2]
    by_cases h : x = v
    · subst v; simp [hh.1]
    · have h' : v ≠ x := Ne.symm h
      simp [h, h']

theorem sum_divergences (vs : List V) (nd : vs.Nodup) (es : List (Arc V)) :
    isum vs (divergence es) = isum es (fun e =>
      (if e.tail ∈ vs then (e.weight : Int) else 0) -
      (if e.head ∈ vs then (e.weight : Int) else 0)) := by
  unfold divergence
  rw [isum_swap]
  have he : ∀ e : Arc V, isum vs (fun v => divContribution v e) =
      (if e.tail ∈ vs then (e.weight : Int) else 0) -
      (if e.head ∈ vs then (e.weight : Int) else 0) := by
    intro e
    unfold divContribution
    rw [isum_sub, incidence vs nd, incidence vs nd]
  simp only [he]

-- A topological prefix has no incoming edges from its complement.
theorem prefix_cut_identity (vs : List V) (nd : vs.Nodup) (es : List (Arc V))
    (noBack : ∀ e ∈ es, e.head ∈ vs → e.tail ∈ vs) :
    isum vs (divergence es) = crossWeight vs es := by
  rw [sum_divergences vs nd]
  unfold crossWeight
  apply congrArg List.sum
  apply List.map_congr_left
  intro e he
  by_cases ht : e.tail ∈ vs <;> by_cases hh : e.head ∈ vs
  · simp [ht, hh]
  · simp [ht, hh]
  · exact False.elim (ht (noBack e he hh))
  · simp [ht, hh]

-- Edge weights 1 or 2 (or larger) bound the number of crossing arcs.
theorem cross_count_bound (vs : List V) (es : List (Arc V)) (wmin : Nat)
    (hw : ∀ e ∈ es, wmin ≤ e.weight) :
    isum es (fun e => if e.tail ∈ vs ∧ e.head ∉ vs then (wmin : Int) else 0)
      ≤ crossWeight vs es := by
  unfold crossWeight
  apply isum_mono
  intro e he
  by_cases h : e.tail ∈ vs ∧ e.head ∉ vs
  · simp [h, hw e he]
  · simp [h]

theorem constant_cross_count (vs : List V) (es : List (Arc V)) (w : Int) :
    isum es (fun e => if e.tail ∈ vs ∧ e.head ∉ vs then w else 0) =
      w * crossCount vs es := by
  induction es with
  | nil => simp [isum, crossCount]
  | cons e es ih =>
    change (if e.tail ∈ vs ∧ e.head ∉ vs then w else 0) +
      isum es (fun e => if e.tail ∈ vs ∧ e.head ∉ vs then w else 0) =
      w * ((if e.tail ∈ vs ∧ e.head ∉ vs then 1 else 0) + crossCount vs es)
    rw [ih, Int.mul_add]
    split <;> simp_all

theorem prefix_crossing_bound (vs : List V) (nd : vs.Nodup) (es : List (Arc V))
    (noBack : ∀ e ∈ es, e.head ∈ vs → e.tail ∈ vs) (wmin : Nat)
    (hw : ∀ e ∈ es, wmin ≤ e.weight) :
    (wmin : Int) * crossCount vs es ≤ isum vs (divergence es) := by
  rw [prefix_cut_identity vs nd es noBack, ← constant_cross_count]
  exact cross_count_bound vs es wmin hw

-- Algebra for a vertex on the A shore: U arcs leave, M arcs enter.
-- The B-shore expression is the negative of this one.
theorem vertex_divergence (d deg m : Int) :
    2 * (deg - m) - (d - 2) * m = d * (2 - m) - 2 * (d - deg) := by
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_comm d 2]
  omega

-- Exact shore-sum expression for a topological prefix.
theorem shore_bound (d da db ha hb : Int) (hd : 0 ≤ d)
    (hdb : 0 ≤ db) (hha : 0 ≤ ha) :
    d * da - 2 * ha - (d * db - 2 * hb) ≤ d * da + 2 * hb := by
  have h := Int.mul_nonneg hd hdb
  omega

-- The two shores' deficiency differences follow by counting M and all edges.
theorem balanced_deficits (d na nb edges matched : Int) :
    d * (2 * na - matched) + 2 * (d * nb - edges) =
      d * (2 * nb - matched) + 2 * (d * na - edges) := by
  simp only [Int.mul_sub, ← Int.mul_assoc, Int.mul_comm d 2]
  omega

-- Edge colouring provides d*D <= 2*h. The following is exactly the
-- prefix-budget algebra, using the shore balance identity above.
theorem budget (dDa dDb hA hB : Int)
    (hb : dDa + 2*hB = dDb + 2*hA)
    (h : dDa + dDb ≤ 2*(hA+hB)) :
    dDa + 2*hB ≤ 2*(hA+hB) := by omega

-- When total deficit is two and d >= 3, even matching deficiency is zero.
theorem deficit_two_saturated (d D : Nat) (hd : 3 ≤ d)
    (hD : D % 2 = 0) (h : d * D ≤ 4) : D = 0 := by
  by_cases hz : D = 0
  · exact hz
  · have h2 : 2 ≤ D := by omega
    have h6 : 6 ≤ d * D := calc
      6 = 3 * 2 := by decide
      _ ≤ d * D := Nat.mul_le_mul hd h2
    omega

-- For a deficit-two connected cubic condensation, the total flow is two;
-- two disjoint interior paths of lengths a,b have this exact ideal count.
theorem two_chain_count (a b : Nat) :
    (a+1)*(b+1)+2 = a*b+a+b+3 := by
  simp [Nat.add_mul, Nat.mul_add]
  omega

#print axioms prefix_cut_identity
#print axioms prefix_crossing_bound
#print axioms vertex_divergence
#print axioms shore_bound
#print axioms balanced_deficits
#print axioms budget
#print axioms deficit_two_saturated
#print axioms two_chain_count

end NearRegularDirector
