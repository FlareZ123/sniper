import Std

namespace Agent27DirectFactor
private def Mono (D : Nat → Nat) : Prop := ∀ {a b : Nat}, a ≤ b → D a ≤ D b

/-- The nondecreasing defect envelope transports any local rank bound through
    a conjugation orbit.  r: ambient rank, d: orbit stabilizer rank,
    s: full centralizer rank, v: local hom-count valuation. -/
theorem orbit_budget (D : Nat → Nat) (hD : Mono D)
    (r d s v : Nat) (hds : d ≤ s) (hsr : s ≤ r)
    (hv : s ≤ v + D s) : r ≤ (r - d + v) + D r := by
  have h := hD hsr
  omega

/-- A natural-valued target exponent is bounded by the orbit contribution. -/
theorem orbit_exponent (D : Nat → Nat) (hD : Mono D)
    (r d s v : Nat) (hds : d ≤ s) (hsr : s ≤ r)
    (hv : s ≤ v + D s) : r - D r ≤ r - d + v := by
  have h := orbit_budget D hD r d s v hds hsr hv
  omega

/-- A single orbit term has the transported divisibility. The representation
    as p^(r-d) times a hom count is supplied by the finite-group orbit proof. -/
theorem orbit_divisibility (p : Nat) (D : Nat → Nat) (hD : Mono D)
    (r d s : Nat) (hds : d ≤ s) (hsr : s ≤ r)
    (n : Nat) (hn : p ^ (s - D s) ∣ n) :
    p ^ (r - D r) ∣ p ^ (r - d) * n := by
  have hv : s ≤ (s - D s) + D s := by omega
  have he := orbit_exponent D hD r d s (s - D s) hds hsr hv
  obtain ⟨k, hk⟩ := hn
  have hpow : p ^ (r - D r) ∣ p ^ (r - d + (s - D s)) := by
    refine ⟨p ^ ((r - d + (s - D s)) - (r - D r)), ?_⟩
    rw [← Nat.pow_add]
    congr 1
    omega
  rw [hk, ← Nat.mul_assoc, ← Nat.pow_add]
  exact Nat.dvd_mul_right_of_dvd hpow k

/-- All orbit contributions sum to a multiple of the transported divisor. -/
theorem list_sum_divisibility (m : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, m ∣ x) : m ∣ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons]
    apply Nat.dvd_add (h x (by simp))
    apply ih
    intro y hy
    exact h y (by simp [hy])

/-- Exact defect of the nonsplit (1,1,2) profile. -/
def nonsplitDefect (r : Nat) : Nat := r / 27 - 3

theorem nonsplit_monotone : Mono nonsplitDefect := by
  intro a b hab
  unfold nonsplitDefect
  have h : a / 27 ≤ b / 27 := Nat.div_le_div_right hab
  omega

/-- Equivalent to min(r,r-floor(r/27)+3) without signed subtraction. -/
theorem nonsplit_formula (r : Nat) :
    r - nonsplitDefect r = min r (r - r / 27 + 3) := by
  unfold nonsplitDefect
  have h : r / 27 ≤ r := Nat.div_le_self _ _
  omega

theorem nonsplit_orbit_divisibility (r d s n : Nat)
    (hds : d ≤ s) (hsr : s ≤ r)
    (hn : 3 ^ (min s (s - s / 27 + 3)) ∣ n) :
    3 ^ (min r (r - r / 27 + 3)) ∣ 3 ^ (r - d) * n := by
  rw [← nonsplit_formula s] at hn
  rw [← nonsplit_formula r]
  exact orbit_divisibility 3 nonsplitDefect nonsplit_monotone r d s hds hsr n hn

theorem first_saving (r : Nat) : r - nonsplitDefect r < r ↔ 108 ≤ r := by
  unfold nonsplitDefect
  have h : r / 27 ≤ r := Nat.div_le_self _ _
  omega

#print axioms orbit_budget
#print axioms orbit_exponent
#print axioms orbit_divisibility
#print axioms list_sum_divisibility
#print axioms nonsplit_monotone
#print axioms nonsplit_formula
#print axioms nonsplit_orbit_divisibility
#print axioms first_saving

end Agent27DirectFactor

namespace Agent27DirectFactor

/-- Minimal algebraic language for the direct-product counting bijection.
    No finiteness assumptions are needed for this part. -/
structure Mon (X : Type) where
  one : X
  mul : X → X → X
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  one_mul : ∀ a, mul one a = a
  mul_one : ∀ a, mul a one = a

def prodMon {A B : Type} (M : Mon A) (N : Mon B) : Mon (A × B) where
  one := (M.one,N.one)
  mul := fun a b => (M.mul a.1 b.1,N.mul a.2 b.2)
  assoc := by intros; simp [M.assoc,N.assoc]
  one_mul := by intro a; cases a; simp [M.one_mul,N.one_mul]
  mul_one := by intro a; cases a; simp [M.mul_one,N.mul_one]

structure Hom {A B : Type} (M : Mon A) (N : Mon B) where
  f : A → B
  map_one : f M.one = N.one
  map_mul : ∀ a b, f (M.mul a b) = N.mul (f a) (f b)

/-- Commuting images, i.e. the first map takes values in the centralizer of
    the second map's image. -/
def CommImages {A B H : Type} {M : Mon A} {N : Mon B} {T : Mon H}
    (f : Hom M T) (g : Hom N T) : Prop :=
  ∀ a b, T.mul (f.f a) (g.f b) = T.mul (g.f b) (f.f a)

def restrictLeft {A B H : Type} {M : Mon A} {N : Mon B} {T : Mon H}
    (h : Hom (prodMon M N) T) : Hom M T where
  f := fun a => h.f (a,N.one)
  map_one := h.map_one
  map_mul := by
    intro a b
    have e := h.map_mul (a,N.one) (b,N.one)
    simpa [prodMon,N.one_mul] using e

def restrictRight {A B H : Type} {M : Mon A} {N : Mon B} {T : Mon H}
    (h : Hom (prodMon M N) T) : Hom N T where
  f := fun b => h.f (M.one,b)
  map_one := h.map_one
  map_mul := by
    intro a b
    have e := h.map_mul (M.one,a) (M.one,b)
    simpa [prodMon,M.one_mul] using e

theorem restrictions_commute {A B H : Type} {M : Mon A} {N : Mon B} {T : Mon H}
    (h : Hom (prodMon M N) T) : CommImages (restrictLeft h) (restrictRight h) := by
  intro a b
  have e1 := h.map_mul (a,N.one) (M.one,b)
  have e2 := h.map_mul (M.one,b) (a,N.one)
  simp [prodMon,M.one_mul,M.mul_one,N.one_mul,N.mul_one] at e1 e2
  exact e1.symm.trans e2

def combine {A B H : Type} {M : Mon A} {N : Mon B} {T : Mon H}
    (f : Hom M T) (g : Hom N T) (hc : CommImages f g) : Hom (prodMon M N) T where
  f := fun x => T.mul (f.f x.1) (g.f x.2)
  map_one := by simp [prodMon,f.map_one,g.map_one,T.one_mul]
  map_mul := by
    intro a b
    simp only [prodMon,f.map_mul,g.map_mul]
    rw [T.assoc (f.f a.1) (f.f b.1),
      ← T.assoc (f.f b.1) (g.f a.2), hc b.1 a.2,
      T.assoc (g.f a.2) (f.f b.1),
      ← T.assoc (f.f a.1) (g.f a.2)]

theorem combine_restrictions {A B H : Type} {M : Mon A} {N : Mon B} {T : Mon H}
    (h : Hom (prodMon M N) T) :
    ∀ x, (combine (restrictLeft h) (restrictRight h) (restrictions_commute h)).f x = h.f x := by
  intro x
  have e := h.map_mul (x.1,N.one) (M.one,x.2)
  simpa [combine,restrictLeft,restrictRight,prodMon,M.mul_one,N.one_mul] using e.symm

theorem restrict_combine_left {A B H : Type} {M : Mon A} {N : Mon B} {T : Mon H}
    (f : Hom M T) (g : Hom N T) (hc : CommImages f g) :
    ∀ a, (restrictLeft (combine f g hc)).f a = f.f a := by
  intro a
  simp [restrictLeft,combine,g.map_one,T.mul_one]

theorem restrict_combine_right {A B H : Type} {M : Mon A} {N : Mon B} {T : Mon H}
    (f : Hom M T) (g : Hom N T) (hc : CommImages f g) :
    ∀ b, (restrictRight (combine f g hc)).f b = g.f b := by
  intro b
  simp [restrictRight,combine,f.map_one,T.one_mul]

#print axioms restrictions_commute
#print axioms combine
#print axioms combine_restrictions
#print axioms restrict_combine_left
#print axioms restrict_combine_right

end Agent27DirectFactor
