import Lean
import Std

namespace MultiAngular57

def patterns : List Nat → Nat
  | [] => 0
  | q :: qs => 2^q + patterns qs

def partials : List Nat → Nat
  | [] => 0
  | q :: qs => q + partials qs

-- Two sets of partial blocks can be concentrated into one row without
-- decreasing the number of positive direct/residual patterns.
theorem pow_concentrate (a b : Nat) : 2^a + 2^b ≤ 1 + 2^(a+b) := by
  have ha : 0 < 2^a := Nat.pow_pos (by decide)
  have hb : 0 < 2^b := Nat.pow_pos (by decide)
  obtain ⟨u, hu⟩ := Nat.exists_eq_add_of_le (show 1 ≤ 2^a by omega)
  obtain ⟨v, hv⟩ := Nat.exists_eq_add_of_le (show 1 ≤ 2^b by omega)
  rw [Nat.pow_add, hu, hv]
  simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one]
  omega

theorem pattern_count (qs : List Nat) : patterns qs + 1 ≤ qs.length + 2^(partials qs) := by
  induction qs with
  | nil => simp [patterns,partials]
  | cons q qs ih =>
    have h := pow_concentrate q (partials qs)
    simp only [patterns,partials,List.length_cons]
    omega

theorem bounded_patterns (qs : List Nat) (b : Nat) (h : partials qs ≤ b) :
    patterns qs + 1 ≤ qs.length + 2^b := by
  have hm : 2^(partials qs) ≤ 2^b := Nat.pow_le_pow_right (by decide) h
  have hc := pattern_count qs
  omega

-- A product of finite distributions is normalized. This is the scalar
-- identity underlying conditional direct/residual pattern probabilities.
def sumRat : List Rat → Rat
  | [] => 0
  | x :: xs => x + sumRat xs

theorem sum_append (a b : List Rat) : sumRat (a ++ b) = sumRat a + sumRat b := by
  induction a with
  | nil => simp [sumRat]; grind
  | cons x xs ih => simp [sumRat,ih]; grind

theorem sum_scale (a : Rat) (xs : List Rat) :
    sumRat (xs.map (fun x => a*x)) = a*sumRat xs := by
  induction xs with
  | nil => simp [sumRat]
  | cons x xs ih => simp [sumRat,ih]; grind

def patWeights : List Rat → List Rat
  | [] => [1]
  | p :: ps => (patWeights ps).map (fun x => p*x) ++ (patWeights ps).map (fun x => (1-p)*x)

theorem patterns_normalized (ps : List Rat) : sumRat (patWeights ps) = 1 := by
  induction ps with
  | nil => simp [patWeights,sumRat]; grind
  | cons p ps ih => simp only [patWeights,sum_append,sum_scale,ih]; grind

theorem pattern_first_marginal (p : Rat) (ps : List Rat) :
    sumRat ((patWeights ps).map (fun x => p*x)) = p := by
  rw [sum_scale,patterns_normalized]
  grind

theorem pattern_count_full (ps : List Rat) : (patWeights ps).length = 2^ps.length := by
  induction ps with
  | nil => simp [patWeights]
  | cons p ps ih => simp [patWeights,ih,Nat.pow_succ]; omega

-- A marginal-preserving perturbation in a multiway table conserves each
-- row sum. The two endpoints have exactly the original expected entry.
def pairedMass : List (Rat × Rat) → Rat
  | [] => 0
  | (x,_) :: xs => x + pairedMass xs

def pairedShift : List (Rat × Rat) → Rat
  | [] => 0
  | (_,d) :: xs => d + pairedShift xs

def perturbedMass (t : Rat) : List (Rat × Rat) → Rat
  | [] => 0
  | (x,d) :: xs => x+t*d+perturbedMass t xs

theorem marginal_shift (t : Rat) (xs : List (Rat × Rat)) :
    perturbedMass t xs = pairedMass xs + t*pairedShift xs := by
  induction xs with
  | nil => simp [perturbedMass,pairedMass,pairedShift]; grind
  | cons x xs ih => cases x; simp [perturbedMass,pairedMass,pairedShift,ih]; grind

theorem zero_shift (t : Rat) (xs : List (Rat × Rat)) (h : pairedShift xs = 0) :
    perturbedMass t xs = pairedMass xs := by
  rw [marginal_shift,h]; grind

theorem two_endpoint_expectation (x a b d : Rat) :
    b*(x+a*d)+a*(x-b*d) = (a+b)*x := by grind

-- Every pattern uses at most one plus the sum of residual block ranks.
-- This sums a uniform per-pattern bound over the exact pattern counts.
def weightedPatterns (m : Nat) : List Nat → Nat
  | [] => 0
  | q :: qs => (1+m)*2^q + weightedPatterns m qs

theorem weighted_identity (m : Nat) (qs : List Nat) :
    weightedPatterns m qs = (1+m)*patterns qs := by
  induction qs with
  | nil => simp [weightedPatterns,patterns]
  | cons q qs ih => simp [weightedPatterns,patterns,ih,Nat.mul_add]

theorem sparse_total_bound (m b : Nat) (qs : List Nat) (h : partials qs ≤ b) :
    weightedPatterns m qs + (1+m) ≤ (1+m)*(qs.length+2^b) := by
  rw [weighted_identity, ← Nat.mul_succ]
  exact Nat.mul_le_mul_left _ (bounded_patterns qs b h)

-- Sharper support accounting: row/column sparsification leaves at most
-- m_i excess cells across all residual rows of block i. In each row a
-- pattern containing i as residual has at most 2^(b-1) choices for the
-- other blocks, regardless of whether i itself is partial.
theorem residual_pattern_bound (b q : Nat) (h : q ≤ b-1) : 2^q ≤ 2^(b-1) :=
  Nat.pow_le_pow_right (by decide) h

theorem row_excess_bound (cells rows atoms m : Nat)
    (hf : cells+1 ≤ rows+atoms) (ha : atoms ≤ m+1) : cells ≤ rows+m := by omega

theorem sharpened_total (N base excess k b m : Nat)
    (hb : base+1 ≤ k+2^b) (he : excess ≤ 2^(b-1)*m)
    (hn : N ≤ base+excess) : N+1 ≤ k+2^b+2^(b-1)*m := by omega

-- Ambient homothetic coarea exponent: meridian dimension plus all radial
-- density powers is ambient dimension. Keep this identity symbolic.
def dims : List Nat → Nat
  | [] => 0
  | m :: ms => m+dims ms

def degrees : List Nat → Nat
  | [] => 0
  | m :: ms => (m-1)+degrees ms

theorem radial_degree (ms : List Nat) (h : ∀ m ∈ ms, 1 ≤ m) :
    ms.length + degrees ms = dims ms := by
  induction ms with
  | nil => simp [degrees,dims]
  | cons m ms ih =>
    have hm := h m (by simp)
    have hh : ∀ t ∈ ms, 1 ≤ t := by intro t ht; exact h t (by simp [ht])
    have hi := ih hh
    simp only [List.length_cons,degrees,dims]
    omega

theorem coarea_exponent (a : Nat) (ms : List Nat) (h : ∀ m ∈ ms, 1 ≤ m)
    (hr : 1 ≤ a+ms.length) :
    (a+ms.length-1)+degrees ms = a+dims ms-1 := by
  have hh := radial_degree ms h
  omega

#print axioms pow_concentrate
#print axioms pattern_count
#print axioms bounded_patterns
#print axioms sum_append
#print axioms sum_scale
#print axioms patterns_normalized
#print axioms pattern_first_marginal
#print axioms pattern_count_full
#print axioms marginal_shift
#print axioms zero_shift
#print axioms two_endpoint_expectation
#print axioms weighted_identity
#print axioms sparse_total_bound
#print axioms residual_pattern_bound
#print axioms row_excess_bound
#print axioms sharpened_total
#print axioms radial_degree
#print axioms coarea_exponent
end MultiAngular57
