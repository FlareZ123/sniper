import Std

/- Finite counting, slice and descent checks for mixed-rank-one-agent13.md.
   No affine-space library is assumed: the geometric cardinality/surjectivity
   facts and the two cited finite-field theorems are analytic hypotheses.
   A graph is represented by its actual (possibly partial) label function. -/
namespace MixedRankOne13

def labelsAt {X : Type} {q : Nat}
    (bs : List (X → Option (Fin q))) (x : X) : List (Fin q) :=
  bs.filterMap (fun b => b x)

def Regular {X : Type} {q : Nat} (bs : List (X → Option (Fin q))) : Prop :=
  ∀ x, (labelsAt bs x).Nodup ∧
    ((labelsAt bs x).length = 0 ∨ (labelsAt bs x).length = q)

def sliceGraph {X : Type} {q : Nat} (mask : X → Bool)
    (b : X → Option (Fin q)) (x : X) : Option (Fin q) :=
  if mask x then b x else none

theorem labels_slice {X : Type} {q : Nat} (mask : X → Bool)
    (bs : List (X → Option (Fin q))) (x : X) :
    labelsAt (bs.map (sliceGraph mask)) x =
      if mask x then labelsAt bs x else [] := by
  induction bs with
  | nil => simp [labelsAt]
  | cons b bs ih =>
    cases h : mask x <;> cases hb : b x <;>
      simp [labelsAt, sliceGraph, h, hb] at ih ⊢ <;> exact ih

theorem regular_slice {X : Type} {q : Nat} (mask : X → Bool)
    (bs : List (X → Option (Fin q))) (h : Regular bs) :
    Regular (bs.map (sliceGraph mask)) := by
  intro x
  rw [labels_slice]
  cases hx : mask x
  · simp
  · exact h x

theorem count_or_le {X : Type} (u : List X) (p r : X → Bool) :
    u.countP (fun x => p x || r x) ≤ u.countP p + u.countP r := by
  induction u with
  | nil => simp
  | cons a u ih =>
    simp only [List.countP_cons]
    cases hp : p a <;> cases hr : r a <;> simp [hp, hr] <;> omega

theorem count_union_le {X : Type} (u : List X) (ps : List (X → Bool)) :
    u.countP (fun x => ps.any (fun p => p x)) ≤
      (ps.map (fun p => u.countP p)).sum := by
  induction ps with
  | nil =>
    simp only [List.any_nil, List.map_nil, List.sum_nil]
    have h : u.countP (fun _ => false) = 0 := by
      exact List.countP_eq_zero.mpr (by simp)
    omega
  | cons p ps ih =>
    simp only [List.any_cons, List.map_cons, List.sum_cons]
    have hc := count_or_le u p (fun x => ps.any (fun r => r x))
    omega

theorem sum_count_le {X : Type} (u : List X) (ps : List (X → Bool)) (C : Nat)
    (h : ∀ p ∈ ps, u.countP p ≤ C) :
    (ps.map (fun p => u.countP p)).sum ≤ ps.length * C := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht := ih (fun r hr => h r (by simp [hr]))
    simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.succ_mul]
    omega

theorem avoid_union {X : Type} (u : List X) (ps : List (X → Bool)) (q C : Nat)
    (hC : 0 < C) (hu : u.length = q*C) (hp : ps.length < q)
    (h : ∀ p ∈ ps, u.countP p ≤ C) :
    ∃ x ∈ u, ∀ p ∈ ps, p x = false := by
  have hc := count_union_le u ps
  have hs := sum_count_le u ps C h
  have hl := Nat.mul_lt_mul_of_pos_right hp hC
  have hb : u.countP (fun x => ps.any (fun p => p x)) < u.length := by omega
  apply Classical.byContradiction
  intro hn
  have ha : ∀ x ∈ u, ps.any (fun p => p x) = true := by
    intro x hx
    cases hh : ps.any (fun p => p x)
    · exfalso
      apply hn
      refine ⟨x, hx, ?_⟩
      intro p hp'
      have hne := (List.any_eq_false.mp hh) p hp'
      cases hpx : p x
      · rfl
      · exact False.elim (hne hpx)
    · rfl
  have he := List.countP_eq_length.mpr ha
  omega

theorem low_mass_max_weight (q m a : Nat)
    (hq : 2 ≤ q) (hm : m < q*q-q+1)
    (hcover : q*q ≤ m + (q-1)*a) : 2 ≤ a := by
  apply Classical.byContradiction
  intro hn
  have ha : a ≤ 1 := by omega
  have hh := Nat.mul_le_mul_left (q-1) ha
  rw [Nat.mul_one] at hh
  have hqq : q ≤ q*q := by
    have h := Nat.mul_le_mul_left q (show 1 ≤ q by omega)
    simpa using h
  omega

theorem both_high_budget (q r n : Nat)
    (hr : 2 ≤ r) (hweight : 2*r ≤ q) (hn : n ≤ 2*(r-1)) : n < q := by omega

theorem line_high_budget (q r n : Nat)
    (hr : 2 ≤ r) (hweight : 2*r ≤ q) (hn : n ≤ r-1) : n < q := by omega

theorem few_maxima (q n A X m : Nat) (hn : n ≤ q)
    (hAX : A + X = n*q) (hX : q ≤ X)
    (hm : A + (q-n+1)*X ≤ m) : q*q ≤ m := by
  have hmul := Nat.mul_le_mul_left (q-n) hX
  have he : n*q + (q-n)*q = q*q := by
    rw [← Nat.add_mul, Nat.add_sub_of_le hn]
  rw [Nat.add_mul, Nat.one_mul] at hm
  omega

theorem large_point_tail (q N d m : Nat) (hq : 1 ≤ q)
    (hN : q*(q+1) ≤ 2*N) (hd : q ≤ 2*d)
    (hm : m = N+(q-1)*d) : q*q ≤ m := by
  have hh := Nat.mul_le_mul_left (q-1) hd
  have h2 : (q-1)*(2*d) = 2*((q-1)*d) := by ac_rfl
  rw [h2] at hh
  have hbase : q*(q+1)+(q-1)*q = 2*(q*q) := by
    rw [Nat.mul_add, Nat.mul_one, Nat.sub_mul, Nat.one_mul]
    have hqq : q ≤ q*q := by
      have h := Nat.mul_le_mul_left q hq
      simpa using h
    omega
  omega

theorem compress_tail (q S d m m' : Nat) (hq : 1 ≤ q)
    (hm : m = S+q*d) (hm' : m' ≤ S+d) : m' ≤ m := by
  have h := Nat.mul_le_mul_right d hq
  rw [Nat.one_mul] at h
  omega

-- Abstract descent combines exactly the geometric slice and terminal lemmas.
-- The local obligations are hypotheses, not claimed Lean theorems about fields.
theorem crossing_descent {C : Type} (mass dimSum : C → Nat)
    (crossing terminal : C → Prop) (T : Nat)
    (end_bound : ∀ c, crossing c → terminal c → T ≤ mass c)
    (slice : ∀ c, crossing c → ¬terminal c → mass c < T →
      ∃ c', crossing c' ∧ mass c' ≤ mass c ∧ dimSum c' < dimSum c) :
    ∀ c, crossing c → T ≤ mass c := by
  intro c
  have h : ∀ n : Nat, ∀ a : C, dimSum a = n → crossing a → T ≤ mass a := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro a ha hc
      by_cases ht : terminal a
      · exact end_bound a hc ht
      · apply Classical.byContradiction
        intro hn
        have hlt : mass a < T := by omega
        obtain ⟨a', hc', hm', hd'⟩ := slice a hc ht hlt
        have hdim : dimSum a' < n := by omega
        have hT := ih (dimSum a') hdim a' rfl hc'
        omega
  exact h (dimSum c) c rfl

theorem sum_component_lower (ms : List Nat) (T : Nat)
    (h : ∀ m ∈ ms, T ≤ m) : ms.length*T ≤ ms.sum := by
  induction ms with
  | nil => simp
  | cons m ms ih =>
    have hm := h m (by simp)
    have ht := ih (fun a ha => h a (by simp [ha]))
    simp only [List.length_cons, Nat.succ_mul, List.sum_cons]
    omega

theorem sum_component_bound (ms : List Nat) (k T : Nat)
    (h : ∀ m ∈ ms, T ≤ m) (hk : k ≤ ms.length) : k*T ≤ ms.sum := by
  exact Nat.le_trans (Nat.mul_le_mul_right T hk) (sum_component_lower ms T h)

theorem slope_bound (q k T m : Nat) (hq : 1 ≤ q) (hk : 1 ≤ k)
    (hm : k*T ≤ m) :
    ((q-1)*T)*((q-1)*k+1) ≤ ((q-1)*m)*q := by
  have hden : (q-1)*k+1 ≤ q*k := by
    rw [Nat.sub_mul, Nat.one_mul]
    have h := Nat.mul_le_mul_right k hq
    rw [Nat.one_mul] at h
    omega
  have h1 := Nat.mul_le_mul_left ((q-1)*T) hden
  have h2 := Nat.mul_le_mul_left (q-1) hm
  have h3 := Nat.mul_le_mul_right q h2
  have he : (q-1)*T*(q*k) = (q-1)*(k*T)*q := by ac_rfl
  rw [he] at h1
  exact Nat.le_trans h1 h3

theorem prime_slope_p3 : (3-1)*(3*3-3+1) = 14 := by decide
theorem square_slopes : (9-1)*57 = 9*50+6 ∧
    (25-1)*505 = 5*2424 ∧ (49-1)*2065 = 7*14160 := by decide

#print axioms labels_slice
#print axioms regular_slice
#print axioms count_or_le
#print axioms count_union_le
#print axioms sum_count_le
#print axioms avoid_union
#print axioms low_mass_max_weight
#print axioms both_high_budget
#print axioms line_high_budget
#print axioms few_maxima
#print axioms large_point_tail
#print axioms compress_tail
#print axioms crossing_descent
#print axioms sum_component_lower
#print axioms sum_component_bound
#print axioms slope_bound
#print axioms prime_slope_p3
#print axioms square_slopes
end MixedRankOne13
