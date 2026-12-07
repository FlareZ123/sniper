import Std
open Lean.Grind

namespace Agent84.Biro

variable {K : Type} [Field K]
local instance : NatCast K := Semiring.natCast

-- All sums are explicit finite sums; no polynomial or matrix library.
def sumN (f : Nat → K) : Nat → K
  | 0 => 0
  | n+1 => sumN f n + f n

theorem sumN_congr (f g : Nat → K) (n : Nat)
    (h : ∀ i, i < n → f i = g i) : sumN f n = sumN g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumN, sumN, ih (fun i hi => h i (by omega)), h n (by omega)]

theorem sumN_zero (n : Nat) : sumN (fun _ => (0:K)) n = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN,ih]; grind

theorem sumN_add (f g : Nat → K) (n : Nat) :
    sumN (fun i => f i + g i) n = sumN f n + sumN g n := by
  induction n with
  | zero => simp [sumN]; grind
  | succ n ih => simp only [sumN, ih]; grind

theorem sumN_sub (f g : Nat → K) (n : Nat) :
    sumN (fun i => f i - g i) n = sumN f n - sumN g n := by
  induction n with
  | zero => simp [sumN]; grind
  | succ n ih => simp only [sumN, ih]; grind

theorem sumN_scale (f : Nat → K) (a : K) (n : Nat) :
    sumN (fun i => a * f i) n = a * sumN f n := by
  induction n with
  | zero => simp [sumN]; grind
  | succ n ih => simp only [sumN, ih]; grind

theorem sumN_shift (f : Nat → K) (n : Nat) :
    sumN f (n+1) = f 0 + sumN (fun i => f (i+1)) n := by
  induction n with
  | zero => simp [sumN]; grind
  | succ n ih => simp only [sumN] at ih ⊢; grind

-- Positive-index convolution: e(0)p(k)+...+e(k-1)p(1).
def conv (e p : Nat → K) (k : Nat) : K :=
  sumN (fun i => e i * p (k-i)) k

def mulLin (a : K) (e : Nat → K) : Nat → K
  | 0 => e 0
  | j+1 => e (j+1) - a * e j

theorem conv_add (e p q : Nat → K) (k : Nat) :
    conv e (fun j => p j + q j) k = conv e p k + conv e q k := by
  unfold conv
  rw [← sumN_add]
  apply sumN_congr
  intro i _; grind

theorem conv_linear (e p : Nat → K) (a : K) (k : Nat) :
    conv (mulLin a e) p (k+1) = conv e p (k+1) - a * conv e p k := by
  unfold conv
  rw [sumN_shift, sumN_shift (fun i => e i * p (k+1-i))]
  simp only [mulLin]
  have he : sumN (fun i => (e (i+1) - a*e i) * p (k+1-(i+1))) k =
      sumN (fun i => e (i+1) * p (k+1-(i+1)) - a*(e i*p (k-i))) k := by
    apply sumN_congr; intro i _; have hs : k+1-(i+1) = k-i := by omega
    rw [hs]; grind
  rw [he, sumN_sub, sumN_scale]
  grind

theorem conv_power_step (e : Nat → K) (a : K) (k : Nat) :
    conv e (fun j => a^j) (k+1) = a * conv e (fun j => a^j) k + e k * a := by
  unfold conv
  rw [sumN]
  have he : sumN (fun i => e i * a^(k+1-i)) k =
      sumN (fun i => a*(e i*a^(k-i))) k := by
    apply sumN_congr; intro i hi
    have hs : k+1-i = (k-i)+1 := by omega
    rw [hs, Semiring.pow_succ]; grind
  rw [he, sumN_scale]
  have hs : k+1-k=1 := by omega
  rw [hs]
  simp only [Semiring.pow_one]

theorem conv_linear_power (e : Nat → K) (a : K) (k : Nat) :
    conv (mulLin a e) (fun j => a^j) (k+1) = a*e k := by
  rw [conv_linear, conv_power_step]; grind

-- Coefficients of product(1-a*z) in increasing z degree.
def coeff : List K → Nat → K
  | [], j => if j=0 then 1 else 0
  | a::xs, j => mulLin a (coeff xs) j

def powerSum (xs : List K) (j : Nat) : K := (xs.map (fun x => x^j)).sum

theorem coeff_zero (xs : List K) : coeff xs 0 = 1 := by
  induction xs with
  | nil => simp [coeff]
  | cons a xs ih => simpa [coeff, mulLin] using ih

theorem coeff_above (xs : List K) (j : Nat) (hj : xs.length < j) : coeff xs j = 0 := by
  induction xs generalizing j with
  | nil => simp [coeff]; omega
  | cons a xs ih =>
    cases j with
    | zero => simp at hj
    | succ j =>
      simp only [coeff, mulLin]
      rw [ih (j+1) (by simp at hj; omega), ih j (by simp at hj; omega)]
      grind

theorem powerSum_cons (a : K) (xs : List K) (j : Nat) :
    powerSum (a::xs) j = a^j + powerSum xs j := by rfl

-- Newton's identity proved by induction over the actual root list.
theorem newton (xs : List K) (k : Nat) :
    (k:K) * coeff xs k = -conv (coeff xs) (powerSum xs) k := by
  induction xs generalizing k with
  | nil =>
    have he : conv (coeff ([] : List K)) (powerSum []) k = 0 := by
      unfold conv
      rw [← sumN_zero (K:=K) k]
      apply sumN_congr; intro i _; simp [powerSum]; grind
    rw [he]
    by_cases hz : k=0
    · subst k; rw [Semiring.natCast_zero]; grind
    · simp [coeff,hz]; grind
  | cons a xs ih =>
    cases k with
    | zero => simp [conv,sumN,Semiring.natCast_zero]; grind
    | succ k =>
      have hp : powerSum (a::xs) = fun j => a^j + powerSum xs j := by
        funext j; exact powerSum_cons a xs j
      have hc : coeff (a::xs) = mulLin a (coeff xs) := by rfl
      rw [hp,hc,conv_add,conv_linear_power,conv_linear]
      rw [mulLin, Semiring.natCast_succ]
      have hnext := ih (k+1)
      rw [Semiring.natCast_succ] at hnext
      have hprev := ih k
      grind

-- Equal initial power sums force equal initial signed coefficients.
theorem coeff_eq_of_moments (xs ys : List K) (m : Nat)
    (hc : ∀ j, 1 ≤ j → j ≤ m → (j:K) ≠ 0)
    (hm : ∀ j, 1 ≤ j → j ≤ m → powerSum xs j = powerSum ys j) :
    ∀ j, j ≤ m → coeff xs j = coeff ys j := by
  intro j hj
  induction j using Nat.strongRecOn with
  | ind j ih =>
    by_cases hz : j=0
    · subst j; rw [coeff_zero,coeff_zero]
    · have he : conv (coeff xs) (powerSum xs) j = conv (coeff ys) (powerSum ys) j := by
        unfold conv; apply sumN_congr
        intro i hi
        rw [ih i hi (by omega), hm (j-i) (by omega) (by omega)]
      have hnx := newton xs j
      have hny := newton ys j
      rw [he] at hnx
      have hmul : (j:K) * (coeff xs j - coeff ys j) = 0 := by grind
      rcases Field.of_mul_eq_zero hmul with h | h
      · exact False.elim (hc j (by omega) hj h)
      · grind

def rootProduct (xs : List K) (x : K) : K := (xs.map (fun a => x-a)).prod

theorem conv_evaluation (xs : List K) (x : K) :
    conv (coeff xs) (fun j => x^j) (xs.length+1) = x * rootProduct xs x := by
  induction xs with
  | nil => simp [conv,sumN,coeff,rootProduct,Semiring.pow_one]; grind
  | cons a xs ih =>
    simp only [List.length_cons,coeff]
    rw [conv_linear,conv_power_step,coeff_above xs (xs.length+1) (by omega),ih]
    simp [rootProduct]; grind

theorem rootProduct_zero (xs : List K) (x : K) (h : x ∈ xs) : rootProduct xs x = 0 := by
  induction xs with
  | nil => simp at h
  | cons a xs ih =>
    simp only [List.mem_cons] at h
    rcases h with h | h
    · subst a; simp [rootProduct]; grind
    · have he := ih h; simp [rootProduct] at he ⊢; rw [he]; grind

theorem rootProduct_nonzero (xs : List K) (x : K) (h : x ∉ xs) : rootProduct xs x ≠ 0 := by
  induction xs with
  | nil => simp [rootProduct]; grind
  | cons a xs ih =>
    simp only [List.mem_cons,_root_.not_or] at h
    have hn := ih h.2
    simp [rootProduct] at hn ⊢
    intro hz; rcases Field.of_mul_eq_zero hz with he | he
    · apply h.1; grind
    · exact hn he

-- Translation-difference Newton bridge: disjoint nonzero equal-size root lists
-- cannot have equal first m moments unless both are empty.
theorem disjoint_equal_power_sums_empty (xs ys : List K) (m : Nat)
    (hlenx : xs.length = m) (hleny : ys.length = m)
    (hnz : ∀ x ∈ xs, x ≠ 0)
    (hdis : ∀ x ∈ xs, x ∉ ys)
    (hc : ∀ j, 1 ≤ j → j ≤ m → (j:K) ≠ 0)
    (hm : ∀ j, 1 ≤ j → j ≤ m → powerSum xs j = powerSum ys j) : xs = [] := by
  cases xs with
  | nil => rfl
  | cons x xs =>
    exfalso
    have he := coeff_eq_of_moments (x::xs) ys m hc hm
    have hconv : conv (coeff (x::xs)) (fun j => x^j) (m+1) =
        conv (coeff ys) (fun j => x^j) (m+1) := by
      unfold conv; apply sumN_congr
      intro i hi; rw [he i (by omega)]
    rw [← hlenx,conv_evaluation,hlenx,← hleny,conv_evaluation] at hconv
    have hmem : x ∈ x::xs := by simp
    rw [rootProduct_zero (x::xs) x hmem] at hconv
    have hmul : x * rootProduct ys x = 0 := by grind
    rcases Field.of_mul_eq_zero hmul with h | h
    · exact hnz x hmem h
    · exact rootProduct_nonzero ys x (hdis x hmem) h

-- Finite cyclic-subgroup power sums: actual polynomial evaluation, not an
-- assumed window. A generator has exact order t.
def eval (f : Nat → K) (degree : Nat) (x : K) : K :=
  sumN (fun j => f j * x^j) (degree+1)

theorem pow_iter (x : K) (i j : Nat) : (x^i)^j = x^(i*j) := by
  induction j with
  | zero => simp [Semiring.pow_zero]
  | succ j ih => rw [Semiring.pow_succ, ih, Nat.mul_succ, Semiring.pow_add]

theorem geom_telescopes (a : K) (t : Nat) :
    (a-1) * sumN (fun i => a^i) t = a^t-1 := by
  induction t with
  | zero => simp [sumN, Semiring.pow_zero]; grind
  | succ t ih => rw [sumN, Semiring.pow_succ]; grind

theorem cyclic_power_sum (a : K) (t j : Nat) (ht : a^t = 1)
    (hord : ∀ k, 1 ≤ k → k < t → a^k ≠ 1) (hj : 1 ≤ j) (hjt : j < t) :
    sumN (fun i => (a^i)^j) t = 0 := by
  have he : sumN (fun i => (a^i)^j) t = sumN (fun i => (a^j)^i) t := by
    apply sumN_congr; intro i _; rw [pow_iter, pow_iter, Nat.mul_comm]
  rw [he]
  have hg := geom_telescopes (a^j) t
  rw [pow_iter, Nat.mul_comm, ← pow_iter, ht, Semiring.one_pow] at hg
  have hh : (a^j-1) * sumN (fun i => (a^j)^i) t = 0 := by grind
  rcases Field.of_mul_eq_zero hh with h | h
  · exfalso; apply hord j hj hjt; grind
  · exact h

theorem sumN_swap (f : Nat → Nat → K) (n m : Nat) :
    sumN (fun i => sumN (f i) m) n = sumN (fun j => sumN (fun i => f i j) n) m := by
  induction n with
  | zero => simpa [sumN] using (sumN_zero (K:=K) m).symm
  | succ n ih =>
    rw [sumN, ih]
    have he : sumN (fun j => sumN (fun i => f i j) (n+1)) m =
        sumN (fun j => sumN (fun i => f i j) n + f n j) m := by rfl
    rw [he, sumN_add]

-- Degree <= d and 1 <= j < t-d imply the actual polynomial evaluation
-- sum over a cyclic subgroup has zero j-th moment.
theorem eval_moment_zero (f : Nat → K) (d t j : Nat) (a : K)
    (ht : a^t = 1) (hord : ∀ k, 1 ≤ k → k < t → a^k ≠ 1)
    (hj : 1 ≤ j) (hdeg : d+j < t) :
    sumN (fun i => eval f d (a^i) * (a^i)^j) t = 0 := by
  have he : sumN (fun i => eval f d (a^i) * (a^i)^j) t =
      sumN (fun i => sumN (fun k => f k * (a^i)^(k+j)) (d+1)) t := by
    apply sumN_congr; intro i _
    unfold eval
    have hs : sumN (fun k => f k * (a^i)^(k+j)) (d+1) =
        sumN (fun k => (a^i)^j * (f k*(a^i)^k)) (d+1) := by
      apply sumN_congr; intro k _; rw [Semiring.pow_add]; grind
    rw [hs,sumN_scale]; grind
  rw [he,sumN_swap]
  rw [← sumN_zero (K:=K) (d+1)]
  apply sumN_congr; intro k hk
  rw [sumN_scale,cyclic_power_sum a t (k+j) ht hord (by omega) (by omega)]
  grind

def cyclicList (a : K) (t : Nat) : List K := (List.range t).map (fun i => a^i)

theorem list_sum_append (xs ys : List K) : (xs++ys).sum = xs.sum + ys.sum := by
  induction xs with
  | nil => simp; grind
  | cons x xs ih => simp only [List.cons_append,List.sum_cons,ih]; grind

theorem sumN_list (f : Nat → K) (n : Nat) :
    sumN f n = ((List.range n).map f).sum := by
  induction n with
  | zero => rfl
  | succ n ih => rw [sumN, ih, List.range_succ, List.map_append, list_sum_append]; simp; grind

-- A Boolean indicator is extracted literally by filtering the root list.
theorem filtered_power_sum (xs : List K) (F : K → K) (P : K → Bool) (j : Nat)
    (hF : ∀ x ∈ xs, F x = if P x then 1 else 0) :
    powerSum (xs.filter P) j = (xs.map (fun x => F x * x^j)).sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have htail := ih (fun y hy => hF y (by simp [hy]))
    have hx := hF x (by simp)
    rw [List.filter_cons]
    split <;> rename_i hp
    · simp [powerSum] at htail ⊢
      rw [htail,hx]; simp [hp]; grind
    · simp [powerSum] at htail ⊢
      rw [htail,hx]; simp [hp]; grind

-- The literal indicator moment bridge for the quotient of order 4h.
theorem quotient_indicator_moments (a : K) (h : Nat) (f : Nat → K)
    (P : K → Bool) (ht : a^(4*h) = 1)
    (hord : ∀ k, 1 ≤ k → k < 4*h → a^k ≠ 1)
    (hF : ∀ x ∈ cyclicList a (4*h), eval f (3*h) x = if P x then 1 else 0)
    (j : Nat) (hj : 1 ≤ j) (hjt : j < h) :
    powerSum ((cyclicList a (4*h)).filter P) j = 0 := by
  rw [filtered_power_sum _ (eval f (3*h)) P j hF]
  simp only [cyclicList,List.map_map,Function.comp_def]
  rw [← sumN_list]
  exact eval_moment_zero f (3*h) (4*h) j a ht hord hj (by omega)

#print axioms quotient_indicator_moments
#print axioms eval_moment_zero
#print axioms newton
#print axioms coeff_eq_of_moments
#print axioms conv_evaluation
#print axioms disjoint_equal_power_sums_empty

end Agent84.Biro
