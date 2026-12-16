import Std

namespace OmegaCritic

structure Ray where
  a : Int
  T : Int
  C : Int

def Active (q : Ray) (x : Int) : Prop := q.T ≤ x ∧ x % q.a = q.T % q.a

def Value (q : Ray) (x : Int) : Int := (x + q.C) / q.a

def Eventual (m : Int) (c : Int → Int) (x : Int) : Int := (x + c (x % m)) / m

def MaxRay (R : Ray → Prop) (q : Ray) (x : Int) : Prop :=
  R q ∧ Active q x ∧ ∀ t, R t → Active t x → Value t x ≤ Value q x

-- At a zero base coordinate an m-ray has x=T; every other ray omits m.
def NoM (R : Ray → Prop) (m x : Int) : Prop :=
  ∃ q, MaxRay R q x ∧ (q.a ≠ m ∨ q.T = x)

def Crossing (R : Ray → Prop) (m : Int) (c : Int → Int) (x : Int) : Prop :=
  ∃ q, R q ∧ Active q x ∧ q.a ≠ m ∧ Eventual m c x ≤ Value q x

def StartEvent (R : Ray → Prop) (m : Int) (c : Int → Int) (x : Int) : Prop :=
  ∃ q, R q ∧ q.a = m ∧ q.T = x ∧ q.C = c (x % m)

def Endpoint (R : Ray → Prop) (m : Int) (c : Int → Int) (x : Int) : Prop :=
  Crossing R m c x ∨ StartEvent R m c x

theorem opt_value {m : Int} {c : Int → Int} {q : Ray} {x : Int}
    (ha : q.a = m) (hc : q.C = c (x % m)) : Value q x = Eventual m c x := by
  simp [Value, Eventual, ha, hc]

theorem base_upper {R : Ray → Prop} {m : Int} {c : Int → Int}
    (hm : 0 < m)
    (hC : ∀ q x, R q → q.a = m → x % m = q.T % m → q.C ≤ c (x % m))
    {q : Ray} {x : Int} (hq : R q) (ha : q.a = m) (hx : Active q x) :
    Value q x ≤ Eventual m c x := by
  have hres : x % m = q.T % m := by simpa [ha] using hx.2
  have hle := hC q x hq ha hres
  unfold Value Eventual
  rw [ha]
  exact Int.ediv_le_ediv hm (by omega)

theorem endpoint_noM {R : Ray → Prop} {m x : Int} {c : Int → Int}
    (hMax : ∃ t, MaxRay R t x)
    (hupper : ∀ q, R q → q.a = m → Active q x → Value q x ≤ Eventual m c x)
    (he : Endpoint R m c x) : NoM R m x := by
  obtain ⟨t, ht⟩ := hMax
  by_cases hta : t.a = m
  · have hut := hupper t ht.1 hta ht.2.1
    rcases he with ⟨q, hq, hactive, hqa, hqv⟩ | ⟨q, hq, hqa, hqt, hqc⟩
    · refine ⟨q, ⟨hq, hactive, ?_⟩, Or.inl hqa⟩
      intro s hs hsa
      exact Int.le_trans (ht.2.2 s hs hsa) (Int.le_trans hut hqv)
    · have hactive : Active q x := by simp [Active, hqt]
      have hqv := opt_value hqa hqc
      refine ⟨q, ⟨hq, hactive, ?_⟩, Or.inr hqt⟩
      intro s hs hsa
      exact Int.le_trans (ht.2.2 s hs hsa) (Int.le_trans hut (by omega))
  · exact ⟨t, ht, Or.inl hta⟩

-- If a no-m maximum is not an endpoint itself, some optimal m-ray is
-- inactive, and its activation is a strictly later endpoint in the domain.
theorem noM_future_endpoint {R : Ray → Prop} {D : Int → Prop} {m x : Int}
    {c : Int → Int}
    (hm : 0 < m)
    (hC : ∀ q u, R q → q.a = m → u % m = q.T % m → q.C ≤ c (u % m))
    (hIntegral : ∀ q, R q → q.a = m → (q.T + q.C) % m = 0)
    (hclosed : ∀ u v, D u → u ≤ v → v % m = u % m → D v)
    (hopt : ∀ u, D u → ∃ q, R q ∧ q.a = m ∧ q.T % m = u % m ∧ q.C = c (u % m))
    (hd : D x) (hno : NoM R m x) : ∃ z, D z ∧ x ≤ z ∧ Endpoint R m c z := by
  obtain ⟨q, hq, hqno⟩ := hno
  by_cases hcross : Crossing R m c x
  · exact ⟨x, hd, Int.le_refl _, Or.inl hcross⟩
  by_cases hstart : StartEvent R m c x
  · exact ⟨x, hd, Int.le_refl _, Or.inr hstart⟩
  obtain ⟨t, htR, hta, htr, htc⟩ := hopt x hd
  have htv := opt_value hta htc
  by_cases hxt : x < t.T
  · have hDz := hclosed x t.T hd (by omega) htr
    have hts : StartEvent R m c t.T := ⟨t, htR, hta, rfl, by simpa [htr] using htc⟩
    exact ⟨t.T, hDz, by omega, Or.inr hts⟩
  · have hta' : Active t x := ⟨by omega, by simpa [hta] using htr.symm⟩
    have hqv : Eventual m c x ≤ Value q x := htv ▸ hq.2.2 t htR hta'
    rcases hqno with hqa | hqt
    · exact False.elim (hcross ⟨q, hq.1, hq.2.1, hqa, hqv⟩)
    · by_cases hqa : q.a = m
      · have hqUpper := base_upper hm hC hq.1 hqa hq.2.1
        have heq : Value q x = Eventual m c x := by omega
        have hI : (x + q.C) % m = 0 := by simpa [hqt] using hIntegral q hq.1 hqa
        have hJ : (x + c (x % m)) % m = 0 := by
          rw [← htc, Int.add_emod x, ← htr, ← Int.add_emod]
          exact hIntegral t htR hta
        have hdiv : (x + q.C) / m = (x + c (x % m)) / m := by
          simpa [Value, Eventual, hqa] using heq
        have hmul := congrArg (fun z : Int => z * m) hdiv
        rw [Int.ediv_mul_cancel (Int.dvd_of_emod_eq_zero hI),
            Int.ediv_mul_cancel (Int.dvd_of_emod_eq_zero hJ)] at hmul
        exact False.elim (hstart ⟨q, hq.1, hqa, hqt, by omega⟩)
      · exact False.elim (hcross ⟨q, hq.1, hq.2.1, hqa, hqv⟩)

-- A positive-domain numerical monoid is closed upwards on each residue.
theorem residue_closed {D : Int → Prop} {m : Int}
    (hm : 0 < m) (hadd : ∀ u (k : Nat), D u → D (u + (k : Int) * m)) :
    ∀ u v, D u → u ≤ v → v % m = u % m → D v := by
  intro u v hdu huv hres
  have hdvd := Int.dvd_of_emod_eq_zero (Int.emod_eq_emod_iff_emod_sub_eq_zero.mp hres)
  obtain ⟨k, hk⟩ := hdvd
  have hnonneg : 0 ≤ k := by
    by_cases hn : 0 ≤ k
    · exact hn
    · have hneg : m * k < 0 := Int.mul_neg_of_pos_of_neg hm (by omega)
      omega
  have hnat := hadd u k.toNat hdu
  rw [Int.toNat_of_nonneg hnonneg, Int.mul_comm] at hnat
  have hv : u + m * k = v := by omega
  simpa [hv] using hnat

-- The two event sets have identical upper bounds. In particular their
-- greatest elements coincide whenever the sets are nonempty and bounded.
theorem same_upper_bounds {R : Ray → Prop} {D : Int → Prop} {m : Int}
    {c : Int → Int}
    (hm : 0 < m)
    (hC : ∀ q u, R q → q.a = m → u % m = q.T % m → q.C ≤ c (u % m))
    (hIntegral : ∀ q, R q → q.a = m → (q.T + q.C) % m = 0)
    (hclosed : ∀ u v, D u → u ≤ v → v % m = u % m → D v)
    (hopt : ∀ u, D u → ∃ q, R q ∧ q.a = m ∧ q.T % m = u % m ∧ q.C = c (u % m))
    (hMax : ∀ x, D x → ∃ t, MaxRay R t x) (B : Int) :
    (∀ x, D x → NoM R m x → x ≤ B) ↔
    (∀ x, D x → Endpoint R m c x → x ≤ B) := by
  constructor
  · intro hn x hd he
    exact hn x hd (endpoint_noM (hMax x hd) (fun _ hq ha hx => base_upper hm hC hq ha hx) he)
  · intro he x hd hn
    obtain ⟨z, hz, hxz, hze⟩ := noM_future_endpoint hm hC hIntegral hclosed hopt hd hn
    exact Int.le_trans hxz (he z hz hze)

#print axioms opt_value
#print axioms base_upper
#print axioms endpoint_noM
#print axioms noM_future_endpoint
#print axioms residue_closed
#print axioms same_upper_bounds

end OmegaCritic
