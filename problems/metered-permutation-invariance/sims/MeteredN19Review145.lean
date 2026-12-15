import Std

namespace MeteredN19Review145

abbrev Vec (S : Type) := S → Int

def LE {S : Type} (f g : Vec S) : Prop := ∀ x, f x ≤ g x
def sc {S : Type} (n : Nat) (f : Vec S) : Vec S := fun x => (n : Int) * f x
def it {S : Type} (T : Vec S → Vec S) : Nat → Vec S → Vec S
  | 0, f => f
  | k+1, f => T (it T k f)

-- A list records every successful preference, with multiplicity; failed
-- preferences contribute zero. No assumption about positivity of the score.
def transfer {S : Type} (succ : S → List S) (f : Vec S) : Vec S :=
  fun x => ((succ x).map f).sum

theorem sum_mono {S : Type} (f g : Vec S) (h : LE f g) (xs : List S) :
    (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [List.map_cons, List.sum_cons]; exact Int.add_le_add (h x) ih

theorem transfer_mono {S : Type} (succ : S → List S) {f g : Vec S}
    (h : LE f g) : LE (transfer succ f) (transfer succ g) :=
  fun x => sum_mono f g h (succ x)

theorem sum_scale {S : Type} (a : Nat) (f : Vec S) (xs : List S) :
    (xs.map (sc a f)).sum = (a : Int) * (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [sc, ← ih, Int.mul_add]

theorem transfer_scale {S : Type} (succ : S → List S) (a : Nat) (f : Vec S) :
    transfer succ (sc a f) = sc a (transfer succ f) := by
  funext x
  exact sum_scale a f (succ x)

theorem sc_mono {S : Type} (a : Nat) {f g : Vec S} (h : LE f g) :
    LE (sc a f) (sc a g) :=
  fun x => Int.mul_le_mul_of_nonneg_left (h x) (Int.natCast_nonneg a)

theorem sc_mul {S : Type} (a b : Nat) (f : Vec S) :
    sc a (sc b f) = sc (a*b) f := by
  funext x
  simp [sc, Int.natCast_mul, Int.mul_assoc]

theorem it_mono {S : Type} (T : Vec S → Vec S)
    (mono : ∀ {f g}, LE f g → LE (T f) (T g)) (k : Nat) {f g : Vec S}
    (h : LE f g) : LE (it T k f) (it T k g) := by
  induction k with
  | zero => exact h
  | succ k ih => exact mono ih

-- Integer, denominator-cleared form of signed exponential comparison.
-- The input F can be negative, which is essential for the upper envelope.
theorem signed_iterate {S : Type} (T : Vec S → Vec S)
    (mono : ∀ {f g}, LE f g → LE (T f) (T g))
    (hom : ∀ a f, T (sc a f) = sc a (T f))
    (a b : Nat) (F : Vec S) (h : LE (sc a F) (sc b (T F)))
    (k : Nat) : LE (sc (a^k) F) (sc (b^k) (it T k F)) := by
  induction k with
  | zero => simp [it]; intro x; exact Int.le_refl _
  | succ k ih =>
    have ht := mono ih
    rw [hom, hom] at ht
    have hh := sc_mono (a^k) h
    rw [sc_mul, ← Nat.pow_succ, sc_mul] at hh
    have h2 := sc_mono b ht
    rw [sc_mul, sc_mul, Nat.mul_comm b (b^k), ← Nat.pow_succ] at h2
    rw [Nat.mul_comm (a^k) b] at hh
    exact fun x => Int.le_trans (hh x) (h2 x)

-- A floor-scaled sequence is a valid lower envelope for either sign.
-- Here F_i is the already scaled score P_i f_i.  The input is precisely
-- the per-state rounded-row inequality, not a spectral-radius assumption.
theorem finite_envelope {S : Type} (T : Vec S → Vec S)
    (mono : ∀ {f g}, LE f g → LE (T f) (T g))
    (F : Nat → Vec S) (initial : Vec S) (h0 : LE (F 0) initial)
    (step : ∀ i, LE (F (i+1)) (T (F i))) (k : Nat) :
    LE (F k) (it T k initial) := by
  induction k with
  | zero => exact h0
  | succ k ih => exact fun x => Int.le_trans (step k x) (mono ih x)

-- One invariant anchor suffices for all future lengths. Initial and F
-- can be negative; no unproved assertion about their signs is used here.
theorem anchored_envelope {S : Type} (T : Vec S → Vec S)
    (mono : ∀ {f g}, LE f g → LE (T f) (T g))
    (hom : ∀ a f, T (sc a f) = sc a (T f))
    (a b : Nat) (F initial : Vec S) (h : Nat)
    (finite : LE F (it T h initial))
    (invariant : LE (sc a F) (sc b (T F))) (k : Nat) :
    LE (sc (a^k) F) (sc (b^k) (it T k (it T h initial))) := by
  have h1 := signed_iterate T mono hom a b F invariant k
  have h2 := sc_mono (b^k) (it_mono T mono k finite)
  exact fun x => Int.le_trans (h1 x) (h2 x)

-- Exact archived scalar data. Each entry is magnitude, with sign treated
-- by the analytic transfer theorem.  These lists are the literal data from
-- blob 719794f2f06e0f16cb82508ac4958026b3d0542d.
def lowerDiv : List Nat := [1,19,19,19,19,19,19,19,18,19,18,18,18,19,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,19,18,18,18,18,18,18,18,18]
def lowerEmpty : List Nat := [65520,65520,65338,64955,64351,63504,62389,60981,62544,60349,60958,61602,62239,59533,60042,60466,60782,60984,61076,61088,61069,61031,60991,60964,60961,60988,61047,61136,61247,61373,61500,61622,61732,61828,61911,61983,62047,62107,58897,58959,59026,59099,59177,59258,59341,59425,59507]
def lowerMin : List Nat := [65520,34484,19964,12608,8626,6356,5017,4225,3990,3780,3990,4197,4396,4335,4470,4550,4566,4527,4453,4372,4309,4263,4235,4222,4223,4235,4255,4279,4302,4322,4337,4346,4351,4352,4351,4350,4349,4350,4124,4129,4135,4142,4150,4157,4164,4171,4177]
def upperDiv : List Nat := [1,19,19,19,19,19,19,19,18,19,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18,18]
def upperEmpty : List Nat := [65520,65520,65339,64957,64354,63508,62394,60987,62552,60358,60968,60969,61025,61082,61119,61128,61108,61062,60996,60919,60844,60784,60758,60752,60759,60776,60798,60822,60848,60872,60893,60911,60925,60937,60946,60954,60962,60969,60976,60984,60992,61000]
def upperMin : List Nat := [65520,31036,16335,9458,5974,4087,3012,2378,2114,1892,1892,1997,2100,2200,2291,2367,2422,2452,2458,2446,2422,2395,2374,2358,2346,2338,2333,2332,2334,2337,2342,2346,2350,2352,2354,2355,2356,2356,2356,2355,2355,2354]

def scaledEmpty (d e : List Nat) (m : Nat) : Nat :=
  ((d.take (m+1)).prod) * (e[m]?.getD 0)

-- Magnitudes of count bounds share denominator 65520. After the anchor,
-- multiply numerator by 3603^k and denominator by 200^k.
def numer (d e : List Nat) (h m : Nat) : Nat :=
  scaledEmpty d e (min h m) * 3603^(m-h)

def denom (h m : Nat) : Nat := 200^(m-h)

def compareAt (m : Nat) : Prop :=
  numer upperDiv upperEmpty 40 m * denom 45 m <
  numer lowerDiv lowerEmpty 45 m * denom 40 m

instance (m : Nat) : Decidable (compareAt m) := by unfold compareAt; infer_instance

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem finite_window : ∀ m : Fin 24, compareAt (22 + m.val) := by decide

theorem rate_separation : 3603*51798 < 200*18*51842 ∧
    200*18*17499 < 3603*17485 := by decide

theorem arrays_shape : lowerDiv.length = 47 ∧ lowerEmpty.length = 47 ∧ lowerMin.length = 47 ∧
    upperDiv.length = 42 ∧ upperEmpty.length = 42 ∧ upperMin.length = 42 := by decide

theorem all_future_scalar (k : Nat) :
    numer upperDiv upperEmpty 40 45 * denom 45 45 * 3603^k * 200^k <
    numer lowerDiv lowerEmpty 45 45 * denom 40 45 * 3603^k * 200^k := by
  have h : compareAt 45 := finite_window ⟨23, by decide⟩
  unfold compareAt at h
  have h1 := Nat.mul_lt_mul_of_pos_right h (show 0 < 3603^k from Nat.pow_pos (by decide))
  exact Nat.mul_lt_mul_of_pos_right h1 (show 0 < 200^k from Nat.pow_pos (by decide))

-- This is the actual infinite-window inequality, not a finite-prefix test.
theorem future_window (k : Nat) : compareAt (45+k) := by
  have h40 : min 40 (45+k) = 40 := Nat.min_eq_left (by omega)
  have h45 : min 45 (45+k) = 45 := Nat.min_eq_left (by omega)
  have h1 : 45+k-40 = 5+k := by omega
  have h2 : 45+k-45 = k := by omega
  have h := all_future_scalar k
  unfold compareAt numer denom
  rw [h40, h45, h1, h2, Nat.pow_add, Nat.pow_add]
  simp only [numer, denom] at h
  have h3 : min 40 45 = 40 := by decide
  have h4 : min 45 45 = 45 := by decide
  rw [h3,h4] at h
  simp only [show 45-40=5 by decide, show 45-45=0 by decide, Nat.pow_zero, Nat.mul_one] at h
  simpa only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using h

theorem complete_window (m : Nat) (hm : 22 ≤ m) : compareAt m := by
  by_cases h : m ≤ 45
  · let i : Fin 24 := ⟨m-22, by omega⟩
    have he : 22+i.val=m := by dsimp [i]; omega
    rw [← he]; exact finite_window i
  · have he : 45+(m-45)=m := by omega
    rw [←he]; exact future_window (m-45)

-- If the native exact row certificates establish these two bounds, the
-- following theorem concludes the actual count inequality for all m≥22.
-- The unverified numerical obligation is explicit in the two hypotheses.
theorem strict_from_bounds (A9 A10 : Nat → Nat) (m : Nat) (hm : 22 ≤ m)
    (lower : numer lowerDiv lowerEmpty 45 m ≤ 65520 * denom 45 m * A9 m)
    (upper : 65520 * denom 40 m * A10 m ≤ numer upperDiv upperEmpty 40 m) : A10 m < A9 m := by
  have hs := complete_window m hm
  unfold compareAt at hs
  by_cases hh : A10 m < A9 m
  · exact hh
  have h : A9 m ≤ A10 m := Nat.le_of_not_gt hh
  exfalso
  have l := Nat.mul_le_mul_right (denom 40 m) lower
  have u := Nat.mul_le_mul_right (denom 45 m) upper
  have c := Nat.mul_le_mul_left (65520 * denom 45 m * denom 40 m) h
  have l' : numer lowerDiv lowerEmpty 45 m * denom 40 m ≤
      (65520 * denom 45 m * denom 40 m) * A9 m := by
    simpa only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using l
  have u' : (65520 * denom 45 m * denom 40 m) * A10 m ≤
      numer upperDiv upperEmpty 40 m * denom 45 m := by
    simpa only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using u
  exact Nat.not_lt_of_ge (Nat.le_trans l' (Nat.le_trans c u')) hs

-- Final fixed-street theorem, conditional only on the short operational
-- containment result and the exact native lower/upper count envelopes.
theorem n19_all_lengths (A9 A10 : Nat → Nat)
    (short : ∀ m, m ≤ 21 → (A10 m ≤ A9 m ∧ (A10 m < A9 m ↔ 11 ≤ m)))
    (lower : ∀ m, 22 ≤ m → numer lowerDiv lowerEmpty 45 m ≤ 65520 * denom 45 m * A9 m)
    (upper : ∀ m, 22 ≤ m → 65520 * denom 40 m * A10 m ≤ numer upperDiv upperEmpty 40 m) :
    ∀ m, A10 m ≤ A9 m ∧ (A10 m < A9 m ↔ 11 ≤ m) := by
  intro m
  by_cases h : m ≤ 21
  · exact short m h
  · have hm : 22 ≤ m := by omega
    have hs := strict_from_bounds A9 A10 m hm (lower m hm) (upper m hm)
    exact ⟨Nat.le_of_lt hs, ⟨fun _ => by omega, fun _ => hs⟩⟩

#print axioms transfer_mono
#print axioms transfer_scale
#print axioms signed_iterate
#print axioms finite_envelope
#print axioms anchored_envelope
#print axioms finite_window
#print axioms rate_separation
#print axioms arrays_shape
#print axioms all_future_scalar
#print axioms future_window
#print axioms complete_window
#print axioms strict_from_bounds
#print axioms n19_all_lengths

end MeteredN19Review145
