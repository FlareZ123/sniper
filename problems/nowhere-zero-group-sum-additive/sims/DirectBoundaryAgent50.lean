import Std

/- Core local steps in the direct, subgroup-free boundary construction.
   The model uses actual unsigned incidence sums of edge occurrences.
   The group laws are parameters of the theorem, not admitted axioms. -/
namespace DirectBoundaryAgent50

structure GroupOps (A : Type) where
  zero : A
  add : A → A → A
  neg : A → A
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  zero_add : ∀ a, add zero a = a
  add_neg : ∀ a, add a (neg a) = zero

variable {A : Type} (M : GroupOps A)

namespace GroupOps

local instance : Std.Associative M.add := ⟨M.assoc⟩
local instance : Std.Commutative M.add := ⟨M.comm⟩

theorem add_zero (a : A) : M.add a M.zero = a := by
  rw [M.comm, M.zero_add]

theorem neg_add_self (a : A) : M.add (M.neg a) a = M.zero := by
  rw [M.comm, M.add_neg]

theorem cancel_left (a b c : A) (h : M.add a b = M.add a c) : b = c := by
  have h' := congrArg (M.add (M.neg a)) h
  rw [← M.assoc, neg_add_self, M.zero_add, ← M.assoc, neg_add_self, M.zero_add] at h'
  exact h'

theorem cancel_right (a b c : A) (h : M.add b a = M.add c a) : b = c := by
  apply cancel_left M a b c
  simpa only [M.comm a b,M.comm a c] using h

def sub (a b : A) : A := M.add a (M.neg b)

theorem add_sub (a b : A) : M.add b (M.sub a b) = a := by
  unfold sub
  rw [M.comm a (M.neg b), ← M.assoc, M.add_neg, M.zero_add]

theorem sub_eq_zero_iff (a b : A) : M.sub a b = M.zero ↔ a=b := by
  constructor
  · intro h
    have he := add_sub M a b
    rw [h,add_zero] at he
    exact he.symm
  · rintro rfl
    exact M.add_neg _

theorem solve_unique (b x a : A) : M.add b x = a ↔ x = M.sub a b := by
  constructor
  · intro h
    apply cancel_left M b
    rw [h,add_sub]
  · intro h
    rw [h,add_sub]

-- A finite list of distinct available values cannot be covered by a shorter
-- list of forbidden values. The latter may have duplicates.
theorem choose_avoid (P F : List A) (hp : P.Nodup) (h : F.length < P.length) :
    ∃ a ∈ P, a ∉ F := by
  classical
  by_cases hex : ∃ a ∈ P, a ∉ F
  · exact hex
  · exfalso
    have hsub : P ⊆ F := by
      intro a ha
      by_cases hf : a ∈ F
      · exact hf
      · exact False.elim (hex ⟨a,ha,hf⟩)
    have hle := hp.length_le_of_subset hsub
    omega

-- A palette of three values allows a nonzero label and one independent
-- endpoint guard simultaneously.
theorem palette_guard (P : List A) (hp : P.Nodup) (hlen : 3 ≤ P.length)
    (b c p : A) : ∃ x : A, x ≠ M.zero ∧ M.add b x ∈ P ∧ M.add c x ≠ p := by
  obtain ⟨t,ht,hn⟩ := choose_avoid P [b,M.add b (M.sub p c)] hp (by simp; omega)
  refine ⟨M.sub t b, ?_, ?_, ?_⟩
  · intro hz
    have he := (sub_eq_zero_iff M t b).mp hz
    apply hn
    simp [he]
  · rwa [add_sub]
  · intro h
    have hx := (solve_unique M c (M.sub t b) p).mp h
    have he : t = M.add b (M.sub p c) := by
      rw [← hx,add_sub]
    apply hn
    simp [he]

-- Free edge: zero and one equality at each endpoint can be excluded.
theorem free_two_guards (P : List A) (hp : P.Nodup) (hlen : 4 ≤ P.length)
    (b c p q : A) : ∃ x ∈ P, x ≠ M.zero ∧ M.add b x ≠ p ∧ M.add c x ≠ q := by
  obtain ⟨x,hx,hn⟩ := choose_avoid P [M.zero,M.sub p b,M.sub q c] hp (by simp; omega)
  refine ⟨x,hx,?_,?_,?_⟩
  · intro h; apply hn; simp [h]
  · intro h; apply hn; simp [(solve_unique M b x p).mp h]
  · intro h; apply hn; simp [(solve_unique M c x q).mp h]

-- The two final vertices can share a label without any conflict with the
-- two lists of already fixed neighbour weights if there are enough values.
theorem final_avoid (P R S : List A) (hp : P.Nodup)
    (hlen : 1 + R.length + S.length < P.length) (b c : A) :
    ∃ x ∈ P, x ≠ M.zero ∧ M.add b x ∉ R ∧ M.add c x ∉ S := by
  let F := M.zero :: (R.map (fun p => M.sub p b) ++ S.map (fun p => M.sub p c))
  have hf : F.length < P.length := by simpa [F,Nat.add_assoc,Nat.add_comm,Nat.add_left_comm] using hlen
  obtain ⟨x,hx,hn⟩ := choose_avoid P F hp hf
  refine ⟨x,hx,?_,?_,?_⟩
  · intro h; apply hn; simp [F,h]
  · intro h
    apply hn
    have hm : M.sub (M.add b x) b ∈ R.map (fun p => M.sub p b) := List.mem_map.mpr ⟨M.add b x,h,rfl⟩
    have he : M.sub (M.add b x) b = x := ((solve_unique M b x (M.add b x)).mp rfl).symm
    rw [he] at hm
    simp [F,hm]
  · intro h
    apply hn
    have hm : M.sub (M.add c x) c ∈ S.map (fun p => M.sub p c) := List.mem_map.mpr ⟨M.add c x,h,rfl⟩
    have he : M.sub (M.add c x) c = x := ((solve_unique M c x (M.add c x)).mp rfl).symm
    rw [he] at hm
    simp [F,hm]

variable {V : Type} [DecidableEq V]
abbrev Labelled (V A : Type) := (V × V) × A

def contribution (ea : Labelled V A) (v : V) : A :=
  M.add (if ea.1.1 = v then ea.2 else M.zero)
        (if ea.1.2 = v then ea.2 else M.zero)

def weight : List (Labelled V A) → V → A
  | [], _ => M.zero
  | ea :: L, v => M.add (M.contribution ea v) (weight L v)

theorem weight_cons_left (L : List (Labelled V A)) (u v : V) (x : A) (h : u ≠ v) :
    M.weight (((u,v),x)::L) u = M.add (M.weight L u) x := by
  simp [weight,contribution,Ne.symm h,add_zero,M.comm]

theorem weight_cons_right (L : List (Labelled V A)) (u v : V) (x : A) (h : u ≠ v) :
    M.weight (((u,v),x)::L) v = M.add (M.weight L v) x := by
  simp [weight,contribution,h,M.zero_add,M.comm]

theorem weight_cons_other (L : List (Labelled V A)) (u v w : V) (x : A)
    (hu : u ≠ w) (hv : v ≠ w) : M.weight (((u,v),x)::L) w = M.weight L w := by
  simp [weight,contribution,hu,hv,M.zero_add]

-- A nonroot leaf can be completed in its palette, while avoiding a specified
-- sum at its parent. All other actual vertex sums are unchanged.
theorem leaf_guard_actual (L : List (Labelled V A)) (u v : V) (h : u ≠ v)
    (P : List A) (hp : P.Nodup) (hlen : 3 ≤ P.length) (p : A) :
    ∃ x, x ≠ M.zero ∧ M.weight (((u,v),x)::L) u ∈ P ∧
      M.weight (((u,v),x)::L) v ≠ p ∧
      (∀ w, u ≠ w → v ≠ w → M.weight (((u,v),x)::L) w = M.weight L w) := by
  obtain ⟨x,hx,hu,hv⟩ := palette_guard M P hp hlen (M.weight L u) (M.weight L v) p
  exact ⟨x,hx,by rwa [weight_cons_left M L u v x h],
    by rwa [weight_cons_right M L u v x h],fun w => weight_cons_other M L u v w x⟩

-- A root with a reserved external edge can complete a child first, then
-- attain the root's exact prescribed weight with a nonzero private label.
theorem finish_child_private (L : List (Labelled V A)) (u r z : V)
    (hur : u ≠ r) (huz : u ≠ z) (hrz : r ≠ z)
    (P : List A) (hp : P.Nodup) (hlen : 3 ≤ P.length) (p : A) :
    ∃ x y, x ≠ M.zero ∧ y ≠ M.zero ∧
      M.weight (((r,z),y)::((u,r),x)::L) u ∈ P ∧
      M.weight (((r,z),y)::((u,r),x)::L) r = p ∧
      (∀ w, u ≠ w → r ≠ w → z ≠ w →
        M.weight (((r,z),y)::((u,r),x)::L) w = M.weight L w) := by
  obtain ⟨x,hx,hu,hr,_⟩ := leaf_guard_actual M L u r hur P hp hlen p
  let L' := ((u,r),x)::L
  let y := M.sub p (M.weight L' r)
  have hy : y ≠ M.zero := by
    intro h
    have he := (sub_eq_zero_iff M p (M.weight L' r)).mp h
    exact hr he.symm
  refine ⟨x,y,hx,hy,?_,?_,?_⟩
  · change M.weight (((r,z),y)::L') u ∈ P
    rwa [weight_cons_other M L' r z u y hur.symm huz.symm]
  · change M.weight (((r,z),y)::L') r = p
    rw [weight_cons_left M L' r z y hrz]
    exact add_sub M p (M.weight L' r)
  · intro w hw1 hw2 hw3
    rw [weight_cons_other M L' r z w y hw2 hw3]
    exact weight_cons_other M L u r w x hw1 hw2

-- Boundary-free finale: the helper b first receives a palette value,
-- ensuring that r and a have different sums excluding their shared edge.
-- The final shared edge can avoid all previous neighbour weights at both.
theorem finish_two_edges (L : List (Labelled V A)) (r a b : V)
    (hra : r ≠ a) (hrb : r ≠ b) (hab : a ≠ b)
    (P H R S : List A) (hp : P.Nodup) (hq : H.Nodup)
    (hh : 3 ≤ H.length) (hlen : 1+R.length+S.length < P.length) :
    ∃ y x, y ≠ M.zero ∧ x ≠ M.zero ∧
      M.weight (((r,a),x)::((b,r),y)::L) b ∈ H ∧
      M.weight (((r,a),x)::((b,r),y)::L) r ≠ M.weight (((r,a),x)::((b,r),y)::L) a ∧
      M.weight (((r,a),x)::((b,r),y)::L) r ∉ R ∧
      M.weight (((r,a),x)::((b,r),y)::L) a ∉ S ∧
      (∀ w, r ≠ w → a ≠ w → b ≠ w →
        M.weight (((r,a),x)::((b,r),y)::L) w = M.weight L w) := by
  obtain ⟨y,hy,hb,hr,_⟩ := leaf_guard_actual M L b r hrb.symm H hq hh (M.weight L a)
  let L' := ((b,r),y)::L
  have ha : M.weight L' a = M.weight L a := weight_cons_other M L b r a y hab.symm hra
  have hdiff : M.weight L' r ≠ M.weight L' a := by rwa [ha]
  obtain ⟨x,_,hx,hr',ha'⟩ := final_avoid M P R S hp hlen (M.weight L' r) (M.weight L' a)
  refine ⟨y,x,hy,hx,?_,?_,?_,?_,?_⟩
  · change M.weight (((r,a),x)::L') b ∈ H
    rwa [weight_cons_other M L' r a b x hrb hab]
  · change M.weight (((r,a),x)::L') r ≠ M.weight (((r,a),x)::L') a
    rw [weight_cons_left M L' r a x hra,weight_cons_right M L' r a x hra]
    intro he
    exact hdiff (cancel_right M x _ _ he)
  · change M.weight (((r,a),x)::L') r ∉ R
    rwa [weight_cons_left M L' r a x hra]
  · change M.weight (((r,a),x)::L') a ∉ S
    rwa [weight_cons_right M L' r a x hra]
  · intro w hw1 hw2 hw3
    rw [weight_cons_other M L' r a w x hw1 hw2]
    exact weight_cons_other M L b r w y hw3 hw1

end GroupOps

-- The improved bound uses all odd orders >=11 (and order 9 separately).
theorem odd_order_rounding (c : Nat) (hc : 6 ≤ c) :
    ∃ q : Nat, q % 2 = 1 ∧ 9 ≤ q ∧ c+2 ≤ q ∧ q ≤ c+3 := by
  let q := c + 2 + ((1 + 2 - (c+2) % 2) % 2)
  refine ⟨q, ?_, ?_, ?_, ?_⟩ <;> dsimp [q] <;> omega

#print axioms GroupOps.choose_avoid
#print axioms GroupOps.palette_guard
#print axioms GroupOps.free_two_guards
#print axioms GroupOps.final_avoid
#print axioms GroupOps.leaf_guard_actual
#print axioms GroupOps.finish_child_private
#print axioms GroupOps.finish_two_edges
#print axioms odd_order_rounding
end DirectBoundaryAgent50
