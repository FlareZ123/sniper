import Std
namespace CRTGraph39
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option linter.unusedSimpArgs false

-- Gaussian-binomial numerator identity for counting primitive two-spaces
-- of exact maximum degree d >= 2, using x = q^(d-2).
theorem primitive_count_numerator (q x : Int) :
    (q^3*x-1)*(q^2*x-1) - (q+1)*(q^2*x-1)*(q*x-1) +
      q*(q*x-1)*(x-1) = (q^2-1)*(q-1)*q^2*x^2 := by grind

-- Binary height-five forbidden root bound and degree-eight count.
theorem binary_bound : (List.range 4).foldl (fun (a : Nat) j => a + j*2^(2*j)) 0 = 228 := by decide

theorem binary_degree_eight : (2^8 - 2^4 : Nat) > 8+228 := by decide

-- A convenient all-n elementary bound: for n>=9, even the sum of ALL
-- lower degrees through floor(n/2) is small enough.
-- Instead of a logarithmic estimate, maintain 2^k >= 2*k+230.
theorem pow_linear (k : Nat) (hk : k >= 8) : 2^k >= 2*k+230 := by
  induction k with
  | zero => omega
  | succ k ih =>
    by_cases h : k >= 8
    · have h' := ih h
      rw [Nat.pow_succ]
      omega
    · have : k = 7 := by omega
      subst k
      decide

theorem binary_large_bound (n : Nat) (hn : n >= 9) :
    2^n - 2^(n/2+1) + 2 > n+228 := by
  have h : n/2+1 <= n-1 := by omega
  have hp : 2^(n/2+1) <= 2^(n-1) := Nat.pow_le_pow_right (by decide) h
  have hn' : n-1 >= 8 := by omega
  have hlin := pow_linear (n-1) hn'
  have heq : n = (n-1)+1 := by omega
  have hd : 2^n = 2^(n-1)*2 := by
    calc
      2^n = 2^((n-1)+1) := congrArg (fun k : Nat => 2^k) heq
      _ = 2^(n-1)*2 := Nat.pow_succ 2 (n-1)
  omega

-- Literal polynomial certificates, ordinary kernel-only elimination.
def Span : List Nat → Nat → Prop
  | [], y => y = 0
  | x::xs, y => Span xs y ∨ Span xs (y ^^^ x)
def Indep : List Nat → Prop
  | [] => True
  | x::xs => Indep xs ∧ ¬ Span xs x
def clear (x k y : Nat) : Nat := if y.testBit k then y ^^^ x else y

theorem clear_zero (x k : Nat) : clear x k 0 = 0 := by simp [clear]
theorem clear_xor (x k a b : Nat) : clear x k (a ^^^ b) = clear x k a ^^^ clear x k b := by
  unfold clear
  rw [Nat.testBit_xor]
  cases ha : a.testBit k <;> cases hb : b.testBit k <;>
    simp [ha, hb] <;> apply Nat.eq_of_testBit_eq <;> intro i <;>
    simp only [Nat.testBit_xor] <;>
    cases a.testBit i <;> cases b.testBit i <;> cases x.testBit i <;> decide

theorem span_clear (x k : Nat) (xs : List Nat) (y : Nat) (h : Span xs y) :
    Span (xs.map (clear x k)) (clear x k y) := by
  induction xs generalizing y with
  | nil => simp only [Span, List.map_nil] at h ⊢; rw [h, clear_zero]
  | cons a xs ih =>
    simp only [Span, List.map_cons] at h ⊢
    rcases h with h | h
    · exact Or.inl (ih y h)
    · exact Or.inr (by rw [← clear_xor]; exact ih (y ^^^ a) h)

theorem indep_of_map (x k : Nat) (xs : List Nat) (h : Indep (xs.map (clear x k))) :
    Indep xs := by
  induction xs with
  | nil => trivial
  | cons a xs ih =>
    simp only [List.map_cons, Indep] at h ⊢
    exact ⟨ih h.1, fun hs => h.2 (span_clear x k xs a hs)⟩

theorem clear_injective_on_span (x k : Nat) (xs : List Nat)
    (hi : Indep (xs.map (clear x k))) (y : Nat) (hs : Span xs y)
    (hy : clear x k y = 0) : y = 0 := by
  induction xs generalizing y with
  | nil => exact hs
  | cons a xs ih =>
    simp only [Span] at hs
    simp only [List.map_cons, Indep] at hi
    rcases hs with hs | hs
    · exact ih hi.1 y hs hy
    · have h := span_clear x k xs (y ^^^ a) hs
      rw [clear_xor, hy, Nat.zero_xor] at h
      exact False.elim (hi.2 h)

def independentFuel : Nat → List Nat → Bool
  | _, [] => true
  | 0, _::_ => false
  | k+1, x::xs => if x = 0 then false else independentFuel k (xs.map (clear x x.log2))
def independent (xs : List Nat) : Bool := independentFuel xs.length xs

theorem independentFuel_sound (k : Nat) (xs : List Nat)
    (h : independentFuel k xs = true) : Indep xs := by
  induction k generalizing xs with
  | zero => cases xs <;> simp [independentFuel, Indep] at h ⊢
  | succ k ih =>
    cases xs with
    | nil => trivial
    | cons x xs =>
      by_cases hx : x = 0
      · simp [independentFuel, hx] at h
      · simp only [independentFuel, if_neg hx] at h
        have hi := ih _ h
        refine ⟨indep_of_map x x.log2 xs hi, ?_⟩
        intro hs
        have hz : clear x x.log2 x = 0 := by simp [clear, Nat.testBit_log2 hx]
        exact hx (clear_injective_on_span x x.log2 xs hi x hs hz)

theorem independent_sound (xs : List Nat) (h : independent xs = true) : Indep xs :=
  independentFuel_sound xs.length xs h

def polyMulFuel : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | k+1, a, b => (if b % 2 == 1 then a else 0) ^^^ polyMulFuel k (a <<< 1) (b >>> 1)
def polyMul (a b : Nat) : Nat := polyMulFuel (b.log2+1) a b

def A6 : List Nat := [1545,395,1578,193,1903,898]
def A7 : List Nat := [5032,7370,1939,6359,7363,6732,3211]
def pairs : List (Nat × Nat) := (List.range 32).flatMap fun b =>
  ((List.range 32).filter fun c => b != 0 && b < c && c < (b ^^^ c)).map fun c => (b,c)
def cols (A : List Nat) (bc : Nat × Nat) := A.map (polyMul · bc.1) ++ A.map (polyMul · bc.2)

theorem shape_checked : A6.length = 6 ∧ A7.length = 7 ∧
    A6.all (· < 2^11) = true ∧ A7.all (· < 2^13) = true ∧ pairs.length = 155 := by decide
def batch0 : List (Nat × Nat) := [(1,2), (1,4), (1,6), (1,8), (1,10), (1,12), (1,14), (1,16), (1,18), (1,20)]
theorem batch0_6 : batch0.all (fun bc => independent (cols A6 bc)) = true := by decide
theorem batch0_7 : batch0.all (fun bc => independent (cols A7 bc)) = true := by decide
def batch1 : List (Nat × Nat) := [(1,22), (1,24), (1,26), (1,28), (1,30), (2,4), (2,5), (2,8), (2,9), (2,12)]
theorem batch1_6 : batch1.all (fun bc => independent (cols A6 bc)) = true := by decide
theorem batch1_7 : batch1.all (fun bc => independent (cols A7 bc)) = true := by decide
def batch2 : List (Nat × Nat) := [(2,13), (2,16), (2,17), (2,20), (2,21), (2,24), (2,25), (2,28), (2,29), (3,4)]
theorem batch2_6 : batch2.all (fun bc => independent (cols A6 bc)) = true := by decide
theorem batch2_7 : batch2.all (fun bc => independent (cols A7 bc)) = true := by decide
def batch3 : List (Nat × Nat) := [(3,5), (3,8), (3,9), (3,12), (3,13), (3,16), (3,17), (3,20), (3,21), (3,24)]
theorem batch3_6 : batch3.all (fun bc => independent (cols A6 bc)) = true := by decide
theorem batch3_7 : batch3.all (fun bc => independent (cols A7 bc)) = true := by decide
def batch4 : List (Nat × Nat) := [(3,25), (3,28), (3,29), (4,8), (4,9), (4,10), (4,11), (4,16), (4,17), (4,18)]
theorem batch4_6 : batch4.all (fun bc => independent (cols A6 bc)) = true := by decide
theorem batch4_7 : batch4.all (fun bc => independent (cols A7 bc)) = true := by decide
def batch5 : List (Nat × Nat) := [(4,19), (4,24), (4,25), (4,26), (4,27), (5,8), (5,9), (5,10), (5,11), (5,16)]
theorem batch5_6 : batch5.all (fun bc => independent (cols A6 bc)) = true := by decide
theorem batch5_7 : batch5.all (fun bc => independent (cols A7 bc)) = true := by decide
def batch6 : List (Nat × Nat) := [(5,17), (5,18), (5,19), (5,24), (5,25), (5,26), (5,27), (6,8), (6,9), (6,10)]
theorem batch6_6 : batch6.all (fun bc => independent (cols A6 bc)) = true := by decide
theorem batch6_7 : batch6.all (fun bc => independent (cols A7 bc)) = true := by decide
def batch7 : List (Nat × Nat) := [(6,11), (6,16), (6,17), (6,18), (6,19), (6,24), (6,25), (6,26), (6,27), (7,8)]
theorem batch7_6 : batch7.all (fun bc => independent (cols A6 bc)) = true := by decide
theorem batch7_7 : batch7.all (fun bc => independent (cols A7 bc)) = true := by decide
def batch8 : List (Nat × Nat) := [(7,9), (7,10), (7,11), (7,16), (7,17), (7,18), (7,19), (7,24), (7,25), (7,26)]
theorem batch8_6 : batch8.all (fun bc => independent (cols A6 bc)) = true := by decide
theorem batch8_7 : batch8.all (fun bc => independent (cols A7 bc)) = true := by decide
def batch9 : List (Nat × Nat) := [(7,27), (8,16), (8,17), (8,18), (8,19), (8,20), (8,21), (8,22), (8,23), (9,16)]
theorem batch9_6 : batch9.all (fun bc => independent (cols A6 bc)) = true := by decide
theorem batch9_7 : batch9.all (fun bc => independent (cols A7 bc)) = true := by decide
def batch10 : List (Nat × Nat) := [(9,17), (9,18), (9,19), (9,20), (9,21), (9,22), (9,23), (10,16), (10,17), (10,18)]
theorem batch10_6 : batch10.all (fun bc => independent (cols A6 bc)) = true := by decide
theorem batch10_7 : batch10.all (fun bc => independent (cols A7 bc)) = true := by decide
def batch11 : List (Nat × Nat) := [(10,19), (10,20), (10,21), (10,22), (10,23), (11,16), (11,17), (11,18), (11,19), (11,20)]
theorem batch11_6 : batch11.all (fun bc => independent (cols A6 bc)) = true := by decide
theorem batch11_7 : batch11.all (fun bc => independent (cols A7 bc)) = true := by decide
def batch12 : List (Nat × Nat) := [(11,21), (11,22), (11,23), (12,16), (12,17), (12,18), (12,19), (12,20), (12,21), (12,22)]
theorem batch12_6 : batch12.all (fun bc => independent (cols A6 bc)) = true := by decide
theorem batch12_7 : batch12.all (fun bc => independent (cols A7 bc)) = true := by decide
def batch13 : List (Nat × Nat) := [(12,23), (13,16), (13,17), (13,18), (13,19), (13,20), (13,21), (13,22), (13,23), (14,16)]
theorem batch13_6 : batch13.all (fun bc => independent (cols A6 bc)) = true := by decide
theorem batch13_7 : batch13.all (fun bc => independent (cols A7 bc)) = true := by decide
def batch14 : List (Nat × Nat) := [(14,17), (14,18), (14,19), (14,20), (14,21), (14,22), (14,23), (15,16), (15,17), (15,18)]
theorem batch14_6 : batch14.all (fun bc => independent (cols A6 bc)) = true := by decide
theorem batch14_7 : batch14.all (fun bc => independent (cols A7 bc)) = true := by decide
def batch15 : List (Nat × Nat) := [(15,19), (15,20), (15,21), (15,22), (15,23)]
theorem batch15_6 : batch15.all (fun bc => independent (cols A6 bc)) = true := by decide
theorem batch15_7 : batch15.all (fun bc => independent (cols A7 bc)) = true := by decide
theorem pair_cover : pairs = batch0 ++ batch1 ++ batch2 ++ batch3 ++ batch4 ++ batch5 ++ batch6 ++ batch7 ++ batch8 ++ batch9 ++ batch10 ++ batch11 ++ batch12 ++ batch13 ++ batch14 ++ batch15 := by decide
theorem rank_6 : pairs.all (fun bc => independent (cols A6 bc)) = true := by
  rw [pair_cover]
  simp only [List.all_append, batch0_6, batch1_6, batch2_6, batch3_6, batch4_6, batch5_6, batch6_6, batch7_6, batch8_6, batch9_6, batch10_6, batch11_6, batch12_6, batch13_6, batch14_6, batch15_6, Bool.and_self]
theorem rank_7 : pairs.all (fun bc => independent (cols A7 bc)) = true := by
  rw [pair_cover]
  simp only [List.all_append, batch0_7, batch1_7, batch2_7, batch3_7, batch4_7, batch5_7, batch6_7, batch7_7, batch8_7, batch9_7, batch10_7, batch11_7, batch12_7, batch13_7, batch14_7, batch15_7, Bool.and_self]
theorem all_ranks : pairs.all (fun bc => independent (cols A6 bc) && independent (cols A7 bc)) = true := by
  have h6 := rank_6
  have h7 := rank_7
  simp only [List.all_eq_true] at h6 h7 ⊢
  intro x hx
  simp [h6 x hx, h7 x hx]
#print axioms primitive_count_numerator
#print axioms binary_bound
#print axioms binary_degree_eight
#print axioms binary_large_bound
#print axioms independent_sound
#print axioms shape_checked
#print axioms pair_cover
#print axioms rank_6
#print axioms rank_7
end CRTGraph39
