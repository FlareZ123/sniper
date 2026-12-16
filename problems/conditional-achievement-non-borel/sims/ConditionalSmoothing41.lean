import Std

namespace ConditionalSmoothing41

/-- The maximum-floor smoothing recurrence, with a generic nonnegative rate. -/
def smooth (g rate : Nat → Rat) : Nat → Rat
  | 0 => 1
  | n+1 => if g (n+1) ≤ smooth g rate n - rate n
           then smooth g rate n - rate n else g (n+1)

theorem smoothFloor (g rate : Nat → Rat) (h0 : g 0 ≤ 1) (n : Nat) :
    g n ≤ smooth g rate n := by
  cases n with
  | zero => simpa [smooth] using h0
  | succ n =>
    simp only [smooth]
    split <;> grind

theorem smoothStepBounds (g rate : Nat → Rat) (h0 : g 0 ≤ 1)
    (hg : ∀ n, g (n+1) ≤ g n) (hr : ∀ n, 0 ≤ rate n) (n : Nat) :
    smooth g rate n - rate n ≤ smooth g rate (n+1) ∧
    smooth g rate (n+1) ≤ smooth g rate n := by
  have hf := smoothFloor g rate h0 n
  have hgn := hg n
  have hrate := hr n
  simp only [smooth]
  split <;> grind

theorem smoothMono (g rate : Nat → Rat) (h0 : g 0 ≤ 1)
    (hg : ∀ n, g (n+1) ≤ g n) (hr : ∀ n, 0 ≤ rate n)
    (m n : Nat) (hmn : m ≤ n) : smooth g rate n ≤ smooth g rate m := by
  induction n with
  | zero =>
    have hm : m = 0 := by omega
    subst m
    grind
  | succ n ih =>
    by_cases h : m = n+1
    · subst m; simp
    · have hmn' : m ≤ n := by omega
      have hs := (smoothStepBounds g rate h0 hg hr n).2
      have hm := ih hmn'
      grind

/-- Finite sum of rates from n through n+k-1, in their original order. -/
def rateSum (rate : Nat → Rat) (n : Nat) : Nat → Rat
  | 0 => 0
  | k+1 => rateSum rate n k + rate (n+k)

theorem exactDecline (g rate : Nat → Rat) (target : Rat) (n k : Nat)
    (hg : ∀ i, n ≤ i → g i ≤ target)
    (hh : ∀ j, j ≤ k → target < smooth g rate (n+j)) :
    smooth g rate (n+k) = smooth g rate n - rateSum rate n k := by
  induction k with
  | zero => simp [rateSum] <;> grind
  | succ k ih =>
    have he := ih (fun j hj => hh j (by omega))
    have hl := hh (k+1) (by omega)
    have hf := hg (n+k+1) (by omega)
    rw [Nat.add_succ] at hl ⊢
    by_cases hc : g (n+k+1) ≤ smooth g rate (n+k) - rate (n+k)
    · rw [smooth, ite_eq_left hc, rateSum, he]
      grind
    · rw [smooth, ite_eq_right hc] at hl
      grind

/-- Actual harmonic rate used by the word-tree construction. -/
def harmonicRate (n : Nat) : Rat := 1 / ((n+1 : Nat) : Rat)

theorem oneDivAntitone (a b : Rat) (ha : 0 < a) (hab : a ≤ b) : 1/b ≤ 1/a := by
  have hb : 0 < b := by grind
  have hbn : b ≠ 0 := by grind
  have han : a ≠ 0 := by grind
  have hp : 0 < b⁻¹ := Rat.inv_pos.mpr hb
  have hp' : 0 ≤ 1/b := by
    rw [Rat.div_def]
    grind
  have hh := Rat.mul_le_mul_of_nonneg_right hab hp'
  have he := Rat.div_mul_cancel (a := 1) hbn
  have he' := Rat.div_mul_cancel (a := 1) han
  apply Rat.le_of_mul_le_mul_right (c := a) _ ha
  grind

theorem harmonicNonneg (n : Nat) : 0 ≤ harmonicRate n := by
  have hp : 0 < ((n+1 : Nat) : Rat) := Rat.natCast_pos.mpr (by omega)
  have hi := Rat.inv_pos.mpr hp
  unfold harmonicRate
  rw [Rat.div_def]
  grind

theorem rateSumAppend (rate : Nat → Rat) (n a b : Nat) :
    rateSum rate n (a+b) = rateSum rate n a + rateSum rate (n+a) b := by
  induction b with
  | zero => simp [rateSum] <;> grind
  | succ b ih =>
    rw [Nat.add_succ, rateSum, ih, rateSum]
    rw [Nat.add_assoc]
    grind

theorem rateSumLower (rate : Nat → Rat) (n k : Nat) (c : Rat)
    (hc : ∀ i, i < k → c ≤ rate (n+i)) :
    (k : Rat)*c ≤ rateSum rate n k := by
  induction k with
  | zero => simp [rateSum] <;> grind
  | succ k ih =>
    have h := ih (fun i hi => hc i (by omega))
    have hh := hc k (by omega)
    rw [rateSum]
    have he : ((k+1 : Nat) : Rat) = (k:Rat)+1 := by simp
    grind

theorem harmonicHalfBlock (n : Nat) : 1/2 ≤ rateSum harmonicRate n (n+1) := by
  let a : Rat := ((n+1 : Nat) : Rat)
  have ha : 0 < a := Rat.natCast_pos.mpr (by omega)
  have h2a : 0 < 2*a := by grind
  have h2an : 2*a ≠ 0 := by grind
  have h := rateSumLower harmonicRate n (n+1) (1/(2*a)) (by
    intro i hi
    have hb : 0 < ((n+i+1 : Nat) : Rat) := Rat.natCast_pos.mpr (by omega)
    have hnat : n+i+1 ≤ 2*(n+1) := by omega
    have hc := Rat.natCast_le_natCast.mpr hnat
    have hden : ((n+i+1 : Nat) : Rat) ≤ 2*a := by simpa [a] using hc
    exact oneDivAntitone _ _ hb hden)
  change a*(1/(2*a)) ≤ rateSum harmonicRate n (n+1) at h
  have he := Rat.div_mul_cancel (a := 1) h2an
  have hc : a*(1/(2*a)) = (1:Rat)/2 := by grind
  grind

theorem harmonicManyBlocks (n m : Nat) :
    ∃ k, (m:Rat)/2 ≤ rateSum harmonicRate n k := by
  induction m generalizing n with
  | zero => refine ⟨0, ?_⟩; simp [rateSum] <;> grind
  | succ m ih =>
    obtain ⟨k,hk⟩ := ih (n+(n+1))
    refine ⟨n+1+k, ?_⟩
    rw [rateSumAppend]
    have hh := harmonicHalfBlock n
    have he : ((m+1 : Nat):Rat) = (m:Rat)+1 := by simp
    grind

theorem harmonicDiverges (n : Nat) (M : Rat) :
    ∃ k, M < rateSum harmonicRate n k := by
  by_cases h : M < 0
  · exact ⟨0, by simpa [rateSum] using h⟩
  · have hM : 0 ≤ 2*M := by grind
    have hf : 0 ≤ (2*M).floor := Rat.le_floor_iff.mpr (by simpa using hM)
    let m : Nat := ((2*M).floor+1).toNat
    have hm : ((m : Nat) : Int) = (2*M).floor+1 := by
      exact Int.toNat_of_nonneg (by omega)
    have hcast : (m:Rat) = (((2*M).floor+1 : Int):Rat) := by
      rw [← hm, Rat.intCast_natCast]
    have hlt := Rat.lt_floor_add_one (2*M)
    obtain ⟨k,hk⟩ := harmonicManyBlocks n m
    exact ⟨k, by grind⟩

/-- If the floor has fallen to target and the rate tails diverge, then
    the smoothed sequence eventually falls below target and stays there. -/
theorem eventualBelow (g rate : Nat → Rat) (h0 : g 0 ≤ 1)
    (hg : ∀ n, g (n+1) ≤ g n) (hr : ∀ n, 0 ≤ rate n)
    (hdiv : ∀ n M, ∃ k, M < rateSum rate n k)
    (target : Rat) (N : Nat) (hf : ∀ n, N ≤ n → g n ≤ target) :
    ∃ L, ∀ n, L ≤ n → smooth g rate n ≤ target := by
  have hb : smooth g rate N ≤ 1 := by
    have h := smoothMono g rate h0 hg hr 0 N (by omega)
    simpa [smooth] using h
  obtain ⟨k, hk⟩ := hdiv N (1-target)
  have he : ∃ j, j ≤ k ∧ smooth g rate (N+j) ≤ target := by
    by_cases hn : ∃ j, j ≤ k ∧ smooth g rate (N+j) ≤ target
    · exact hn
    · have hh : ∀ j, j ≤ k → target < smooth g rate (N+j) := by
        intro j hj
        by_cases hj' : smooth g rate (N+j) ≤ target
        · exact False.elim (hn ⟨j, hj, hj'⟩)
        · grind
      have hd := exactDecline g rate target N k hf hh
      have hlast := hh k (by omega)
      grind
  obtain ⟨j, _, hj⟩ := he
  refine ⟨N+j, ?_⟩
  intro n hn
  have hm := smoothMono g rate h0 hg hr (N+j) n hn
  grind

/-- Exact rational epsilon formulation of convergence to a rational floor limit.
    No topology or real-analysis axioms are hidden in the statement. -/
theorem smoothConverges (g rate : Nat → Rat) (h0 : g 0 ≤ 1)
    (hg : ∀ n, g (n+1) ≤ g n) (hr : ∀ n, 0 ≤ rate n)
    (hdiv : ∀ n M, ∃ k, M < rateSum rate n k)
    (ell : Rat) (hlower : ∀ n, ell ≤ g n)
    (hlimit : ∀ eps : Rat, 0 < eps → ∃ N, ∀ n, N ≤ n → g n ≤ ell+eps) :
    ∀ eps : Rat, 0 < eps → ∃ N, ∀ n, N ≤ n →
       ell ≤ smooth g rate n ∧ smooth g rate n - ell ≤ eps := by
  intro eps heps
  obtain ⟨N, hN⟩ := hlimit eps heps
  obtain ⟨L, hL⟩ := eventualBelow g rate h0 hg hr hdiv (ell+eps) N hN
  refine ⟨L, ?_⟩
  intro n hn
  have hf := smoothFloor g rate h0 n
  have hl := hlower n
  have hupper := hL n hn
  grind

/-- The count floor on a path with c(n) completed witness blocks. -/
def countFloor (c : Nat → Nat) (n : Nat) : Rat := harmonicRate (c n)

theorem harmonicPos (n : Nat) : 0 < harmonicRate n := by
  have hp : 0 < ((n+1 : Nat) : Rat) := Rat.natCast_pos.mpr (by omega)
  have hi := Rat.inv_pos.mpr hp
  unfold harmonicRate
  rw [Rat.div_def]
  grind

theorem harmonicAntitone (m n : Nat) (h : m ≤ n) : harmonicRate n ≤ harmonicRate m := by
  unfold harmonicRate
  exact oneDivAntitone _ _ (Rat.natCast_pos.mpr (by omega))
    (Rat.natCast_le_natCast.mpr (by omega))

theorem harmonicSmall (eps : Rat) (he : 0 < eps) : ∃ N, harmonicRate N ≤ eps := by
  have hpos : 0 < (1:Rat)/eps := by
    rw [Rat.div_def]
    have hp := Rat.inv_pos.mpr he
    grind
  have hf : 0 ≤ ((1:Rat)/eps).floor := Rat.le_floor_iff.mpr (by grind)
  let N : Nat := (((1:Rat)/eps).floor+1).toNat
  have hn : (N:Int) = ((1:Rat)/eps).floor+1 := Int.toNat_of_nonneg (by omega)
  have hcast : (N:Rat) = ((((1:Rat)/eps).floor+1 : Int):Rat) := by
    rw [← hn, Rat.intCast_natCast]
  have hlt := Rat.lt_floor_add_one ((1:Rat)/eps)
  have hm : (1:Rat)/eps < ((N+1:Nat):Rat) := by
    have heq : ((N+1:Nat):Rat) = (N:Rat)+1 := by simp
    grind
  have hden : 0 < ((N+1:Nat):Rat) := Rat.natCast_pos.mpr (by omega)
  have hprod := (Rat.div_lt_iff he).mp hm
  have hbound : (1:Rat) < eps*((N+1:Nat):Rat) := by grind
  exact ⟨N, Rat.le_of_lt ((Rat.div_lt_iff hden).mpr hbound)⟩

/-- The exact zero-limit criterion. Unbounded completed-block count is
    equivalent to a zero smoothed limit, quantified over rational epsilons. -/
theorem pathZeroIffUnbounded (c : Nat → Nat) (h0 : c 0 = 0)
    (hc : ∀ m n, m ≤ n → c m ≤ c n) :
    (∀ eps : Rat, 0 < eps → ∃ N, ∀ n, N ≤ n →
       0 ≤ smooth (countFloor c) harmonicRate n ∧
       smooth (countFloor c) harmonicRate n ≤ eps) ↔
    (∀ M, ∃ n, M ≤ c n) := by
  have hg0 : countFloor c 0 ≤ 1 := by
    unfold countFloor
    rw [h0]
    simp [harmonicRate] <;> grind
  have hg : ∀ n, countFloor c (n+1) ≤ countFloor c n := by
    intro n
    exact harmonicAntitone _ _ (hc n (n+1) (by omega))
  constructor
  · intro h M
    by_cases hM : ∃ n, M ≤ c n
    · exact hM
    · have hbound : ∀ n, c n ≤ M := by
        intro n
        by_cases h' : M ≤ c n
        · exact False.elim (hM ⟨n,h'⟩)
        · omega
      have hp := harmonicPos M
      obtain ⟨N,hN⟩ := h (harmonicRate M / 2) (by grind)
      have hh := hN N (by omega)
      have hf := smoothFloor (countFloor c) harmonicRate hg0 N
      have hl := harmonicAntitone (c N) M (hbound N)
      change harmonicRate (c N) ≤ smooth (countFloor c) harmonicRate N at hf
      grind
  · intro hu
    have hlower : ∀ n, 0 ≤ countFloor c n := by
      intro n
      exact harmonicNonneg (c n)
    have hlimit : ∀ eps : Rat, 0 < eps → ∃ N, ∀ n, N ≤ n → countFloor c n ≤ 0+eps := by
      intro eps he
      obtain ⟨M,hM⟩ := harmonicSmall eps he
      obtain ⟨N,hN⟩ := hu M
      refine ⟨N, ?_⟩
      intro n hn
      have h := hc N n hn
      have hm : M ≤ c n := by omega
      have hf := harmonicAntitone M (c n) hm
      unfold countFloor
      grind
    have hs := smoothConverges (countFloor c) harmonicRate hg0 hg
      harmonicNonneg harmonicDiverges 0 hlower hlimit
    intro eps he
    obtain ⟨N,hN⟩ := hs eps he
    refine ⟨N, ?_⟩
    intro n hn
    have h := hN n hn
    grind

/-- First completed block, after a prefix whose count is identically zero. -/
theorem constantOnePrefix (g rate : Nat → Rat) (hr : ∀ n, 0 ≤ rate n)
    (n : Nat) (hg : ∀ i, i ≤ n → g i = 1) : smooth g rate n = 1 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have he := ih (fun i hi => hg i (by omega))
    have hn := hg (n+1) (by omega)
    have hrate := hr n
    rw [smooth, he, hn]
    split <;> grind

theorem firstBlockDrop (n : Nat) (hn : 1 ≤ n) (c : Nat → Nat)
    (hprev : ∀ i, i ≤ n → c i = 0) (hnext : c (n+1) = 1) :
    smooth (countFloor c) harmonicRate (n+1) -
      smooth (countFloor c) harmonicRate n = -harmonicRate n := by
  have he := constantOnePrefix (countFloor c) harmonicRate harmonicNonneg n (by
    intro i hi
    unfold countFloor
    rw [hprev i hi]
    simp [harmonicRate] <;> grind)
  have hf : countFloor c (n+1) = 1/2 := by
    unfold countFloor
    rw [hnext]
    simp [harmonicRate] <;> grind
  have hrate := harmonicAntitone 1 n hn
  have hone : harmonicRate 1 = 1/2 := by simp [harmonicRate]
  rw [hone] at hrate
  rw [smooth, he, hf]
  split <;> grind

/-- The absolute increments along a decreasing path telescope exactly. -/
def variation (h : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => variation h n + (h n - h (n+1))

theorem variationTelescopes (h : Nat → Rat) (n : Nat) :
    variation h n = h 0 - h n := by
  induction n with
  | zero => simp [variation] <;> grind
  | succ n ih => simp only [variation]; grind

theorem pathVariationBound (g rate : Nat → Rat) (h0 : g 0 ≤ 1)
    (hg : ∀ n, g (n+1) ≤ g n) (hr : ∀ n, 0 ≤ rate n)
    (hg0 : ∀ n, 0 ≤ g n) (n : Nat) :
    (∀ i, smooth g rate i - smooth g rate (i+1) ≥ 0) ∧
    1 + variation (smooth g rate) n = 2 - smooth g rate n ∧
    1 + variation (smooth g rate) n ≤ 2 := by
  constructor
  · intro i
    have h := (smoothStepBounds g rate h0 hg hr i).2
    grind
  · have h := variationTelescopes (smooth g rate) n
    have hs : smooth g rate 0 = 1 := rfl
    have hf := smoothFloor g rate h0 n
    have hh := hg0 n
    grind

/-- Consecutive positive/negative compensation terms. -/
def pairedTerm (b : Nat → Rat) (n : Nat) : Rat :=
  if n % 2 = 0 then b (n / 2) else -b (n / 2)

def pairedSum (b : Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => pairedSum b n + pairedTerm b n

theorem pairEvenOdd (b : Nat → Rat) (k : Nat) :
    pairedSum b (2*k) = 0 ∧ pairedSum b (2*k+1) = b k := by
  induction k with
  | zero => simp [pairedSum, pairedTerm] <;> grind
  | succ k ih =>
    have e : 2*(k+1) = (2*k+1)+1 := by omega
    have o : 2*(k+1)+1 = (2*(k+1))+1 := by omega
    have eidx : (2*k+1)/2=k := by omega
    have emod : (2*k+1)%2=1 := by omega
    have ev : pairedSum b (2*(k+1)) = 0 := by
      rw [e, pairedSum, ih.2]
      simp [pairedTerm, emod, eidx] <;> grind
    refine ⟨ev, ?_⟩
    rw [o, pairedSum, ev]
    have oidx : (2*(k+1))/2=k+1 := by omega
    have omod : (2*(k+1))%2=0 := by omega
    simp [pairedTerm, omod, oidx] <;> grind

theorem pairedConvergence (b : Nat → Rat)
    (hb : ∀ eps : Rat, 0 < eps → ∃ N, ∀ k, N ≤ k → -eps ≤ b k ∧ b k ≤ eps) :
    ∀ eps : Rat, 0 < eps → ∃ N, ∀ n, N ≤ n →
      -eps ≤ pairedSum b n ∧ pairedSum b n ≤ eps := by
  intro eps heps
  obtain ⟨N,hN⟩ := hb eps heps
  refine ⟨2*N, ?_⟩
  intro n hn
  have hbound : N ≤ n/2 := by omega
  have hb' := hN (n/2) hbound
  have hp := pairEvenOdd b (n/2)
  by_cases h : n%2=0
  · have he : 2*(n/2)=n := by omega
    rw [he] at hp
    grind
  · have ho : 2*(n/2)+1=n := by omega
    rw [ho] at hp
    grind

#print axioms oneDivAntitone
#print axioms harmonicNonneg
#print axioms rateSumAppend
#print axioms rateSumLower
#print axioms harmonicHalfBlock
#print axioms harmonicManyBlocks
#print axioms harmonicDiverges
#print axioms smoothFloor
#print axioms smoothStepBounds
#print axioms smoothMono
#print axioms exactDecline
#print axioms eventualBelow
#print axioms smoothConverges
#print axioms harmonicPos
#print axioms harmonicAntitone
#print axioms harmonicSmall
#print axioms pathZeroIffUnbounded
#print axioms constantOnePrefix
#print axioms firstBlockDrop
#print axioms variationTelescopes
#print axioms pathVariationBound
#print axioms pairEvenOdd
#print axioms pairedConvergence

end ConditionalSmoothing41
