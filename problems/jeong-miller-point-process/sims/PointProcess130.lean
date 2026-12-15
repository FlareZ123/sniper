import Std

/-! Finite combinatorial lemmas for the Jeong--Miller component fluctuation proof.
No measure-theoretic or asymptotic theorem is claimed by this file. -/
namespace PointProcess130

variable {L V : Type}

-- Representation labels may be distinct even when their grounds coincide.
def Occupied (ground : L → List V) (A : V → Prop) (T : List L) : Prop :=
  ∀ e ∈ T, ∀ v ∈ ground e, A v

def Touch (ground : L → List V) (e f : L) : Prop :=
  ∃ v, v ∈ ground e ∧ v ∈ ground f

def Extends (ground : L → List V) (T : List L) (e : L) : Prop :=
  e ∉ T ∧ ∃ f ∈ T, Touch ground e f

def BadTree (ground : L → List V) (labels : List L)
    (A : V → Prop) (T : List L) : Prop :=
  ∃ e ∈ labels, Extends ground T e ∧ Occupied ground A (e :: T)

def Force (A : V → Prop) (x : V) : V → Prop := fun v => v = x ∨ A v

def Vacant (A : V → Prop) (x : V) : V → Prop := fun v => v ≠ x ∧ A v

inductive GrowingConnected (ground : L → List V) : List L → Prop where
  | single (e : L) : GrowingConnected ground [e]
  | add {T : List L} {e : L} : GrowingConnected ground T →
      Extends ground T e → GrowingConnected ground (e :: T)

theorem occupied_mono {ground : L → List V} {A B : V → Prop}
    {T : List L} (hab : ∀ v, A v → B v) (ha : Occupied ground A T) :
    Occupied ground B T := by
  intro e he v hv
  exact hab v (ha e he v hv)

theorem bad_mono {ground : L → List V} {labels : List L} {A B : V → Prop}
    {T : List L} (hab : ∀ v, A v → B v) (ha : BadTree ground labels A T) :
    BadTree ground labels B T := by
  obtain ⟨e, he, hx, ho⟩ := ha
  exact ⟨e, he, hx, occupied_mono hab ho⟩

-- The exact one-site perturbation used for the Efron--Stein estimate:
-- a newly bad tree has an occurring one-label extension through the changed site.
theorem toggle_witness {ground : L → List V} {labels T : List L}
    {A : V → Prop} {x : V}
    (hconn : GrowingConnected ground T) (hnd : T.Nodup)
    (hnew : BadTree ground labels (Force A x) T)
    (hold : ¬ BadTree ground labels (Vacant A x) T) :
    ∃ e ∈ labels, Extends ground T e ∧
      (e :: T).Nodup ∧ (e :: T).length = T.length + 1 ∧
      GrowingConnected ground (e :: T) ∧
      Occupied ground (Force A x) (e :: T) ∧
      ∃ f ∈ e :: T, x ∈ ground f := by
  classical
  obtain ⟨e, he, hx, ho⟩ := hnew
  refine ⟨e, he, hx, List.nodup_cons.mpr ⟨hx.1, hnd⟩, rfl,
    GrowingConnected.add hconn hx, ho, ?_⟩
  apply Classical.byContradiction
  intro hn
  apply hold
  refine ⟨e, he, hx, ?_⟩
  intro f hf v hv
  have hne : v ≠ x := by
    intro eq
    apply hn
    exact ⟨f, hf, eq ▸ hv⟩
  exact ⟨hne, (ho f hf v hv).resolve_left hne⟩

-- Degree-one ground sites in an incidence forest.  A selected s-row
-- forest has sh incidences, and s(h-1)+c distinct ground sites.
def leafCount (degrees : List Nat) : Nat := degrees.countP (· == 1)

theorem degree_sum_bound (degrees : List Nat)
    (hp : ∀ d ∈ degrees, 1 ≤ d) :
    2 * degrees.length ≤ degrees.sum + leafCount degrees := by
  induction degrees with
  | nil => simp [leafCount]
  | cons d ds ih =>
    have hd := hp d (by simp)
    have hs := ih (fun a ha => hp a (by simp [ha]))
    simp only [List.length_cons, List.sum_cons, leafCount, List.countP_cons] at *
    by_cases h : d = 1
    · simp [h]; omega
    · have h2 : 2 ≤ d := by omega
      simp [h]; omega

theorem forest_leaf_bound (h s c : Nat) (degrees : List Nat)
    (hh : 2 ≤ h) (hp : ∀ d ∈ degrees, 1 ≤ d)
    (hv : degrees.length = s * (h - 1) + c)
    (hi : degrees.sum = s * h) :
    s * (h - 2) + 2 * c ≤ leafCount degrees := by
  have hb := degree_sum_bound degrees hp
  rw [hv, hi] at hb
  have eh : h = (h - 2) + 2 := by omega
  have eh1 : h - 1 = (h - 2) + 1 := by omega
  rw [eh1] at hb
  have em : s * (h - 2 + 1) = s * (h - 2) + s := by rw [Nat.mul_add, Nat.mul_one]
  rw [em] at hb
  have es : s * h = s * (h - 2) + 2 * s := by
    calc
      s * h = s * ((h - 2) + 2) := congrArg (s * ·) eh
      _ = s * (h - 2) + 2 * s := by rw [Nat.mul_add, Nat.mul_comm s 2]
  rw [es] at hb
  omega

theorem multirow_support_gt_h (h s c : Nat) (hh : 3 ≤ h)
    (hs : 2 ≤ s) (hc : 1 ≤ c) : h < s * (h - 2) + 2 * c := by
  have h2 := Nat.mul_le_mul_right (h - 2) hs
  omega

-- A forest component with t+1 distinct labels has at most t+1
-- canonical t-label deletions (the list may enumerate duplicates).
def deletions [DecidableEq L] (C : List L) : List (List L) :=
  C.map (fun e => C.erase e)

theorem deletion_count [DecidableEq L] (C : List L) :
    (deletions C).length = C.length := by simp [deletions]

theorem deletion_member [DecidableEq L] {C : List L} {e : L} (he : e ∈ C) :
    C.erase e ∈ deletions C := by
  simp [deletions, List.mem_map]
  exact ⟨e, he, rfl⟩

theorem deletion_size [DecidableEq L] {C : List L} {e : L} (he : e ∈ C) :
    (C.erase e).length + 1 = C.length := by
  have h := List.length_erase_of_mem he
  have hn : C.length > 0 := by
    cases C with
    | nil => simp at he
    | cons a t => simp
  omega

-- Pair incidence multiplicities: the shared-site weight in the
-- squared toggle bound is at most the size of either witness ground.
theorem shared_site_bound [DecidableEq V] (U W : List V) :
    (U.filter (fun x => W.contains x)).length ≤ U.length :=
  List.length_filter_le _ _

#print axioms occupied_mono
#print axioms bad_mono
#print axioms toggle_witness
#print axioms degree_sum_bound
#print axioms forest_leaf_bound
#print axioms multirow_support_gt_h
#print axioms deletion_count
#print axioms deletion_member
#print axioms deletion_size
#print axioms shared_site_bound
end PointProcess130
