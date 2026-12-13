import Std

/-! Discrete arithmetic and pairing used in the volume-descent theorem.
This does not formalize convex geometry, logarithms, or Minkowski's theorem. -/
namespace ShadowPair89

open List

-- The actual complementary interval for N=floor(2n/3), ell=ceil(N/2).
theorem interval_sizes (n : Nat) (hn : 9 ≤ n) :
    let N := (2*n)/3
    let ell := (N+1)/2
    let L := N-ell
    let lo := max (ell+1) (n-N)
    let hi := min N (n-ell-1)
    ell ≤ 2*L ∧ 3 ≤ L ∧ lo ≤ hi ∧ hi-lo+1 ≥ L-1 ∧
      lo+hi = n ∧ n ≤ 2*N ∧ N ≤ n := by
  dsimp
  omega

-- Elementary list pigeonhole: if every simultaneous pair has a true
-- entry, the total number of true entries is at least the common length.
theorem paired_true_lower (a b : List Bool)
    (hlen : a.length = b.length)
    (hcover : ∀ p ∈ List.zip a b, p.1 = true ∨ p.2 = true) :
    a.length ≤ a.count true + b.count true := by
  induction a generalizing b with
  | nil => simp
  | cons x xs ih =>
    cases b with
    | nil => simp at hlen
    | cons y ys =>
      have hl : xs.length = ys.length := by simpa using hlen
      have hc : ∀ p ∈ List.zip xs ys, p.1 = true ∨ p.2 = true := by
        intro p hp
        apply hcover p
        simp [hp]
      have hxy : x = true ∨ y = true := hcover (x,y) (by simp)
      have ht := ih ys hl hc
      have ht' : xs.length ≤ xs.count true + ys.count true := ht
      cases x <;> cases y
      · simp at hxy
      · simp only [List.length_cons, List.count_cons]
        simp
        omega
      · simp only [List.length_cons, List.count_cons]
        simp
        omega
      · simp only [List.length_cons, List.count_cons]
        simp
        omega

-- For a symmetric interval, its reverse indexes the complementary dimension.
theorem has_good_complement (bad : List Bool)
    (hsmall : 2 * bad.count true < bad.length) :
    ∃ p ∈ List.zip bad bad.reverse, p.1 = false ∧ p.2 = false := by
  apply Classical.byContradiction
  intro h
  have hc : ∀ p ∈ List.zip bad bad.reverse, p.1 = true ∨ p.2 = true := by
    intro p hp
    cases p with
    | mk x y =>
      cases x <;> cases y
      · exact False.elim (h ⟨(false,false), hp, rfl, rfl⟩)
      · exact Or.inr rfl
      · exact Or.inl rfl
      · exact Or.inl rfl
  have hl := paired_true_lower bad bad.reverse (by simp) hc
  rw [List.count_reverse] at hl
  omega

-- If the entire interval has at most L/8 bad positions, the symmetric
-- intersection of length at least L-1 has enough complementary positions.
theorem symmetric_pair_budget (L B I : Nat)
    (hL : 3 ≤ L) (hB : 8*B ≤ L) (hI : L-1 ≤ I) :
    2*B < I := by omega

#print axioms interval_sizes
#print axioms paired_true_lower
#print axioms has_good_complement
#print axioms symmetric_pair_budget

end ShadowPair89
