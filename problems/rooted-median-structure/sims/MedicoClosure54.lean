import RootedMeet54

namespace RootedMeet54
namespace Rooted
variable {V : Type} (G : Rooted V)

noncomputable def meet (x y : V) : V := Classical.choose (G.medico x y)

theorem meet_med (x y : V) : Median G.d G.o x y (G.meet x y) :=
  (Classical.choose_spec (G.medico x y)).1

theorem meet_left (x y : V) : G.Below (G.meet x y) x := (G.meet_med x y).1

theorem meet_right (x y : V) : G.Below (G.meet x y) y := (G.meet_med x y).2.1

theorem meet_glb {x y z : V} : G.Below z (G.meet x y) ↔ G.Below z x ∧ G.Below z y :=
  G.principal_intersection (G.meet_med x y)

theorem below_refl (x : V) : G.Below x x := by unfold Below; rw [G.self]; omega

theorem bottom_below (x : V) : G.Below G.o x := by unfold Below h; rw [G.self]; omega

theorem meet_eq_left {x y : V} (h : G.Below x y) : G.meet x y = x :=
  G.below_antisymm (G.meet_left x y) (G.meet_glb.mpr ⟨G.below_refl x,h⟩)

theorem meet_comm (x y : V) : G.meet x y = G.meet y x := by
  apply G.below_antisymm <;> apply G.meet_glb.mpr <;> exact ⟨G.meet_right _ _, G.meet_left _ _⟩

theorem meet_assoc (x y z : V) : G.meet (G.meet x y) z = G.meet x (G.meet y z) := by
  apply G.below_antisymm
  · apply G.meet_glb.mpr
    have hl := G.meet_left (G.meet x y) z
    have hr := G.meet_right (G.meet x y) z
    exact ⟨G.below_trans hl (G.meet_left x y), G.meet_glb.mpr ⟨G.below_trans hl (G.meet_right x y), hr⟩⟩
  · apply G.meet_glb.mpr
    have hl := G.meet_left x (G.meet y z)
    have hr := G.meet_right x (G.meet y z)
    exact ⟨G.meet_glb.mpr ⟨hl,G.below_trans hr (G.meet_left y z)⟩, G.below_trans hr (G.meet_right y z)⟩

theorem meet_idem (x : V) : G.meet x x = x := G.meet_eq_left (G.below_refl x)

theorem meet_mono {x y z : V} (h : G.Below x y) : G.Below (G.meet x z) (G.meet y z) :=
  G.meet_glb.mpr ⟨G.below_trans (G.meet_left x z) h,G.meet_right x z⟩

theorem meet_rank (x y : V) : G.d x y + 2 * G.h (G.meet x y) = G.h x + G.h y :=
  G.median_rank (G.meet_med x y)

theorem edge_order {x y : V} (e : G.d x y = 1) : G.Below x y ∨ G.Below y x := by
  obtain ⟨m,hm,_⟩ := G.medico x y
  have hz : G.d x m = 0 ∨ G.d m y = 0 := by have := hm.2.2; omega
  rcases hz with hz|hz
  · have eq := G.zero x m hz
    subst m
    exact Or.inl hm.2.1
  · have eq := G.zero m y hz
    subst m
    exact Or.inr hm.1

theorem meet_edge_dist {x y z : V} (hxy : G.Below x y) (e : G.d x y = 1) :
    G.d (G.meet x z) (G.meet y z) ≤ 1 := by
  have h := G.meet_mono (z:=z) hxy
  have r1 := G.meet_rank x z
  have r2 := G.meet_rank y z
  have t := G.tri x y z
  unfold Below at hxy h
  omega

def IsMedico (s : V) : Prop := ∀ x y, ∃ m, Median G.d s x y m ∧ ∀ z, Median G.d s x y z → z = m

def reroot (s : V) (hs : G.IsMedico s) : Rooted V :=
  { G with o := s, medico := hs }

/-! Opposite diagonals of a metric rectangle have the same rooted meet.
    No convexity assumption on arbitrary intervals is made. -/
theorem opposite_diagonals {a b c d : V}
    (hc : G.d a c + G.d c b = G.d a b)
    (hd : G.d a d + G.d d b = G.d a b)
    (ha : G.d c a + G.d a d = G.d c d)
    (hb : G.d c b + G.d b d = G.d c d) :
    G.meet a b = G.meet c d := by
  apply G.below_antisymm
  · apply G.meet_glb.mpr
    exact ⟨G.interval_above_meet (G.meet_med a b) hc,G.interval_above_meet (G.meet_med a b) hd⟩
  · apply G.meet_glb.mpr
    exact ⟨G.interval_above_meet (G.meet_med c d) ha,G.interval_above_meet (G.meet_med c d) hb⟩

theorem rectangle_balance {s a b c d : V} (hs : G.IsMedico s)
    (hc : G.d a c + G.d c b = G.d a b)
    (hd : G.d a d + G.d d b = G.d a b)
    (ha : G.d c a + G.d a d = G.d c d)
    (hb : G.d c b + G.d b d = G.d c d)
    (he : G.d a b = G.d c d) :
    G.d s a + G.d s b = G.d s c + G.d s d := by
  let S := G.reroot s hs
  have eq := S.opposite_diagonals (a:=a) (b:=b) (c:=c) (d:=d) hc hd ha hb
  have r1 := S.meet_rank a b
  have r2 := S.meet_rank c d
  rw [eq] at r1
  change G.d a b + 2 * S.h (S.meet c d) = G.d s a + G.d s b at r1
  change G.d c d + 2 * S.h (S.meet c d) = G.d s c + G.d s d at r2
  omega

/-! An interval projection is a meet-homomorphism. -/
noncomputable def proj (s x : V) : V := G.meet s x

theorem proj_below (s x : V) : G.Below (G.proj s x) s := G.meet_left s x

theorem proj_below_self (s x : V) : G.Below (G.proj s x) x := G.meet_right s x

theorem proj_fixed {s x : V} (hx : G.Below x s) : G.proj s x = x := by
  unfold proj; rw [G.meet_comm s x, G.meet_eq_left hx]

theorem proj_idem (s x : V) : G.proj s (G.proj s x) = G.proj s x := G.proj_fixed (G.proj_below s x)

theorem proj_mono {s x y : V} (hxy : G.Below x y) : G.Below (G.proj s x) (G.proj s y) := by
  unfold proj; rw [G.meet_comm s x, G.meet_comm s y]; exact G.meet_mono hxy

theorem proj_meet (s x y : V) : G.proj s (G.meet x y) = G.meet (G.proj s x) (G.proj s y) := by
  apply G.below_antisymm
  · apply G.meet_glb.mpr
    have l := G.meet_left s (G.meet x y)
    have r := G.meet_right s (G.meet x y)
    exact ⟨G.meet_glb.mpr ⟨l,G.below_trans r (G.meet_left x y)⟩,
      G.meet_glb.mpr ⟨l,G.below_trans r (G.meet_right x y)⟩⟩
  · apply G.meet_glb.mpr
    have l := G.meet_left (G.proj s x) (G.proj s y)
    have r := G.meet_right (G.proj s x) (G.proj s y)
    exact ⟨G.below_trans l (G.proj_below s x),G.meet_glb.mpr
      ⟨G.below_trans l (G.proj_below_self s x),G.below_trans r (G.proj_below_self s y)⟩⟩

theorem proj_lipschitz (s x y : V) : G.d (G.proj s x) (G.proj s y) ≤ G.d x y := by
  have gx := G.principal_gate (G.meet_med x s)
  have gy := G.principal_gate (G.meet_med y s)
  rw [G.meet_comm x s] at gx
  rw [G.meet_comm y s] at gy
  have ax := gx.2 _ (G.proj_below s y)
  have ay := gy.2 _ (G.proj_below s x)
  have tx := G.tri x y (G.proj s y)
  have ty := G.tri y x (G.proj s x)
  have h1 := G.symm (G.proj s x) (G.proj s y)
  have h2 := G.symm x y
  change G.d x (G.proj s x) + G.d (G.proj s x) (G.proj s y) = G.d x (G.proj s y) at ax
  change G.d y (G.proj s y) + G.d (G.proj s y) (G.proj s x) = G.d y (G.proj s x) at ay
  unfold proj at *
  omega

theorem meet_nested {x y z : V} (hxy : G.Below x y) : G.meet x (G.meet y z) = G.meet x z := by
  rw [← G.meet_assoc, G.meet_eq_left hxy]

/-! The essential edge rectangle: when the meet of an upward edge with z
    is itself an edge, every medico orients the two edges consistently. -/
theorem meet_edge_balance {s x y z : V} (hs : G.IsMedico s)
    (hxy : G.Below x y) (e : G.d x y = 1)
    (hn : G.meet x z ≠ G.meet y z) :
    G.d s x + G.d s (G.meet y z) = G.d s y + G.d s (G.meet x z) := by
  let a := G.meet x z
  let b := G.meet y z
  have hab : G.Below a b := G.meet_mono hxy
  have hda : G.Below a x := G.meet_left x z
  have hdb : G.Below b y := G.meet_left y z
  have hay := G.below_trans hda hxy
  have eab : G.d a b = 1 := by
    have le := G.meet_edge_dist (z:=z) hxy e
    have nz : G.d a b ≠ 0 := fun h => hn (G.zero a b h)
    change G.d a b ≤ 1 at le
    omega
  have hmeet : G.meet x b = a := G.meet_nested hxy
  have r := G.meet_rank x b
  rw [hmeet] at r
  have sxa := G.symm x a
  have sya := G.symm y a
  have syb := G.symm y b
  have syx := G.symm y x
  have sab := G.symm a b
  unfold Below at hxy hab hda hdb hay
  have q1 : G.d x y + G.d y b = G.d x b := by omega
  have q2 : G.d x a + G.d a b = G.d x b := by omega
  have q3 : G.d y x + G.d x a = G.d y a := by omega
  have q4 : G.d y b + G.d b a = G.d y a := by omega
  have q5 : G.d x b = G.d y a := by omega
  exact G.rectangle_balance hs q1 q2 q3 q4 q5

/-! The rectangle identity expressed in projected heights. -/
theorem meet_edge_proj_change {s x y z : V} (hs : G.IsMedico s)
    (hxy : G.Below x y) (e : G.d x y = 1)
    (hn : G.meet x z ≠ G.meet y z) :
    G.h (G.proj s y) + G.h (G.proj s (G.meet x z)) =
      G.h (G.proj s x) + G.h (G.proj s (G.meet y z)) := by
  have bal := G.meet_edge_balance hs hxy e hn
  have r1 := G.meet_rank s x
  have r2 := G.meet_rank s y
  have r3 := G.meet_rank s (G.meet x z)
  have r4 := G.meet_rank s (G.meet y z)
  have hab := G.meet_mono (z:=z) hxy
  have le := G.meet_edge_dist (z:=z) hxy e
  have nz : G.d (G.meet x z) (G.meet y z) ≠ 0 := fun h => hn (G.zero _ _ h)
  unfold proj
  unfold Below at hxy hab
  omega

/-! The residual distance after removing the interval-projection factor. -/
noncomputable def residual (s x y : V) : Nat := G.d x y - G.d (G.proj s x) (G.proj s y)
noncomputable def k (s x : V) : Nat := G.h x - G.h (G.proj s x)

theorem residual_decomp (s x y : V) :
    G.d x y = G.d (G.proj s x) (G.proj s y) + G.residual s x y := by
  have l := G.proj_lipschitz s x y
  unfold residual
  omega

theorem residual_symm (s x y : V) : G.residual s x y = G.residual s y x := by
  unfold residual; rw [G.symm x y, G.symm (G.proj s x) (G.proj s y)]

theorem residual_self (s x : V) : G.residual s x x = 0 := by unfold residual; rw [G.self,G.self]

theorem k_mono {s x y : V} (hxy : G.Below x y) : G.k s x ≤ G.k s y := by
  have h := G.proj_mono (s:=s) hxy
  have lip := G.proj_lipschitz s x y
  have hx := G.proj_below_self s x
  have hy := G.proj_below_self s y
  unfold Below at hxy h hx hy
  unfold k
  omega

theorem residual_rank (s x y : V) :
    G.residual s x y + 2 * G.k s (G.meet x y) = G.k s x + G.k s y := by
  have r1 := G.meet_rank x y
  have r2 := G.meet_rank (G.proj s x) (G.proj s y)
  rw [← G.proj_meet] at r2
  have dd := G.residual_decomp s x y
  have hx := G.proj_below_self s x
  have hy := G.proj_below_self s y
  have hm := G.proj_below_self s (G.meet x y)
  unfold Below at hx hy hm
  unfold k
  omega

theorem residual_comparable {s x y : V} (hxy : G.Below x y) :
    G.residual s x y + G.k s x = G.k s y := by
  have r := G.residual_rank s x y
  rw [G.meet_eq_left hxy] at r
  omega

theorem residual_to_meet (s x y : V) :
    G.residual s x (G.meet x y) + G.residual s (G.meet x y) y = G.residual s x y := by
  have a := G.residual_comparable (s:=s) (G.meet_left x y)
  have b := G.residual_comparable (s:=s) (G.meet_right x y)
  have r := G.residual_rank s x y
  rw [G.residual_symm s (G.meet x y) x] at a
  omega

theorem residual_base (s x : V) : G.residual s G.o x = G.k s x := by
  have r := G.residual_comparable (s:=s) (G.bottom_below x)
  have hp := G.proj_fixed (G.bottom_below s)
  have e : G.k s G.o = 0 := by unfold k; rw [hp]; omega
  omega

theorem residual_root (s x : V) : G.residual s s x = G.k s x := by
  have r := G.meet_rank s x
  have h := G.proj_below s x
  have hs := G.proj_fixed (G.below_refl s)
  have hx := G.proj_below_self s x
  have sy := G.symm s (G.proj s x)
  change G.d s x + 2 * G.h (G.proj s x) = G.h s + G.h x at r
  unfold Below at h hx
  unfold residual k
  rw [hs]
  omega

/-! Edges with nontrivial projection have zero residual and preserve every
    residual distance.  The meet map is a local contraction for the residual. -/
theorem residual_edge {s x y z : V} (hs : G.IsMedico s)
    (hxy : G.Below x y) (e : G.d x y = 1) :
    G.residual s x z ≤ G.residual s x y + G.residual s y z ∧
    G.residual s y z ≤ G.residual s x y + G.residual s x z ∧
    G.residual s (G.meet x z) (G.meet y z) ≤ G.residual s x y := by
  have pp := G.proj_mono (s:=s) hxy
  have pl := G.proj_lipschitz s x y
  have mm := G.meet_mono (z:=z) hxy
  have ml := G.meet_edge_dist (z:=z) hxy e
  have pmm := G.proj_mono (s:=s) mm
  have pml := G.proj_lipschitz s (G.meet x z) (G.meet y z)
  have dxy := G.residual_decomp s x y
  have dm := G.residual_decomp s (G.meet x z) (G.meet y z)
  by_cases hp : G.proj s x = G.proj s y
  · rw [hp,G.self] at dxy
    have dxz := G.residual_decomp s x z
    have dyz := G.residual_decomp s y z
    rw [hp] at dxz
    have t1 := G.tri x y z
    have t2 := G.tri y x z
    have se := G.symm x y
    omega
  · have pn : G.d (G.proj s x) (G.proj s y) ≠ 0 := fun h => hp (G.zero _ _ h)
    have pe : G.d (G.proj s x) (G.proj s y) = 1 := by omega
    have ke : G.k s x = G.k s y := by
      have r := G.residual_comparable (s:=s) hxy
      omega
    by_cases hm : G.meet x z = G.meet y z
    · have r1 := G.residual_rank s x z
      have r2 := G.residual_rank s y z
      rw [hm] at r1
      have rm : G.residual s (G.meet x z) (G.meet y z) = 0 := by rw [hm, G.residual_self]
      omega
    · have mn : G.d (G.meet x z) (G.meet y z) ≠ 0 := fun h => hm (G.zero _ _ h)
      have me : G.d (G.meet x z) (G.meet y z) = 1 := by omega
      have balance := G.meet_edge_proj_change hs hxy e hm
      have km : G.k s (G.meet x z) = G.k s (G.meet y z) := by
        have hx := G.proj_below_self s (G.meet x z)
        have hy := G.proj_below_self s (G.meet y z)
        unfold Below at pp mm hx hy
        unfold k
        omega
      have r1 := G.residual_rank s x z
      have r2 := G.residual_rank s y z
      have r3 := G.residual_comparable (s:=s) mm
      omega

/-! Extend the local inequalities along comparable geodesics. -/
theorem residual_comparable_triangle {s x y : V} (hs : G.IsMedico s) (hxy : G.Below x y) (z : V) :
    G.residual s x z ≤ G.residual s x y + G.residual s y z ∧
    G.residual s y z ≤ G.residual s x y + G.residual s x z := by
  let n := G.d x y
  have hn : G.d x y ≤ n := Nat.le_refl _
  clear_value n
  induction n generalizing y with
  | zero =>
    have he := G.zero x y (by omega)
    subst y
    omega
  | succ n ih =>
    by_cases he : x = y
    · subst y; omega
    · obtain ⟨p,hpb,hxp⟩ := G.segment x y he
      have tx := G.tri G.o x p
      have ty := G.tri G.o p y
      have hxp' : G.Below x p := by unfold Below h at *; omega
      have hpy' : G.Below p y := by unfold Below h at *; omega
      have old := ih hxp' (by omega)
      have ed := G.residual_edge hs hpy' hpb (z:=z)
      have a := G.residual_comparable (s:=s) hxp'
      have b := G.residual_comparable (s:=s) hpy'
      have c := G.residual_comparable (s:=s) hxy
      omega

theorem residual_triangle {s : V} (hs : G.IsMedico s) (x y z : V) :
    G.residual s x z ≤ G.residual s x y + G.residual s y z := by
  let m := G.meet x y
  have a := (G.residual_comparable_triangle hs (G.meet_left x y) z).2
  have b := (G.residual_comparable_triangle hs (G.meet_right x y) z).1
  have c := G.residual_to_meet s x y
  rw [G.residual_symm s m x] at a
  change G.residual s x z ≤ G.residual s x m + G.residual s m z at a
  change G.residual s m z ≤ G.residual s m y + G.residual s y z at b
  change G.residual s x m + G.residual s m y = G.residual s x y at c
  omega

theorem residual_comparable_contract {s x y : V} (hs : G.IsMedico s) (hxy : G.Below x y) (z : V) :
    G.residual s (G.meet x z) (G.meet y z) ≤ G.residual s x y := by
  let n := G.d x y
  have hn : G.d x y ≤ n := Nat.le_refl _
  clear_value n
  induction n generalizing y with
  | zero =>
    have he := G.zero x y (by omega)
    subst y
    rw [G.residual_self,G.residual_self] <;> omega
  | succ n ih =>
    by_cases he : x = y
    · subst y; rw [G.residual_self,G.residual_self] <;> omega
    · obtain ⟨p,hpb,hxp⟩ := G.segment x y he
      have tx := G.tri G.o x p
      have ty := G.tri G.o p y
      have hxp' : G.Below x p := by unfold Below h at *; omega
      have hpy' : G.Below p y := by unfold Below h at *; omega
      have old := ih hxp' (by omega)
      have ed := (G.residual_edge hs hpy' hpb (z:=z)).2.2
      have tr := G.residual_triangle hs (G.meet x z) (G.meet p z) (G.meet y z)
      have a := G.residual_comparable (s:=s) hxp'
      have b := G.residual_comparable (s:=s) hpy'
      have c := G.residual_comparable (s:=s) hxy
      omega

theorem residual_meet_contract {s : V} (hs : G.IsMedico s) (x y z : V) :
    G.residual s (G.meet x z) (G.meet y z) ≤ G.residual s x y := by
  let m := G.meet x y
  have a := G.residual_comparable_contract hs (G.meet_left x y) z
  have b := G.residual_comparable_contract hs (G.meet_right x y) z
  have c := G.residual_to_meet s x y
  have t := G.residual_triangle hs (G.meet x z) (G.meet m z) (G.meet y z)
  rw [G.residual_symm s (G.meet m z) (G.meet x z),G.residual_symm s m x] at a
  change G.residual s (G.meet x z) (G.meet m z) ≤ G.residual s x m at a
  change G.residual s (G.meet m z) (G.meet y z) ≤ G.residual s m y at b
  change G.residual s x m + G.residual s m y = G.residual s x y at c
  omega

/-! Any actual median projects to medians of both summand pseudometrics. -/
theorem median_split {s a x y w : V} (hs : G.IsMedico s) (hm : Median G.d a x y w) :
    Median G.d (G.proj s a) (G.proj s x) (G.proj s y) (G.proj s w) ∧
    Median (G.residual s) a x y w := by
  have d1 := G.residual_decomp s a w
  have d2 := G.residual_decomp s w x
  have d3 := G.residual_decomp s a x
  have d4 := G.residual_decomp s w y
  have d5 := G.residual_decomp s a y
  have d6 := G.residual_decomp s x w
  have d7 := G.residual_decomp s x y
  have p1 := G.tri (G.proj s a) (G.proj s w) (G.proj s x)
  have p2 := G.tri (G.proj s a) (G.proj s w) (G.proj s y)
  have p3 := G.tri (G.proj s x) (G.proj s w) (G.proj s y)
  have q1 := G.residual_triangle hs a w x
  have q2 := G.residual_triangle hs a w y
  have q3 := G.residual_triangle hs x w y
  rcases hm with ⟨h1,h2,h3⟩
  refine ⟨⟨by omega,by omega,by omega⟩,⟨by omega,by omega,by omega⟩⟩

theorem median_combine {s a x y w : V}
    (hp : Median G.d (G.proj s a) (G.proj s x) (G.proj s y) (G.proj s w))
    (hq : Median (G.residual s) a x y w) : Median G.d a x y w := by
  have d1 := G.residual_decomp s a w
  have d2 := G.residual_decomp s w x
  have d3 := G.residual_decomp s a x
  have d4 := G.residual_decomp s w y
  have d5 := G.residual_decomp s a y
  have d6 := G.residual_decomp s x w
  have d7 := G.residual_decomp s x y
  rcases hp with ⟨p1,p2,p3⟩
  rcases hq with ⟨q1,q2,q3⟩
  exact ⟨by omega,by omega,by omega⟩

theorem residual_zero_subst {s x y : V} (hs : G.IsMedico s) (h : G.residual s x y = 0) (z : V) :
    G.residual s x z = G.residual s y z := by
  have t1 := G.residual_triangle hs x y z
  have t2 := G.residual_triangle hs y x z
  have sym := G.residual_symm s y x
  omega

theorem residual_proj_zero (s x : V) : G.residual s G.o (G.proj s x) = 0 := by
  rw [G.residual_base]
  unfold k
  rw [G.proj_idem]
  omega

/-! Unique median of the residual metric up to residual distance zero. -/
theorem residual_median_unique {s x y w : V} (hs : G.IsMedico s)
    (hm : Median (G.residual s) G.o x y w) : G.residual s w (G.meet x y) = 0 := by
  have r1 := G.residual_rank s w x
  have r2 := G.residual_rank s w y
  have r3 := G.residual_rank s x y
  have r4 := G.residual_rank s w (G.meet x y)
  have t1 := G.residual_base s w
  have t2 := G.residual_base s x
  have t3 := G.residual_base s y
  have s1 := G.residual_symm s x w
  rcases hm with ⟨h1,h2,h3⟩
  have hmx : G.k s (G.meet w x) = G.k s w := by omega
  have hmy : G.k s (G.meet w y) = G.k s w := by omega
  have hxy : G.k s (G.meet x y) = G.k s w := by omega
  have e1 : G.residual s w (G.meet w x) = 0 := by
    have a := G.residual_comparable (s:=s) (G.meet_left w x)
    rw [G.residual_symm s (G.meet w x) w] at a
    omega
  have e2 : G.residual s w (G.meet w y) = 0 := by
    have a := G.residual_comparable (s:=s) (G.meet_left w y)
    rw [G.residual_symm s (G.meet w y) w] at a
    omega
  have ct := G.residual_meet_contract hs w (G.meet w y) x
  rw [G.meet_assoc, G.meet_comm y x] at ct
  have tr := G.residual_triangle hs w (G.meet w x) (G.meet w (G.meet x y))
  have he : G.residual s w (G.meet w (G.meet x y)) = 0 := by omega
  have a := G.residual_comparable (s:=s) (G.meet_left w (G.meet x y))
  rw [G.residual_symm s (G.meet w (G.meet x y)) w] at a
  omega

/-! The projection of a third medico has the same median test as that
    medico on every triple wholly in the principal interval. -/
theorem proj_gate (s t z : V) (hz : G.Below z s) :
    G.d t (G.proj s t) + G.d (G.proj s t) z = G.d t z := by
  have g := (G.principal_gate (G.meet_med t s)).2 z hz
  rw [G.meet_comm t s] at g
  exact g

theorem projected_median_iff {s t x y w : V}
    (hx : G.Below x s) (hy : G.Below y s) (hw : G.Below w s) :
    Median G.d (G.proj s t) x y w ↔ Median G.d t x y w := by
  have a := G.proj_gate s t x hx
  have b := G.proj_gate s t y hy
  have c := G.proj_gate s t w hw
  constructor <;> intro hm <;> rcases hm with ⟨h1,h2,h3⟩ <;> exact ⟨by omega,by omega,h3⟩

/-! In the interval from o to s, medians rooted at its endpoints are the
    lower and upper corners of a metric rectangle. -/
theorem lower_upper_rectangle {s x y u v : V} (hx : G.Below x s) (hy : G.Below y s)
    (hu : Median G.d G.o x y u) (hv : Median G.d s x y v) :
    G.d u x + G.d x v = G.d u v ∧ G.d u y + G.d y v = G.d u v ∧
    G.d x u + G.d u y = G.d x y ∧ G.d x v + G.d v y = G.d x y := by
  have xv := hv.1
  have yv := hv.2.1
  have sx := G.symm s x
  have sy := G.symm s y
  have sv := G.symm s v
  have vx := G.symm v x
  have vy := G.symm v y
  have tx := G.tri G.o x v
  have ty := G.tri G.o y v
  have ts := G.tri G.o v s
  have xvb : G.Below x v := by unfold Below h at *; omega
  have yvb : G.Below y v := by unfold Below h at *; omega
  have uv := G.below_trans hu.1 xvb
  have ux := hu.1
  have uy := hu.2.1
  unfold Below at hx hy xvb yvb uv ux uy
  unfold h at *
  exact ⟨by omega,by omega,hu.2.2,hv.2.2⟩

/-! MAIN THEOREM: the median of three medico vertices is medico, for all
    connected natural graph metrics, without finiteness or K2,3 restrictions. -/
theorem medico_meet {s t : V} (hs : G.IsMedico s) (ht : G.IsMedico t) :
    G.IsMedico (G.proj s t) := by
  let S := G.reroot s hs
  let T := G.reroot t ht
  intro x y
  let u := G.meet x y
  let v := S.meet x y
  let w := T.meet u v
  let m := G.proj s t
  have hu : Median G.d G.o x y u := G.meet_med x y
  have hv : Median G.d s x y v := S.meet_med x y
  have hw : Median G.d t u v w := T.meet_med u v
  have hpu := G.median_split hs hu
  have hpv := G.median_split hs hv
  have hpw := G.median_split hs hw
  have po := G.proj_fixed (G.bottom_below s)
  have ps := G.proj_fixed (G.below_refl s)
  have pm := G.proj_idem s t
  rw [po] at hpu
  rw [ps] at hpv
  have hz : G.residual s u v = 0 := by
    have h := hpv.2
    have a := G.residual_root s v
    have b := G.residual_root s x
    have c := G.residual_root s y
    have a' := G.residual_base s v
    have b' := G.residual_base s x
    have c' := G.residual_base s y
    have h' : Median (G.residual s) G.o x y v := by
      exact ⟨by have := h.1; omega,by have := h.2.1; omega,h.2.2⟩
    have eq := G.residual_median_unique hs h'
    rw [G.residual_symm s v u] at eq
    exact eq
  have hwu : G.residual s w u = 0 := by
    have h := hpw.2.2.2
    have hsym := G.residual_symm s w u
    omega
  have hm0 := G.residual_proj_zero s t
  have rect := G.lower_upper_rectangle (G.proj_below s x) (G.proj_below s y) hpu.1 hpv.1
  have s1 := G.symm (G.proj s x) (G.proj s u)
  have s2 := G.symm (G.proj s y) (G.proj s v)
  have s3 := G.symm (G.proj s y) (G.proj s u)
  have s4 := G.symm (G.proj s v) (G.proj s y)
  have s5 := G.symm (G.proj s v) (G.proj s x)
  have a1 := rect.2.2.1
  have a2 := rect.2.2.2
  have b1 := rect.1
  have b2 := rect.2.1
  have e1 : G.d (G.proj s x) (G.proj s v) + G.d (G.proj s v) (G.proj s y) = G.d (G.proj s x) (G.proj s y) := a2
  have e2 : G.d (G.proj s x) (G.proj s u) + G.d (G.proj s u) (G.proj s y) = G.d (G.proj s x) (G.proj s y) := a1
  have tt := T.opposite_diagonals (a:=G.proj s u) (b:=G.proj s v) (c:=G.proj s x) (d:=G.proj s y) b1 b2 e2 e1
  have wtp := (G.projected_median_iff (G.proj_below s u) (G.proj_below s v) (G.proj_below s w)).mp hpw.1
  have eqw : G.proj s w = T.meet (G.proj s u) (G.proj s v) := T.unique wtp (T.meet_med _ _)
  rw [tt] at eqw
  have wtx : Median G.d t (G.proj s x) (G.proj s y) (G.proj s w) := by
    rw [eqw]; exact T.meet_med _ _
  have wpx := (G.projected_median_iff (G.proj_below s x) (G.proj_below s y) (G.proj_below s w)).mpr wtx
  have wmres : Median (G.residual s) m x y w := by
    have h0 := G.residual_zero_subst hs hm0 w
    have hx0 := G.residual_zero_subst hs hm0 x
    have hy0 := G.residual_zero_subst hs hm0 y
    have h1 := G.residual_zero_subst hs hwu G.o
    have h2 := G.residual_zero_subst hs hwu x
    have h3 := G.residual_zero_subst hs hwu y
    have s1 := G.residual_symm s w G.o
    have s2 := G.residual_symm s u G.o
    have s3 := G.residual_symm s x w
    have s4 := G.residual_symm s x u
    have h := hpu.2
    change G.residual s G.o w = G.residual s m w at h0
    change G.residual s G.o x = G.residual s m x at hx0
    change G.residual s G.o y = G.residual s m y at hy0
    exact ⟨by have := h.1; omega,by have := h.2.1; omega,by have := h.2.2; omega⟩
  have wmproj : Median G.d (G.proj s m) (G.proj s x) (G.proj s y) (G.proj s w) := by
    change Median G.d (G.proj s (G.proj s t)) (G.proj s x) (G.proj s y) (G.proj s w)
    rw [pm]; exact wpx
  have hmed := G.median_combine wmproj wmres
  refine ⟨w,hmed,?_⟩
  intro z hzmed
  change Median G.d m x y z at hzmed
  have split := G.median_split hs hzmed
  have zp : Median G.d (G.proj s t) (G.proj s x) (G.proj s y) (G.proj s z) := by
    have h := split.1
    change Median G.d (G.proj s (G.proj s t)) (G.proj s x) (G.proj s y) (G.proj s z) at h
    rw [pm] at h; exact h
  have zt := (G.projected_median_iff (G.proj_below s x) (G.proj_below s y) (G.proj_below s z)).mp zp
  have eqp := T.unique zt wtx
  have zres : Median (G.residual s) G.o x y z := by
    have h := split.2
    change Median (G.residual s) m x y z at h
    have h0 := G.residual_zero_subst hs hm0 z
    have hx0 := G.residual_zero_subst hs hm0 x
    have hy0 := G.residual_zero_subst hs hm0 y
    change G.residual s G.o z = G.residual s m z at h0
    change G.residual s G.o x = G.residual s m x at hx0
    change G.residual s G.o y = G.residual s m y at hy0
    exact ⟨by have := h.1; omega,by have := h.2.1; omega,h.2.2⟩
  have zu := G.residual_median_unique hs zres
  change G.residual s z u = 0 at zu
  have zw := G.residual_triangle hs z u w
  have uw := G.residual_symm s u w
  have dd := G.residual_decomp s z w
  change G.proj s z = G.proj s w at eqp
  rw [eqp,G.self] at dd
  exact G.zero z w (by omega)

end Rooted
#print axioms Rooted.opposite_diagonals
#print axioms Rooted.rectangle_balance
#print axioms Rooted.meet_edge_balance
#print axioms Rooted.residual_rank
#print axioms Rooted.residual_triangle
#print axioms Rooted.residual_meet_contract
#print axioms Rooted.residual_median_unique
#print axioms Rooted.medico_meet
end RootedMeet54
