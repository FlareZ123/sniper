import Std

set_option warningAsError true

namespace FullereneArbitraryRoot51

/-- Integer triangular axial coordinates scaled by 3. -/
def Q (a b : Int) : Int := a*a + a*b + b*b

theorem radial_plus (a b : Int) :
    Q (a+1) (b+1) + Q (a+1) (b-2) + Q (a-2) (b+1) = 3*Q a b + 9 := by
  simp [Q]
  grind

theorem radial_minus (a b : Int) :
    Q (a-1) (b-1) + Q (a-1) (b+2) + Q (a+2) (b-1) = 3*Q a b + 9 := by
  simp [Q]
  grind

theorem rotate (a b : Int) : Q (-b) (a+b) = Q a b := by
  simp [Q]
  grind

/-- Absorb at the first state outside the active set. Each state retains
    exactly three equally weighted choices, including at absorption. -/
def next {V : Type} (s : V → Fin 3 → V) (active : V → Bool) (x : V) (i : Fin 3) : V :=
  if active x then s x i else x

def mass {V : Type} (s : V → Fin 3 → V) (active : V → Bool) (q : V → Nat) : Nat → V → Nat
  | 0, x => q x
  | t+1, x => mass s active q t (next s active x 0) +
              mass s active q t (next s active x 1) +
              mass s active q t (next s active x 2)

/-- Sum of stopped durations across all 3^t branch words. -/
def work {V : Type} (s : V → Fin 3 → V) (active : V → Bool) : Nat → V → Nat
  | 0, _ => 0
  | t+1, x => (if active x then 3^(t+1) else 0) +
              work s active t (next s active x 0) +
              work s active t (next s active x 1) +
              work s active t (next s active x 2)

/-- Count of branch words that remain active at the terminal time. -/
def survivors {V : Type} (s : V → Fin 3 → V) (active : V → Bool) : Nat → V → Nat
  | 0, x => if active x then 1 else 0
  | t+1, x => survivors s active t (next s active x 0) +
              survivors s active t (next s active x 1) +
              survivors s active t (next s active x 2)

theorem next_drift {V : Type} (s : V → Fin 3 → V) (active : V → Bool) (q : V → Nat)
    (h : ∀ x, active x = true → q (s x 0) + q (s x 1) + q (s x 2) = 3*q x + 9) (x : V) :
    q (next s active x 0) + q (next s active x 1) + q (next s active x 2) =
    3*q x + (if active x then 9 else 0) := by
  cases hx : active x
  · simp [next, hx]; omega
  · simpa [next, hx] using h x hx

/-- The exact stopped martingale identity, without real probability or optional
    stopping axioms: multiply E Q(X_(t∧τ)) = Q(x)+3 E(t∧τ) by 3^t. -/
theorem stopped_drift {V : Type} (s : V → Fin 3 → V) (active : V → Bool) (q : V → Nat)
    (h : ∀ x, active x = true → q (s x 0) + q (s x 1) + q (s x 2) = 3*q x + 9)
    (t : Nat) (x : V) : mass s active q t x = 3^t*q x + 3*work s active t x := by
  induction t generalizing x with
  | zero => simp [mass, work]
  | succ t ih =>
    simp only [mass, work, ih]
    have hd := next_drift s active q h x
    have H : 3^t * (q (next s active x 0) + q (next s active x 1) + q (next s active x 2)) =
      3^t * (3*q x + (if active x then 9 else 0)) := congrArg (fun y => 3^t*y) hd
    cases hx : active x <;>
      simp only [hx, Bool.false_eq_true, ite_false, ite_true, Nat.mul_add, Nat.pow_succ,
        Nat.mul_assoc, Nat.mul_zero] at H ⊢ <;> omega

theorem mass_le {V : Type} (s : V → Fin 3 → V) (active : V → Bool) (q : V → Nat)
    (B : Nat) (h : ∀ x, q x ≤ B) (t : Nat) (x : V) :
    mass s active q t x ≤ 3^t*B := by
  induction t generalizing x with
  | zero => simpa [mass] using h x
  | succ t ih =>
    simp only [mass, Nat.pow_succ]
    have h0 := ih (next s active x 0)
    have h1 := ih (next s active x 1)
    have h2 := ih (next s active x 2)
    rw [Nat.mul_assoc, Nat.mul_comm 3 B, ← Nat.mul_assoc]
    omega

theorem survivor_le {V : Type} (s : V → Fin 3 → V) (active : V → Bool) (t : Nat) (x : V) :
    survivors s active t x ≤ 3^t := by
  induction t generalizing x with
  | zero => cases hx : active x <;> simp [survivors, hx]
  | succ t ih =>
    simp only [survivors, Nat.pow_succ]
    have h0 := ih (next s active x 0)
    have h1 := ih (next s active x 1)
    have h2 := ih (next s active x 2)
    omega

theorem survivor_inactive {V : Type} (s : V → Fin 3 → V) (active : V → Bool)
    (x : V) (hx : active x = false) (t : Nat) : survivors s active t x = 0 := by
  induction t with
  | zero => simp [survivors, hx]
  | succ t ih => simp [survivors, next, hx, ih]

theorem survivor_work {V : Type} (s : V → Fin 3 → V) (active : V → Bool) (t : Nat) (x : V) :
    t*survivors s active t x ≤ work s active t x := by
  induction t generalizing x with
  | zero => simp [work]
  | succ t ih =>
    cases hx : active x
    · simp [survivor_inactive s active x hx]
    · have h0 := ih (next s active x 0)
      have h1 := ih (next s active x 1)
      have h2 := ih (next s active x 2)
      have hs := survivor_le s active (t+1) x
      simp only [survivors, work, hx, ite_true, Nat.mul_add, Nat.add_mul, Nat.one_mul] at hs ⊢
      omega

/-- Exact integer exit-tail certificate: if the stopped potential is bounded
    by B, then 3t times the number of unexited length-t words is at most
    3^t(B-Q(x)). No finite horizon or sample restriction on the theorem. -/
theorem exit_tail {V : Type} (s : V → Fin 3 → V) (active : V → Bool) (q : V → Nat)
    (B : Nat) (hb : ∀ x, q x ≤ B)
    (hd : ∀ x, active x = true → q (s x 0) + q (s x 1) + q (s x 2) = 3*q x + 9)
    (t : Nat) (x : V) :
    3*t*survivors s active t x + 3^t*q x ≤ 3^t*B := by
  have h1 := stopped_drift s active q hd t x
  have h2 := mass_le s active q B hb t x
  have h3 := survivor_work s active t x
  rw [Nat.mul_assoc]
  omega

/-- Six facet normals of the triangular-lattice unit gauge. -/
def normal (f : Fin 6) (a b : Int) : Int :=
  match f.val with
  | 0 => a
  | 1 => a+b
  | 2 => b
  | 3 => -a
  | 4 => -(a+b)
  | _ => -b

def within (L a b : Int) : Prop :=
  -L ≤ a ∧ a ≤ L ∧ -L ≤ b ∧ b ≤ L ∧ -L ≤ a+b ∧ a+b ≤ L

def adjacent (i j : Fin 6) : Prop :=
  i = j ∨ (i.val+1)%6 = j.val ∨ (j.val+1)%6 = i.val

instance (i j : Fin 6) : Decidable (adjacent i j) := by unfold adjacent; infer_instance

theorem fin6_values (i : Fin 6) :
    i.val=0 ∨ i.val=1 ∨ i.val=2 ∨ i.val=3 ∨ i.val=4 ∨ i.val=5 := by omega

theorem adjacent_of_facets (i j : Fin 6) (L a b : Int) (hL : 0<L)
    (hw : within L a b) (hi : normal i a b = L) (hj : normal j a b = L) : adjacent i j := by
  rcases fin6_values i with h0|h0|h0|h0|h0|h0 <;>
    rcases fin6_values j with h1|h1|h1|h1|h1|h1 <;>
    simp [normal, adjacent, within, h0, h1, Fin.ext_iff] at * <;> omega

theorem central_nonnegative (c f : Fin 6) (L a b : Int) (hL : 0<L)
    (hw : within L a b) (hf : normal f a b = L) (ha : adjacent c f) :
    0 ≤ normal c a b := by
  rcases fin6_values c with h0|h0|h0|h0|h0|h0 <;>
    rcases fin6_values f with h1|h1|h1|h1|h1|h1 <;>
    simp [normal, adjacent, within, h0, h1, Fin.ext_iff] at * <;> omega

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
/-- A closed five-step walk on the six-facet cycle lies in three consecutive
    facets, with the middle facet actually used. This is a fixed finite
    combinatorial lemma, evaluated by kernel reduction (not native_decide). -/
theorem five_facet_center : ∀ i j k l m : Fin 6,
    adjacent i j → adjacent j k → adjacent k l → adjacent l m → adjacent m i →
    ∃ c : Fin 6, (c=i ∨ c=j ∨ c=k ∨ c=l ∨ c=m) ∧
      adjacent c i ∧ adjacent c j ∧ adjacent c k ∧ adjacent c l ∧ adjacent c m := by
  decide

theorem normal_add (c : Fin 6) (a b x y : Int) :
    normal c (a+x) (b+y) = normal c a b + normal c x y := by
  rcases fin6_values c with h|h|h|h|h|h <;> simp [normal,h] <;> omega

/-- Five equal-length edge vectors cannot close if every consecutive pair
    lies in a shared facet. The integer scale L is arbitrary; the proof uses
    only linear inequalities, and the same argument applies to real vectors.
    Together with facet attainment for every length-two diagonal, this is
    the five-cycle metric nonembedding obstruction. -/
theorem no_five_facet_polygon (L a0 b0 a1 b1 a2 b2 a3 b3 a4 b4 : Int)
    (i j k l m : Fin 6) (hL : 0<L)
    (w0 : within L a0 b0) (w1 : within L a1 b1) (w2 : within L a2 b2)
    (w3 : within L a3 b3) (w4 : within L a4 b4)
    (i0 : normal i a0 b0 = L) (i1 : normal i a1 b1 = L)
    (j1 : normal j a1 b1 = L) (j2 : normal j a2 b2 = L)
    (k2 : normal k a2 b2 = L) (k3 : normal k a3 b3 = L)
    (l3 : normal l a3 b3 = L) (l4 : normal l a4 b4 = L)
    (m4 : normal m a4 b4 = L) (m0 : normal m a0 b0 = L)
    (sa : a0+a1+a2+a3+a4=0) (sb : b0+b1+b2+b3+b4=0) : False := by
  obtain ⟨c, hc, ci,cj,ck,cl,cm⟩ := five_facet_center i j k l m
    (adjacent_of_facets i j L a1 b1 hL w1 i1 j1)
    (adjacent_of_facets j k L a2 b2 hL w2 j2 k2)
    (adjacent_of_facets k l L a3 b3 hL w3 k3 l3)
    (adjacent_of_facets l m L a4 b4 hL w4 l4 m4)
    (adjacent_of_facets m i L a0 b0 hL w0 m0 i0)
  have n0 := central_nonnegative c i L a0 b0 hL w0 i0 ci
  have n1 := central_nonnegative c j L a1 b1 hL w1 j1 cj
  have n2 := central_nonnegative c k L a2 b2 hL w2 k2 ck
  have n3 := central_nonnegative c l L a3 b3 hL w3 l3 cl
  have n4 := central_nonnegative c m L a4 b4 hL w4 m4 cm
  have hs : normal c a0 b0 + normal c a1 b1 + normal c a2 b2 + normal c a3 b3 + normal c a4 b4 = 0 := by
    rw [← normal_add, ← normal_add, ← normal_add, ← normal_add, sa, sb]
    rcases fin6_values c with h|h|h|h|h|h <;> simp [normal,h]
  rcases hc with h|h|h|h|h <;> subst c <;> omega

#print axioms radial_plus
#print axioms radial_minus
#print axioms rotate
#print axioms next_drift
#print axioms stopped_drift
#print axioms mass_le
#print axioms survivor_le
#print axioms survivor_inactive
#print axioms survivor_work
#print axioms exit_tail
#print axioms adjacent_of_facets
#print axioms central_nonnegative
#print axioms five_facet_center
#print axioms normal_add
#print axioms no_five_facet_polygon

end FullereneArbitraryRoot51
