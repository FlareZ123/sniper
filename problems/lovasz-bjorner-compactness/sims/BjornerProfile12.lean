import Std

/-! Literal algebra-of-sets model for the Björner distance and union profiles.
The rank is rational-valued; all scalar proofs use only ordered-field identities.
No finite-ground-set or discrete-rank assumption is used. -/
namespace BjornerProfile12
abbrev SSet (α : Type) := α → Prop

def incl {α : Type} (x y : SSet α) : Prop := ∀ a, x a → y a
def u {α : Type} (x y : SSet α) : SSet α := fun a => x a ∨ y a
def i {α : Type} (x y : SSet α) : SSet α := fun a => x a ∧ y a

structure RankData (α : Type) where
  B : SSet α → Prop
  f : SSet α → Rat
  umem : ∀ {x y}, B x → B y → B (u x y)
  imem : ∀ {x y}, B x → B y → B (i x y)
  mono : ∀ {x y}, B x → B y → incl x y → f x ≤ f y
  submod : ∀ {x y}, B x → B y → f (u x y) + f (i x y) ≤ f x + f y

def dist {α} (D : RankData α) (x y : SSet α) : Rat := 2*D.f (u x y)-D.f x-D.f y

def prof {α} (D : RankData α) (x c : SSet α) : Rat := D.f (u x c)-D.f c

def q {α} (D : RankData α) (x y : SSet α) : Rat :=
  if D.f (u x y)-D.f x ≤ D.f (u x y)-D.f y then D.f (u x y)-D.f y else D.f (u x y)-D.f x

theorem u_comm {α} (x y : SSet α) : u x y = u y x := by
  funext a
  apply propext
  exact Or.comm

theorem u_self {α} (x : SSet α) : u x x = x := by
  funext a
  apply propext
  simp [u]

theorem u_incl_left {α} (x y : SSet α) : incl x (u x y) := fun _ h => Or.inl h

theorem u_incl_right {α} (x y : SSet α) : incl y (u x y) := fun _ h => Or.inr h

theorem dist_nonneg {α} (D : RankData α) {x y} (hx : D.B x) (hy : D.B y) :
    0 ≤ dist D x y := by
  have h1 := D.mono hx (D.umem hx hy) (u_incl_left x y)
  have h2 := D.mono hy (D.umem hx hy) (u_incl_right x y)
  unfold dist
  grind

theorem dist_symm {α} (D : RankData α) (x y : SSet α) : dist D x y = dist D y x := by
  unfold dist
  rw [u_comm x y]
  grind

theorem dist_self {α} (D : RankData α) (x : SSet α) : dist D x x = 0 := by
  unfold dist
  rw [u_self]
  grind

theorem dist_triangle {α} (D : RankData α) {x y z} (hx : D.B x) (hy : D.B y) (hz : D.B z) :
    dist D x z ≤ dist D x y+dist D y z := by
  have hxy := D.umem hx hy
  have hyz := D.umem hy hz
  have h1 := D.submod hxy hyz
  have h2 : D.f (u x z) ≤ D.f (u (u x y) (u y z)) :=
    D.mono (D.umem hx hz) (D.umem hxy hyz) (by intro a ha; rcases ha with ha|ha; exact Or.inl (Or.inl ha); exact Or.inr (Or.inr ha))
  have h3 : D.f y ≤ D.f (i (u x y) (u y z)) :=
    D.mono hy (D.imem hxy hyz) (fun _ h => ⟨Or.inr h,Or.inl h⟩)
  unfold dist
  grind

/-- The exact one-sided bound on every union-profile coordinate. -/
theorem profile_upper {α} (D : RankData α) {x y c} (hx : D.B x) (hy : D.B y) (hc : D.B c) :
    prof D x c-prof D y c ≤ D.f (u x y)-D.f y := by
  have hxy := D.umem hx hy
  have hyc := D.umem hy hc
  have h1 := D.submod hxy hyc
  have h2 : D.f (u x c) ≤ D.f (u (u x y) (u y c)) :=
    D.mono (D.umem hx hc) (D.umem hxy hyc) (by intro a ha; rcases ha with ha|ha; exact Or.inl (Or.inl ha); exact Or.inr (Or.inr ha))
  have h3 : D.f y ≤ D.f (i (u x y) (u y c)) :=
    D.mono hy (D.imem hxy hyc) (fun _ h => ⟨Or.inr h,Or.inl h⟩)
  unfold prof
  grind

/-- The two extremal signed profile differences are attained at y and x. -/
theorem profile_at_y {α} (D : RankData α) (x y : SSet α) :
    prof D x y-prof D y y = D.f (u x y)-D.f y := by
  unfold prof
  rw [u_self]
  grind

theorem profile_at_x {α} (D : RankData α) (x y : SSet α) :
    prof D y x-prof D x x = D.f (u x y)-D.f x := by
  rw [profile_at_y, u_comm y x]

/-- Union profiles agree exactly on distance-zero classes. -/
theorem zero_iff_profile {α} (D : RankData α) {x y} (hx : D.B x) (hy : D.B y) :
    dist D x y = 0 ↔ ∀ c, D.B c → prof D x c = prof D y c := by
  constructor
  · intro h c hc
    have h1 := D.mono hx (D.umem hx hy) (u_incl_left x y)
    have h2 := D.mono hy (D.umem hx hy) (u_incl_right x y)
    have h3 := profile_upper D hx hy hc
    have h4 := profile_upper D hy hx hc
    rw [u_comm y x] at h4
    unfold dist at h
    grind
  · intro h
    have h1 := h y hy
    have h2 := h x hx
    have h3 := profile_at_y D x y
    have h4 := profile_at_x D x y
    unfold dist
    grind

/-- The marginal supremum q is within factors 1 and 2 of the distance. -/
theorem q_compare {α} (D : RankData α) {x y} (hx : D.B x) (hy : D.B y) :
    q D x y ≤ dist D x y ∧ dist D x y ≤ 2*q D x y := by
  have h1 := D.mono hx (D.umem hx hy) (u_incl_left x y)
  have h2 := D.mono hy (D.umem hx hy) (u_incl_right x y)
  unfold q dist
  split
  · rename_i h
    grind
  · rename_i h
    grind

/-- Union is contractive in the exact pseudometric. -/
theorem union_contracts {α} (D : RankData α) {x y c} (hx : D.B x) (hy : D.B y) (hc : D.B c) :
    dist D (u x c) (u y c) ≤ dist D x y := by
  have he : u (u x c) (u y c) = u (u x y) c := by
    funext a
    apply propext
    unfold u
    grind
  have hxy := D.umem hx hy
  have hxc := D.umem hx hc
  have hyc := D.umem hy hc
  have h1 := D.submod hxy hxc
  have h2 := D.submod hxy hyc
  have he1 : u (u x y) (u x c) = u (u x y) c := by
    funext a; apply propext; unfold u; grind
  have he2 : u (u x y) (u y c) = u (u x y) c := by
    funext a; apply propext; unfold u; grind
  rw [he1] at h1
  rw [he2] at h2
  have h3 : D.f x ≤ D.f (i (u x y) (u x c)) :=
    D.mono hx (D.imem hxy hxc) (fun _ h => ⟨Or.inl h,Or.inl h⟩)
  have h4 : D.f y ≤ D.f (i (u x y) (u y c)) :=
    D.mono hy (D.imem hxy hyc) (fun _ h => ⟨Or.inr h,Or.inl h⟩)
  unfold dist
  rw [he]
  grind

/-- Refining a cell into independently selected subcells increases expected rank. -/
theorem split_refinement (f00 f10 f01 f11 p : Rat)
    (hp : 0 ≤ p) (hp1 : p ≤ 1) (hsub : f11+f00 ≤ f10+f01) :
    (1-p)*f00+p*f11 ≤ (1-p)*(1-p)*f00+p*(1-p)*(f10+f01)+p*p*f11 := by
  have ha : 0 ≤ p*(1-p) := Rat.mul_nonneg hp (by grind)
  have hb := Rat.mul_le_mul_of_nonneg_left hsub ha
  grind

#print axioms dist_nonneg
#print axioms dist_symm
#print axioms dist_self
#print axioms dist_triangle
#print axioms profile_upper
#print axioms profile_at_y
#print axioms profile_at_x
#print axioms zero_iff_profile
#print axioms q_compare
#print axioms union_contracts
#print axioms split_refinement
end BjornerProfile12
