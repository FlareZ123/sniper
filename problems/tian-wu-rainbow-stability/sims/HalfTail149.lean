import Std
/-!
A149: half-tail threshold. Literal canonical rank pairs, binomial-ratio
cross-multiplication, sign-pattern prefix lemma, and weighted transport
inequality. Real measures, binomial recurrence, and transport construction
are proved in the accompanying manuscript, not asserted as Lean theorems.
-/
namespace HalfTail149

def intervalCount (n a b : Nat) : Nat :=
  (List.range n).countP (fun i => decide (a ≤ i ∧ i < b))

theorem interval_count (n a b : Nat) :
    intervalCount n a b = min n b - min (min n b) a := by
  induction n with
  | zero => simp [intervalCount]
  | succ n ih =>
    unfold intervalCount at *
    rw [List.range_succ, List.countP_append, List.countP_singleton, ih]
    by_cases h₁ : a ≤ n
    · by_cases h₂ : n < b
      · simp [h₁, h₂]; omega
      · simp [h₁, h₂]; omega
    · simp [h₁]; omega

/-- First k and last l positions in an h-coordinate head. -/
def firstMask (k : Nat) (i : Nat) : Bool := decide (i < k)
def lastMask (h l : Nat) (i : Nat) : Bool := decide (h-l ≤ i)
def overlaps (h k l : Nat) : Nat :=
  (List.range h).countP (fun i => firstMask k i && lastMask h l i)

theorem canonical_overlap (h k l : Nat) (hk : k ≤ h) :
    overlaps h k l = k - (h-l) := by
  have he : overlaps h k l = intervalCount h (h-l) k := by
    unfold overlaps intervalCount firstMask lastMask
    congr 1
    funext i
    by_cases ha : h-l ≤ i <;> by_cases hb : i < k <;> simp [ha,hb]
  rw [he, interval_count, Nat.min_eq_right hk]
  omega

theorem canonical_conflict (h k l t : Nat) (ht : 0 < t)
    (hk : k ≤ h) (hl : l ≤ h) (hkl : k+l < h+t) :
    overlaps h k l < t := by
  rw [canonical_overlap h k l hk]
  omega

theorem canonical_ranks (h k l : Nat) (hk : k ≤ h) (hl : l ≤ h) :
    (List.range h).countP (firstMask k) = k ∧
    (List.range h).countP (lastMask h l) = l := by
  have h₁ : (List.range h).countP (firstMask k) = intervalCount h 0 k := by
    unfold intervalCount firstMask
    apply List.countP_congr
    intro i hi
    simp
  have h₂ : (List.range h).countP (lastMask h l) = intervalCount h (h-l) h := by
    unfold intervalCount lastMask
    apply List.countP_congr
    intro i hi
    have hh := List.mem_range.mp hi
    simp [hh]
  rw [h₁, h₂, interval_count, interval_count]
  omega

/-- Cross-product identity underlying monotonicity of the binomial
paired-weight ratio increments. It avoids division and is all-order. -/
theorem ratio_cross_identity (q m x y : Rat) :
    (q*q-x*x)*(m*m-y*y) - (q*q-y*y)*(m*m-x*x)
      = (m*m-q*q)*(y*y-x*x) := by grind

theorem ratio_cross_nonneg (q m x y : Rat)
    (hm : 0 ≤ q) (hqm : q ≤ m) (hx : 0 ≤ x) (hxy : x ≤ y) :
    (q*q-y*y)*(m*m-x*x) ≤ (q*q-x*x)*(m*m-y*y) := by
  have q2 : q*q ≤ m*m := by
    have h₁ := Rat.mul_le_mul_of_nonneg_right hqm hm
    have h₂ := Rat.mul_le_mul_of_nonneg_left hqm (show 0 ≤ m by grind)
    grind
  have y2 : x*x ≤ y*y := by
    have h₁ := Rat.mul_le_mul_of_nonneg_right hxy hx
    have h₂ := Rat.mul_le_mul_of_nonneg_left hxy (show 0 ≤ y by grind)
    grind
  have hp := Rat.mul_nonneg (show 0 ≤ m*m-q*q by grind)
    (show 0 ≤ y*y-x*x by grind)
  have he := ratio_cross_identity q m x y
  grind

/-- One step down a positive log-concave ratio sequence cannot turn upward. -/
theorem logconcave_descent (a b c : Rat) (ha : 0 < a) (hb : 0 < b)
    (hab : b ≤ a) (hlog : a*c ≤ b*b) : c ≤ b := by
  have h₁ := Rat.mul_le_mul_of_nonneg_right hab (show 0 ≤ b by grind)
  have h₂ : a*c ≤ a*b := by grind
  exact Rat.le_of_mul_le_mul_left h₂ ha

theorem sum_nonneg (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : 0 ≤ x := h x (by simp)
    have ht : 0 ≤ xs.sum := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons]
    grind

theorem sum_nonpos (xs : List Rat) (h : ∀ x ∈ xs, x ≤ 0) : xs.sum ≤ 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x ≤ 0 := h x (by simp)
    have ht : xs.sum ≤ 0 := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons]
    grind

theorem take_nonneg (xs : List Rat) (k : Nat) (h : ∀ x ∈ xs, 0 ≤ x) :
    0 ≤ (xs.take k).sum := by
  induction xs generalizing k with
  | nil => simp
  | cons x xs ih =>
    cases k with
    | zero => simp
    | succ k =>
      rw [List.take_succ_cons, List.sum_cons]
      have hx := h x (by simp)
      have ht := ih k (fun y hy => h y (by simp [hy]))
      grind

theorem drop_nonpos (xs : List Rat) (k : Nat) (h : ∀ x ∈ xs, x ≤ 0) :
    (xs.drop k).sum ≤ 0 := by
  induction xs generalizing k with
  | nil => simp
  | cons x xs ih =>
    cases k with
    | zero => exact sum_nonpos (x::xs) h
    | succ k =>
      change (xs.drop k).sum ≤ 0
      exact ih k (fun y hy => h y (by simp [hy]))

/-- Every prefix is nonnegative when signs change only from + to -
and the total is nonnegative. Includes repeated zeros and empty lists. -/
theorem prefix_nonnegative (pos neg : List Rat) (k : Nat)
    (hp : ∀ x ∈ pos, 0 ≤ x) (hn : ∀ x ∈ neg, x ≤ 0)
    (htotal : 0 ≤ (pos ++ neg).sum) :
    0 ≤ ((pos ++ neg).take k).sum := by
  rw [List.take_append, List.sum_append]
  by_cases hk : k ≤ pos.length
  · have hz : k-pos.length = 0 := by omega
    rw [hz, List.take_zero, List.sum_nil]
    have h := take_nonneg pos k hp
    grind
  · have hlen : pos.length ≤ k := by omega
    rw [List.take_of_length_le hlen]
    have hnd := drop_nonpos neg (k-pos.length) hn
    have hsplit : neg.sum = (neg.take (k-pos.length)).sum +
        (neg.drop (k-pos.length)).sum := by
      rw [← List.sum_append, List.take_append_drop]
    rw [List.sum_append] at htotal
    grind

/-- Abel summation in a form useful for nested rank neighborhoods.
Nonnegative cumulative capacities pay a decreasing nonnegative profile. -/
def dot : List Rat → List Rat → Rat
  | x::xs, y::ys => x*y + dot xs ys
  | _, _ => 0

def descending : List Rat → Prop
  | [] => True
  | [x] => 0 ≤ x
  | x::y::ys => y ≤ x ∧ descending (y::ys)

def prefixPos (xs : List Rat) : Prop :=
  ∀ k, 0 ≤ (xs.take k).sum

theorem prefix_head (x : Rat) (xs : List Rat)
    (h : prefixPos (x::xs)) : 0 ≤ x := by
  have h₁ := h 1
  simp at h₁
  grind

theorem prefix_combine (x y : Rat) (xs : List Rat)
    (h : prefixPos (x::y::xs)) : prefixPos ((x+y)::xs) := by
  intro k
  cases k with
  | zero => simp
  | succ k =>
    have hk := h (k+2)
    simp only [List.take_succ_cons, List.sum_cons] at hk ⊢
    grind

theorem abel_payment_aux (n : Nat) (cs ds : List Rat)
    (hlen : cs.length = n) (hld : ds.length = n)
    (hp : prefixPos cs) (hd : descending ds) : 0 ≤ dot cs ds := by
  induction n generalizing cs ds with
  | zero =>
    cases cs <;> cases ds <;> simp_all [dot]
  | succ n ih =>
    cases cs with
    | nil => simp at hlen
    | cons c cs =>
      cases ds with
      | nil => simp at hld
      | cons d ds =>
        have hc : 0 ≤ c := prefix_head c cs hp
        cases cs with
        | nil =>
          have hn : n=0 := by simpa using hlen.symm
          cases ds with
          | nil =>
            simp [descending] at hd
            have hm := Rat.mul_nonneg hc hd
            simp only [dot]
            grind
          | cons d' ds => simp [hn] at hld
        | cons c' cs =>
          cases ds with
          | nil => simp at hld; simp at hlen; omega
          | cons d' ds =>
            have hdes : d' ≤ d ∧ descending (d'::ds) := hd
            have hc' : prefixPos ((c+c')::cs) := prefix_combine c c' cs hp
            have hlen' : ((c+c')::cs).length = n := by simp at hlen ⊢; omega
            have hld' : (d'::ds).length = n := by simp at hld ⊢; omega
            have hpaid := ih ((c+c')::cs) (d'::ds) hlen' hld' hc' hdes.2
            have hp0 := Rat.mul_nonneg hc (show 0 ≤ d-d' by grind)
            simp only [dot] at hpaid ⊢
            grind

theorem abel_payment (cs ds : List Rat) (hlen : cs.length = ds.length)
    (hp : prefixPos cs) (hd : descending ds) : 0 ≤ dot cs ds :=
  abel_payment_aux cs.length cs ds rfl hlen.symm hp hd

structure Edge where
  w : Rat
  u : Rat
  v : Rat

def weightedOutside (es : List Edge) : Rat := (es.map (fun e => e.w*e.u)).sum
def weightedInsideHole (es : List Edge) : Rat := (es.map (fun e => e.w*(1-e.v))).sum

/-- Generic all-order transport payment. Every edge compares actual slice
probabilities u and v; transport weights need be nonnegative only. -/
theorem transport_pays (es : List Edge)
    (h : ∀ e ∈ es, 0 ≤ e.w ∧ e.u+e.v ≤ 1) :
    weightedOutside es ≤ weightedInsideHole es := by
  induction es with
  | nil => simp [weightedOutside, weightedInsideHole]
  | cons e es ih =>
    have h₁ := h e (by simp)
    have h₂ := ih (fun f hf => h f (by simp [hf]))
    have h₃ : e.u ≤ 1-e.v := by grind
    have h₄ := Rat.mul_le_mul_of_nonneg_left h₃ h₁.1
    simp [weightedOutside, weightedInsideHole] at h₂ ⊢
    grind

/-- Weighted payment with strict multiplicative margin lambda. -/
theorem strict_payment (E D lam delta : Rat)
    (hM : delta = D-E) (hD : lam*E ≤ D) :
    (lam-1)*E ≤ delta := by grind

/-- Explicit concrete head certificate: h=4,t=2, p=5/8; all rank
masses are integer multiples of 1/4096. -/
def weight4 (k : Nat) : Nat :=
  match k with
  | 0 => 81
  | 1 => 540
  | 2 => 1350
  | 3 => 1500
  | 4 => 625
  | _ => 0

theorem concrete_half_tail : weight4 0 + weight4 1 + weight4 2 ≤
      weight4 3 + weight4 4 ∧ weight4 2 ≤ weight4 3 ∧
      weight4 0 + weight4 1 + weight4 2 + weight4 3 + weight4 4 = 4096 := by decide

#print axioms interval_count
#print axioms canonical_overlap
#print axioms canonical_conflict
#print axioms canonical_ranks
#print axioms ratio_cross_identity
#print axioms ratio_cross_nonneg
#print axioms logconcave_descent
#print axioms prefix_nonnegative
#print axioms prefix_combine
#print axioms abel_payment
#print axioms transport_pays
#print axioms strict_payment
#print axioms concrete_half_tail
end HalfTail149
