import Std

/-! Finite-field formalization of the C-to-M bridge. Only Lean core/Std. -/
namespace F13MomentBridge60
abbrev F := Fin 13
abbrev P := F × F × F

def sumF (xs : List α) (f : α → F) : F := (xs.map f).sum

theorem sumF_add (xs : List α) (f g : α → F) :
    sumF xs (fun x => f x + g x) = sumF xs f + sumF xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [sumF, List.map_cons, List.sum_cons] at *
    rw [ih]
    grind

theorem sumF_mul (xs : List α) (f : α → F) (c : F) :
    sumF xs (fun x => c * f x) = c * sumF xs f := by
  induction xs with
  | nil => simp [sumF]; grind
  | cons x xs ih =>
    simp only [sumF, List.map_cons, List.sum_cons] at *
    rw [ih]
    grind

theorem sumF_zero (xs : List α) : sumF xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [sumF, List.map_cons, List.sum_cons] at *
    rw [ih]; decide

theorem sumF_congr (xs : List α) (f g : α → F)
    (h : ∀ x, f x = g x) : sumF xs f = sumF xs g := by
  simp only [sumF]
  rw [show f = g from funext h]

theorem sumF_swap (xs : List α) (ys : List β) (f : α → β → F) :
    sumF xs (fun x => sumF ys (f x)) = sumF ys (fun y => sumF xs (fun x => f x y)) := by
  induction xs with
  | nil =>
    change 0 = sumF ys (fun _ => 0)
    rw [sumF_zero]
  | cons x xs ih =>
    change sumF ys (f x) + sumF xs (fun x => sumF ys (f x)) =
      sumF ys (fun y => f x y + sumF xs (fun z => f z y))
    rw [sumF_add, ih]

def elems : List F := List.finRange 13

def tripleSum (f : P → F) : F :=
  sumF elems (fun x => sumF elems (fun y => sumF elems (fun z => f (x,y,z))))

theorem tripleSum_add (f g : P → F) :
    tripleSum (fun p => f p + g p) = tripleSum f + tripleSum g := by
  simp only [tripleSum, sumF_add]

theorem tripleSum_mul (c : F) (f : P → F) :
    tripleSum (fun p => c * f p) = c * tripleSum f := by
  simp only [tripleSum, sumF_mul]

theorem tripleSum_zero : tripleSum (fun _ => 0) = 0 := by
  simp [tripleSum, sumF_zero]

theorem tripleSum_congr (f g : P → F) (h : ∀ p, f p = g p) :
    tripleSum f = tripleSum g := by rw [show f = g from funext h]

-- The literal dot product, and the plane residues as functions of the field weights.
def dot (a p : P) : F := a.1 * p.1 + a.2.1 * p.2.1 + a.2.2 * p.2.2

def plane (f : P → F) (a : P) (t : F) : F :=
  tripleSum (fun p => if dot a p = t then f p else 0)

def C (f : P → F) : Prop := ∀ a : P, a ≠ (0,0,0) → ∀ t : F, plane f a t = plane f a 0

def M (f : P → F) : Prop := ∀ i j k : Nat, i+j+k ≤ 11 →
  tripleSum (fun p => f p * (p.1^i * p.2.1^j * p.2.2^k)) = 0

def powerSum (n : Nat) : F := sumF elems (fun x => x^n)

-- A finite table with the literal F_13 field powers. Decidable proof, no native compiler.
theorem pow_table : ∀ n : Fin 24,
    powerSum n.val = if n.val = 12 then 12 else 0 := by decide

theorem pow_small (n : Nat) (h : n ≤ 11) : powerSum n = 0 := by
  have h' := pow_table ⟨n, by omega⟩
  simpa [show n ≠ 12 by omega] using h'

theorem pow_range (n : Nat) (h : n < 24) : powerSum n = if n = 12 then 12 else 0 :=
  pow_table ⟨n,h⟩

-- Sum the unique term in a finite field delta function.
theorem delta_sum : ∀ (u : F), sumF elems (fun t => if t = u then 1 else 0) = 1 := by decide

theorem delta_mul (u c : F) : sumF elems (fun t => if t = u then c else 0) = c := by
  have h : (fun t : F => if t = u then c else 0) =
      (fun t : F => c * (if t = u then 1 else 0)) := by
    funext t; split <;> grind
  rw [h, sumF_mul, delta_sum]
  grind

theorem delta_eval (u : F) (f : F → F) :
    sumF elems (fun t => if t = u then f t else 0) = f u := by
  rw [show (fun t : F => if t = u then f t else 0) =
      (fun t : F => if t = u then f u else 0) by funext t; split <;> grind]
  exact delta_mul u (f u)

-- Exchange one field sum with a sum over all triples.
theorem sum_triple_swap (f : F → P → F) :
  sumF elems (fun t => tripleSum (f t)) = tripleSum (fun p => sumF elems (fun t => f t p)) := by
  unfold tripleSum
  rw [sumF_swap]
  apply sumF_congr; intro x
  rw [sumF_swap]
  apply sumF_congr; intro y
  rw [sumF_swap]

theorem tripleSum_swap (f : P → P → F) :
    tripleSum (fun p => tripleSum (f p)) = tripleSum (fun q => tripleSum (fun p => f p q)) := by
  calc
    _ = sumF elems (fun x => sumF elems (fun y => tripleSum (fun q => sumF elems (fun z => f (x,y,z) q)))) := by
      apply sumF_congr; intro x
      apply sumF_congr; intro y
      exact sum_triple_swap (fun z q => f (x,y,z) q)
    _ = sumF elems (fun x => tripleSum (fun q => sumF elems (fun y => sumF elems (fun z => f (x,y,z) q)))) := by
      apply sumF_congr; intro x
      exact sum_triple_swap _
    _ = _ := sum_triple_swap _

-- The sum of plane residues, weighted by any test function, is the ambient dot-product sum.
theorem plane_test (f : P → F) (a : P) (g : F → F) :
    sumF elems (fun t => g t * plane f a t) =
      tripleSum (fun p => g (dot a p) * f p) := by
  simp only [plane, ← tripleSum_mul]
  rw [sum_triple_swap]
  apply tripleSum_congr; intro p
  rw [show (fun t : F => g t * (if dot a p = t then f p else 0)) =
      (fun t : F => if t = dot a p then g t * f p else 0) by
        funext t; by_cases h : t = dot a p <;> grind]
  rw [delta_eval]

theorem nonzero_linear_moment (f : P → F) (hc : C f) (a : P)
    (ha : a ≠ (0,0,0)) (n : Nat) (hn : n ≤ 11) :
    tripleSum (fun p => f p * dot a p ^ n) = 0 := by
  calc
    _ = tripleSum (fun p => dot a p ^ n * f p) := by
      apply tripleSum_congr; intro p; grind
    _ = sumF elems (fun t => t^n * plane f a t) := (plane_test f a (fun t => t^n)).symm
    _ = sumF elems (fun t => plane f a 0 * t^n) := by
      apply sumF_congr; intro t; rw [hc a ha t]; grind
    _ = 0 := by rw [sumF_mul, ← show powerSum n = sumF elems (fun t => t^n) from rfl, pow_small n hn]; grind

theorem linear_moment (f : P → F) (hc : C f) (a : P) (n : Nat) (hn : n ≤ 11) :
    tripleSum (fun p => f p * dot a p ^ n) = 0 := by
  by_cases ha : a = (0,0,0)
  · subst a
    cases n with
    | zero =>
      have h := nonzero_linear_moment f hc (1,0,0) (by decide) 0 (by omega)
      simpa [Fin.pow_zero] using h
    | succ n =>
      rw [show (fun p : P => f p * dot (0,0,0) p ^ (n+1)) = (fun _ => 0) by
        funext p; simp [dot, Fin.pow_succ]; grind]
      exact tripleSum_zero
  · exact nonzero_linear_moment f hc a ha n hn

def extract (n u v w : Nat) (p : P) : F :=
  tripleSum (fun a => (a.1^u * a.2.1^v * a.2.2^w) * dot a p ^ n)

theorem sumF_mul_right (xs : List α) (f : α → F) (c : F) :
    sumF xs (fun x => f x * c) = sumF xs f * c := by
  calc
    _ = sumF xs (fun x => c * f x) := by apply sumF_congr; intro x; grind
    _ = c * sumF xs f := sumF_mul _ _ _
    _ = _ := by grind

theorem extract_zero_degree (u v w : Nat) (p : P) :
    extract 0 u v w p = powerSum u * powerSum v * powerSum w := by
  calc
    _ = sumF elems (fun x => sumF elems (fun y => (x^u * y^v) * powerSum w)) := by
      apply sumF_congr; intro x
      apply sumF_congr; intro y
      calc
        _ = sumF elems (fun z => (x^u * y^v) * z^w) := by
          apply sumF_congr; intro z; simp only [Fin.pow_zero]; grind
        _ = _ := sumF_mul _ _ _
    _ = sumF elems (fun x => (x^u * powerSum v) * powerSum w) := by
      apply sumF_congr; intro x
      rw [sumF_mul_right, sumF_mul]
      rfl
    _ = _ := by
      rw [sumF_mul_right, sumF_mul_right]
      rfl

theorem extract_succ (n u v w : Nat) (p : P) :
    extract (n+1) u v w p = p.1 * extract n (u+1) v w p +
      p.2.1 * extract n u (v+1) w p + p.2.2 * extract n u v (w+1) p := by
  unfold extract
  rw [← tripleSum_mul, ← tripleSum_mul, ← tripleSum_mul, ← tripleSum_add, ← tripleSum_add]
  apply tripleSum_congr; intro a
  simp only [dot, Fin.pow_succ]
  grind

theorem extract_too_high (n u v w : Nat) (p : P)
    (hu : u+n < 24) (hv : v+n < 24) (hw : w+n < 24)
    (h : 12 < u ∨ 12 < v ∨ 12 < w) : extract n u v w p = 0 := by
  induction n generalizing u v w with
  | zero =>
    rw [extract_zero_degree, pow_range u (by omega), pow_range v (by omega), pow_range w (by omega)]
    rcases h with h | h | h
    · rw [ite_eq_right (by omega : u ≠ 12)]; grind
    · rw [ite_eq_right (by omega : v ≠ 12)]; grind
    · rw [ite_eq_right (by omega : w ≠ 12)]; grind
  | succ n ih =>
    rw [extract_succ, ih (u+1) v w (by omega) (by omega) (by omega) (by omega),
      ih u (v+1) w (by omega) (by omega) (by omega) (by omega),
      ih u v (w+1) (by omega) (by omega) (by omega) (by omega)]
    grind

def cast (n : Nat) : F := Fin.ofNat 13 n

theorem cast_add (a b : Nat) : cast (a+b) = cast a + cast b := by
  apply Fin.ext
  simp [cast, Fin.ofNat, Fin.val_add, Nat.add_mod]

def fact : Nat → F
  | 0 => 1
  | n+1 => cast (n+1) * fact n

theorem fact_nonzero_table : ∀ i : Fin 12, fact i.val ≠ 0 := by decide

theorem fact_nonzero (i : Nat) (h : i ≤ 11) : fact i ≠ 0 := fact_nonzero_table ⟨i, by omega⟩

theorem fin_zero_mul : ∀ a b : F, a*b=0 → a=0 ∨ b=0 := by decide

-- The coefficient is the negative multinomial coefficient in F_13.
def coef (i j k : Nat) : F := 12 * fact (i+j+k) * (fact i * fact j * fact k)^11

def prevI (i j k : Nat) : F := if i=0 then 0 else coef (i-1) j k
def prevJ (i j k : Nat) : F := if j=0 then 0 else coef i (j-1) k
def prevK (i j k : Nat) : F := if k=0 then 0 else coef i j (k-1)

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem coef_table : ∀ i j k : Fin 12, i.val+j.val+k.val ≤ 11 →
    coef i.val j.val k.val ≠ 0 ∧
    (0 < i.val+j.val+k.val → coef i.val j.val k.val =
      prevI i.val j.val k.val + prevJ i.val j.val k.val + prevK i.val j.val k.val) := by decide

theorem coef_nonzero (i j k : Nat) (h : i+j+k ≤ 11) : coef i j k ≠ 0 :=
  (coef_table ⟨i,by omega⟩ ⟨j,by omega⟩ ⟨k,by omega⟩ h).1

theorem coef_step (i j k : Nat) (h : i+j+k ≤ 11) (h0 : 0 < i+j+k) :
  coef i j k = prevI i j k + prevJ i j k + prevK i j k :=
  (coef_table ⟨i,by omega⟩ ⟨j,by omega⟩ ⟨k,by omega⟩ h).2 h0

def mono (i j k : Nat) (p : P) : F := p.1^i * p.2.1^j * p.2.2^k

theorem extract_mono (n i j k : Nat) (p : P) (hs : i+j+k=n) (hn : n ≤ 11) :
    extract n (12-i) (12-j) (12-k) p = coef i j k * mono i j k p := by
  induction n generalizing i j k with
  | zero =>
    have hi : i=0 := by omega
    have hj : j=0 := by omega
    have hk : k=0 := by omega
    subst i; subst j; subst k
    rw [extract_zero_degree, pow_range 12 (by omega)]
    simp [coef, fact, mono, Fin.pow_zero]
  | succ n ih =>
    have hI : p.1 * extract n (12-i+1) (12-j) (12-k) p = prevI i j k * mono i j k p := by
      cases i with
      | zero =>
        rw [extract_too_high n (12-0+1) (12-j) (12-k) p (by omega) (by omega) (by omega) (by omega)]
        simp [prevI]; grind
      | succ i =>
        rw [show 12-(i+1)+1 = 12-i by omega, ih i j k (by omega) (by omega)]
        simp [prevI, mono, Fin.pow_succ]; grind
    have hJ : p.2.1 * extract n (12-i) (12-j+1) (12-k) p = prevJ i j k * mono i j k p := by
      cases j with
      | zero =>
        rw [extract_too_high n (12-i) (12-0+1) (12-k) p (by omega) (by omega) (by omega) (by omega)]
        simp [prevJ]; grind
      | succ j =>
        rw [show 12-(j+1)+1 = 12-j by omega, ih i j k (by omega) (by omega)]
        simp [prevJ, mono, Fin.pow_succ]; grind
    have hK : p.2.2 * extract n (12-i) (12-j) (12-k+1) p = prevK i j k * mono i j k p := by
      cases k with
      | zero =>
        rw [extract_too_high n (12-i) (12-j) (12-0+1) p (by omega) (by omega) (by omega) (by omega)]
        simp [prevK]; grind
      | succ k =>
        rw [show 12-(k+1)+1 = 12-k by omega, ih i j k (by omega) (by omega)]
        simp [prevK, mono, Fin.pow_succ]; grind
    rw [extract_succ, hI, hJ, hK, coef_step i j k (by omega) (by omega)]
    grind

-- The exact field congruence-to-moment theorem, for every weight function.
theorem C_implies_M (f : P → F) (hc : C f) : M f := by
  intro i j k h
  let n := i+j+k
  let b : P → F := fun a => a.1^(12-i) * a.2.1^(12-j) * a.2.2^(12-k)
  have hz : tripleSum (fun a => b a * tripleSum (fun p => f p * dot a p ^ n)) = 0 := by
    calc
      _ = tripleSum (fun _ => 0) := by
        apply tripleSum_congr; intro a
        rw [linear_moment f hc a n h]; grind
      _ = 0 := tripleSum_zero
  have hh : tripleSum (fun p => f p * extract n (12-i) (12-j) (12-k) p) = 0 := by
    calc
      _ = tripleSum (fun p => tripleSum (fun a => b a * (f p * dot a p ^ n))) := by
        apply tripleSum_congr; intro p
        unfold extract
        rw [← tripleSum_mul]
        apply tripleSum_congr; intro a
        dsimp [b]; grind
      _ = tripleSum (fun a => tripleSum (fun p => b a * (f p * dot a p ^ n))) := tripleSum_swap _
      _ = 0 := by simp only [tripleSum_mul]; exact hz
  have hm : coef i j k * tripleSum (fun p => f p * mono i j k p) = 0 := by
    calc
      _ = tripleSum (fun p => coef i j k * (f p * mono i j k p)) := (tripleSum_mul _ _).symm
      _ = _ := by
        calc
          _ = tripleSum (fun p => f p * extract n (12-i) (12-j) (12-k) p) := by
            apply tripleSum_congr; intro p
            rw [extract_mono n i j k p rfl h]; grind
          _ = 0 := hh
  rcases fin_zero_mul _ _ hm with hbad | hgood
  · exact False.elim (coef_nonzero i j k h hbad)
  · exact hgood

-- Integer plane congruences, not an assumed field reformulation.
def sumN (xs : List α) (f : α → Nat) : Nat := (xs.map f).sum

def tripleSumN (f : P → Nat) : Nat :=
  sumN elems (fun x => sumN elems (fun y => sumN elems (fun z => f (x,y,z))))

theorem cast_sumN (xs : List α) (f : α → Nat) :
    cast (sumN xs f) = sumF xs (fun x => cast (f x)) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [sumN, sumF, List.map_cons, List.sum_cons] at *
    rw [cast_add, ih]

theorem cast_tripleSumN (f : P → Nat) :
    cast (tripleSumN f) = tripleSum (fun p => cast (f p)) := by
  simp only [tripleSumN, tripleSum, cast_sumN]

def planeN (f : P → Nat) (a : P) (t : F) : Nat :=
  tripleSumN (fun p => if dot a p = t then f p else 0)

def Cnat (f : P → Nat) : Prop := ∀ a : P, a ≠ (0,0,0) → ∀ t : F,
  planeN f a t % 13 = planeN f a 0 % 13

theorem cast_planeN (f : P → Nat) (a : P) (t : F) :
    cast (planeN f a t) = plane (fun p => cast (f p)) a t := by
  unfold planeN plane
  rw [cast_tripleSumN]
  apply tripleSum_congr; intro p
  by_cases h : dot a p = t <;> simp [h, cast, Fin.ofNat]

theorem Cnat_implies_M (f : P → Nat) (hc : Cnat f) : M (fun p => cast (f p)) := by
  apply C_implies_M
  intro a ha t
  rw [← cast_planeN, ← cast_planeN]
  apply Fin.ext
  exact hc a ha t

#print axioms Cnat_implies_M
#print axioms C_implies_M
#print axioms coef_table
#print axioms extract_mono

end F13MomentBridge60
