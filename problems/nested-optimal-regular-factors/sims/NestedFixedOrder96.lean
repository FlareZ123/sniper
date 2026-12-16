import Std

/-! Independent fixed-order nested factor certificate.  All variables are
unbounded.  The odd-order complement is an actual symmetric neighbor-list
graph, with no loops, no duplicate neighbors, and degree d at every vertex. -/
namespace NestedFixedOrder96
set_option linter.unusedVariables false

def shift (a i h : Nat) : Nat := if i+h<a then i+h else i+h-a
def unshift (a h j : Nat) : Nat := if h≤j then j-h else a+j-h

theorem shift_bound (a i h : Nat) (hi : i<a) (hh : h<a) : shift a i h<a := by
  unfold shift; split <;> omega

theorem unshift_bound (a h j : Nat) (hh : h<a) (hj : j<a) : unshift a h j<a := by
  unfold unshift; split <;> omega

theorem shift_inverse (a i h : Nat) (hi : i<a) (hh : h<a) :
    unshift a h (shift a i h)=i := by
  unfold shift unshift; split <;> split <;> omega

theorem unshift_inverse (a h j : Nat) (hh : h<a) (hj : j<a) :
    shift a (unshift a h j) h=j := by
  unfold shift unshift; split <;> split <;> omega

theorem shift_injective (a i h k : Nat) (hi : i<a) (hh : h<a) (hk : k<a)
    (H : shift a i h=shift a i k) : h=k := by
  unfold shift at H; split at H <;> split at H <;> omega

theorem unshift_injective (a j h k : Nat) (hj : j<a) (hh : h<a) (hk : k<a)
    (H : unshift a h j=unshift a k j) : h=k := by
  unfold unshift at H; split at H <;> split at H <;> omega

inductive V where
  | left (i : Nat)
  | right (j : Nat)
  | extra
  deriving DecidableEq, Repr

def valid (a : Nat) : V → Prop
  | .left i => i<a
  | .right j => j<a
  | .extra => True

def mate (j : Nat) : Nat := if j%2=0 then j+1 else j-1

theorem mate_properties (a d j : Nat) (hd : d+2≤a) (he : d%2=0)
    (hj : 2≤j ∧ j<d+2) :
    2≤mate j ∧ mate j<d+2 ∧ mate j<a ∧ mate j≠j ∧ mate (mate j)=j := by
  unfold mate; split <;> split <;> omega

-- A d-regular bipartite circulant on two a-sets has shifts 2,...,d+1.
-- At its first d rows reroute the shift-2 edge to the extra vertex.
-- Pair the d distinct deficient right vertices 2,...,d+1.
def leftEntry (a d i h : Nat) : V :=
  if h=0 ∧ i<d then .extra else .right (shift a i (h+2))
def rightEntry (a d j h : Nat) : V :=
  if h=0 ∧ 2≤j ∧ j<d+2 then .right (mate j) else .left (unshift a (h+2) j)
def nbrs (a d : Nat) : V → List V
  | .left i => (List.range d).map (leftEntry a d i)
  | .right j => (List.range d).map (rightEntry a d j)
  | .extra => (List.range d).map V.left

def adj (a d : Nat) (u v : V) : Prop := v ∈ nbrs a d u

theorem degree (a d : Nat) (v : V) : (nbrs a d v).length=d := by
  cases v <;> simp [nbrs]

theorem no_duplicate (a d : Nat) (hd : d+2≤a) (v : V) (hv : valid a v) :
    (nbrs a d v).Nodup := by
  cases v with
  | left i =>
    change ((List.range d).map (leftEntry a d i)).Nodup
    change List.Pairwise (· ≠ ·) _
    rw [List.pairwise_map]
    apply List.nodup_range.imp_of_mem
    intro h k hm km hne heq
    have hi : i<a := hv
    have hh := List.mem_range.mp hm
    have hk := List.mem_range.mp km
    unfold leftEntry at heq
    split at heq <;> split at heq
    · rename_i h0 k0; exact hne (by omega)
    · contradiction
    · contradiction
    · exact hne (by have := shift_injective a i (h+2) (k+2) hi (by omega) (by omega) (V.right.inj heq); omega)
  | right j =>
    change ((List.range d).map (rightEntry a d j)).Nodup
    change List.Pairwise (· ≠ ·) _
    rw [List.pairwise_map]
    apply List.nodup_range.imp_of_mem
    intro h k hm km hne heq
    have hj : j<a := hv
    have hh := List.mem_range.mp hm
    have hk := List.mem_range.mp km
    unfold rightEntry at heq
    split at heq <;> split at heq
    · rename_i h0 k0; exact hne (by omega)
    · contradiction
    · contradiction
    · exact hne (by have := unshift_injective a j (h+2) (k+2) hj (by omega) (by omega) (V.left.inj heq); omega)
  | extra =>
    change List.Pairwise (· ≠ ·) ((List.range d).map V.left)
    rw [List.pairwise_map]
    exact List.nodup_range.imp (fun h e => h (V.left.inj e))

theorem all_valid (a d : Nat) (hd : d+2≤a) (he : d%2=0)
    (u v : V) (hu : valid a u) (H : adj a d u v) : valid a v := by
  cases u with
  | left i =>
    obtain ⟨h,hh,rfl⟩ := List.mem_map.mp H
    have hi : i<a := hu
    have hh' := List.mem_range.mp hh
    unfold leftEntry; split
    · trivial
    · exact shift_bound a i (h+2) hi (by omega)
  | right j =>
    obtain ⟨h,hh,rfl⟩ := List.mem_map.mp H
    have hj : j<a := hu
    have hh' := List.mem_range.mp hh
    unfold rightEntry; split
    · rename_i hc; exact (mate_properties a d j hd he hc.2).2.2.1
    · exact unshift_bound a (h+2) j (by omega) hj
  | extra =>
    obtain ⟨h,hh,rfl⟩ := List.mem_map.mp H
    change h<a
    have := List.mem_range.mp hh; omega

-- The only changed shift has h=0.  Precisely its first d rows and
-- columns 2,...,d+1 are removed on both sides.
theorem reroute_match (a d i j h : Nat) (hd : d+2≤a)
    (hi : i<a) (hj : j<a) (hh : h<d) (H : shift a i (h+2)=j) :
    (h=0 ∧ i<d) ↔ (h=0 ∧ 2≤j ∧ j<d+2) := by
  unfold shift at H; split at H <;> omega

theorem symmetric (a d : Nat) (hd : d+2≤a) (he : d%2=0)
    (u v : V) (hu : valid a u) (hv : valid a v)
    (H : adj a d u v) : adj a d v u := by
  cases u with
  | left i =>
    obtain ⟨h,hh,rfl⟩ := List.mem_map.mp H
    have hi : i<a := hu
    have hh' := List.mem_range.mp hh
    by_cases hc : h=0 ∧ i<d
    · simp only [leftEntry,ite_eq_left hc] at hv ⊢
      apply List.mem_map.mpr
      exact ⟨i,List.mem_range.mpr hc.2,rfl⟩
    · simp only [leftEntry,ite_eq_right hc] at hv ⊢
      let j := shift a i (h+2)
      have hj : j<a := hv
      have hm := reroute_match a d i j h hd hi hj hh' rfl
      apply List.mem_map.mpr
      refine ⟨h,hh,?_⟩
      unfold rightEntry
      rw [ite_eq_right (fun x => hc (hm.mpr x)),shift_inverse a i (h+2) hi (by omega)]
  | right j =>
    obtain ⟨h,hh,rfl⟩ := List.mem_map.mp H
    have hj : j<a := hu
    have hh' := List.mem_range.mp hh
    by_cases hc : h=0 ∧ 2≤j ∧ j<d+2
    · simp only [rightEntry,ite_eq_left hc] at hv ⊢
      have hm := mate_properties a d j hd he hc.2
      apply List.mem_map.mpr
      refine ⟨0,List.mem_range.mpr (by omega),?_⟩
      unfold rightEntry
      rw [ite_eq_left ⟨rfl,hm.1,hm.2.1⟩,hm.2.2.2.2]
    · simp only [rightEntry,ite_eq_right hc] at hv ⊢
      let i := unshift a (h+2) j
      have hi : i<a := hv
      have hsh : shift a i (h+2)=j := unshift_inverse a (h+2) j (by omega) hj
      have hm := reroute_match a d i j h hd hi hj hh' hsh
      apply List.mem_map.mpr
      refine ⟨h,hh,?_⟩
      unfold leftEntry
      rw [ite_eq_right (fun x => hc (hm.mp x)),hsh]
  | extra =>
    obtain ⟨h,hh,rfl⟩ := List.mem_map.mp H
    have hh' := List.mem_range.mp hh
    apply List.mem_map.mpr
    refine ⟨0,List.mem_range.mpr (by omega),?_⟩
    simp [leftEntry,hh']

theorem loopless (a d : Nat) (hd : d+2≤a) (he : d%2=0)
    (u : V) (_hu : valid a u) : ¬ adj a d u u := by
  intro H
  cases u with
  | left i =>
    obtain ⟨h,_,H⟩ := List.mem_map.mp H
    unfold leftEntry at H; split at H <;> contradiction
  | right j =>
    obtain ⟨h,_,H⟩ := List.mem_map.mp H
    unfold rightEntry at H; split at H
    · rename_i hc
      exact (mate_properties a d j hd he hc.2).2.2.2.1 (V.right.inj H)
    · contradiction
  | extra =>
    obtain ⟨h,_,H⟩ := List.mem_map.mp H
    contradiction

-- The literal alternating Hamilton cycle is disjoint from the complement.
-- Its edges are left i--right i, left i--right (i+1) for i<a-1,
-- left (a-1)--extra, and extra--right 0.
theorem no_left_left (a d i k : Nat) : ¬adj a d (.left i) (.left k) := by
  intro H; obtain ⟨h,_,H⟩ := List.mem_map.mp H
  unfold leftEntry at H; split at H <;> contradiction

theorem no_diagonal (a d i : Nat) (hd : d+2≤a) (hi : i<a) :
    ¬adj a d (.left i) (.right i) := by
  intro H; obtain ⟨h,hh,H⟩ := List.mem_map.mp H
  have hh' := List.mem_range.mp hh
  unfold leftEntry at H; split at H
  · contradiction
  · have H' := V.right.inj H; unfold shift at H'; split at H' <;> omega

theorem no_next (a d i : Nat) (hd : d+2≤a) (hi : i+1<a) :
    ¬adj a d (.left i) (.right (i+1)) := by
  intro H; obtain ⟨h,hh,H⟩ := List.mem_map.mp H
  have hh' := List.mem_range.mp hh
  unfold leftEntry at H; split at H
  · contradiction
  · have H' := V.right.inj H; unfold shift at H'; split at H' <;> omega

theorem no_last_extra (a d : Nat) (hd : d+2≤a) :
    ¬adj a d (.left (a-1)) .extra := by
  intro H; obtain ⟨h,_,H⟩ := List.mem_map.mp H
  unfold leftEntry at H; split at H
  · rename_i hc; omega
  · contradiction

theorem no_extra_right (a d j : Nat) : ¬adj a d .extra (.right j) := by
  intro H; obtain ⟨h,_,H⟩ := List.mem_map.mp H
  contradiction

theorem odd_complement_certificate (a d : Nat) (hd : d+2≤a) (he : d%2=0) :
    (∀ v, valid a v → (nbrs a d v).length=d ∧ (nbrs a d v).Nodup ∧
      ¬adj a d v v ∧ (∀ w,adj a d v w → valid a w ∧ adj a d w v)) ∧
    (∀ i k, ¬adj a d (.left i) (.left k)) ∧
    (∀ i, i<a → ¬adj a d (.left i) (.right i)) ∧
    (∀ i, i+1<a → ¬adj a d (.left i) (.right (i+1))) ∧
    ¬adj a d (.left (a-1)) .extra ∧ ¬adj a d .extra (.right 0) := by
  refine ⟨?_,no_left_left a d,(fun i => no_diagonal a d i hd),(fun i => no_next a d i hd),no_last_extra a d hd,no_extra_right a d 0⟩
  intro v hv
  refine ⟨degree a d v,no_duplicate a d hd v hv,loopless a d hd he v hv,?_⟩
  intro w H
  have hw := all_valid a d hd he v w hv H
  exact ⟨hw,symmetric a d hd he v w hv hw H⟩

-- Parameter coverage for the odd dense regime: n=2a+1, r even,
-- 2(r-1)>n, and r<n.  The complement degree is even and d+2<=a.
theorem odd_parameters (a r : Nat) (hr : r<2*a+1) (h : 2*a+1<2*(r-1))
    (he : r%2=0) : (2*a-r)%2=0 ∧ 2*a-r+2≤a ∧ r+(2*a-r)=2*a := by
  omega

#print axioms shift_inverse
#print axioms unshift_inverse
#print axioms odd_complement_certificate
#print axioms odd_parameters
end NestedFixedOrder96
