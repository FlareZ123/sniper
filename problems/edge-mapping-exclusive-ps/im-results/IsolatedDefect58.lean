import Std

namespace IsolatedDefect58

-- A_i = i, B_i = 5+i, central vertex = 10.
def firstGroup (x : Fin 10) : List Nat :=
  let i := x.val % 5
  if x.val < 5 then [10, (i+1)%5, (i+3)%5, 5+i, 5+(i+4)%5]
  else [10, 5+(i+1)%5, 5+(i+3)%5, i, (i+1)%5]

def sameGroup (x y z : Fin 10) : Bool :=
  (firstGroup x).contains y.val == (firstGroup x).contains z.val

def inSecond (x y : Fin 10) : Bool :=
  x != y && !(firstGroup x).contains y.val

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem completionTable :
    ∀ x y z : Fin 10, inSecond x y = true → inSecond x z = true →
      y ≠ z → sameGroup y x z ≠ sameGroup z x y := by decide

-- Scalar collision charge. e is 1 for an odd saturated center, 0 otherwise.
theorem collisionCharge (r u e : Nat) (he : e ≤ 1)
    (h0 : r = 0 → e = 1 → 4 ≤ u)
    (h1 : r = 1 → 2 ≤ u)
    (h1odd : r = 1 → e = 1 → 4 ≤ u)
    (h2odd : r = 2 → e = 1 → 2 ≤ u) :
    2*r + 2*e + (if r = 0 then 2*e else 0) ≤ u + 4*(r-1) := by
  by_cases hr0 : r = 0
  · by_cases he0 : e = 0
    · simp [hr0, he0]
    · have he1 : e = 1 := by omega
      simp [hr0, he1]; exact h0 hr0 he1
  · by_cases hr1 : r = 1
    · by_cases he0 : e = 0
      · simpa [hr1, he0] using h1 hr1
      · have he1 : e = 1 := by omega
        simpa [hr1, he1] using h1odd hr1 he1
    · by_cases hr2 : r = 2
      · by_cases he0 : e = 0
        · simp [hr2, he0]
        · have he1 : e = 1 := by omega
          have hh := h2odd hr2 he1
          simp [hr2, he1]; omega
      · simp [hr0]; omega

-- Algebraic obstruction on the reduced one-defect core.
-- s,b are the two successor permutations; si,bi are their inverses.
def m1 {V : Type} (si bi : V → V) (v : V) := bi (si v)
def m2 {V : Type} (si b : V → V) (v : V) := b (si v)
def m3 {V : Type} (bi : V → V) (v : V) := bi (bi (bi v))
def M {V : Type} (si b bi : V → V) (v w : V) : Prop :=
  w = m1 si bi v ∨ w = m2 si b v ∨ w = m3 bi v

theorem noCore {V : Type} (v0 : V) (s si b bi : V → V)
    (hs : ∀ v, s (si v) = v) (hsi : ∀ v, si (s v) = v)
    (hb : ∀ v, b (bi v) = v) (hbi : ∀ v, bi (b v) = v)
    (hsq : ∀ v, b (b v) = s (s v))
    (h2 : ∀ v, s (s v) ≠ v)
    (h3 : ∀ v, s (s (s v)) ≠ v)
    (h5 : ∀ v, s (s (s (s (s v)))) ≠ v)
    (hd13 : ∀ v, m1 si bi v ≠ m3 bi v)
    (hd23 : ∀ v, m2 si b v ≠ m3 bi v)
    (hM : ∀ v w, M si b bi v w → M si b bi w v) : False := by
  have sb2 (v : V) : s (s (b v)) = b (s (s v)) := by
    rw [← hsq, ← hsq]
  have si_b2 (v : V) : s (s (bi v)) = bi (s (s v)) := by
    rw [← hsq, ← hsq, hb, hbi]
  have b4 (v : V) : b (b (b (b v))) = s (s (s (s v))) := by
    rw [hsq, hsq]
  have inv3 (v : V) : m3 bi (b (b (b v))) = v := by
    simp only [m3, hbi]
  have b6 (v : V) : b (b (b (b (b (b v))))) = v := by
    have hh : M si b bi v (b (b (b v))) := hM _ _ (Or.inr (Or.inr (inv3 v).symm))
    rcases hh with hh | hh | hh
    · have hh' := congrArg b hh
      simp only [m1, hb] at hh'
      rw [b4] at hh'
      have hh'' := congrArg s hh'
      rw [hs] at hh''
      exact False.elim (h5 v hh'')
    · have hh' := congrArg bi hh
      simp only [m2, hbi] at hh'
      rw [hsq] at hh'
      have hh'' := congrArg s hh'
      rw [hs] at hh''
      exact False.elim (h3 v hh'')
    · unfold m3 at hh
      -- Apply b^3 to the equality.
      have hh' := congrArg (fun w => b (b (b w))) hh
      simpa only [hb] using hh'
  have s6 (v : V) : s (s (s (s (s (s v))))) = v := by
    have hh := b6 v
    rw [hsq, hsq, hsq] at hh
    exact hh
  have zInv (v : V) : m3 bi (m3 bi v) = v := by
    have hh := b6 (bi (bi (bi (bi (bi (bi v))))))
    simpa only [hb, m3] using hh.symm
  have m1_inv (v : V) : m1 si bi (s (b v)) = v := by
    simp only [m1, hsi, hbi]
  have m2_inv (v : V) : m2 si b (s (bi v)) = v := by
    simp only [m2, hsi, hb]
  have inv1_in (v : V) : s (b v) = m1 si bi v ∨ s (b v) = m2 si b v := by
    have hh := hM (s (b v)) v (Or.inl (m1_inv v).symm)
    rcases hh with hh | hh | hh
    · exact Or.inl hh
    · exact Or.inr hh
    · have hh' := m1_inv v
      rw [hh] at hh'
      exact False.elim (hd13 (m3 bi v) (hh'.trans (zInv v).symm))
  have inv2_in (v : V) : s (bi v) = m1 si bi v ∨ s (bi v) = m2 si b v := by
    have hh := hM (s (bi v)) v (Or.inr (Or.inl (m2_inv v).symm))
    rcases hh with hh | hh | hh
    · exact Or.inl hh
    · exact Or.inr hh
    · have hh' := m2_inv v
      rw [hh] at hh'
      exact False.elim (hd23 (m3 bi v) (hh'.trans (zInv v).symm))
  have rel (v : V) : s (b v) = b (si v) := by
    have step1 : s (s (m1 si bi v)) = m2 si b v := by
      simp only [m1, m2, ← hsq, hb]
    have step2 : s (s (s (bi v))) = s (b v) := by
      change s (s (s (bi v))) = s (b v)
      rw [← hsq (bi v), hb]
    rcases inv2_in v with hi | hi
    · rw [← step2, hi, step1]; rfl
    · have hh : s (b v) = s (s (m2 si b v)) := by rw [← step2, hi]
      have hn : s (s (m2 si b v)) ≠ m2 si b v := h2 _
      have hn' : s (s (m2 si b v)) ≠ m1 si bi v := by
        intro h
        rw [← step1] at h
        have hs4 := congrArg (fun w => s (s w)) h
        change s (s (s (s (s (s (m1 si bi v)))))) = s (s (m1 si bi v)) at hs4
        rw [s6] at hs4
        exact h2 _ hs4.symm
      rcases inv1_in v with h | h
      · exact False.elim (hn' (hh.symm.trans h))
      · exact False.elim (hn (hh.symm.trans h))
  have h := rel (s v0)
  rw [hsi] at h
  have h' := rel (s (s v0))
  rw [hsi] at h'
  have h'' := congrArg s h'
  rw [h] at h''
  -- s² b s² v0 = b v0; commute s² with b.
  rw [sb2] at h''
  have hh := congrArg bi h''
  simp only [hbi] at hh
  have hhh := congrArg (fun w => s (s w)) hh
  rw [s6] at hhh
  exact h2 v0 hhh.symm

#print axioms completionTable
#print axioms collisionCharge
#print axioms noCore

end IsolatedDefect58
