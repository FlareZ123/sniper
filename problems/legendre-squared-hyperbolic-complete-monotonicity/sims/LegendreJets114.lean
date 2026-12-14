import Lean

/-! Independent normalized Taylor-jet algebra for the Legendre curvature.
    Analytic input is explicit: smoothness, the product rule for Taylor jets,
    the integral average and first-zero principle. No real calculus is claimed
    to be formalized in this core-only toolchain. -/
namespace LegendreJets114
open Lean.Grind Std
set_option warningAsError true
attribute [local instance] Semiring.natCast

section Algebra
variable {R : Type} [CommRing R]

-- Cauchy multiplication of signed Taylor jets, with factorial normalization.
def conv (a b : Nat → R) (n : Nat) : R :=
  ((List.range (n+1)).map fun j => a j*b (n-j)).sum

def tail (a b : Nat → R) (n : Nat) : R :=
  ((List.range n).map fun j => a (j+1)*b (n-(j+1))).sum

theorem conv_split (a b : Nat → R) (n : Nat) :
    conv a b n = a 0*b n+tail a b n := by
  unfold conv tail
  rw [List.range_succ_eq_map, List.map_cons, List.sum_cons, List.map_map]
  simp only [Nat.sub_zero, Function.comp_def]

private theorem sum_neg_map (l : List Nat) (u : Nat → R) :
    (l.map fun j => -u j).sum = -(l.map u).sum := by
  induction l with
  | nil => simp; grind
  | cons j l ih =>
    simp only [List.map_cons, List.sum_cons, ih]
    grind

-- At a center t, M(t-u) has constant m and higher coefficients
-- -(A_j+F_j)/(j+1)-B_(j+1). Here w_j=1/(j+1).
def mJet (m : R) (w A F B : Nat → R) : Nat → R
  | 0 => m
  | j+1 => -((A j+F j)*w j+B (j+1))

def mTail (w A F B : Nat → R) (n : Nat) : R :=
  ((List.range n).map fun j => ((A j+F j)*w j+B (j+1))*F (n-(j+1))).sum

theorem m_conv (m : R) (w A F B : Nat → R) (n : Nat) :
    conv (mJet m w A F B) F n = m*F n-mTail w A F B n := by
  rw [conv_split]
  unfold tail mTail
  simp only [mJet, Ring.neg_mul, sum_neg_map, Ring.sub_eq_add_neg]

-- Raw signed-Taylor coefficient identity of 2tG' + MG = CA,
-- where D_n is the ordinary derivative of the normalized signed jet F_n.
-- The result verifies the noncircular tail and every coefficient's sign.
theorem signed_identity (t m : R) (n : Nat) (w A F B C D : Nat → R)
    (raw : 2*t*D n+2*(Nat.cast n : R)*F n+conv (mJet m w A F B) F n = conv C A n) :
    2*t*D n+(2*(Nat.cast n : R)+m)*F n = C 0*A n+tail C A n+mTail w A F B n := by
  rw [m_conv, conv_split] at raw
  grind

end Algebra

section Ordered
variable {R : Type} [Field R] [LE R] [LT R]
  [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

omit [LawfulOrderLT R] in
private theorem add_nn {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b) : 0 ≤ a+b := by
  have h := OrderedAdd.add_le_left ha b
  rw [AddCommMonoid.zero_add] at h
  exact Std.le_trans hb h

private theorem add_np {a b : R} (ha : 0 ≤ a) (hb : 0 < b) : 0 < a+b := by
  have h := OrderedAdd.add_le_left ha b
  rw [AddCommMonoid.zero_add] at h
  exact Std.lt_of_lt_of_le hb h

omit [LawfulOrderLT R] in
private theorem sum_nn (xs : List R) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    rw [List.sum_cons]
    exact add_nn (h a (by simp)) (ih (fun x hx => h x (by simp [hx])))

private theorem sum_pos (xs : List R) (h : ∀ x ∈ xs, 0 ≤ x)
    (hp : ∃ x ∈ xs, 0 < x) : 0 < xs.sum := by
  induction xs with
  | nil => simp at hp
  | cons a xs ih =>
    rw [List.sum_cons]
    obtain ⟨x, hx, hp⟩ := hp
    have H : ∀ x ∈ xs, 0 ≤ x := fun x hx => h x (by simp [hx])
    rcases List.mem_cons.mp hx with heq | hm
    · subst x
      rw [Semiring.add_comm]
      exact add_np (sum_nn xs H) hp
    · exact add_np (h a (by simp)) (ih H ⟨x,hm,hp⟩)

def invWeight (j : Nat) : R := ((Nat.cast j : R)+1)⁻¹

theorem weight_pos (j : Nat) : 0 < (invWeight j : R) := by
  apply Field.IsOrdered.inv_pos_iff.mpr
  exact add_np OrderedRing.natCast_nonneg OrderedRing.zero_lt_one

theorem tails_nonneg (A F B C : Nat → R) (n : Nat)
    (hA : ∀ j < n, 0 ≤ A j) (hF : ∀ j < n, 0 ≤ F j)
    (hB : ∀ j, 0 ≤ B j) (hC : ∀ j, 0 ≤ C j) :
    0 ≤ tail C A n+mTail invWeight A F B n := by
  apply add_nn
  · unfold tail
    apply sum_nn
    intro x hx
    obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hx
    have hjn := List.mem_range.mp hj
    exact OrderedRing.mul_nonneg (hC _) (hA _ (by omega))
  · unfold mTail
    apply sum_nn
    intro x hx
    obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hx
    have hjn := List.mem_range.mp hj
    exact OrderedRing.mul_nonneg
      (add_nn (OrderedRing.mul_nonneg (add_nn (hA j hjn) (hF j hjn))
        (Std.le_of_lt (weight_pos j))) (hB _)) (hF _ (by omega))

theorem origin_tail_pos (A F B C : Nat → R) (n : Nat) (hn : 0<n)
    (hA : ∀ j < n, 0 < A j) (hF : ∀ j < n, 0 < F j)
    (hB : ∀ j, 0 ≤ B j) (hC : ∀ j, 0 ≤ C j) :
    0 < tail C A n+mTail invWeight A F B n := by
  apply add_np
  · unfold tail
    apply sum_nn
    intro x hx
    obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hx
    have hjn := List.mem_range.mp hj
    exact OrderedRing.mul_nonneg (hC _) (Std.le_of_lt (hA _ (by omega)))
  · unfold mTail
    apply sum_pos
    · intro x hx
      obtain ⟨j,hj,rfl⟩ := List.mem_map.mp hx
      have hjn := List.mem_range.mp hj
      exact OrderedRing.mul_nonneg
        (add_nn (OrderedRing.mul_nonneg (add_nn (Std.le_of_lt (hA j hjn))
          (Std.le_of_lt (hF j hjn))) (Std.le_of_lt (weight_pos j))) (hB _))
        (Std.le_of_lt (hF _ (by omega)))
    · refine ⟨_, List.mem_map.mpr ⟨0,List.mem_range.mpr hn,rfl⟩,?_⟩
      apply OrderedRing.mul_pos _ (hF _ (by omega))
      rw [Semiring.add_comm]
      exact add_np (hB _) (OrderedRing.mul_pos
        (add_np (Std.le_of_lt (hA 0 hn)) (hF 0 hn)) (weight_pos 0))

-- At origin, A_n=F_n/(2n+1), C_0=M=1. For n>0,
-- the actual coefficient (2n+1)-(2n+1)^(-1) is strictly positive.
theorem origin_factor (q : R) (hq : 1<q) : 0<q-q⁻¹ := by
  have hp := Std.lt_trans (OrderedRing.zero_lt_one (R:=R)) hq
  have hqq := OrderedRing.mul_lt_mul_of_pos_right hq hp
  rw [Semiring.one_mul] at hqq
  have hh : (1:R)<q*q := Std.lt_trans hq hqq
  have hinv := (Field.IsOrdered.mul_inv_lt_iff_lt_mul (1:R) q hp).mpr hh
  rw [Semiring.one_mul] at hinv
  exact OrderedAdd.sub_pos_iff.mpr hinv

theorem all_origin (A F B C : Nat → R)
    (hbase : 0 < F 0) (hC : ∀ j, 0≤C j) (hB : ∀ j, 0≤B j)
    (havg : ∀ j, A j=F j*(2*(Nat.cast j : R)+1)⁻¹)
    (hrec : ∀ j, 0<j → ((2*(Nat.cast j : R)+1)-(2*(Nat.cast j : R)+1)⁻¹)*F j =
      tail C A j+mTail invWeight A F B j) : ∀ j, 0<F j := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hn : n=0
    · simpa only [hn] using hbase
    · have hnp : 0<n := by omega
      have hA : ∀ j<n, 0<A j := by
        intro j hj
        rw [havg]
        apply OrderedRing.mul_pos (ih j hj)
        apply Field.IsOrdered.inv_pos_iff.mpr
        exact add_np (OrderedRing.mul_nonneg (by grind) OrderedRing.natCast_nonneg) OrderedRing.zero_lt_one
      have hp := origin_tail_pos A F B C n hnp hA ih hB hC
      rw [← hrec n hnp] at hp
      have hq : (1:R)<2*(Nat.cast n : R)+1 := by
        obtain ⟨k,rfl⟩ : ∃ k, n=k+1 := ⟨n-1,by omega⟩
        rw [Semiring.natCast_succ]
        have hcast : 0 ≤ (Nat.cast k : R) := OrderedRing.natCast_nonneg
        grind
      rcases OrderedRing.mul_pos_iff.mp hp with ⟨_,h⟩ | ⟨h,_⟩
      · exact h
      · exact False.elim (Std.not_lt_of_ge (Std.le_of_lt (origin_factor _ hq)) h)

-- The endpoint recurrence is not a further independent assumption:
-- substitute t=0 into the same signed Taylor identity and use the exact
-- average A_n(0)=F_n(0)/(2n+1).
theorem origin_from_raw (A F B C D : Nat → R)
    (hbase : 0 < F 0) (hC : ∀ j, 0≤C j) (hB : ∀ j, 0≤B j)
    (hc0 : C 0=1)
    (havg : ∀ j, A j=F j*(2*(Nat.cast j:R)+1)⁻¹)
    (raw : ∀ j, 2*0*D j+2*(Nat.cast j:R)*F j+
        conv (mJet 1 invWeight A F B) F j = conv C A j) :
    ∀ j, 0<F j := by
  apply all_origin A F B C hbase hC hB havg
  intro j hj
  have h := signed_identity 0 1 j invWeight A F B C D (raw j)
  rw [hc0, Semiring.one_mul, havg j] at h
  grind

-- The analytic first-zero and positive-average implications are stated
-- explicitly; the algebra above is independent of derivative order.
theorem global_signs (A F B C D : Nat → R → R) (M : R → R)
    (hC : ∀ j t, 0<t → 0≤C j t) (hC0 : ∀ t, 0<t → 0<C 0 t)
    (hB : ∀ j t, 0<t → 0≤B j t) (hinit : ∀ j, 0<F j 0)
    (firstZero : ∀ j, 0<F j 0 → ¬ (∀ t, 0≤t → 0<F j t) →
       ∃ T, 0<T ∧ F j T=0 ∧ D j T≤0 ∧ (∀ s, 0≤s → s<T → 0<F j s))
    (avg : ∀ j T, 0<T → (∀ s, 0≤s → s<T → 0<F j s) → 0<A j T)
    (raw : ∀ n t, 0<t →
       2*t*D n t+2*(Nat.cast n : R)*F n t+
          conv (mJet (M t) invWeight (fun j=>A j t) (fun j=>F j t) (fun j=>B j t)) (fun j=>F j t) n =
          conv (fun j=>C j t) (fun j=>A j t) n) :
    ∀ j t, 0≤t → 0<F j t := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    apply Classical.byContradiction
    intro bad
    obtain ⟨T,hT,hz,hD,hbefore⟩ := firstZero n (hinit n) bad
    have hF : ∀ j<n, 0≤F j T := fun j hj => Std.le_of_lt (ih j hj T (Std.le_of_lt hT))
    have hA : ∀ j<n, 0≤A j T := fun j hj => Std.le_of_lt (avg j T hT (fun s hs _ => ih j hj s hs))
    have ht := tails_nonneg (fun j=>A j T) (fun j=>F j T) (fun j=>B j T) (fun j=>C j T) n hA hF
      (fun j=>hB j T hT) (fun j=>hC j T hT)
    have hp := add_np ht (OrderedRing.mul_pos (hC0 T hT) (avg n T hT hbefore))
    rw [Semiring.add_comm] at hp
    have eq := signed_identity T (M T) n invWeight (fun j=>A j T) (fun j=>F j T)
      (fun j=>B j T) (fun j=>C j T) (fun j=>D j T) (raw n T hT)
    rw [Semiring.add_assoc] at eq
    rw [← eq, hz, Semiring.mul_zero, Semiring.add_zero] at hp
    have htwo : (0:R)<2 := by grind
    have hprod := OrderedRing.mul_pos htwo hT
    rcases OrderedRing.mul_pos_iff.mp hp with ⟨_,h⟩ | ⟨h,_⟩
    · exact Std.not_lt_of_ge hD h
    · exact Std.not_lt_of_ge (Std.le_of_lt hprod) h

-- Combined theorem: raw normalized jet equations including the regular
-- endpoint, the exact endpoint average, and analytic bridge hypotheses.
-- No signed-tail recurrence or initial hierarchy is assumed.
theorem all_orders (A F B C D : Nat → R → R) (M : R → R)
    (hbase : 0<F 0 0) (hm0 : M 0=1) (hc0 : C 0 0=1)
    (hC : ∀ j t, 0≤t → 0≤C j t) (hC0 : ∀ t, 0<t → 0<C 0 t)
    (hB : ∀ j t, 0≤t → 0≤B j t)
    (havg0 : ∀ j, A j 0=F j 0*(2*(Nat.cast j:R)+1)⁻¹)
    (firstZero : ∀ j, 0<F j 0 → ¬ (∀ t, 0≤t → 0<F j t) →
       ∃ T, 0<T ∧ F j T=0 ∧ D j T≤0 ∧ (∀ s, 0≤s → s<T → 0<F j s))
    (avg : ∀ j T, 0<T → (∀ s, 0≤s → s<T → 0<F j s) → 0<A j T)
    (raw : ∀ n t, 0≤t →
       2*t*D n t+2*(Nat.cast n:R)*F n t+
          conv (mJet (M t) invWeight (fun j=>A j t) (fun j=>F j t) (fun j=>B j t)) (fun j=>F j t) n =
          conv (fun j=>C j t) (fun j=>A j t) n) :
    ∀ j t, 0≤t → 0<F j t := by
  have hzero : (0:R)≤0 := Std.le_refl 0
  have hinit := origin_from_raw (fun j=>A j 0) (fun j=>F j 0) (fun j=>B j 0)
    (fun j=>C j 0) (fun j=>D j 0) hbase (fun j=>hC j 0 hzero)
    (fun j=>hB j 0 hzero) hc0 havg0 (fun j=>by
      have H := raw j 0 hzero
      rw [hm0] at H
      exact H)
  exact global_signs A F B C D M (fun j t ht=>hC j t (Std.le_of_lt ht)) hC0
    (fun j t ht=>hB j t (Std.le_of_lt ht)) hinit firstZero avg
    (fun j t ht=>raw j t (Std.le_of_lt ht))

end Ordered

#print axioms conv_split
#print axioms m_conv
#print axioms signed_identity
#print axioms all_origin
#print axioms origin_from_raw
#print axioms global_signs
#print axioms all_orders
end LegendreJets114
