import Std

/-! Independent formalization of the interval-product and cap-transfer proof
    of the universal log-concavity of fixed-length composition maxima.
    Lean 4.36.0-rc2; no Mathlib or external axioms. -/
namespace Li46

-- A finite sum over 0,...,n-1, with integer-valued summands.
def sumN (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => sumN f n + f n

@[simp] theorem sumN_zero (f : Nat → Int) : sumN f 0 = 0 := rfl
@[simp] theorem sumN_succ (f : Nat → Int) (n : Nat) :
    sumN f (n+1) = sumN f n + f n := rfl

theorem sumN_congr (f g : Nat → Int) (n : Nat)
    (h : ∀ i, i < n → f i = g i) : sumN f n = sumN g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumN_succ]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sumN_le (f g : Nat → Int) (n : Nat)
    (h : ∀ i, i < n → f i ≤ g i) : sumN f n ≤ sumN g n := by
  induction n with
  | zero => simp
  | succ n ih =>
    simp only [sumN_succ]
    exact Int.add_le_add (ih (fun i hi => h i (by omega))) (h n (by omega))

theorem sumN_nonneg (f : Nat → Int) (n : Nat)
    (h : ∀ i, i < n → 0 ≤ f i) : 0 ≤ sumN f n := by
  induction n with
  | zero => simp
  | succ n ih =>
    simp only [sumN_succ]
    exact Int.add_nonneg (ih (fun i hi => h i (by omega))) (h n (by omega))

theorem sumN_add (f g : Nat → Int) (n : Nat) :
    sumN (fun i => f i + g i) n = sumN f n + sumN g n := by
  induction n with
  | zero => simp
  | succ n ih => simp only [sumN_succ, ih]; omega

theorem sumN_mul_left (c : Int) (f : Nat → Int) (n : Nat) :
    sumN (fun i => c * f i) n = c * sumN f n := by
  induction n with
  | zero => simp
  | succ n ih => simp only [sumN_succ, ih, Int.mul_add]

theorem sumN_mul_right (c : Int) (f : Nat → Int) (n : Nat) :
    sumN (fun i => f i * c) n = sumN f n * c := by
  induction n with
  | zero => simp
  | succ n ih => simp only [sumN_succ, ih, Int.add_mul]

theorem sumN_head (f : Nat → Int) (n : Nat) :
    sumN f (n+1) = f 0 + sumN (fun i => f (i+1)) n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sumN_succ, ih]
    simp only [sumN_succ]
    omega

theorem sumN_reverse (f : Nat → Int) (n : Nat) :
    sumN f n = sumN (fun i => f (n-1-i)) n := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih =>
    rw [sumN_succ, sumN_head (fun i => f (n+1-1-i)) n]
    have he : sumN (fun i => f (n+1-1-(i+1))) n =
        sumN (fun i => f (n-1-i)) n := by
      apply sumN_congr
      intro i hi
      congr 1 <;> omega
    rw [he, ← ih]
    simp; omega

theorem sumN_zero_fun (n : Nat) : sumN (fun _ => 0) n = 0 := by
  induction n <;> simp_all

theorem sumN_swap (f : Nat → Nat → Int) (n m : Nat) :
    sumN (fun i => sumN (f i) m) n = sumN (fun j => sumN (fun i => f i j) n) m := by
  induction n with
  | zero => simp [sumN_zero_fun]
  | succ n ih =>
    simp only [sumN_succ, ih, sumN_add]

-- Monotonicity when summands are nonnegative and the range grows.
theorem sumN_mono_range (f : Nat → Int) (n m : Nat) (hnm : n ≤ m)
    (h : ∀ i, 0 ≤ f i) : sumN f n ≤ sumN f m := by
  induction m with
  | zero =>
    have he : n = 0 := by omega
    subst n
    exact Int.le_refl _
  | succ m ih =>
    by_cases hn : n ≤ m
    · have h1 := ih hn
      simp only [sumN_succ]
      have := h m
      omega
    · have : n = m+1 := by omega
      subst n
      exact Int.le_refl _

-- Coefficient of z^t in a product of interval polynomials. Negative degrees
-- have coefficient zero by construction.
def coeff : List Nat → Int → Int
  | [], t => if t = 0 then 1 else 0
  | v::vs, t => sumN (fun a => coeff vs (t - (a:Int))) (v+1)

def degree : List Nat → Int
  | [] => 0
  | v::vs => (v:Int) + degree vs

theorem coeff_nonneg (vs : List Nat) (t : Int) : 0 ≤ coeff vs t := by
  induction vs generalizing t with
  | nil => simp [coeff]; split <;> omega
  | cons v vs ih =>
    apply sumN_nonneg
    intro i hi
    exact ih _

theorem degree_nonneg (vs : List Nat) : 0 ≤ degree vs := by
  induction vs with
  | nil => simp [degree]
  | cons v vs ih => simp [degree]; omega

theorem coeff_symm (vs : List Nat) (t : Int) : coeff vs t = coeff vs (degree vs - t) := by
  induction vs generalizing t with
  | nil => simp [coeff, degree]
  | cons v vs ih =>
    simp only [coeff, degree]
    rw [sumN_reverse (fun a => coeff vs (t - (a:Int))) (v+1)]
    apply sumN_congr
    intro i hi
    rw [ih]
    congr 1 <;> omega

-- Sliding-window identity without any subtraction of nonnegative counts.
theorem coeff_window (vs : List Nat) (v : Nat) (t : Int) :
    coeff (v::vs) t + coeff vs (t-(v:Int)-1) =
      coeff (v::vs) (t-1) + coeff vs t := by
  simp only [coeff]
  rw [sumN_head (fun a => coeff vs (t - (a:Int))) v]
  rw [sumN_succ (fun a => coeff vs (t - 1 - (a:Int))) v]
  have he : sumN (fun i => coeff vs (t - ((i+1:Nat):Int))) v =
      sumN (fun a => coeff vs (t-1-(a:Int))) v := by
    apply sumN_congr
    intro i hi
    congr 1 <;> omega
  rw [he]
  have hx : t-(v:Int)-1 = t-1-(v:Int) := by omega
  rw [hx]
  simp
  omega

-- On the lower half, a one-step comparison implies all comparisons.
theorem lower_mono (f : Int → Int) (D : Int)
    (h : ∀ t, 2*t ≤ D → f (t-1) ≤ f t)
    (i j : Int) (hji : j ≤ i) (hi : 2*i ≤ D) : f j ≤ f i := by
  have eq : i = j + (Int.toNat (i-j):Int) := by omega
  let n := Int.toNat (i-j)
  have aux : ∀ k : Nat, k ≤ n → f j ≤ f (j+(k:Int)) := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      intro hk
      have hk' : k ≤ n := by omega
      have hh := h (j+(k+1:Nat)) (by dsimp [n] at *; omega)
      have he : j+(k+1:Nat)-1 = j+(k:Int) := by omega
      rw [he] at hh
      exact Int.le_trans (ih hk') hh
  have hh := aux n (Nat.le_refl _)
  dsimp [n] at hh
  rwa [← eq] at hh

theorem symmetric_compare (f : Int → Int) (D : Int)
    (hs : ∀ t, f t = f (D-t))
    (h : ∀ t, 2*t ≤ D → f (t-1) ≤ f t)
    (i j : Int) (hji : j ≤ i) (hij : i+j ≤ D) : f j ≤ f i := by
  by_cases hi : 2*i ≤ D
  · exact lower_mono f D h i j hji hi
  · rw [hs i]
    exact lower_mono f D h (D-i) j (by omega) (by omega)

-- The exact symmetric-unimodality comparison holds for all integer indices.
theorem coeff_compare (vs : List Nat) (i j : Int) (hji : j ≤ i)
    (hij : i+j ≤ degree vs) : coeff vs j ≤ coeff vs i := by
  induction vs generalizing i j with
  | nil =>
    simp only [coeff, degree] at *
    split <;> split <;> omega
  | cons v vs ih =>
    apply symmetric_compare (coeff (v::vs)) (degree (v::vs)) (coeff_symm (v::vs))
    · intro t ht
      have ht' : t-(v:Int)-1 ≤ t := by omega
      have ht'' : t+(t-(v:Int)-1) ≤ degree vs := by simp [degree] at ht; omega
      have h := ih t (t-(v:Int)-1) ht' ht''
      have hw := coeff_window vs v t
      omega
    · exact hji
    · exact hij

-- Pointwise enlargement of the widths increases every coefficient.
inductive CapsLE : List Nat → List Nat → Prop
  | nil : CapsLE [] []
  | cons {a b : Nat} {as bs : List Nat} : a ≤ b → CapsLE as bs → CapsLE (a::as) (b::bs)

theorem coeff_caps_mono {as bs : List Nat} (h : CapsLE as bs) (t : Int) :
    coeff as t ≤ coeff bs t := by
  induction h generalizing t with
  | nil => exact Int.le_refl _
  | @cons a b as bs hab h ih =>
    simp only [coeff]
    exact Int.le_trans (sumN_le _ _ _ (fun i hi => ih _))
      (sumN_mono_range _ _ _ (by omega) (fun i => coeff_nonneg _ _))


-- Exact reindexing of a sum over a contiguous subinterval.
theorem sumN_split (f : Nat → Int) (n m : Nat) :
    sumN f (n+m) = sumN f n + sumN (fun i => f (n+i)) m := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [show n+(m+1) = n+m+1 by omega, sumN_succ, ih, sumN_succ]
    omega

theorem sumN_interval (f : Nat → Int) (l u N : Nat) (hlu : l ≤ u) (hu : u < N) :
    sumN (fun i => if l ≤ i ∧ i ≤ u then f (i-l) else 0) N = sumN f (u-l+1) := by
  let g : Nat → Int := fun i => if l ≤ i ∧ i ≤ u then f (i-l) else 0
  change sumN g N = _
  have he : N = l + (u-l+1) + (N-u-1) := by omega
  conv => lhs; rw [he, sumN_split, sumN_split]
  have h1 : sumN g l = 0 := by
    rw [← sumN_zero_fun l]
    apply sumN_congr
    intro i hi
    simp [g, show ¬ l ≤ i by omega]
  have h2 : sumN (fun i => g (l+i)) (u-l+1) = sumN f (u-l+1) := by
    apply sumN_congr
    intro i hi
    simp [g, show l ≤ l+i by omega, show l+i ≤ u by omega]
  have h3 : sumN (fun i => g (l+(u-l+1)+i)) (N-u-1) = 0 := by
    rw [← sumN_zero_fun (N-u-1)]
    apply sumN_congr
    intro i hi
    simp [g, show ¬ l+(u-l+1)+i ≤ u by omega]
  rw [h1,h2,h3]
  omega

theorem diagonal_sum (p q : Nat) (f : Nat → Nat → Int) :
    sumN (fun e => sumN (fun x => if x ≤ e ∧ e-x ≤ q then f x (e-x) else 0) (p+1)) (p+q+1) =
      sumN (fun x => sumN (f x) (q+1)) (p+1) := by
  rw [sumN_swap]
  apply sumN_congr
  intro x hx
  have he : sumN (fun e => if x ≤ e ∧ e-x ≤ q then f x (e-x) else 0) (p+q+1) =
      sumN (fun e => if x ≤ e ∧ e ≤ x+q then f x (e-x) else 0) (p+q+1) := by
    apply sumN_congr
    intro e he
    by_cases h : x ≤ e <;> simp [h, Nat.add_comm]
  rw [he, sumN_interval (f x) x (x+q) (p+q+1) (by omega) (by omega)]
  congr 1 <;> omega

structure Entry where
  p : Nat
  q : Nat
  e : Nat
  deriving DecidableEq, Repr

def lo (a : Entry) : Nat := a.e - a.q
def hi (a : Entry) : Nat := min a.e a.p
def wid (a : Entry) : Nat := hi a - lo a
def valid (xs : List Entry) : Prop := ∀ a ∈ xs, a.e ≤ a.p + a.q
def balanced (h : Nat) (xs : List Entry) : Prop := ∀ a ∈ xs, a.p+h ≤ a.q

def sumE (xs : List Entry) : Int := degree (xs.map Entry.e)
def sumLo (xs : List Entry) : Int := degree (xs.map lo)
def sumHi (xs : List Entry) : Int := degree (xs.map hi)
def widths (xs : List Entry) : List Nat := xs.map wid

def capPairs (xs : List Entry) : List (Nat × Nat) := xs.map (fun a => (a.p,a.q))

def move (h : Nat) (a : Entry) : Entry := ⟨a.p+h,a.q-h,a.e⟩
def moveCaps (h : Nat) (cs : List (Nat × Nat)) : List (Nat × Nat) :=
  cs.map (fun a => (a.1+h,a.2-h))

-- Literal pair count in a single coordinatewise-sum fiber. We keep BOTH
-- totals, so infeasible sums vanish without any implicit hypothesis.
def fiber : List Entry → Int → Int → Int
  | [], A, B => if A = 0 ∧ B = 0 then 1 else 0
  | a::xs, A, B => sumN (fun x => if x ≤ a.e ∧ a.e-x ≤ a.q then
      fiber xs (A-(x:Int)) (B-((a.e-x:Nat):Int)) else 0) (a.p+1)

-- Nested sum over every feasible coordinatewise sum vector for fixed caps.
def sumFib : List (Nat × Nat) → (List Entry → Int) → Int
  | [], f => f []
  | c::cs, f => sumN (fun e => sumFib cs (fun xs => f (⟨c.1,c.2,e⟩::xs))) (c.1+c.2+1)

theorem sumFib_congr (cs : List (Nat × Nat)) (f g : List Entry → Int)
    (h : ∀ xs, capPairs xs = cs → valid xs → f xs = g xs) :
    sumFib cs f = sumFib cs g := by
  induction cs generalizing f g with
  | nil => exact h [] rfl (by simp [valid])
  | cons c cs ih =>
    simp only [sumFib]
    apply sumN_congr
    intro e he
    apply ih
    intro xs hcs hv
    apply h (⟨c.1,c.2,e⟩::xs)
    · simp [capPairs] at *; exact hcs
    · intro a ha
      simp only [List.mem_cons] at ha
      rcases ha with ha | ha
      · subst a; simp; omega
      · exact hv a ha

theorem sumFib_le (cs : List (Nat × Nat)) (f g : List Entry → Int)
    (h : ∀ xs, capPairs xs = cs → valid xs → f xs ≤ g xs) :
    sumFib cs f ≤ sumFib cs g := by
  induction cs generalizing f g with
  | nil => exact h [] rfl (by simp [valid])
  | cons c cs ih =>
    simp only [sumFib]
    apply sumN_le
    intro e he
    apply ih
    intro xs hcs hv
    apply h (⟨c.1,c.2,e⟩::xs)
    · simp [capPairs] at *; exact hcs
    · intro a ha
      simp only [List.mem_cons] at ha
      rcases ha with ha | ha
      · subst a; simp; omega
      · exact hv a ha

theorem sumFib_add (cs : List (Nat × Nat)) (f g : List Entry → Int) :
    sumFib cs (fun xs => f xs + g xs) = sumFib cs f + sumFib cs g := by
  induction cs generalizing f g with
  | nil => rfl
  | cons c cs ih =>
    simp only [sumFib, ← sumN_add]
    apply sumN_congr
    intro e he
    exact ih _ _

theorem sumFib_zero (cs : List (Nat × Nat)) : sumFib cs (fun _ => 0) = 0 := by
  induction cs with
  | nil => rfl
  | cons c cs ih => simp [sumFib, ih, sumN_zero_fun]

theorem sumFib_sumN (cs : List (Nat × Nat)) (f : List Entry → Nat → Int) (n : Nat) :
    sumFib cs (fun xs => sumN (f xs) n) = sumN (fun i => sumFib cs (fun xs => f xs i)) n := by
  induction n with
  | zero => simp [sumFib_zero]
  | succ n ih => simp only [sumN_succ, sumFib_add, ih]

theorem sumFib_ite (cs : List (Nat × Nat)) (p : Prop) [Decidable p] (f : List Entry → Int) :
    sumFib cs (fun xs => if p then f xs else 0) = if p then sumFib cs f else 0 := by
  by_cases h : p <;> simp [h, sumFib_zero]

-- Regrouping product counts by their coordinatewise sum vector is exact.
theorem fiber_partition (cs : List (Nat × Nat)) (A B : Int) :
    sumFib cs (fun xs => fiber xs A B) =
      coeff (cs.map Prod.fst) A * coeff (cs.map Prod.snd) B := by
  induction cs generalizing A B with
  | nil =>
    simp only [sumFib, fiber, List.map_nil, coeff]
    by_cases ha : A = 0 <;> by_cases hb : B = 0 <;> simp [ha,hb]
  | cons c cs ih =>
    simp only [sumFib, fiber, List.map_cons, coeff]
    have h1 : sumN (fun e => sumFib cs (fun xs => sumN (fun x =>
        if x ≤ e ∧ e-x ≤ c.2 then fiber xs (A-(x:Int)) (B-((e-x:Nat):Int)) else 0) (c.1+1))) (c.1+c.2+1) =
      sumN (fun e => sumN (fun x => if x ≤ e ∧ e-x ≤ c.2 then
        coeff (cs.map Prod.fst) (A-(x:Int)) * coeff (cs.map Prod.snd) (B-((e-x:Nat):Int)) else 0) (c.1+1)) (c.1+c.2+1) := by
      apply sumN_congr
      intro e he
      rw [sumFib_sumN]
      apply sumN_congr
      intro x hx
      rw [sumFib_ite, ih]
    rw [h1, diagonal_sum c.1 c.2 (fun x y =>
      coeff (cs.map Prod.fst) (A-(x:Int)) * coeff (cs.map Prod.snd) (B-(y:Int)))]
    simp only [sumN_mul_left, sumN_mul_right]

-- All invalid-total fibers vanish, not just those in a tested finite range.
theorem fiber_total_zero (xs : List Entry) (A B : Int) (h : A+B ≠ sumE xs) :
    fiber xs A B = 0 := by
  induction xs generalizing A B with
  | nil =>
    simp only [fiber]
    have hn : ¬(A = 0 ∧ B = 0) := by intro hh; simp [sumE,degree,hh.1,hh.2] at h
    simp [hn]
  | cons a xs ih =>
    simp only [fiber]
    change A+B ≠ (a.e:Int)+sumE xs at h
    apply Eq.trans (sumN_congr _ (fun _ => 0) _ ?_) (sumN_zero_fun _)
    intro x hx
    split
    · rename_i hxx
      apply ih
      have hh : (x:Int)+((a.e-x:Nat):Int) = (a.e:Int) := by omega
      intro he
      apply h
      omega
    · rfl

theorem lo_le_hi (a : Entry) (h : a.e ≤ a.p+a.q) : lo a ≤ hi a := by
  simp [lo,hi]
  omega

theorem fiber_coeff (xs : List Entry) (A B : Int) (hv : valid xs) (hs : A+B = sumE xs) :
    fiber xs A B = coeff (widths xs) (A-sumLo xs) := by
  induction xs generalizing A B with
  | nil =>
    simp [fiber,widths,sumLo,degree,coeff,sumE] at *
    by_cases h : A = 0 <;> simp_all <;> omega
  | cons a xs ih =>
    have ha := hv a (by simp)
    have hv' : valid xs := fun b hb => hv b (by simp [hb])
    have hs' : A+B = (a.e:Int)+sumE xs := by simpa [sumE,degree] using hs
    have hl := lo_le_hi a ha
    have hu : hi a < a.p+1 := by simp [hi]; omega
    simp only [fiber]
    have he : sumN (fun x => if x ≤ a.e ∧ a.e-x ≤ a.q then
        fiber xs (A-(x:Int)) (B-((a.e-x:Nat):Int)) else 0) (a.p+1) =
      sumN (fun x => if lo a ≤ x ∧ x ≤ hi a then
        coeff (widths xs) (A-(x:Int)-sumLo xs) else 0) (a.p+1) := by
      apply sumN_congr
      intro x hx
      have hiff : (x ≤ a.e ∧ a.e-x ≤ a.q) ↔ (lo a ≤ x ∧ x ≤ hi a) := by simp [lo,hi]; omega
      by_cases hxx : x ≤ a.e ∧ a.e-x ≤ a.q
      · simp only [ite_eq_left hxx, ite_eq_left (hiff.mp hxx)]
        apply ih _ _ hv'
        have hh : (x:Int)+((a.e-x:Nat):Int) = (a.e:Int) := by omega
        omega
      · have hnot : ¬ (lo a ≤ x ∧ x ≤ hi a) := fun h => hxx (hiff.mpr h)
        simp only [ite_eq_right hxx, ite_eq_right hnot]
    rw [he]
    have hr : sumN (fun x => if lo a ≤ x ∧ x ≤ hi a then coeff (widths xs) (A-(x:Int)-sumLo xs) else 0) (a.p+1) =
        sumN (fun x => if lo a ≤ x ∧ x ≤ hi a then coeff (widths xs) (A-(lo a:Int)-sumLo xs-((x-lo a:Nat):Int)) else 0) (a.p+1) := by
      apply sumN_congr
      intro x hx
      split
      · rename_i hxx
        congr 1 <;> omega
      · rfl
    rw [hr, sumN_interval (fun x => coeff (widths xs) (A-(lo a:Int)-sumLo xs-(x:Int))) (lo a) (hi a) (a.p+1) hl hu]
    simp only [widths, List.map_cons, coeff, wid, sumLo, degree]
    apply sumN_congr
    intro i hi'
    congr 1 <;> omega


-- All coordinatewise inequalities in the author's (3), in a form that
-- handles zero caps, boundary values, and arbitrary nonnegative h.
theorem move_entry (a : Entry) (h : Nat) (hb : a.p+h ≤ a.q) (hv : a.e ≤ a.p+a.q) :
    lo a ≤ lo (move h a) ∧ hi a ≤ hi (move h a) ∧
    lo (move h a) + hi a ≤ a.e ∧ wid a ≤ wid (move h a) := by
  rcases a with ⟨p,q,e⟩
  simp [lo,hi,wid,move,Nat.min_def] at *
  split <;> split <;> omega

theorem move_valid (h : Nat) (xs : List Entry) (hb : balanced h xs) (hv : valid xs) :
    valid (xs.map (move h)) := by
  intro a ha
  rcases List.mem_map.mp ha with ⟨b,hb',rfl⟩
  have h1 := hb b hb'
  have h2 := hv b hb'
  simp [move]
  omega

theorem move_sumE (h : Nat) (xs : List Entry) : sumE (xs.map (move h)) = sumE xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    change (a.e:Int)+sumE (xs.map (move h)) = (a.e:Int)+sumE xs
    rw [ih]

theorem degree_widths (xs : List Entry) (hv : valid xs) :
    degree (widths xs) = sumHi xs - sumLo xs := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    have ha := lo_le_hi a (hv a (by simp))
    have hv' : valid xs := fun b hb => hv b (by simp [hb])
    change ((hi a-lo a:Nat):Int)+degree (widths xs) =
      (hi a:Int)+sumHi xs - ((lo a:Int)+sumLo xs)
    rw [ih hv']
    omega

theorem move_widths (h : Nat) (xs : List Entry) (hb : balanced h xs) (hv : valid xs) :
    CapsLE (widths xs) (widths (xs.map (move h))) := by
  induction xs with
  | nil => exact CapsLE.nil
  | cons a xs ih =>
    have h1 := move_entry a h (hb a (by simp)) (hv a (by simp))
    have hb' : balanced h xs := fun b hh => hb b (by simp [hh])
    have hv' : valid xs := fun b hh => hv b (by simp [hh])
    exact CapsLE.cons h1.2.2.2 (ih hb' hv')

theorem move_sums (h : Nat) (xs : List Entry) (hb : balanced h xs) (hv : valid xs) :
    sumHi xs ≤ sumHi (xs.map (move h)) ∧
    sumLo (xs.map (move h)) + sumHi xs ≤ sumE xs := by
  induction xs with
  | nil => simp [sumHi,sumLo,sumE,degree]
  | cons a xs ih =>
    have h1 := move_entry a h (hb a (by simp)) (hv a (by simp))
    have hb' : balanced h xs := fun b hh => hb b (by simp [hh])
    have hv' : valid xs := fun b hh => hv b (by simp [hh])
    have h2 := ih hb' hv'
    change (hi a:Int)+sumHi xs ≤ (hi (move h a):Int)+sumHi (xs.map (move h)) ∧
      (lo (move h a):Int)+sumLo (xs.map (move h)) + ((hi a:Int)+sumHi xs) ≤ (a.e:Int)+sumE xs
    rcases h1 with ⟨_,hhi,hlo,_⟩
    omega

-- Main per-fiber inequality. No positivity or feasible-total hypothesis is
-- needed beyond balanced caps and A-B>=h: infeasible totals are explicit.
theorem fiber_transfer (h : Nat) (xs : List Entry) (A B : Int)
    (hb : balanced h xs) (hv : valid xs) (hAB : (h:Int) ≤ A-B) :
    fiber xs A B ≤ fiber (xs.map (move h)) (A-(h:Int)) (B+(h:Int)) := by
  by_cases hs : A+B = sumE xs
  · have hv' := move_valid h xs hb hv
    have hs' : A-(h:Int)+(B+(h:Int)) = sumE (xs.map (move h)) := by rw [move_sumE]; omega
    rw [fiber_coeff xs A B hv hs, fiber_coeff _ _ _ hv' hs']
    rw [coeff_symm (widths xs) (A-sumLo xs), degree_widths xs hv]
    have he : sumHi xs-sumLo xs-(A-sumLo xs) = sumHi xs-A := by omega
    rw [he]
    apply Int.le_trans (coeff_caps_mono (move_widths h xs hb hv) (sumHi xs-A))
    have hsum := move_sums h xs hb hv
    apply coeff_compare
    · omega
    · rw [degree_widths _ hv']; omega
  · have hs' : A-(h:Int)+(B+(h:Int)) ≠ sumE (xs.map (move h)) := by rw [move_sumE]; omega
    rw [fiber_total_zero xs A B hs, fiber_total_zero _ _ _ hs']
    exact Int.le_refl _

def capsBalanced (h : Nat) (cs : List (Nat × Nat)) : Prop := ∀ c ∈ cs, c.1+h ≤ c.2

theorem sumFib_move (h : Nat) (cs : List (Nat × Nat)) (hb : capsBalanced h cs) (f : List Entry → Int) :
    sumFib cs (fun xs => f (xs.map (move h))) = sumFib (moveCaps h cs) f := by
  induction cs generalizing f with
  | nil => rfl
  | cons c cs ih =>
    have hc := hb c (by simp)
    have hb' : capsBalanced h cs := fun b hh => hb b (by simp [hh])
    simp only [sumFib, moveCaps, List.map_cons]
    have hr : c.1+h+(c.2-h)+1 = c.1+c.2+1 := by omega
    rw [hr]
    apply sumN_congr
    intro e he
    exact ih hb' (fun xs => f (⟨c.1+h,c.2-h,e⟩::xs))

theorem cap_transfer (cs : List (Nat × Nat)) (h : Nat) (A B : Int)
    (hb : capsBalanced h cs) (hAB : (h:Int) ≤ A-B) :
    coeff (cs.map Prod.fst) A * coeff (cs.map Prod.snd) B ≤
      coeff ((moveCaps h cs).map Prod.fst) (A-(h:Int)) *
        coeff ((moveCaps h cs).map Prod.snd) (B+(h:Int)) := by
  rw [← fiber_partition, ← fiber_partition, ← sumFib_move h cs hb]
  apply sumFib_le
  intro xs hx hv
  apply fiber_transfer h xs A B _ hv hAB
  intro a ha
  have hmem : (a.p,a.q) ∈ cs := by rw [← hx]; exact List.mem_map.mpr ⟨a,ha,rfl⟩
  exact hb _ hmem

#print axioms coeff_compare
#print axioms fiber_partition
#print axioms fiber_transfer
#print axioms cap_transfer


-- Out-of-support coefficients vanish, and all degrees in the support occur.
theorem coeff_zero_outside (vs : List Nat) (t : Int) (h : t < 0 ∨ degree vs < t) : coeff vs t = 0 := by
  induction vs generalizing t with
  | nil =>
    simp [degree] at h
    simp [coeff, show t ≠ 0 by omega]
  | cons v vs ih =>
    simp only [coeff]
    apply Eq.trans (sumN_congr _ (fun _ => 0) _ ?_) (sumN_zero_fun _)
    intro i hi
    apply ih
    change t < 0 ∨ (v:Int)+degree vs < t at h
    omega

theorem sumN_positive_at (f : Nat → Int) (n i : Nat) (hi : i < n)
    (hn : ∀ j, j < n → 0 ≤ f j) (hp : 0 < f i) : 0 < sumN f n := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [sumN_succ]
    by_cases h : i < n
    · have h1 := ih h (fun j hj => hn j (by omega))
      have h2 := hn n (by omega)
      omega
    · have h1 := sumN_nonneg f n (fun j hj => hn j (by omega))
      have he : i = n := by omega
      subst i
      omega

theorem coeff_positive (vs : List Nat) (t : Int) (h : 0 ≤ t ∧ t ≤ degree vs) : 0 < coeff vs t := by
  induction vs generalizing t with
  | nil =>
    simp [degree] at h
    have he : t = 0 := by omega
    simp [coeff,he]
  | cons v vs ih =>
    change 0 ≤ t ∧ t ≤ (v:Int)+degree vs at h
    simp only [coeff]
    let i := min v t.toNat
    apply sumN_positive_at _ _ i (by dsimp [i]; omega) (fun j hj => coeff_nonneg _ _)
    apply ih
    dsimp [i]
    have hd := degree_nonneg vs
    omega

-- A first distinguished maximum at position t+1 is preceded by t strict
-- caps k-1; the remaining coordinates are capped by k.
def capAt (k t : Nat) : Nat := if t = 0 then k else k-1

def maxCaps : Nat → Nat → Nat → List Nat
  | 0, _, _ => []
  | m+1,k,t => capAt k t :: maxCaps m k (t-1)

def maxPairs : Nat → Nat → Nat → Nat → List (Nat × Nat)
  | 0, _, _, _ => []
  | m+1,k,t,u => (capAt k t,capAt (k+2) u) :: maxPairs m k (t-1) (u-1)

theorem capAt_le (k t : Nat) : capAt k t ≤ k := by simp [capAt]; split <;> omega

theorem capAt_step (k t : Nat) (hk : 0 < k) : capAt k t + 1 = capAt (k+1) t := by
  simp [capAt]; split <;> omega

theorem capAt_down (k t : Nat) : capAt (k+2) t - 1 = capAt (k+1) t := by
  simp [capAt]; split <;> omega

theorem maxPairs_fst (m k t u : Nat) : (maxPairs m k t u).map Prod.fst = maxCaps m k t := by
  induction m generalizing t u <;> simp [maxPairs, maxCaps, *]

theorem maxPairs_snd (m k t u : Nat) : (maxPairs m k t u).map Prod.snd = maxCaps m (k+2) u := by
  induction m generalizing t u <;> simp [maxPairs, maxCaps, *]

theorem maxPairs_balanced (m k t u : Nat) : capsBalanced 1 (maxPairs m k t u) := by
  induction m generalizing t u with
  | zero => simp [capsBalanced,maxPairs]
  | succ m ih =>
    intro c hc
    simp only [maxPairs,List.mem_cons] at hc
    rcases hc with hc | hc
    · subst c
      simp [capAt]
      split <;> split <;> omega
    · exact ih (t-1) (u-1) c hc

theorem maxPairs_move_fst (m k t u : Nat) (hk : 0 < k) :
    (moveCaps 1 (maxPairs m k t u)).map Prod.fst = maxCaps m (k+1) t := by
  induction m generalizing t u with
  | zero => rfl
  | succ m ih =>
    change (capAt k t + 1) :: (moveCaps 1 (maxPairs m k (t-1) (u-1))).map Prod.fst =
      capAt (k+1) t :: maxCaps m (k+1) (t-1)
    rw [capAt_step k t hk, ih]

theorem maxPairs_move_snd (m k t u : Nat) :
    (moveCaps 1 (maxPairs m k t u)).map Prod.snd = maxCaps m (k+1) u := by
  induction m generalizing t u with
  | zero => rfl
  | succ m ih =>
    change (capAt (k+2) u - 1) :: (moveCaps 1 (maxPairs m k (t-1) (u-1))).map Prod.snd =
      capAt (k+1) u :: maxCaps m (k+1) (u-1)
    rw [capAt_down, ih]

theorem maxCaps_zero (m k : Nat) : maxCaps m k 0 = List.replicate m k := by
  induction m <;> simp [maxCaps, capAt, List.replicate_succ, *]

theorem maxCaps_succ (m k t : Nat) : maxCaps (m+1) k (t+1) = (k-1)::maxCaps m k t := by
  simp [maxCaps,capAt]

theorem degree_replicate (m k : Nat) : degree (List.replicate m k) = (m:Int)*(k:Int) := by
  induction m with
  | zero => simp [degree]
  | succ m ih => simp [List.replicate_succ,degree,ih,Int.add_mul,Int.add_comm]

theorem maxCaps_degree (m k t : Nat) : degree (maxCaps m k t) ≤ (m:Int)*(k:Int) := by
  induction m generalizing t with
  | zero => simp [maxCaps,degree]
  | succ m ih =>
    simp only [maxCaps,degree,Int.natCast_succ,Int.add_mul,Int.one_mul]
    have h1 := ih (t-1)
    have h2 := capAt_le k t
    omega

-- m is the number of OTHER parts, so the original length is m+1.
-- At k=0 a noninitial first maximum is impossible, not a truncated cap.
def firstCount (m k : Nat) (S : Int) (t : Nat) : Int :=
  if k = 0 ∧ t ≠ 0 then 0 else coeff (maxCaps m k t) (S-(k:Int))

def maxCount (m k : Nat) (S : Int) : Int :=
  sumN (fun t => firstCount m k S t) (m+1)

theorem firstCount_nonneg (m k : Nat) (S : Int) (t : Nat) : 0 ≤ firstCount m k S t := by
  unfold firstCount
  split
  · omega
  · exact coeff_nonneg _ _

theorem maxCount_nonneg (m k : Nat) (S : Int) : 0 ≤ maxCount m k S :=
  sumN_nonneg _ _ (fun t _ => firstCount_nonneg m k S t)

theorem firstCount_zero (m k : Nat) (S : Int) (t : Nat)
    (h : S < (k:Int) ∨ (m:Int)*(k:Int)+(k:Int) < S) : firstCount m k S t = 0 := by
  unfold firstCount
  split
  · rfl
  · apply coeff_zero_outside
    have hd := maxCaps_degree m k t
    omega

theorem firstCount_cross (m k : Nat) (S : Int) (t u : Nat) :
    firstCount m k S t * firstCount m (k+2) S u ≤
      firstCount m (k+1) S t * firstCount m (k+1) S u := by
  by_cases hk : k = 0
  · subst k
    have hzero : firstCount m 0 S t * firstCount m 2 S u = 0 := by
      by_cases hS : S = 0
      · rw [firstCount_zero m 2 S u (Or.inl (by omega)), Int.mul_zero]
      · rw [firstCount_zero m 0 S t (by simp; omega), Int.zero_mul]
    rw [hzero]
    exact Int.mul_nonneg (firstCount_nonneg _ _ _ _) (firstCount_nonneg _ _ _ _)
  · have hkp : 0 < k := by omega
    have h := cap_transfer (maxPairs m k t u) 1 (S-(k:Int)) (S-((k+2:Nat):Int))
      (maxPairs_balanced m k t u) (by omega)
    rw [maxPairs_fst,maxPairs_snd,maxPairs_move_fst m k t u hkp,maxPairs_move_snd] at h
    have he1 : S-(k:Int)-(1:Nat) = S-((k+1:Nat):Int) := by omega
    have he2 : S-((k+2:Nat):Int)+(1:Nat) = S-((k+1:Nat):Int) := by omega
    rw [he1,he2] at h
    simpa [firstCount,hk] using h

theorem sumN_product (f g : Nat → Int) (n m : Nat) :
    sumN f n * sumN g m = sumN (fun i => sumN (fun j => f i*g j) m) n := by
  simp only [sumN_mul_left, sumN_mul_right]

-- This is the universal log-concavity statement (all totals, lengths>=1,
-- all natural maximum indices; the center is k+1).
theorem maximum_log_concave (m k : Nat) (S : Int) :
    maxCount m k S * maxCount m (k+2) S ≤
      maxCount m (k+1) S * maxCount m (k+1) S := by
  simp only [maxCount, sumN_product]
  apply sumN_le
  intro t ht
  apply sumN_le
  intro u hu
  exact firstCount_cross m k S t u

-- Literal source correspondence: exact-max counts are the difference of
-- the coefficients with uniform caps k and k-1 (zero for negative cap).
def boundedCount (n k : Nat) (S : Int) : Int := coeff (List.replicate n k) S

def sourceCount (m k : Nat) (S : Int) : Int :=
  boundedCount (m+1) k S - (if k=0 then 0 else boundedCount (m+1) (k-1) S)

theorem sumN_sub (f g : Nat → Int) (n : Nat) :
    sumN (fun i => f i - g i) n = sumN f n - sumN g n := by
  induction n with
  | zero => simp
  | succ n ih => simp only [sumN_succ,ih]; omega

theorem maxCount_recur (m k : Nat) (S : Int) (hk : 0 < k) :
    maxCount (m+1) k S = boundedCount (m+1) k (S-(k:Int)) +
      sumN (fun a => maxCount m k (S-(a:Int))) k := by
  simp only [maxCount, sumN_head (fun t => firstCount (m+1) k S t) (m+1)]
  have he : firstCount (m+1) k S 0 = boundedCount (m+1) k (S-(k:Int)) := by
    simp [firstCount,maxCaps_zero,boundedCount]
  rw [he]
  congr 1
  have h1 : sumN (fun t => firstCount (m+1) k S (t+1)) (m+1) =
    sumN (fun t => sumN (fun a => firstCount m k (S-(a:Int)) t) k) (m+1) := by
    apply sumN_congr
    intro t ht
    simp only [firstCount,show k ≠ 0 by omega,false_and,ite_false,maxCaps_succ,coeff]
    rw [show k-1+1=k by omega]
    apply sumN_congr
    intro a ha
    congr 1 <;> omega
  rw [h1,sumN_swap]

theorem sourceCount_recur (m k : Nat) (S : Int) (hk : 0 < k) :
    sourceCount (m+1) k S = boundedCount (m+1) k (S-(k:Int)) +
      sumN (fun a => sourceCount m k (S-(a:Int))) k := by
  simp only [sourceCount, show k ≠ 0 by omega, ite_false, boundedCount]
  rw [sumN_sub]
  simp only [List.replicate_succ,coeff]
  rw [show k-1+1=k by omega]
  simp only [sumN_succ]
  omega

theorem maxCount_zero_cap (m : Nat) (S : Int) : maxCount m 0 S = sourceCount m 0 S := by
  simp only [maxCount,sumN_head]
  have h1 : firstCount m 0 S 0 = boundedCount m 0 S := by
    simp [firstCount,maxCaps_zero,boundedCount]
  have h2 : sumN (fun i => firstCount m 0 S (i+1)) m = 0 := by
    apply Eq.trans (sumN_congr _ (fun _ => 0) _ ?_) (sumN_zero_fun _)
    intro i hi
    simp [firstCount]
  rw [h1,h2]
  simp [sourceCount,boundedCount,List.replicate_succ,coeff]

theorem maxCount_source (m k : Nat) (S : Int) : maxCount m k S = sourceCount m k S := by
  by_cases hk : k = 0
  · subst k; exact maxCount_zero_cap m S
  · have hp : 0 < k := by omega
    induction m generalizing S with
    | zero =>
      simp only [maxCount,sumN_succ,sumN_zero,Int.zero_add,firstCount,maxCaps,coeff,sourceCount,
        hk,false_and,ite_false,boundedCount,List.replicate_succ,List.replicate_zero]
      have he := sumN_succ (fun a => if S - (a:Int) = 0 then 1 else 0) (k-1)
      rw [show k-1+1=k by omega] at he
      omega
    | succ m ih =>
      rw [maxCount_recur m k S hp, sourceCount_recur m k S hp]
      congr 1
      apply sumN_congr
      intro i hi
      exact ih _

theorem source_log_concave (m k : Nat) (S : Int) :
    sourceCount m k S * sourceCount m (k+2) S ≤
      sourceCount m (k+1) S * sourceCount m (k+1) S := by
  simpa only [maxCount_source] using maximum_log_concave m k S

#print axioms maximum_log_concave
#print axioms maxCount_source
#print axioms source_log_concave


-- The coefficient definition is an actual count of recursively enumerated
-- bounded integer vectors, not merely an unconnected numerical function.
def vectors : List Nat → List (List Nat)
  | [] => [[]]
  | v::vs => (List.range (v+1)).flatMap (fun x => (vectors vs).map (fun xs => x::xs))

theorem sumN_list_range (f : Nat → Int) (n : Nat) :
    sumN f n = ((List.range n).map f).sum := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumN_succ,List.range_succ,ih,List.sum_append]

theorem cast_list_sum (xs : List Nat) : ((xs.sum:Nat):Int) = (xs.map (fun x : Nat => (x:Int))).sum := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp [List.sum_cons,ih]

theorem coeff_counts_vectors (vs : List Nat) (t : Int) :
    coeff vs t = ((vectors vs).countP (fun xs => decide (((xs.sum:Nat):Int) = t)):Int) := by
  induction vs generalizing t with
  | nil =>
    by_cases ht : t = 0
    · subst t; decide
    · simp [coeff,vectors,ht,show (0:Int) ≠ t by omega]
  | cons v vs ih =>
    simp only [coeff,vectors,List.countP_flatMap]
    rw [cast_list_sum]
    simp only [List.map_map]
    rw [← sumN_list_range]
    apply sumN_congr
    intro x hx
    rw [ih]
    simp only [Function.comp_apply,List.countP_map]
    congr 2
    funext xs
    simp only [Function.comp_apply,List.sum_cons,Int.natCast_add]
    have heq : ((xs.sum : Nat) : Int) = t - (x : Int) ↔ (x : Int) + ((xs.sum : Nat) : Int) = t := by omega
    simp [heq]
    rfl

-- Exact support of the maximum counts, including the zero-total case.
theorem maxCount_support (m k : Nat) (S : Int) :
    0 < maxCount m k S ↔ (k:Int) ≤ S ∧ S ≤ (m:Int)*(k:Int)+(k:Int) := by
  constructor
  · intro hp
    by_cases hn : (k:Int) ≤ S ∧ S ≤ (m:Int)*(k:Int)+(k:Int)
    · exact hn
    exfalso
    have hz : maxCount m k S = 0 := by
      unfold maxCount
      apply Eq.trans (sumN_congr _ (fun _ => 0) _ ?_) (sumN_zero_fun _)
      intro t ht
      exact firstCount_zero m k S t (by omega)
    omega
  · intro hs
    unfold maxCount
    apply sumN_positive_at _ _ 0 (by omega) (fun j hj => firstCount_nonneg _ _ _ _)
    simp only [firstCount,ne_eq,not_true_eq_false,and_false,ite_false,maxCaps_zero]
    apply coeff_positive
    rw [degree_replicate]
    omega

theorem maxCount_zero_outside (m k : Nat) (S : Int)
    (h : S < (k:Int) ∨ (m:Int)*(k:Int)+(k:Int) < S) : maxCount m k S = 0 := by
  have hnon := maxCount_nonneg m k S
  have hn : ¬ 0 < maxCount m k S := by rw [maxCount_support]; omega
  omega

theorem support_right (m i j : Nat) (S : Int) (hij : i ≤ j)
    (hi : 0 < maxCount m i S) (hj : (j:Int) ≤ S) : 0 < maxCount m j S := by
  rw [maxCount_support] at hi ⊢
  have hm : 0 ≤ (m:Int) := by omega
  have hmul := Int.mul_le_mul_of_nonneg_left (show (i:Int) ≤ (j:Int) by omega) hm
  omega

theorem strict_descent_step (m k : Nat) (S : Int)
    (h : maxCount m (k+1) S < maxCount m k S) (hp : 0 < maxCount m (k+1) S) :
    maxCount m (k+2) S < maxCount m (k+1) S := by
  by_cases hn : maxCount m (k+2) S < maxCount m (k+1) S
  · exact hn
  exfalso
  have h1 := Int.mul_lt_mul_of_pos_right h hp
  have h2 := Int.mul_le_mul_of_nonneg_left (show maxCount m (k+1) S ≤ maxCount m (k+2) S by omega)
    (maxCount_nonneg m k S)
  have h3 := maximum_log_concave m k S
  omega

theorem strict_descent_until_end (m i j : Nat) (S : Int) (hij : i ≤ j)
    (hd : maxCount m (i+1) S < maxCount m i S) (hj : (j:Int)+1 ≤ S) :
    maxCount m (j+1) S < maxCount m j S := by
  have hp : 0 < maxCount m i S := by have := maxCount_nonneg m (i+1) S; omega
  obtain ⟨d,rfl⟩ := Nat.exists_eq_add_of_le hij
  induction d with
  | zero => simpa using hd
  | succ d ih =>
    have h1 := ih (by omega) (by omega)
    have hpos := support_right m i (i+d+1) S (by omega) hp (by omega)
    have h2 := strict_descent_step m (i+d) S h1 hpos
    simpa [Nat.add_assoc] using h2

theorem descent_persists (m i j : Nat) (S : Int) (hij : i ≤ j)
    (hd : maxCount m (i+1) S < maxCount m i S) :
    maxCount m (j+1) S ≤ maxCount m j S := by
  by_cases hj : (j:Int)+1 ≤ S
  · have := strict_descent_until_end m i j S hij hd hj
    omega
  · rw [maxCount_zero_outside m (j+1) S (Or.inl (by omega))]
    exact maxCount_nonneg _ _ _

-- Elementary least witness, avoiding any external finset or search library.
theorem least_witness (p : Nat → Prop) (n : Nat) (h : p n) :
    ∃ k, p k ∧ ∀ j, j < k → ¬ p j := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hsmall : ∃ j, j < n ∧ p j
    · obtain ⟨j,hj,hp⟩ := hsmall
      exact ih j hj hp
    · exact ⟨n,h,fun j hj hp => hsmall ⟨j,hj,hp⟩⟩

-- The exact weak-unimodality clause of Li follows. This definition gives
-- monotonicity on all natural indices on both sides of a single peak.
theorem maximum_unimodal (m : Nat) (S : Int) :
    ∃ k : Nat, (∀ j, j < k → maxCount m j S ≤ maxCount m (j+1) S) ∧
      (∀ j, k ≤ j → maxCount m (j+1) S ≤ maxCount m j S) := by
  by_cases h : ∃ i : Nat, maxCount m (i+1) S < maxCount m i S
  · obtain ⟨i,hi⟩ := h
    obtain ⟨k,hk,hmin⟩ := least_witness (fun j => maxCount m (j+1) S < maxCount m j S) i hi
    refine ⟨k,?_,?_⟩
    · intro j hj
      have := hmin j hj
      omega
    · intro j hj
      exact descent_persists m k j S hj hk
  · refine ⟨S.toNat+1,?_,?_⟩
    · intro j hj
      by_cases hn : maxCount m j S ≤ maxCount m (j+1) S
      · exact hn
      exfalso
      exact h ⟨j,by omega⟩
    · intro j hj
      rw [maxCount_zero_outside m (j+1) S (Or.inl (by omega))]
      exact maxCount_nonneg _ _ _

theorem source_unimodal (m : Nat) (S : Int) :
    ∃ k : Nat, (∀ j, j < k → sourceCount m j S ≤ sourceCount m (j+1) S) ∧
      (∀ j, k ≤ j → sourceCount m (j+1) S ≤ sourceCount m j S) := by
  simpa only [maxCount_source] using maximum_unimodal m S

-- Li's parameters: n=m+1 positive parts of total (c+1)n; after subtracting
-- one from each, weak total c*n and weak maximum k=q-1.
theorem li_unimodality (m c : Nat) :
    ∃ k : Nat,
      (∀ j, j < k → sourceCount m j ((c*(m+1):Nat):Int) ≤ sourceCount m (j+1) ((c*(m+1):Nat):Int)) ∧
      (∀ j, k ≤ j → sourceCount m (j+1) ((c*(m+1):Nat):Int) ≤ sourceCount m j ((c*(m+1):Nat):Int)) :=
  source_unimodal m ((c*(m+1):Nat):Int)

#print axioms coeff_counts_vectors
#print axioms maxCount_support
#print axioms li_unimodality

end Li46
