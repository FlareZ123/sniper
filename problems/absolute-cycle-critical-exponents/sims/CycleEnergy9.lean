import Std

namespace CycleEnergy9

-- All local inequalities are polynomial, so exact rational arithmetic suffices.
def sq (x : Rat) : Rat := x*x

theorem sq_nonneg (x : Rat) : 0 ≤ sq x := by
  unfold sq
  rcases (Rat.le_total : 0 ≤ x ∨ x ≤ 0) with h|h
  · exact Rat.mul_nonneg h h
  · have h' : 0 ≤ -x := by grind
    have := Rat.mul_nonneg h' h'
    grind

theorem sq_bound (x y : Rat) : sq x ≤ 2*sq y + 2*sq (x-y) := by
  have h := sq_nonneg (x-2*y)
  unfold sq at *
  grind

theorem product_charge (u v t x y : Rat) (hu : 0 ≤ u) (hv : 0 ≤ v)
    (ht : 0 ≤ t) (hx : 0 ≤ x) (hy : 0 ≤ y) (h : sq t ≤ u*v) :
    2*t*x*y ≤ u*sq x+v*sq y := by
  have hp := Rat.mul_nonneg (show 0 ≤ u*v-sq t by grind) (Rat.mul_nonneg (sq_nonneg x) (sq_nonneg y))
  have hs := sq_nonneg (u*sq x-v*sq y)
  have h0 := Rat.mul_nonneg hu (sq_nonneg x)
  have h1 := Rat.mul_nonneg hv (sq_nonneg y)
  have h2 := Rat.mul_nonneg (Rat.mul_nonneg ht hx) hy
  apply Classical.byContradiction
  intro hn
  have hp' := Rat.mul_pos (show 0 < 2*t*x*y-(u*sq x+v*sq y) by grind) (show 0 < 2*t*x*y+(u*sq x+v*sq y) by grind)
  unfold sq at *
  grind

theorem vertex_charge (D q z x y : Rat) (hD : 1 ≤ D) (hq : 1 ≤ 4*D*q)
    (hz : 1 ≤ 16*D*D*z) :
    sq x ≤ 32*D*D*z*sq y+8*D*q*sq (x-y) := by
  have h0 := sq_bound x y
  have h1 := Rat.mul_nonneg (show 0 ≤ 16*D*D*z-1 by grind) (sq_nonneg y)
  have h2 := Rat.mul_nonneg (show 0 ≤ 4*D*q-1 by grind) (sq_nonneg (x-y))
  grind

theorem incident_charge (a b u v x y z d : Rat)
    (ha : 0 ≤ a) (hb : 3/4 ≤ b) (hu : 0 ≤ u) (hv : 0 ≤ v) (hu' : u ≤ 1)
    (hx : 0 ≤ x) (hy : 0 ≤ y) (hz : 0 ≤ z) (hd : 0 ≤ d)
    (hxd : x ≤ y+d) (hprod : sq (a*b) ≤ u*v) :
    a*x*z ≤ u*sq y + 2*v*sq z+2*sq b*sq d := by
  have hab := Rat.mul_nonneg ha (show 0 ≤ b by grind)
  have hc := product_charge u v (a*b) y z hu hv hab hy hz hprod
  have hc' := product_charge u v (a*b) d z hu hv hab hd hz hprod
  have h1 := Rat.mul_nonneg (show 0 ≤ y+d-x by grind) (Rat.mul_nonneg ha hz)
  have h2 := Rat.mul_nonneg (show 0 ≤ 2*b-1 by grind) (Rat.mul_nonneg (Rat.mul_nonneg ha (show 0 ≤ y+d by grind)) hz)
  have h3 := Rat.mul_nonneg (show 0 ≤ b-3/4 by grind) (show 0 ≤ b+3/4 by grind)
  have h4 := Rat.mul_nonneg (show 0 ≤ 2*sq b-u by unfold sq; grind) (sq_nonneg d)
  grind

theorem big_charge (D q u v x y : Rat)
    (hD : 1 ≤ D) (hq : 9/16 ≤ q) (hq' : q ≤ 1)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hu' : u ≤ 1) (hv' : v ≤ 1)
    (hw : 1-q ≤ u+2*D*v) (hw' : 1-q ≤ v+2*D*u) :
    (1-q)*x*y ≤ 3*D*(u*sq x+v*sq y)+8*D*q*sq (x-y) := by
  have hs := Rat.mul_nonneg (show 0 ≤ 1-q by grind) (sq_nonneg (x-y))
  have h1 := Rat.mul_nonneg (show 0 ≤ u+2*D*v-(1-q) by grind) (sq_nonneg x)
  have h2 := Rat.mul_nonneg (show 0 ≤ v+2*D*u-(1-q) by grind) (sq_nonneg y)
  have h3 := Rat.mul_nonneg (Rat.mul_nonneg (show 0 ≤ D by grind) hv) (show 0 ≤ 2*sq y+2*sq (x-y)-sq x by have := sq_bound x y; grind)
  have hyx : sq (y-x)=sq (x-y) := by unfold sq; grind
  have hyb := sq_bound y x
  rw [hyx] at hyb
  have h4 := Rat.mul_nonneg (Rat.mul_nonneg (show 0 ≤ D by grind) hu) (show 0 ≤ 2*sq x+2*sq (x-y)-sq y by grind)
  have h5 := Rat.mul_nonneg (show 0 ≤ D-1/2 by grind) (show 0 ≤ u*sq x+v*sq y by have := Rat.mul_nonneg hu (sq_nonneg x); have := Rat.mul_nonneg hv (sq_nonneg y); grind)
  have h6 := Rat.mul_nonneg (show 0 ≤ 8*q-2*(u+v) by grind) (Rat.mul_nonneg (show 0 ≤ D by grind) (sq_nonneg (x-y)))
  unfold sq at *
  grind

theorem aggregate (D E X small inc big eps : Rat) (hD : 1 ≤ D) (hE : 0 ≤ E)
    (he : 0 ≤ eps) (hX : X ≤ 40*D^3*E) (hs : small ≤ D*X/2)
    (hi : inc ≤ 4*D*E) (hb : big ≤ 8*D*E) (heps : 128*D^4*eps ≤ 1) :
    4*eps*(small+inc+big) ≤ E := by
  have h0 := Rat.mul_nonneg (show 0 ≤ D by grind) (show 0 ≤ 40*D^3*E-X by grind)
  have hD2 := Rat.mul_nonneg (show 0 ≤ D-1 by grind) (show 0 ≤ D+1 by grind)
  have hD3 := Rat.mul_nonneg (show 0 ≤ D^2-1 by grind) (show 0 ≤ D by grind)
  have hD4 := Rat.mul_nonneg (show 0 ≤ D^3-1 by have := Rat.mul_nonneg (show 0 ≤ D^2 by grind) (show 0 ≤ D-1 by grind); grind) (show 0 ≤ D by grind)
  have h1 := Rat.mul_nonneg (show 0 ≤ D^4-D by grind) hE
  have h2 := Rat.mul_nonneg (show 0 ≤ 32*D^4*E-(small+inc+big) by grind) he
  have h3 := Rat.mul_nonneg (show 0 ≤ 1-128*D^4*eps by grind) hE
  grind

-- At a vertex at most one neighbor has delta strictly below its incident q.
theorem not_two_bad (q r u v : Rat) (hq : 0 ≤ q) (hr : 0 ≤ r)
    (hu : 0 ≤ u) (hv : 0 ≤ v) (hp : q*r ≤ u*v) : ¬ (u < q ∧ v < r) := by
  intro h
  have h1 := Rat.mul_pos (show 0 < q-u by grind) (show 0 < r by grind)
  have h2 := Rat.mul_nonneg hu (show 0 ≤ r-v by grind)
  grind

theorem good_neighbor_charge (q z x y : Rat) (hq : 0 ≤ q) (hz : q ≤ z) :
    q*sq x ≤ 2*z*sq y+2*q*sq (x-y) := by
  have h1 := Rat.mul_nonneg hq (show 0 ≤ 2*sq y+2*sq (x-y)-sq x by have := sq_bound x y; grind)
  have h2 := Rat.mul_nonneg (show 0 ≤ z-q by grind) (sq_nonneg y)
  grind

theorem strong_vertex_charge (x Q A B : Rat) (hQ : 5/16 ≤ Q)
    (h : Q*sq x ≤ 2*A+2*B) (hA : 0 ≤ A) (hB : 0 ≤ B) :
    sq x ≤ 8*(A+B) := by
  have h1 := Rat.mul_nonneg (show 0 ≤ Q-1/4 by grind) (sq_nonneg x)
  grind

theorem improved_aggregate (D E X small inc big eps : Rat) (hD : 1 ≤ D) (hE : 0 ≤ E)
    (he : 0 ≤ eps) (hX : X ≤ 16*D*E) (hs : small ≤ D*X/2)
    (hi : inc ≤ 4*D*E) (hb : big ≤ 8*D*E) (heps : 80*D^2*eps ≤ 1) :
    4*eps*(small+inc+big) ≤ E := by
  have h0 := Rat.mul_nonneg (show 0 ≤ D by grind) (show 0 ≤ 16*D*E-X by grind)
  have hD2 := Rat.mul_nonneg (show 0 ≤ D-1 by grind) (show 0 ≤ D by grind)
  have h1 := Rat.mul_nonneg (show 0 ≤ D^2-D by grind) hE
  have h2 := Rat.mul_nonneg (show 0 ≤ 20*D^2*E-(small+inc+big) by grind) he
  have h3 := Rat.mul_nonneg (show 0 ≤ 1-80*D^2*eps by grind) hE
  grind

-- Stronger bipartite contraction estimate: if Q<=9/16 times the incident
-- squared weights, and delta<=1/8, the weighted neighbor slacks exceed 1/4.
theorem weighted_slack (delta s t v : Rat) (hd : 0 ≤ delta) (hd' : delta ≤ 1/8)
    (hs : s=1-delta) (ht : t ≤ 9/16*s)
    (h : s-t ≤ delta + v) : 1/4 ≤ v := by grind

-- In the bipartite case X<=16E and the large matching uses D=1.
theorem bipartite_aggregate (D E X small inc big eps : Rat) (hD : 1 ≤ D) (hE : 0 ≤ E)
    (he : 0 ≤ eps) (hX : X ≤ 16*E) (hs : small ≤ D*X/2)
    (hi : inc ≤ 4*D*E) (hb : big ≤ 8*E) (heps : 80*D*eps ≤ 1) :
    4*eps*(small+inc+big) ≤ E := by
  have h0 := Rat.mul_nonneg (show 0 ≤ D by grind) (show 0 ≤ 16*E-X by grind)
  have h1 := Rat.mul_nonneg (show 0 ≤ D-1 by grind) hE
  have h2 := Rat.mul_nonneg (show 0 ≤ 20*D*E-(small+inc+big) by grind) he
  have h3 := Rat.mul_nonneg (show 0 ≤ 1-80*D*eps by grind) hE
  grind

-- Finite charging lemma: it accounts for repeated uses of a vertex or edge.
def total {α : Type} (f : α → Rat) (l : List α) : Rat := (l.map f).sum

theorem total_le {α : Type} (l : List α) (f g : α → Rat)
    (h : ∀ a ∈ l, f a ≤ g a) : total f l ≤ total g l := by
  induction l with
  | nil => simp [total]
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun b hb => h b (by simp [hb]))
    simp [total] at *
    grind

theorem total_scale {α : Type} (l : List α) (f : α → Rat) (c : Rat) :
    total (fun a => c*f a) l = c*total f l := by
  induction l with
  | nil => simp [total]
  | cons a l ih =>
    simp [total] at *
    grind

theorem total_add {α : Type} (l : List α) (f g : α → Rat) :
    total (fun a => f a+g a) l = total f l+total g l := by
  induction l with
  | nil => simp [total] <;> grind
  | cons a l ih =>
    simp [total] at *
    grind

theorem total_indicator {α : Type} [DecidableEq α] (l : List α) (a : α) (f : α → Rat)
    (hn : l.Nodup) : total (fun b => if a=b then f b else 0) l = if a ∈ l then f a else 0 := by
  induction l with
  | nil => simp [total]
  | cons b l ih =>
    have h := List.nodup_cons.mp hn
    have hh := ih h.2
    by_cases hab : a=b
    · subst b
      simp [total] at hh
      simp [total, h.1, hh]
      grind
    · have hba : b≠a := Ne.symm hab
      simp [total, hab, hba] at hh ⊢
      grind

theorem total_multiplicity {α : Type} [DecidableEq α] (l base : List α) (f : α → Rat)
    (hn : base.Nodup) (hsub : ∀ a ∈ l, a ∈ base) :
    total f l = total (fun a => (l.count a : Rat)*f a) base := by
  induction l with
  | nil =>
    have h0 : total (fun _ : α => (0 : Rat)) base = 0 := by
      induction base with
      | nil => rfl
      | cons a base ih => simp [total] at *; grind
    simpa [total] using h0.symm
  | cons a l ih =>
    have hmem := hsub a (by simp)
    have htail := ih (fun b hb => hsub b (by simp [hb]))
    have hpoint : ∀ b : α, ((a::l).count b : Rat)*f b = (l.count b : Rat)*f b + (if a=b then f b else 0) := by
      intro b
      by_cases h : a=b
      · subst b
        rw [List.count_cons_self, Rat.natCast_add]
        simp
        grind
      · rw [List.count_cons_of_ne h]
        simp [h]
        grind
    have he : (fun b => ((a::l).count b : Rat)*f b) = (fun b => (l.count b : Rat)*f b + (if a=b then f b else 0)) := funext hpoint
    rw [he, total_add, ← htail, total_indicator base a f hn, if_pos hmem]
    simp [total]
    grind

theorem finite_charge {α : Type} [DecidableEq α] (l base : List α) (f : α → Rat) (D : Nat)
    (hn : base.Nodup) (hsub : ∀ a ∈ l, a ∈ base)
    (hcnt : ∀ a ∈ base, l.count a ≤ D) (hpos : ∀ a ∈ base, 0 ≤ f a) :
    total f l ≤ (D : Rat)*total f base := by
  rw [total_multiplicity l base f hn hsub, ← total_scale base f (D : Rat)]
  apply total_le
  intro a ha
  exact Rat.mul_le_mul_of_nonneg_right (Rat.natCast_le_natCast.mpr (hcnt a ha)) (hpos a ha)

#print axioms sq_nonneg
#print axioms sq_bound
#print axioms product_charge
#print axioms vertex_charge
#print axioms incident_charge
#print axioms big_charge
#print axioms aggregate
#print axioms not_two_bad
#print axioms good_neighbor_charge
#print axioms strong_vertex_charge
#print axioms improved_aggregate
#print axioms weighted_slack
#print axioms bipartite_aggregate
#print axioms total_multiplicity
#print axioms finite_charge
end CycleEnergy9
