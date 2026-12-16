import Std

/-! Model-II partial shifted projection: universal finite-field moment extraction
and coefficient rigidity, plus the abstract geometric saturation step.
Field power sums and reduced polynomial interpolation are hypotheses of the
coefficient-extraction lemmas; the geometry and root bound are analytic.
No external solver or native computation is used. -/
namespace ModelIIPartial30
open Lean.Grind

section Moment
variable {R : Type} [Field R]

def sumOn (xs : List I) (f : I → R) : R :=
  match xs with
  | [] => 0
  | x :: tail => f x + sumOn tail f

theorem sumOn_zero (xs : List I) (f : I → R)
    (h : ∀ i ∈ xs, f i = 0) : sumOn xs f = 0 := by
  induction xs with
  | nil => rfl
  | cons x tail ih =>
    rw [sumOn, h x (by simp), ih (fun i hi => h i (by simp [hi]))]
    exact Semiring.add_zero 0

theorem sumOn_congr (xs : List I) (f g : I → R)
    (h : ∀ i ∈ xs, f i = g i) : sumOn xs f = sumOn xs g := by
  induction xs with
  | nil => rfl
  | cons x tail ih =>
    rw [sumOn, sumOn, h x (by simp), ih (fun i hi => h i (by simp [hi]))]

theorem sumOn_add (xs : List I) (f g : I → R) :
    sumOn xs (fun i => f i + g i) = sumOn xs f + sumOn xs g := by
  induction xs with
  | nil => change 0 = (0 : R) + 0; exact (Semiring.add_zero 0).symm
  | cons i tail ih =>
    simp only [sumOn, ih]
    grind

theorem sumOn_scale (xs : List I) (a : R) (f : I → R) :
    sumOn xs (fun i => a * f i) = a * sumOn xs f := by
  induction xs with
  | nil => simp [sumOn, Semiring.mul_zero]
  | cons i tail ih =>
    simp only [sumOn, ih, Semiring.left_distrib]

theorem sumOn_swap (xs : List I) (ys : List J) (f : I → J → R) :
    sumOn xs (fun i => sumOn ys (f i)) = sumOn ys (fun j => sumOn xs (fun i => f i j)) := by
  induction xs with
  | nil =>
    change 0 = sumOn ys (fun _ => 0)
    rw [sumOn_zero ys _ (by intros; rfl)]
  | cons x tail ih =>
    change sumOn ys (f x) + sumOn tail (fun i => sumOn ys (f i)) = _
    rw [ih, ← sumOn_add]
    rfl

theorem sumOn_unique [DecidableEq I] (xs : List I) (f : I → R) (i : I)
    (hn : xs.Nodup) (hi : i ∈ xs)
    (hz : ∀ j ∈ xs, j ≠ i → f j = 0) : sumOn xs f = f i := by
  induction xs with
  | nil => simp at hi
  | cons x tail ih =>
    have ht := List.nodup_cons.mp hn
    by_cases hxi : x = i
    · subst x
      rw [sumOn, sumOn_zero tail f]
      · exact Semiring.add_zero _
      · intro j hj
        exact hz j (by simp [hj]) (fun h => ht.1 (h ▸ hj))
    · have htail : i ∈ tail := by simpa [List.mem_cons, Ne.symm hxi] using hi
      rw [sumOn, hz x (by simp) hxi, ih ht.2 htail (fun j hj h => hz j (by simp [hj]) h)]
      rw [Semiring.add_comm, Semiring.add_zero]

def eval1 (q : Nat) (c : Nat → R) (x : R) : R :=
  sumOn (List.range q) (fun i => c i * x^i)

/-- Complementary moment of a reduced univariate polynomial in a binary
field is its coefficient. The supplied power-sum identity is exactly the
finite-field identity for powers below 2(q-1), including power zero. -/
theorem extract_coeff (q : Nat) (hq : 2 ≤ q) (xs : List R)
    (powerSum : ∀ d, d < 2*(q-1) →
      sumOn xs (fun x => x^d) = if d = q-1 then 1 else 0)
    (c : Nat → R) (j : Nat) (hj : j < q-1) :
    sumOn xs (fun x => x^j * eval1 q c x) = c (q-1-j) := by
  have he : sumOn xs (fun x => x^j * eval1 q c x) =
      sumOn (List.range q) (fun i => c i * sumOn xs (fun x => x^(j+i))) := by
    calc
      _ = sumOn xs (fun x => sumOn (List.range q) (fun i => x^j * (c i * x^i))) := by
        apply sumOn_congr
        intro x hx
        rw [eval1, ← sumOn_scale]
      _ = sumOn (List.range q) (fun i => sumOn xs (fun x => x^j * (c i * x^i))) := sumOn_swap _ _ _
      _ = _ := by
        apply sumOn_congr
        intro i hi
        rw [← sumOn_scale]
        apply sumOn_congr
        intro x hx
        rw [Semiring.pow_add]
        grind
  rw [he]
  have hi : q-1-j ∈ List.range q := List.mem_range.mpr (by omega)
  rw [sumOn_unique _ _ _ List.nodup_range hi]
  · rw [powerSum (j+(q-1-j)) (by omega)]
    have hj' : j+(q-1-j) = q-1 := by omega
    rw [ite_eq_left hj', Semiring.mul_one]
  · intro i hi' hne
    have hi'' := List.mem_range.mp hi'
    rw [powerSum (j+i) (by omega)]
    have hj' : j+i ≠ q-1 := by omega
    rw [ite_eq_right hj', Semiring.mul_zero]

def eval2 (q : Nat) (c : Nat → Nat → R) (a b : R) : R :=
  eval1 q (fun i => eval1 q (c i) b) a

/-- The two-variable moment extracts the complementary coefficient. -/
theorem extract_bivar (q : Nat) (hq : 2 ≤ q) (xs : List R)
    (powerSum : ∀ d, d < 2*(q-1) →
      sumOn xs (fun x => x^d) = if d = q-1 then 1 else 0)
    (c : Nat → Nat → R) (j t : Nat) (hj : j < q-1) (ht : t < q-1) :
    sumOn xs (fun a => sumOn xs (fun b => a^j * b^t * eval2 q c a b)) =
      c (q-1-j) (q-1-t) := by
  calc
    _ = sumOn xs (fun b => sumOn xs (fun a => a^j * b^t * eval2 q c a b)) := sumOn_swap _ _ _
    _ = sumOn xs (fun b => b^t * sumOn xs (fun a => a^j * eval2 q c a b)) := by
      apply sumOn_congr
      intro b hb
      rw [← sumOn_scale]
      apply sumOn_congr
      intro a ha
      grind
    _ = sumOn xs (fun b => b^t * eval1 q (c (q-1-j)) b) := by
      apply sumOn_congr
      intro b hb
      have he := extract_coeff q hq xs powerSum (fun i => eval1 q (c i) b) j hj
      exact congrArg (fun z : R => b^t * z) he
    _ = _ := extract_coeff q hq xs powerSum _ t ht

/-- Positive-x-degree spatial moments force all bivariate coefficients
of total degree >= q to vanish, with the single exception a^m c^m.
This is the actual coefficient pattern of the model-II direction parity
function, not an enumerated scalar example. -/
theorem degree_exception (m : Nat) (hm : 2 ≤ m) (xs : List R)
    (powerSum : ∀ d, d < 2*(2*m-1) →
      sumOn xs (fun x => x^d) = if d = 2*m-1 then 1 else 0)
    (c : Nat → Nat → R)
    (mom : ∀ j t, j+t ≤ 2*m-2 →
      sumOn xs (fun a => sumOn xs (fun b => a^j * b^t * eval2 (2*m) c a b)) =
        if j=m-1 ∧ t=m-1 then 1 else 0)
    (i l : Nat) (hi : i < 2*m) (hl : l < 2*m) (hs : 2*m ≤ i+l) :
    c i l = if i=m ∧ l=m then 1 else 0 := by
  let j := 2*m-1-i
  let t := 2*m-1-l
  have hj : j < 2*m-1 := by dsimp [j]; omega
  have ht : t < 2*m-1 := by dsimp [t]; omega
  have hsum : j+t ≤ 2*m-2 := by dsimp [j,t]; omega
  have he := extract_bivar (2*m) (by omega) xs powerSum c j t hj ht
  have hj' : 2*m-1-j = i := by dsimp [j]; omega
  have ht' : 2*m-1-t = l := by dsimp [t]; omega
  rw [hj', ht'] at he
  rw [mom j t hsum] at he
  have hiff : (j=m-1 ∧ t=m-1) ↔ (i=m ∧ l=m) := by dsimp [j,t]; omega
  by_cases h : i=m ∧ l=m
  · simp [h, hiff.mpr h] at he ⊢
    exact he.symm
  · have hn : ¬ (j=m-1 ∧ t=m-1) := fun hjt => h (hiff.mp hjt)
    simp [h, hn] at he ⊢
    exact he.symm
end Moment

/-- If a positive exponent below m is in the support of a reduced binary
polynomial of degree at most m over a field with q=2m, its double is
also in the support. Repeated doubling must reach m exactly. This is
stated as a support lemma, independently of any field representation. -/
theorem doubling_reaches_top (m : Nat) (S : Nat → Prop)
    (bound : ∀ e, S e → e ≤ m)
    (closed : ∀ e, 0 < e → e < m → S e → S (2*e)) :
    ∀ e, 0 < e → S e → ∃ n : Nat, e*2^n = m := by
  have aux : ∀ d : Nat, ∀ e, m-e=d → 0 < e → S e → ∃ n : Nat, e*2^n=m := by
    intro d
    induction d using Nat.strongRecOn with
    | ind d ih =>
      intro e he hp hs
      have hb := bound e hs
      by_cases ht : e=m
      · exact ⟨0, by simpa using ht⟩
      · have hlt : e<m := by omega
        have hs2 := closed e hp hlt hs
        have hb2 := bound (2*e) hs2
        obtain ⟨n, hn⟩ := ih (m-2*e) (by omega) (2*e) rfl (by omega) hs2
        refine ⟨n+1, ?_⟩
        rw [Nat.pow_succ']
        calc
          e * (2 * 2^n) = (2*e)*2^n := by ac_rfl
          _ = m := hn
  intro e hp hs
  exact aux (m-e) e rfl hp hs

/-- Equality of an affine trace row's linearized coefficients is enough
for the saturation step: the top coefficient identifies its label. -/
theorem constant_row_label {A : Type} (L : A → Prop) (b : A → A) (b0 : A)
    (constant : ∀ a, L a → b a = b0)
    (two : ∃ a a', L a ∧ L a' ∧ a ≠ a' ∧ b a = a ∧ b a' = a') : False := by
  obtain ⟨a,a',ha,ha',hne,h1,h2⟩ := two
  exact hne (h1.symm.trans ((constant a ha).trans ((constant a' ha').symm.trans h2)))

/-- Counting saturation: if the total incidence is exactly its baseline
and nonsecants add any positive incidence, equality fails. -/
theorem saturation_no_extra (m q tang sec extra : Nat)
    (hbase : tang+2*sec=q*m) (htotal : tang+2*sec+extra=q*m) : extra=0 := by omega

/-- At odd vertical multiplicity the direction parity is prescribed by
the trace of the sum of the u labels. Here A is the trace-one group size,
r the common secant multiplicity, and the two products are the group
sizes as multiples of their line intersection sizes. -/
theorem odd_trace_parity (k A r s t : Nat) (hk : k%2=1)
    (h0 : k=A+r*s) (h1 : A=(r+1)*t) : r%2=1-A%2 := by
  have hr := Nat.mod_two_eq_zero_or_one r
  rcases hr with hr | hr
  · have h : (r*s)%2=0 := by rw [Nat.mul_mod, hr]; simp
    omega
  · have hh : (r+1)%2=0 := by omega
    have h : ((r+1)*t)%2=0 := by rw [Nat.mul_mod, hh]; simp
    omega

/-- If both trace classes have positive occupancy and the trace-one
class contains only one shifted-parabola type, its occupied lines
have size at most two, forcing r=1. -/
theorem isolated_type_pairing (r : Nat) (hpos : 1 ≤ r)
    (hcap : r+1 ≤ 2) : r=1 := by omega

#print axioms extract_coeff
#print axioms extract_bivar
#print axioms degree_exception
#print axioms doubling_reaches_top
#print axioms constant_row_label
#print axioms saturation_no_extra
#print axioms odd_trace_parity
#print axioms isolated_type_pairing
end ModelIIPartial30
