import Std

namespace PQReview

structure Edge where
  l : Nat
  r : Nat
  w : Nat
  id : Nat
  deriving DecidableEq, Repr

def Valid (e : Edge) : Prop := e.l < e.r

def ForwardConflict (e f : Edge) : Prop :=
  e.r < f.r ∧ f.l < e.r ∧ f.w < e.w

def Conflict (e f : Edge) : Prop := ForwardConflict e f ∨ ForwardConflict f e

def Ordered (e f : Edge) : Prop := e.r < f.r ∧ f.w < e.w

def Active (c : Nat) (e : Edge) : Prop := e.l < c ∧ c ≤ e.r

theorem pairwise_ordered_of_sorted_conflict (xs : List Edge)
    (hr : xs.Pairwise (fun e f => e.r ≤ f.r))
    (hc : xs.Pairwise Conflict) : xs.Pairwise Ordered := by
  induction xs with
  | nil => simp
  | cons e xs ih =>
    simp only [List.pairwise_cons] at hr hc ⊢
    refine ⟨?_, ih hr.2 hc.2⟩
    intro f hf
    have h := hc.1 f hf
    have h' := hr.1 f hf
    unfold Conflict ForwardConflict at h
    unfold Ordered
    omega

theorem common_cut_of_clique (e : Edge) (xs : List Edge)
    (he : Valid e)
    (hr : (e :: xs).Pairwise (fun e f => e.r ≤ f.r))
    (hc : (e :: xs).Pairwise Conflict) :
    ∀ f ∈ e :: xs, Active e.r f := by
  simp only [List.pairwise_cons] at hr hc
  intro f hf
  rcases List.mem_cons.mp hf with h | h
  · subst f
    exact ⟨he, Nat.le_refl _⟩
  · have hh := hc.1 f h
    have hh' := hr.1 f h
    unfold Conflict ForwardConflict at hh
    unfold Active
    omega

theorem clique_of_common_cut (xs : List Edge) (c : Nat)
    (ho : xs.Pairwise Ordered) (ha : ∀ f ∈ xs, Active c f) :
    xs.Pairwise Conflict := by
  induction xs with
  | nil => simp
  | cons e xs ih =>
    simp only [List.pairwise_cons] at ho ⊢
    refine ⟨?_, ih ho.2 (fun f hf => ha f (List.mem_cons_of_mem _ hf))⟩
    intro f hf
    have h := ho.1 f hf
    have he := ha e (by simp)
    have hfa := ha f (List.mem_cons_of_mem _ hf)
    unfold Ordered at h
    unfold Active at he hfa
    exact Or.inl ⟨h.1, by omega, h.2⟩

theorem clique_common_cut_iff (e : Edge) (xs : List Edge)
    (he : Valid e) (hr : (e :: xs).Pairwise (fun e f => e.r ≤ f.r)) :
    (e :: xs).Pairwise Conflict ↔
    (e :: xs).Pairwise Ordered ∧ (∀ f ∈ e :: xs, Active e.r f) := by
  constructor
  · intro hc
    exact ⟨pairwise_ordered_of_sorted_conflict _ hr hc, common_cut_of_clique e xs he hr hc⟩
  · intro h
    exact clique_of_common_cut _ e.r h.1 h.2

-- Ranks for the two coordinates, with endpoint and weight ties broken in opposite roles.
def XBefore (e f : Edge) : Prop :=
  e.r < f.r ∨ (e.r = f.r ∧ (e.w < f.w ∨ (e.w = f.w ∧ e.id < f.id)))
def YAbove (e f : Edge) : Prop :=
  f.w < e.w ∨ (e.w = f.w ∧ (f.r < e.r ∨ (e.r = f.r ∧ f.id < e.id)))

def ShapeCross (e f : Edge) : Prop := XBefore e f ∧ f.l < e.r ∧ YAbove e f

theorem forward_shape_iff (e f : Edge) : ShapeCross e f ↔ ForwardConflict e f := by
  unfold ShapeCross XBefore YAbove ForwardConflict
  omega

theorem all_shape_iff (e f : Edge) :
    (ShapeCross e f ∨ ShapeCross f e) ↔ Conflict e f := by
  rw [forward_shape_iff, forward_shape_iff]
  rfl

-- Natural-number encoding of the endpoint ordering after padding each original vertex.
-- x_e = (r+1)*B + q, horizontal start s_f = (l+2)*B.
-- The anchored x order within a vertex group is represented by q.
theorem padded_x_gt_iff (B q re lf : Nat) (_hB : 0 < B) (hq : q < B) :
    (lf+2)*B ≤ (re+1)*B+q ↔ lf < re := by
  constructor
  · intro h
    by_cases hlt : lf < re
    · exact hlt
    · have hle : re+1 ≤ lf+1 := by omega
      have hm := Nat.mul_le_mul_right B hle
      have heq : (lf+2)*B = (lf+1)*B+B := by simp [Nat.add_mul]; omega
      omega
  · intro h
    have hle : lf+2 ≤ re+1 := by omega
    have hm := Nat.mul_le_mul_right B hle
    omega

-- Completely symbolic normalization of weakly intersecting shapes.
structure WeakShape where
  a : Nat
  x : Nat
  h : Nat
  id : Nat
  deriving DecidableEq, Repr

def ShapeValid (e : WeakShape) : Prop := e.a ≤ e.x

def AnchorBefore (e f : WeakShape) : Prop :=
  e.x < f.x ∨ (e.x = f.x ∧ (f.h < e.h ∨ (f.h = e.h ∧ e.id < f.id)))

def NewHigher (e f : WeakShape) : Prop := f.h < e.h ∨ (e.h = f.h ∧ AnchorBefore e f)

def WeakIntersect (e f : WeakShape) : Prop :=
  e.x = f.x ∨ (e.x < f.x ∧ f.a ≤ e.x ∧ f.h ≤ e.h) ∨
    (f.x < e.x ∧ e.a ≤ f.x ∧ e.h ≤ f.h)

def NormalIntersect (e f : WeakShape) : Prop :=
  (AnchorBefore e f ∧ f.a ≤ e.x ∧ NewHigher e f) ∨
    (AnchorBefore f e ∧ e.a ≤ f.x ∧ NewHigher f e)

theorem weak_normal_iff (e f : WeakShape) (he : ShapeValid e) (hf : ShapeValid f)
    (hd : e.id ≠ f.id) : WeakIntersect e f ↔ NormalIntersect e f := by
  unfold WeakIntersect NormalIntersect NewHigher AnchorBefore ShapeValid at *
  omega

-- Use distinct padded start/anchor ranks: qx < qs < B ensures starts at
-- the same original vertex are strictly to the right of every anchor there.
theorem general_padded_x (B qx qs re lf : Nat) (hx : qx < qs) (hs : qs < B) :
    lf*B+qs < re*B+qx ↔ lf < re := by
  constructor
  · intro h
    by_cases hlt : lf < re
    · exact hlt
    · have hle : re ≤ lf := by omega
      have hm := Nat.mul_le_mul_right B hle
      omega
  · intro h
    have hle : lf+1 ≤ re := by omega
    have hm := Nat.mul_le_mul_right B hle
    rw [Nat.add_mul, Nat.one_mul] at hm
    omega

-- With a strictly sorted (right, weight, id) list, a decreasing subsequence
-- cannot choose two right-endpoint ties.
theorem sorted_ties_strict_right (xs : List Edge)
    (hs : xs.Pairwise XBefore)
    (hw : xs.Pairwise (fun e f => f.w < e.w)) : xs.Pairwise Ordered := by
  induction xs with
  | nil => simp
  | cons e xs ih =>
    simp only [List.pairwise_cons] at hs hw ⊢
    refine ⟨?_, ih hs.2 hw.2⟩
    intro f hf
    have h := hs.1 f hf
    have h' := hw.1 f hf
    unfold XBefore at h
    unfold Ordered
    omega

-- Numeric density consequences of the rectangular bound. We use Nat with
-- explicitly nonnegative parameters and avoid subtracting truncated terms.
-- For t=2k, (R-k)+t=R+k and tD ≤ 2e(S)+k(R+k).
theorem general_density_numeric (k D I : Nat) (hk : 0 < k)
    (hcap : 2*k*D ≤ I + k*(D+1+k))
    (hI : I ≤ 2*k*(2*k-1)) : D ≤ 5*k-1 := by
  have hsub : 2*k-1+1 = 2*k := by omega
  have hmul := congrArg (fun x : Nat => (2*k)*x) hsub
  simp only [Nat.mul_add, Nat.mul_one] at hmul
  have hprod : k*D ≤ k*(5*k-1) := by
    simp only [Nat.mul_add] at hcap
    have hsub' : 5*k-1+1 = 5*k := by omega
    have hmul' := congrArg (fun x : Nat => k*x) hsub'
    simp only [Nat.mul_add, Nat.mul_one] at hmul'
    rw [Nat.mul_comm 2 k] at hcap hmul
    grind
  exact Nat.le_of_mul_le_mul_left hprod hk

theorem triangle_free_density_numeric (k D I : Nat) (hk : 0 < k)
    (hcap : 2*k*D ≤ I + k*(D+1+k))
    (hI : I ≤ 2*k*k) : D ≤ 3*k+1 := by
  have hprod : k*D ≤ k*(3*k+1) := by
    simp only [Nat.mul_add] at hcap ⊢
    grind
  exact Nat.le_of_mul_le_mul_left hprod hk

theorem bipartite_density_numeric (k D I : Nat) (hk : 0 < k)
    (hcap : 2*k*D ≤ I + k*(D+k))
    (hI : I ≤ 2*k*k) : D ≤ 3*k := by
  have hprod : k*D ≤ k*(3*k) := by
    simp only [Nat.mul_add] at hcap
    grind
  exact Nat.le_of_mul_le_mul_left hprod hk

#print axioms clique_common_cut_iff
#print axioms all_shape_iff
#print axioms padded_x_gt_iff
#print axioms sorted_ties_strict_right
#print axioms weak_normal_iff
#print axioms general_padded_x
#print axioms general_density_numeric
#print axioms triangle_free_density_numeric
#print axioms bipartite_density_numeric

end PQReview
