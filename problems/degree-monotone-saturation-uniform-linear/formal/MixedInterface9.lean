/-
Exact mixed cubic/quartic saturation interface, Agent 9, 2026-12-14.
Lean 4.36.0-rc2; import Std only.

Main declaration: MixedInterface9.source_saturation_interface_iff.
It is an arbitrary-order equivalence for literal simple undirected graphs on
Fin n, with actual neighbor counts and actual degree recomputation after each
nonedge insertion. It retains all source Hamilton-path and insertion quantifiers
and formally proves the increasing/decreasing orientation bridge.

This file proves the exact reduction, not the nonexistence of all graphs in the
remaining mixed branch or a complete solution of CLZ Problem 8.
Reproduce with:
  lean --error=hasSorry -DwarningAsError=true MixedInterface9.lean
-/
import Std
set_option linter.unusedVariables false
set_option linter.unusedSimpArgs false

namespace MixedInterface9

/-- A spanning simple ordered path on exactly n vertices.  Coverage is over the
whole vertex type, not a selected subset or a supplied finite list. -/
structure Hamilton {V : Type} (n : Nat) (E : V → V → Prop) where
  vertex : Nat → V
  injective : ∀ i j, i < n → j < n → vertex i = vertex j → i = j
  covers : ∀ v, ∃ i, i < n ∧ vertex i = v
  step : ∀ i, i + 1 < n → E (vertex i) (vertex (i + 1))

/-- Weak increase of the actual graph degrees along the ordered path. -/
def Increasing {V : Type} {n : Nat} {E : V → V → Prop}
    (P : Hamilton n E) (degree : V → Nat) : Prop :=
  ∀ i j, i ≤ j → j < n → degree (P.vertex i) ≤ degree (P.vertex j)

/-- Add one undirected edge, retaining every old edge. -/
def Insert {V : Type} (E : V → V → Prop) (a x : V) (u v : V) : Prop :=
  E u v ∨ (u = a ∧ v = x) ∨ (u = x ∧ v = a)

def OldDegree {V : Type} [DecidableEq V] (a b : V) (v : V) : Nat :=
  if v = a ∨ v = b then 3 else 4

def MixedDegree {V : Type} [DecidableEq V] (b x : V) (v : V) : Nat :=
  if v = b then 3 else if v = x then 5 else 4

private theorem mixed_degree_ge_four {V : Type} [DecidableEq V]
    {b x v : V} (h : v ≠ b) : 4 ≤ MixedDegree b x v := by
  simp only [MixedDegree, ite_eq_right h]
  split <;> omega

private theorem mixed_degree_le_four {V : Type} [DecidableEq V]
    {b x v : V} (h : v ≠ x) : MixedDegree b x v ≤ 4 := by
  simp only [MixedDegree]
  split <;> simp_all

/-- The unique unpromoted cubic vertex is first, and the unique degree-five
vertex is last.  This holds for arbitrary graph order and actual path coverage. -/
theorem mixed_extremes {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {b x : V}
    (hn : 0 < n) (hbx : b ≠ x) (P : Hamilton n E)
    (hm : Increasing P (MixedDegree b x)) :
    P.vertex 0 = b ∧ P.vertex (n - 1) = x := by
  obtain ⟨ib, hib, heqb⟩ := P.covers b
  have hfirst : P.vertex 0 = b := by
    by_cases h : P.vertex 0 = b
    · exact h
    · exfalso
      have hl := mixed_degree_ge_four (x := x) h
      have hle := hm 0 ib (by omega) hib
      have hb : MixedDegree b x (P.vertex ib) = 3 := by simp [heqb, MixedDegree]
      omega
  obtain ⟨ix, hix, heqx⟩ := P.covers x
  have hlast : P.vertex (n - 1) = x := by
    by_cases h : P.vertex (n - 1) = x
    · exact h
    · exfalso
      have hr := mixed_degree_le_four (b := b) h
      have hle := hm ix (n-1) (by omega) (by omega)
      have hx : MixedDegree b x (P.vertex ix) = 5 := by
        simp [heqx, MixedDegree, Ne.symm hbx]
      omega
  exact ⟨hfirst, hlast⟩

private theorem position_not_b {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {b : V}
    (P : Hamilton n E) (hfirst : P.vertex 0 = b)
    {i : Nat} (hi : i < n) (hpos : 0 < i) : P.vertex i ≠ b := by
  intro h
  have heq : P.vertex i = P.vertex 0 := by simp [h, hfirst]
  have := P.injective i 0 hi (by omega) heq
  omega

private theorem position_not_x {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {x : V}
    (P : Hamilton n E) (hlast : P.vertex (n - 1) = x)
    {i : Nat} (hi : i + 1 < n) : P.vertex i ≠ x := by
  intro h
  have heq : P.vertex i = P.vertex (n-1) := by simp [h, hlast]
  have := P.injective i (n-1) (by omega) (by omega) heq
  omega

/-- If a mixed-insertion witness starts b,a, it is already an old increasing
Hamilton path.  The newly inserted a-x edge is not used, because x is last and
the second position cannot be adjacent in the ordering to the last position. -/
theorem restore_if_second {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {a b x : V}
    (hn : 4 ≤ n) (hab : a ≠ b) (hax : a ≠ x) (hbx : b ≠ x)
    (P : Hamilton n (Insert E a x))
    (hm : Increasing P (MixedDegree b x)) (hsecond : P.vertex 1 = a) :
    ∃ Q : Hamilton n E, Increasing Q (OldDegree a b) := by
  obtain ⟨hfirst,hlast⟩ := mixed_extremes (by omega) hbx P hm
  have hstep : ∀ i, i + 1 < n → E (P.vertex i) (P.vertex (i+1)) := by
    intro i hi
    rcases P.step i hi with hold | ⟨ha,hx⟩ | ⟨hx,ha⟩
    · exact hold
    · have hia : i = 1 := P.injective i 1 (by omega) (by omega) (by simp [ha,hsecond])
      have hix : i+1 = n-1 := P.injective (i+1) (n-1) hi (by omega) (by simp [hx,hlast])
      omega
    · have hix : i = n-1 := P.injective i (n-1) (by omega) (by omega) (by simp [hx,hlast])
      omega
  let Q : Hamilton n E := ⟨P.vertex,P.injective,P.covers,hstep⟩
  refine ⟨Q, ?_⟩
  intro i j hij hj
  change OldDegree a b (P.vertex i) ≤ OldDegree a b (P.vertex j)
  have hi : i < n := by omega
  by_cases hjlow : P.vertex j = a ∨ P.vertex j = b
  · have hjpos : j = 0 ∨ j = 1 := by
      rcases hjlow with hja | hjb
      · right
        exact P.injective j 1 hj (by omega) (by simp [hja,hsecond])
      · left
        exact P.injective j 0 hj (by omega) (by simp [hjb,hfirst])
    have hipos : i = 0 ∨ i = 1 := by omega
    have hilow : P.vertex i = a ∨ P.vertex i = b := by
      rcases hipos with rfl | rfl
      · exact Or.inr hfirst
      · exact Or.inl hsecond
    simp [OldDegree, hjlow, hilow]
  · simp only [OldDegree, ite_eq_right hjlow]
    split <;> omega

/-- Under original nonexistence, the promoted cubic vertex occurs neither
first nor second in any new witness.  This is the key nontrivial interface gate. -/
theorem mixed_position_gate {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {a b x : V}
    (hn : 4 ≤ n) (hab : a ≠ b) (hax : a ≠ x) (hbx : b ≠ x)
    (hno : ¬ ∃ Q : Hamilton n E, Increasing Q (OldDegree a b))
    (P : Hamilton n (Insert E a x))
    (hm : Increasing P (MixedDegree b x)) :
    ∃ i, 2 ≤ i ∧ i + 1 < n ∧ P.vertex i = a := by
  obtain ⟨hfirst,hlast⟩ := mixed_extremes (by omega) hbx P hm
  obtain ⟨i,hi,hia⟩ := P.covers a
  have hnot0 : i ≠ 0 := by
    intro e
    have hia0 : P.vertex 0 = a := by simpa [e] using hia
    have : a = b := hia0.symm.trans hfirst
    exact hab this
  have hnot1 : i ≠ 1 := by
    intro e
    have hsecond : P.vertex 1 = a := by simpa [e] using hia
    exact hno (restore_if_second hn hab hax hbx P hm hsecond)
  have hnotlast : i ≠ n-1 := by
    intro e
    have hial : P.vertex (n-1) = a := by simpa [e] using hia
    have : a = x := hial.symm.trans hlast
    exact hax this
  exact ⟨i,by omega,by omega,hia⟩

/-- Literal finite-graph degree: count neighbors among every vertex of Fin n. -/
def Degree {n : Nat} (E : Fin n → Fin n → Bool) (v : Fin n) : Nat :=
  (List.finRange n).countP (E v)

def InsertBool {n : Nat} (E : Fin n → Fin n → Bool) (a x u v : Fin n) : Bool :=
  E u v || decide ((u = a ∧ v = x) ∨ (u = x ∧ v = a))

private theorem countP_add_point {V : Type} [DecidableEq V]
    (l : List V) (x : V) (f : V → Bool)
    (hnd : l.Nodup) (hx : x ∈ l) (hfx : f x = false) :
    l.countP (fun v => f v || decide (v = x)) = l.countP f + 1 := by
  induction l with
  | nil => simp at hx
  | cons y ys ih =>
    obtain ⟨hynot,hys⟩ := List.nodup_cons.mp hnd
    by_cases hxy : y = x
    · subst y
      have heq : ys.countP (fun v => f v || decide (v = x)) = ys.countP f := by
        apply List.countP_congr
        intro v hv
        have hvx : v ≠ x := by intro e; subst v; exact hynot hv
        simp [hvx]
      simp [List.countP_cons, hfx, heq]
    · have hxy' : x ≠ y := Ne.symm hxy
      have hxys : x ∈ ys := by simpa [List.mem_cons, hxy'] using hx
      have hi := ih hys hxys
      simp only [List.countP_cons]
      simp [hxy, hi]
      omega

/-- Exact degree recomputation after inserting a nonedge. No degree profile is
assumed for the new graph; it is derived from the counted old adjacency. -/
theorem degree_insert {n : Nat} (E : Fin n → Fin n → Bool)
    {a x : Fin n} (hax : a ≠ x) (hax0 : E a x = false) (hxa0 : E x a = false)
    (v : Fin n) :
    Degree (InsertBool E a x) v = Degree E v + if v = a ∨ v = x then 1 else 0 := by
  by_cases hva : v = a
  · subst v
    have heq : Degree (InsertBool E a x) a =
        (List.finRange n).countP (fun w => E a w || decide (w = x)) := by
      apply List.countP_congr
      intro w hw
      simp [InsertBool, hax]
    rw [heq]
    simpa [Degree] using countP_add_point (List.finRange n) x (E a)
      (List.nodup_finRange n) (List.mem_finRange x) hax0
  · by_cases hvx : v = x
    · subst v
      have heq : Degree (InsertBool E a x) x =
          (List.finRange n).countP (fun w => E x w || decide (w = a)) := by
        apply List.countP_congr
        intro w hw
        simp [InsertBool, Ne.symm hax]
      rw [heq]
      simpa [Degree] using countP_add_point (List.finRange n) a (E x)
        (List.nodup_finRange n) (List.mem_finRange a) hxa0
    · have heq : Degree (InsertBool E a x) v = Degree E v := by
        apply List.countP_congr
        intro w hw
        simp [InsertBool, hva, hvx]
      simp [heq, hva, hvx]

theorem inserted_relation {n : Nat} (E : Fin n → Fin n → Bool)
    (a x u v : Fin n) :
    InsertBool E a x u v = true ↔ Insert (fun r s => E r s = true) a x u v := by
  simp [InsertBool, Insert, Bool.or_eq_true, or_assoc]

/-- The advertised 3/4/5 profile follows from the actual counted degree and a
missing mixed edge, rather than being an extra assumption on the new graph. -/
theorem mixed_degree_profile {n : Nat} (E : Fin n → Fin n → Bool)
    {a b x : Fin n} (hab : a ≠ b) (hax : a ≠ x) (hbx : b ≠ x)
    (hax0 : E a x = false) (hxa0 : E x a = false)
    (hprofile : ∀ v, Degree E v = OldDegree a b v) :
    ∀ v, Degree (InsertBool E a x) v = MixedDegree b x v := by
  intro v
  rw [degree_insert E hax hax0 hxa0 v, hprofile v]
  by_cases hva : v = a
  · subst v
    simp [OldDegree, MixedDegree, hab, hax]
  · by_cases hvb : v = b
    · subst v
      simp [OldDegree, MixedDegree, Ne.symm hab, hbx]
    · by_cases hvx : v = x
      · subst v
        simp [OldDegree, MixedDegree, Ne.symm hax, Ne.symm hbx]
      · simp [OldDegree, MixedDegree, hva, hvb, hvx]

/-- An ordered simple path whose vertex set is exactly S.  Empty paths are
allowed only when S is empty; all finite-cardinality information is explicit. -/
structure PathOn {V : Type} (length : Nat) (E : V → V → Prop) (S : V → Prop) where
  vertex : Nat → V
  injective : ∀ i j, i < length → j < length → vertex i = vertex j → i = j
  support : ∀ v, S v ↔ ∃ i, i < length ∧ vertex i = v
  step : ∀ i, i + 1 < length → E (vertex i) (vertex (i+1))

/-- Two disjoint nonempty simple paths covering exactly S, with prescribed
sizes that sum to the known number of vertices. -/
structure TwoPathCover {V : Type} (leftLength rightLength : Nat)
    (E : V → V → Prop) (S : V → Prop) where
  left : Nat → V
  right : Nat → V
  left_pos : 0 < leftLength
  right_pos : 0 < rightLength
  left_injective : ∀ i j, i < leftLength → j < leftLength → left i = left j → i = j
  right_injective : ∀ i j, i < rightLength → j < rightLength → right i = right j → i = j
  disjoint : ∀ i j, i < leftLength → j < rightLength → left i ≠ right j
  support : ∀ v, S v ↔
    (∃ i, i < leftLength ∧ left i = v) ∨ (∃ j, j < rightLength ∧ right j = v)
  left_step : ∀ i, i+1 < leftLength → E (left i) (left (i+1))
  right_step : ∀ i, i+1 < rightLength → E (right i) (right (i+1))

private theorem vertex_ne_of_index_ne {V : Type} {n : Nat} {E : V → V → Prop}
    (P : Hamilton n E) {i j : Nat} {v : V}
    (hi : i < n) (hj : j < n) (hji : i ≠ j) (hv : P.vertex j = v) :
    P.vertex i ≠ v := by
  intro h
  exact hji (P.injective i j hi hj (h.trans hv.symm))

private theorem old_away_a {V : Type} {E : V → V → Prop} {a x u v : V}
    (h : Insert E a x u v) (hua : u ≠ a) (hva : v ≠ a) : E u v := by
  rcases h with he | ⟨hu,_⟩ | ⟨_,hv⟩
  · exact he
  · exact False.elim (hua hu)
  · exact False.elim (hva hv)

/-- The terminal-new-edge branch is a spanning path of H-x, with one endpoint
at an old b-neighbor and the other at an old a-neighbor. -/
theorem terminal_path_certificate {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {a b x : V}
    (hn : 4 ≤ n) (hab : a ≠ b) (hax : a ≠ x) (hbx : b ≠ x)
    (P : Hamilton n (Insert E a x))
    (hfirst : P.vertex 0 = b) (hlast : P.vertex (n-1) = x)
    (ha : P.vertex (n-2) = a) :
    ∃ Q : PathOn (n-3) E (fun v => v ≠ a ∧ v ≠ b ∧ v ≠ x),
      E b (Q.vertex 0) ∧ E (Q.vertex (n-4)) a := by
  have nea : ∀ j, j+2 < n → P.vertex j ≠ a := by
    intro j hj
    exact vertex_ne_of_index_ne P (by omega) (by omega) (by omega) ha
  have neb : ∀ j, 0 < j → j < n → P.vertex j ≠ b := by
    intro j hj hjn
    exact vertex_ne_of_index_ne P hjn (by omega) (by omega) hfirst
  have nex : ∀ j, j+1 < n → P.vertex j ≠ x := by
    intro j hj
    exact vertex_ne_of_index_ne P (by omega) (by omega) (by omega) hlast
  let q := fun i => P.vertex (i+1)
  have qinj : ∀ i j, i < n-3 → j < n-3 → q i = q j → i = j := by
    intro i j hi hj he
    have he' : P.vertex (i+1) = P.vertex (j+1) := he
    have := P.injective (i+1) (j+1) (by omega) (by omega) he'
    omega
  have qsupport : ∀ v, (v ≠ a ∧ v ≠ b ∧ v ≠ x) ↔
      ∃ i, i < n-3 ∧ q i = v := by
    intro v
    constructor
    · intro ⟨hva,hvb,hvx⟩
      obtain ⟨j,hj,hjv⟩ := P.covers v
      have hj0 : j ≠ 0 := by
        intro e
        exact hvb (hjv.symm.trans (by simpa [e] using hfirst))
      have hja : j ≠ n-2 := by
        intro e
        exact hva (hjv.symm.trans (by simpa [e] using ha))
      have hjx : j ≠ n-1 := by
        intro e
        exact hvx (hjv.symm.trans (by simpa [e] using hlast))
      refine ⟨j-1,by omega,?_⟩
      change P.vertex (j-1+1) = v
      simpa [Nat.sub_add_cancel (by omega : 1 ≤ j)] using hjv
    · rintro ⟨i,hi,hiv⟩
      have hq : P.vertex (i+1) = v := hiv
      exact ⟨fun h => nea (i+1) (by omega) (hq.trans h),
        fun h => neb (i+1) (by omega) (by omega) (hq.trans h),
        fun h => nex (i+1) (by omega) (hq.trans h)⟩
  have qstep : ∀ i, i+1 < n-3 → E (q i) (q (i+1)) := by
    intro i hi
    exact old_away_a (P.step (i+1) (by omega))
      (nea (i+1) (by omega)) (nea (i+1+1) (by omega))
  let Q : PathOn (n-3) E (fun v => v ≠ a ∧ v ≠ b ∧ v ≠ x) :=
    ⟨q,qinj,qsupport,qstep⟩
  refine ⟨Q,?_,?_⟩
  · have hs := P.step 0 (by omega)
    change E b (P.vertex (0+1))
    rw [hfirst] at hs
    rcases hs with he | ⟨hba,_⟩ | ⟨hbx',_⟩
    · exact he
    · exact False.elim (hab hba.symm)
    · exact False.elim (hbx hbx')
  · have heq : n-3+1 = n-2 := by omega
    have hs := P.step (n-3) (by omega)
    rw [heq,ha] at hs
    have hpa : E (P.vertex (n-3)) a := by
      rcases hs with he | ⟨_,hxa⟩ | ⟨hpx,_⟩
      · exact he
      · exact False.elim (hax hxa)
      · exact False.elim (nex (n-3) (by omega) hpx)
    change E (P.vertex (n-4+1)) a
    simpa [show n-4+1 = n-3 by omega] using hpa

/-- If a is internal to the middle-degree block, deleting a yields two old
H-paths, disjoint and exhaustive: B--A and A--x. -/
theorem internal_cover_certificate {V : Type} [DecidableEq V]
    {n k : Nat} {E : V → V → Prop} {a b x : V}
    (hn : 4 ≤ n) (hk : 2 ≤ k) (hkn : k+2 < n)
    (hab : a ≠ b) (hax : a ≠ x) (hbx : b ≠ x)
    (P : Hamilton n (Insert E a x))
    (hfirst : P.vertex 0 = b) (hlast : P.vertex (n-1) = x)
    (ha : P.vertex k = a) :
    ∃ Q : TwoPathCover (k-1) (n-k-1) E (fun v => v ≠ a ∧ v ≠ b),
      E b (Q.left 0) ∧ E (Q.left (k-2)) a ∧
      E a (Q.right 0) ∧ Q.right (n-k-2) = x := by
  have nea : ∀ j, j < n → j ≠ k → P.vertex j ≠ a := by
    intro j hj hjk
    exact vertex_ne_of_index_ne P hj (by omega) hjk ha
  have neb : ∀ j, 0 < j → j < n → P.vertex j ≠ b := by
    intro j hj hjn
    exact vertex_ne_of_index_ne P hjn (by omega) (by omega) hfirst
  have nex : ∀ j, j+1 < n → P.vertex j ≠ x := by
    intro j hj
    exact vertex_ne_of_index_ne P (by omega) (by omega) (by omega) hlast
  let l := fun i => P.vertex (i+1)
  let r := fun j => P.vertex (j+k+1)
  have linj : ∀ i j, i < k-1 → j < k-1 → l i = l j → i = j := by
    intro i j hi hj he
    have hh := P.injective (i+1) (j+1) (by omega) (by omega) he
    omega
  have rinj : ∀ i j, i < n-k-1 → j < n-k-1 → r i = r j → i = j := by
    intro i j hi hj he
    have hh := P.injective (i+k+1) (j+k+1) (by omega) (by omega) he
    omega
  have disj : ∀ i j, i < k-1 → j < n-k-1 → l i ≠ r j := by
    intro i j hi hj he
    have hh := P.injective (i+1) (j+k+1) (by omega) (by omega) he
    omega
  have sup : ∀ v, (v ≠ a ∧ v ≠ b) ↔
      (∃ i, i < k-1 ∧ l i = v) ∨ (∃ j, j < n-k-1 ∧ r j = v) := by
    intro v
    constructor
    · intro ⟨hva,hvb⟩
      obtain ⟨j,hj,hjv⟩ := P.covers v
      have hj0 : j ≠ 0 := by
        intro e
        exact hvb (hjv.symm.trans (by simpa [e] using hfirst))
      have hjk : j ≠ k := by
        intro e
        exact hva (hjv.symm.trans (by simpa [e] using ha))
      by_cases hjlt : j < k
      · left
        refine ⟨j-1,by omega,?_⟩
        change P.vertex (j-1+1) = v
        simpa [show j-1+1=j by omega] using hjv
      · right
        refine ⟨j-k-1,by omega,?_⟩
        change P.vertex (j-k-1+k+1) = v
        simpa [show j-k-1+k+1=j by omega] using hjv
    · intro hv
      rcases hv with ⟨i,hi,hiv⟩ | ⟨j,hj,hjv⟩
      · have hv' : P.vertex (i+1) = v := hiv
        exact ⟨fun h => nea (i+1) (by omega) (by omega) (hv'.trans h),
          fun h => neb (i+1) (by omega) (by omega) (hv'.trans h)⟩
      · have hv' : P.vertex (j+k+1) = v := hjv
        exact ⟨fun h => nea (j+k+1) (by omega) (by omega) (hv'.trans h),
          fun h => neb (j+k+1) (by omega) (by omega) (hv'.trans h)⟩
  have ls : ∀ i, i+1 < k-1 → E (l i) (l (i+1)) := by
    intro i hi
    exact old_away_a (P.step (i+1) (by omega))
      (nea (i+1) (by omega) (by omega))
      (nea (i+1+1) (by omega) (by omega))
  have rs : ∀ i, i+1 < n-k-1 → E (r i) (r (i+1)) := by
    intro i hi
    have hs := old_away_a (P.step (i+k+1) (by omega))
      (nea (i+k+1) (by omega) (by omega))
      (nea (i+k+1+1) (by omega) (by omega))
    change E (P.vertex (i+k+1)) (P.vertex (i+1+k+1))
    simpa [Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using hs
  let Q : TwoPathCover (k-1) (n-k-1) E (fun v => v ≠ a ∧ v ≠ b) :=
    ⟨l,r,by omega,by omega,linj,rinj,disj,sup,ls,rs⟩
  refine ⟨Q,?_,?_,?_,?_⟩
  · have hs := P.step 0 (by omega)
    rw [hfirst] at hs
    change E b (P.vertex 1)
    rcases hs with he | ⟨hba,_⟩ | ⟨hbx',_⟩
    · exact he
    · exact False.elim (hab hba.symm)
    · exact False.elim (hbx hbx')
  · have hs := P.step (k-1) (by omega)
    rw [show k-1+1=k by omega,ha] at hs
    have he : E (P.vertex (k-1)) a := by
      rcases hs with he | ⟨_,hxa⟩ | ⟨hpx,_⟩
      · exact he
      · exact False.elim (hax hxa)
      · exact False.elim (nex (k-1) (by omega) hpx)
    change E (P.vertex (k-2+1)) a
    simpa [show k-2+1=k-1 by omega] using he
  · have hs := P.step k (by omega)
    rw [ha] at hs
    change E a (P.vertex (0+k+1))
    simp only [Nat.zero_add]
    rcases hs with he | ⟨_,hpx⟩ | ⟨hax',_⟩
    · exact he
    · exact False.elim (nex (k+1) (by omega) hpx)
    · exact False.elim (hax hax')
  · change P.vertex (n-k-2+k+1) = x
    simpa [show n-k-2+k+1=n-1 by omega] using hlast

/-- Complete necessity dichotomy for the mixed insertion a-x. The two cases
are literal paths in the old induced upper graph, not assumed abstract states. -/
theorem mixed_interface_necessary {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {a b x : V}
    (hn : 4 ≤ n) (hab : a ≠ b) (hax : a ≠ x) (hbx : b ≠ x)
    (hno : ¬ ∃ Q : Hamilton n E, Increasing Q (OldDegree a b))
    (P : Hamilton n (Insert E a x))
    (hm : Increasing P (MixedDegree b x)) :
    (∃ Q : PathOn (n-3) E (fun v => v ≠ a ∧ v ≠ b ∧ v ≠ x),
      E b (Q.vertex 0) ∧ E (Q.vertex (n-4)) a) ∨
    (∃ k, 2 ≤ k ∧ k+2 < n ∧
      ∃ Q : TwoPathCover (k-1) (n-k-1) E (fun v => v ≠ a ∧ v ≠ b),
        E b (Q.left 0) ∧ E (Q.left (k-2)) a ∧
        E a (Q.right 0) ∧ Q.right (n-k-2) = x) := by
  obtain ⟨hfirst,hlast⟩ := mixed_extremes (by omega) hbx P hm
  obtain ⟨k,hk,hkn,hka⟩ := mixed_position_gate hn hab hax hbx hno P hm
  by_cases hkt : k = n-2
  · left
    exact terminal_path_certificate hn hab hax hbx P hfirst hlast (by simpa [hkt] using hka)
  · right
    refine ⟨k,hk,by omega,?_⟩
    exact internal_cover_certificate hn hk (by omega) hab hax hbx P hfirst hlast hka

/-- With this recomputed profile, the endpoint positions characterize
monotonicity: everything strictly between b and x has degree four. -/
theorem increasing_of_mixed_positions {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {b x : V}
    (hn : 2 ≤ n) (hbx : b ≠ x) (P : Hamilton n E)
    (hfirst : P.vertex 0 = b) (hlast : P.vertex (n-1) = x) :
    Increasing P (MixedDegree b x) := by
  have atdeg : ∀ i, i < n → MixedDegree b x (P.vertex i) =
      if i = 0 then 3 else if i = n-1 then 5 else 4 := by
    intro i hi
    by_cases hi0 : i = 0
    · subst i
      simp [hfirst,MixedDegree]
    · have hnotb := vertex_ne_of_index_ne P hi (by omega) hi0 hfirst
      by_cases hil : i = n-1
      · subst i
        simp [hlast,MixedDegree,Ne.symm hbx,show n-1≠0 by omega]
      · have hnotx := vertex_ne_of_index_ne P hi (by omega) hil hlast
        simp [MixedDegree,hnotb,hnotx,hi0,hil]
  intro i j hij hj
  rw [atdeg i (by omega),atdeg j hj]
  have hnl : n-1≠0 := by omega
  by_cases hi0 : i=0 <;> by_cases hil : i=n-1 <;>
    by_cases hj0 : j=0 <;> by_cases hjl : j=n-1 <;>
    simp [hi0,hil,hj0,hjl,hnl] <;> omega

private theorem terminal_certificate_sufficient {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {a b x : V}
    (hn : 4 ≤ n) (hab : a ≠ b) (hax : a ≠ x) (hbx : b ≠ x)
    (Q : PathOn (n-3) E (fun v => v ≠ a ∧ v ≠ b ∧ v ≠ x))
    (hqfirst : E b (Q.vertex 0)) (hqlast : E (Q.vertex (n-4)) a) :
    ∃ P : Hamilton n (Insert E a x), Increasing P (MixedDegree b x) := by
  let p := fun i => if i=0 then b else if i<n-2 then Q.vertex (i-1)
    else if i=n-2 then a else x
  have qgood : ∀ i, i<n-3 → Q.vertex i ≠ a ∧ Q.vertex i ≠ b ∧ Q.vertex i ≠ x := by
    intro i hi
    exact (Q.support _).mpr ⟨i,hi,rfl⟩
  have p0 : p 0 = b := by simp [p]
  have pa : p (n-2) = a := by simp [p,show n-2≠0 by omega]
  have px : p (n-1) = x := by simp [p,show n-1≠0 by omega,show ¬n-1<n-2 by omega,show n-1≠n-2 by omega]
  have pq : ∀ i, 0<i → i<n-2 → p i=Q.vertex (i-1) := by
    intro i hi hi2
    simp [p,show i≠0 by omega,hi2]
  have loc : ∀ i, i<n → i=0 ∨ (0<i ∧ i<n-2) ∨ i=n-2 ∨ i=n-1 := by
    intro i hi
    omega
  have pinj : ∀ i j, i<n → j<n → p i=p j → i=j := by
    intro i j hi hj he
    rcases loc i hi with rfl | ⟨hi0,hi2⟩ | rfl | rfl <;>
      rcases loc j hj with rfl | ⟨hj0,hj2⟩ | rfl | rfl
    · rfl
    · rw [p0,pq _ hj0 hj2] at he
      exact False.elim ((qgood (j-1) (by omega)).2.1 he.symm)
    · rw [p0,pa] at he
      exact False.elim (hab he.symm)
    · rw [p0,px] at he
      exact False.elim (hbx he)
    · rw [pq _ hi0 hi2,p0] at he
      exact False.elim ((qgood (i-1) (by omega)).2.1 he)
    · rw [pq _ hi0 hi2,pq _ hj0 hj2] at he
      have hh := Q.injective (i-1) (j-1) (by omega) (by omega) he
      omega
    · rw [pq _ hi0 hi2,pa] at he
      exact False.elim ((qgood (i-1) (by omega)).1 he)
    · rw [pq _ hi0 hi2,px] at he
      exact False.elim ((qgood (i-1) (by omega)).2.2 he)
    · rw [pa,p0] at he
      exact False.elim (hab he)
    · rw [pa,pq _ hj0 hj2] at he
      exact False.elim ((qgood (j-1) (by omega)).1 he.symm)
    · rfl
    · rw [pa,px] at he
      exact False.elim (hax he)
    · rw [px,p0] at he
      exact False.elim (hbx he.symm)
    · rw [px,pq _ hj0 hj2] at he
      exact False.elim ((qgood (j-1) (by omega)).2.2 he.symm)
    · rw [px,pa] at he
      exact False.elim (hax he.symm)
    · rfl
  have pcov : ∀ v, ∃ i, i<n ∧ p i=v := by
    intro v
    by_cases hva : v=a
    · exact ⟨n-2,by omega,pa.trans hva.symm⟩
    · by_cases hvb : v=b
      · exact ⟨0,by omega,p0.trans hvb.symm⟩
      · by_cases hvx : v=x
        · exact ⟨n-1,by omega,px.trans hvx.symm⟩
        · obtain ⟨i,hi,hiv⟩ := (Q.support v).mp ⟨hva,hvb,hvx⟩
          refine ⟨i+1,by omega,?_⟩
          rw [pq _ (by omega) (by omega)]
          simpa using hiv
  have pst : ∀ i, i+1<n → Insert E a x (p i) (p (i+1)) := by
    intro i hi
    by_cases hi0 : i=0
    · subst i
      rw [p0,pq _ (by omega) (by omega)]
      exact Or.inl (by simpa using hqfirst)
    · by_cases hia : i=n-2
      · subst i
        rw [pa,show n-2+1=n-1 by omega,px]
        exact Or.inr (Or.inl ⟨rfl,rfl⟩)
      · have hin : i<n-2 := by omega
        rw [pq _ (by omega) hin]
        by_cases hit : i+1=n-2
        · rw [hit,pa]
          exact Or.inl (by simpa [show i-1=n-4 by omega] using hqlast)
        · have hi2 : i+1<n-2 := by omega
          rw [pq _ (by omega) hi2]
          exact Or.inl (by simpa [show i-1+1=i by omega] using Q.step (i-1) (by omega))
  let P : Hamilton n (Insert E a x) := ⟨p,pinj,pcov,pst⟩
  exact ⟨P,increasing_of_mixed_positions (by omega) hbx P p0 px⟩

private theorem internal_certificate_sufficient {V : Type} [DecidableEq V]
    {n k : Nat} {E : V → V → Prop} {a b x : V}
    (hn : 4 ≤ n) (hk : 2 ≤ k) (hkn : k+2<n)
    (hab : a ≠ b) (hax : a ≠ x) (hbx : b ≠ x)
    (Q : TwoPathCover (k-1) (n-k-1) E (fun v => v ≠ a ∧ v ≠ b))
    (hqfirst : E b (Q.left 0)) (hqlast : E (Q.left (k-2)) a)
    (hqrfirst : E a (Q.right 0)) (hqrlast : Q.right (n-k-2)=x) :
    ∃ P : Hamilton n (Insert E a x), Increasing P (MixedDegree b x) := by
  let p := fun i => if i=0 then b else if i<k then Q.left (i-1)
    else if i=k then a else Q.right (i-k-1)
  have lgood : ∀ i, i<k-1 → Q.left i ≠ a ∧ Q.left i ≠ b := by
    intro i hi
    exact (Q.support _).mpr (Or.inl ⟨i,hi,rfl⟩)
  have rgood : ∀ i, i<n-k-1 → Q.right i ≠ a ∧ Q.right i ≠ b := by
    intro i hi
    exact (Q.support _).mpr (Or.inr ⟨i,hi,rfl⟩)
  have p0 : p 0=b := by simp [p]
  have pa : p k=a := by simp [p,show k≠0 by omega]
  have pl : ∀ i, 0<i → i<k → p i=Q.left (i-1) := by
    intro i hi hik
    simp [p,show i≠0 by omega,hik]
  have pr : ∀ i, k<i → p i=Q.right (i-k-1) := by
    intro i hi
    simp [p,show i≠0 by omega,show ¬i<k by omega,show i≠k by omega]
  have px : p (n-1)=x := by
    rw [pr _ (by omega)]
    simpa [show n-1-k-1=n-k-2 by omega] using hqrlast
  have loc : ∀ i, i<n → i=0 ∨ (0<i ∧ i<k) ∨ i=k ∨ (k<i ∧ i<n) := by
    intro i hi
    omega
  have pinj : ∀ i j, i<n → j<n → p i=p j → i=j := by
    intro i j hi hj he
    rcases loc i hi with rfl | ⟨hi0,hik⟩ | rfl | ⟨hki,hin⟩ <;>
      rcases loc j hj with rfl | ⟨hj0,hjk⟩ | rfl | ⟨hkj,hjn⟩
    · rfl
    · rw [p0,pl _ hj0 hjk] at he
      exact False.elim ((lgood (j-1) (by omega)).2 he.symm)
    · rw [p0,pa] at he
      exact False.elim (hab he.symm)
    · rw [p0,pr _ hkj] at he
      exact False.elim ((rgood (j-k-1) (by omega)).2 he.symm)
    · rw [pl _ hi0 hik,p0] at he
      exact False.elim ((lgood (i-1) (by omega)).2 he)
    · rw [pl _ hi0 hik,pl _ hj0 hjk] at he
      have hh := Q.left_injective (i-1) (j-1) (by omega) (by omega) he
      omega
    · rw [pl _ hi0 hik,pa] at he
      exact False.elim ((lgood (i-1) (by omega)).1 he)
    · rw [pl _ hi0 hik,pr _ hkj] at he
      exact False.elim (Q.disjoint (i-1) (j-k-1) (by omega) (by omega) he)
    · rw [pa,p0] at he
      exact False.elim (hab he)
    · rw [pa,pl _ hj0 hjk] at he
      exact False.elim ((lgood (j-1) (by omega)).1 he.symm)
    · rfl
    · rw [pa,pr _ hkj] at he
      exact False.elim ((rgood (j-i-1) (by omega)).1 he.symm)
    · rw [pr _ hki,p0] at he
      exact False.elim ((rgood (i-k-1) (by omega)).2 he)
    · rw [pr _ hki,pl _ hj0 hjk] at he
      exact False.elim (Q.disjoint (j-1) (i-k-1) (by omega) (by omega) he.symm)
    · rw [pr _ hki,pa] at he
      exact False.elim ((rgood (i-j-1) (by omega)).1 he)
    · rw [pr _ hki,pr _ hkj] at he
      have hh := Q.right_injective (i-k-1) (j-k-1) (by omega) (by omega) he
      omega
  have pcov : ∀ v, ∃ i, i<n ∧ p i=v := by
    intro v
    by_cases hva : v=a
    · exact ⟨k,by omega,pa.trans hva.symm⟩
    · by_cases hvb : v=b
      · exact ⟨0,by omega,p0.trans hvb.symm⟩
      · rcases (Q.support v).mp ⟨hva,hvb⟩ with ⟨i,hi,hiv⟩ | ⟨j,hj,hjv⟩
        · refine ⟨i+1,by omega,?_⟩
          rw [pl _ (by omega) (by omega)]
          simpa using hiv
        · refine ⟨j+k+1,by omega,?_⟩
          rw [pr _ (by omega)]
          simpa [show j+k+1-k-1=j by omega] using hjv
  have pst : ∀ i, i+1<n → Insert E a x (p i) (p (i+1)) := by
    intro i hi
    apply Or.inl
    by_cases hi0 : i=0
    · subst i
      rw [p0,pl _ (by omega) (by omega)]
      exact (by simpa using hqfirst)
    · by_cases hik : i<k
      · rw [pl _ (by omega) hik]
        by_cases hit : i+1=k
        · rw [hit,pa]
          simpa [show i-1=k-2 by omega] using hqlast
        · rw [pl _ (by omega) (by omega)]
          simpa [show i-1+1=i by omega] using Q.left_step (i-1) (by omega)
      · by_cases hie : i=k
        · subst i
          rw [pa,pr _ (by omega)]
          simpa using hqrfirst
        · have hki : k<i := by omega
          rw [pr _ hki,pr _ (by omega)]
          simpa [show i-k-1+1=i+1-k-1 by omega] using Q.right_step (i-k-1) (by omega)
  let P : Hamilton n (Insert E a x) := ⟨p,pinj,pcov,pst⟩
  exact ⟨P,increasing_of_mixed_positions (by omega) hbx P p0 px⟩

/-- Exact ordinary-graph interface for the mixed insertion a-x. -/
def MixedCertificate {V : Type} (n : Nat) (E : V → V → Prop) (a b x : V) : Prop :=
    (∃ Q : PathOn (n-3) E (fun v => v ≠ a ∧ v ≠ b ∧ v ≠ x),
      E b (Q.vertex 0) ∧ E (Q.vertex (n-4)) a) ∨
    (∃ k, 2 ≤ k ∧ k+2 < n ∧
      ∃ Q : TwoPathCover (k-1) (n-k-1) E (fun v => v ≠ a ∧ v ≠ b),
        E b (Q.left 0) ∧ E (Q.left (k-2)) a ∧
        E a (Q.right 0) ∧ Q.right (n-k-2) = x)

theorem mixed_interface_iff {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {a b x : V}
    (hn : 4 ≤ n) (hab : a ≠ b) (hax : a ≠ x) (hbx : b ≠ x)
    (hno : ¬ ∃ Q : Hamilton n E, Increasing Q (OldDegree a b)) :
    (∃ P : Hamilton n (Insert E a x), Increasing P (MixedDegree b x)) ↔
    MixedCertificate n E a b x := by
  constructor
  · rintro ⟨P,hm⟩
    exact mixed_interface_necessary hn hab hax hbx hno P hm
  · intro hc
    rcases hc with ⟨Q,hf,hl⟩ | ⟨k,hk,hkn,Q,hf,hl,hrf,hrl⟩
    · exact terminal_certificate_sufficient hn hab hax hbx Q hf hl
    · exact internal_certificate_sufficient hn hk hkn hab hax hbx Q hf hl hrf hrl

/-- Source-faithful finite-graph theorem. Degrees on both sides are literal
neighbor counts; old and new Hamilton paths span all of Fin n. Global symmetry
makes a missing a-x edge missing in the reverse direction as well. -/
theorem actual_mixed_interface_iff {n : Nat} (E : Fin n → Fin n → Bool)
    {a b x : Fin n} (hn : 4 ≤ n)
    (hsymm : ∀ u v, E u v = E v u) (hloop : ∀ u, E u u = false)
    (hab : a ≠ b) (hax : a ≠ x) (hbx : b ≠ x) (hmissing : E a x = false)
    (hprofile : ∀ v, Degree E v = OldDegree a b v)
    (hno : ¬ ∃ Q : Hamilton n (fun u v => E u v = true), Increasing Q (Degree E)) :
    (∃ P : Hamilton n (fun u v => InsertBool E a x u v = true),
      Increasing P (Degree (InsertBool E a x))) ↔
    MixedCertificate n (fun u v => E u v = true) a b x := by
  have hxa0 : E x a = false := by rw [hsymm x a]; exact hmissing
  have hnew := mixed_degree_profile E hab hax hbx hmissing hxa0 hprofile
  have hno' : ¬ ∃ Q : Hamilton n (fun u v => E u v = true), Increasing Q (OldDegree a b) := by
    rintro ⟨Q,hm⟩
    apply hno
    refine ⟨Q,?_⟩
    intro i j hij hj
    simpa only [hprofile] using hm i j hij hj
  constructor
  · rintro ⟨P,hm⟩
    let P' : Hamilton n (Insert (fun u v => E u v = true) a x) :=
      ⟨P.vertex,P.injective,P.covers,fun i hi => (inserted_relation E a x _ _).mp (P.step i hi)⟩
    have hm' : Increasing P' (MixedDegree b x) := by
      intro i j hij hj
      change MixedDegree b x (P.vertex i) ≤ MixedDegree b x (P.vertex j)
      simpa only [hnew] using hm i j hij hj
    exact (mixed_interface_iff hn hab hax hbx hno').mp ⟨P',hm'⟩
  · intro hc
    obtain ⟨P,hm⟩ := (mixed_interface_iff hn hab hax hbx hno').mpr hc
    let P' : Hamilton n (fun u v => InsertBool E a x u v = true) :=
      ⟨P.vertex,P.injective,P.covers,fun i hi => (inserted_relation E a x _ _).mpr (P.step i hi)⟩
    refine ⟨P',?_⟩
    intro i j hij hj
    change Degree (InsertBool E a x) (P.vertex i) ≤ Degree (InsertBool E a x) (P.vertex j)
    simpa only [hnew] using hm i j hij hj

/-- A two-vertex strict minimum degree class occupies the first two positions. -/
theorem first_two_minimum {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {a b : V} {d : V → Nat} {t : Nat}
    (hn : 2 ≤ n) (hab : a ≠ b) (P : Hamilton n E) (hm : Increasing P d)
    (hda : d a=t) (hdb : d b=t) (hother : ∀ v, v≠a → v≠b → t<d v) :
    (P.vertex 0=a ∧ P.vertex 1=b) ∨ (P.vertex 0=b ∧ P.vertex 1=a) := by
  have low : ∀ i, i<n → d (P.vertex i)≤t → P.vertex i=a ∨ P.vertex i=b := by
    intro i hi hle
    by_cases hia : P.vertex i=a
    · exact Or.inl hia
    · by_cases hib : P.vertex i=b
      · exact Or.inr hib
      · have := hother (P.vertex i) hia hib
        omega
  obtain ⟨ia,hia,hea⟩ := P.covers a
  have hl0 : P.vertex 0=a ∨ P.vertex 0=b := by
    apply low 0 (by omega)
    have hh := hm 0 ia (by omega) hia
    simpa [hea,hda] using hh
  rcases hl0 with h0a | h0b
  · left
    refine ⟨h0a,?_⟩
    obtain ⟨ib,hib,heb⟩ := P.covers b
    have hb0 : ib≠0 := by
      intro e
      have hh : P.vertex 0=b := by simpa [e] using heb
      exact hab (h0a.symm.trans hh)
    have hl1 : P.vertex 1=a ∨ P.vertex 1=b := by
      apply low 1 (by omega)
      have hh := hm 1 ib (by omega) hib
      simpa [heb,hdb] using hh
    rcases hl1 with h1a | h1b
    · have hh := P.injective 1 0 (by omega) (by omega) (h1a.trans h0a.symm)
      omega
    · exact h1b
  · right
    refine ⟨h0b,?_⟩
    have ha0 : ia≠0 := by
      intro e
      have hh : P.vertex 0=a := by simpa [e] using hea
      exact hab (hh.symm.trans h0b)
    have hl1 : P.vertex 1=a ∨ P.vertex 1=b := by
      apply low 1 (by omega)
      have hh := hm 1 ia (by omega) hia
      simpa [hea,hda] using hh
    rcases hl1 with h1a | h1b
    · exact h1a
    · have hh := P.injective 1 0 (by omega) (by omega) (h1b.trans h0b.symm)
      omega

/-- A two-vertex strict maximum degree class occupies the last two positions. -/
theorem last_two_maximum {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {x y : V} {d : V → Nat} {t : Nat}
    (hn : 2 ≤ n) (hxy : x≠y) (P : Hamilton n E) (hm : Increasing P d)
    (hdx : d x=t) (hdy : d y=t) (hother : ∀ v, v≠x → v≠y → d v<t) :
    (P.vertex (n-2)=x ∧ P.vertex (n-1)=y) ∨
    (P.vertex (n-2)=y ∧ P.vertex (n-1)=x) := by
  have high : ∀ i, i<n → t≤d (P.vertex i) → P.vertex i=x ∨ P.vertex i=y := by
    intro i hi hle
    by_cases hix : P.vertex i=x
    · exact Or.inl hix
    · by_cases hiy : P.vertex i=y
      · exact Or.inr hiy
      · have := hother (P.vertex i) hix hiy
        omega
  obtain ⟨ix,hix,hex⟩ := P.covers x
  have hl : P.vertex (n-1)=x ∨ P.vertex (n-1)=y := by
    apply high (n-1) (by omega)
    have hh := hm ix (n-1) (by omega) (by omega)
    simpa [hex,hdx] using hh
  rcases hl with hlx | hly
  · right
    refine ⟨?_,hlx⟩
    obtain ⟨iy,hiy,hey⟩ := P.covers y
    have hyl : iy≠n-1 := by
      intro e
      have hh : P.vertex (n-1)=y := by simpa [e] using hey
      exact hxy (hlx.symm.trans hh)
    have hp : P.vertex (n-2)=x ∨ P.vertex (n-2)=y := by
      apply high (n-2) (by omega)
      have hh := hm iy (n-2) (by omega) (by omega)
      simpa [hey,hdy] using hh
    rcases hp with hpx | hpy
    · have hh := P.injective (n-2) (n-1) (by omega) (by omega) (hpx.trans hlx.symm)
      omega
    · exact hpy
  · left
    refine ⟨?_,hly⟩
    have hxl : ix≠n-1 := by
      intro e
      have hh : P.vertex (n-1)=x := by simpa [e] using hex
      exact hxy (hh.symm.trans hly)
    have hp : P.vertex (n-2)=x ∨ P.vertex (n-2)=y := by
      apply high (n-2) (by omega)
      have hh := hm ix (n-2) (by omega) (by omega)
      simpa [hex,hdx] using hh
    rcases hp with hpx | hpy
    · exact hpx
    · have hh := P.injective (n-2) (n-1) (by omega) (by omega) (hpy.trans hly.symm)
      omega

/-- The old upper graph has a spanning path beginning at an attachment port. -/
def OldCertificate {V : Type} (n : Nat) (E : V → V → Prop) (a b : V) : Prop :=
  ∃ Q : PathOn (n-2) E (fun v => v≠a ∧ v≠b),
    E a (Q.vertex 0) ∨ E b (Q.vertex 0)

private theorem tail_path_certificate {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {a b : V}
    (hn : 3≤n) (hab : a≠b) (P : Hamilton n E)
    (hfirst : (P.vertex 0=a ∧ P.vertex 1=b) ∨ (P.vertex 0=b ∧ P.vertex 1=a)) :
    OldCertificate n E a b := by
  have posab : ∀ v, v=a ∨ v=b ↔ v=P.vertex 0 ∨ v=P.vertex 1 := by
    intro v
    rcases hfirst with ⟨h0,h1⟩ | ⟨h0,h1⟩
    · simp [h0,h1]
    · simp [h0,h1,or_comm]
  let q := fun i => P.vertex (i+2)
  have qi : ∀ i j, i<n-2 → j<n-2 → q i=q j → i=j := by
    intro i j hi hj he
    have hh := P.injective (i+2) (j+2) (by omega) (by omega) he
    omega
  have qs : ∀ v, (v≠a ∧ v≠b) ↔ ∃ i, i<n-2 ∧ q i=v := by
    intro v
    constructor
    · intro ⟨hva,hvb⟩
      obtain ⟨j,hj,hjv⟩ := P.covers v
      have hv01 : ¬(v=P.vertex 0 ∨ v=P.vertex 1) := by
        intro h
        rcases (posab v).mpr h with h | h
        · exact hva h
        · exact hvb h
      have hj0 : j≠0 := by intro h; exact hv01 (Or.inl (by simpa [h] using hjv.symm))
      have hj1 : j≠1 := by intro h; exact hv01 (Or.inr (by simpa [h] using hjv.symm))
      refine ⟨j-2,by omega,?_⟩
      change P.vertex (j-2+2)=v
      simpa [show j-2+2=j by omega] using hjv
    · rintro ⟨i,hi,hiv⟩
      have hv01 : ¬(v=P.vertex 0 ∨ v=P.vertex 1) := by
        intro h
        rcases h with h | h
        · have hh := P.injective (i+2) 0 (by omega) (by omega) (hiv.trans h)
          omega
        · have hh := P.injective (i+2) 1 (by omega) (by omega) (hiv.trans h)
          omega
      exact ⟨fun h => hv01 ((posab v).mp (Or.inl h)),
        fun h => hv01 ((posab v).mp (Or.inr h))⟩
  have qe : ∀ i, i+1<n-2 → E (q i) (q (i+1)) := by
    intro i hi
    exact (by simpa [q,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using P.step (i+2) (by omega))
  let Q : PathOn (n-2) E (fun v => v≠a ∧ v≠b) := ⟨q,qi,qs,qe⟩
  refine ⟨Q,?_⟩
  have he := P.step 1 (by omega)
  change E a (P.vertex (0+2)) ∨ E b (P.vertex (0+2))
  rcases hfirst with ⟨_,hb⟩ | ⟨_,ha⟩
  · exact Or.inr (by simpa [hb] using he)
  · exact Or.inl (by simpa [ha] using he)

private theorem prefix_two_path {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {a b : V}
    (hn : 3≤n) (hab : a≠b) (hba : E b a)
    (Q : PathOn (n-2) E (fun v => v≠a ∧ v≠b)) (hqa : E a (Q.vertex 0)) :
    ∃ P : Hamilton n E, P.vertex 0=b ∧ P.vertex 1=a ∧
      ∀ i, i<n-2 → P.vertex (i+2)=Q.vertex i := by
  let p := fun i => if i=0 then b else if i=1 then a else Q.vertex (i-2)
  have qgood : ∀ i, i<n-2 → Q.vertex i≠a ∧ Q.vertex i≠b := by
    intro i hi
    exact (Q.support _).mpr ⟨i,hi,rfl⟩
  have p0 : p 0=b := by simp [p]
  have p1 : p 1=a := by simp [p]
  have pq : ∀ i, 2≤i → p i=Q.vertex (i-2) := by
    intro i hi
    simp [p,show i≠0 by omega,show i≠1 by omega]
  have loc : ∀ i, i<n → i=0 ∨ i=1 ∨ (2≤i ∧ i<n) := by intro i hi; omega
  have pi : ∀ i j, i<n → j<n → p i=p j → i=j := by
    intro i j hi hj he
    rcases loc i hi with rfl | rfl | ⟨hi2,hin⟩ <;>
      rcases loc j hj with rfl | rfl | ⟨hj2,hjn⟩
    · rfl
    · rw [p0,p1] at he; exact False.elim (hab he.symm)
    · rw [p0,pq _ hj2] at he; exact False.elim ((qgood (j-2) (by omega)).2 he.symm)
    · rw [p1,p0] at he; exact False.elim (hab he)
    · rfl
    · rw [p1,pq _ hj2] at he; exact False.elim ((qgood (j-2) (by omega)).1 he.symm)
    · rw [pq _ hi2,p0] at he; exact False.elim ((qgood (i-2) (by omega)).2 he)
    · rw [pq _ hi2,p1] at he; exact False.elim ((qgood (i-2) (by omega)).1 he)
    · rw [pq _ hi2,pq _ hj2] at he
      have hh := Q.injective (i-2) (j-2) (by omega) (by omega) he
      omega
  have pc : ∀ v, ∃ i, i<n ∧ p i=v := by
    intro v
    by_cases hva : v=a
    · exact ⟨1,by omega,p1.trans hva.symm⟩
    · by_cases hvb : v=b
      · exact ⟨0,by omega,p0.trans hvb.symm⟩
      · obtain ⟨i,hi,hiv⟩ := (Q.support v).mp ⟨hva,hvb⟩
        refine ⟨i+2,by omega,?_⟩
        rw [pq _ (by omega)]
        simpa using hiv
  have ps : ∀ i, i+1<n → E (p i) (p (i+1)) := by
    intro i hi
    by_cases hi0 : i=0
    · subst i; simpa [p0,p1] using hba
    · by_cases hi1 : i=1
      · subst i; rw [p1,pq _ (by omega)]; exact (by simpa using hqa)
      · have hi2 : 2≤i := by omega
        rw [pq _ hi2,pq _ (by omega)]
        simpa [show i-2+1=i+1-2 by omega] using Q.step (i-2) (by omega)
  refine ⟨⟨p,pi,pc,ps⟩,p0,p1,?_⟩
  intro i hi
  change p (i+2)=Q.vertex i
  rw [pq _ (by omega)]
  simp

theorem increasing_of_old_positions {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {a b : V}
    (hn : 2≤n) (hab : a≠b) (P : Hamilton n E)
    (hfirst : (P.vertex 0=a ∧ P.vertex 1=b) ∨ (P.vertex 0=b ∧ P.vertex 1=a)) :
    Increasing P (OldDegree a b) := by
  have posab : ∀ v, v=a ∨ v=b ↔ v=P.vertex 0 ∨ v=P.vertex 1 := by
    intro v
    rcases hfirst with ⟨h0,h1⟩ | ⟨h0,h1⟩
    · simp [h0,h1]
    · simp [h0,h1,or_comm]
  have atdeg : ∀ i, i<n → OldDegree a b (P.vertex i)=if i<2 then 3 else 4 := by
    intro i hi
    by_cases hi2 : i<2
    · have hpos : i=0 ∨ i=1 := by omega
      have hp : P.vertex i=a ∨ P.vertex i=b := by
        apply (posab _).mpr
        rcases hpos with rfl | rfl
        · exact Or.inl rfl
        · exact Or.inr rfl
      simp [OldDegree,hp,hi2]
    · have hp : ¬(P.vertex i=a ∨ P.vertex i=b) := by
        intro hp
        rcases (posab _).mp hp with h0 | h1
        · have := P.injective i 0 hi (by omega) h0; omega
        · have := P.injective i 1 hi (by omega) h1; omega
      simp [OldDegree,hp,hi2]
  intro i j hij hj
  rw [atdeg i (by omega),atdeg j hj]
  by_cases hi2 : i<2 <;> by_cases hj2 : j<2 <;> simp [hi2,hj2] <;> omega

theorem old_interface_iff {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {a b : V}
    (hn : 3≤n) (hab : a≠b) (habE : E a b) (hbaE : E b a) :
    (∃ P : Hamilton n E, Increasing P (OldDegree a b)) ↔ OldCertificate n E a b := by
  constructor
  · rintro ⟨P,hm⟩
    have first := first_two_minimum (t := 3) (by omega) hab P hm
      (by simp [OldDegree]) (by simp [OldDegree])
      (by intro v hva hvb; simp [OldDegree,hva,hvb])
    exact tail_path_certificate hn hab P first
  · rintro ⟨Q,hq⟩
    rcases hq with hqa | hqb
    · obtain ⟨P,h0,h1,_⟩ := prefix_two_path hn hab hbaE Q hqa
      exact ⟨P,increasing_of_old_positions (by omega) hab P (Or.inr ⟨h0,h1⟩)⟩
    · let Q' : PathOn (n-2) E (fun v => v≠b ∧ v≠a) :=
        ⟨Q.vertex,Q.injective,fun v => by simpa [and_comm] using Q.support v,Q.step⟩
      obtain ⟨P,h0,h1,_⟩ := prefix_two_path hn hab.symm habE Q' hqb
      exact ⟨P,increasing_of_old_positions (by omega) hab P (Or.inl ⟨h0,h1⟩)⟩

theorem actual_old_interface_iff {n : Nat} (E : Fin n → Fin n → Bool)
    {a b : Fin n} (hn : 3≤n) (hsymm : ∀ u v, E u v=E v u)
    (hab : a≠b) (habE : E a b=true)
    (hprofile : ∀ v, Degree E v=OldDegree a b v) :
    (∃ P : Hamilton n (fun u v => E u v=true), Increasing P (Degree E)) ↔
    OldCertificate n (fun u v => E u v=true) a b := by
  have hbaE : E b a=true := by rw [hsymm b a]; exact habE
  have heq : Degree E=OldDegree a b := funext hprofile
  rw [heq]
  exact old_interface_iff hn hab habE hbaE

def UpperDegree {V : Type} [DecidableEq V] (a b x y v : V) : Nat :=
  if v=a ∨ v=b then 3 else if v=x ∨ v=y then 5 else 4

def UpperCertificate {V : Type} (n : Nat) (E : V → V → Prop) (a b x y : V) : Prop :=
  ∃ Q : PathOn (n-4) E (fun v => v≠a ∧ v≠b ∧ v≠x ∧ v≠y),
    (E a (Q.vertex 0) ∨ E b (Q.vertex 0)) ∧
    (E (Q.vertex (n-5)) x ∨ E (Q.vertex (n-5)) y)

private theorem upper_blocks {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {a b x y : V}
    (hn : 4≤n) (hab : a≠b) (hxy : x≠y)
    (hxa : x≠a) (hxb : x≠b) (hya : y≠a) (hyb : y≠b)
    (P : Hamilton n E) (hm : Increasing P (UpperDegree a b x y)) :
    ((P.vertex 0=a ∧ P.vertex 1=b) ∨ (P.vertex 0=b ∧ P.vertex 1=a)) ∧
    ((P.vertex (n-2)=x ∧ P.vertex (n-1)=y) ∨
      (P.vertex (n-2)=y ∧ P.vertex (n-1)=x)) := by
  constructor
  · apply first_two_minimum (t:=3) (by omega) hab P hm
    · simp [UpperDegree]
    · simp [UpperDegree]
    · intro v hva hvb
      by_cases hh : v=x ∨ v=y <;> simp [UpperDegree,hva,hvb,hh]
  · apply last_two_maximum (t:=5) (by omega) hxy P hm
    · simp [UpperDegree,hxa,hxb]
    · simp [UpperDegree,hya,hyb]
    · intro v hvx hvy
      by_cases hh : v=a ∨ v=b <;> simp [UpperDegree,hvx,hvy,hh]

private theorem upper_necessary {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {a b x y : V}
    (hn : 5≤n) (hab : a≠b) (hxy : x≠y)
    (hxa : x≠a) (hxb : x≠b) (hya : y≠a) (hyb : y≠b)
    (P : Hamilton n (Insert E x y)) (hm : Increasing P (UpperDegree a b x y)) :
    UpperCertificate n E a b x y := by
  obtain ⟨hlow,hhigh⟩ := upper_blocks (by omega) hab hxy hxa hxb hya hyb P hm
  have loweq : ∀ v, v=a ∨ v=b ↔ v=P.vertex 0 ∨ v=P.vertex 1 := by
    intro v
    rcases hlow with ⟨h0,h1⟩ | ⟨h0,h1⟩ <;> simp [h0,h1,or_comm]
  have higheq : ∀ v, v=x ∨ v=y ↔ v=P.vertex (n-2) ∨ v=P.vertex (n-1) := by
    intro v
    rcases hhigh with ⟨h0,h1⟩ | ⟨h0,h1⟩ <;> simp [h0,h1,or_comm]
  have nothigh : ∀ i, i+2<n → P.vertex i≠x ∧ P.vertex i≠y := by
    intro i hi
    have hh : ¬(P.vertex i=x ∨ P.vertex i=y) := by
      intro h
      rcases (higheq _).mp h with h | h
      · have := P.injective i (n-2) (by omega) (by omega) h; omega
      · have := P.injective i (n-1) (by omega) (by omega) h; omega
    exact ⟨fun h => hh (Or.inl h),fun h => hh (Or.inr h)⟩
  let q := fun i => P.vertex (i+2)
  have qi : ∀ i j, i<n-4 → j<n-4 → q i=q j → i=j := by
    intro i j hi hj he
    have := P.injective (i+2) (j+2) (by omega) (by omega) he
    omega
  have qs : ∀ v, (v≠a ∧ v≠b ∧ v≠x ∧ v≠y) ↔ ∃ i, i<n-4 ∧ q i=v := by
    intro v
    constructor
    · intro ⟨hva,hvb,hvx,hvy⟩
      obtain ⟨j,hj,hjv⟩ := P.covers v
      have hl : ¬(v=P.vertex 0 ∨ v=P.vertex 1) := by
        intro h
        rcases (loweq v).mpr h with h | h
        · exact hva h
        · exact hvb h
      have hh : ¬(v=P.vertex (n-2) ∨ v=P.vertex (n-1)) := by
        intro h
        rcases (higheq v).mpr h with h | h
        · exact hvx h
        · exact hvy h
      have hj0 : j≠0 := by intro e; exact hl (Or.inl (by simpa [e] using hjv.symm))
      have hj1 : j≠1 := by intro e; exact hl (Or.inr (by simpa [e] using hjv.symm))
      have hj2 : j≠n-2 := by intro e; exact hh (Or.inl (by simpa [e] using hjv.symm))
      have hj3 : j≠n-1 := by intro e; exact hh (Or.inr (by simpa [e] using hjv.symm))
      refine ⟨j-2,by omega,?_⟩
      change P.vertex (j-2+2)=v
      simpa [show j-2+2=j by omega] using hjv
    · rintro ⟨i,hi,hiv⟩
      have hl : ¬(v=a ∨ v=b) := by
        intro h
        rcases (loweq v).mp h with h | h
        · have := P.injective (i+2) 0 (by omega) (by omega) (hiv.trans h); omega
        · have := P.injective (i+2) 1 (by omega) (by omega) (hiv.trans h); omega
      have hh := nothigh (i+2) (by omega)
      exact ⟨fun h => hl (Or.inl h),fun h => hl (Or.inr h),
        fun h => hh.1 (hiv.trans h),fun h => hh.2 (hiv.trans h)⟩
  have qe : ∀ i, i+1<n-4 → E (q i) (q (i+1)) := by
    intro i hi
    have he := old_away_a (P.step (i+2) (by omega))
      (nothigh (i+2) (by omega)).1 (nothigh (i+2+1) (by omega)).1
    simpa [q,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using he
  let Q : PathOn (n-4) E (fun v => v≠a ∧ v≠b ∧ v≠x ∧ v≠y) := ⟨q,qi,qs,qe⟩
  refine ⟨Q,?_,?_⟩
  · have he := old_away_a (P.step 1 (by omega))
      (nothigh 1 (by omega)).1 (nothigh 2 (by omega)).1
    change E a (P.vertex 2) ∨ E b (P.vertex 2)
    rcases hlow with ⟨_,hb⟩ | ⟨_,ha⟩
    · exact Or.inr (by simpa [hb] using he)
    · exact Or.inl (by simpa [ha] using he)
  · have he := P.step (n-3) (by omega)
    have he' : E (P.vertex (n-3)) (P.vertex (n-2)) := by
      rw [show n-3+1=n-2 by omega] at he
      rcases he with he | ⟨hpx,_⟩ | ⟨hpy,_⟩
      · exact he
      · exact False.elim ((nothigh (n-3) (by omega)).1 hpx)
      · exact False.elim ((nothigh (n-3) (by omega)).2 hpy)
    change E (P.vertex (n-5+2)) x ∨ E (P.vertex (n-5+2)) y
    rw [show n-5+2=n-3 by omega]
    rcases hhigh with ⟨hx,_⟩ | ⟨hy,_⟩
    · exact Or.inl (by simpa [hx] using he')
    · exact Or.inr (by simpa [hy] using he')

private theorem upper_positions_increasing {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {a b x y : V}
    (hn : 4≤n) (hab : a≠b) (hxy : x≠y)
    (P : Hamilton n E)
    (hlow : (P.vertex 0=a ∧ P.vertex 1=b) ∨ (P.vertex 0=b ∧ P.vertex 1=a))
    (hhigh : (P.vertex (n-2)=x ∧ P.vertex (n-1)=y) ∨
      (P.vertex (n-2)=y ∧ P.vertex (n-1)=x)) :
    Increasing P (UpperDegree a b x y) := by
  have loweq : ∀ v, v=a ∨ v=b ↔ v=P.vertex 0 ∨ v=P.vertex 1 := by
    intro v
    rcases hlow with ⟨h0,h1⟩ | ⟨h0,h1⟩ <;> simp [h0,h1,or_comm]
  have higheq : ∀ v, v=x ∨ v=y ↔ v=P.vertex (n-2) ∨ v=P.vertex (n-1) := by
    intro v
    rcases hhigh with ⟨h0,h1⟩ | ⟨h0,h1⟩ <;> simp [h0,h1,or_comm]
  have ll : ∀ i, i<n → (P.vertex i=a ∨ P.vertex i=b ↔ i<2) := by
    intro i hi
    constructor
    · intro h
      rcases (loweq _).mp h with h | h
      · have := P.injective i 0 hi (by omega) h; omega
      · have := P.injective i 1 hi (by omega) h; omega
    · intro h
      apply (loweq _).mpr
      have hp : i=0 ∨ i=1 := by omega
      rcases hp with rfl | rfl
      · exact Or.inl rfl
      · exact Or.inr rfl
  have hh : ∀ i, i<n → (P.vertex i=x ∨ P.vertex i=y ↔ n-2≤i) := by
    intro i hi
    constructor
    · intro h
      rcases (higheq _).mp h with h | h
      · have := P.injective i (n-2) hi (by omega) h; omega
      · have := P.injective i (n-1) hi (by omega) h; omega
    · intro h
      apply (higheq _).mpr
      have hp : i=n-2 ∨ i=n-1 := by omega
      rcases hp with rfl | rfl
      · exact Or.inl rfl
      · exact Or.inr rfl
  have dg : ∀ i, i<n → UpperDegree a b x y (P.vertex i)=
      if i<2 then 3 else if n-2≤i then 5 else 4 := by
    intro i hi
    simp only [UpperDegree,ll i hi,hh i hi]
  intro i j hij hj
  rw [dg i (by omega),dg j hj]
  by_cases hil : i<2 <;> by_cases hih : n-2≤i <;>
    by_cases hjl : j<2 <;> by_cases hjh : n-2≤j <;>
    simp [hil,hih,hjl,hjh] <;> omega

private theorem append_upper_pair {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {a b x y : V}
    (hn : 5≤n) (hxy : x≠y)
    (hxa : x≠a) (hxb : x≠b) (hya : y≠a) (hyb : y≠b)
    (Q : PathOn (n-4) E (fun v => v≠a ∧ v≠b ∧ v≠x ∧ v≠y))
    (htail : E (Q.vertex (n-5)) x) :
    ∃ R : PathOn (n-2) (Insert E x y) (fun v => v≠a ∧ v≠b),
      R.vertex 0=Q.vertex 0 ∧ R.vertex (n-4)=x ∧ R.vertex (n-3)=y := by
  let r := fun i => if i<n-4 then Q.vertex i else if i=n-4 then x else y
  have rg : ∀ i, i<n-4 → Q.vertex i≠a ∧ Q.vertex i≠b ∧ Q.vertex i≠x ∧ Q.vertex i≠y := by
    intro i hi
    exact (Q.support _).mpr ⟨i,hi,rfl⟩
  have rq : ∀ i, i<n-4 → r i=Q.vertex i := by intro i hi; simp [r,hi]
  have rx : r (n-4)=x := by simp [r]
  have ry : r (n-3)=y := by simp [r,show ¬n-3<n-4 by omega,show n-3≠n-4 by omega]
  have loc : ∀ i, i<n-2 → i<n-4 ∨ i=n-4 ∨ i=n-3 := by intro i hi; omega
  have ri : ∀ i j, i<n-2 → j<n-2 → r i=r j → i=j := by
    intro i j hi hj he
    rcases loc i hi with hiq | rfl | rfl <;> rcases loc j hj with hjq | rfl | rfl
    · rw [rq _ hiq,rq _ hjq] at he; exact Q.injective i j hiq hjq he
    · rw [rq _ hiq,rx] at he; exact False.elim ((rg i hiq).2.2.1 he)
    · rw [rq _ hiq,ry] at he; exact False.elim ((rg i hiq).2.2.2 he)
    · rw [rx,rq _ hjq] at he; exact False.elim ((rg j hjq).2.2.1 he.symm)
    · rfl
    · rw [rx,ry] at he; exact False.elim (hxy he)
    · rw [ry,rq _ hjq] at he; exact False.elim ((rg j hjq).2.2.2 he.symm)
    · rw [ry,rx] at he; exact False.elim (hxy he.symm)
    · rfl
  have rs : ∀ v, (v≠a ∧ v≠b) ↔ ∃ i, i<n-2 ∧ r i=v := by
    intro v
    constructor
    · intro ⟨hva,hvb⟩
      by_cases hvx : v=x
      · exact ⟨n-4,by omega,rx.trans hvx.symm⟩
      · by_cases hvy : v=y
        · exact ⟨n-3,by omega,ry.trans hvy.symm⟩
        · obtain ⟨i,hi,hiv⟩ := (Q.support v).mp ⟨hva,hvb,hvx,hvy⟩
          exact ⟨i,by omega,(rq i hi).trans hiv⟩
    · rintro ⟨i,hi,hiv⟩
      rcases loc i hi with hiq | rfl | rfl
      · rw [rq _ hiq] at hiv
        exact ⟨fun h => (rg i hiq).1 (hiv.trans h),fun h => (rg i hiq).2.1 (hiv.trans h)⟩
      · rw [rx] at hiv
        exact ⟨fun h => hxa (hiv.trans h),fun h => hxb (hiv.trans h)⟩
      · rw [ry] at hiv
        exact ⟨fun h => hya (hiv.trans h),fun h => hyb (hiv.trans h)⟩
  have re : ∀ i, i+1<n-2 → Insert E x y (r i) (r (i+1)) := by
    intro i hi
    by_cases hiq : i+1<n-4
    · rw [rq _ (by omega),rq _ hiq]
      exact Or.inl (Q.step i hiq)
    · by_cases hit : i+1=n-4
      · rw [rq _ (by omega),hit,rx]
        exact Or.inl (by simpa [show i=n-5 by omega] using htail)
      · have hix : i=n-4 := by omega
        subst i
        rw [rx,show n-4+1=n-3 by omega,ry]
        exact Or.inr (Or.inl ⟨rfl,rfl⟩)
  exact ⟨⟨r,ri,rs,re⟩,rq 0 (by omega),rx,ry⟩

private theorem upper_sufficient_ordered {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {a b x y : V}
    (hn : 5≤n) (hab : a≠b) (habE : E a b) (hbaE : E b a) (hxy : x≠y)
    (hxa : x≠a) (hxb : x≠b) (hya : y≠a) (hyb : y≠b)
    (Q : PathOn (n-4) E (fun v => v≠a ∧ v≠b ∧ v≠x ∧ v≠y))
    (hroot : E a (Q.vertex 0) ∨ E b (Q.vertex 0)) (htail : E (Q.vertex (n-5)) x) :
    ∃ P : Hamilton n (Insert E x y), Increasing P (UpperDegree a b x y) := by
  obtain ⟨R,hr0,hrx,hry⟩ := append_upper_pair hn hxy hxa hxb hya hyb Q htail
  rcases hroot with hqa | hqb
  · have hroot' : Insert E x y a (R.vertex 0) := Or.inl (by simpa [hr0] using hqa)
    obtain ⟨P,h0,h1,ht⟩ := prefix_two_path (by omega) hab (Or.inl hbaE) R hroot'
    have hx : P.vertex (n-2)=x := by
      have hh := ht (n-4) (by omega)
      simpa [show n-4+2=n-2 by omega,hrx] using hh
    have hy : P.vertex (n-1)=y := by
      have hh := ht (n-3) (by omega)
      simpa [show n-3+2=n-1 by omega,hry] using hh
    exact ⟨P,upper_positions_increasing (by omega) hab hxy P
      (Or.inr ⟨h0,h1⟩) (Or.inl ⟨hx,hy⟩)⟩
  · let R' : PathOn (n-2) (Insert E x y) (fun v => v≠b ∧ v≠a) :=
      ⟨R.vertex,R.injective,fun v => by simpa [and_comm] using R.support v,R.step⟩
    have hroot' : Insert E x y b (R'.vertex 0) := Or.inl (by simpa [R',hr0] using hqb)
    obtain ⟨P,h0,h1,ht⟩ := prefix_two_path (by omega) hab.symm (Or.inl habE) R' hroot'
    have hx : P.vertex (n-2)=x := by
      have hh := ht (n-4) (by omega)
      simpa [R',show n-4+2=n-2 by omega,hrx] using hh
    have hy : P.vertex (n-1)=y := by
      have hh := ht (n-3) (by omega)
      simpa [R',show n-3+2=n-1 by omega,hry] using hh
    exact ⟨P,upper_positions_increasing (by omega) hab hxy P
      (Or.inl ⟨h0,h1⟩) (Or.inl ⟨hx,hy⟩)⟩

theorem upper_interface_iff {V : Type} [DecidableEq V]
    {n : Nat} {E : V → V → Prop} {a b x y : V}
    (hn : 5≤n) (hab : a≠b) (habE : E a b) (hbaE : E b a) (hxy : x≠y)
    (hxa : x≠a) (hxb : x≠b) (hya : y≠a) (hyb : y≠b) :
    (∃ P : Hamilton n (Insert E x y), Increasing P (UpperDegree a b x y)) ↔
    UpperCertificate n E a b x y := by
  constructor
  · rintro ⟨P,hm⟩
    exact upper_necessary hn hab hxy hxa hxb hya hyb P hm
  · rintro ⟨Q,hroot,htail⟩
    rcases htail with htx | hty
    · exact upper_sufficient_ordered hn hab habE hbaE hxy hxa hxb hya hyb Q hroot htx
    · let Q' : PathOn (n-4) E (fun v => v≠a ∧ v≠b ∧ v≠y ∧ v≠x) :=
        ⟨Q.vertex,Q.injective,fun v => by simpa [and_assoc,and_comm,and_left_comm] using Q.support v,Q.step⟩
      obtain ⟨P,hm⟩ := upper_sufficient_ordered hn hab habE hbaE hxy.symm hya hyb hxa hxb Q' hroot hty
      have hswap : Insert E y x=Insert E x y := by
        funext u v
        apply propext
        simp [Insert,or_assoc,or_comm,or_left_comm]
      have hdeg : UpperDegree a b y x=UpperDegree a b x y := by
        funext v
        simp [UpperDegree,or_comm]
      let P' : Hamilton n (Insert E x y) :=
        ⟨P.vertex,P.injective,P.covers,fun i hi => by simpa only [hswap] using P.step i hi⟩
      refine ⟨P',?_⟩
      intro i j hij hj
      change UpperDegree a b x y (P.vertex i) ≤ UpperDegree a b x y (P.vertex j)
      simpa only [hdeg] using hm i j hij hj

theorem upper_degree_profile {n : Nat} (E : Fin n → Fin n → Bool)
    {a b x y : Fin n} (hxy : x≠y)
    (hxa : x≠a) (hxb : x≠b) (hya : y≠a) (hyb : y≠b)
    (hxy0 : E x y=false) (hyx0 : E y x=false)
    (hprofile : ∀ v, Degree E v=OldDegree a b v) :
    ∀ v, Degree (InsertBool E x y) v=UpperDegree a b x y v := by
  intro v
  rw [degree_insert E hxy hxy0 hyx0 v,hprofile v]
  by_cases hva : v=a
  · subst v; simp [OldDegree,UpperDegree,Ne.symm hxa,Ne.symm hya]
  · by_cases hvb : v=b
    · subst v; simp [OldDegree,UpperDegree,Ne.symm hxb,Ne.symm hyb]
    · by_cases hvx : v=x
      · subst v; simp [OldDegree,UpperDegree,hxa,hxb]
      · by_cases hvy : v=y
        · subst v; simp [OldDegree,UpperDegree,hya,hyb]
        · simp [OldDegree,UpperDegree,hva,hvb,hvx,hvy]

theorem actual_upper_interface_iff {n : Nat} (E : Fin n → Fin n → Bool)
    {a b x y : Fin n} (hn : 5≤n)
    (hsymm : ∀ u v, E u v=E v u) (hloop : ∀ u, E u u=false)
    (hab : a≠b) (habE : E a b=true) (hxy : x≠y)
    (hxa : x≠a) (hxb : x≠b) (hya : y≠a) (hyb : y≠b)
    (hmissing : E x y=false) (hprofile : ∀ v, Degree E v=OldDegree a b v) :
    (∃ P : Hamilton n (fun u v => InsertBool E x y u v=true),
      Increasing P (Degree (InsertBool E x y))) ↔
    UpperCertificate n (fun u v => E u v=true) a b x y := by
  have hbaE : E b a=true := by rw [hsymm b a]; exact habE
  have hyx0 : E y x=false := by rw [hsymm y x]; exact hmissing
  have hnew := upper_degree_profile E hxy hxa hxb hya hyb hmissing hyx0 hprofile
  constructor
  · rintro ⟨P,hm⟩
    let P' : Hamilton n (Insert (fun u v => E u v=true) x y) :=
      ⟨P.vertex,P.injective,P.covers,fun i hi => (inserted_relation E x y _ _).mp (P.step i hi)⟩
    have hm' : Increasing P' (UpperDegree a b x y) := by
      intro i j hij hj
      change UpperDegree a b x y (P.vertex i) ≤ UpperDegree a b x y (P.vertex j)
      simpa only [hnew] using hm i j hij hj
    exact (upper_interface_iff hn hab habE hbaE hxy hxa hxb hya hyb).mp ⟨P',hm'⟩
  · intro hc
    obtain ⟨P,hm⟩ := (upper_interface_iff hn hab habE hbaE hxy hxa hxb hya hyb).mpr hc
    let P' : Hamilton n (fun u v => InsertBool E x y u v=true) :=
      ⟨P.vertex,P.injective,P.covers,fun i hi => (inserted_relation E x y _ _).mpr (P.step i hi)⟩
    refine ⟨P',?_⟩
    intro i j hij hj
    change Degree (InsertBool E x y) (P.vertex i) ≤ Degree (InsertBool E x y) (P.vertex j)
    simpa only [hnew] using hm i j hij hj

/-- A degree-monotone spanning path using counted graph degrees. -/
def HasIncreasing {n : Nat} (E : Fin n → Fin n → Bool) : Prop :=
  ∃ P : Hamilton n (fun u v => E u v=true), Increasing P (Degree E)

/-- The literal exact-diagonal saturation property: no old degree-monotone
Hamilton path, but every distinct missing undirected pair creates one after
recomputing degrees. Symmetry and loop-freeness are hypotheses on the graph. -/
def Saturated {n : Nat} (E : Fin n → Fin n → Bool) : Prop :=
  ¬ HasIncreasing E ∧ ∀ u v, u≠v → E u v=false → HasIncreasing (InsertBool E u v)

private theorem has_insert_swap {n : Nat} (E : Fin n → Fin n → Bool) (x y : Fin n) :
    HasIncreasing (InsertBool E x y) ↔ HasIncreasing (InsertBool E y x) := by
  have heq : InsertBool E x y=InsertBool E y x := by
    funext u v
    simp [InsertBool,or_comm]
  rw [heq]

/-- Complete source-faithful reduction of the two-cubic-rest-quartic branch.
Every nonedge case is quantified and both orientations are handled. The right
side has only ordinary paths in H or H with the inserted endpoints removed. -/
theorem saturation_interface_iff {n : Nat} (E : Fin n → Fin n → Bool)
    {a b : Fin n} (hn : 5≤n)
    (hsymm : ∀ u v, E u v=E v u) (hloop : ∀ u, E u u=false)
    (hab : a≠b) (habE : E a b=true)
    (hprofile : ∀ v, Degree E v=OldDegree a b v) :
    Saturated E ↔
    (¬ OldCertificate n (fun u v => E u v=true) a b) ∧
    (∀ x, x≠a → x≠b → E a x=false →
      MixedCertificate n (fun u v => E u v=true) a b x) ∧
    (∀ x, x≠a → x≠b → E b x=false →
      MixedCertificate n (fun u v => E u v=true) b a x) ∧
    (∀ x y, x≠a → x≠b → y≠a → y≠b → x≠y → E x y=false →
      UpperCertificate n (fun u v => E u v=true) a b x y) := by
  have hold := actual_old_interface_iff E (by omega) hsymm hab habE hprofile
  have hbaE : E b a=true := by rw [hsymm b a]; exact habE
  have hprofile' : ∀ v, Degree E v=OldDegree b a v := by
    intro v
    rw [hprofile v]
    simp [OldDegree,or_comm]
  constructor
  · rintro ⟨hno,hsat⟩
    refine ⟨?_,?_,?_,?_⟩
    · intro hc
      exact hno (hold.mpr hc)
    · intro x hxa hxb hmissing
      exact (actual_mixed_interface_iff E (by omega) hsymm hloop
        hab hxa.symm hxb.symm hmissing hprofile hno).mp (hsat a x hxa.symm hmissing)
    · intro x hxa hxb hmissing
      exact (actual_mixed_interface_iff E (by omega) hsymm hloop
        hab.symm hxb.symm hxa.symm hmissing hprofile' hno).mp (hsat b x hxb.symm hmissing)
    · intro x y hxa hxb hya hyb hxy hmissing
      exact (actual_upper_interface_iff E hn hsymm hloop hab habE hxy
        hxa hxb hya hyb hmissing hprofile).mp (hsat x y hxy hmissing)
  · rintro ⟨hnoc,ha,hb,hu⟩
    have hno : ¬ HasIncreasing E := by
      intro hp
      exact hnoc (hold.mp hp)
    have ca : ∀ x, x≠a → x≠b → E a x=false → HasIncreasing (InsertBool E a x) := by
      intro x hxa hxb hmissing
      exact (actual_mixed_interface_iff E (by omega) hsymm hloop
        hab hxa.symm hxb.symm hmissing hprofile hno).mpr (ha x hxa hxb hmissing)
    have cb : ∀ x, x≠a → x≠b → E b x=false → HasIncreasing (InsertBool E b x) := by
      intro x hxa hxb hmissing
      exact (actual_mixed_interface_iff E (by omega) hsymm hloop
        hab.symm hxb.symm hxa.symm hmissing hprofile' hno).mpr (hb x hxa hxb hmissing)
    refine ⟨hno,?_⟩
    intro u v huv hmissing
    by_cases hua : u=a
    · subst u
      have hva : v≠a := huv.symm
      by_cases hvb : v=b
      · subst v; simp [habE] at hmissing
      · exact ca v hva hvb hmissing
    · by_cases hub : u=b
      · subst u
        have hvb : v≠b := huv.symm
        by_cases hva : v=a
        · subst v; simp [hbaE] at hmissing
        · exact cb v hva hvb hmissing
      · by_cases hva : v=a
        · subst v
          have hmissing' : E a u=false := by rw [hsymm a u]; exact hmissing
          exact (has_insert_swap E a u).mp (ca u hua hub hmissing')
        · by_cases hvb : v=b
          · subst v
            have hmissing' : E b u=false := by rw [hsymm b u]; exact hmissing
            exact (has_insert_swap E b u).mp (cb u hua hub hmissing')
          · exact (actual_upper_interface_iff E hn hsymm hloop hab habE huv
              hua hub hva hvb hmissing hprofile).mpr (hu u v hua hub hva hvb huv hmissing)

/-- Weak decrease, as permitted by the original definition of a
"degree-monotone path" before choosing an orientation. -/
def Decreasing {V : Type} {n : Nat} {E : V → V → Prop}
    (P : Hamilton n E) (d : V → Nat) : Prop :=
  ∀ i j, i≤j → j<n → d (P.vertex j)≤d (P.vertex i)

/-- Reverse every vertex of a spanning simple path in an undirected graph. -/
def reverseHamilton {V : Type} {n : Nat} {E : V → V → Prop}
    (hn : 0<n) (hsymm : ∀ u v, E u v → E v u) (P : Hamilton n E) : Hamilton n E where
  vertex i := P.vertex (n-1-i)
  injective := by
    intro i j hi hj he
    have hh := P.injective (n-1-i) (n-1-j) (by omega) (by omega) he
    omega
  covers := by
    intro v
    obtain ⟨j,hj,hjv⟩ := P.covers v
    refine ⟨n-1-j,by omega,?_⟩
    simpa [show n-1-(n-1-j)=j by omega] using hjv
  step := by
    intro i hi
    have he := P.step (n-2-i) (by omega)
    have hr := hsymm _ _ he
    rw [show n-2-i+1=n-1-i by omega] at hr
    rw [show n-2-i=n-1-(i+1) by omega] at hr
    exact hr

theorem reverse_decreasing_to_increasing {V : Type} {n : Nat} {E : V → V → Prop}
    {d : V → Nat} (hn : 0<n) (hsymm : ∀ u v, E u v → E v u)
    (P : Hamilton n E) (hdec : Decreasing P d) :
    Increasing (reverseHamilton hn hsymm P) d := by
  intro i j hij hj
  change d (P.vertex (n-1-i)) ≤ d (P.vertex (n-1-j))
  exact hdec (n-1-j) (n-1-i) (by omega) (by omega)

/-- The formal increasing-only convention is exactly the source's
increasing-or-decreasing convention on undirected graphs. -/
theorem either_orientation_iff {V : Type} {n : Nat} {E : V → V → Prop}
    {d : V → Nat} (hn : 0<n) (hsymm : ∀ u v, E u v → E v u) :
    (∃ P : Hamilton n E, Increasing P d ∨ Decreasing P d) ↔
    (∃ P : Hamilton n E, Increasing P d) := by
  constructor
  · rintro ⟨P,hinc|hdec⟩
    · exact ⟨P,hinc⟩
    · exact ⟨reverseHamilton hn hsymm P,reverse_decreasing_to_increasing hn hsymm P hdec⟩
  · rintro ⟨P,hinc⟩
    exact ⟨P,Or.inl hinc⟩

theorem actual_either_orientation_iff {n : Nat} (E : Fin n → Fin n → Bool)
    (hn : 0<n) (hsymm : ∀ u v, E u v=E v u) :
    (∃ P : Hamilton n (fun u v => E u v=true),
      Increasing P (Degree E) ∨ Decreasing P (Degree E)) ↔ HasIncreasing E := by
  apply either_orientation_iff hn
  intro u v h
  rw [hsymm v u]
  exact h

def HasEither {n : Nat} (E : Fin n → Fin n → Bool) : Prop :=
  ∃ P : Hamilton n (fun u v => E u v=true),
    Increasing P (Degree E) ∨ Decreasing P (Degree E)

def SaturatedEither {n : Nat} (E : Fin n → Fin n → Bool) : Prop :=
  ¬ HasEither E ∧ ∀ u v, u≠v → E u v=false → HasEither (InsertBool E u v)

theorem insert_bool_symmetric {n : Nat} (E : Fin n → Fin n → Bool)
    (hsymm : ∀ u v, E u v=E v u) (a x u v : Fin n) :
    InsertBool E a x u v=InsertBool E a x v u := by
  simp [InsertBool,hsymm u v,and_comm,or_comm,or_left_comm]

/-- The reduction applies to the source convention before choosing a path
orientation, including every graph obtained by a nonedge insertion. -/
theorem saturation_orientation_iff {n : Nat} (E : Fin n → Fin n → Bool)
    (hn : 0<n) (hsymm : ∀ u v, E u v=E v u) :
    SaturatedEither E ↔ Saturated E := by
  have hbase := actual_either_orientation_iff E hn hsymm
  have hinsert : ∀ u v, HasEither (InsertBool E u v) ↔ HasIncreasing (InsertBool E u v) := by
    intro u v
    exact actual_either_orientation_iff (InsertBool E u v) hn (insert_bool_symmetric E hsymm u v)
  constructor
  · rintro ⟨hno,hsat⟩
    refine ⟨?_,?_⟩
    · intro h
      exact hno (hbase.mpr h)
    · intro u v huv hm
      exact (hinsert u v).mp (hsat u v huv hm)
  · rintro ⟨hno,hsat⟩
    refine ⟨?_,?_⟩
    · intro h
      exact hno (hbase.mp h)
    · intro u v huv hm
      exact (hinsert u v).mpr (hsat u v huv hm)

/-- Final literal-source equivalence.  No theorem of graph saturation is a
hypothesis: only the graph shape, neighbor-count profile, and simple-graph laws.
The right side is the complete ordinary-path interface, with all missing-edge
quantifiers retained. -/
theorem source_saturation_interface_iff {n : Nat} (E : Fin n → Fin n → Bool)
    {a b : Fin n} (hn : 5≤n)
    (hsymm : ∀ u v, E u v=E v u) (hloop : ∀ u, E u u=false)
    (hab : a≠b) (habE : E a b=true)
    (hprofile : ∀ v, Degree E v=OldDegree a b v) :
    SaturatedEither E ↔
    (¬ OldCertificate n (fun u v => E u v=true) a b) ∧
    (∀ x, x≠a → x≠b → E a x=false →
      MixedCertificate n (fun u v => E u v=true) a b x) ∧
    (∀ x, x≠a → x≠b → E b x=false →
      MixedCertificate n (fun u v => E u v=true) b a x) ∧
    (∀ x y, x≠a → x≠b → y≠a → y≠b → x≠y → E x y=false →
      UpperCertificate n (fun u v => E u v=true) a b x y) := by
  exact (saturation_orientation_iff E (by omega) hsymm).trans
    (saturation_interface_iff E hn hsymm hloop hab habE hprofile)

#print axioms source_saturation_interface_iff
#print axioms saturation_orientation_iff
#print axioms saturation_interface_iff
#print axioms actual_either_orientation_iff
#print axioms actual_upper_interface_iff
#print axioms actual_old_interface_iff
#print axioms actual_mixed_interface_iff
#print axioms mixed_interface_iff
#print axioms mixed_interface_necessary
#print axioms degree_insert
#print axioms mixed_degree_profile
#print axioms mixed_extremes
#print axioms restore_if_second
#print axioms mixed_position_gate

end MixedInterface9
