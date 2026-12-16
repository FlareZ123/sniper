import Std

/-! Discrete and integer core of the common-isolated scalar-C3 exclusion.
The analytic Fourier/filtration lemmas are explicitly hypotheses of
`common_isolated_impossible`; this file does not formalize bicirculants. -/
namespace ScalarC3Complete27

inductive Vertex where
  | a | b | c | d
  deriving DecidableEq, Repr

inductive Edge where
  | ab | ac | ad | bc | bd | cd
  deriving DecidableEq, Repr

open Vertex Edge

def complement : Edge -> Edge
  | ab => cd | ac => bd | ad => bc | bc => ad | bd => ac | cd => ab

def contains : Edge -> Vertex -> Bool
  | ab, a | ab, b | ac, a | ac, c | ad, a | ad, d => true
  | bc, b | bc, c | bd, b | bd, d | cd, c | cd, d => true
  | _, _ => false

theorem complement_involutive (e : Edge) : complement (complement e) = e := by
  cases e <;> rfl

theorem complementary_disjoint (e : Edge) (v : Vertex) :
    contains e v = true -> contains (complement e) v = false := by
  cases e <;> cases v <;> decide

theorem complementary_cover (e : Edge) (v : Vertex) :
    contains e v = false -> contains (complement e) v = true := by
  cases e <;> cases v <;> decide

theorem distinct_edge_intersection (e f : Edge) (u v : Vertex) :
    e ≠ f -> contains e u = true -> contains f u = true ->
    contains e v = true -> contains f v = true -> u = v := by
  cases e <;> cases f <;> cases u <;> cases v <;> decide

theorem complementary_union_covers_other (e f : Edge) (z v : Vertex) :
    e ≠ f -> contains e z = true -> contains f z = true ->
    v ≠ z -> contains (complement e) v = true \/ contains (complement f) v = true := by
  cases e <;> cases f <;> cases z <;> cases v <;> decide

inductive Merge where
  | X -- A=C ≠ B
  | Y -- A=B ≠ C
  | Z -- A=B=C
  deriving DecidableEq, Repr

open Merge
abbrev Graph := Edge -> Bool
abbrev Types := Vertex -> Merge

def Matching (g : Graph) (e : Edge) : Prop :=
  g e = true /\ g (complement e) = true

def HasType (t : Types) (e : Edge) (k : Merge) : Prop :=
  exists v, contains e v = true /\ t v = k

def AllType (t : Types) (e : Edge) (k : Merge) : Prop :=
  forall v, contains e v = true -> t v = k

def Eligible (g h : Graph) (e : Edge) : Prop :=
  Matching g e /\ h e = true /\ h (complement e) = false

theorem matching_flip {g : Graph} {e : Edge} (hm : Matching g e) :
    Matching g (complement e) := by
  exact ⟨hm.2, by simpa [complement_involutive] using hm.1⟩

-- If every matching edge is either shared or has a shared complement,
-- and no common matching exists, each sheet has an eligible shared edge.
theorem find_eligible {g h : Graph} {e : Edge}
    (hm : Matching g e) (hn : ¬ Matching h e)
    (hx : h e = true \/ h (complement e) = true) :
    exists q, Eligible g h q := by
  rcases hx with he | hc
  · have hcf : h (complement e) = false := by
      cases h' : h (complement e)
      · rfl
      · exact False.elim (hn ⟨he,h'⟩)
    exact ⟨e,hm,he,hcf⟩
  · have hef : h e = false := by
      cases h' : h e
      · rfl
      · exact False.elim (hn ⟨h',hc⟩)
    exact ⟨complement e,matching_flip hm,hc,by simpa [complement_involutive] using hef⟩

-- The exact finite endgame. Each displayed assumption is a separate
-- proved analytic restriction in the companion manuscript.
theorem common_isolated_impossible
    (g0 g1 : Graph) (t : Types) (merge5 : Vertex -> Prop)
    (m0 : exists e, Matching g0 e) (m1 : exists e, Matching g1 e)
    (no_common : forall e, Matching g0 e -> ¬ Matching g1 e)
    (noZ_Y0 : forall e, Matching g0 e -> ¬ HasType t e Z -> AllType t e Y)
    (noZ_Y1 : forall e, Matching g1 e -> ¬ HasType t e Z -> AllType t e Y)
    (excl_Z0 : forall e, Matching g0 e -> g1 (complement e) = false -> HasType t e Z)
    (excl_Z1 : forall e, Matching g1 e -> g0 (complement e) = false -> HasType t e Z)
    (twoZ_merge0 : forall e, Matching g0 e -> g1 (complement e) = false -> HasType t (complement e) Z ->
      forall v, contains e v = true -> t v = Z -> merge5 v)
    (twoZ_merge1 : forall e, Matching g1 e -> g0 (complement e) = false -> HasType t (complement e) Z ->
      forall v, contains e v = true -> t v = Z -> merge5 v)
    (merge5_unique : forall u v, t u = Z -> t v = Z -> merge5 u -> merge5 v -> u = v)
    (eligible_allZ1 : forall e, Eligible g1 g0 e ->
        forall v, t v = Z -> contains e v = true)
    (eligible_allZ0 : forall e, Eligible g0 g1 e ->
        forall v, t v = Z -> contains e v = true)
    (leaf_obstruction : forall e, Eligible g0 g1 e ->
      HasType t e Y -> HasType t (complement e) Y -> False) : False := by
  have shared0 : forall e, Matching g0 e -> g1 e = true \/ g1 (complement e) = true := by
    intro e hm
    cases he : g1 e
    · cases hc : g1 (complement e)
      · obtain ⟨u,hu,huz⟩ := excl_Z0 e hm hc
        obtain ⟨v,hv,hvz⟩ := excl_Z0 (complement e) (matching_flip hm) (by simpa [complement_involutive] using he)
        have um := twoZ_merge0 e hm hc ⟨v,hv,hvz⟩ u hu huz
        have vm := twoZ_merge0 (complement e) (matching_flip hm) (by simpa [complement_involutive] using he) ⟨u,by simpa [complement_involutive] using hu,huz⟩ v hv hvz
        have eq := merge5_unique u v huz hvz um vm
        subst v
        have hf := complementary_disjoint e u hu
        simp [hf] at hv
      · exact Or.inr rfl
    · exact Or.inl rfl
  have shared1 : forall e, Matching g1 e -> g0 e = true \/ g0 (complement e) = true := by
    intro e hm
    cases he : g0 e
    · cases hc : g0 (complement e)
      · obtain ⟨u,hu,huz⟩ := excl_Z1 e hm hc
        obtain ⟨v,hv,hvz⟩ := excl_Z1 (complement e) (matching_flip hm) (by simpa [complement_involutive] using he)
        have um := twoZ_merge1 e hm hc ⟨v,hv,hvz⟩ u hu huz
        have vm := twoZ_merge1 (complement e) (matching_flip hm) (by simpa [complement_involutive] using he) ⟨u,by simpa [complement_involutive] using hu,huz⟩ v hv hvz
        have eq := merge5_unique u v huz hvz um vm
        subst v
        have hf := complementary_disjoint e u hu
        simp [hf] at hv
      · exact Or.inr rfl
    · exact Or.inl rfl
  obtain ⟨e0,he0⟩ := m0
  obtain ⟨e1,he1⟩ := m1
  obtain ⟨q0,hq0⟩ := find_eligible he0 (no_common e0 he0) (shared0 e0 he0)
  obtain ⟨q1,hq1⟩ := find_eligible he1 (fun h => no_common e1 h he1) (shared1 e1 he1)
  have neq : q0 ≠ q1 := by
    intro h
    subst q1
    have hfalse := hq0.2.2
    have htrue := hq1.1.2
    simp [hfalse] at htrue
  obtain ⟨z,hz,hzt⟩ := excl_Z0 q0 hq0.1 hq0.2.2
  have hz1 := eligible_allZ1 q1 hq1 z hzt
  have z_unique : forall v, t v = Z -> v = z := by
    intro v hv
    exact distinct_edge_intersection q0 q1 v z neq
      (eligible_allZ0 q0 hq0 v hv) (eligible_allZ1 q1 hq1 v hv) hz hz1
  have nZ0 : ¬ HasType t (complement q0) Z := by
    rintro ⟨v,hv,hvt⟩
    have h := z_unique v hvt
    subst v
    simp [complementary_disjoint q0 z hz] at hv
  have nZ1 : ¬ HasType t (complement q1) Z := by
    rintro ⟨v,hv,hvt⟩
    have h := z_unique v hvt
    subst v
    simp [complementary_disjoint q1 z hz1] at hv
  have y0 := noZ_Y0 (complement q0) (matching_flip hq0.1) nZ0
  have y1 := noZ_Y1 (complement q1) (matching_flip hq1.1) nZ1
  have all_leaves : forall v, v ≠ z -> t v = Y := by
    intro v hv
    rcases complementary_union_covers_other q0 q1 z v neq hz hz1 hv with hc | hc
    · exact y0 v hc
    · exact y1 v hc
  have edge_other (e : Edge) (v : Vertex) (hv : contains e v = true) :
      exists w, contains e w = true /\ w ≠ v := by
    cases e <;> cases v <;> simp [contains] at hv ⊢ <;>
      first | exact ⟨a, by decide, by decide⟩ | exact ⟨b, by decide, by decide⟩ | exact ⟨c, by decide, by decide⟩ | exact ⟨d, by decide, by decide⟩
  obtain ⟨w,hw,hwn⟩ := edge_other q0 z hz
  have edge_nonempty (e : Edge) : exists v, contains e v = true := by
    cases e <;> first | exact ⟨a, by decide⟩ | exact ⟨b, by decide⟩ | exact ⟨c, by decide⟩ | exact ⟨d, by decide⟩
  obtain ⟨r,hr⟩ := edge_nonempty (complement q0)
  exact leaf_obstruction q0 hq0 ⟨w,hw,all_leaves w hwn⟩ ⟨r,hr,y0 r hr⟩


-- A centered integer inverse-Fourier digit with a larger positive divisor vanishes.
theorem bounded_digit_zero (n k : Nat) (x : Int) (hn : k < n)
    (hx : x.natAbs <= k) (hdiv : (n : Int) ∣ x) : x = 0 := by
  obtain ⟨j,hj⟩ := hdiv
  by_cases hz : j = 0
  · simp [hj,hz]
  · have hp : 0 < j.natAbs := by
      have hne : j.natAbs ≠ 0 := fun h => hz (Int.natAbs_eq_zero.mp h)
      omega
    have hl := Nat.le_mul_of_pos_right n hp
    rw [hj,Int.natAbs_mul] at hx
    change n * j.natAbs <= k at hx
    omega

-- The two alien odd primes are distinct; at least one is at least five.
theorem two_odd_primes_bound (p q : Nat) (hp : 3 <= p) (hq : 3 <= q)
    (h : 5 <= p \/ 5 <= q) : 15 <= p*q := by
  rcases h with h | h
  · exact Nat.le_trans (show 15 <= 5*3 by decide)
      (Nat.mul_le_mul h hq)
  · exact Nat.le_trans (show 15 <= 3*5 by decide)
      (Nat.mul_le_mul hp h)

inductive Label3 where
  | A | B | C
  deriving DecidableEq, Repr

def value3 (a b c : Int) : Label3 -> Int
  | .A => a | .B => b | .C => c

def countC (x y : Label3) : Nat :=
  (if x = .C then 1 else 0) + (if y = .C then 1 else 0)

def countA (x y : Label3) : Nat :=
  (if x = .A then 1 else 0) + (if y = .A then 1 else 0)

-- At a trace-2B point the only non-BB pair is AC in either order.
theorem constant_trace_pairs (a b c : Int) (hab : a ≠ b) (hbc : b ≠ c)
    (x y : Label3) (ht : value3 a b c x + value3 a b c y = 2*b) :
    (x = .B /\ y = .B) \/ (x = .A /\ y = .C) \/ (x = .C /\ y = .A) := by
  cases x <;> cases y <;> simp [value3] at ht ⊢ <;> omega

-- Fixed C multiplicity and exact trace determine the unordered A/B/C pair.
theorem fixed_C_trace_countA (a b c : Int) (hab : a ≠ b)
    (x y u v : Label3) (hc : countC x y = countC u v)
    (ht : value3 a b c x + value3 a b c y = value3 a b c u + value3 a b c v) :
    countA x y = countA u v := by
  cases x <;> cases y <;> cases u <;> cases v <;>
    simp [countC,countA,value3] at hc ht ⊢ <;> omega

-- Fixed C multiplicity makes trace differences a multiple of A-B, before locking.
theorem fixed_C_trace_divisible (a b c : Int)
    (x y u v : Label3) (hc : countC x y = countC u v) :
    (a-b) ∣ (value3 a b c x + value3 a b c y - (value3 a b c u + value3 a b c v)) := by
  cases x <;> cases y <;> cases u <;> cases v <;>
    simp [countC,value3] at hc ⊢ <;>
    first | exact ⟨0, by omega⟩ | exact ⟨1, by omega⟩ | exact ⟨-1, by omega⟩ |
      exact ⟨2, by omega⟩ | exact ⟨-2, by omega⟩

-- ABC residue partition of a matching edge: the non-Z alternative is YY.
theorem matching_edge_noZ (x y : Merge) (hx : x ≠ Z) (hy : y ≠ Z)
    (lift_x : y ≠ Z -> x ≠ X) (lift_y : x ≠ Z -> y ≠ X) :
    x = Y /\ y = Y := by
  have hxx := lift_x hy
  have hyy := lift_y hx
  cases x <;> cases y <;> simp_all

end ScalarC3Complete27

#print axioms ScalarC3Complete27.common_isolated_impossible

#print axioms ScalarC3Complete27.bounded_digit_zero
#print axioms ScalarC3Complete27.two_odd_primes_bound
#print axioms ScalarC3Complete27.constant_trace_pairs
#print axioms ScalarC3Complete27.fixed_C_trace_countA
#print axioms ScalarC3Complete27.fixed_C_trace_divisible
#print axioms ScalarC3Complete27.matching_edge_noZ
