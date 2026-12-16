import Std

namespace OptwReview60

/-- Actual positive-index word, with integer lengths and sums. -/
def Word (k y w : Int) (xs : List Int) : Prop :=
  (xs.length : Int) = y ∧ xs.sum = w ∧ ∀ i ∈ xs, 1 <= i ∧ i <= k

theorem wordBounds (k y w : Int) (xs : List Int) (h : Word k y w xs) :
    0 <= y ∧ y <= w ∧ w <= k*y := by
  obtain ⟨hl, hw, hxs⟩ := h
  have hlen : 0 <= (xs.length : Int) := by omega
  have aux : ∀ (vs : List Int), (∀ i ∈ vs, 1 <= i ∧ i <= k) →
      (vs.length : Int) <= vs.sum ∧ vs.sum <= k*(vs.length : Int) := by
    intro vs
    induction vs with
    | nil => simp
    | cons i vs ih =>
      intro hh
      have hi := hh i (by simp)
      have ht := ih (fun j hj => hh j (by simp [hj]))
      simp only [List.length_cons, Int.natCast_succ, List.sum_cons, Int.mul_add, Int.mul_one]
      omega
  have R := aux xs hxs
  grind

theorem wordExists (k y w : Int) (hk : 1 <= k)
    (hy : 0 <= y) (hl : y <= w) (hu : w <= k*y) : ∃ xs, Word k y w xs := by
  have H : ∀ (n : Nat) (w : Int), (n : Int) <= w → w <= k*(n : Int) →
      ∃ xs, Word k (n : Int) w xs := by
    intro n
    induction n with
    | zero =>
      intro w hl hu
      have hw : w = 0 := by simp at hl hu; omega
      subst w
      exact ⟨[], by simp [Word]⟩
    | succ n ih =>
      intro w hl hu
      let i := max 1 (w-k*(n : Int))
      have hky : (n : Int) <= k*(n : Int) := by
        simpa using Int.mul_le_mul_of_nonneg_right hk (show 0 <= (n : Int) by omega)
      simp only [Int.natCast_succ, Int.mul_add, Int.mul_one] at hl hu
      have hi : 1 <= i ∧ i <= k := by dsimp [i]; omega
      have hlow : (n : Int) <= w-i := by dsimp [i]; omega
      have hhigh : w-i <= k*(n : Int) := by dsimp [i]; omega
      obtain ⟨xs, hx, hs, hv⟩ := ih (w-i) hlow hhigh
      refine ⟨i::xs, ?_, ?_, ?_⟩
      · simp [hx]
      · simp [hs]; omega
      · intro j hj
        simp only [List.mem_cons] at hj
        rcases hj with rfl | hj
        · exact hi
        · exact hv j hj
  simpa [Int.toNat_of_nonneg hy] using H y.toNat w
    (by simpa [Int.toNat_of_nonneg hy] using hl)
    (by simpa [Int.toNat_of_nonneg hy] using hu)

/-- Existence of actual words with c shared positive indices, not just
    feasibility of their three sums. The word order is irrelevant: concatenate
    the common subword and each remainder, then read the multiplicities. -/
theorem commonWordsIff (k y Y W V c : Int) (hk : 1 <= k)
    (hc : 0 <= c) (hcy : c <= y) (hcY : c <= Y)
    (hw1 : y <= W) (hw2 : W <= k*y) (hv1 : Y <= V) (hv2 : V <= k*Y) :
    (∃ J C A B, Word k c J C ∧ Word k (y-c) (W-J) A ∧ Word k (Y-c) (V-J) B) ↔
    ((k-1)*c <= V-W+k*y-Y ∧ (k-1)*c <= W-V+k*Y-y) := by
  constructor
  · rintro ⟨J,C,A,B,hC,hA,hB⟩
    have h1 := wordBounds k c J C hC
    have h2 := wordBounds k (y-c) (W-J) A hA
    have h3 := wordBounds k (Y-c) (V-J) B hB
    simp only [Int.mul_sub, Int.sub_mul, Int.one_mul] at h2 h3 ⊢
    omega
  · intro h
    let J := max c (max (W-k*(y-c)) (V-k*(Y-c)))
    have Hc : c <= k*c := by
      simpa using Int.mul_le_mul_of_nonneg_right hk hc
    have HA : y-c <= k*(y-c) := by
      simpa using Int.mul_le_mul_of_nonneg_right hk (show 0 <= y-c by omega)
    have HB : Y-c <= k*(Y-c) := by
      simpa using Int.mul_le_mul_of_nonneg_right hk (show 0 <= Y-c by omega)
    have h1 : c <= J ∧ J <= k*c := by
      dsimp [J]
      simp only [Int.mul_sub] at *
      omega
    have h2 : y-c <= W-J ∧ W-J <= k*(y-c) := by
      dsimp [J]
      simp only [Int.mul_sub, Int.sub_mul, Int.one_mul] at *
      omega
    have h3 : Y-c <= V-J ∧ V-J <= k*(Y-c) := by
      dsimp [J]
      simp only [Int.mul_sub, Int.sub_mul, Int.one_mul] at *
      omega
    obtain ⟨C,hC⟩ := wordExists k c J hk hc h1.1 h1.2
    obtain ⟨A,hA⟩ := wordExists k (y-c) (W-J) hk (by omega) h2.1 h2.2
    obtain ⟨B,hB⟩ := wordExists k (Y-c) (V-J) hk (by omega) h3.1 h3.2
    exact ⟨J,C,A,B,hC,hA,hB⟩

/-- Signed ceiling division, valid even when x is negative. -/
def ceilDiv (x q : Int) : Int := -((-x)/q)

theorem ceilDiv_le_iff (x q n : Int) (hq : 0 < q) :
    ceilDiv x q <= n ↔ x <= n*q := by
  unfold ceilDiv
  rw [show -(-x/q) <= n ↔ -n <= -x/q by omega]
  rw [Int.le_ediv_iff_mul_le hq, Int.neg_mul]
  omega

/-- The sixteen affine forms of the exact compressed-state distance.
    Each pair consists of the coefficient of layer displacement s and
    the coefficient of positive-atom count displacement m. -/
def pForms (a k : Int) : List (Int × Int) :=
  [(0,0),(0,1-k),(-a,1),(a,-k)]
def zForms (d h : Int) : List (Int × Int) :=
  [(0,0),(d,h),(0,1),(-d,1-h)]

def scaledThreshold (a k d h s m n : Int) : Prop :=
  ∀ p ∈ pForms a k, ∀ z ∈ zForms d h,
    (p.1+(k-1)*z.1)*s+(p.2+(k-1)*z.2)*m <= n*(k-1)

def pCost (a k s m : Int) : Int :=
  max (max 0 (-m)) (max (ceilDiv (m-a*s) (k-1))
    (ceilDiv (a*s-k*m) (k-1)))
def zCost (d h s m : Int) : Int :=
  max (max 0 (d*s+h*m)) (max m (-d*s-(h-1)*m))
def distance (a k d h s m : Int) : Int :=
  pCost a k s m + zCost d h s m

theorem pCostBound (a k s m n : Int) (hk : 2 <= k) :
    pCost a k s m <= n ↔
    ∀ p ∈ pForms a k, p.1*s+p.2*m <= n*(k-1) := by
  have hq : 0 < k-1 := by omega
  have h1 := ceilDiv_le_iff (m-a*s) (k-1) n hq
  have h2 := ceilDiv_le_iff (a*s-k*m) (k-1) n hq
  have h3 : 0 <= n ↔ 0 <= n*(k-1) := by
    constructor
    · intro H; exact Int.mul_nonneg H (by omega)
    · intro H
      have H' : 0*(k-1) <= n*(k-1) := by simpa using H
      exact Int.le_of_mul_le_mul_right H' hq
  have h4 : -m <= n ↔ (-m)*(k-1) <= n*(k-1) := by
    constructor
    · intro H; exact Int.mul_le_mul_of_nonneg_right H (by omega)
    · intro H; exact Int.le_of_mul_le_mul_right H hq
  have h5 : (1-k)*m = (-m)*(k-1) := by
    rw [Int.sub_mul, Int.one_mul, Int.neg_mul, Int.mul_sub, Int.mul_one, Int.mul_comm m k]
    omega
  simp [pForms, pCost, h5, Int.neg_mul] at *
  omega

theorem zCostBound (d h s m n : Int) :
    zCost d h s m <= n ↔
      ∀ z ∈ zForms d h, z.1*s+z.2*m <= n := by
  simp [zCost, zForms, Int.neg_mul, Int.sub_mul]
  omega

theorem thresholdIff (a k d h s m n : Int) (hk : 2 <= k) :
    distance a k d h s m <= n ↔ scaledThreshold a k d h s m n := by
  have hq : 0 < k-1 := by omega
  unfold distance scaledThreshold
  constructor
  · intro hn p hp z hz
    have zp : z.1*s+z.2*m <= zCost d h s m :=
      (zCostBound d h s m _).mp (Int.le_refl _) z hz
    have pp := (pCostBound a k s m (n-(z.1*s+z.2*m)) hk).mp
      (by omega) p hp
    simp only [Int.add_mul, Int.sub_mul] at pp ⊢
    -- Rearrange products by commutativity and associativity.
    grind
  · intro hn
    have hz : zCost d h s m <= n-pCost a k s m := by
      apply (zCostBound d h s m _).mpr
      intro z hz
      have hp : pCost a k s m <= n-(z.1*s+z.2*m) := by
        apply (pCostBound a k s m _ hk).mpr
        intro p hp
        specialize hn p hp z hz
        simp only [Int.add_mul, Int.sub_mul] at hn ⊢
        grind
      omega
    omega


/-- All slopes of the exact cost are bounded by (k-1)(h+1). -/
theorem slopeBound (a k d h : Int) (hk : 2 <= k) (hh : 1 <= h)
    (p z : Int × Int) (hp : p ∈ pForms a k) (hz : z ∈ zForms d h) :
    -((k-1)*(h+1)) <= p.2+(k-1)*z.2 ∧
      p.2+(k-1)*z.2 <= (k-1)*(h+1) := by
  have hq : 0 <= k-1 := by omega
  have hqh : k-1 <= (k-1)*h := by
    simpa using Int.mul_le_mul_of_nonneg_left hh hq
  have hq2 : k <= 2*(k-1) := by omega
  simp [pForms] at hp
  simp [zForms] at hz
  rcases hp with rfl | rfl | rfl | rfl <;>
    rcases hz with rfl | rfl | rfl | rfl <;>
    simp only [Int.mul_zero, Int.mul_one,
      Int.add_zero, Int.zero_add, Int.mul_add, Int.mul_sub] <;> omega

/-- Scaled integer version of the rounding lemma, no real approximation. -/
theorem affineRound (s H N a b m u : Int)
    (hs : 1 <= s) (_hH : 0 <= H) (hN : H <= N)
    (hb1 : -H <= b) (hb2 : b <= H)
    (hr1 : -(s-1) <= s*u-m) (hr2 : s*u-m <= s-1)
    (hc : a*s+b*m <= N) : a+b*u <= N := by
  have hprod : b*(s*u-m) <= H*(s-1) := by
    by_cases h : 0 <= b
    · exact Int.le_trans (Int.mul_le_mul_of_nonneg_left hr2 h)
        (Int.mul_le_mul_of_nonneg_right hb2 (by omega))
    · have h' : b <= 0 := by omega
      have H1 := Int.mul_le_mul_of_nonpos_left h' hr1
      have H2 := Int.mul_le_mul_of_nonneg_right (show -b <= H by omega)
        (show 0 <= s-1 by omega)
      rw [Int.mul_neg, ← Int.neg_mul] at H1
      exact Int.le_trans H1 H2
  have hstep := Int.mul_le_mul_of_nonneg_right hN (show 0 <= s-1 by omega)
  have heq : s*(a+b*u) = a*s+b*m+b*(s*u-m) := by
    simp only [Int.mul_add, Int.mul_sub]
    grind
  apply Int.le_of_mul_le_mul_left (a := s) _ (by omega)
  rw [heq]
  calc
    a*s+b*m+b*(s*u-m) <= N+H*(s-1) := by omega
    _ <= N+N*(s-1) := by omega
    _ = s*N := by rw [Int.mul_sub, Int.mul_one, Int.mul_comm N s]; omega

/-- The actual compressed-state distance satisfies the long-jump rounding
    inequality at every threshold n >= h+1. Both roundings are covered. -/
theorem distanceRound (a k d h s m u n : Int)
    (hk : 2 <= k) (hh : 1 <= h) (hs : 1 <= s) (hn : h+1 <= n)
    (hr1 : -(s-1) <= s*u-m) (hr2 : s*u-m <= s-1)
    (hc : distance a k d h s m <= n) :
    distance a k d h 1 u <= n := by
  have hq : 0 <= k-1 := by omega
  have hH : 0 <= (k-1)*(h+1) := Int.mul_nonneg hq (by omega)
  have hN : (k-1)*(h+1) <= n*(k-1) := by
    rw [Int.mul_comm (k-1) (h+1)]
    exact Int.mul_le_mul_of_nonneg_right hn hq
  apply (thresholdIff a k d h 1 u n hk).mpr
  intro p hp z hz
  have hB := slopeBound a k d h hk hh p z hp hz
  have hC := (thresholdIff a k d h s m n hk).mp hc p hp z hz
  have R := affineRound s ((k-1)*(h+1)) (n*(k-1))
      (p.1+(k-1)*z.1) (p.2+(k-1)*z.2) m u
      hs hH hN hB.1 hB.2 hr1 hr2 hC
  simpa using R

end OptwReview60

#print axioms OptwReview60.ceilDiv_le_iff
#print axioms OptwReview60.thresholdIff
#print axioms OptwReview60.slopeBound
#print axioms OptwReview60.distanceRound

#print axioms OptwReview60.wordExists
#print axioms OptwReview60.commonWordsIff
