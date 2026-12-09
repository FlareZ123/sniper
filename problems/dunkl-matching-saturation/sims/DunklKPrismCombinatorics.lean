import Std
namespace PrismFamily

variable (k : Nat) (hk : 3 ≤ k)

def i0 : Fin k := ⟨0, Nat.lt_of_lt_of_le (by decide : 0 < 3) hk⟩
def i1 : Fin k := ⟨1, Nat.lt_of_lt_of_le (by decide : 1 < 3) hk⟩
def i2 : Fin k := ⟨2, Nat.lt_of_lt_of_le (by decide : 2 < 3) hk⟩

theorem i0_ne_i1 : i0 k hk ≠ i1 k hk := by
  intro h
  have hv := congrArg Fin.val h
  simp [i0, i1] at hv

theorem i0_ne_i2 : i0 k hk ≠ i2 k hk := by
  intro h
  have hv := congrArg Fin.val h
  simp [i0, i2] at hv

theorem i1_ne_i2 : i1 k hk ≠ i2 k hk := by
  intro h
  have hv := congrArg Fin.val h
  simp [i1, i2] at hv

theorem i1_ne_i0 : i1 k hk ≠ i0 k hk := Ne.symm (i0_ne_i1 k hk)
theorem i2_ne_i0 : i2 k hk ≠ i0 k hk := Ne.symm (i0_ne_i2 k hk)
theorem i2_ne_i1 : i2 k hk ≠ i1 k hk := Ne.symm (i1_ne_i2 k hk)

abbrev V := Sum (Fin k) (Fin k)

def Adj : V k → V k → Prop
  | .inl i, .inl j => i ≠ j
  | .inr i, .inr j => i ≠ j
  | .inl i, .inr j => i = j
  | .inr i, .inl j => i = j

def Cut (p q : Fin k) : V k → Prop
  | .inl i => i ≠ q
  | .inr i => i = p

def mPQ (p q : Fin k) : V k → V k
  | .inl i => if i = p then .inl q else if i = q then .inl p else .inr i
  | .inr i => if i = p then .inr q else if i = q then .inr p else .inl i

def IsPM (m : V k → V k) : Prop :=
  (∀ v, m (m v) = v) ∧ (∀ v, Adj k v (m v))

def Crosses (T : V k → Prop) (m : V k → V k) : Prop :=
  ∀ v, T v ↔ ¬ T (m v)

theorem mPQ_involutive (p q : Fin k) (hpq : p ≠ q) :
    ∀ v : V k, mPQ k p q (mPQ k p q v) = v := by
  intro v
  cases v with
  | inl i =>
    by_cases hip : i = p
    · subst i
      simp [mPQ, hpq, Ne.symm hpq]
    · by_cases hiq : i = q
      · subst i
        simp [mPQ, hpq, Ne.symm hpq]
      · simp [mPQ, hip, hiq]
  | inr i =>
    by_cases hip : i = p
    · subst i
      simp [mPQ, hpq, Ne.symm hpq]
    · by_cases hiq : i = q
      · subst i
        simp [mPQ, hpq, Ne.symm hpq]
      · simp [mPQ, hip, hiq]

theorem mPQ_adj (p q : Fin k) (hpq : p ≠ q) :
    ∀ v : V k, Adj k v (mPQ k p q v) := by
  intro v
  cases v with
  | inl i =>
    by_cases hip : i = p
    · subst i
      simp [Adj, mPQ, hpq]
    · by_cases hiq : i = q
      · subst i
        simp [Adj, mPQ, Ne.symm hpq]
      · simp [Adj, mPQ, hip, hiq]
  | inr i =>
    by_cases hip : i = p
    · subst i
      simp [Adj, mPQ, hpq]
    · by_cases hiq : i = q
      · subst i
        simp [Adj, mPQ, Ne.symm hpq]
      · simp [Adj, mPQ, hip, hiq]

theorem mPQ_isPM (p q : Fin k) (hpq : p ≠ q) :
    IsPM k (mPQ k p q) :=
  ⟨mPQ_involutive k p q hpq, mPQ_adj k p q hpq⟩

/-- A perfect matching crossing A \\ {q} union {b_p} is forced to be mPQ. -/
theorem uniqueCrossCut (p q : Fin k) (hpq : p ≠ q)
    (m : V k → V k) (hinv : ∀ v, m (m v) = v)
    (hadj : ∀ v, Adj k v (m v))
    (hc : Crosses k (Cut k p q) m) : m = mPQ k p q := by
  have hqp : q ≠ p := Ne.symm hpq
  have hap : m (.inl p) = .inl q := by
    have hT : Cut k p q (.inl p) := by simp [Cut, hpq]
    have hnot : ¬ Cut k p q (m (.inl p)) := (hc (.inl p)).mp hT
    cases hval : m (.inl p) with
    | inl j =>
      have hAdj := hadj (.inl p)
      rw [hval] at hAdj
      simp [Adj] at hAdj
      rw [hval] at hnot
      by_cases hj : j = q
      · subst j
        rfl
      · exact False.elim (hnot (by simp [Cut, hj]))
    | inr j =>
      have hAdj := hadj (.inl p)
      rw [hval] at hAdj
      simp [Adj] at hAdj
      rw [hval] at hnot
      subst j
      exact False.elim (hnot (by simp [Cut]))
  have haq : m (.inl q) = .inl p := by
    have h := hinv (.inl p)
    rw [hap] at h
    exact h
  have hA : ∀ i, i ≠ p → i ≠ q → m (.inl i) = .inr i := by
    intro i hip hiq
    have hT : Cut k p q (.inl i) := by simp [Cut, hiq]
    have hnot : ¬ Cut k p q (m (.inl i)) := (hc (.inl i)).mp hT
    cases hval : m (.inl i) with
    | inl j =>
      have hAdj := hadj (.inl i)
      rw [hval] at hAdj
      simp [Adj] at hAdj
      rw [hval] at hnot
      have hj : j = q := by
        by_cases hji : j = q
        · exact hji
        · exact False.elim (hnot (by simp [Cut, hji]))
      have h := hinv (.inl i)
      rw [hval, hj] at h
      rw [haq] at h
      have hidx : p = i := Sum.inl.inj h
      exact False.elim (hip hidx.symm)
    | inr j =>
      have hAdj := hadj (.inl i)
      rw [hval] at hAdj
      simp [Adj] at hAdj
      have hidx : i = j := hAdj
      subst j
      rfl
  have hbp : m (.inr p) = .inr q := by
    have hT : Cut k p q (.inr p) := by simp [Cut]
    have hnot : ¬ Cut k p q (m (.inr p)) := (hc (.inr p)).mp hT
    cases hval : m (.inr p) with
    | inl j =>
      have hAdj := hadj (.inr p)
      rw [hval] at hAdj
      simp [Adj] at hAdj
      rw [hval] at hnot
      subst j
      exact False.elim (hnot (by simp [Cut, hpq]))
    | inr j =>
      have hAdj := hadj (.inr p)
      rw [hval] at hAdj
      simp [Adj] at hAdj
      have hjp : j ≠ p := Ne.symm hAdj
      by_cases hjq : j = q
      · subst j
        rfl
      · have hja := hA j hjp hjq
        have hInvj := hinv (.inl j)
        rw [hja] at hInvj
        have h := hinv (.inr p)
        rw [hval] at h
        have : Sum.inl j = Sum.inr p := by
          calc
            Sum.inl j = m (.inr j) := hInvj.symm
            _ = Sum.inr p := h
        cases this
  have hbq : m (.inr q) = .inr p := by
    have h := hinv (.inr p)
    rw [hbp] at h
    exact h
  funext v
  cases v with
  | inl i =>
    by_cases hip : i = p
    · subst i
      simp [mPQ, hap, hpq]
    · by_cases hiq : i = q
      · subst i
        simp [mPQ, haq, Ne.symm hpq]
      · simp [mPQ, hip, hiq, hA i hip hiq]
  | inr i =>
    by_cases hip : i = p
    · subst i
      simp [mPQ, hbp, hpq]
    · by_cases hiq : i = q
      · subst i
        simp [mPQ, hbq, Ne.symm hpq]
      · have h := hinv (.inl i)
        rw [hA i hip hiq] at h
        simp [mPQ, hip, hiq, h]

theorem mPQ_comm (p q : Fin k) (hpq : p ≠ q) :
    mPQ k p q = mPQ k q p := by
  funext v
  cases v with
  | inl i =>
    by_cases hip : i = p
    · subst i
      simp [mPQ, hpq, Ne.symm hpq]
    · by_cases hiq : i = q
      · subst i
        simp [mPQ, hpq, Ne.symm hpq]
      · simp [mPQ, hip, hiq]
  | inr i =>
    by_cases hip : i = p
    · subst i
      simp [mPQ, hpq, Ne.symm hpq]
    · by_cases hiq : i = q
      · subst i
        simp [mPQ, hpq, Ne.symm hpq]
      · simp [mPQ, hip, hiq]

theorem mPQ_crosses_cut (p q : Fin k) (hpq : p ≠ q) :
    Crosses k (Cut k p q) (mPQ k p q) := by
  intro v
  cases v with
  | inl i =>
    by_cases hip : i = p
    · subst i
      simp [Cut, mPQ, hpq]
    · by_cases hiq : i = q
      · subst i
        simp [Cut, mPQ, hpq, Ne.symm hpq]
      · simp [Cut, mPQ, hip, hiq]
  | inr i =>
    by_cases hip : i = p
    · subst i
      simp [Cut, mPQ, hpq, Ne.symm hpq]
    · by_cases hiq : i = q
      · subst i
        simp [Cut, mPQ, hpq, Ne.symm hpq]
      · simp [Cut, mPQ, hip, hiq]

def T1 : V k → Prop := Cut k (i0 k hk) (i1 k hk)
def T2 : V k → Prop := Cut k (i1 k hk) (i0 k hk)
def M0 : V k → V k := mPQ k (i0 k hk) (i1 k hk)

theorem M0_isPM : IsPM k (M0 k hk) :=
  mPQ_isPM k (i0 k hk) (i1 k hk) (i0_ne_i1 k hk)

theorem M0_crosses_T1 : Crosses k (T1 k hk) (M0 k hk) :=
  mPQ_crosses_cut k (i0 k hk) (i1 k hk) (i0_ne_i1 k hk)

theorem M0_crosses_T2 : Crosses k (T2 k hk) (M0 k hk) := by
  rw [T2, M0, mPQ_comm k (i0 k hk) (i1 k hk) (i0_ne_i1 k hk)]
  exact mPQ_crosses_cut k (i1 k hk) (i0 k hk) (i1_ne_i0 k hk)

theorem unique_T1 (m : V k → V k) (hm : IsPM k m)
    (hc : Crosses k (T1 k hk) m) : m = M0 k hk :=
  uniqueCrossCut k (i0 k hk) (i1 k hk) (i0_ne_i1 k hk) m hm.1 hm.2 hc

theorem unique_T2 (m : V k → V k) (hm : IsPM k m)
    (hc : Crosses k (T2 k hk) m) : m = M0 k hk := by
  have h := uniqueCrossCut k (i1 k hk) (i0 k hk) (i1_ne_i0 k hk) m hm.1 hm.2 hc
  rw [mPQ_comm k (i1 k hk) (i0 k hk) (i1_ne_i0 k hk)] at h
  exact h

def Mstar : V k → V k
  | .inl i => if i = i0 k hk then .inr (i2 k hk)
              else if i = i1 k hk then .inr (i0 k hk)
              else if i = i2 k hk then .inr (i1 k hk)
              else .inr i
  | .inr i => if i = i2 k hk then .inl (i0 k hk)
              else if i = i0 k hk then .inl (i1 k hk)
              else if i = i1 k hk then .inl (i2 k hk)
              else .inl i

theorem Mstar_involutive : ∀ v : V k, Mstar k hk (Mstar k hk v) = v := by
  intro v
  cases v with
  | inl i =>
    by_cases h0 : i = i0 k hk
    · subst i
      simp [Mstar, i0_ne_i2, i1_ne_i2, i2_ne_i0, i2_ne_i1]
    · by_cases h1 : i = i1 k hk
      · subst i
        simp [Mstar, i0_ne_i1, i1_ne_i0, i1_ne_i2, i2_ne_i1]
      · by_cases h2 : i = i2 k hk
        · subst i
          simp [Mstar, i0_ne_i2, i2_ne_i0, i1_ne_i2, i2_ne_i1]
        · simp [Mstar, h0, h1, h2]
  | inr i =>
    by_cases h0 : i = i0 k hk
    · subst i
      simp [Mstar, i0_ne_i2, i1_ne_i0, i0_ne_i1, i2_ne_i0]
    · by_cases h1 : i = i1 k hk
      · subst i
        simp [Mstar, i0_ne_i1, i1_ne_i0, i1_ne_i2, i2_ne_i1]
      · by_cases h2 : i = i2 k hk
        · subst i
          simp [Mstar, i0_ne_i2, i2_ne_i0, i1_ne_i2, i2_ne_i1]
        · simp [Mstar, h0, h1, h2]

theorem Mstar_ne_self : ∀ v : V k, Mstar k hk v ≠ v := by
  intro v
  cases v <;> simp [Mstar]

theorem Mstar_crosses_T1 : Crosses k (T1 k hk) (Mstar k hk) := by
  intro v
  cases v with
  | inl i =>
    by_cases h0 : i = i0 k hk
    · subst i
      simp [T1, Cut, Mstar, i0_ne_i1, i1_ne_i0, i0_ne_i2, i2_ne_i0, i1_ne_i2, i2_ne_i1]
    · by_cases h1 : i = i1 k hk
      · subst i
        simp [T1, Cut, Mstar, i0_ne_i1, i1_ne_i0, i0_ne_i2, i2_ne_i0, i1_ne_i2, i2_ne_i1]
      · by_cases h2 : i = i2 k hk
        · subst i
          simp [T1, Cut, Mstar, i0_ne_i1, i1_ne_i0, i0_ne_i2, i2_ne_i0, i1_ne_i2, i2_ne_i1]
        · simp [T1, Cut, Mstar, h0, h1, h2]
  | inr i =>
    by_cases h0 : i = i0 k hk
    · subst i
      simp [T1, Cut, Mstar, i0_ne_i1, i1_ne_i0, i0_ne_i2, i2_ne_i0, i1_ne_i2, i2_ne_i1]
    · by_cases h1 : i = i1 k hk
      · subst i
        simp [T1, Cut, Mstar, i0_ne_i1, i1_ne_i0, i0_ne_i2, i2_ne_i0, i1_ne_i2, i2_ne_i1]
      · by_cases h2 : i = i2 k hk
        · subst i
          simp [T1, Cut, Mstar, i0_ne_i1, i1_ne_i0, i0_ne_i2, i2_ne_i0, i1_ne_i2, i2_ne_i1]
        · simp [T1, Cut, Mstar, h0, h1, h2]

theorem Mstar_not_crosses_T2 : ¬ Crosses k (T2 k hk) (Mstar k hk) := by
  intro h
  have h0 := h (.inl (i0 k hk))
  simp [T2, Cut, Mstar, i0_ne_i1, i1_ne_i0, i0_ne_i2, i2_ne_i0, i1_ne_i2, i2_ne_i1] at h0

#print axioms uniqueCrossCut
#print axioms unique_T1
#print axioms unique_T2
#print axioms Mstar_involutive
#print axioms Mstar_crosses_T1
#print axioms Mstar_not_crosses_T2


/-- The complete-graph witness for arbitrary distinct indices p,q,r. -/
def MstarPQR (p q r : Fin k) : V k → V k
  | .inl i => if i = p then .inr r else if i = q then .inr p else if i = r then .inr q else .inr i
  | .inr i => if i = p then .inl q else if i = q then .inl r else if i = r then .inl p else .inl i

theorem MstarPQR_involutive (p q r : Fin k) (hpq : p ≠ q)
    (hpr : p ≠ r) (hqr : q ≠ r) :
    ∀ v : V k, MstarPQR k p q r (MstarPQR k p q r v) = v := by
  intro v
  cases v with
  | inl i =>
    by_cases hip : i = p
    · subst i
      simp [MstarPQR, hpq, hpr, hqr, Ne.symm hpq, Ne.symm hpr, Ne.symm hqr]
    · by_cases hiq : i = q
      · subst i
        simp [MstarPQR, hpq, hpr, hqr, Ne.symm hpq, Ne.symm hpr, Ne.symm hqr]
      · by_cases hir : i = r
        · subst i
          simp [MstarPQR, hpq, hpr, hqr, Ne.symm hpq, Ne.symm hpr, Ne.symm hqr]
        · simp [MstarPQR, hip, hiq, hir]
  | inr i =>
    by_cases hip : i = p
    · subst i
      simp [MstarPQR, hpq, hpr, hqr, Ne.symm hpq, Ne.symm hpr, Ne.symm hqr]
    · by_cases hiq : i = q
      · subst i
        simp [MstarPQR, hpq, hpr, hqr, Ne.symm hpq, Ne.symm hpr, Ne.symm hqr]
      · by_cases hir : i = r
        · subst i
          simp [MstarPQR, hpq, hpr, hqr, Ne.symm hpq, Ne.symm hpr, Ne.symm hqr]
        · simp [MstarPQR, hip, hiq, hir]

theorem MstarPQR_ne_self (p q r : Fin k) :
    ∀ v : V k, MstarPQR k p q r v ≠ v := by
  intro v
  cases v <;> simp [MstarPQR]

theorem MstarPQR_crosses_T1 (p q r : Fin k) (hpq : p ≠ q)
    (hpr : p ≠ r) (hqr : q ≠ r) :
    Crosses k (Cut k p q) (MstarPQR k p q r) := by
  intro v
  cases v with
  | inl i =>
    by_cases hip : i = p
    · subst i
      simp [Cut, MstarPQR, hpq, hpr, hqr, Ne.symm hpq, Ne.symm hpr, Ne.symm hqr]
    · by_cases hiq : i = q
      · subst i
        simp [Cut, MstarPQR, hpq, hpr, hqr, Ne.symm hpq, Ne.symm hpr, Ne.symm hqr]
      · by_cases hir : i = r
        · subst i
          simp [Cut, MstarPQR, hpq, hpr, hqr, Ne.symm hpq, Ne.symm hpr, Ne.symm hqr]
        · simp [Cut, MstarPQR, hip, hiq, hir]
  | inr i =>
    by_cases hip : i = p
    · subst i
      simp [Cut, MstarPQR, hpq, hpr, hqr, Ne.symm hpq, Ne.symm hpr, Ne.symm hqr]
    · by_cases hiq : i = q
      · subst i
        simp [Cut, MstarPQR, hpq, hpr, hqr, Ne.symm hpq, Ne.symm hpr, Ne.symm hqr]
      · by_cases hir : i = r
        · subst i
          simp [Cut, MstarPQR, hpq, hpr, hqr, Ne.symm hpq, Ne.symm hpr, Ne.symm hqr]
        · simp [Cut, MstarPQR, hip, hiq, hir]

theorem MstarPQR_not_crosses_T2 (p q r : Fin k) (hpq : p ≠ q)
    (hpr : p ≠ r) (hqr : q ≠ r) :
    ¬ Crosses k (Cut k q p) (MstarPQR k p q r) := by
  intro h
  have h0 := h (.inl p)
  simp [Cut, MstarPQR, hpq, hpr, hqr, Ne.symm hpq, Ne.symm hpr, Ne.symm hqr] at h0

#print axioms MstarPQR_involutive
#print axioms MstarPQR_ne_self
#print axioms MstarPQR_crosses_T1
#print axioms MstarPQR_not_crosses_T2

end PrismFamily
