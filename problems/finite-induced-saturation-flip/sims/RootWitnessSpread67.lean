import Std

namespace RootWitnessSpread67

variable {A : Type}

-- The universe may be represented by any list of distinct host rows.
def bit (b : Bool) : Nat := if b then 1 else 0

theorem bit_mono (a b : Bool) (h : a = true → b = true) : bit a ≤ bit b := by
  cases a <;> cases b <;> simp_all [bit]

theorem bit_or_le (a b : Bool) : bit (a || b) ≤ bit a + bit b := by
  cases a <;> cases b <;> decide

theorem bit_partition (a b : Bool) : bit a = bit (a && b) + bit (a && !b) := by
  cases a <;> cases b <;> decide

theorem bit_xor_partition (a b k : Bool) :
    bit (k && (a != b)) = bit (k && (a != b) && a) + bit (k && (a != b) && b) := by
  cases a <;> cases b <;> cases k <;> decide

def cnt (xs : List A) (p : A → Bool) : Nat :=
  match xs with
  | [] => 0
  | x :: rest => bit (p x) + cnt rest p

theorem cnt_mono (xs : List A) (p q : A → Bool)
    (h : ∀ x, p x = true → q x = true) : cnt xs p ≤ cnt xs q := by
  induction xs with
  | nil => simp [cnt]
  | cons x rest ih =>
    simp only [cnt]
    have step := bit_mono (p x) (q x) (h x)
    omega

theorem cnt_or_le (xs : List A) (p q : A → Bool) :
    cnt xs (fun x => p x || q x) ≤ cnt xs p + cnt xs q := by
  induction xs with
  | nil => simp [cnt]
  | cons x rest ih =>
    simp only [cnt]
    have step := bit_or_le (p x) (q x)
    omega

theorem cnt_partition (xs : List A) (p q : A → Bool) :
    cnt xs p = cnt xs (fun x => p x && q x) + cnt xs (fun x => p x && !q x) := by
  induction xs with
  | nil => simp [cnt]
  | cons x rest ih =>
    simp only [cnt]
    have step := bit_partition (p x) (q x)
    omega

theorem cnt_cover_three (xs : List A) (p q r s : A → Bool)
    (h : ∀ x, p x = true → (q x || r x || s x) = true) :
    cnt xs p ≤ cnt xs q + cnt xs r + cnt xs s := by
  have h1 := cnt_mono xs p (fun x => q x || r x || s x) h
  have h2 := cnt_or_le xs (fun x => q x || r x) s
  have h3 := cnt_or_le xs q r
  omega

-- A difference between two columns with the same opposite partner is XOR
-- of their two complement-error predicates. The two parts partition it.
theorem xor_partition (xs : List A) (f g keep : A → Bool) :
    cnt xs (fun x => keep x && (f x != g x)) =
      cnt xs (fun x => keep x && (f x != g x) && f x) +
      cnt xs (fun x => keep x && (f x != g x) && g x) := by
  induction xs with
  | nil => simp [cnt]
  | cons x rest ih =>
    simp only [cnt]
    have step := bit_xor_partition (f x) (g x) (keep x)
    omega

-- Cardinality version of the common-pair bound.  Each common difference
-- has size N/2 on its own witness and global support at most 2*delta.
-- The error predicate vanishes on that witness.
theorem common_error_bound (xs : List A) (f d keep : A → Bool)
    (N delta : Nat)
    (hF : ∀ x, f x = true → keep x = false)
    (hGlob : cnt xs d ≤ 2 * delta)
    (hHalf : 2 * cnt xs (fun x => d x && keep x) = N) :
    2 * cnt xs (fun x => f x && d x) + N ≤ 4 * delta := by
  have hp := cnt_partition xs d keep
  have hm := cnt_mono xs (fun x => f x && d x) (fun x => d x && !keep x) (by
    intro x h
    have hf : f x = true := (Bool.and_eq_true_iff.mp h).1
    have hd : d x = true := (Bool.and_eq_true_iff.mp h).2
    simp [hd, hF x hf])
  omega

-- Bound the contribution of one endpoint to the reference disagreement.
-- The three affine disagreement forms have at most N/8 rows with pattern
-- (1,0,0). This is an analytic incidence premise, not assumed in Lean as
-- a graph-theoretic conclusion.
theorem endpoint_bound (xs : List A) (f g ref own d1 d2 : A → Bool)
    (N delta : Nat)
    (hF : ∀ x, f x = true → own x = false)
    (hG1 : cnt xs d1 ≤ 2 * delta)
    (hG2 : cnt xs d2 ≤ 2 * delta)
    (hH1 : 2 * cnt xs (fun x => d1 x && own x) = N)
    (hH2 : 2 * cnt xs (fun x => d2 x && own x) = N)
    (hTriple : 8 * cnt xs (fun x => ref x && (f x != g x) && !d1 x && !d2 x) ≤ N) :
    8 * cnt xs (fun x => ref x && (f x != g x) && f x) + 7 * N ≤ 32 * delta := by
  have h1 := common_error_bound xs f d1 own N delta hF hG1 hH1
  have h2 := common_error_bound xs f d2 own N delta hF hG2 hH2
  have hc := cnt_cover_three xs
    (fun x => ref x && (f x != g x) && f x)
    (fun x => ref x && (f x != g x) && !d1 x && !d2 x)
    (fun x => f x && d1 x) (fun x => f x && d2 x) (by
      intro x h
      cases hr : ref x <;> cases hf : f x <;> cases hg : g x <;>
        cases h1 : d1 x <;> cases h2 : d2 x <;> simp_all)
  omega

-- Both endpoints' bounds and the exact disagreement partition yield 9/32.
theorem spread_bound (xs : List A) (f g ref : A → Bool) (N delta : Nat)
    (hHalf : 2 * cnt xs (fun x => ref x && (f x != g x)) = N)
    (hA : 8 * cnt xs (fun x => ref x && (f x != g x) && f x) + 7 * N ≤ 32 * delta)
    (hB : 8 * cnt xs (fun x => ref x && (f x != g x) && g x) + 7 * N ≤ 32 * delta) :
    9 * N ≤ 32 * delta := by
  have hp := xor_partition xs f g ref
  omega

-- Scalar improvements used in the proof note.
theorem matching_spread (N delta : Nat) (h : N ≤ 2 * delta + 2) (hN : 5 ≤ N) :
    9 * N ≤ 32 * delta := by omega

theorem shared_pair_spread (N delta c a b : Nat)
    (hc : 4 * c = N) (ha : 2 * a + N ≤ 4 * delta)
    (hb : 2 * b + N ≤ 4 * delta) (hcover : c ≤ a + b) :
    5 * N ≤ 16 * delta := by omega

theorem one_shared_endpoint_improvement (N delta a b : Nat)
    (h : 2 * (a + b) = N)
    (ha : 8 * a + 5 * N ≤ 24 * delta)
    (hb : 8 * b + 7 * N ≤ 32 * delta) :
    2 * N ≤ 7 * delta := by omega

theorem both_shared_endpoint_improvement (N delta a b : Nat)
    (h : 2 * (a + b) = N)
    (ha : 8 * a + 5 * N ≤ 24 * delta)
    (hb : 8 * b + 5 * N ≤ 24 * delta) :
    7 * N ≤ 24 * delta := by omega

#print axioms cnt_mono
#print axioms cnt_or_le
#print axioms cnt_partition
#print axioms cnt_cover_three
#print axioms xor_partition
#print axioms common_error_bound
#print axioms endpoint_bound
#print axioms spread_bound
#print axioms matching_spread
#print axioms shared_pair_spread
#print axioms one_shared_endpoint_improvement
#print axioms both_shared_endpoint_improvement

end RootWitnessSpread67
