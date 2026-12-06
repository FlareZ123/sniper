import Std

namespace IncidenceMergeAgent54

-- A self-contained interface for an arbitrary additive abelian group.
-- These are theorem parameters, not added Lean axioms.
structure GroupOps (A : Type) where
  zero : A
  add : A → A → A
  neg : A → A
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  add_neg : ∀ a, add a (neg a) = zero

namespace GroupOps

variable {A : Type} (M : GroupOps A)

local instance : Std.Associative M.add := ⟨M.assoc⟩
local instance : Std.Commutative M.add := ⟨M.comm⟩

theorem add_zero (a : A) : M.add a M.zero = a := by
  rw [M.comm, M.zero_add]

theorem neg_add_self (a : A) : M.add (M.neg a) a = M.zero := by
  rw [M.comm, M.add_neg]

theorem left_cancel (a b c : A) (h : M.add a b = M.add a c) : b = c := by
  have h' := congrArg (M.add (M.neg a)) h
  rw [← M.assoc, neg_add_self, M.zero_add, ← M.assoc, neg_add_self, M.zero_add] at h'
  exact h'

theorem neg_zero : M.neg M.zero = M.zero := by
  have h := M.add_neg M.zero
  simpa only [M.zero_add] using h

theorem neg_add (a b : A) : M.neg (M.add a b) = M.add (M.neg a) (M.neg b) := by
  apply left_cancel M (M.add a b)
  rw [M.add_neg]
  calc
    M.zero = M.add (M.add a (M.neg a)) (M.add b (M.neg b)) := by
      rw [M.add_neg,M.add_neg,M.zero_add]
    _ = M.add (M.add a b) (M.add (M.neg a) (M.neg b)) := by ac_rfl

def sumMap {X : Type} (f : X → A) : List X → A
  | [] => M.zero
  | x :: L => M.add (f x) (sumMap f L)

theorem sumMap_congr {X : Type} (L : List X) (f g : X → A)
    (h : ∀ x ∈ L, f x = g x) : M.sumMap f L = M.sumMap g L := by
  induction L with
  | nil => rfl
  | cons x L ih =>
    rw [sumMap,sumMap,h x (by simp),ih]
    intro y hy
    exact h y (by simp [hy])

theorem sumMap_zero {X : Type} (L : List X) (f : X → A)
    (h : ∀ x ∈ L, f x = M.zero) : M.sumMap f L = M.zero := by
  induction L with
  | nil => rfl
  | cons x L ih =>
    rw [sumMap,h x (by simp),M.zero_add,ih]
    intro y hy
    exact h y (by simp [hy])

theorem sumMap_add {X : Type} (L : List X) (f g : X → A) :
    M.sumMap (fun x => M.add (f x) (g x)) L =
      M.add (M.sumMap f L) (M.sumMap g L) := by
  induction L with
  | nil => simp [sumMap,M.zero_add]
  | cons x L ih =>
    rw [sumMap,sumMap,sumMap,ih]
    ac_rfl

variable {V : Type} [DecidableEq V]
abbrev Edge (V : Type) := V × V
abbrev Labelled (V A : Type) := Edge V × A

def contribution (ea : Labelled V A) (v : V) : A :=
  M.add (if ea.1.1 = v then ea.2 else M.zero)
        (if ea.1.2 = v then ea.2 else M.zero)

def weight (L : List (Labelled V A)) (v : V) : A :=
  M.sumMap (fun ea => M.contribution ea v) L

def signed (s : V → Bool) (v : V) (a : A) : A :=
  if s v then a else M.neg a

theorem signed_zero (s : V → Bool) (v : V) : M.signed s v M.zero = M.zero := by
  simp [signed,neg_zero]

theorem signed_add (s : V → Bool) (v : V) (a b : A) :
    M.signed s v (M.add a b) = M.add (M.signed s v a) (M.signed s v b) := by
  unfold signed
  split <;> simp_all [neg_add]

theorem sum_delta (U : List V) (w : V) (a : A) (hn : U.Nodup) (hm : w ∈ U) :
    M.sumMap (fun v => if w = v then a else M.zero) U = a := by
  induction U with
  | nil => simp at hm
  | cons v U ih =>
    have hnd := List.nodup_cons.mp hn
    by_cases hwv : w = v
    · subst v
      rw [sumMap]
      have hz : M.sumMap (fun v => if w = v then a else M.zero) U = M.zero := by
        apply sumMap_zero
        intro x hx
        have hne : w ≠ x := fun h => hnd.1 (h ▸ hx)
        simp [hne]
      simp [hz,add_zero]
    · have htail : w ∈ U := by
        rcases List.mem_cons.mp hm with he | he
        · exact False.elim (hwv he)
        · exact he
      simp [sumMap,hwv,M.zero_add,ih hnd.2 htail]

def edgeSigned (s : V → Bool) (ea : Labelled V A) : A :=
  M.add (M.signed s ea.1.1 ea.2) (M.signed s ea.1.2 ea.2)

def totalSigned (U : List V) (s : V → Bool) (L : List (Labelled V A)) : A :=
  M.sumMap (fun v => M.signed s v (M.weight L v)) U

theorem sum_signed_contribution (U : List V) (s : V → Bool) (ea : Labelled V A)
    (hn : U.Nodup) (hu : ea.1.1 ∈ U) (hv : ea.1.2 ∈ U) :
    M.sumMap (fun v => M.signed s v (M.contribution ea v)) U = M.edgeSigned s ea := by
  have hfun : ∀ v ∈ U,
      M.signed s v (M.contribution ea v) =
        M.add (if ea.1.1 = v then M.signed s ea.1.1 ea.2 else M.zero)
              (if ea.1.2 = v then M.signed s ea.1.2 ea.2 else M.zero) := by
    intro v _
    rw [contribution,signed_add]
    by_cases h1 : ea.1.1 = v <;> by_cases h2 : ea.1.2 = v <;>
      simp_all [signed_zero]
  rw [sumMap_congr M U _ _ hfun,sumMap_add,sum_delta M U _ _ hn hu,
      sum_delta M U _ _ hn hv]
  rfl

-- Actual unsigned incidence sums, then signed summation over the full vertex list.
-- Edge occurrences (including a parallel duplicate) are counted separately.
theorem signed_incidence_identity (U : List V) (s : V → Bool)
    (L : List (Labelled V A)) (hn : U.Nodup)
    (hend : ∀ ea ∈ L, ea.1.1 ∈ U ∧ ea.1.2 ∈ U) :
    M.totalSigned U s L = M.sumMap (M.edgeSigned s) L := by
  induction L with
  | nil =>
    unfold totalSigned
    rw [sumMap]
    apply sumMap_zero
    intro v _
    simp [weight,sumMap,signed_zero]
  | cons ea L ih =>
    have ht : ∀ eb ∈ L, eb.1.1 ∈ U ∧ eb.1.2 ∈ U := by
      intro eb he
      exact hend eb (by simp [he])
    have h := hend ea (by simp)
    unfold totalSigned at *
    have hfun : ∀ v ∈ U,
      M.signed s v (M.weight (ea :: L) v) =
        M.add (M.signed s v (M.contribution ea v)) (M.signed s v (M.weight L v)) := by
      intro v _
      simp only [weight,sumMap,signed_add]
    rw [sumMap_congr M U _ _ hfun,sumMap_add,
        sum_signed_contribution M U s ea hn h.1 h.2,ih ht,sumMap]

theorem cross_edge_zero (s : V → Bool) (ea : Labelled V A)
    (h : s ea.1.1 ≠ s ea.1.2) : M.edgeSigned s ea = M.zero := by
  unfold edgeSigned signed
  cases h1 : s ea.1.1 <;> cases h2 : s ea.1.2 <;> simp_all [M.add_neg,neg_add_self]

theorem merge_weights (e : Edge V) (p p' : A) (L : List (Labelled V A)) (v : V) :
    M.weight ((e,M.add p p') :: L) v = M.weight ((e,p) :: (e,p') :: L) v := by
  simp only [weight,sumMap,contribution]
  by_cases hu : e.1 = v <;> by_cases hv : e.2 = v <;>
    simp [hu,hv,M.zero_add,add_zero] <;> ac_rfl

-- The exact duplicated-edge merger. The residual has nonzero signed total,
-- not merely a nonzero individual edge label. No division by 2 is assumed.
theorem duplicate_merge_nonzero (U : List V) (s : V → Bool) (e : Edge V)
    (p p' : A) (L : List (Labelled V A)) (hn : U.Nodup)
    (hu : e.1 ∈ U) (hv : e.2 ∈ U)
    (hend : ∀ ea ∈ L, ea.1.1 ∈ U ∧ ea.1.2 ∈ U)
    (hsu : s e.1 = true) (hsv : s e.2 = true)
    (hcross : ∀ ea ∈ L, s ea.1.1 ≠ s ea.1.2)
    (h : M.totalSigned U s ((e,p) :: (e,p') :: L) ≠ M.zero) :
    M.add p p' ≠ M.zero ∧
      ∀ v, M.weight ((e,M.add p p') :: L) v = M.weight ((e,p) :: (e,p') :: L) v := by
  have hall : ∀ ea ∈ (e,p) :: (e,p') :: L, ea.1.1 ∈ U ∧ ea.1.2 ∈ U := by
    intro ea he
    simp only [List.mem_cons] at he
    rcases he with rfl | rfl | he
    · exact ⟨hu,hv⟩
    · exact ⟨hu,hv⟩
    · exact hend ea he
  have hz : M.sumMap (M.edgeSigned s) L = M.zero := by
    apply sumMap_zero
    intro ea he
    exact cross_edge_zero M s ea (hcross ea he)
  rw [signed_incidence_identity M U s _ hn hall] at h
  simp only [sumMap,edgeSigned,signed,hsu,hsv,if_true,hz,add_zero] at h
  refine ⟨?_,merge_weights M e p p' L⟩
  intro hp
  apply h
  calc
    M.add (M.add p p) (M.add p' p') = M.add (M.add p p') (M.add p p') := by ac_rfl
    _ = M.zero := by rw [hp,M.zero_add]

#print axioms signed_incidence_identity
#print axioms merge_weights
#print axioms duplicate_merge_nonzero
end GroupOps
end IncidenceMergeAgent54
