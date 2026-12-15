import Std

/-! Literal simple path lemmas for the nonadjacent four-ear reduction.
No external graph or numerical oracle is assumed. The accounting theorems below
are the scalar consequences of the separately proved incidence-cycle arguments. -/
namespace FarEar143

variable {V : Type} (E : V → V → Prop)

def P2 (u v : V) : Prop := ∃ a : V,
  ([u,a,v] : List V).Nodup ∧ E u a ∧ E a v

def P3 (u v : V) : Prop := ∃ a b : V,
  ([u,a,b,v] : List V).Nodup ∧ E u a ∧ E a b ∧ E b v

def P4 (u v : V) : Prop := ∃ a b c : V,
  ([u,a,b,c,v] : List V).Nodup ∧ E u a ∧ E a b ∧ E b c ∧ E c v

def P5 (u v : V) : Prop := ∃ a b c d : V,
  ([u,a,b,c,d,v] : List V).Nodup ∧ E u a ∧ E a b ∧ E b c ∧ E c d ∧ E d v

def C6 : Prop := ∃ a b c d e f : V,
  ([a,b,c,d,e,f] : List V).Nodup ∧ E a b ∧ E b c ∧ E c d ∧ E d e ∧ E e f ∧ E f a

structure Ear (x p q r y : V) : Prop where
  nodup : ([x,p,q,r,y] : List V).Nodup
  xp : E x p
  pq : E p q
  qr : E q r
  ry : E r y
  pOnly : ∀ z, E p z → z = x ∨ z = q
  qOnly : ∀ z, E q z → z = p ∨ z = r
  rOnly : ∀ z, E r z → z = q ∨ z = y

def Far (h v : V) : Prop := h ≠ v ∧ ¬ E h v ∧ ¬ P2 E h v

theorem midpoint_three {x p q r y v : V} (ear : Ear E x p q r y)
    (h : P5 E q v) : P3 E x v ∨ P3 E y v := by
  rcases h with ⟨a,b,c,d,nd,hqa,hab,hbc,hcd,hdv⟩
  rcases ear.qOnly a hqa with ha | ha
  · subst a
    rcases ear.pOnly b hab with hb | hb
    · subst b
      left
      exact ⟨c,d,(List.nodup_cons.mp (List.nodup_cons.mp nd).2).2,hbc,hcd,hdv⟩
    · subst b
      simp at nd
  · subst a
    rcases ear.rOnly b hab with hb | hb
    · subst b
      simp at nd
    · subst b
      right
      exact ⟨c,d,(List.nodup_cons.mp (List.nodup_cons.mp nd).2).2,hbc,hcd,hdv⟩

theorem near_left_four {x p q r y v : V} (ear : Ear E x p q r y)
    (h : P5 E p v) (far : Far E y v) : P4 E x v := by
  rcases h with ⟨a,b,c,d,nd,hpa,hab,hbc,hcd,hdv⟩
  rcases ear.pOnly a hpa with ha | ha
  · subst a
    exact ⟨b,c,d,(List.nodup_cons.mp nd).2,hab,hbc,hcd,hdv⟩
  · subst a
    rcases ear.qOnly b hab with hb | hb
    · subst b
      simp at nd
    · subst b
      rcases ear.rOnly c hbc with hc | hc
      · subst c
        simp at nd
      · subst c
        exact False.elim (far.2.2 ⟨d,(List.nodup_cons.mp (List.nodup_cons.mp (List.nodup_cons.mp nd).2).2).2,hcd,hdv⟩)

theorem near_right_four {x p q r y v : V} (ear : Ear E x p q r y)
    (h : P5 E r v) (far : Far E x v) : P4 E y v := by
  rcases h with ⟨a,b,c,d,nd,hra,hab,hbc,hcd,hdv⟩
  rcases ear.rOnly a hra with ha | ha
  · subst a
    rcases ear.qOnly b hab with hb | hb
    · subst b
      rcases ear.pOnly c hbc with hc | hc
      · subst c
        exact False.elim (far.2.2 ⟨d,(List.nodup_cons.mp (List.nodup_cons.mp (List.nodup_cons.mp nd).2).2).2,hcd,hdv⟩)
      · subst c
        simp at nd
    · subst b
      simp at nd
  · subst a
    exact ⟨b,c,d,(List.nodup_cons.mp nd).2,hab,hbc,hcd,hdv⟩

theorem no_external_hub_two {x p q r y a : V} (ear : Ear E x p q r y)
    (hs : ∀ {u v}, E u v → E v u) (noc : ¬ C6 E)
    (ha : a ∉ ([x,p,q,r,y] : List V)) (hxa : E x a) (hay : E a y) : False := by
  apply noc
  refine ⟨x,p,q,r,y,a,?_,ear.xp,ear.pq,ear.qr,ear.ry,hs hay,hs hxa⟩
  have he := ear.nodup
  simp [List.nodup_cons] at ha he ⊢
  grind

-- A five-path between two vertices at distance >=3 from h cannot touch h.
theorem far_path5_avoids {u v h a b c d : V}
    (hs : ∀ {x y}, E x y → E y x)
    (fu : Far E h u) (fv : Far E h v)
    (nd : ([u,a,b,c,d,v] : List V).Nodup)
    (h1 : E u a) (h2 : E a b) (h3 : E b c) (h4 : E c d) (h5 : E d v) :
    h ≠ a ∧ h ≠ b ∧ h ≠ c ∧ h ≠ d := by
  refine ⟨?_,?_,?_,?_⟩
  · intro eq
    subst a
    exact fu.2.1 (hs h1)
  · intro eq
    subst b
    apply fu.2.2
    refine ⟨a,?_,hs h2,hs h1⟩
    simp [List.nodup_cons] at nd ⊢
    grind
  · intro eq
    subst c
    apply fv.2.2
    refine ⟨d,?_,h4,h5⟩
    simp [List.nodup_cons] at nd ⊢
    grind
  · intro eq
    subst d
    exact fv.2.1 h5

-- Likewise a four-path cannot pass through a hub far from both endpoints.
theorem far_path4_avoids {u v h a b c : V}
    (hs : ∀ {x y}, E x y → E y x)
    (fu : Far E h u) (fv : Far E h v)
    (nd : ([u,a,b,c,v] : List V).Nodup)
    (h1 : E u a) (h2 : E a b) (h3 : E b c) (h4 : E c v) :
    h ≠ a ∧ h ≠ b ∧ h ≠ c := by
  refine ⟨?_,?_,?_⟩
  · intro eq
    subst a
    exact fu.2.1 (hs h1)
  · intro eq
    subst b
    apply fu.2.2
    refine ⟨a,?_,hs h2,hs h1⟩
    simp [List.nodup_cons] at nd ⊢
    grind
  · intro eq
    subst c
    exact fv.2.1 h4

-- A 5-path has odd bipartition parity, including when its endpoints are far.
theorem odd_path_colour (colour : V → Bool)
    (bip : ∀ {u v}, E u v → colour u ≠ colour v)
    {u v : V} (h : P5 E u v) : colour u ≠ colour v := by
  rcases h with ⟨a,b,c,d,_,h1,h2,h3,h4,h5⟩
  have n1 := bip h1
  have n2 := bip h2
  have n3 := bip h3
  have n4 := bip h4
  have n5 := bip h5
  cases hu : colour u <;> cases ha : colour a <;> cases hb : colour b <;>
    cases hc : colour c <;> cases hd : colour d <;> cases hv : colour v <;> simp_all

theorem three_far_impossible (colour : V → Bool)
    (bip : ∀ {u v}, E u v → colour u ≠ colour v)
    {u v w : V} (uv : E u v ∨ P5 E u v)
    (uw : E u w ∨ P5 E u w) (vw : E v w ∨ P5 E v w) : False := by
  have opposite {a b : V} (h : E a b ∨ P5 E a b) : colour a ≠ colour b :=
    h.elim bip (odd_path_colour E colour bip)
  have h1 := opposite uv
  have h2 := opposite uw
  have h3 := opposite vw
  cases hu : colour u <;> cases hv : colour v <;> cases hw : colour w <;> simp_all

-- Exact local cost and coverage arithmetic for a connector.
theorem nonsingleton_cost (b eta rho act : Nat) (_hb : 2 ≤ b)
    (ha : act ≤ 2*eta) :
    act + rho ≤ b - 2 + 2*eta + 3*rho := by omega

theorem one_B_cost (eta rho act : Nat) (hr : 1 ≤ rho)
    (ha : act ≤ 2*eta) :
    (act : Int) + rho ≤ -1 + 2*(eta : Int) + 3*(rho : Int) := by omega

theorem singleton_cost (eta act isolated : Nat) (he : 1 ≤ eta)
    (ha : act ≤ eta+1) (hi : isolated ≤ eta) :
    (act : Int) ≤ 2*(2*(eta : Int)-1) ∧
    (isolated : Int) ≤ 2*(eta : Int)-1 := by omega

theorem zero_connector (b eta rho : Nat) (hb : 1 ≤ b)
    (hport : b = 1 → 1 ≤ eta)
    (hz : (b : Int)-2+2*(eta : Int)+3*(rho : Int)=0) :
    b=2 ∧ eta=0 ∧ rho=0 := by
  by_cases h : b=1
  · have := hport h
    omega
  · omega

-- Sum of activation plus cycle charges, with the reserved zero-group cycles
-- already transferred into the marked costs. All terms are actual counts.
theorem activation_budget (a rank rFree mCost jCost mAct jAct z rj : Int)
    (h1 : a ≤ mAct+jAct) (h2 : rank = rFree+z+rj)
    (h3 : mAct+z ≤ 2*mCost) (h4 : jAct+rj ≤ 2*jCost)
    (h5 : 0 ≤ rFree) : a+rank ≤ 2*(rFree+mCost+jCost) := by omega

theorem far_defect (a rank d far : Int) (ha : 2 ≤ a) (hr : 0 ≤ rank)
    (h : a+rank ≤ 2*(d+1+far)) : -far ≤ d := by omega

theorem far_order (a rank d far order : Int)
    (h1 : a+rank ≤ 2*(d+1+far))
    (h2 : order = 3*(a+rank)-3-d) : order ≤ 5*d+3+6*far := by omega

theorem component_split (dF nearSum far : Int)
    (hD : -5+dF+nearSum ≤ 1) (hNear : 6 ≤ nearSum) (hF : -far ≤ dF) :
    dF ≤ 0 ∧ nearSum ≤ 6+far := by omega

theorem exact_search_caps (d far a rank order : Int)
    (hd : d≤6) (hf : 0≤far ∧ far≤2)
    (hr : 0≤rank) (ha : a+rank ≤ 2*(d+1+far))
    (ho : order=3*(a+rank)-3-d) :
    a≤18 ∧ order≤45 ∧ order+5+9≤64 := by omega

#print axioms midpoint_three
#print axioms near_left_four
#print axioms near_right_four
#print axioms no_external_hub_two
#print axioms far_path5_avoids
#print axioms far_path4_avoids
#print axioms odd_path_colour
#print axioms three_far_impossible
#print axioms nonsingleton_cost
#print axioms one_B_cost
#print axioms singleton_cost
#print axioms zero_connector
#print axioms activation_budget
#print axioms far_defect
#print axioms far_order
#print axioms component_split
#print axioms exact_search_caps

end FarEar143
