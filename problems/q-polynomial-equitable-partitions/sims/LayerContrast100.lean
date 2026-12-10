import Std

namespace LayerContrast100

/-- Multiplicities of the three nonprincipal eigenvalues in a nonzero
    Fourier block when the layer contrast belongs to degree one and every
    block has a both-coordinate vector by degree two.  In particular,
    theta-xi is forbidden: a first vector with both coordinates and its
    product by the contrast span the block by degree two. -/
def Allowed (t e x : Nat) : Prop :=
  (t = 2 ∧ e = 0 ∧ x = 0) ∨
  (t = 1 ∧ e = 1 ∧ x = 0) ∨
  (t = 0 ∧ e = 2 ∧ x = 0) ∨
  (t = 0 ∧ e = 1 ∧ x = 1)

theorem allowed_sum {t e x : Nat} (h : Allowed t e x) : t+e+x=2 := by
  unfold Allowed at h
  omega

theorem allowed_theta_one {t e x : Nat} (h : Allowed t e x)
    (ht : t=1) : e=1 ∧ x=0 := by
  unfold Allowed at h
  omega

theorem allowed_eta_one {t e x : Nat} (h : Allowed t e x)
    (he : e=1) (hx : x=0) : t=1 := by
  unfold Allowed at h
  omega

theorem allowed_xi_one {t e x : Nat} (h : Allowed t e x)
    (hx : x=1) : t=0 ∧ e=1 := by
  unfold Allowed at h
  omega

theorem allowed_xi_binary {t e x : Nat} (h : Allowed t e x) : x=0 ∨ x=1 := by
  unfold Allowed at h
  omega

theorem allowed_scalar_theta {t e x : Nat} (h : Allowed t e x)
    (he : e=0) (_hx : x=0) : t=2 := by
  unfold Allowed at h
  omega

/-- Two isolated labels theta, eta: a primitive eta-group coordinate
    forces eta's multiplicity to be constant, even at the zero theta-group
    coordinate.  The unoccupied origin never occurs in this argument. -/
theorem theta_eta_constant {A B : Type} (a0 : A) (b0 b1 : B)
    (hb : b1 ≠ b0) (T : B → Nat) (E : A → Nat)
    (hT : T b1=1)
    (h : ∀ a b, a ≠ a0 ∨ b ≠ b0 → ∃ x, Allowed (T b) (E a) x) :
    ∀ a, E a=1 := by
  intro a
  obtain ⟨x,hx⟩ := h a b1 (Or.inr hb)
  exact (allowed_theta_one hx hT).1

/-- Two isolated labels theta, xi: the primitive eta-group coordinate
    forces the deficient multiplicity to vanish everywhere. -/
theorem theta_xi_empty {A B : Type} (a0 : A) (b0 b1 : B)
    (hb : b1 ≠ b0) (T : B → Nat) (X : A → Nat)
    (hT : T b1=1)
    (h : ∀ a b, a ≠ a0 ∨ b ≠ b0 → ∃ e, Allowed (T b) e (X a)) :
    ∀ a, X a=0 := by
  intro a
  obtain ⟨e,he⟩ := h a b1 (Or.inr hb)
  exact (allowed_theta_one he hT).2

/-- Two isolated labels eta, xi: unless eta is constant or xi vanishes,
    their exceptional value sets are exactly the origin in their factors.
    Only the global zero block is excluded. -/
theorem eta_xi_origin {A B : Type} (a0 a1 : A) (b0 : B)
    (ha : a1 ≠ a0) (E : B → Nat) (X : A → Nat)
    (h : ∀ a b, a ≠ a0 ∨ b ≠ b0 → ∃ t, Allowed t (E b) (X a))
    (hE : ∃ b, E b ≠ 1) (hX : ∃ a, X a = 1) :
    X a0=1 ∧ E b0≠1 ∧ (∀ a, a≠a0 → X a=0) ∧
      (∀ b, b≠b0 → E b=1) ∧ (E b0=0 ∨ E b0=2) := by
  obtain ⟨b,hb⟩ := hE
  obtain ⟨a,haX⟩ := hX
  have hao : a=a0 := by
    classical
    by_cases hn : a=a0
    · exact hn
    · obtain ⟨t,ht⟩ := h a b (Or.inl hn)
      exact False.elim (hb (allowed_xi_one ht haX).2)
  have hbo : b=b0 := by
    classical
    by_cases hn : b=b0
    · exact hn
    · obtain ⟨t,ht⟩ := h a b (Or.inr hn)
      exact False.elim (hb (allowed_xi_one ht haX).2)
  subst a
  subst b
  have hXa : ∀ a, a≠a0 → X a=0 := by
    intro a hn
    obtain ⟨t,ht⟩ := h a b0 (Or.inl hn)
    rcases allowed_xi_binary ht with hz | ho
    · exact hz
    · exact False.elim (hb (allowed_xi_one ht ho).2)
  have hEb : ∀ b, b≠b0 → E b=1 := by
    intro b hn
    obtain ⟨t,ht⟩ := h a0 b (Or.inr hn)
    exact (allowed_xi_one ht haX).2
  obtain ⟨t,ht⟩ := h a1 b0 (Or.inl ha)
  have hx0 := hXa a1 ha
  unfold Allowed at ht
  exact ⟨haX,hb,hXa,hEb,by omega⟩

/-- A nonzero pure eta-isolating prime axis has, after reduction modulo
    its prime, the same characteristic-root multiset as the zero block.
    The latter contains theta, whose residue is different from eta.  An
    eta-scalar block cannot therefore occur there.  This lemma states the
    exact residue multiset contradiction, independently of cyclotomic theory. -/
theorem residue_axis_not_double {theta eta k : Int} (p : Int)
    (sep : theta % p ≠ eta % p)
    (same : (theta % p = eta % p ∧ k % p = eta % p) ∨
            (k % p = eta % p ∧ theta % p = eta % p)) : False := by
  rcases same with h | h
  · exact sep h.1
  · exact sep h.2

/-- In the two-label eta/xi exceptional case, the pure-prime residue test
    excludes E(b0)=2.  It leaves exactly a theta-scalar first block on the
    nonzero A axis and an eta-xi deficient block on the nonzero B axis. -/
theorem eta_xi_scalar_deficient {A B : Type} (a0 a1 : A) (b0 b1 : B)
    (ha : a1 ≠ a0) (hb : b1 ≠ b0) (E : B → Nat) (X : A → Nat)
    (h : ∀ a b, a ≠ a0 ∨ b ≠ b0 → ∃ t, Allowed t (E b) (X a))
    (hE : ∃ b, E b ≠ 1) (hX : ∃ a, X a = 1) (hNot2 : E b0 ≠ 2) :
    E b0=0 ∧ X a1=0 ∧ E b1=1 ∧ X a0=1 ∧
      (∀ t, Allowed t (E b0) (X a1) → t=2) ∧
      (∀ t, Allowed t (E b1) (X a0) → t=0) := by
  obtain ⟨hx,he,hxa,heb,he02⟩ := eta_xi_origin a0 a1 b0 ha E X h hE hX
  have he0 := he02.resolve_right hNot2
  have hx0 := hxa a1 ha
  have he1 := heb b1 hb
  exact ⟨he0,hx0,he1,hx,
    fun _ ht => allowed_scalar_theta ht he0 hx0,
    fun _ ht => (allowed_xi_one ht hx).1⟩

/-- Three isolated labels.  At a nonzero third coordinate the sum of
    the three multiplicities gives the rectangular identity for X.
    This prevents all deficiency from being concentrated at (a0,b0).
    A non-origin deficient pair forces the eta multiplicity to equal one
    on its entire third-coordinate fiber.  A single primitive B,C pair
    propagates that to every A,C pair. -/
theorem three_isolates_eta_constant {A B C : Type}
    (a0 a1 : A) (b0 b1 : B) (c0 c1 : C)
    (ha : a1≠a0) (hb : b1≠b0) (hc : c1≠c0)
    (T : B → C → Nat) (E : A → C → Nat) (X : A → B → Nat)
    (hPrim : T b1 c1=1)
    (h : ∀ a b c, a≠a0 ∨ b≠b0 ∨ c≠c0 →
      Allowed (T b c) (E a c) (X a b))
    (hDef : ∃ a b, X a b=1) : ∀ a c, E a c=1 := by
  have hrectangle : X a0 b0 + X a1 b1 = X a0 b1 + X a1 b0 := by
    have h00 := allowed_sum (h a0 b0 c1 (Or.inr (Or.inr hc)))
    have h01 := allowed_sum (h a0 b1 c1 (Or.inr (Or.inr hc)))
    have h10 := allowed_sum (h a1 b0 c1 (Or.inr (Or.inr hc)))
    have h11 := allowed_sum (h a1 b1 c1 (Or.inr (Or.inr hc)))
    omega
  obtain ⟨a,b,hd⟩ := hDef
  have hnDef : ∃ a b, (a≠a0 ∨ b≠b0) ∧ X a b=1 := by
    by_cases hN : a≠a0 ∨ b≠b0
    · exact ⟨a,b,hN,hd⟩
    · have ha0 : a=a0 := Classical.byContradiction (fun hn => hN (Or.inl hn))
      have hb0 : b=b0 := Classical.byContradiction (fun hn => hN (Or.inr hn))
      subst a
      subst b
      rcases allowed_xi_binary (h a0 b1 c1 (Or.inr (Or.inr hc))) with h01 | h01
      · rcases allowed_xi_binary (h a1 b0 c1 (Or.inr (Or.inr hc))) with h10 | h10
        · omega
        · exact ⟨a1,b0,Or.inl ha,h10⟩
      · exact ⟨a0,b1,Or.inr hb,h01⟩
  obtain ⟨a,b,hn,hd⟩ := hnDef
  have hEa : ∀ c, E a c=1 := by
    intro c
    have hp : a≠a0 ∨ b≠b0 ∨ c≠c0 := hn.elim Or.inl (fun hb => Or.inr (Or.inl hb))
    exact (allowed_xi_one (h a b c hp) hd).2
  have hXB : ∀ a, X a b1=0 := by
    intro a
    exact (allowed_theta_one (h a b1 c1 (Or.inr (Or.inl hb))) hPrim).2
  have hTB : ∀ c, T b1 c=1 := by
    intro c
    exact allowed_eta_one (h a b1 c (Or.inr (Or.inl hb))) (hEa c) (hXB a)
  intro a c
  exact (allowed_theta_one (h a b1 c (Or.inr (Or.inl hb))) (hTB c)).1

/-- The diagonal contrast product has nonzero determinant, stated over
    an arbitrary scalar type with the relevant field identities. -/
theorem contrast_determinant {F : Type} [Zero F] [Mul F] [Neg F] [Sub F]
    (mul_comm : ∀ x y : F, x*y=y*x)
    (mul_neg : ∀ x y : F, x*(-y)=-(x*y))
    (nonzero_mul : ∀ x y : F, x≠0 → y≠0 → x*y≠0)
    (neg_distinct : ∀ x : F, x≠0 → -x≠x)
    (sub_zero : ∀ x y : F, x-y=0 → x=y)
    (x y : F) (hx : x≠0) (hy : y≠0) : x*(-y)-y*x≠0 := by
  intro hd
  have eq := sub_zero (x*(-y)) (y*x) hd
  rw [mul_neg, mul_comm y x] at eq
  exact neg_distinct (x*y) (nonzero_mul x y hx hy) eq

/-- If D=delta times a point mass plus a function constant on cosets of
    an odd subgroup, the zero total mass and |delta|<=1 force delta=0.
    The size of the subgroup need only be at least three. -/
theorem periodic_mass_zero (p delta s : Int) (hp : 3≤p)
    (hd : -1≤delta ∧ delta≤1) (hm : delta+p*s=0) : delta=0 := by
  by_cases hz : delta=0
  · exact hz
  have hdvd : p ∣ delta := ⟨-s,by rw [Int.mul_neg]; omega⟩
  have hna : 0 < delta.natAbs := by
    have hne : delta.natAbs≠0 := fun h => hz (Int.natAbs_eq_zero.mp h)
    omega
  have hh := Nat.le_of_dvd hna (Int.natAbs_dvd_natAbs.mpr hdvd)
  omega

#print axioms allowed_sum
#print axioms allowed_theta_one
#print axioms allowed_eta_one
#print axioms allowed_xi_one
#print axioms allowed_xi_binary
#print axioms allowed_scalar_theta
#print axioms theta_eta_constant
#print axioms theta_xi_empty
#print axioms eta_xi_origin
#print axioms residue_axis_not_double
#print axioms eta_xi_scalar_deficient
#print axioms three_isolates_eta_constant
#print axioms contrast_determinant
#print axioms periodic_mass_zero

end LayerContrast100
