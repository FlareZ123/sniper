import Std

/- Core-only formalization of the additive and incidence steps of the
   distinguished cubic-subfield trace-pencil argument. Field dimension and
   trace-duality lemmas are in the manuscript, not assumed to be formalized. -/
namespace EPhase20

structure AbelianData (V : Type u) where
  zero : V
  add : V → V → V
  neg : V → V
  assoc : ∀ a b c, add (add a b) c = add a (add b c)
  comm : ∀ a b, add a b = add b a
  add_zero : ∀ a, add a zero = a
  add_neg : ∀ a, add a (neg a) = zero

namespace AbelianData
variable {V : Type u} (G : AbelianData V)

 theorem zero_add (a : V) : G.add G.zero a = a := by
  rw [G.comm, G.add_zero]

 theorem neg_add (a : V) : G.add (G.neg a) a = G.zero := by
  rw [G.comm, G.add_neg]

 theorem add_left_cancel {a b c : V}
    (h : G.add a b = G.add a c) : b = c := by
  have t := congrArg (G.add (G.neg a)) h
  rw [← G.assoc, G.neg_add, G.zero_add, ← G.assoc, G.neg_add, G.zero_add] at t
  exact t

 theorem add_right_cancel {a b c : V}
    (h : G.add b a = G.add c a) : b = c := by
  apply G.add_left_cancel (a := a)
  simpa only [G.comm b a, G.comm c a] using h

 theorem neg_unique {a b : V} (h : G.add a b = G.zero) : b = G.neg a := by
  apply G.add_left_cancel (a := a)
  exact h.trans (G.add_neg a).symm

 theorem neg_neg (a : V) : G.neg (G.neg a) = a := by
  exact (G.neg_unique (G.neg_add a)).symm

 theorem add_four (a b c d : V) :
    G.add (G.add a b) (G.add c d) = G.add (G.add a c) (G.add b d) := by
  rw [G.assoc, ← G.assoc b c d, G.comm b c, G.assoc c b d, ← G.assoc]

 theorem neg_sum (a b : V) : G.neg (G.add a b) = G.add (G.neg a) (G.neg b) := by
  apply Eq.symm
  apply G.neg_unique
  rw [G.add_four, G.add_neg, G.add_neg, G.add_zero]

 def sub (a b : V) : V := G.add a (G.neg b)

 theorem sub_self (a : V) : G.sub a a = G.zero := G.add_neg a

 theorem sub_eq_zero {a b : V} (h : G.sub a b = G.zero) : a = b := by
  apply G.add_right_cancel (a := G.neg b)
  exact h.trans (G.add_neg b).symm

 theorem shift_sub (a x y : V) : G.sub (G.add a x) (G.add a y) = G.sub x y := by
  unfold sub
  rw [G.neg_sum, G.add_four, G.add_neg, G.zero_add]

 theorem add_sub_cancel (a b : V) : G.add (G.sub a b) b = a := by
  unfold sub
  rw [G.assoc, G.neg_add, G.add_zero]

 theorem sub_add_cancel (a b : V) : G.sub (G.add a b) b = a := by
  unfold sub
  rw [G.assoc, G.add_neg, G.add_zero]

 structure Subgroup (G : AbelianData V) where
  carrier : V → Prop
  zero_mem : carrier G.zero
  sub_mem : ∀ a b, carrier a → carrier b → carrier (G.sub a b)

 def affine (S : Subgroup G) (a x : V) : Prop :=
  ∃ s, S.carrier s ∧ x = G.add a s

 /-- Every difference between two common affine points belongs to both cores. -/
 theorem affine_difference {S T : Subgroup G} {a b x y : V}
    (hx : G.affine S a x ∧ G.affine T b x)
    (hy : G.affine S a y ∧ G.affine T b y) :
    S.carrier (G.sub x y) ∧ T.carrier (G.sub x y) := by
  obtain ⟨⟨s, hs, hxs⟩, ⟨t, ht, hxt⟩⟩ := hx
  obtain ⟨⟨s', hs', hys⟩, ⟨t', ht', hyt⟩⟩ := hy
  constructor
  · rw [hxs, hys, G.shift_sub]; exact S.sub_mem _ _ hs hs'
  · rw [hxt, hyt, G.shift_sub]; exact T.sub_mem _ _ ht ht'

 /-- If cores have zero intersection, common affine points are unique. -/
 theorem affine_unique {S T : Subgroup G} {a b x y : V}
    (hzero : ∀ z, S.carrier z → T.carrier z → z = G.zero)
    (hx : G.affine S a x ∧ G.affine T b x)
    (hy : G.affine S a y ∧ G.affine T b y) : x = y := by
  obtain ⟨hs, ht⟩ := G.affine_difference hx hy
  exact G.sub_eq_zero (hzero _ hs ht)

 /-- The exact affine intersection criterion, without field-size assumptions. -/
 theorem affine_intersection_iff {S T : Subgroup G} {a b : V} :
    (∃ x, G.affine S a x ∧ G.affine T b x) ↔
    ∃ s t, S.carrier s ∧ T.carrier t ∧ G.sub b a = G.sub s t := by
  constructor
  · rintro ⟨x, ⟨s, hs, hxs⟩, ⟨t, ht, hxt⟩⟩
    refine ⟨s, t, hs, ht, ?_⟩
    have h : G.add a s = G.add b t := hxs.symm.trans hxt
    calc
      G.sub b a = G.sub (G.sub (G.add b t) t) a := by rw [G.sub_add_cancel]
      _ = G.sub (G.sub (G.add a s) t) a := by rw [h]
      _ = G.sub s t := by
        unfold sub
        rw [G.assoc a s (G.neg t), G.comm a (G.add s (G.neg t)),
          G.assoc, G.add_neg, G.add_zero]
  · rintro ⟨s, t, hs, ht, h⟩
    refine ⟨G.add a s, ⟨s, hs, rfl⟩, ⟨t, ht, ?_⟩⟩
    have k := congrArg (fun z => G.add z a) h
    rw [G.add_sub_cancel] at k
    unfold sub at k
    calc
      G.add a s = G.add (G.add (G.add s (G.neg t)) a) t := by
        rw [G.assoc (G.add s (G.neg t)) a t, G.add_four, G.comm (G.neg t) t, G.add_neg, G.add_zero, G.comm]
      _ = G.add b t := by rw [← k]

 /-- Complementary cores have one common affine point for every shift. -/
 theorem affine_exists_unique {S T : Subgroup G} (a b : V)
    (hsum : ∀ z, ∃ s t, S.carrier s ∧ T.carrier t ∧ z = G.sub s t)
    (hzero : ∀ z, S.carrier z → T.carrier z → z = G.zero) :
    ∃ x, (G.affine S a x ∧ G.affine T b x) ∧
      ∀ y, (G.affine S a y ∧ G.affine T b y) → y = x := by
  obtain ⟨x, hx⟩ := (G.affine_intersection_iff (S := S) (T := T)).mpr (hsum (G.sub b a))
  exact ⟨x, hx, fun y hy => G.affine_unique hzero hy hx⟩
end AbelianData

/- A fiber model for the outer-lift counting lemma. In the codimension-one
   case choose linear coordinates on W/S and W/T adapted to their quotient
   maps to W/(S+T). The first coordinate is the common quotient coordinate. -/
abbrev Lift (q : Nat) := Fin q × Fin q × Fin q
abbrev Bad (q : Nat) := {p : Lift q × Lift q // p.1.1 = p.2.1}
abbrev Five (q : Nat) := Fin q × Fin q × Fin q × Fin q × Fin q

def badToFive {q : Nat} (p : Bad q) : Five q :=
  (p.val.1.1, p.val.1.2.1, p.val.1.2.2, p.val.2.2.1, p.val.2.2.2)
def fiveToBad {q : Nat} (a : Five q) : Bad q :=
  ⟨((a.1, a.2.1, a.2.2.1), (a.1, a.2.2.2.1, a.2.2.2.2)), rfl⟩

theorem five_roundtrip {q : Nat} (a : Five q) : badToFive (fiveToBad a) = a := by
  rcases a with ⟨a,b,c,d,e⟩; rfl

theorem bad_roundtrip {q : Nat} (p : Bad q) : fiveToBad (badToFive p) = p := by
  rcases p with ⟨⟨⟨a,b,c⟩,⟨d,e,f⟩⟩, h⟩
  change a = d at h
  cases h
  rfl

/- Same-E-class double adjacency reduces to one pencil; the hypotheses
   are the field-geometric assertions proved in the manuscript. -/
theorem distinguished_edges {H C X Y : Type u} (ec : H → C)
    (inP : X → Y → H → Prop) (a₀ : X) (b₀ : Y)
    (unique : ∀ a b h k, h ≠ k → ec h = ec k →
      inP a b h → inP a b k → a = a₀ ∧ b = b₀)
    (singleClass : ∀ h k, inP a₀ b₀ h → inP a₀ b₀ k → ec h = ec k)
    {h k : H} (hne : h ≠ k) :
    (ec h = ec k ∧ ∃ a b, inP a b h ∧ inP a b k) ↔
    (inP a₀ b₀ h ∧ inP a₀ b₀ k) := by
  constructor
  · rintro ⟨hc, a,b,hh,hk⟩
    obtain ⟨rfl,rfl⟩ := unique a b h k hne hc hh hk
    exact ⟨hh,hk⟩
  · rintro ⟨hh,hk⟩
    exact ⟨singleClass h k hh hk,a₀,b₀,hh,hk⟩

-- Residual counts from the exact F125 core-orbit census; diagonal and
-- antidiagonal classes are removed by prior work. No native reflection.
def rank8 : List (Nat × Nat) := [(0,62),(4,2790),(5,930),(6,2480),(7,1240),(8,2790),(10,1209),(12,310)]
def rank9 : List (Nat × Nat) := [(0,62),(1,62),(4,1116),(5,4278),(6,8928),(7,9300),(8,7440),(9,8184),(10,6138),(11,744),(12,1240)]
def mass (l : List (Nat × Nat)) : Nat := (l.map Prod.snd).sum
def incidenceMass (l : List (Nat × Nat)) : Nat := (l.map fun (c,n) => c*n).sum
theorem rank8_count : mass rank8 = 11811 ∧ incidenceMass rank8 = 77500 := by decide
theorem rank9_count : mass rank9 = 47492 ∧ incidenceMass rank9 = 362204 := by decide
theorem lift_counts :
  59303 * 31^2 * 5^6 = 890471609375 ∧
  439704 * 31 * 5^5 = 42596325000 ∧
  890471609375 - 42596325000 = 847875284375 := by decide
theorem trace_incidence_counts :
  156*156=24336 ∧ 806*36=29016 ∧
  29016-24336=4680 ∧ 4680-15=4665 := by decide

#print axioms AbelianData.affine_intersection_iff
#print axioms AbelianData.affine_exists_unique
#print axioms five_roundtrip
#print axioms bad_roundtrip
#print axioms distinguished_edges
#print axioms rank8_count
#print axioms rank9_count
#print axioms lift_counts
#print axioms trace_incidence_counts
end EPhase20
