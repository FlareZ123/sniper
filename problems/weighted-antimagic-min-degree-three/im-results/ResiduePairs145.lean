import Lean

/-! Exact arithmetic of paired residues in Z/3Z.  The pool counts a,b,d
    correspond to residue classes 0,2,1 respectively, while c0,c1,c2
    are counts of pair-sum classes 0,1,2.  x0,x1,x2 count mixed pairs. -/
namespace ResiduePairs145
set_option maxHeartbeats 2000000

def PairCounts (a b d c0 c1 c2 x0 x1 x2 : Int) : Prop :=
  0 ≤ x0 ∧ x0 ≤ c0 ∧ 0 ≤ x1 ∧ x1 ≤ c1 ∧ 0 ≤ x2 ∧ x2 ≤ c2 ∧
  a = 2 * (c0 - x0) + x1 + x2 ∧
  b = 2 * (c1 - x1) + x0 + x2 ∧
  d = 2 * (c2 - x2) + x0 + x1

/-- The sum condition for target pair sums is necessary. -/
theorem pairCounts_necessary {a b d c0 c1 c2 x0 x1 x2 : Int}
    (h : PairCounts a b d c0 c1 c2 x0 x1 x2) :
    a + b + d = 2 * (c0+c1+c2) ∧ (d + 2*b - c1 - 2*c2) % 3 = 0 := by
  unfold PairCounts at h
  omega

private theorem mixed_count (r c X : Int) (hc : 0 ≤ c)
    (hl : r-1 ≤ X) (hu : X ≤ r+c) (hm : X%3 = (r+c)%3) :
    ∃ x : Int, 0 ≤ x ∧ x ≤ c ∧ 3*x = 2*c+X-r ∧ 3*x ≥ 2*c-1 := by
  let x := (2*c+X-r)/3
  have e : 3*x=2*c+X-r := by dsimp [x]; omega
  exact ⟨x, by omega, by omega,e,by omega⟩

private theorem min_same_mod (a b d : Int) (h1 : a%3=b%3) (h2 : b%3=d%3) :
    (min a (min b d))%3=a%3 := by
  rcases Int.le_total a (min b d) with h | h
  · rw [Int.min_eq_left h]
  · rw [Int.min_eq_right h]
    rcases Int.le_total b d with h' | h'
    · rw [Int.min_eq_left h', ← h1]
    · rw [Int.min_eq_right h', ← h2, ← h1]

private theorem min_lower (r u v w : Int) (h1 : r ≤ u) (h2 : r ≤ v) (h3 : r ≤ w) :
    r ≤ min u (min v w) :=
  Int.le_min.mpr ⟨h1, Int.le_min.mpr ⟨h2,h3⟩⟩

/-- Equal-or-mixed residue pairs: every compatible target histogram admits
    a balanced pool decomposition, with an explicit maximal mixed count. -/
theorem balanced_pairs (a b d c0 c1 c2 : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hd : 0 ≤ d)
    (hc0 : 0 ≤ c0) (hc1 : 0 ≤ c1) (hc2 : 0 ≤ c2)
    (hab : a ≤ b+1 ∧ b ≤ a+1) (had : a ≤ d+1 ∧ d ≤ a+1)
    (hbd : b ≤ d+1 ∧ d ≤ b+1)
    (htotal : a+b+d = 2*(c0+c1+c2))
    (hmod : (d+2*b-c1-2*c2)%3=0) :
    ∃ x0 x1 x2 : Int,
      PairCounts a b d c0 c1 c2 x0 x1 x2 ∧
      x0+x1+x2 = min (a+c0) (min (b+c1) (d+c2)) ∧
      3*x0 ≥ 2*c0-1 ∧ 3*x1 ≥ 2*c1-1 ∧ 3*x2 ≥ 2*c2-1 ∧
      ∀ y0 y1 y2 : Int, PairCounts a b d c0 c1 c2 y0 y1 y2 →
        y0+y1+y2 ≤ x0+x1+x2 := by
  have h12 : (b+c1)%3 = (d+c2)%3 := by omega
  have h01 : (a+c0)%3 = (b+c1)%3 := by omega
  let X := min (a+c0) (min (b+c1) (d+c2))
  have hX0 : X ≤ a+c0 := Int.min_le_left _ _
  have hX1 : X ≤ b+c1 := Int.le_trans (Int.min_le_right _ _) (Int.min_le_left _ _)
  have hX2 : X ≤ d+c2 := Int.le_trans (Int.min_le_right _ _) (Int.min_le_right _ _)
  have hX0l : a-1 ≤ X := min_lower _ _ _ _ (by omega) (by omega) (by omega)
  have hX1l : b-1 ≤ X := min_lower _ _ _ _ (by omega) (by omega) (by omega)
  have hX2l : d-1 ≤ X := min_lower _ _ _ _ (by omega) (by omega) (by omega)
  have hXm : X%3 = (a+c0)%3 := min_same_mod _ _ _ h01 h12
  obtain ⟨x0,h0,hu0,e0,hq0⟩ := mixed_count a c0 X hc0 hX0l hX0 hXm
  obtain ⟨x1,h1,hu1,e1,hq1⟩ := mixed_count b c1 X hc1 hX1l hX1 (hXm.trans h01)
  obtain ⟨x2,h2,hu2,e2,hq2⟩ := mixed_count d c2 X hc2 hX2l hX2 ((hXm.trans h01).trans h12)
  -- Abstract the minimum before the remaining linear arithmetic.
  generalize hXdef : min (a+c0) (min (b+c1) (d+c2)) = M at *
  have hs : x0+x1+x2=M := by omega
  refine ⟨x0,x1,x2,?_,hs,hq0,hq1,hq2,?_⟩
  · unfold PairCounts; omega
  · intro y0 y1 y2 hy
    unfold PairCounts at hy
    have H0 : y0+y1+y2 ≤ a+c0 := by omega
    have H1 : y0+y1+y2 ≤ b+c1 := by omega
    have H2 : y0+y1+y2 ≤ d+c2 := by omega
    rw [hs, ← hXdef]
    exact min_lower _ _ _ _ H0 H1 H2

private theorem min_quota (c x e : Int) (he : 0 ≤ e ∧ e ≤ c)
    (hq : 3*x ≥ 2*c-1) : 3 * min x e ≥ 2*e-1 := by omega
private theorem min_quota_no_loss (c x e : Int) (he : 0 ≤ e ∧ e ≤ c)
    (hq : 3*x ≥ 2*c) : 3 * min x e ≥ 2*e := by omega

/-- Hall's inequality for matching high-degree vertices to distinct mixed
    edges with one quota per residue class. No graph theory is hidden in
    this arithmetic lemma: e_i count available incident edges of each class,
    and 2 sum e_i >= 3 k is the degree double count. -/
theorem quota_hall (k c0 c1 c2 x0 x1 x2 e0 e1 e2 : Int)
    (hk : 0 ≤ k)
    (he : 0 ≤ e0 ∧ e0 ≤ c0 ∧ 0 ≤ e1 ∧ e1 ≤ c1 ∧ 0 ≤ e2 ∧ e2 ≤ c2)
    (hx : 0 ≤ x0 ∧ 0 ≤ x1 ∧ 0 ≤ x2)
    (hq : 3*x0 ≥ 2*c0-1 ∧ 3*x1 ≥ 2*c1-1 ∧ 3*x2 ≥ 2*c2-1)
    (hgood : 3*x0 ≥ 2*c0 ∨ 3*x1 ≥ 2*c1 ∨ 3*x2 ≥ 2*c2)
    (hdeg : 2*(e0+e1+e2) ≥ 3*k) :
    min x0 e0 + min x1 e1 + min x2 e2 ≥ k := by
  obtain ⟨he0,he0',he1,he1',he2,he2'⟩ := he
  obtain ⟨hq0,hq1,hq2⟩ := hq
  have H0 := min_quota c0 x0 e0 ⟨he0,he0'⟩ hq0
  have H1 := min_quota c1 x1 e1 ⟨he1,he1'⟩ hq1
  have H2 := min_quota c2 x2 e2 ⟨he2,he2'⟩ hq2
  rcases hgood with h0 | h1 | h2
  · have H := min_quota_no_loss c0 x0 e0 ⟨he0,he0'⟩ h0
    omega
  · have H := min_quota_no_loss c1 x1 e1 ⟨he1,he1'⟩ h1
    omega
  · have H := min_quota_no_loss c2 x2 e2 ⟨he2,he2'⟩ h2
    omega

/-- At least one quota incurs no one-third rounding loss, since X is at
    least the least pool count. -/
theorem one_quota_no_loss {a b d c0 c1 c2 x0 x1 x2 : Int}
    (hc : 0 ≤ c0 ∧ 0 ≤ c1 ∧ 0 ≤ c2)
    (h : PairCounts a b d c0 c1 c2 x0 x1 x2)
    (hX : x0+x1+x2 = min (a+c0) (min (b+c1) (d+c2))) :
    3*x0 ≥ 2*c0 ∨ 3*x1 ≥ 2*c1 ∨ 3*x2 ≥ 2*c2 := by
  unfold PairCounts at h
  have hXmin : min a (min b d) ≤ min (a+c0) (min (b+c1) (d+c2)) := by
    apply min_lower
    · have h := Int.min_le_left a (min b d); omega
    · have h := Int.le_trans (Int.min_le_right a (min b d)) (Int.min_le_left b d); omega
    · have h := Int.le_trans (Int.min_le_right a (min b d)) (Int.min_le_right b d); omega
  rw [← hX] at hXmin
  rcases Int.le_total a (min b d) with h0|h0
  · rw [Int.min_eq_left h0] at hXmin; omega
  · rw [Int.min_eq_right h0] at hXmin
    rcases Int.le_total b d with h1|h1
    · rw [Int.min_eq_left h1] at hXmin; omega
    · rw [Int.min_eq_right h1] at hXmin; omega

end ResiduePairs145

#print axioms ResiduePairs145.pairCounts_necessary
#print axioms ResiduePairs145.balanced_pairs
#print axioms ResiduePairs145.quota_hall
#print axioms ResiduePairs145.one_quota_no_loss
