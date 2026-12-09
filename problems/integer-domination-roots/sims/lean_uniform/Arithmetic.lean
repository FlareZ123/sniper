import Lean

/-! Arithmetic core of the marked-domination-ratio construction. No Mathlib. -/
namespace DominationRatios

def phi (t p r : Rat) : Rat := (p*r-t)/(p-t)
def Rev (M : Rat → Prop) (r : Rat) : Prop := M r ∧ M r⁻¹

structure Laws (M : Rat → Prop) (t : Rat) : Prop where
  one : M 1
  mul : ∀ a b, M a → M b → M (a*b)
  nonzero : ∀ a, M a → a ≠ 0
  absent : ¬ M t
  markedHub : ∀ p r, M p → M r → M (phi t p r)

variable {M : Rat → Prop} {t : Rat}

theorem rev_one (h : Laws M t) : Rev M 1 := by
  constructor
  · exact h.one
  · have eq : (1:Rat)⁻¹ = 1 := by grind
    exact eq.symm ▸ h.one

theorem rev_inv (hr : Rev M r) : Rev M r⁻¹ := by
  exact ⟨hr.2, by simpa [Rat.inv_inv] using hr.1⟩

theorem rev_mul (h : Laws M t) {a b : Rat} (ha : Rev M a) (hb : Rev M b) : Rev M (a*b) := by
  exact ⟨h.mul a b ha.1 hb.1, by rw [Rat.inv_mul_rev]; exact h.mul _ _ hb.2 ha.2⟩

theorem rev_phi (h : Laws M t) {p r : Rat} (hp : M p) (hr : Rev M r) : Rev M (phi t p r) := by
  have hpr : M (p*r) := h.mul _ _ hp hr.1
  have hp0 : p-t ≠ 0 := by
    intro eq
    have e : p = t := by grind
    exact h.absent (e ▸ hp)
  have hpr0 : p*r-t ≠ 0 := by
    intro eq
    have e : p*r = t := by grind
    exact h.absent (e ▸ hpr)
  have hr0 : r ≠ 0 := h.nonzero _ hr.1
  have hprod : phi t p r * phi t (p*r) r⁻¹ = 1 := by
    unfold phi
    grind
  constructor
  · exact h.markedHub _ _ hp hr.1
  · rw [Rat.inv_eq_of_mul_eq_one hprod]
    exact h.markedHub _ _ hpr hr.2

theorem affine (h : Laws M t) {a b : Rat} (ha : Rev M a) (hb : Rev M b) : Rev M ((t*a-b)/(t-1)) := by
  have h1 : t ≠ 1 := by
    intro e
    exact h.absent (e.symm ▸ h.one)
  have ha0 : a ≠ 0 := h.nonzero _ ha.1
  have hr := rev_mul h hb (rev_inv ha)
  have hs := rev_phi h h.one hr
  have hout := rev_mul h ha hs
  have eq : a * phi t 1 (b*a⁻¹) = (t*a-b)/(t-1) := by
    unfold phi
    grind
  exact eq ▸ hout

def q (Z j : Nat) : Rat := (Z:Rat)+(j:Rat)

def scaled (Z a : Nat) : Rat := (a:Rat)/(Z:Rat)

/-- The reversible window follows from the adjacent forward ratios and one reverse ratio. -/
theorem window (h : Laws M t) (Z w : Nat) (hZ : 0 < Z)
    (forward : ∀ j : Nat, j < w → M (q Z (j+1)/q Z j))
    (reverse : M (q Z 0/q Z w)) :
    ∀ j : Nat, j ≤ w → Rev M (q Z j/q Z 0) := by
  have qnz (j : Nat) : q Z j ≠ 0 := by
    unfold q
    have zpos : 0 < (Z:Rat) := Rat.natCast_pos.mpr hZ
    have jnon : 0 ≤ (j:Rat) := Rat.natCast_nonneg
    grind
  have allRatios : ∀ b : Nat, b ≤ w → ∀ a : Nat, a ≤ b → M (q Z b/q Z a) := by
    intro b
    induction b with
    | zero =>
      intro _ a ha
      have ea : a=0 := by omega
      subst a
      have eq : q Z 0/q Z 0 = 1 := by grind [qnz 0]
      simpa only [eq] using h.one
    | succ b ih =>
      intro hb a ha
      by_cases e : a=b+1
      · subst a
        have eq : q Z (b+1)/q Z (b+1) = 1 := by grind [qnz (b+1)]
        simpa only [eq] using h.one
      · have hab : a≤b := by omega
        have hbw : b≤w := by omega
        have hblt : b<w := by omega
        have hprev := ih hbw a hab
        have hstep := forward b hblt
        have hp := h.mul _ _ hstep hprev
        have eq : (q Z (b+1)/q Z b)*(q Z b/q Z a) = q Z (b+1)/q Z a := by
          grind [qnz b]
        exact eq ▸ hp
  intro j hj
  have hj0 := allRatios j hj 0 (Nat.zero_le _)
  have hwj := allRatios w (Nat.le_refl _) j hj
  have hp := h.mul _ _ reverse hwj
  have eq : (q Z 0/q Z w)*(q Z w/q Z j) = (q Z j/q Z 0)⁻¹ := by
    grind [qnz w, qnz j, qnz 0]
  exact ⟨hj0, eq ▸ hp⟩

/-- The finite affine descent forces the excluded target. -/
theorem no_window (M : Rat → Prop) (T Z : Nat) (hT : 2 ≤ T) (hZ : 0 < Z)
    (h : Laws M (T:Rat))
    (win : ∀ j : Nat, j ≤ T+1 → Rev M (q Z j/q Z 0)) : False := by
  have hZ0 : (Z:Rat) ≠ 0 := by
    intro e
    have he := Rat.natCast_eq_zero_iff.mp e
    omega
  have hT1 : (T:Rat) - 1 ≠ 0 := by
    have hn : (T:Rat) ≠ 1 := by
      intro e
      have e' : (T:Rat) = ((1:Nat):Rat) := e
      have : T=1 := Rat.natCast_inj.mp e'
      omega
    grind
  have descend : ∀ k : Nat, k ≤ Z → ∀ A : Nat, 0<A → Z-k≤A → A≤Z+T+1 → Rev M (scaled Z A) := by
    intro k
    induction k with
    | zero =>
      intro _ A _ hlo hhi
      have hj : A-Z≤T+1 := by omega
      have he : Z+(A-Z)=A := by omega
      have hh := win (A-Z) hj
      have eq : q Z (A-Z)/q Z 0 = scaled Z A := by
        unfold q scaled
        rw [← Rat.natCast_add, he]
        grind
      exact eq ▸ hh
    | succ k ih =>
      intro hk A hA hlo hhi
      have hk' : k≤Z := by omega
      by_cases prev : Z-k≤A
      · exact ih hk' A hA prev hhi
      · have hb : Rev M (scaled Z (A+1)) := ih hk' (A+1) (by omega) (by omega) (by omega)
        have hc : Rev M (scaled Z (A+T)) := ih hk' (A+T) (by omega) (by omega) (by omega)
        have hd := affine h hb hc
        have eq : ((T:Rat)*scaled Z (A+1)-scaled Z (A+T))/((T:Rat)-1) = scaled Z A := by
          unfold scaled
          rw [Rat.natCast_add, Rat.natCast_add]
          grind
        exact eq ▸ hd
  have h1 := descend Z (Nat.le_refl _) 1 (by omega) (by omega) (by omega)
  have ht := descend Z (Nat.le_refl _) T (by omega) (by omega) (by omega)
  have hp := h.mul _ _ ht.1 h1.2
  have eq : scaled Z T * (scaled Z 1)⁻¹ = (T:Rat) := by
    unfold scaled
    grind
  exact h.absent (eq ▸ hp)

/-- Raw graph-ratio inputs, without assuming reversibility, already contradict root avoidance. -/
theorem raw_window_impossible (M : Rat → Prop) (T Z : Nat) (hT : 2 ≤ T) (hZ : 0 < Z)
    (h : Laws M (T:Rat))
    (forward : ∀ j : Nat, j < T+1 → M (q Z (j+1)/q Z j))
    (reverse : M (q Z 0/q Z (T+1))) : False :=
  no_window M T Z hT hZ h (window h Z (T+1) hZ forward reverse)

#print axioms raw_window_impossible
end DominationRatios
