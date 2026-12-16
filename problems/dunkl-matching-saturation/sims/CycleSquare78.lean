import Std

namespace CycleSquare78

/- The path remaining after deleting three consecutive cycle vertices
   is indexed 0,...,m-1. The three deleted vertices have possible partners
   {0,m-1}, {m-2,m-1}, {0,1}, respectively. -/
def Boundary (m x : Nat) : Prop := x < 2 ∨ m-2 ≤ x

def Partners (m x y : Nat) : Prop :=
  ∃ a b c : Nat, (a=0 ∨ a=m-1) ∧ (b=m-2 ∨ b=m-1) ∧ (c=0 ∨ c=1) ∧
    a≠b ∧ a≠c ∧ b≠c ∧ a≠x ∧ a≠y ∧ b≠x ∧ b≠y ∧ c≠x ∧ c≠y

/-- If the two removed vertices are boundary vertices, only two of the
    four possible partners remain, so three distinct choices are impossible. -/
theorem partners_only_if (m x y : Nat) (hm : 5≤m) (hx : x<m) (hy : y<m)
    (hne : x≠y) (H : Partners m x y) : ¬ (Boundary m x ∧ Boundary m y) := by
  rcases H with ⟨a,b,c,ha,hb,hc,hab,hac,hbc,hax,hay,hbx,hby,hcx,hcy⟩
  intro Hxy
  unfold Boundary at Hxy
  omega

/-- Every deletion of at most one boundary vertex leaves a suitable triple. -/
theorem partners_avoid_one (m x y : Nat) (hm : 5≤m)
    (hx : ¬ Boundary m x) : Partners m x y := by
  unfold Boundary at hx
  unfold Partners
  by_cases h0 : y=0
  · refine ⟨m-1,m-2,1,Or.inr rfl,Or.inl rfl,Or.inr rfl,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> omega
  by_cases h1 : y=1
  · refine ⟨m-1,m-2,0,Or.inr rfl,Or.inl rfl,Or.inl rfl,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> omega
  by_cases h2 : y=m-2
  · refine ⟨0,m-1,1,Or.inl rfl,Or.inr rfl,Or.inr rfl,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> omega
  · refine ⟨0,m-2,1,Or.inl rfl,Or.inl rfl,Or.inr rfl,?_,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;> omega

theorem partners_symm (m x y : Nat) : Partners m x y ↔ Partners m y x := by
  constructor <;> intro H <;>
    rcases H with ⟨a,b,c,ha,hb,hc,hab,hac,hbc,hax,hay,hbx,hby,hcx,hcy⟩ <;>
    exact ⟨a,b,c,ha,hb,hc,hab,hac,hbc,hay,hax,hby,hbx,hcy,hcx⟩

theorem partners_iff (m x y : Nat) (hm : 5≤m) (hx : x<m) (hy : y<m)
    (hne : x≠y) : Partners m x y ↔ ¬ (Boundary m x ∧ Boundary m y) := by
  constructor
  · exact partners_only_if m x y hm hx hy hne
  · intro H
    by_cases h : Boundary m x
    · have h' : ¬ Boundary m y := fun hy' => H ⟨h,hy'⟩
      exact (partners_symm m x y).mpr (partners_avoid_one m y x hm h')
    · exact partners_avoid_one m x y hm h

/-- Literal retained edge in the residual square of a path. -/
def GoodEdge (m x y : Nat) : Prop :=
  x<m ∧ y<m ∧ x≠y ∧ x≤y+2 ∧ y≤x+2 ∧ Partners m x y

theorem good_symm (m x y : Nat) (H : GoodEdge m x y) : GoodEdge m y x := by
  rcases H with ⟨hx,hy,hne,h1,h2,hp⟩
  exact ⟨hy,hx,hne.symm,h2,h1,(partners_symm m x y).mp hp⟩

theorem middle_edge (m x y : Nat) (hm : 5≤m) (hx : x<m) (hy : y<m)
    (hne : x≠y) (h1 : x≤y+2) (h2 : y≤x+2) (hmiddle : ¬ Boundary m x) :
    GoodEdge m x y :=
  ⟨hx,hy,hne,h1,h2,partners_avoid_one m x y hm hmiddle⟩

inductive Walk (m : Nat) : Nat → Nat → Prop
  | refl (a : Nat) : Walk m a a
  | step {a b c : Nat} : Walk m a b → GoodEdge m b c → Walk m a c

/-- All middle vertices connect to 2 along the retained path edges. -/
theorem middle_walk (m x : Nat) (hm : 5≤m) (hx : 2≤x) (hx' : x+2<m) :
    Walk m 2 x := by
  induction x with
  | zero => omega
  | succ x ih =>
    by_cases h : x+1=2
    · simpa [h] using (Walk.refl (m:=m) 2)
    · have hprev : 2≤x := by omega
      have hw := ih hprev (by omega)
      apply Walk.step hw
      apply middle_edge m x (x+1) hm <;> try omega
      unfold Boundary
      omega

/-- The good-edge residual graph is connected for every m>=5, including
    the five-vertex base case. This is a uniform theorem, not a census. -/
theorem residual_connected (m x : Nat) (hm : 5≤m) (hx : x<m) : Walk m 2 x := by
  by_cases hleft : x<2
  · apply Walk.step (Walk.refl (m:=m) 2)
    apply middle_edge m 2 x hm <;> try omega
    unfold Boundary
    omega
  by_cases hright : m-2≤x
  · have hw := middle_walk m (m-3) hm (by omega) (by omega)
    apply Walk.step hw
    apply middle_edge m (m-3) x hm <;> try omega
    unfold Boundary
    omega
  · exact middle_walk m x hm (by omega) (by omega)

open Lean.Grind

/-- Generic commutative-ring identities underlying the splitting lifts,
    including characteristic two. -/
theorem split_one {R : Type} [CommRing R] (a b v : R) : a-b=(a-v)+(v-b) := by grind

theorem split_two {R : Type} [CommRing R] (a b c d : R) : (a-c)*(b-d)=(a-b)*(c-d)+(a-d)*(b-c) := by grind

theorem split_incident {R : Type} [CommRing R] (a b c v : R) : (v-a)*(b-c)=(v-b)*(a-c)+(v-c)*(b-a) := by grind

#print axioms partners_iff
#print axioms residual_connected
#print axioms split_one
#print axioms split_two
#print axioms split_incident

end CycleSquare78
