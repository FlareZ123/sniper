import Std

namespace EvenCycle47

-- Literal list of all independent sign vectors.
def cube : Nat → List (List Bool)
  | 0 => [[]]
  | n+1 => (cube n).map (false :: ·) ++ (cube n).map (true :: ·)

def sign : Bool → Int
  | false => -1
  | true => 1

def coord : List Bool → Nat → Int
  | [], _ => 0
  | b::_, 0 => sign b
  | _::bs, i+1 => coord bs i

def total (n : Nat) (f : List Bool → Int) : Int := ((cube n).map f).sum

private theorem sum_const (xs : List α) (c : Int) : (xs.map (fun _ => c)).sum = (xs.length : Int)*c := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Int.add_mul, Int.add_comm]

private theorem sum_neg (xs : List α) (f : α → Int) : (xs.map (fun x => -f x)).sum = -(xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp [ih, Int.neg_add]

theorem cube_size (n : Nat) : (cube n).length = 2^n := by
  induction n with
  | zero => decide
  | succ n ih => simp [cube, ih, Nat.pow_succ, Nat.mul_two]

theorem cube_mem (n : Nat) (w : List Bool) : w ∈ cube n ↔ w.length = n := by
  induction n generalizing w with
  | zero => simp [cube]
  | succ n ih => cases w with
    | nil => simp [cube, List.mem_map]
    | cons a w => cases a <;> simp [cube, List.mem_map, ih]

theorem cube_nodup (n : Nat) : (cube n).Nodup := by
  induction n with
  | zero => simp [cube]
  | succ n ih =>
    rw [cube, List.nodup_append]
    refine ⟨?_, ?_, ?_⟩
    · change List.Pairwise (· ≠ ·) _
      rw [List.pairwise_map]
      exact ih.imp (fun h eq => h (List.cons.inj eq).2)
    · change List.Pairwise (· ≠ ·) _
      rw [List.pairwise_map]
      exact ih.imp (fun h eq => h (List.cons.inj eq).2)
    · intro a ha b hb
      obtain ⟨u, _, rfl⟩ := List.mem_map.mp ha
      obtain ⟨v, _, rfl⟩ := List.mem_map.mp hb
      simp

-- Product law, using the literal two half-cubes.
theorem total_succ (n : Nat) (f : List Bool → Int) : total (n+1) f = total n (fun w => f (false::w)) + total n (fun w => f (true::w)) := by
  simp [total, cube, List.map_map, Function.comp_def]

-- Every coordinate is centered under the uniform law.
theorem coord_center (n i : Nat) (hi : i < n) : total n (fun w => coord w i) = 0 := by
  induction n generalizing i with
  | zero => omega
  | succ n ih =>
    rw [total_succ]
    cases i with
    | zero =>
      simp only [coord, sign, total]
      rw [sum_const, sum_const]
      omega
    | succ i =>
      simp only [coord]
      rw [ih i (by omega)]
      omega

-- Exact second moment, not a sampled test.
theorem coord_orthogonal (n i j : Nat) (hi : i < n) (hj : j < n) :
    total n (fun w => coord w i * coord w j) = if i=j then (2 : Int)^n else 0 := by
  induction n generalizing i j with
  | zero => omega
  | succ n ih =>
    rw [total_succ]
    cases i with
    | zero => cases j with
      | zero =>
        simp only [coord, sign, Int.reduceNeg, Int.reduceMul, total]
        rw [sum_const, cube_size]
        simp [Int.pow_succ]
        omega
      | succ j =>
        simp only [coord, sign, Int.neg_mul, Int.one_mul, total]
        rw [sum_neg]
        simp
        omega
    | succ i => cases j with
      | zero =>
        simp only [coord, sign, Int.mul_neg, Int.mul_one, total]
        rw [sum_neg]
        simp
        omega
      | succ j =>
        simp only [coord, Nat.succ.injEq]
        rw [ih i j (by omega) (by omega)]
        split <;> simp [Int.pow_succ] <;> omega

-- Biased product law, used for the sharp dependence on epsilon.
def expect (q : Rat) : Nat → (List Bool → Rat) → Rat
  | 0, f => f []
  | n+1, f => (1-q)*expect q n (fun w => f (false::w)) + q*expect q n (fun w => f (true::w))

def centered (q : Rat) : List Bool → Nat → Rat
  | [], _ => 0
  | b::_, 0 => if b then 1-q else -q
  | _::bs, i+1 => centered q bs i

theorem expect_const (q c : Rat) (n : Nat) : expect q n (fun _ => c) = c := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [expect, ih]; grind

theorem expect_scale (q c : Rat) (n : Nat) (f : List Bool → Rat) :
    expect q n (fun w => c*f w) = c*expect q n f := by
  induction n generalizing f with
  | zero => rfl
  | succ n ih => simp only [expect]; rw [ih,ih]; grind

theorem biased_center (q : Rat) (n i : Nat) (hi : i < n) :
    expect q n (fun w => centered q w i) = 0 := by
  induction n generalizing i with
  | zero => omega
  | succ n ih =>
    cases i with
    | zero => simp only [expect, centered, Bool.false_eq_true, ite_false, ite_true, expect_const]; grind
    | succ i =>
      simp only [expect, centered]
      rw [ih i (by omega)]
      grind

theorem biased_orthogonal (q : Rat) (n i j : Nat) (hi : i<n) (hj : j<n) :
    expect q n (fun w => centered q w i * centered q w j) = if i=j then q*(1-q) else 0 := by
  induction n generalizing i j with
  | zero => omega
  | succ n ih =>
    cases i with
    | zero => cases j with
      | zero => simp only [expect, centered, Bool.false_eq_true, ite_false, ite_true, expect_const]; grind
      | succ j =>
        simp only [expect, centered, Bool.false_eq_true, ite_false, ite_true]
        rw [expect_scale, expect_scale, biased_center q n j (by omega)]
        grind
    | succ i => cases j with
      | zero =>
        simp only [expect, centered, Bool.false_eq_true, ite_false, ite_true]
        rw [show (fun w => centered q w i * -q) = (fun w => -q * centered q w i) by funext w; grind]
        rw [show (fun w => centered q w i * (1-q)) = (fun w => (1-q) * centered q w i) by funext w; grind]
        rw [expect_scale, expect_scale, biased_center q n i (by omega)]
        grind
      | succ j =>
        simp only [expect, centered, Nat.succ.injEq]
        rw [ih i j (by omega) (by omega)]
        split <;> grind

-- A second independent labeling dimension: the ordered-pair swap is an involution.
def swap (a : Fin n × Fin n) : Fin n × Fin n := (a.2,a.1)
theorem swap_involution (a : Fin n × Fin n) : swap (swap a) = a := by cases a; rfl

def iterateSwap : Nat → Fin n × Fin n → Fin n × Fin n
  | 0, a => a
  | r+1, a => swap (iterateSwap r a)

theorem swap_even (r : Nat) (a : Fin n × Fin n) : iterateSwap (2*r) a = a := by
  induction r with
  | zero => rfl
  | succ r ih =>
    rw [show 2*(r+1) = 2*r+1+1 by omega, iterateSwap, iterateSwap, swap_involution, ih]

-- A scalar consequence of the exact square decomposition of Clarkson's inequality.
-- aa and bb are traces of the pth powers of (T+A)/2 and (T-A)/2.
-- tt and aa0 are the traces for T and A=PTP.
theorem clarkson_gain (tt aa0 aa bb rr scale : Rat)
    (hc : 2*(aa+bb) ≤ tt+aa0) (hp : aa0 ≤ aa)
    (hr : bb = scale*rr) : 2*scale*rr ≤ tt-aa0 := by grind

-- Weighted count: all bad ordered blocks have at least the same contribution.
theorem block_count (xs : List Rat) (b : Rat) (h : ∀ x ∈ xs, b ≤ x) :
    (xs.length : Rat)*b ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : b ≤ x := h x (by simp)
    have hs := ih (fun y hy => h y (by simp [hy]))
    simp only [List.length_cons, List.sum_cons]
    have hl : ((xs.length + 1 : Nat) : Rat) = (xs.length : Rat) + 1 := by simp
    rw [hl, Rat.add_mul, Rat.one_mul]
    grind

#print axioms cube_size
#print axioms cube_mem
#print axioms cube_nodup
#print axioms coord_center
#print axioms coord_orthogonal
#print axioms expect_const
#print axioms expect_scale
#print axioms biased_center
#print axioms biased_orthogonal
#print axioms swap_involution
#print axioms swap_even
#print axioms clarkson_gain
#print axioms block_count
end EvenCycle47
