import Std

/-! Independent exact combinatorial and ordered-arithmetic checks for the
restricted-ratio central Cantor sum argument. This is over `Rat`; the analytic
passage to real infinite sums and Baire/Frostman/Marstrand is in the manuscript. -/
namespace PalisBand25

/-- The central dissection inequality at the proposed k-summand threshold. -/
theorem tailThreshold (k q T x r : Rat)
    (hT : 0 ≤ T) (hq : 1 ≤ (k+1)*q)
    (hr : r = q*T) (hx : x = T-r) : x ≤ k*r := by
  have h := Rat.mul_le_mul_of_nonneg_right hq hT
  have e : ((k+1)*q)*T = k*(q*T) + q*T := by grind
  rw [e] at h
  grind

/-- A lower bound on each component's post-cut tail adds across factors. -/
theorem sumWeightedLower (w : Rat) (l : List (Rat × Rat))
    (h : ∀ p ∈ l, p.1*w ≤ p.2) :
    (l.map Prod.fst).sum*w ≤ (l.map Prod.snd).sum := by
  induction l with
  | nil => simp
  | cons p l ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    simp only [List.map_cons, List.sum_cons]
    rw [Rat.add_mul]
    grind

/-- Heterogeneous thresholds: if the total normalized tail coefficient is at
least 1, every merged current weight is bounded by the aggregate future tail. -/
theorem mergedThreshold (w : Rat) (l : List (Rat × Rat))
    (hw : 0 ≤ w) (hs : 1 ≤ (l.map Prod.fst).sum)
    (h : ∀ p ∈ l, p.1*w ≤ p.2) : w ≤ (l.map Prod.snd).sum := by
  have ha := Rat.mul_le_mul_of_nonneg_right hs hw
  have hb := sumWeightedLower w l h
  grind

/-- The two sources of an individual post-cut bound: a last removed weight
at least w, or no removed weights and enough entire hull length. -/
theorem componentCut (alpha w last tail : Rat)
    (ha : 0 ≤ alpha) (hw : w ≤ last) (ht : alpha*last ≤ tail) :
    alpha*w ≤ tail :=
  Rat.le_trans (Rat.mul_le_mul_of_nonneg_left hw ha) ht

/-- Lists of finite binary subset sums. -/
def subsums : List Rat → List Rat
  | [] => [0]
  | x :: xs => subsums xs ++ (subsums xs).map (fun y => x+y)

/-- Every next weight is at most its remaining list mass plus final residual. -/
def gapFree (r : Rat) : List Rat → Prop
  | [] => True
  | x :: xs => x ≤ xs.sum+r ∧ gapFree r xs

/-- Exact rational finite greedy coverage, not just a finite numerical test.
The residual r can be the unknown infinite tail beyond the finite list. -/
theorem greedyCover (r : Rat) (xs : List Rat)
    (_hr : 0 ≤ r) (hg : gapFree r xs)
    (x : Rat) (hx0 : 0 ≤ x) (hx : x ≤ xs.sum+r) :
    ∃ s ∈ subsums xs, 0 ≤ x-s ∧ x-s ≤ r := by
  induction xs generalizing x with
  | nil =>
    simp only [List.sum_nil] at hx
    refine ⟨0, by simp [subsums], ?_, ?_⟩ <;> grind
  | cons a xs ih =>
    simp only [gapFree] at hg
    rw [List.sum_cons] at hx
    by_cases h : x ≤ xs.sum+r
    · obtain ⟨s, hs, h0, h1⟩ := ih hg.2 x hx0 h
      exact ⟨s, by simp [subsums, hs], h0, h1⟩
    · have h0 : 0 ≤ x-a := by grind
      have h1 : x-a ≤ xs.sum+r := by grind
      obtain ⟨s, hs, h2, h3⟩ := ih hg.2 (x-a) h0 h1
      refine ⟨a+s, ?_, ?_, ?_⟩
      · exact List.mem_append.mpr (Or.inr (List.mem_map.mpr ⟨s,hs,rfl⟩))
      · grind
      · grind

/-- An abstract logarithmic alignment lemma: consecutive attainable product
intervals overlap once n(hi-lo) >= lo. -/
theorem nextOverlap (lo hi : Rat) (n : Nat)
    (h : lo ≤ (n : Rat)*(hi-lo)) :
    ((n+1 : Nat) : Rat)*lo ≤ (n : Rat)*hi := by
  have hc : ((n+1 : Nat) : Rat) = (n : Rat)+1 := by grind
  rw [hc]
  grind

/-- Finite version of the overlapping-log-interval union. -/
theorem logIntervalUnion (lo hi : Rat) (n : Nat) (m : Nat)
    (hn : ∀ j : Nat, n ≤ j → ((j+1 : Nat) : Rat)*lo ≤ (j : Rat)*hi)
    (x : Rat) (hxlo : (n : Rat)*lo ≤ x)
    (hxhi : x ≤ ((n+m : Nat) : Rat)*hi) :
    ∃ j : Nat, n ≤ j ∧ j ≤ n+m ∧ (j : Rat)*lo ≤ x ∧ x ≤ (j : Rat)*hi := by
  induction m with
  | zero => exact ⟨n, by omega, by omega, hxlo, by simpa using hxhi⟩
  | succ m ih =>
    by_cases h : x ≤ ((n+m : Nat) : Rat)*hi
    · obtain ⟨j,hj0,hj1,hj2,hj3⟩ := ih h
      exact ⟨j,hj0,by omega,hj2,hj3⟩
    · refine ⟨n+m+1,by omega,by omega,?_,?_⟩
      · have hh := hn (n+m) (by omega)
        grind
      · simpa [Nat.add_assoc] using hxhi

/-- Enumeration of all aligned k-summand digit words of length n. -/
def words (k : Nat) : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (List.range (k+1)).flatMap (fun d => (words k n).map (List.cons d))

private theorem sumConst (l : List Nat) (v : Nat) :
    (l.map (fun _ => v)).sum = l.length*v := by
  induction l with
  | nil => simp
  | cons a l ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, ih, Nat.add_mul,
      Nat.one_mul]
    omega

/-- Synchronized binary factors have at most (k+1)^n distinct word sums. -/
theorem wordsLength (k n : Nat) : (words k n).length = (k+1)^n := by
  induction n with
  | zero => simp [words]
  | succ n ih =>
    simp only [words, List.length_flatMap, List.length_map, sumConst, List.length_range, ih,
      Nat.pow_succ]
    exact Nat.mul_comm _ _

/-- Every word with entries at most k occurs in the enumeration. -/
theorem wordsComplete (k : Nat) (ds : List Nat)
    (h : ∀ d ∈ ds, d ≤ k) : ds ∈ words k ds.length := by
  induction ds with
  | nil => simp [words]
  | cons d ds ih =>
    have hd := h d (by simp)
    have ht := ih (fun e he => h e (by simp [he]))
    simp only [List.length_cons, words, List.mem_flatMap, List.mem_map]
    exact ⟨d,List.mem_range.mpr (by omega),ds,ht,rfl⟩

/-- Counts of simultaneous binary choices are valid aligned digits. -/
theorem binaryCountBound (bs : List Nat) (h : ∀ b ∈ bs, b ≤ 1) :
    bs.sum ≤ bs.length := by
  induction bs with
  | nil => simp
  | cons b bs ih =>
    have hb := h b (by simp)
    have ht := ih (fun c hc => h c (by simp [hc]))
    simp only [List.sum_cons,List.length_cons]
    omega

#print axioms tailThreshold
#print axioms sumWeightedLower
#print axioms mergedThreshold
#print axioms componentCut
#print axioms greedyCover
#print axioms nextOverlap
#print axioms logIntervalUnion
#print axioms wordsLength
#print axioms wordsComplete
#print axioms binaryCountBound
end PalisBand25
