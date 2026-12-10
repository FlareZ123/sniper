import Std

namespace MedicoDeletionGuards7

abbrev Support (a : Type) := a -> Bool

def Sub {a : Type} (x y : Support a) : Prop :=
  forall i, x i = true -> y i = true

def Join {a : Type} (x y : Support a) : Support a := fun i => x i || y i

theorem sub_refl {a : Type} (x : Support a) : Sub x x := by
  intro i h; exact h

theorem sub_trans {a : Type} {x y z : Support a}
    (hxy : Sub x y) (hyz : Sub y z) : Sub x z := by
  intro i hi; exact hyz i (hxy i hi)

theorem sub_antisymm {a : Type} {x y : Support a}
    (hxy : Sub x y) (hyx : Sub y x) : x = y := by
  funext i
  cases hx : x i <;> cases hy : y i <;> simp_all [Sub]

-- A monotone crossing path, recording only the distinct deleted tags and
-- their outside contexts. Between recorded crossings, outside bits can only
-- be added. Lower records actual membership just after each crossing.
inductive Crossings {a t : Type}
    (Lower : List t -> t -> Support a -> Prop) :
    List t -> Support a -> List (t × Support a) -> Support a -> Prop where
  | done {w x y} : Sub x y -> Crossings Lower w x [] y
  | next {w x i z rest y} : Sub x z -> Lower w i z ->
      Crossings Lower (w ++ [i]) z rest y ->
      Crossings Lower w x ((i,z)::rest) y

-- Layer transfer supplies the least guard for any actual lower point in a
-- parent's cone. This is the exact interface to the analytic geometry lemma.
def StepSpec {a t : Type} (G : List t -> Option (Support a))
    (Lower : List t -> t -> Support a -> Prop) : Prop :=
  forall w i g z, G w = some g -> Lower w i z -> Sub g z ->
    exists h, G (w ++ [i]) = some h /\ Sub g h /\ Sub h z

theorem guard_along {a t : Type} (G : List t -> Option (Support a))
    (Lower : List t -> t -> Support a -> Prop) (step : StepSpec G Lower)
    {w : List t} {x y : Support a} {path : List (t × Support a)}
    (hp : Crossings Lower w x path y) :
    forall g, G w = some g -> Sub g x ->
      exists h, G (w ++ path.map Prod.fst) = some h /\ Sub g h /\ Sub h y := by
  induction hp with
  | done hxy =>
    intro g hg hgx
    exact ⟨g, by simpa using hg, sub_refl g, sub_trans hgx hxy⟩
  | @next w x i z rest y hxz hl hp ih =>
    intro g hg hgx
    obtain ⟨u, hu, hgu, huz⟩ := step w i g z hg hl (sub_trans hgx hxz)
    obtain ⟨h, hh, huh, hhy⟩ := ih u hu huz
    refine ⟨h, ?_, sub_trans hgu huh, hhy⟩
    simpa [List.map, List.append_assoc] using hh

-- Abstract tagged guard cover. Every witness can be replaced by an actual
-- guard in the same tag layer, never introducing a coordinate.
def Covers {a : Type} (F : Support a -> Prop) (W : Support a -> Prop) : Prop :=
  forall x, F x -> exists g, W g /\ F g /\ Sub g x

def PairViable {a : Type} (F : Support a -> Prop) : Prop :=
  forall i j, exists x, F x /\ x i = false /\ x j = false

theorem cover_pair_viability {a : Type} {F W : Support a -> Prop}
    (h : Covers F W) (pv : PairViable F) :
    PairViable (fun x => W x /\ F x) := by
  intro i j
  obtain ⟨x, hx, hi, hj⟩ := pv i j
  obtain ⟨g, hg, hfg, hs⟩ := h x hx
  refine ⟨g, ⟨hg,hfg⟩, ?_, ?_⟩
  · cases hgi : g i
    · rfl
    · have hxi := hs i hgi; simp_all
  · cases hgj : g j
    · rfl
    · have hxj := hs j hgj; simp_all

theorem minimal_is_guard {a : Type} {F W : Support a -> Prop}
    (h : Covers F W) {x : Support a} (hx : F x)
    (minimal : forall y, F y -> Sub y x -> y = x) : W x := by
  obtain ⟨g,hg,hfg,hs⟩ := h x hx
  rwa [minimal g hfg hs] at hg

-- Algebra of the two-letter diamond. Geometry supplies the join identity
-- and a cross bit for each nontrivial directed difference.
structure Diamond {a : Type} (G A B U V : Support a) : Prop where
  ga : Sub G A
  gb : Sub G B
  au : Sub A U
  bv : Sub B V
  join_eq : Join B U = Join A V
  crossA : (Not (Sub U B)) -> exists p, A p = true /\ V p = true /\ B p = false
  crossB : (Not (Sub V A)) -> exists p, B p = true /\ U p = true /\ A p = false

theorem directed_U {a : Type} {G A B U V : Support a}
    (h : Diamond G A B U V) {p : a} (hu : U p = true) (hv : V p = false) :
    A p = true /\ B p = false := by
  have j := congrFun h.join_eq p
  simp [Join, hu, hv] at j
  refine ⟨j, ?_⟩
  cases hb : B p
  · rfl
  · have := h.bv p hb; simp_all

theorem directed_V {a : Type} {G A B U V : Support a}
    (h : Diamond G A B U V) {p : a} (hv : V p = true) (hu : U p = false) :
    B p = true /\ A p = false := by
  have j := congrFun h.join_eq p
  simp [Join, hu, hv] at j
  refine ⟨j, ?_⟩
  cases ha : A p
  · rfl
  · have := h.au p ha; simp_all

theorem one_difference_dominance {a : Type} {G A B U V : Support a}
    (h : Diamond G A B U V)
    (one : forall p q, A p = true -> B p = false ->
      A q = true -> B q = false -> p = q) : Sub U V := by
  intro p hp
  cases hv : V p
  · have ⟨ha,hb⟩ := directed_U h hp hv
    have notsub : Not (Sub U B) := by
      intro s; have := s p hp; simp_all
    obtain ⟨q,hqa,hqv,hqb⟩ := h.crossA notsub
    have he := one p q ha hb hqa hqb
    subst q
    simp_all
  · rfl

theorem comparable_guards {a : Type} {G A B U V : Support a}
    (h : Diamond G A B U V) (hab : Sub A B) : Sub U B /\ V = B := by
  have uB : Sub U B := by
    apply Classical.byContradiction
    intro hn
    obtain ⟨p,hpa,hpv,hpb⟩ := h.crossA hn
    have := hab p hpa; simp_all
  refine ⟨uB, sub_antisymm ?_ h.bv⟩
  intro p hv
  have j := congrFun h.join_eq p
  cases hb : B p
  · have hu : U p = false := by
      cases t : U p
      · rfl
      · have := uB p t; simp_all
    simp [Join,hb,hu,hv] at j
  · rfl

-- If the two grandchild guards are incomparable, each contains at least
-- three distinct outside coordinates beyond the parent. Thus in a
-- minimum-rank k family, neither can have weight k after two deletions.
theorem incomparable_three_extra {a : Type} {G A B U V : Support a}
    (h : Diamond G A B U V) (huv : Not (Sub U V)) (hvu : Not (Sub V U)) :
    exists p q r, p ≠ q /\ p ≠ r /\ q ≠ r /\
      G p = false /\ G q = false /\ G r = false /\
      U p = true /\ U q = true /\ U r = true := by
  classical
  obtain ⟨p,hpu,hpv⟩ : exists p, U p = true /\ V p = false := by
    apply Classical.byContradiction
    intro hn
    apply huv
    intro p hp
    cases hv : V p
    · exact False.elim (hn ⟨p,hp,hv⟩)
    · rfl
  obtain ⟨s,hsv,hsu⟩ : exists p, V p = true /\ U p = false := by
    apply Classical.byContradiction
    intro hn
    apply hvu
    intro p hp
    cases hv : U p
    · exact False.elim (hn ⟨p,hp,hv⟩)
    · rfl
  have ⟨hpa,hpb⟩ := directed_U h hpu hpv
  have ⟨hsb,hsa⟩ := directed_V h hsv hsu
  have notUB : Not (Sub U B) := by intro f; have := f p hpu; simp_all
  have notVA : Not (Sub V A) := by intro f; have := f s hsv; simp_all
  obtain ⟨q,hqa,hqv,hqb⟩ := h.crossA notUB
  obtain ⟨r,hrb,hru,hra⟩ := h.crossB notVA
  have gp : G p = false := by
    cases t : G p
    · rfl
    · have := h.gb p t; simp_all
  have gq : G q = false := by
    cases t : G q
    · rfl
    · have := h.gb q t; simp_all
  have gr : G r = false := by
    cases t : G r
    · rfl
    · have := h.ga r t; simp_all
  refine ⟨p,q,r,?_,?_,?_,gp,gq,gr,hpu,h.au q hqa,hru⟩
  · intro e; subst q; simp_all
  · intro e; subst r; simp_all
  · intro e; subst r; simp_all

-- Symmetric result follows by exchanging the two branches.
theorem diamond_swap {a : Type} {G A B U V : Support a}
    (h : Diamond G A B U V) : Diamond G B A V U :=
  ⟨h.gb,h.ga,h.bv,h.au,h.join_eq.symm,h.crossB,h.crossA⟩

#print axioms guard_along
#print axioms cover_pair_viability
#print axioms minimal_is_guard
#print axioms one_difference_dominance
#print axioms comparable_guards
#print axioms incomparable_three_extra
#print axioms diamond_swap

end MedicoDeletionGuards7
