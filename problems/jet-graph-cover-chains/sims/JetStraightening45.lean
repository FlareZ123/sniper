import JetChains45
set_option maxHeartbeats 3000000

namespace JetChains45

variable {V : Type} (E : V → V → Prop)
open Classical
noncomputable local instance (p : Prop) : Decidable p := Classical.propDecidable p

noncomputable def digit2 (I : V → Prop) (v : V) : Nat :=
  if I v then 0 else if Neigh E I v then 2 else 1

noncomputable def digit1 (I : V → Prop) (v : V) : Nat := if I v then 0 else 1

theorem digit2_zero (I : V → Prop) (v : V) : digit2 E I v = 0 ↔ I v := by
  unfold digit2
  by_cases hi : I v
  · simp [hi]
  · by_cases hn : Neigh E I v <;> simp [hi,hn]

variable (sym : ∀ u v, E u v → E v u)

include sym in
/-- The degree-two generator attached to a member of the intersection poset. -/
theorem digit2_basic (I : V → Prop) (hi : Independent E I) (hn : NoIsolated E I) :
    Basic E 2 (digit2 E I) := by
  let J : Nat → V → Prop := fun _ => I
  have hc : Chain E 2 0 J := ⟨Or.inr rfl,fun _ _ => ⟨hi,hn⟩,fun _ _ _ _ _ h => h,by omega⟩
  apply spec_basic E sym 2 0 J (digit2 E I) hc
  intro v
  have hind : I v → ¬ Neigh E I v := fun hv ⟨u,hu,he⟩ => hi u v hu hv he
  refine ⟨?_,fun t ht => ?_⟩
  · unfold digit2; split <;> (try split) <;> omega
  · have ht0 : t = 0 := by omega
    subst t
    change (I v ↔ digit2 E I v ≤ 0) ∧ (Neigh E I v ↔ 2 ≤ digit2 E I v)
    by_cases hiv : I v
    · simp [digit2,hiv,hind hiv]
    · by_cases hnv : Neigh E I v <;> simp [digit2,hiv,hnv]

include sym in
theorem digit1_basic (I : V → Prop) (hi : MaxIndependent E I) : Basic E 1 (digit1 I) := by
  let J : Nat → V → Prop := fun _ => I
  have hnr : NoIsolated E I := by intro v hv; exact False.elim (hv.2 (hi.2 v hv.1))
  have hc : Chain E 1 0 J := ⟨Or.inl rfl,fun _ _ => ⟨hi.1,hnr⟩,fun _ _ _ _ _ h => h,fun _ => hi⟩
  apply spec_basic E sym 1 0 J (digit1 I) hc
  intro v
  have hind : I v → ¬ Neigh E I v := fun hv ⟨u,hu,he⟩ => hi.1 u v hu hv he
  refine ⟨by unfold digit1; split <;> omega,fun t ht => ?_⟩
  have ht0 : t = 0 := by omega
  subst t
  change (I v ↔ digit1 I v ≤ 0) ∧ (Neigh E I v ↔ 1 ≤ digit1 I v)
  by_cases hiv : I v
  · simp [digit1,hiv,hind hiv]
  · simp [digit1,hiv,hi.2 v hiv]

/-- Sum of the first m terms of any natural sequence. -/
def nsum (a : Nat → Nat) : Nat → Nat
  | 0 => 0
  | m+1 => nsum a m + a m

theorem nsum_low (a : Nat → Nat) (m i : Nat)
    (ha : ∀ t, t < m → a t = if t < i then 1 else 0) : nsum a m = min m i := by
  induction m with
  | zero => simp [nsum]
  | succ m ih =>
    have h := ih (fun t ht => ha t (by omega))
    rw [nsum, h, ha m (by omega)]
    by_cases hm : m < i
    · simp [hm,Nat.min_eq_left (show m ≤ i by omega),Nat.min_eq_left (show m+1 ≤ i by omega)]
    · simp [hm,Nat.min_eq_right (show i ≤ m by omega),Nat.min_eq_right (show i ≤ m+1 by omega)]

theorem nsum_high (a : Nat → Nat) (m i : Nat)
    (ha : ∀ t, t < m → a t = if t < i then 1 else 2) : nsum a m = m+(m-i) := by
  induction m with
  | zero => simp [nsum]
  | succ m ih =>
    have h := ih (fun t ht => ha t (by omega))
    rw [nsum, h, ha m (by omega)]
    by_cases hm : m < i <;> simp [hm] <;> omega

theorem nsum_middle (a : Nat → Nat) (m : Nat) (ha : ∀ t, t < m → a t = 1) : nsum a m = m := by
  induction m with
  | zero => rfl
  | succ m ih => rw [nsum, ih (fun t ht => ha t (by omega)), ha m (by omega)]

noncomputable def sumDigits (I : Nat → V → Prop) (m : Nat) (v : V) : Nat :=
  nsum (fun t => digit2 E (I t) v) m

theorem low_digit_sum (k h m : Nat) (I : Nat → V → Prop) (x : V → Nat) (v : V)
    (hk : k = 2*h+1 ∨ k = 2*h+2) (hs : Spec E k h I x) (hm : m ≤ h+1) (hx : x v ≤ h) :
    sumDigits E I m v = min m (x v) := by
  apply nsum_low
  intro t ht
  have hth : t ≤ h := by omega
  have hs' := (hs v).2 t hth
  by_cases hl : t < x v
  · have hnot : ¬ I t v := fun h => by have := hs'.1.mp h; omega
    have hnot' : ¬ Neigh E (I t) v := fun h => by have := hs'.2.mp h; rcases hk with ho|he <;> omega
    simp [digit2,hnot,hnot',hl]
  · have hyes := hs'.1.mpr (by omega)
    simp [digit2,hyes,hl]

theorem high_digit_sum (k h m : Nat) (I : Nat → V → Prop) (x : V → Nat) (v : V)
    (hk : k = 2*h+1 ∨ k = 2*h+2) (hs : Spec E k h I x) (hm : m ≤ h+1) (hx : k-h ≤ x v) :
    sumDigits E I m v = m+(m-(k-x v)) := by
  apply nsum_high
  intro t ht
  have hth : t ≤ h := by omega
  have hs' := (hs v).2 t hth
  have hnot : ¬ I t v := fun h => by have := hs'.1.mp h; rcases hk with ho|he <;> omega
  have hbound := (hs v).1
  by_cases hl : t < k-x v
  · have hnot' : ¬ Neigh E (I t) v := fun h => by have := hs'.2.mp h; omega
    simp [digit2,hnot,hnot',hl]
  · have hyes := hs'.2.mpr (by omega)
    simp [digit2,hnot,hyes,hl]

/-- Even-order canonical summation, each factor a basic 2-cover. -/
theorem even_decomp (h : Nat) (I : Nat → V → Prop) (x : V → Nat)
    (hs : Spec E (2*h+2) h I x) : ∀ v, x v = sumDigits E I (h+1) v := by
  intro v
  have hb := (hs v).1
  by_cases hl : x v ≤ h
  · rw [low_digit_sum E _ _ _ I x v (Or.inr rfl) hs (by omega) hl,Nat.min_eq_right (by omega)]
  · by_cases hh : 2*h+2-h ≤ x v
    · rw [high_digit_sum E _ _ _ I x v (Or.inr rfl) hs (by omega) hh]
      omega
    · have hmid : x v = h+1 := by omega
      have he : sumDigits E I (h+1) v = h+1 := by
        apply nsum_middle
        intro t ht
        have hs' := (hs v).2 t (by omega)
        have hnot : ¬ I t v := fun hp => by have := hs'.1.mp hp; omega
        have hnot' : ¬ Neigh E (I t) v := fun hp => by have := hs'.2.mp hp; omega
        simp [digit2,hnot,hnot']
      omega

/-- Odd-order canonical summation, with the final original minimal cover. -/
theorem odd_decomp (h : Nat) (I : Nat → V → Prop) (x : V → Nat)
    (hs : Spec E (2*h+1) h I x) : ∀ v, x v = sumDigits E I h v + digit1 (I h) v := by
  intro v
  have hb := (hs v).1
  by_cases hl : x v ≤ h
  · have ht := ((hs v).2 h (by omega)).1.mpr hl
    rw [low_digit_sum E _ _ _ I x v (Or.inl rfl) hs (by omega) hl,Nat.min_eq_right hl]
    simp [digit1,ht]
  · have hhi : 2*h+1-h ≤ x v := by omega
    have ht : ¬ I h v := fun hp => hl (((hs v).2 h (by omega)).1.mp hp)
    rw [high_digit_sum E _ _ _ I x v (Or.inl rfl) hs (by omega) hhi]
    simp [digit1,ht]
    omega

/-- The first set after straightening an even pair is literally its intersection. -/
theorem pair_first_set (I J : V → Prop) (v : V) :
    Low (fun w => digit2 E I w + digit2 E J w) 0 v ↔ I v ∧ J v := by
  change digit2 E I v + digit2 E J v ≤ 0 ↔ I v ∧ J v
  constructor
  · intro h
    exact ⟨(digit2_zero E I v).mp (by omega),(digit2_zero E J v).mp (by omega)⟩
  · rintro ⟨hi,hj⟩
    rw [(digit2_zero E I v).mpr hi,(digit2_zero E J v).mpr hj]
    omega

/-- First set of an even/odd straightening pair. -/
theorem mixed_first_set (I M : V → Prop) (v : V) :
    Low (fun w => digit2 E I w + digit1 M w) 0 v ↔ I v ∧ M v := by
  unfold Low
  by_cases h : M v <;> simp [digit1,h,digit2_zero]

include sym in
/-- An arbitrary basic even pair has the canonical straightened two-factor sum. -/
theorem even_pair_straightens (I J : V → Prop) (hb : Basic E 4 (fun v => digit2 E I v + digit2 E J v)) :
    ∃ K L : V → Prop, (∀ v, K v ↔ I v ∧ J v) ∧ (∀ v, K v → L v) ∧
      Independent E K ∧ NoIsolated E K ∧ Independent E L ∧ NoIsolated E L ∧
      ∀ v, digit2 E I v + digit2 E J v = digit2 E K v + digit2 E L v := by
  let x : V → Nat := fun v => digit2 E I v + digit2 E J v
  obtain ⟨hc,hs⟩ := basic_to_chain E sym 4 1 x hb (Or.inr rfl)
  have hK := hc.2.1 0 (by omega)
  have hL := hc.2.1 1 (by omega)
  refine ⟨Low x 0,Low x 1, pair_first_set E I J,fun v hv => hc.2.2.1 0 1 (by omega) (by omega) v hv,hK.1,hK.2,hL.1,hL.2,?_⟩
  intro v
  have h := even_decomp E 1 (Low x) x hs v
  change _ = _ + _
  simpa [sumDigits,nsum] using h

include sym in
theorem mixed_pair_straightens (I M : V → Prop) (hb : Basic E 3 (fun v => digit2 E I v + digit1 M v)) :
    ∃ K N : V → Prop, (∀ v, K v ↔ I v ∧ M v) ∧ (∀ v, K v → N v) ∧
      Independent E K ∧ NoIsolated E K ∧ MaxIndependent E N ∧
      ∀ v, digit2 E I v + digit1 M v = digit2 E K v + digit1 N v := by
  let x : V → Nat := fun v => digit2 E I v + digit1 M v
  obtain ⟨hc,hs⟩ := basic_to_chain E sym 3 1 x hb (Or.inl rfl)
  have hK := hc.2.1 0 (by omega)
  refine ⟨Low x 0,Low x 1,mixed_first_set E I M,fun v hv => hc.2.2.1 0 1 (by omega) (by omega) v hv,hK.1,hK.2,hc.2.2.2 rfl,?_⟩
  intro v
  have h := odd_decomp E 1 (Low x) x hs v
  simpa [sumDigits,nsum] using h

include sym in
theorem chain_even_sum_basic (h : Nat) (I : Nat → V → Prop) (hc : Chain E (2*h+2) h I) :
    Basic E (2*h+2) (sumDigits E I (h+1)) ∧ Spec E (2*h+2) h I (sumDigits E I (h+1)) := by
  obtain ⟨x,hx,hs,_⟩ := chain_unique_basic E sym _ _ I hc
  have he : x = sumDigits E I (h+1) := funext (even_decomp E h I x hs)
  exact he ▸ ⟨hx,hs⟩

include sym in
theorem chain_odd_sum_basic (h : Nat) (I : Nat → V → Prop) (hc : Chain E (2*h+1) h I) :
    Basic E (2*h+1) (fun v => sumDigits E I h v + digit1 (I h) v) ∧
      Spec E (2*h+1) h I (fun v => sumDigits E I h v + digit1 (I h) v) := by
  obtain ⟨x,hx,hs,_⟩ := chain_unique_basic E sym _ _ I hc
  have he : x = fun v => sumDigits E I h v + digit1 (I h) v := funext (odd_decomp E h I x hs)
  exact he ▸ ⟨hx,hs⟩

include sym in
theorem odd_pair_straightens (M N : V → Prop) (hb : Basic E 2 (fun v => digit1 M v + digit1 N v)) :
    ∃ K : V → Prop, (∀ v, K v ↔ M v ∧ N v) ∧ Independent E K ∧ NoIsolated E K ∧
      ∀ v, digit1 M v + digit1 N v = digit2 E K v := by
  let x : V → Nat := fun v => digit1 M v + digit1 N v
  obtain ⟨hc,hs⟩ := basic_to_chain E sym 2 0 x hb (Or.inr rfl)
  have hK := hc.2.1 0 (by omega)
  refine ⟨Low x 0,?_,hK.1,hK.2,?_⟩
  · intro v
    change digit1 M v + digit1 N v ≤ 0 ↔ M v ∧ N v
    by_cases hm : M v <;> by_cases hn : N v <;> simp [digit1,hm,hn]
  · intro v
    simpa [sumDigits,nsum] using even_decomp E 0 (Low x) x hs v

end JetChains45

#print axioms JetChains45.digit2_basic
#print axioms JetChains45.digit1_basic
#print axioms JetChains45.even_decomp
#print axioms JetChains45.odd_decomp
#print axioms JetChains45.even_pair_straightens
#print axioms JetChains45.mixed_pair_straightens

#print axioms JetChains45.chain_even_sum_basic
#print axioms JetChains45.chain_odd_sum_basic
#print axioms JetChains45.odd_pair_straightens
