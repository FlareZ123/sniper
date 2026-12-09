import Std

/-! Bookkeeping lemma for the entire-weight construction.
The actual holomorphic and integral estimates are in the manuscript. This
file checks the uniform truncation argument over exact rational majorants. -/
namespace EntireWeight56

def psum (f : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => psum f n + f n

def Vanishes (f : Nat → Rat) : Prop :=
  ∀ ε : Rat, 0 < ε → ∃ M : Nat, ∀ N : Nat, M ≤ N → f N < ε

theorem sum_split (f : Nat → Rat) (k l : Nat) :
    psum f (k+l) = psum f k + psum (fun j => f (k+j)) l := by
  induction l with
  | zero => simp [psum]; grind
  | succ l ih =>
    rw [Nat.add_succ, psum, psum, ih]
    grind

theorem sum_compare (f g : Nat → Rat) (h : ∀ i, f i ≤ g i) (k : Nat) :
    psum f k ≤ psum g k := by
  induction k with
  | zero => simp [psum]
  | succ k ih =>
    simp only [psum]
    have h' := h k
    grind

theorem sum_nonneg (f : Nat → Rat) (h : ∀ i, 0 ≤ f i) (k : Nat) :
    0 ≤ psum f k := by
  induction k with
  | zero => simp [psum]
  | succ k ih =>
    simp only [psum]
    have h' := h k
    grind

theorem sum_monotone (f : Nat → Rat) (h : ∀ i, 0 ≤ f i)
    (k l : Nat) (hkl : k ≤ l) : psum f k ≤ psum f l := by
  have hl : l = k+(l-k) := by omega
  calc
    psum f k ≤ psum f k + psum (fun j => f (k+j)) (l-k) := by
      have hh := sum_nonneg (fun j => f (k+j)) (fun j => h (k+j)) (l-k)
      grind
    _ = psum f l := by rw [← sum_split, ← hl]

theorem finite_sum_vanishes (e : Nat → Nat → Rat)
    (h : ∀ i, Vanishes (e i)) (k : Nat) :
    Vanishes (fun N => psum (fun i => e i N) k) := by
  induction k with
  | zero =>
    intro ε hε
    exact ⟨0, fun _ _ => by simpa [psum] using hε⟩
  | succ k ih =>
    intro ε hε
    have hhalf : 0 < ε / 2 := by grind
    obtain ⟨M, hM⟩ := ih (ε / 2) hhalf
    obtain ⟨L, hL⟩ := h k (ε / 2) hhalf
    refine ⟨max M L, ?_⟩
    intro N hN
    have h1 := hM N (by omega)
    have h2 := hL N (by omega)
    simp only [psum]
    grind

/-- A pointwise-vanishing family with uniform summable majorants has
    uniformly vanishing finite partial sums. The hypothesis on budget tails
    is exactly the Cauchy tail estimate for a nonnegative summable series. -/
theorem uniform_partial_sums_vanish (e : Nat → Nat → Rat) (budget : Nat → Rat)
    (nonneg : ∀ i N, 0 ≤ e i N)
    (majorant : ∀ i N, e i N ≤ budget i)
    (pointwise : ∀ i, Vanishes (e i))
    (tails : ∀ ε : Rat, 0 < ε → ∃ k : Nat, ∀ l : Nat,
      psum (fun j => budget (k+j)) l < ε) :
    ∀ ε : Rat, 0 < ε → ∃ M : Nat, ∀ N K : Nat, M ≤ N →
      psum (fun i => e i N) K < ε := by
  intro ε hε
  have hhalf : 0 < ε / 2 := by grind
  obtain ⟨k, hk⟩ := tails (ε / 2) hhalf
  obtain ⟨M, hM⟩ := finite_sum_vanishes e pointwise k (ε / 2) hhalf
  refine ⟨M, ?_⟩
  intro N K hN
  have hfirst := hM N hN
  by_cases hK : K ≤ k
  · have hsmall := sum_monotone (fun i => e i N) (fun i => nonneg i N) K k hK
    grind
  · have hsplit : K = k+(K-k) := by omega
    have hcomp := sum_compare (fun j => e (k+j) N)
      (fun j => budget (k+j)) (fun j => majorant (k+j) N) (K-k)
    have htail := hk (K-k)
    have heq : psum (fun i => e i N) K =
        psum (fun i => e i N) k + psum (fun j => e (k+j) N) (K-k) := by
      exact (congrArg (psum (fun i => e i N)) hsplit).trans
        (sum_split (fun i => e i N) k (K-k))
    grind

#print axioms sum_split
#print axioms sum_compare
#print axioms sum_nonneg
#print axioms sum_monotone
#print axioms finite_sum_vanishes
#print axioms uniform_partial_sums_vanish
end EntireWeight56
