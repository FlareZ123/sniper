import Std

namespace FlexibleFreePalette55

variable {V : Type} (a c L : V → Nat)

def Arc (x y : V) : Prop := a x < a y ∧ a y ≤ L x

inductive Reach : V → V → Prop where
  | refl (x : V) : Reach x x
  | tail {x y z : V} : Reach x y → Arc a L y z → Reach x z

variable {a c L}

theorem reach_step {x y : V} (h : Arc a L x y) : Reach a L x y :=
  Reach.tail (Reach.refl x) h

theorem reach_trans {x y z : V} (h : Reach a L x y) (k : Reach a L y z) :
    Reach a L x z := by
  induction k with
  | refl => exact h
  | tail _ step ih => exact Reach.tail ih step

theorem reach_fills {x z : V} (h : Reach a L x z) :
    ∀ w : V, a x < a w → a w ≤ L z → Reach a L x w := by
  induction h with
  | refl =>
    intro w h1 h2
    exact reach_step ⟨h1,h2⟩
  | @tail y z h step ih =>
    intro w h1 h2
    by_cases hw : a w ≤ L y
    · exact ih w h1 hw
    · have h3 := step.2
      have hwz : a z < a w := by omega
      exact Reach.tail (Reach.tail h step) ⟨hwz,h2⟩

def Compatible (a c e : V → Nat) : Prop :=
  ∀ x y, a x < a y → c x ≠ c y → a y ≤ e x → e y ≤ e x

/-- Along a minimum-endpoint path starting with a bichromatic arc, two
    distinct colors always have current ends at least the last lower end,
    and both ends are bounded by the initial root's chosen end. -/
theorem two_color_path {e : V → Nat} (hlo : ∀ x, L x ≤ e x)
    (hc : Compatible a c e) {x y z : V} (first : Arc a L x y)
    (diff : c x ≠ c y) (path : Reach a L y z) :
    ∃ u v, c u ≠ c v ∧ a u ≤ a z ∧ a v ≤ a z ∧
      L z ≤ e u ∧ L z ≤ e v ∧ e u ≤ e x ∧ e v ≤ e x := by
  induction path with
  | refl =>
    have exy : e y ≤ e x := hc x y first.1 diff (Nat.le_trans first.2 (hlo x))
    exact ⟨x,y,diff,Nat.le_of_lt first.1,Nat.le_refl _,Nat.le_trans (hlo y) exy,
      hlo y,Nat.le_refl _,exy⟩
  | @tail z w path step ih =>
    obtain ⟨u,v,huv,au,av,lu,lv,exu,exv⟩ := ih
    by_cases h : c u = c w
    · have hvc : c v ≠ c w := by
        intro hvw
        exact huv (h.trans hvw.symm)
      have avw : a v < a w := Nat.lt_of_le_of_lt av step.1
      have evw : e w ≤ e v := hc v w avw hvc (Nat.le_trans step.2 lv)
      exact ⟨v,w,hvc,Nat.le_of_lt avw,Nat.le_refl _,Nat.le_trans (hlo w) evw,
        hlo w,exv,Nat.le_trans evw exv⟩
    · have auw : a u < a w := Nat.lt_of_le_of_lt au step.1
      have euw : e w ≤ e u := hc u w auw h (Nat.le_trans step.2 lu)
      exact ⟨u,w,h,Nat.le_of_lt auw,Nat.le_refl _,Nat.le_trans (hlo w) euw,
        hlo w,exu,Nat.le_trans euw exu⟩

theorem forced_path {e : V → Nat} (hlo : ∀ x, L x ≤ e x)
    (hc : Compatible a c e) {x y z : V} (first : Arc a L x y)
    (diff : c x ≠ c y) (path : Reach a L y z) : L z ≤ e x := by
  obtain ⟨u,v,_,_,_,hu,_,hx,_⟩ := two_color_path hlo hc first diff path
  exact Nat.le_trans hu hx

/-- Abstract specification of the maximum lower end on a forward reachable
    set (finite domains in the analytic algorithm give these maxima). -/
structure ReachMax (a L R : V → Nat) : Prop where
  upper : ∀ x z, Reach a L x z → L z ≤ R x
  witness : ∀ x, ∃ z, Reach a L x z ∧ R x = L z

structure RootMax (a c L R g : V → Nat) : Prop where
  low : ∀ x, L x ≤ g x
  upper : ∀ x y, Arc a L x y → c x ≠ c y → R y ≤ g x
  witness : ∀ x, g x = L x ∨ ∃ y, Arc a L x y ∧ c x ≠ c y ∧ g x = R y

theorem reachmax_mono {R : V → Nat} (h : ReachMax a L R)
    {x y : V} (r : Reach a L x y) : R y ≤ R x := by
  obtain ⟨z,ryz,eq⟩ := h.witness y
  rw [eq]
  exact h.upper x z (reach_trans r ryz)

theorem root_le_reach {R g : V → Nat} (h : ReachMax a L R)
    (k : RootMax a c L R g) (x : V) : g x ≤ R x := by
  rcases k.witness x with eq | ⟨y,arc,_,eq⟩
  · rw [eq]
    exact h.upper x x (Reach.refl x)
  · rw [eq]
    exact reachmax_mono h (reach_step arc)

theorem root_compatible {R g : V → Nat} (h : ReachMax a L R)
    (k : RootMax a c L R g) : Compatible a c g := by
  intro x y hxy hdiff hreach
  by_cases hy : a y ≤ L x
  · exact Nat.le_trans (root_le_reach h k y) (k.upper x y ⟨hxy,hy⟩ hdiff)
  · rcases k.witness x with eq | ⟨v,arc,_,eq⟩
    · exfalso
      exact hy (eq ▸ hreach)
    · obtain ⟨w,rvw,hw⟩ := h.witness v
      have av : a v ≤ L x := arc.2
      have avy : a v < a y := by omega
      have hyw : a y ≤ L w := by rw [← hw, ← eq]; exact hreach
      have rvy := reach_fills rvw y avy hyw
      rw [eq]
      exact Nat.le_trans (root_le_reach h k y) (reachmax_mono h rvy)

theorem root_least {R g e : V → Nat} (h : ReachMax a L R)
    (k : RootMax a c L R g) (hlo : ∀ x, L x ≤ e x)
    (hc : Compatible a c e) (x : V) : g x ≤ e x := by
  rcases k.witness x with eq | ⟨y,arc,diff,eq⟩
  · rw [eq]; exact hlo x
  · obtain ⟨z,r,hy⟩ := h.witness y
    rw [eq,hy]
    exact forced_path hlo hc arc diff r

theorem root_allowed {R g : V → Nat} (h : ReachMax a L R)
    (k : RootMax a c L R g) (B : Nat → Prop) (hl : ∀ x, B (L x)) (x : V) : B (g x) := by
  rcases k.witness x with eq | ⟨y,_,_,eq⟩
  · rw [eq]; exact hl x
  · obtain ⟨z,_,hy⟩ := h.witness y
    rw [eq,hy]; exact hl z

/-- No feasible upper-bounded endpoint assignment exists exactly when some
    bichromatic-start path reaches a lower endpoint above its root cap. -/
theorem obstruction_iff {R g U : V → Nat} (h : ReachMax a L R)
    (k : RootMax a c L R g) (boxes : ∀ x, L x ≤ U x) :
    (∃ x, U x < g x) ↔
    (∃ x y z, Arc a L x y ∧ c x ≠ c y ∧ Reach a L y z ∧ U x < L z) := by
  constructor
  · rintro ⟨x,hx⟩
    rcases k.witness x with eq | ⟨y,arc,diff,eq⟩
    · have bx := boxes x
      omega
    · obtain ⟨z,r,hy⟩ := h.witness y
      exact ⟨x,y,z,arc,diff,r,by omega⟩
  · rintro ⟨x,y,z,arc,diff,r,hz⟩
    exact ⟨x,Nat.lt_of_lt_of_le hz (Nat.le_trans (h.upper y z r) (k.upper x y arc diff))⟩

theorem box_feasible_iff {R g U : V → Nat} (h : ReachMax a L R)
    (k : RootMax a c L R g) :
    (∃ e, (∀ x, L x ≤ e x ∧ e x ≤ U x) ∧ Compatible a c e) ↔
    (∀ x, g x ≤ U x) := by
  constructor
  · rintro ⟨e,he,hc⟩ x
    exact Nat.le_trans (root_least h k (fun y => (he y).1) hc x) (he x).2
  · intro hu
    exact ⟨g,fun x => ⟨k.low x,hu x⟩,root_compatible h k⟩

#print axioms reach_step
#print axioms reach_trans
#print axioms reach_fills
#print axioms two_color_path
#print axioms forced_path
#print axioms reachmax_mono
#print axioms root_le_reach
#print axioms root_compatible
#print axioms root_least
#print axioms root_allowed
#print axioms obstruction_iff
#print axioms box_feasible_iff

end FlexibleFreePalette55
