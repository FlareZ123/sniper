import Std

namespace JointCarry98

def weighted : List Nat → Nat
  | [] => 0
  | x :: xs => x + 2 * weighted xs

-- All lower digits are bits; the top denomination may occur repeatedly.
def canonical : List Nat → Prop
  | [] => True
  | [_] => True
  | c :: d :: cs => c ≤ 1 ∧ canonical (d :: cs)

-- At exponent j: selected[j] + split[j] = canon[j] + 2*split[j+1].
-- A trace starts with split[0]=0, and the final incoming split is zero.
inductive Trace : Nat → List Nat → List Nat → List Nat → Prop
  | nil : Trace 0 [] [] []
  | cons {s next x c xs cs ss : _} :
      x + s = c + 2 * next → Trace next xs cs ss →
      Trace s (x :: xs) (c :: cs) (s :: ss)

theorem trace_weight {s x c splits} (h : Trace s x c splits) :
    weighted x + s = weighted c := by
  induction h with
  | nil => simp [weighted]
  | cons h _ ih => simp only [weighted]; omega

theorem trace_count {s x c splits} (h : Trace s x c splits) :
    x.sum + 2 * s = c.sum + splits.sum := by
  induction h with
  | nil => simp
  | cons h _ ih => simp only [List.sum_cons]; omega

-- Every selected histogram of the right mass is obtained from the canonical
-- digit histogram by nonnegative binary splits. No divisibility premise is
-- needed beyond exact total mass.
theorem trace_exists {x c : List Nat} {s : Nat}
    (hlen : x.length = c.length) (hc : canonical c)
    (hw : weighted x + s = weighted c) :
    ∃ splits, Trace s x c splits := by
  induction x generalizing c s with
  | nil =>
    have he : c = [] := List.length_eq_zero_iff.mp (by simpa using hlen.symm)
    subst c
    have hs : s = 0 := by simpa [weighted] using hw
    subst s
    exact ⟨[], Trace.nil⟩
  | cons x xs ih =>
    cases c with
    | nil => simp at hlen
    | cons c cs =>
      have hlen' : xs.length = cs.length := by simpa using hlen
      cases cs with
      | nil =>
        have he : xs = [] := List.length_eq_zero_iff.mp (by simpa using hlen')
        subst xs
        have hs : x + s = c := by simpa [weighted] using hw
        exact ⟨[s], Trace.cons (by omega) Trace.nil⟩
      | cons d ds =>
        have hc' : c ≤ 1 ∧ canonical (d :: ds) := hc
        simp only [weighted] at hw
        have hle : weighted xs ≤ d + 2 * weighted ds := by omega
        let next := d + 2 * weighted ds - weighted xs
        have hn : x + s = c + 2 * next := by dsimp [next]; omega
        have hwt : weighted xs + next = weighted (d :: ds) := by
          simp only [weighted]; dsimp [next]; omega
        obtain ⟨ss, ht⟩ := ih hlen' hc'.2 hwt
        exact ⟨s :: ss, Trace.cons hn ht⟩

theorem exact_splitting {x c : List Nat} (hlen : x.length = c.length)
    (hc : canonical c) (hw : weighted x = weighted c) :
    ∃ splits, Trace 0 x c splits ∧ x.sum = c.sum + splits.sum := by
  obtain ⟨splits, ht⟩ := trace_exists hlen hc (s := 0) (by simpa using hw)
  exact ⟨splits, ht, by simpa using trace_count ht⟩

-- The exact final marker count is max(T, 2T-h), where T=2^d, h is
-- the number of maximum-rank free roots. Every selected descendant has
-- weight at most M, and all except x<=h have weight at most M/2.
theorem marker_lower {m h t x : Nat} (h1 : t ≤ m) (h2 : x ≤ h)
    (h3 : 2 * t ≤ m + x) : max t (2 * t - h) ≤ m := by omega

theorem marker_witness {h t : Nat} :
    let x := min h t
    let y := 2 * (t - x)
    x + y = max t (2 * t - h) ∧ 2 * x + y = 2 * t := by
  dsimp
  omega

#print axioms trace_weight
#print axioms trace_count
#print axioms trace_exists
#print axioms exact_splitting
#print axioms marker_lower
#print axioms marker_witness
end JointCarry98
