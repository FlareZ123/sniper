import Std

namespace PeripheralCharge15

variable {M B : Type} (P : M → B → Prop) (E : B → B → Prop)

def Bare (a : M) (u : B) : Prop := ∀ w, P a w ↔ w = u

def SupportThree (a b : M) : Prop :=
  ∃ u v, P a u ∧ E u v ∧ P b v

/-- Two distinct bare charged marks of a fixed hub color exclude a third.
The two forbidden configurations are precisely simple four-edge paths
between distinct marks of that hue; the common hub closes a C6. -/
theorem two_bare_exclude_third
    (sym : ∀ {u v}, E u v → E v u)
    (irr : ∀ u, ¬ E u u)
    (no_BBB : ∀ {a b : M} {u v w : B}, a ≠ b → u ≠ v → v ≠ w → u ≠ w →
       P a u → E u v → E v w → P b w → False)
    (no_BMB : ∀ {a b c : M} {u v : B}, a ≠ b → a ≠ c → b ≠ c → u ≠ v →
       P a u → P c u → P c v → P b v → False)
    {a b c : M} {u v : B}
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (ha : Bare P a u) (hb : Bare P b v)
    (ab : SupportThree P E a b) (ac : SupportThree P E a c)
    (bc : SupportThree P E b c) : False := by
  rcases ab with ⟨u', v', hau, huv, hbv⟩
  have eu : u' = u := (ha u').mp hau
  have ev : v' = v := (hb v').mp hbv
  subst u'
  subst v'
  have huvne : u ≠ v := by
    intro h
    subst v
    exact irr u huv
  have hau0 : P a u := (ha u).mpr rfl
  have hbv0 : P b v := (hb v).mpr rfl
  rcases ac with ⟨u', w, hau', huw, hcw⟩
  have eu' : u' = u := (ha u').mp hau'
  subst u'
  have hwv : w = v := by
    by_cases hn : w = v
    · exact hn
    · exfalso
      have hwu : w ≠ u := by
        intro h
        subst w
        exact irr u huw
      exact no_BBB (Ne.symm hbc) hwu huvne hn hcw (sym huw) huv hbv0
  subst w
  rcases bc with ⟨v', z, hbv', hvz, hcz⟩
  have ev' : v' = v := (hb v').mp hbv'
  subst v'
  have hzu : z = u := by
    by_cases hn : z = u
    · exact hn
    · exfalso
      have hzv : z ≠ v := by
        intro h
        subst z
        exact irr v hvz
      exact no_BBB (Ne.symm hac) hzv (Ne.symm huvne) hn hcz (sym hvz) (sym huv) hau0
  subst z
  exact no_BMB hab hac hbc huvne hau0 hcz hcw hbv0

/-- At excess one, at most four connector-charged marks in both hues. -/
theorem one_excess_cap (bareX bareY otherX otherY : Nat)
    (hx : bareX ≤ 2) (hy : bareY ≤ 2)
    (h : otherX + otherY ≤ 1)
    (hx2 : bareX = 2 → otherX = 0)
    (hy2 : bareY = 2 → otherY = 0) :
    bareX + otherX + bareY + otherY ≤ 4 := by
  by_cases ex : bareX = 2
  · have := hx2 ex
    by_cases ey : bareY = 2
    · have := hy2 ey
      omega
    · omega
  · by_cases ey : bareY = 2
    · have := hy2 ey
      omega
    · omega

/-- For general excess, >4 charged marks force at most three bare marks. -/
theorem general_charge_cap (bareX bareY otherX otherY excess : Nat)
    (hx : bareX ≤ 2) (hy : bareY ≤ 2)
    (h : otherX + otherY ≤ excess)
    (hx2 : bareX = 2 → otherX = 0)
    (hy2 : bareY = 2 → otherY = 0) :
    bareX + otherX + bareY + otherY ≤ max 4 (excess + 3) := by
  by_cases ex : bareX = 2
  · have := hx2 ex
    by_cases ey : bareY = 2
    · have := hy2 ey
      omega
    · omega
  · by_cases ey : bareY = 2
    · have := hy2 ey
      omega
    · omega

/-- Connector cap follows from the budget identity, with no global rank cap. -/
theorem port_cap (b k p t u r e : Nat)
    (h1 : k = b+t) (h2 : k = p+u) (h3 : t+u+2*r = 2+e)
    (hp : p ≤ 4) (he : e ≤ 1) : b + 2*r ≤ 7 := by omega

theorem seven_ports (b k p t u r e : Nat)
    (h1 : k = b+t) (h2 : k = p+u) (h3 : t+u+2*r = 2+e)
    (hp : p ≤ 4) (he : e ≤ 1) (hb : b = 7) :
    t = 0 ∧ u = 3 ∧ p = 4 ∧ r = 0 ∧ e = 1 := by omega

/-- A tree with two B-B edges and at most one C with only one B neighbor
has at most b-2 C vertices. -/
theorem far_cap_last_tree (b c bb bc cc : Nat)
    (htree : bb+bc+cc+1 = b+c) (hbb : 2 ≤ bb)
    (hbc : 2*c ≤ bc+1) : c+2 ≤ b := by omega

/-- Fixed-excess connector census: sum over positive or charged connectors. -/
theorem active_connector_caps (e p n b k c far : Nat)
    (hp : p ≤ 4+e) (hn : n ≤ e+p)
    (hb : b ≤ p+2*n+e) (hk : k ≤ b+2*n+e)
    (hc : c ≤ 2*b+e) (hf : far ≤ b+c) :
    n ≤ 4+2*e ∧ b ≤ 12+6*e ∧ k ≤ 20+11*e ∧ far ≤ 36+19*e := by omega

/-- The neutral-link quotient contributes at most 5(r+s-1) vertices. -/
theorem neutral_quotient_cap (r s inactive links : Nat)
    (hconn : links+1 = r+s+inactive) (hdeg : 2*inactive ≤ links) :
    inactive+2*links+5 ≤ 5*(r+s) := by omega

/-- The all-excess order bound follows from the structural counting lemmas. -/
theorem negative_order_cap (e ej em rho far base components inactive links n : Nat)
    (he : e = ej+em) (hfar : far ≤ 56+19*ej) (hneg : rho+e ≤ far)
    (hbase : base ≤ 164+39*e+3*rho)
    (hcomp : components ≤ 22+3*e+rho)
    (hq : inactive+2*links+5 ≤ 5*(rho+components))
    (hn : n ≤ base+inactive+2*links) :
    rho ≤ 56+18*e ∧ n ≤ 997+288*e := by omega

#print axioms two_bare_exclude_third
#print axioms one_excess_cap
#print axioms general_charge_cap
#print axioms port_cap
#print axioms seven_ports
#print axioms far_cap_last_tree
#print axioms active_connector_caps
#print axioms neutral_quotient_cap
#print axioms negative_order_cap
end PeripheralCharge15
