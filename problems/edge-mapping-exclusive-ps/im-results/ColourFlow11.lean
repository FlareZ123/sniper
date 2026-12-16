import Std

namespace ColourFlow11

universe u

/-- The local K5 axioms used in the open-image model. The prose proof identifies
    these with actual nonresidual leaves, not with arbitrary SAT variables. -/
structure LocalModel (V : Type u) where
  F : V -> V -> V -> Prop
  R : V -> V -> Prop
  G : V -> V -> V -> Prop
  fsym : forall a b c, F a b c -> F b a c
  gsym : forall v a b, G v a b -> G v b a
  gchain : forall v a b c, G v a b -> G v a c -> b ≠ c -> G v b c
  nonres : forall v a b, G v a b -> Not (R v a) /\ Not (R v b)
  imgGroup : forall v a b, F v a b -> Not (R v a) -> G v a b
  orient : forall v a b, G v a b -> (F v a b <-> Not (F v b a))

variable {V : Type u} (M : LocalModel V)

/-- Actual pair iff: source edge is double-good, and its image contains v. -/
def Pair (v a b : V) : Prop :=
  M.F a b v /\ Not (M.R a b) /\ Not (M.R b a) /\
    Not (M.R a v) /\ Not (M.R b v)

def Tag (i a v : V) : Prop := M.R i a /\ Not (M.R a i) /\ M.F i a v

/-- The other image of a paired edge is paired as well. -/
theorem pair_dual {v a b q : V} (h : Pair M v a b) (hq : M.F a b q) :
    Pair M q a b := by
  rcases h with ⟨himg, hab, hba, hav, hbv⟩
  exact ⟨hq, hab, hba, (M.nonres _ _ _ (M.imgGroup _ _ _ hq hab)).2,
    (M.nonres _ _ _ (M.imgGroup _ _ _ (M.fsym _ _ _ hq) hba)).2⟩

/-- At each end of the edge, red/blue reverses at the other recipient. -/
theorem colour_complement {v a b q : V} (h : Pair M v a b)
    (hq : M.F a b q) (hne : v ≠ q) :
    (M.F a v q <-> Not (M.F a q v)) /\
    (M.F b v q <-> Not (M.F b q v)) := by
  rcases h with ⟨hv, hab, hba, _, _⟩
  constructor
  . exact M.orient _ _ _ (M.gchain _ _ _ _
      (M.imgGroup _ _ _ hv hab) (M.imgGroup _ _ _ hq hab) hne)
  . exact M.orient _ _ _ (M.gchain _ _ _ _
      (M.imgGroup _ _ _ (M.fsym _ _ _ hv) hba)
      (M.imgGroup _ _ _ (M.fsym _ _ _ hq) hba) hne)

/-- Both ends of a paired edge cannot be red if both leaves are nonresidual
    at the recipient. This also covers hidden image vertices. -/
theorem no_red_red_good {v a b q : V} (h : Pair M v a b)
    (hab : a ≠ b) (ha : Not (M.R v a)) (hb : Not (M.R v b))
    (ra : M.F a v q) (rb : M.F b v q) : False := by
  rcases h with ⟨hv, han, hbn, _, _⟩
  have na : Not (M.F v a b) := fun h' =>
    (M.orient _ _ _ (M.imgGroup _ _ _ hv han)).1 hv (M.fsym _ _ _ h')
  have nb : Not (M.F v b a) := fun h' =>
    (M.orient _ _ _ (M.imgGroup _ _ _ (M.fsym _ _ _ hv) hbn)).1
      (M.fsym _ _ _ hv) (M.fsym _ _ _ h')
  have ga := M.gsym _ _ _ (M.imgGroup _ _ _ (M.fsym _ _ _ ra) ha)
  have gb := M.gsym _ _ _ (M.imgGroup _ _ _ (M.fsym _ _ _ rb) hb)
  exact na ((M.orient _ _ _ (M.gchain _ _ _ _ ga gb hab)).2 nb)

/-- Three distinct leaves cannot form a paired triangle. -/
theorem no_pair_triangle {v a b c : V}
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (pab : Pair M v a b) (pac : Pair M v a c) (pbc : Pair M v b c) : False := by
  rcases pab with ⟨fab, rab, rba, _, _⟩
  rcases pac with ⟨fac, rac, rca, _, _⟩
  rcases pbc with ⟨fbc, rbc, rcb, _, _⟩
  have ga := M.gchain _ _ _ _
    (M.gsym _ _ _ (M.imgGroup _ _ _ fab rab))
    (M.gsym _ _ _ (M.imgGroup _ _ _ fac rac)) hbc
  have gb := M.gchain _ _ _ _
    (M.gsym _ _ _ (M.imgGroup _ _ _ (M.fsym _ _ _ fab) rba))
    (M.gsym _ _ _ (M.imgGroup _ _ _ fbc rbc)) hac
  have gc := M.gchain _ _ _ _
    (M.gsym _ _ _ (M.imgGroup _ _ _ (M.fsym _ _ _ fac) rca))
    (M.gsym _ _ _ (M.imgGroup _ _ _ (M.fsym _ _ _ fbc) rcb)) hab
  have oa := M.orient _ _ _ ga
  have ob := M.orient _ _ _ gb
  have oc := M.orient _ _ _ gc
  by_cases x : M.F a b c
  . have ny : Not (M.F a c b) := oa.1 x
    have nz : Not (M.F b c a) := ob.1 (M.fsym _ _ _ x)
    have y : M.F c a b := oc.2 (fun z => nz (M.fsym _ _ _ z))
    exact ny (M.fsym _ _ _ y)
  . have y : M.F a c b := by
      apply (M.orient _ _ _ (M.gsym _ _ _ ga)).2
      exact x
    have nz : Not (M.F c b a) := oc.1 (M.fsym _ _ _ y)
    have xx : M.F b a c := ob.2 (fun z => nz (M.fsym _ _ _ z))
    exact x (M.fsym _ _ _ xx)

/-- Blue-blue is impossible without a residual occurrence at the other image.
    Together with pair_dual, this proves all BB edges have a projected image. -/
theorem blue_blue_requires_residual {v a b q : V}
    (hab : a ≠ b) (haq : a ≠ q) (hbq : b ≠ q) (hvq : v ≠ q)
    (p : Pair M v a b) (hq : M.F a b q)
    (ba : Not (M.F a v q)) (bb : Not (M.F b v q)) :
    M.R q a \/ M.R q b := by
  classical
  by_cases ha : M.R q a
  . exact Or.inl ha
  by_cases hb : M.R q b
  . exact Or.inr hb
  exfalso
  have pd := pair_dual M p hq
  have cc := colour_complement M p hq hvq
  have fa : M.F a q v := by
    by_cases h : M.F a q v
    . exact h
    . exact False.elim (ba (cc.1.2 h))
  have fb : M.F b q v := by
    by_cases h : M.F b q v
    . exact h
    . exact False.elim (bb (cc.2.2 h))
  have p1 : Pair M v a q :=
    ⟨fa, pd.2.2.2.1, ha, p.2.2.2.1,
      (M.nonres _ _ _ (M.imgGroup _ _ _ (M.fsym _ _ _ fa) ha)).2⟩
  have p2 : Pair M v b q :=
    ⟨fb, pd.2.2.2.2, hb, p.2.2.2.2,
      (M.nonres _ _ _ (M.imgGroup _ _ _ (M.fsym _ _ _ fb) hb)).2⟩
  exact no_pair_triangle M hab haq hbq p p1 p2

/-- One red and one blue stub at every good leaf yields the exact local
    red/blue conservation law. Use integers to avoid truncated subtraction. -/
theorem colour_balance (n r b rr rb bb : Nat)
    (hr : n = r + 2*rr + rb) (hb : n = b + 2*bb + rb) :
    r + 2*rr = b + 2*bb := by omega

/-- Combining the colour count and A36's exhaustive red classification
    turns the earlier capacity inequality into an equality. -/
theorem exact_path_capacity (p r b rr bb tr dual comp sing out : Nat)
    (hu : r+b = 2*p) (hbal : r+2*rr=b+2*bb)
    (hred : r=tr+dual+2*comp+sing+out) (hbb : bb=out+comp) :
    tr+dual+comp+sing+rr=p := by omega

theorem saturated_red_dominates (r b rr bb : Nat)
    (hbal : r+2*rr=b+2*bb) (hrr : rr=0) : b<=r := by omega

theorem exact_local_sink (good tr an sink out dual comp sing : Nat)
    (h1 : good=tr+an+sink) (h2 : good=tr+out+dual+2*comp+sing) :
    an+sink=out+dual+2*comp+sing := by omega

#print axioms pair_dual
#print axioms colour_complement
#print axioms no_red_red_good
#print axioms no_pair_triangle
#print axioms blue_blue_requires_residual
#print axioms colour_balance
#print axioms exact_path_capacity
#print axioms saturated_red_dominates
#print axioms exact_local_sink
end ColourFlow11
