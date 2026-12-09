import Std

namespace GeodesicRoundingAgent72

-- A directed weighted walk pays the weight of each departure vertex.
inductive Walk (adj : Nat → Nat → Prop) (w : Nat → Nat) : Nat → Nat → Nat → Prop where
  | nil (u) : Walk adj w u u 0
  | snoc {u v z d} : Walk adj w u v d → adj v z → Walk adj w u z (d + w v)

theorem Walk.append {adj w u v z d e} (a : Walk adj w u v d)
    (b : Walk adj w v z e) : Walk adj w u z (d+e) := by
  induction b with
  | nil => simpa using a
  | snoc b h ih => simpa [Nat.add_assoc] using Walk.snoc ih h

theorem Walk.reverse {adj w u v d} (symm : ∀ {a b}, adj a b → adj b a)
    (a : Walk adj w u v d) : ∃ e, Walk adj w v u e ∧ e + w u = d + w v := by
  induction a with
  | nil => exact ⟨0, Walk.nil _, by omega⟩
  | @snoc v z d a hz ih =>
    obtain ⟨e, he, eq⟩ := ih
    have step : Walk adj w z v (w z) := by
      simpa using Walk.snoc (Walk.nil z) (symm hz)
    exact ⟨w z+e, step.append he, by omega⟩

-- Monotone path, coordinates equal to prefix departure sums.  Indices 0..k.
structure PathData (adj : Nat → Nat → Prop) (w : Nat → Nat) (k : Nat) where
  p : Nat → Nat
  x : Nat → Nat
  inc : ∀ i, i < k → p i < p (i+1)
  edge : ∀ i, i < k → adj (p i) (p (i+1))
  coord : ∀ i, i < k → x (i+1) = x i + w (p i)
  positive : ∀ i, 0 < w (p i)

namespace PathData

variable {adj : Nat → Nat → Prop} {w : Nat → Nat} {k : Nat}
variable (P : PathData adj w k)

theorem xMono (a b : Nat) (hab : a ≤ b) (hb : b ≤ k) : P.x a ≤ P.x b := by
  induction b generalizing a with
  | zero =>
    have he : a = 0 := by omega
    subst a
    exact Nat.le_refl _
  | succ b ih =>
    by_cases h : a = b+1
    · subst a; exact Nat.le_refl _
    · have h1 := ih a (by omega) (by omega)
      have h2 := P.coord b (by omega)
      omega

theorem pMono (a b : Nat) (hab : a ≤ b) (hb : b ≤ k) : P.p a ≤ P.p b := by
  induction b generalizing a with
  | zero =>
    have he : a = 0 := by omega
    subst a
    exact Nat.le_refl _
  | succ b ih =>
    by_cases h : a = b+1
    · subst a; exact Nat.le_refl _
    · have h1 := ih a (by omega) (by omega)
      have h2 := P.inc b (by omega)
      omega

theorem forward (a b : Nat) (hab : a ≤ b) (hb : b ≤ k) :
    ∃ d, Walk adj w (P.p a) (P.p b) d ∧ P.x a + d = P.x b := by
  induction b generalizing a with
  | zero =>
    have he : a = 0 := by omega
    subst a
    exact ⟨0, Walk.nil _, by omega⟩
  | succ b ih =>
    by_cases h : a = b+1
    · subst a; exact ⟨0, Walk.nil _, by omega⟩
    · obtain ⟨d, hd, he⟩ := ih a (by omega) (by omega)
      have h2 := P.coord b (by omega)
      exact ⟨d+w (P.p b), Walk.snoc hd (P.edge b (by omega)), by omega⟩

-- A subpath of an endpoint-geodesic is itself a departure-geodesic.
theorem subpathGeodesic (endGeo : ∀ d, Walk adj w (P.p 0) (P.p k) d → P.x k ≤ P.x 0+d)
    (a b : Nat) (hab : a ≤ b) (hb : b ≤ k) {d : Nat}
    (h : Walk adj w (P.p a) (P.p b) d) : P.x b ≤ P.x a+d := by
  obtain ⟨e, he, hxe⟩ := P.forward 0 a (by omega) (by omega)
  obtain ⟨f, hf, hxf⟩ := P.forward b k hb (by omega)
  have he' := endGeo (e+d+f) ((he.append h).append hf)
  omega

-- For any radius-r ball containing the endpoints, its path-coordinate span
-- costs at most 2r plus the left endpoint's weight minus the center's weight.
theorem ballSpan (symm : ∀ {a b}, adj a b → adj b a)
    (endGeo : ∀ d, Walk adj w (P.p 0) (P.p k) d → P.x k ≤ P.x 0+d)
    (a b c r d e : Nat) (hab : a ≤ b) (hb : b ≤ k)
    (left : Walk adj w c (P.p a) d) (right : Walk adj w c (P.p b) e)
    (hd : d ≤ r) (he : e ≤ r) :
    P.x b + w c ≤ P.x a + 2*r + w (P.p a) := by
  obtain ⟨f, hf, hrev⟩ := Walk.reverse symm left
  have hgeo := P.subpathGeodesic endGeo a b hab hb (hf.append right)
  omega

-- The two inequalities express membership in a gap-covering interval.
def good (c i r : Nat) : Prop := P.x (c+1) ≤ P.x i+r ∧ P.x i ≤ P.x c+r

-- Proper interval order: an edge spans all vertices between its endpoints,
-- each of which is adjacent to both endpoints unless equal to that endpoint.
theorem coverGap (symm : ∀ {a b}, adj a b → adj b a)
    (umbrella : ∀ {a b c}, a < b → b < c → adj a c → adj a b ∧ adj b c)
    (c i r v : Nat) (hc1 : 1 ≤ c) (hc2 : c < k) (hi1 : 1 ≤ i) (hi2 : i ≤ k)
    (hg : P.good c i r) (hv1 : P.p (i-1) ≤ v) (hv2 : v ≤ P.p i) :
    ∃ d ≤ r, Walk adj w (P.p c) v d := by
  have hidx : i-1+1 = i := by omega
  have hedge0 := P.edge (i-1) (by omega)
  have hedge : adj (P.p (i-1)) (P.p i) := by rwa [hidx] at hedge0
  have hcoord0 := P.coord (i-1) (by omega)
  have hcoord : P.x i = P.x (i-1) + w (P.p (i-1)) := by rwa [hidx] at hcoord0
  by_cases hci : c < i
  · obtain ⟨d, hd, hxd⟩ := P.forward c (i-1) (by omega) (by omega)
    have hb : d+w (P.p (i-1)) ≤ r := by unfold good at hg; omega
    by_cases he : v = P.p (i-1)
    · subst v; exact ⟨d, by omega, hd⟩
    · have ha : adj (P.p (i-1)) v := by
        by_cases he2 : v = P.p i
        · simpa [he2] using hedge
        · exact (umbrella (by omega) (by omega) hedge).1
      exact ⟨d+w (P.p (i-1)), hb, Walk.snoc hd ha⟩
  · obtain ⟨d, hd, hxd⟩ := P.forward i c (by omega) (by omega)
    obtain ⟨e, he, hrev⟩ := Walk.reverse symm hd
    have hc := P.coord c hc2
    have hb : e+w (P.p i) ≤ r := by unfold good at hg; omega
    by_cases hev : v = P.p i
    · subst v; exact ⟨e, by omega, he⟩
    · have ha : adj (P.p i) v := by
        apply symm
        by_cases he2 : v = P.p (i-1)
        · simpa [he2] using hedge
        · exact (umbrella (by omega) (by omega) hedge).2
      exact ⟨e+w (P.p i), hb, Walk.snoc he ha⟩

-- Every vertex between endpoints lies in one consecutive path gap.
theorem existsGap (v b : Nat) (hb1 : 1 ≤ b) (hb2 : b ≤ k)
    (hv1 : P.p 0 ≤ v) (hv2 : v ≤ P.p b) :
    ∃ i, 1 ≤ i ∧ i ≤ b ∧ P.p (i-1) ≤ v ∧ v ≤ P.p i := by
  induction b with
  | zero => omega
  | succ b ih =>
    by_cases h : 1 ≤ b ∧ v ≤ P.p b
    · obtain ⟨i, hi1, hi2, hi3, hi4⟩ := ih h.1 (by omega) h.2
      exact ⟨i, hi1, by omega, hi3, hi4⟩
    · have hlow : P.p b ≤ v := by
        by_cases hb : b = 0
        · simpa [hb] using hv1
        · omega
      exact ⟨b+1, by omega, by omega, by simpa using hlow, hv2⟩

end PathData

-- Finite extrema, no nonconstructive numerical assumptions.
theorem greatest_bounded (Q : Nat → Prop) (n : Nat)
    (h : ∃ i, i < n ∧ Q i) : ∃ c, c < n ∧ Q c ∧ ∀ j, j < n → Q j → j ≤ c := by
  classical
  induction n with
  | zero => obtain ⟨i, hi, _⟩ := h; omega
  | succ n ih =>
    by_cases hn : Q n
    · exact ⟨n, by omega, hn, fun j hj _ => by omega⟩
    · have hex : ∃ i, i < n ∧ Q i := by
        obtain ⟨i, hi, hq⟩ := h
        have hi' : i ≠ n := by intro h'; subst i; contradiction
        exact ⟨i, by omega, hq⟩
      obtain ⟨c, hc, hq, hmax⟩ := ih hex
      refine ⟨c, by omega, hq, ?_⟩
      intro j hj hjq
      have hj' : j ≠ n := by intro h'; subst j; contradiction
      exact hmax j (by omega) hjq

theorem least_bounded (Q : Nat → Prop) (n : Nat)
    (h : ∃ i, i < n ∧ Q i) : ∃ c, c < n ∧ Q c ∧ ∀ j, j < c → ¬ Q j := by
  classical
  induction n with
  | zero => obtain ⟨i, hi, _⟩ := h; omega
  | succ n ih =>
    by_cases hn : ∃ i, i < n ∧ Q i
    · obtain ⟨c, hc, hq, hmin⟩ := ih hn
      exact ⟨c, by omega, hq, hmin⟩
    · have hqn : Q n := by
        obtain ⟨i, hi, hq⟩ := h
        by_cases h' : i = n
        · simpa [h'] using hq
        · exact False.elim (hn ⟨i, by omega, hq⟩)
      exact ⟨n, by omega, hqn, fun j hj hq => hn ⟨j,hj,hq⟩⟩

-- A full greedy step over the literal coordinates.  If it does not cover
-- the suffix, the next uncovered gap advances by at least 2r-A+2.
theorem greedyStep {adj w k} (P : PathData adj w k) (M A i r : Nat)
    (hk : 2 ≤ k) (hi1 : 1 ≤ i) (hi2 : i ≤ k) (hr : M ≤ r)
    (hw : ∀ j, 1 ≤ j → j < k → w (P.p j) ≤ M)
    (hA : ∀ j, 1 ≤ j → j+1 < k → w (P.p j)+w (P.p (j+1)) ≤ A) :
    ∃ c, 1 ≤ c ∧ c < k ∧
      ((∀ j, i ≤ j → j ≤ k → P.good c j r) ∨
        ∃ q, i < q ∧ q ≤ k ∧ P.x q + A ≥ P.x i + 2*r+2 ∧
          ∀ j, i ≤ j → j < q → P.good c j r) := by
  classical
  let Q : Nat → Prop := fun c => 1 ≤ c ∧ P.x (c+1) ≤ P.x i+r
  have hex : ∃ c, c < k ∧ Q c := by
    by_cases h : i < k
    · have hc := P.coord i h
      have hwi := hw i hi1 h
      exact ⟨i, h, hi1, by omega⟩
    · have hki : i = k := by omega
      have hprev : k-1+1 = k := by omega
      exact ⟨k-1, by omega, by omega, by simp [hprev,hki]⟩
  obtain ⟨c, hck, ⟨hc1,hleft⟩, hmax⟩ := greatest_bounded Q k hex
  have hright : P.x i ≤ P.x c+r := by
    by_cases h : i < k
    · have hwi := hw i hi1 h
      have hc := P.coord i h
      have hic : i ≤ c := hmax i h ⟨hi1,by omega⟩
      have hm := P.xMono i c hic (by omega)
      omega
    · have hki : i = k := by omega
      have hprev : k-1+1 = k := by omega
      have hprevq : Q (k-1) := ⟨by omega, by simp [hprev,hki]⟩
      have hc' : c = k-1 := by have := hmax (k-1) (by omega) hprevq; omega
      have hc := P.coord c hck
      have hwc := hw c hc1 hck
      have hci : c+1 = i := by omega
      rw [hci] at hc
      omega
  refine ⟨c,hc1,hck,?_⟩
  by_cases h : ∃ q, q < k+1 ∧ i ≤ q ∧ P.x c+r < P.x q
  · right
    obtain ⟨q,hqk,⟨hqi,hq⟩,hmin⟩ := least_bounded (fun q => i ≤ q ∧ P.x c+r < P.x q) (k+1) h
    have hqgt : i < q := by
      by_cases heq : i = q
      · rw [← heq] at hq; omega
      · omega
    have hcnext : c+1 < k := by
      apply Classical.byContradiction
      intro hn
      have hc' : c+1 = k := by omega
      have hc0 := P.coord c hck
      have hwc := hw c hc1 hck
      have hmono := P.xMono q k (by omega) (by omega)
      rw [hc'] at hc0
      omega
    have hnot : ¬ Q (c+1) := by intro hq; have := hmax (c+1) hcnext hq; omega
    have hstrict : P.x i+r < P.x (c+1+1) := by
      apply Classical.byContradiction
      intro hn
      exact hnot ⟨by omega, by omega⟩
    have hcoord1 := P.coord c hck
    have hcoord2 := P.coord (c+1) hcnext
    have hsum := hA c hc1 hcnext
    refine ⟨q,hqgt,by omega,by omega,?_⟩
    intro j hji hjq
    have hmon := P.xMono i j hji (by omega)
    have hjr : P.x j ≤ P.x c+r := by
      apply Classical.byContradiction
      intro hn
      exact hmin j hjq ⟨hji,by omega⟩
    exact ⟨by omega,hjr⟩
  · left
    intro j hji hjk
    have hmon := P.xMono i j hji hjk
    have hjr : P.x j ≤ P.x c+r := by
      apply Classical.byContradiction
      intro hn
      exact h ⟨j,by omega,hji,by omega⟩
    exact ⟨by omega,hjr⟩

-- List of radius slots, each at least M.  Progress is expressed without
-- truncated subtraction by comparing the sum of (2r+2) with A times count.
def mass (rs : List Nat) : Nat := (rs.map (fun r => 2*r+2)).sum

def Covered {adj w k} (P : PathData adj w k) (rs : List Nat) (cs : List Nat) (i : Nat) : Prop :=
  cs.length = rs.length ∧ (∀ c ∈ cs, 1 ≤ c ∧ c < k) ∧
    ∀ j, i ≤ j → j ≤ k → ∃ z, z < rs.length ∧ P.good (cs[z]?.getD 0) j (rs[z]?.getD 0)

-- A radius sequence whose total guaranteed progress is strictly larger than
-- the remaining gap span covers the entire suffix by the greedy steps.
theorem greedyCover {adj w k} (P : PathData adj w k) (M A : Nat)
    (hk : 2 ≤ k) (hMA : A ≤ 2*M)
    (hw : ∀ j, 1 ≤ j → j < k → w (P.p j) ≤ M)
    (hA : ∀ j, 1 ≤ j → j+1 < k → w (P.p j)+w (P.p (j+1)) ≤ A)
    (rs : List Nat) (hr : ∀ r ∈ rs, M ≤ r) (i : Nat) (hi1 : 1 ≤ i) (hi2 : i ≤ k)
    (hmass : P.x k + A*rs.length < P.x i+mass rs) :
    ∃ cs, Covered P rs cs i := by
  induction rs generalizing i with
  | nil =>
    have hm := P.xMono i k hi2 (by omega)
    simp [mass] at hmass
    omega
  | cons r rs ih =>
    have hrr : M ≤ r := hr r (by simp)
    have hrrest : ∀ s ∈ rs, M ≤ s := fun s hs => hr s (by simp [hs])
    obtain ⟨c,hc1,hck,hstep⟩ := greedyStep P M A i r hk hi1 hi2 hrr hw hA
    rcases hstep with hdone | ⟨q,hqi,hqk,hprog,hcovered⟩
    · let cs := c :: List.replicate rs.length c
      refine ⟨cs, ?_, ?_, ?_⟩
      · simp [cs]
      · intro t ht
        simp [cs] at ht
        rcases ht with ht | ⟨_,ht⟩ <;> subst t <;> exact ⟨hc1,hck⟩
      · intro j hji hjk
        exact ⟨0,by simp,by simpa [cs] using hdone j hji hjk⟩
    · have hm : P.x k + A*rs.length < P.x q+mass rs := by
        simp [mass,List.sum_cons,Nat.mul_succ] at hmass ⊢
        -- mass of tail stays folded as a common arithmetic atom.
        omega
      obtain ⟨cs,hlen,hcs,hcov⟩ := ih hrrest q (by omega) hqk hm
      refine ⟨c::cs,by simp [hlen],?_,?_⟩
      · intro t ht
        simp only [List.mem_cons] at ht
        rcases ht with rfl | ht
        · exact ⟨hc1,hck⟩
        · exact hcs t ht
      · intro j hji hjk
        by_cases hjq : j < q
        · exact ⟨0,by simp,by simpa using hcovered j hji hjq⟩
        · obtain ⟨z,hz,hgood⟩ := hcov j (by omega) hjk
          exact ⟨z+1,by simp; omega,by simpa using hgood⟩

#print axioms Walk.reverse
#print axioms PathData.subpathGeodesic
#print axioms PathData.ballSpan
#print axioms PathData.coverGap
#print axioms PathData.existsGap
#print axioms greedyStep
#print axioms greedyCover

-- A restricted partition of consecutive geodesic vertices p_l..p_k.
-- Each block's two endpoints really lie in a directed weighted radius ball.
def BallPair {adj w k} (P : PathData adj w k) (l u r : Nat) : Prop :=
  ∃ c d e, Walk adj w c (P.p l) d ∧ Walk adj w c (P.p u) e ∧ d ≤ r ∧ e ≤ r

inductive Blocks {adj w k} (P : PathData adj w k) : Nat → List Nat → Prop where
  | last {l r} : 1 ≤ l → l ≤ k → BallPair P l k r → Blocks P l [r]
  | next {l u r rs} : 1 ≤ l → l ≤ u → u < k → BallPair P l u r →
      Blocks P (u+1) rs → Blocks P l (r::rs)

def firstCharge {adj w k} (P : PathData adj w k) (m l : Nat) : Nat :=
  if l = k then m else w (P.p l)

-- Sharp adjacent-pair accounting; terminal singleton contributes only m.
theorem blockBound {adj w k} (P : PathData adj w k) (m M A E : Nat)
    (symm : ∀ {a b}, adj a b → adj b a)
    (endGeo : ∀ d, Walk adj w (P.p 0) (P.p k) d → P.x k ≤ P.x 0+d)
    (hmin : ∀ v, m ≤ w v) (hw : ∀ j, 1 ≤ j → j < k → w (P.p j) ≤ M)
    (hA : ∀ j, 1 ≤ j → j+1 < k → w (P.p j)+w (P.p (j+1)) ≤ A)
    (hMm : M+m ≤ A) (hAE : A = m+E)
    {l rs} (h : Blocks P l rs) :
    P.x k+A ≤ P.x l+2*rs.sum+E*rs.length+firstCharge P m l := by
  induction h with
  | @last l r hl1 hlk hball =>
    by_cases h : l = k
    · subst l
      simp [firstCharge, hAE]
      omega
    · obtain ⟨c,d,e,hd,he,hdr,her⟩ := hball
      have hs := P.ballSpan symm endGeo l k c r d e hlk (by omega) hd he hdr her
      have hm := hmin c
      simp [firstCharge,h]
      omega
  | @next l u r rs hl1 hlu huk hball ht ih =>
    obtain ⟨c,d,e,hd,he,hdr,her⟩ := hball
    have hs := P.ballSpan symm endGeo l u c r d e hlu (by omega) hd he hdr her
    have hm := hmin c
    have hcoord := P.coord u huk
    have hlne : l ≠ k := by omega
    have hpair : w (P.p u)+firstCharge P m (u+1) ≤ A := by
      by_cases heq : u+1 = k
      · have hwu := hw u (by omega) huk
        simp [firstCharge,heq]
        omega
      · have ha := hA u (by omega) (by omega)
        simpa [firstCharge,heq] using ha
    simp [firstCharge,hlne,Nat.mul_succ] at ⊢
    omega

-- Finite rational flow decompositions represented with a common denominator.
-- Nonempty restricted blocks have nonnegative integer radius demands.
structure Row {adj w k} (P : PathData adj w k) where
  rs : List Nat
  mult : Nat
  valid : Blocks P 1 rs

def den {adj w k} {P : PathData adj w k} : List (Row P) → Nat
  | [] => 0
  | q::qs => q.mult+den qs

def radiusMass {adj w k} {P : PathData adj w k} : List (Row P) → Nat
  | [] => 0
  | q::qs => q.mult*q.rs.sum+radiusMass qs

def countMass {adj w k} {P : PathData adj w k} : List (Row P) → Nat
  | [] => 0
  | q::qs => q.mult*q.rs.length+countMass qs

theorem rationalLower {adj w k} (P : PathData adj w k) (m M A E : Nat)
    (hk : 2 ≤ k) (symm : ∀ {a b}, adj a b → adj b a)
    (endGeo : ∀ d, Walk adj w (P.p 0) (P.p k) d → P.x k ≤ P.x 0+d)
    (hmin : ∀ v, m ≤ w v) (hw : ∀ j, 1 ≤ j → j < k → w (P.p j) ≤ M)
    (hA : ∀ j, 1 ≤ j → j+1 < k → w (P.p j)+w (P.p (j+1)) ≤ A)
    (hMm : M+m ≤ A) (hAE : A = m+E) (rows : List (Row P)) :
    den rows*(P.x k+A) ≤ den rows*(P.x 1+w (P.p 1))+2*radiusMass rows+E*countMass rows := by
  induction rows with
  | nil => simp [den,radiusMass,countMass]
  | cons q qs ih =>
    have hb := blockBound P m M A E symm endGeo hmin hw hA hMm hAE q.valid
    have hne : 1 ≠ k := by omega
    simp [firstCharge,hne] at hb
    have hm : q.mult*(P.x k+A) ≤ q.mult*(P.x 1+w (P.p 1))+2*(q.mult*q.rs.sum)+E*(q.mult*q.rs.length) := by
      calc
        _ ≤ q.mult*(P.x 1+2*q.rs.sum+E*q.rs.length+w (P.p 1)) := Nat.mul_le_mul_left q.mult hb
        _ = _ := by
          simp only [Nat.mul_add]
          ac_rfl
    simp only [den,radiusMass,countMass,Nat.add_mul,Nat.mul_add] at ⊢
    simp only [Nat.mul_add] at hm ih
    omega

-- Suffix-load layer cake; no real arithmetic or floating point.
def load (t : Nat) : List Nat → Nat
  | [] => 0
  | r::rs => (if t ≤ r then 1 else 0)+load t rs

def sumTo (B : Nat) (f : Nat → Nat) : Nat :=
  match B with
  | 0 => 0
  | b+1 => sumTo b f+f (b+1)

theorem sumTo_add (B : Nat) (f g : Nat → Nat) :
    sumTo B (fun t => f t+g t) = sumTo B f+sumTo B g := by
  induction B with
  | zero => rfl
  | succ b ih => simp only [sumTo,ih]; omega

theorem sumTo_mul (B a : Nat) (f : Nat → Nat) :
    sumTo B (fun t => a*f t) = a*sumTo B f := by
  induction B with
  | zero => simp [sumTo]
  | succ b ih => simp [sumTo,ih,Nat.mul_add]

theorem sumTo_zero (B : Nat) : sumTo B (fun _ => 0) = 0 := by
  induction B with
  | zero => rfl
  | succ b ih => simp [sumTo,ih]

theorem sumTo_le (B : Nat) (f g : Nat → Nat)
    (h : ∀ t, 1 ≤ t → t ≤ B → f t ≤ g t) : sumTo B f ≤ sumTo B g := by
  induction B with
  | zero => exact Nat.le_refl _
  | succ b ih =>
    have h1 := ih (fun t ht1 ht2 => h t ht1 (by omega))
    have h2 := h (b+1) (by omega) (by omega)
    simp only [sumTo]
    omega

theorem sumTo_indicator (B r : Nat) : sumTo B (fun t => if t ≤ r then 1 else 0) = min B r := by
  induction B with
  | zero => simp [sumTo]
  | succ b ih =>
    simp only [sumTo,ih]
    by_cases h : b+1 ≤ r
    · have h' : b ≤ r := by omega
      simp [h,Nat.min_eq_left h,Nat.min_eq_left h']
    · have h' : r ≤ b := by omega
      simp [h,Nat.min_eq_right h',Nat.min_eq_right (by omega : r ≤ b+1)]

theorem layerCake (B : Nat) (rs : List Nat) (h : ∀ r ∈ rs, r ≤ B) :
    sumTo B (fun t => load t rs) = rs.sum := by
  induction rs with
  | nil => simp [load,sumTo_zero]
  | cons r rs ih =>
    have h1 := h r (by simp)
    have ht : ∀ s ∈ rs, s ≤ B := fun s hs => h s (by simp [hs])
    simp only [load,List.sum_cons]
    rw [sumTo_add,sumTo_indicator,Nat.min_eq_right h1,ih ht]

theorem load_zero (rs : List Nat) : load 0 rs = rs.length := by
  induction rs with
  | nil => rfl
  | cons r rs ih => simp [load,ih,Nat.add_comm]

theorem load_append (t : Nat) (rs ss : List Nat) : load t (rs++ss) = load t rs+load t ss := by
  induction rs with
  | nil => simp [load]
  | cons r rs ih => simp [load,ih,Nat.add_assoc]

theorem load_range (t B : Nat) : load t (List.range B) = B-t := by
  induction B with
  | zero => simp [load]
  | succ b ih =>
    rw [List.range_succ,load_append,ih]
    simp only [load,Nat.add_zero]
    split <;> omega

def weightedLoad {adj w k} {P : PathData adj w k} (t : Nat) : List (Row P) → Nat
  | [] => 0
  | q::qs => q.mult*load t q.rs+weightedLoad t qs

theorem weightedLoad_zero {adj w k} {P : PathData adj w k} (rows : List (Row P)) :
    weightedLoad 0 rows = countMass rows := by
  induction rows with
  | nil => rfl
  | cons q qs ih => simp [weightedLoad,countMass,load_zero,ih]

theorem weightedLayerCake {adj w k} {P : PathData adj w k} (B : Nat) (rows : List (Row P))
    (h : ∀ q ∈ rows, ∀ r ∈ q.rs, r ≤ B) :
    sumTo B (fun t => weightedLoad t rows) = radiusMass rows := by
  induction rows with
  | nil => simp [weightedLoad,radiusMass,sumTo_zero]
  | cons q qs ih =>
    have hq : ∀ r ∈ q.rs, r ≤ B := h q (by simp)
    have hqs : ∀ p ∈ qs, ∀ r ∈ p.rs, r ≤ B := fun p hp => h p (by simp [hp])
    simp only [weightedLoad,radiusMass]
    rw [sumTo_add,sumTo_mul,layerCake B q.rs hq,ih hqs]

-- Exact fractional suffix capacities for distinct available radii 0..B-1.
theorem momentBound {adj w k} {P : PathData adj w k} (B : Nat) (rows : List (Row P))
    (h : ∀ q ∈ rows, ∀ r ∈ q.rs, r < B)
    (cap : ∀ t, t ≤ B → weightedLoad t rows ≤ den rows*(B-t)) :
    countMass rows ≤ den rows*B ∧ radiusMass rows ≤ den rows*(List.range B).sum := by
  constructor
  · have hc := cap 0 (by omega)
    simpa [weightedLoad_zero] using hc
  · have h1 : ∀ q ∈ rows, ∀ r ∈ q.rs, r ≤ B := fun q hq r hr => by have := h q hq r hr; omega
    have h2 := weightedLayerCake B rows h1
    have h3 : ∀ r ∈ List.range B, r ≤ B := fun r hr => by simp at hr; omega
    have h4 := layerCake B (List.range B) h3
    have hc := sumTo_le B (fun t => weightedLoad t rows) (fun t => den rows*load t (List.range B))
      (fun t _ ht => by rw [load_range]; exact cap t ht)
    rw [sumTo_mul,h2,h4] at hc
    exact hc

def shifted (B C : Nat) : List Nat := (List.range B).map (fun r => r+C)

theorem mass_shifted (B C : Nat) :
    mass (shifted B C) = 2*(List.range B).sum+(2*C+2)*B := by
  have aux (rs : List Nat) : mass (rs.map (fun r => r+C)) = 2*rs.sum+(2*C+2)*rs.length := by
    induction rs with
    | nil => simp [mass]
    | cons r rs ih =>
      simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.mul_succ]
      change 2*(r+C)+2+mass (rs.map (fun r => r+C)) = _
      rw [ih]
      omega
  simpa [shifted] using aux (List.range B)

-- The exact LP-to-cover theorem.  LP decomposition is supplied as finite
-- rational rows; each row's blocks have actual walk witnesses, and every
-- suffix capacity is assumed (not just a total-moment bound).
theorem roundedCover {adj w k} (P : PathData adj w k) (m M A E B C : Nat)
    (hk : 2 ≤ k) (symm : ∀ {a b}, adj a b → adj b a)
    (endGeo : ∀ d, Walk adj w (P.p 0) (P.p k) d → P.x k ≤ P.x 0+d)
    (hmin : ∀ v, m ≤ w v) (hm : 0 < m)
    (hw : ∀ j, 1 ≤ j → j < k → w (P.p j) ≤ M)
    (hA : ∀ j, 1 ≤ j → j+1 < k → w (P.p j)+w (P.p (j+1)) ≤ A)
    (hMm : M+m ≤ A) (hAE : A = m+E) (hMA : A ≤ 2*M)
    (hMC : M ≤ C) (hCE : E+A ≤ 2*C+2)
    (rows : List (Row P)) (hden : 0 < den rows)
    (h : ∀ q ∈ rows, ∀ r ∈ q.rs, r < B)
    (cap : ∀ t, t ≤ B → weightedLoad t rows ≤ den rows*(B-t)) :
    ∃ cs, Covered P (shifted B C) cs 1 := by
  have hlo := rationalLower P m M A E hk symm endGeo hmin hw hA hMm hAE rows
  obtain ⟨hcnt,hrad⟩ := momentBound B rows h cap
  have hcnt' := Nat.mul_le_mul_left E hcnt
  have hrad' := Nat.mul_le_mul_left 2 hrad
  have hmul : den rows*(P.x k+A) ≤ den rows*(P.x 1+w (P.p 1)+2*(List.range B).sum+E*B) := by
    have he : E*(den rows*B) = den rows*(E*B) := by ac_rfl
    have hr : 2*(den rows*(List.range B).sum) = den rows*(2*(List.range B).sum) := by ac_rfl
    rw [he] at hcnt'
    rw [hr] at hrad'
    calc
      _ ≤ den rows*(P.x 1+w (P.p 1))+2*radiusMass rows+E*countMass rows := hlo
      _ ≤ den rows*(P.x 1+w (P.p 1))+den rows*(2*(List.range B).sum)+den rows*(E*B) := by omega
      _ = _ := by simp only [Nat.mul_add]
  have hlo' := Nat.le_of_mul_le_mul_left hmul hden
  have hw1 := hw 1 (by omega) (by omega)
  have hm' : P.x k+A*(shifted B C).length < P.x 1+mass (shifted B C) := by
    rw [mass_shifted]
    simp [shifted]
    have hmul' := Nat.mul_le_mul_right B hCE
    rw [Nat.add_mul E A B] at hmul'
    omega
  apply greedyCover P M A hk hMA hw hA (shifted B C) ?_ 1 (by omega) (by omega) hm'
  intro r hr
  simp [shifted] at hr
  obtain ⟨a,ha,he⟩ := hr
  omega

-- For the stated integer choice C=max(M,A-floor((m+2)/2)), all
-- arithmetic conditions hold and C≤2M−1.
theorem chosenSlack (m M A E : Nat) (hm : 0 < m) (hMm : M+m ≤ A)
    (hMA : A ≤ 2*M) (hAE : A=m+E) :
    let C := max M (A-(m+2)/2)
    M ≤ C ∧ E+A ≤ 2*C+2 ∧ C ≤ 2*M-1 := by
  dsimp
  omega

-- Attach actual graph walk coverage to the exact shifted radius slots.
theorem literalRoundedCover {adj w k} (P : PathData adj w k) (m M A E B C : Nat)
    (hk : 2 ≤ k) (symm : ∀ {a b}, adj a b → adj b a)
    (umbrella : ∀ {a b c}, a < b → b < c → adj a c → adj a b ∧ adj b c)
    (endGeo : ∀ d, Walk adj w (P.p 0) (P.p k) d → P.x k ≤ P.x 0+d)
    (hmin : ∀ v, m ≤ w v) (hm : 0 < m)
    (hw : ∀ j, 1 ≤ j → j < k → w (P.p j) ≤ M)
    (hA : ∀ j, 1 ≤ j → j+1 < k → w (P.p j)+w (P.p (j+1)) ≤ A)
    (hMm : M+m ≤ A) (hAE : A = m+E) (hMA : A ≤ 2*M)
    (hMC : M ≤ C) (hCE : E+A ≤ 2*C+2)
    (rows : List (Row P)) (hden : 0 < den rows)
    (h : ∀ q ∈ rows, ∀ r ∈ q.rs, r < B)
    (cap : ∀ t, t ≤ B → weightedLoad t rows ≤ den rows*(B-t)) :
    ∃ cs : List Nat, cs.length=B ∧ (∀ c ∈ cs, 1≤c ∧ c<k) ∧
      ∀ v, P.p 0 ≤ v → v ≤ P.p k →
        ∃ z, z<B ∧ ∃ d ≤ C+z, Walk adj w (P.p (cs[z]?.getD 0)) v d := by
  obtain ⟨cs,hlen,hcs,hcover⟩ := roundedCover P m M A E B C hk symm endGeo hmin hm hw hA hMm hAE hMA hMC hCE rows hden h cap
  have hl : (shifted B C).length=B := by simp [shifted]
  refine ⟨cs,by omega,hcs,?_⟩
  intro v hv1 hv2
  obtain ⟨i,hi1,hi2,hvi1,hvi2⟩ := P.existsGap v k (by omega) (by omega) hv1 hv2
  obtain ⟨z,hz,hg⟩ := hcover i hi1 hi2
  have hz' : z<B := by omega
  have hrc : (shifted B C)[z]?.getD 0 = C+z := by
    simp [shifted,List.getElem?_range,hz',Nat.add_comm]
  rw [hrc] at hg
  have hcc : cs[z]?.getD 0 ∈ cs := by
    have hzcs : z < cs.length := by omega
    simp [List.getElem?_eq_getElem hzcs]
  obtain ⟨hc1,hc2⟩ := hcs _ hcc
  obtain ⟨d,hd,hwalk⟩ := P.coverGap symm umbrella (cs[z]?.getD 0) i (C+z) v hc1 hc2 hi1 hi2 hg hvi1 hvi2
  exact ⟨z,hz',d,hd,hwalk⟩

#print axioms blockBound
#print axioms rationalLower
#print axioms momentBound
#print axioms roundedCover
#print axioms chosenSlack
#print axioms literalRoundedCover

-- Arbitrary multiset of available radius slots, with exactly its suffix
-- capacities.  This includes common-divisor rescaling and multi-source rounds.
theorem profileMomentBound {adj w k} {P : PathData adj w k} (R : Nat) (slots : List Nat)
    (rows : List (Row P)) (hs : ∀ r ∈ slots, r ≤ R)
    (h : ∀ q ∈ rows, ∀ r ∈ q.rs, r ≤ R)
    (cap : ∀ t, t ≤ R → weightedLoad t rows ≤ den rows*load t slots) :
    countMass rows ≤ den rows*slots.length ∧ radiusMass rows ≤ den rows*slots.sum := by
  constructor
  · have hc := cap 0 (by omega)
    simpa [weightedLoad_zero,load_zero] using hc
  · have h2 := weightedLayerCake R rows h
    have h4 := layerCake R slots hs
    have hc := sumTo_le R (fun t => weightedLoad t rows) (fun t => den rows*load t slots)
      (fun t _ ht => cap t ht)
    rw [sumTo_mul,h2,h4] at hc
    exact hc

theorem profileMass (slots : List Nat) (C : Nat) :
    mass (slots.map (fun r => r+C)) = 2*slots.sum+(2*C+2)*slots.length := by
  induction slots with
  | nil => simp [mass]
  | cons r rs ih =>
    simp only [List.map_cons,List.sum_cons,List.length_cons,Nat.mul_succ]
    change 2*(r+C)+2+mass (rs.map (fun r => r+C)) = _
    rw [ih]
    omega

-- All slots, including equal-valued numerical slots, remain indexed separately.
theorem roundedProfile {adj w k} (P : PathData adj w k) (m M A E R C : Nat)
    (hk : 2 ≤ k) (symm : ∀ {a b}, adj a b → adj b a)
    (endGeo : ∀ d, Walk adj w (P.p 0) (P.p k) d → P.x k ≤ P.x 0+d)
    (hmin : ∀ v, m ≤ w v) (hm : 0 < m)
    (hw : ∀ j, 1 ≤ j → j < k → w (P.p j) ≤ M)
    (hA : ∀ j, 1 ≤ j → j+1 < k → w (P.p j)+w (P.p (j+1)) ≤ A)
    (hMm : M+m ≤ A) (hAE : A = m+E) (hMA : A ≤ 2*M)
    (hMC : M ≤ C) (hCE : E+A ≤ 2*C+2)
    (slots : List Nat) (rows : List (Row P)) (hden : 0 < den rows)
    (hs : ∀ r ∈ slots, r ≤ R) (h : ∀ q ∈ rows, ∀ r ∈ q.rs, r ≤ R)
    (cap : ∀ t, t ≤ R → weightedLoad t rows ≤ den rows*load t slots) :
    ∃ cs, Covered P (slots.map (fun r => r+C)) cs 1 := by
  have hlo := rationalLower P m M A E hk symm endGeo hmin hw hA hMm hAE rows
  obtain ⟨hcnt,hrad⟩ := profileMomentBound R slots rows hs h cap
  have hcnt' := Nat.mul_le_mul_left E hcnt
  have hrad' := Nat.mul_le_mul_left 2 hrad
  have hmul : den rows*(P.x k+A) ≤ den rows*(P.x 1+w (P.p 1)+2*slots.sum+E*slots.length) := by
    have he : E*(den rows*slots.length) = den rows*(E*slots.length) := by ac_rfl
    have hr : 2*(den rows*slots.sum) = den rows*(2*slots.sum) := by ac_rfl
    rw [he] at hcnt'
    rw [hr] at hrad'
    calc
      _ ≤ den rows*(P.x 1+w (P.p 1))+2*radiusMass rows+E*countMass rows := hlo
      _ ≤ den rows*(P.x 1+w (P.p 1))+den rows*(2*slots.sum)+den rows*(E*slots.length) := by omega
      _ = _ := by simp only [Nat.mul_add]
  have hlo' := Nat.le_of_mul_le_mul_left hmul hden
  have hw1 := hw 1 (by omega) (by omega)
  have hm' : P.x k+A*(slots.map (fun r => r+C)).length < P.x 1+mass (slots.map (fun r => r+C)) := by
    rw [profileMass]
    simp only [List.length_map]
    have hmul' := Nat.mul_le_mul_right slots.length hCE
    rw [Nat.add_mul E A slots.length] at hmul'
    omega
  apply greedyCover P M A hk hMA hw hA (slots.map (fun r => r+C)) ?_ 1 (by omega) (by omega) hm'
  intro r hr
  simp at hr
  obtain ⟨a,ha,he⟩ := hr
  omega

theorem literalProfile {adj w k} (P : PathData adj w k) (m M A E R C : Nat)
    (hk : 2 ≤ k) (symm : ∀ {a b}, adj a b → adj b a)
    (umbrella : ∀ {a b c}, a < b → b < c → adj a c → adj a b ∧ adj b c)
    (endGeo : ∀ d, Walk adj w (P.p 0) (P.p k) d → P.x k ≤ P.x 0+d)
    (hmin : ∀ v, m ≤ w v) (hm : 0 < m)
    (hw : ∀ j, 1 ≤ j → j < k → w (P.p j) ≤ M)
    (hA : ∀ j, 1 ≤ j → j+1 < k → w (P.p j)+w (P.p (j+1)) ≤ A)
    (hMm : M+m ≤ A) (hAE : A = m+E) (hMA : A ≤ 2*M)
    (hMC : M ≤ C) (hCE : E+A ≤ 2*C+2)
    (slots : List Nat) (rows : List (Row P)) (hden : 0 < den rows)
    (hs : ∀ r ∈ slots, r ≤ R) (h : ∀ q ∈ rows, ∀ r ∈ q.rs, r ≤ R)
    (cap : ∀ t, t ≤ R → weightedLoad t rows ≤ den rows*load t slots) :
    ∃ cs : List Nat, cs.length=slots.length ∧ (∀ c ∈ cs, 1≤c ∧ c<k) ∧
      ∀ v, P.p 0 ≤ v → v ≤ P.p k →
        ∃ z, z<slots.length ∧ ∃ d ≤ slots[z]?.getD 0+C, Walk adj w (P.p (cs[z]?.getD 0)) v d := by
  obtain ⟨cs,hlen,hcs,hcover⟩ := roundedProfile P m M A E R C hk symm endGeo hmin hm hw hA hMm hAE hMA hMC hCE slots rows hden hs h cap
  have hl : (slots.map (fun r => r+C)).length=slots.length := by simp
  refine ⟨cs,by omega,hcs,?_⟩
  intro v hv1 hv2
  obtain ⟨i,hi1,hi2,hvi1,hvi2⟩ := P.existsGap v k (by omega) (by omega) hv1 hv2
  obtain ⟨z,hz,hg⟩ := hcover i hi1 hi2
  have hz' : z<slots.length := by omega
  have hrc : (slots.map (fun r => r+C))[z]?.getD 0 = slots[z]?.getD 0+C := by
    simp [List.getElem?_eq_getElem hz']
  rw [hrc] at hg
  have hcc : cs[z]?.getD 0 ∈ cs := by
    have hzcs : z < cs.length := by omega
    simp [List.getElem?_eq_getElem hzcs]
  obtain ⟨hc1,hc2⟩ := hcs _ hcc
  obtain ⟨d,hd,hwalk⟩ := P.coverGap symm umbrella (cs[z]?.getD 0) i (slots[z]?.getD 0+C) v hc1 hc2 hi1 hi2 hg hvi1 hvi2
  exact ⟨z,hz',d,hd,hwalk⟩

#print axioms profileMomentBound
#print axioms roundedProfile
#print axioms literalProfile

end GeodesicRoundingAgent72
