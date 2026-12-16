import Std

/-! A finite, pair-incidence formulation of the degree-3/4 mixed cover-free
    counting argument. Quad pairs are listed in three complementary pairs.
    No search or external axioms are used. -/
namespace CoverFreePairs

inductive Row where
  | tri (a b c : Nat)
  | quad (a a' b b' c c' : Nat)
  deriving DecidableEq

def Row.pairs : Row → List Nat
  | .tri a b c => [a,b,c]
  | .quad a a' b b' c c' => [a,a',b,b',c,c']

def occurrences (A : List Row) : List Nat := A.flatMap Row.pairs

def score (ca cb : Nat) : Int :=
  1 + (if cb = 0 then 1 else 0) - (if ca = 2 then 1 else 0)

def weight (A B : List Row) (p : Nat) : Int :=
  score ((occurrences A).count p) ((occurrences B).count p)

-- A triangle's three pairs are unique in its family and absent in the other.
-- In a quadrangle, repetition of a pair forces absence of its complement.
def good (A B : List Row) : Row → Prop
  | .tri a b c => ∀ p ∈ [a,b,c], (occurrences A).count p = 1 ∧
                                      (occurrences B).count p = 0
  | .quad a a' b b' c c' =>
      ∀ (p q : Nat), (p,q) ∈ [(a,a'),(a',a),(b,b'),(b',b),(c,c'),(c',c)] →
        (occurrences A).count p = 2 → (occurrences B).count q = 0

private theorem pair_score (a b c d : Nat)
    (h₁ : a = 2 → d = 0) (h₂ : c = 2 → b = 0) :
    score a b + score c d ≥ 2 := by
  unfold score
  split <;> split <;> split <;> split <;> omega

private theorem row_score (A B : List Row) (r : Row) (h : good A B r) :
    ((r.pairs.map (weight A B)).sum : Int) ≥ 6 := by
  cases r with
  | tri a b c =>
      have ha := h a (by simp)
      have hb := h b (by simp)
      have hc := h c (by simp)
      simp [Row.pairs, weight, score, ha.1, ha.2, hb.1, hb.2, hc.1, hc.2]
  | quad a a' b b' c c' =>
      have hp := pair_score ((occurrences A).count a) ((occurrences B).count a)
        ((occurrences A).count a') ((occurrences B).count a')
        (h a a' (by simp)) (h a' a (by simp))
      have hq := pair_score ((occurrences A).count b) ((occurrences B).count b)
        ((occurrences A).count b') ((occurrences B).count b')
        (h b b' (by simp)) (h b' b (by simp))
      have hr := pair_score ((occurrences A).count c) ((occurrences B).count c)
        ((occurrences A).count c') ((occurrences B).count c')
        (h c c' (by simp)) (h c' c (by simp))
      simp only [Row.pairs, List.map_cons, List.map_nil, List.sum_cons,
        List.sum_nil, weight, Int.add_zero]
      omega

private theorem mass_lower (A B R : List Row)
    (h : ∀ r ∈ R, good A B r) :
    6 * (R.length : Int) ≤ (((occurrences R).map (weight A B)).sum : Int) := by
  induction R with
  | nil => simp [occurrences]
  | cons r rs ih =>
      have h₁ := row_score A B r (h r (by simp))
      have h₂ := ih (fun s hs => h s (by simp [hs]))
      simp only [occurrences, List.flatMap_cons, List.map_append, List.sum_append,
        List.length_cons, Int.natCast_succ] at *
      omega

private theorem sum_add (P : List Nat) (f g : Nat → Int) :
    (P.map (fun p => f p + g p)).sum = (P.map f).sum + (P.map g).sum := by
  induction P with
  | nil => simp
  | cons p ps ih => simp only [List.map_cons, List.sum_cons, ih]; omega

private theorem sum_congr (P : List Nat) (f g : Nat → Int)
    (h : ∀ p ∈ P, f p = g p) : (P.map f).sum = (P.map g).sum := by
  induction P with
  | nil => simp
  | cons p ps ih =>
      simp only [List.map_cons, List.sum_cons]
      rw [h p (by simp), ih (fun q hq => h q (by simp [hq]))]

private theorem sum_single (P : List Nat) (p : Nat) (w : Nat → Int)
    (hn : P.Nodup) :
    (P.map (fun q => if q = p then w q else 0)).sum =
        if p ∈ P then w p else 0 := by
  induction P with
  | nil => simp
  | cons q qs ih =>
      have hn' := List.nodup_cons.mp hn
      simp only [List.map_cons, List.sum_cons, List.mem_cons]
      rw [ih hn'.2]
      by_cases he : q = p
      · subst q; simp [hn'.1]
      · have he' : p ≠ q := Ne.symm he
        simp [he, he']

private theorem weighted_count (P L : List Nat) (w : Nat → Int)
    (hn : P.Nodup) (hm : ∀ p ∈ L, p ∈ P) :
    (L.map w).sum = (P.map (fun p => (L.count p : Int) * w p)).sum := by
  induction L with
  | nil =>
      simp only [List.map_nil, List.sum_nil, List.count_nil, Int.natCast_zero, Int.zero_mul]
      clear hm hn
      induction P with
      | nil => rfl
      | cons p ps ih => simpa only [List.map_cons, List.sum_cons, Int.zero_add] using ih
  | cons a l ih =>
      have ha : a ∈ P := hm a (by simp)
      have hl := ih (fun p hp => hm p (by simp [hp]))
      have hsplit := sum_congr P
        (fun p => ((a::l).count p : Int)*w p)
        (fun p => (l.count p : Int)*w p + if p = a then w p else 0) (by
          intro p hp
          by_cases h : p = a
          · subst p; simp [Int.add_mul]
          · have h' : a ≠ p := Ne.symm h
            simp [h, h'])
      simp only [List.map_cons, List.sum_cons]
      rw [hsplit, sum_add, ←hl, sum_single P a w hn]
      simp [ha, Int.add_comm]

private theorem pair_capacity (a b : Nat) (ha : a ≤ 2) (hb : b ≤ 2) :
    (a : Int)*score a b + (b : Int)*score b a ≤ 2 := by
  have ha' : a = 0 ∨ a = 1 ∨ a = 2 := by omega
  have hb' : b = 0 ∨ b = 1 ∨ b = 2 := by omega
  rcases ha' with rfl | rfl | rfl <;> rcases hb' with rfl | rfl | rfl <;> decide

private theorem sum_capacity (P : List Nat) (f : Nat → Int)
    (h : ∀ p ∈ P, f p ≤ 2) : (P.map f).sum ≤ 2 * (P.length : Int) := by
  induction P with
  | nil => simp
  | cons p ps ih =>
      have hp := h p (by simp)
      have ht := ih (fun q hq => h q (by simp [hq]))
      simp only [List.map_cons, List.sum_cons, List.length_cons, Int.natCast_succ]
      omega

/-- Main certified pair-budget inequality. P is the list of unordered target
    pairs. All occurrences are required to lie in P, and pair codegrees in
    each family are at most two. The hypotheses good encode exactly the
    triangle-private and repeated-pair/complement-absent conditions. -/
theorem pair_budget (P : List Nat) (A B : List Row)
    (hn : P.Nodup)
    (hA : ∀ p ∈ occurrences A, p ∈ P)
    (hB : ∀ p ∈ occurrences B, p ∈ P)
    (hca : ∀ p ∈ P, (occurrences A).count p ≤ 2)
    (hcb : ∀ p ∈ P, (occurrences B).count p ≤ 2)
    (hga : ∀ r ∈ A, good A B r)
    (hgb : ∀ r ∈ B, good B A r) :
    6 * (A.length : Int) + 6 * (B.length : Int) ≤ 2 * (P.length : Int) := by
  have la := mass_lower A B A hga
  have lb := mass_lower B A B hgb
  rw [weighted_count P (occurrences A) (weight A B) hn hA] at la
  rw [weighted_count P (occurrences B) (weight B A) hn hB] at lb
  have u := sum_capacity P (fun p =>
    ((occurrences A).count p : Int) * weight A B p +
    ((occurrences B).count p : Int) * weight B A p) (by
      intro p hp; exact pair_capacity _ _ (hca p hp) (hcb p hp))
  rw [sum_add] at u
  omega

/-- For a smallest clique of size m, the two other cliques have at least m
    vertices each, and 2|P|=m(m-1). The budget implies m≥13. -/
theorem smallest_clique (m a b : Nat) (hm : m ≥ 1) (ha : a ≥ m) (hb : b ≥ m)
    (h : 6*a + 6*b ≤ m*(m-1)) : 13 ≤ m := by
  by_cases hn : 13 ≤ m
  · exact hn
  · have hm' : m ≤ 12 := by omega
    have hmul := Nat.mul_le_mul_left m (show m-1 ≤ 11 by omega)
    omega

end CoverFreePairs
