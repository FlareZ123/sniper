import LeeVarianceScope45

/-! Finite distributional semantics and tail transfer for Lee's separate
p.56 matching CLT question. All sample lists include multiplicities; at unit
activity every actual matching occurs once in the canonical list. The file
proves the exact finite obstruction, not the analytic graph construction. -/
namespace LeeCLTScope45
open LeeVarianceScope45

def centered (xs : List Int) : List Int :=
  xs.map (fun x => (xs.length : Int)*x - s1 xs)

theorem centered_second_moment (xs : List Int) :
    s2 (centered xs) = (xs.length : Int) * varianceNumerator xs := by
  have h : centered xs = xs.map (fun x => -(s1 xs) + (xs.length : Int)*x) := by
    unfold centered
    apply List.map_congr_left
    intro x _
    omega
  rw [h, affine_s2]
  unfold varianceNumerator
  grind

-- In the uniform law with M matchings, z=M U-sum U. The literal natural
-- tail event |U-EU| > T sqrt(n d^(-1/k)) is equivalent to the integer
-- inequality below when M,n,d,k are positive. All counts retain multiplicity.
def naturalOutside (k n d T M : Nat) (z : Int) : Bool :=
  decide (d * z.natAbs^(2*k) > (T*T*n*M*M)^k)

def naturalTailCount (k n d T : Nat) (E : Family) : Nat :=
  ((centered (vacancyValues n E)).filter
    (naturalOutside k n d T (matchings E).length)).length

-- Necessary uniform tightness of a purported uniform N(0,1) limit. Integer
-- thresholds and reciprocal integer tail probabilities suffice. Restriction
-- to positive integer C gives a subclass of the fixed epsilon question.
def NaturalTight : Prop :=
  ∀ k C B : Nat, 3 ≤ k → 0 < C → 0 < B → ∃ T D : Nat,
    ∀ n d : Nat, ∀ E : Family, D ≤ d → 0 < d → 0 < n → n ≤ d^C →
    Legal n d k E → B * naturalTailCount k n d T E < (matchings E).length

def NaturalNonTight : Prop :=
  ∃ k C B : Nat, 3 ≤ k ∧ 0 < C ∧ 0 < B ∧ ∀ T D : Nat,
    ∃ n d : Nat, ∃ E : Family, D ≤ d ∧ 0 < d ∧ 0 < n ∧ n ≤ d^C ∧
    Legal n d k E ∧ (matchings E).length ≤ B * naturalTailCount k n d T E

theorem nonTight_refutes_tight : NaturalNonTight → ¬ NaturalTight := by
  intro h ht
  obtain ⟨k,C,B,hk,hC,hB,hw⟩ := h
  obtain ⟨T,D,hu⟩ := ht k C B hk hC hB
  obtain ⟨n,d,E,hd,hpos,hn,hpoly,hE,hge⟩ := hw T D
  exact Nat.not_lt_of_ge hge (hu n d E hd hpos hn hpoly hE)

-- True-standard-deviation tail: Var(U)=varianceNumerator/M^2, so the
-- centered numerator is compared to T^2*varianceNumerator without roots.
def actualTailCount (n T : Nat) (E : Family) : Nat :=
  ((centered (vacancyValues n E)).filter (fun z => decide
    ((T : Int)^2 * varianceNumerator (vacancyValues n E) < z^2))).length

-- Exact finite group-noise/score decomposition after scaling rational means
-- by a common denominator. mu is the actual mean of the group, not a chosen
-- proxy. g is the common center; the cross term vanishes by the hypothesis.
theorem group_center_decomp (xs : List Int) (mu g : Int)
    (hmean : s1 xs = (xs.length : Int)*mu) :
    s2 (xs.map (fun x => x-g)) =
      s2 (xs.map (fun x => x-mu)) + (xs.length : Int)*(mu-g)^2 := by
  have h1 : xs.map (fun x => x-g) = xs.map (fun x => -g+1*x) := by
    apply List.map_congr_left
    intro x _
    omega
  have h2 : xs.map (fun x => x-mu) = xs.map (fun x => -mu+1*x) := by
    apply List.map_congr_left
    intro x _
    omega
  rw [h1,h2,affine_s2,affine_s2,hmean]
  grind

-- Use squared absolute values in Nat for exact nonnegative moment bounds.
def sqsum (xs : List Int) : Nat := (xs.map (fun x => x.natAbs^2)).sum

def tailCount (t : Nat) (xs : List Int) : Nat :=
  (xs.filter (fun x => decide (t < x.natAbs))).length

theorem sqsum_cons (x : Int) (xs : List Int) :
    sqsum (x::xs) = x.natAbs^2 + sqsum xs := by rfl

theorem tailCount_cons (t : Nat) (x : Int) (xs : List Int) :
    tailCount t (x::xs) = (if t < x.natAbs then 1 else 0) + tailCount t xs := by
  by_cases h : t < x.natAbs <;> simp [tailCount,h,Nat.add_comm]

theorem bounded_second_moment (xs : List Int) (A t : Nat)
    (hA : ∀ x ∈ xs, x.natAbs ≤ A) :
    sqsum xs ≤ t^2*xs.length + A^2*tailCount t xs := by
  induction xs with
  | nil => simp [sqsum,tailCount]
  | cons x xs ih =>
    have hx := hA x (by simp)
    have hr := ih (fun y hy => hA y (by simp [hy]))
    rw [sqsum_cons,tailCount_cons,List.length_cons]
    by_cases h : t < x.natAbs
    · simp [h,Nat.mul_add]
      have hp := Nat.pow_le_pow_left hx 2
      omega
    · simp [h,Nat.mul_add]
      have hp := Nat.pow_le_pow_left (Nat.le_of_not_gt h) 2
      omega

theorem tail_second_moment (xs : List Int) (t : Nat) :
    t^2*tailCount t xs ≤ sqsum xs := by
  induction xs with
  | nil => simp [sqsum,tailCount]
  | cons x xs ih =>
    rw [sqsum_cons,tailCount_cons]
    by_cases h : t < x.natAbs
    · simp [h,Nat.mul_add]
      have hp := Nat.pow_le_pow_left (Nat.le_of_lt h) 2
      omega
    · simp [h]
      omega

theorem tail_split (ys rs : List Int) (t : Nat) (hlen : ys.length = rs.length) :
    tailCount (2*t) ys ≤ tailCount t (List.zipWith (·+·) ys rs) + tailCount t rs := by
  induction ys generalizing rs with
  | nil => simp [tailCount]
  | cons y ys ih =>
    cases rs with
    | nil => simp at hlen
    | cons r rs =>
      have hlen' : ys.length = rs.length := by simpa using hlen
      have hrec := ih rs hlen'
      have habs : y.natAbs ≤ (y+r).natAbs + r.natAbs := by
        have h := Int.natAbs_add_le (y+r) (-r)
        have he : y+r+(-r) = y := by omega
        rw [he, Int.natAbs_neg] at h
        exact h
      simp only [tailCount_cons,List.zipWith_cons_cons]
      by_cases hy : 2*t < y.natAbs <;>
      by_cases hz : t < (y+r).natAbs <;>
      by_cases hr : t < r.natAbs <;>
      simp [hy,hz,hr] <;> omega

-- Explicit finite version of bounded-score + small residual L2 tail transfer:
-- if the centered score y has large second moment and is bounded, and the
-- centered residual r has small second moment, z=y+r has a substantial tail.
-- No distributional conclusion is inferred from an unbounded variance alone.
theorem finite_tail_transfer (ys rs : List Int) (A t : Nat)
    (hlen : ys.length = rs.length) (hA : ∀ y ∈ ys, y.natAbs ≤ A) :
    t^2 * sqsum ys ≤
      t^2 * (2*t)^2 * ys.length +
      t^2 * A^2 * tailCount t (List.zipWith (·+·) ys rs) + A^2 * sqsum rs := by
  have hY := bounded_second_moment ys A (2*t) hA
  have hSplit := tail_split ys rs t hlen
  have hR := tail_second_moment rs t
  have h1 := Nat.mul_le_mul_left (t^2) hY
  have h2 := Nat.mul_le_mul_left (t^2*A^2) hSplit
  have h3 := Nat.mul_le_mul_left (A^2) hR
  simp only [Nat.mul_add,Nat.mul_assoc] at h1 h2 h3 ⊢
  have heq : A^2 * (t^2 * tailCount t rs) = t^2 * (A^2 * tailCount t rs) := by
    rw [← Nat.mul_assoc, Nat.mul_comm (A^2) (t^2), Nat.mul_assoc]
  rw [heq] at h3
  omega

-- The bounded-score argument also bounds true-standardized support:
-- outside A+t for z=y+r one must have |r|>t.
theorem bounded_score_tail (ys rs : List Int) (A t : Nat)
    (hlen : ys.length = rs.length) (hA : ∀ y ∈ ys, y.natAbs ≤ A) :
    tailCount (A+t) (List.zipWith (·+·) ys rs) ≤ tailCount t rs := by
  induction ys generalizing rs with
  | nil => simp [tailCount]
  | cons y ys ih =>
    cases rs with
    | nil => simp at hlen
    | cons r rs =>
      have hlen' : ys.length = rs.length := by simpa using hlen
      have hy := hA y (by simp)
      have hrec := ih rs hlen' (fun z hz => hA z (by simp [hz]))
      have habs := Int.natAbs_add_le y r
      simp only [tailCount_cons,List.zipWith_cons_cons]
      by_cases hz : A+t < (y+r).natAbs <;> by_cases hr : t < r.natAbs <;>
        simp [hz,hr] <;> omega

theorem finite_compact_transfer (ys rs : List Int) (A t : Nat)
    (hlen : ys.length = rs.length) (hA : ∀ y ∈ ys, y.natAbs ≤ A) :
    t^2 * tailCount (A+t) (List.zipWith (·+·) ys rs) ≤ sqsum rs := by
  exact Nat.le_trans (Nat.mul_le_mul_left (t^2) (bounded_score_tail ys rs A t hlen hA))
    (tail_second_moment rs t)

#print axioms centered_second_moment
#print axioms nonTight_refutes_tight
#print axioms group_center_decomp
#print axioms bounded_second_moment
#print axioms tail_second_moment
#print axioms tail_split
#print axioms finite_tail_transfer
#print axioms bounded_score_tail
#print axioms finite_compact_transfer
end LeeCLTScope45
