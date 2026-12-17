import Std

/-! Agent143: marked-only quotient and shortcut collision transfer.
The model uses walks in an arbitrary unweighted graph, and explicit metric
certificates (least walk length and existence). No finite graph enumeration is
needed. Edges between marked vertices can be added; marked vertices can be
identified. Unmarked vertices have singleton fibres. -/
namespace MarkedQuotient143

inductive Walk {V : Type} (E : V → V → Prop) : V → V → Nat → Prop where
  | nil (x : V) : Walk E x x 0
  | cons {x y z : V} {n : Nat} : E x y → Walk E y z n → Walk E x z (n+1)

structure Metric {V : Type} (E : V → V → Prop) where
  d : V → V → Nat
  shortest : ∀ x y, Walk E x y (d x y)
  minimal : ∀ {x y n}, Walk E x y n → d x y ≤ n
  symm : ∀ x y, d x y = d y x
  zero : ∀ x, d x x = 0
  sep : ∀ {x y}, d x y = 0 → x = y
  tri : ∀ x y z, d x z ≤ d x y + d y z

structure QuotientModel {V W : Type} (E : V → V → Prop) (E' : W → W → Prop)
    (M : V → Prop) (p : V → W) where
  -- A fibre containing an unmarked vertex consists of exactly that vertex.
  fibre : ∀ {x y}, ¬ M x → p x = p y → x = y
  -- Original edges either collapse or survive.
  project : ∀ {x y}, E x y → p x = p y ∨ E' (p x) (p y)
  -- Any edge starting at an unmarked image must have an original lift.
  liftEdge : ∀ {x w}, ¬ M x → E' (p x) w → ∃ y, E x y ∧ p y = w

variable {V W : Type} {E : V → V → Prop} {E' : W → W → Prop}
variable {M : V → Prop} {p : V → W}

-- Project an old walk, allowing collapsed steps to disappear.
theorem project_walk (Q : QuotientModel E E' M p) {x y : V} {n : Nat}
    (P : Walk E x y n) : ∃ k ≤ n, Walk E' (p x) (p y) k := by
  induction P with
  | nil x => exact ⟨0, Nat.le_refl _, Walk.nil _⟩
  | @cons x y z n e _ ih =>
    obtain ⟨k, hk, wk⟩ := ih
    rcases Q.project e with he | he
    · exact ⟨k, by omega, he ▸ wk⟩
    · exact ⟨k+1, by omega, Walk.cons he wk⟩

theorem distance_nonincrease (Q : QuotientModel E E' M p)
    (A : Metric E) (B : Metric E') (x y : V) : B.d (p x) (p y) ≤ A.d x y := by
  obtain ⟨k, hk, wk⟩ := project_walk Q (A.shortest x y)
  exact Nat.le_trans (B.minimal wk) hk

-- Every safe target (an old mark image or an added auxiliary mark) has
-- no unmarked preimage. A walk to it lifts up to an old mark.
theorem first_mark_target (Q : QuotientModel E E' M p) (target : W)
    (safe : ∀ x : V, p x = target → M x)
    {n : Nat} {w : W} (P : Walk E' w target n) :
    ∀ x : V, p x = w → ∃ t : V, M t ∧ ∃ k l : Nat,
      k + l = n ∧ Walk E x t k ∧ Walk E' (p t) target l := by
  classical
  have aux : ∀ {a z : W} {j : Nat}, Walk E' a z j → z = target →
      ∀ x : V, p x = a → ∃ t : V, M t ∧ ∃ k l : Nat,
        k+l=j ∧ Walk E x t k ∧ Walk E' (p t) target l := by
    intro a z j R
    induction R with
    | nil a =>
      intro ha x hx
      have H : p x = target := hx.trans ha
      exact ⟨x,safe x H,0,0,rfl,Walk.nil _, H ▸ Walk.nil (p x)⟩
    | @cons a v z j e rest ih =>
      intro hz x hx
      by_cases h : M x
      · refine ⟨x,h,0,j+1,by omega,Walk.nil _,?_⟩
        exact hx.symm ▸ (hz ▸ Walk.cons e rest)
      · obtain ⟨y,hy,hy'⟩ := Q.liftEdge h (hx.symm ▸ e)
        obtain ⟨t,ht,k,l,hkl,L,R⟩ := ih hz y hy'
        exact ⟨t,ht,k+1,l,by omega,Walk.cons hy L,R⟩
  exact aux P rfl

theorem safe_mark_image (Q : QuotientModel E E' M p) (s : V) (hs : M s) :
    ∀ x : V, p x = p s → M x := by
  classical
  intro x H
  by_cases hx : M x
  · exact hx
  · exact False.elim (hx ((Q.fibre hx H) ▸ hs))

-- Exact min-plus identity: every old mark supplies an upper bound and one
-- old mark attains the bound. This formulation avoids any finiteness axiom.
theorem minplus_target (Q : QuotientModel E E' M p) (A : Metric E) (B : Metric E')
    (x : V) (s : W) (safe : ∀ t : V, p t = s → M t) :
    (∀ t, M t → B.d (p x) s ≤ A.d x t + B.d (p t) s) ∧
    (∃ t, M t ∧ B.d (p x) s = A.d x t + B.d (p t) s) := by
  have up : ∀ t, M t → B.d (p x) s ≤ A.d x t + B.d (p t) s := by
    intro t ht
    have H := B.tri (p x) (p t) s
    have I := distance_nonincrease Q A B x t
    omega
  refine ⟨up,?_⟩
  obtain ⟨t,ht,k,l,hkl,L,R⟩ := first_mark_target Q s safe (B.shortest (p x) s) x rfl
  have i := A.minimal L
  have j := B.minimal R
  have h := up t ht
  exact ⟨t,ht,by omega⟩

-- Equal mark differences in the old graph remain equal at all safe targets.
theorem collision_transfer_target (Q : QuotientModel E E' M p) (A : Metric E) (B : Metric E')
    {x y : V} (k : Int) (H : ∀ t, M t → (A.d x t : Int) - A.d y t = k)
    (s : W) (safe : ∀ t : V, p t = s → M t) :
    (B.d (p x) s : Int) - B.d (p y) s = k := by
  obtain ⟨ux,tx,htx,ex⟩ := minplus_target Q A B x s safe
  obtain ⟨uy,ty,hty,ey⟩ := minplus_target Q A B y s safe
  have ix := ux ty hty
  have iy := uy tx htx
  have hx := H tx htx
  have hy := H ty hty
  omega

theorem collision_transfer (Q : QuotientModel E E' M p) (A : Metric E) (B : Metric E')
    {x y : V} (k : Int) (H : ∀ t, M t → (A.d x t : Int) - A.d y t = k) :
    ∀ s, M s → (B.d (p x) (p s) : Int) - B.d (p y) (p s) = k :=
  fun s hs => collision_transfer_target Q A B k H (p s) (safe_mark_image Q s hs)

-- A distinct old collision cannot be identified by the quotient: fibres with
-- unmarked vertices are singleton, and two marked vertices never collide.
theorem collision_distinct (Q : QuotientModel E E' M p) (A : Metric E)
    {x y : V} (hne : x ≠ y) (k : Int)
    (H : ∀ t, M t → (A.d x t : Int) - A.d y t = k) : p x ≠ p y := by
  classical
  intro eq
  by_cases hx : M x
  · by_cases hy : M y
    · have h1 := H x hx
      have h2 := H y hy
      rw [A.zero x] at h1
      rw [A.zero y] at h2
      have h3 := A.symm x y
      have h0 : A.d x y = 0 := by omega
      exact hne (A.sep h0)
    · exact hne ((Q.fibre hy eq.symm).symm)
  · exact hne (Q.fibre hx eq)

-- If the image marks doubly resolve the quotient, the original marks
-- doubly resolve the original graph. The quotient's resolving property is
-- expressed in terms of all original marked representatives.
theorem resolves_lift (Q : QuotientModel E E' M p) (A : Metric E) (B : Metric E')
    (HR : ∀ u v : W, ∀ k : Int,
      (∀ s : V, M s → (B.d u (p s) : Int) - B.d v (p s) = k) → u = v) :
    ∀ x y : V, ∀ k : Int,
      (∀ s : V, M s → (A.d x s : Int) - A.d y s = k) → x = y := by
  intro x y k H
  classical
  by_cases h : x = y
  · exact h
  · exact False.elim (collision_distinct Q A h k H (HR (p x) (p y) k (collision_transfer Q A B k H)))

#print axioms project_walk
-- Added marks are legitimate proof devices, but cannot distinguish an old
-- collision unless some path to them bypasses the old marked set.
theorem resolves_lift_extended (Q : QuotientModel E E' M p) (A : Metric E) (B : Metric E')
    (M' : W → Prop) (safe : ∀ s, M' s → ∀ t : V, p t = s → M t)
    (HR : ∀ u v : W, ∀ k : Int,
      (∀ s : W, M' s → (B.d u s : Int) - B.d v s = k) → u = v) :
    ∀ x y : V, ∀ k : Int,
      (∀ s : V, M s → (A.d x s : Int) - A.d y s = k) → x = y := by
  intro x y k H
  classical
  by_cases h : x = y
  · exact h
  · have col : ∀ s : W, M' s → (B.d (p x) s : Int) - B.d (p y) s = k :=
      fun s hs => collision_transfer_target Q A B k H s (safe s hs)
    exact False.elim (collision_distinct Q A h k H (HR (p x) (p y) k col))

#print axioms first_mark_target
#print axioms minplus_target
#print axioms collision_transfer
#print axioms resolves_lift
#print axioms resolves_lift_extended
end MarkedQuotient143
