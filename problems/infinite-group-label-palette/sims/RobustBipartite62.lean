import Std

/- Arithmetic and literal incidence certificates for robust bipartite palettes.
   No imported factor theorem is asserted in Lean. The accompanying proof
   establishes the graph-cut identities and applies Lovasz's parity-factor theorem.
-/
namespace RobustBipartite62

def primitive2 (x y : Int) : Prop :=
  forall p : Int, 2 <= p -> Not (p ∣ x ∧ p ∣ y)

def primitive3 (x y z : Int) : Prop :=
  forall p : Int, 2 <= p -> Not (p ∣ x ∧ p ∣ y ∧ p ∣ z)

def primitive4 (x y z w : Int) : Prop :=
  forall p : Int, 2 <= p -> Not (p ∣ x ∧ p ∣ y ∧ p ∣ z ∧ p ∣ w)

theorem not_dvd_unit {p x : Int} (hp : 2 <= p) (hx : x = 1 ∨ x = -1) : Not (p ∣ x) := by
  intro h
  have h1 : p ∣ (1 : Int) := by
    rcases hx with hpos | hneg
    · simpa [hpos] using h
    · have h' : p ∣ (-x) := Int.dvd_neg.mpr h
      simpa [hneg] using h'
  have := Int.le_of_dvd (by decide : (0 : Int) < 1) h1
  omega

theorem divisor_two {p x : Int} (hp : 2 <= p) (hx : x = 2 ∨ x = -2) (h : p ∣ x) : p = 2 := by
  have h2 : p ∣ (2 : Int) := by
    rcases hx with hpos | hneg
    · simpa [hpos] using h
    · have h' : p ∣ (-x) := Int.dvd_neg.mpr h
      simpa [hneg] using h'
  have := Int.le_of_dvd (by decide : (0 : Int) < 2) h2
  omega

theorem primitive_of_sum_two_odd (x y : Int) (hs : x+y=2 ∨ x+y= -2)
    (ho : x % 2 = 1) : primitive2 x y := by
  intro p hp h
  have he := divisor_two hp hs (Int.dvd_add h.1 h.2)
  subst p
  have := Int.emod_eq_zero_of_dvd h.1
  omega

theorem primitive_of_diff_two_odd (x y : Int) (hs : x-y=2 ∨ x-y= -2)
    (ho : x % 2 = 1) : primitive2 x y := by
  intro p hp h
  have he := divisor_two hp hs (Int.dvd_sub h.1 h.2)
  subst p
  have := Int.emod_eq_zero_of_dvd h.1
  omega

-- Half-degrees h,k of the same parity; exactly one endpoint is shifted by one.
theorem nearhalf_equal_parity (h k shift : Int) (he : h%2=k%2)
    (hs : shift=1 ∨ shift= -1) :
    primitive2 (h-k-shift) (h-k+shift) := by
  apply primitive_of_diff_two_odd
  · omega
  · omega

-- All other degree gaps allowed by the theorem are exactly two in magnitude.
theorem gap_two (du dv cu cv : Int) (hd : du-dv=2 ∨ du-dv= -2)
    (hc : cu%2 ≠ cv%2) : primitive2 (cu-cv) ((du-cu)-(dv-cv)) := by
  apply primitive_of_sum_two_odd
  · omega
  · omega

-- The regular parity-factor proof gives a constant selected degree on one side
-- and a difference of one in the selected degree on every cross edge.
theorem regular_binary (d a b : Int) (hab : a-b=1 ∨ a-b= -1) :
    primitive2 (a-b) ((d-a)-(d-b)) := by
  intro p hp h
  exact not_dvd_unit hp hab h.1

-- New marker used at exactly one endpoint; all old coordinates are irrelevant.
theorem marker_unit3 (x y z : Int) (hz : z=1 ∨ z= -1) : primitive3 x y z := by
  intro p hp h
  exact not_dvd_unit hp hz h.2.2

theorem marker_unit4 (x y z w : Int) (hw : w=1 ∨ w= -1) : primitive4 x y z w := by
  intro p hp h
  exact not_dvd_unit hp hw h.2.2.2

-- When two differently colored edges at the exceptional vertex are moved to
-- the new class, previously even old differences become odd, and new diff=2.
theorem repair_two_binary (x y : Int) (hx : x%2=0) :
    primitive3 (x-1) (y-1) 2 := by
  intro p hp h
  have he := divisor_two hp (Or.inl rfl) h.2.2
  subst p
  have := Int.emod_eq_zero_of_dvd h.1
  omega

theorem repair_two_ternary (x y z : Int) (hx : x%2=0) :
    primitive4 (x-1) (y-1) z 2 := by
  intro p hp h
  have he := divisor_two hp (Or.inl rfl) h.2.2.2
  subst p
  have := Int.emod_eq_zero_of_dvd h.1
  omega

-- Nonrobustness of signed difference two forces all three old differences even.
theorem signed_bad_even (x y z : Int) (hs : x-y=2 ∨ x-y= -2)
    (hbad : Not (primitive3 x y z)) : x%2=0 ∧ y%2=0 ∧ z%2=0 := by
  apply Classical.byContradiction
  intro h
  apply hbad
  intro p hp hd
  have he := divisor_two hp hs (Int.dvd_sub hd.1 hd.2.1)
  subst p
  exact h ⟨Int.emod_eq_zero_of_dvd hd.1, Int.emod_eq_zero_of_dvd hd.2.1,
    Int.emod_eq_zero_of_dvd hd.2.2⟩

-- Two marked coordinates suffice for the path-cycle criterion. The first
-- endpoint has only even counts 0 or 2; the other has a count equal to 1.
theorem path_cycle_profiles (a b c d : Int)
    (ha : a=0 ∨ a=2) (hb : b=0 ∨ b=2) (hc : c=1 ∨ d=1) :
    primitive2 (a-c) (b-d) := by
  intro p hp h
  rcases hc with h1 | h2
  · exact not_dvd_unit hp (by omega : a-c=1 ∨ a-c= -1) h.1
  · exact not_dvd_unit hp (by omega : b-d=1 ∨ b-d= -1) h.2

-- Pairing-factor profiles: at A one or two different markers; at B zero or
-- even counts with one coordinate exactly two.
def leftProfile (a b : Int) : Prop := (a=1 ∧ b=0) ∨ (a=0 ∧ b=1) ∨ (a=1 ∧ b=1)
def rightProfile (c d : Int) : Prop := (c=0 ∧ d=0) ∨
    (c=2 ∧ d%2=0) ∨ (d=2 ∧ c%2=0)

theorem primitive_two_odd (x y : Int) (hx : x=2 ∨ x= -2) (hy : y%2=1) : primitive2 x y := by
  intro p hp h
  have he := divisor_two hp hx h.1
  subst p
  have := Int.emod_eq_zero_of_dvd h.2
  omega

theorem pairing_profiles (a b c d : Int) (ha : leftProfile a b) (hb : rightProfile c d) :
    primitive2 (a-c) (b-d) := by
  unfold leftProfile at ha
  unfold rightProfile at hb
  intro p hp h
  rcases ha with h10 | h01 | h11 <;> rcases hb with h00 | h2x | hx2
  · exact not_dvd_unit hp (by omega : a-c=1 ∨ a-c= -1) h.1
  · exact not_dvd_unit hp (by omega : a-c=1 ∨ a-c= -1) h.1
  · have hh := primitive_two_odd (b-d) (a-c) (by omega) (by omega)
    exact hh p hp ⟨h.2,h.1⟩
  · exact not_dvd_unit hp (by omega : b-d=1 ∨ b-d= -1) h.2
  · have hh := primitive_two_odd (a-c) (b-d) (by omega) (by omega)
    exact hh p hp h
  · exact not_dvd_unit hp (by omega : b-d=1 ∨ b-d= -1) h.2
  · exact not_dvd_unit hp (by omega : a-c=1 ∨ a-c= -1) h.1
  · exact not_dvd_unit hp (by omega : a-c=1 ∨ a-c= -1) h.1
  · exact not_dvd_unit hp (by omega : b-d=1 ∨ b-d= -1) h.2

-- Lovasz inequality core. In the regular odd-degree case each component has
-- boundary B and signed imbalance delta with B-2 >= |delta|. Summing yields
-- the required slack. These are arithmetic lemmas, not an axiomatized factor.
structure CutComponent where
  boundary : Int
  imbalance : Int

def totalBoundary (l : List CutComponent) : Int := (l.map CutComponent.boundary).sum
def totalImbalance (l : List CutComponent) : Int := (l.map CutComponent.imbalance).sum

theorem cut_slack (l : List CutComponent)
    (h : forall c, c ∈ l -> c.boundary-2 >= c.imbalance ∧ c.boundary-2 >= -c.imbalance) :
    totalBoundary l - 2*(l.length : Int) >= totalImbalance l ∧
    totalBoundary l - 2*(l.length : Int) >= -totalImbalance l := by
  induction l with
  | nil => simp [totalBoundary,totalImbalance]
  | cons c cs ih =>
    have hc := h c (by simp)
    have ht := ih (by intro a ha; exact h a (by simp [ha]))
    simp [totalBoundary,totalImbalance,List.sum_cons] at ht ⊢
    omega

theorem regular_odd_slack (l : List CutComponent) (uA uB t insideS insideT q : Int)
    (hc : forall c, c ∈ l -> c.boundary-2 >= c.imbalance ∧ c.boundary-2 >= -c.imbalance)
    (hi : totalImbalance l=uB-uA) (ht : t>=0) (hs : insideS>=0) (hT : insideT>=0)
    (hq : q <= (l.length : Int)) :
    totalBoundary l + 2*insideS + 2*insideT - (uA-uB) + 2*t - 2*q >= 0 := by
  have hh := cut_slack l hc
  omega

theorem sum_boundary_ge (l : List CutComponent)
    (hc : forall c, c ∈ l -> c.boundary>=2) : totalBoundary l >= 2*(l.length : Int) := by
  induction l with
  | nil => simp [totalBoundary]
  | cons c cs ih =>
    have hc' := hc c (by simp)
    have hi := ih (by intro a ha; exact hc a (by simp [ha]))
    simp [totalBoundary,List.sum_cons] at hi ⊢
    omega

theorem even_cut_slack (l : List CutComponent) (extra q : Int)
    (hc : forall c, c ∈ l -> c.boundary>=2) (he : extra>=0) (hq : q <= (l.length : Int)) :
    totalBoundary l+2*extra-2*q >= 0 := by
  have hh := sum_boundary_ge l hc
  omega

-- Literal edge incidences, with disjoint vertex sides, no finite-size bound.
structure Edge where
  a : Nat
  b : Nat
  color : Nat
  deriving DecidableEq

def incident (v : Sum Nat Nat) (e : Edge) : Bool :=
  match v with
  | .inl a => e.a == a
  | .inr b => e.b == b

def countAt (v : Sum Nat Nat) (c : Nat) (es : List Edge) : Int :=
  (es.countP (fun e => incident v e && e.color == c) : Int)

def recolor (e : Edge) (c : Nat) : Edge := {e with color := c}

theorem count_cons (v : Sum Nat Nat) (c : Nat) (e : Edge) (es : List Edge) :
    countAt v c (e::es) = countAt v c es +
      (if incident v e && e.color == c then 1 else 0) := by
  simp [countAt, List.countP_cons]
  split <;> simp_all

theorem incident_recolor (v : Sum Nat Nat) (e : Edge) (k : Nat) :
    incident v (recolor e k)=incident v e := by cases v <;> rfl

-- Moving a literal edge to a fresh color changes only its two endpoint counts.
theorem recolor_old (v : Sum Nat Nat) (c k : Nat) (e : Edge) (es : List Edge)
    (h : c ≠ k) : countAt v c (recolor e k::es) = countAt v c (e::es) -
      (if incident v e && e.color == c then 1 else 0) := by
  rw [count_cons,count_cons,incident_recolor]
  have hk : ((recolor e k).color == c) = false := by simp [recolor, Ne.symm h]
  rw [hk]
  simp

theorem recolor_fresh (v : Sum Nat Nat) (k : Nat) (e : Edge) (es : List Edge)
    (_h : e.color ≠ k) (hr : countAt v k es=0) :
    countAt v k (recolor e k::es) = (if incident v e then 1 else 0) := by
  rw [count_cons,incident_recolor,hr]
  simp [recolor]

-- Exact new-color count at arbitrary vertices after two actual incident edges
-- are moved to the fresh class. Distinct opposite endpoints give marker 1.
theorem two_marker_incidence (a b c k : Nat) (e1 e2 : Edge) (es : List Edge)
    (h1 : e1.a=a ∧ e1.b=b) (h2 : e2.a=a ∧ e2.b=c) (hne : b≠c)
    (hr : forall v, countAt v k es=0) :
    countAt (.inl a) k (recolor e1 k::recolor e2 k::es)=2 ∧
    countAt (.inr b) k (recolor e1 k::recolor e2 k::es)=1 ∧
    countAt (.inr c) k (recolor e1 k::recolor e2 k::es)=1 ∧
    (forall x, x≠a -> countAt (.inl x) k (recolor e1 k::recolor e2 k::es)=0) ∧
    (forall x, x≠b -> x≠c -> countAt (.inr x) k (recolor e1 k::recolor e2 k::es)=0) := by
  simp only [count_cons,hr,recolor,incident, h1.1,h1.2,h2.1,h2.2]
  simp [hne,Ne.symm hne]
  constructor <;> intro x hx
  · simp [Ne.symm hx]
  · intro hy
    simp [Ne.symm hx,Ne.symm hy]

#print axioms nearhalf_equal_parity
#print axioms gap_two
#print axioms regular_binary
#print axioms repair_two_binary
#print axioms repair_two_ternary
#print axioms signed_bad_even
#print axioms path_cycle_profiles
#print axioms pairing_profiles
#print axioms regular_odd_slack
#print axioms even_cut_slack
#print axioms recolor_old
#print axioms two_marker_incidence

end RobustBipartite62
