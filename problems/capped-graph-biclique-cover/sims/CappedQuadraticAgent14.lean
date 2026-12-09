import Std

/-! Core proof of A14's quadratic-logarithmic capped graph biclique cover.
    Indices are natural numbers, all dyadic intervals half-open. No Mathlib. -/
namespace CappedQuadraticAgent14

def Capped (E : Nat → Nat → Prop) : Prop :=
  ∀ i r t j, i < r → r < t → t < j → E i t → E r j → E i j

-- Valid cross-edge extrema (all vertices are in [a,b)).
def FirstRight (E : Nat → Nat → Prop) (m b i f : Nat) : Prop :=
  m ≤ f ∧ f < b ∧ E i f ∧ ∀ t, m ≤ t → t < b → E i t → f ≤ t

def LastLeft (E : Nat → Nat → Prop) (a m j r : Nat) : Prop :=
  a ≤ r ∧ r < m ∧ E r j ∧ ∀ t, a ≤ t → t < m → E t j → t ≤ r

-- The internal reaches use strict crossing, hence the minus/plus one.
def LeftReach (E : Nat → Nat → Prop) (m i ell : Nat) : Prop :=
  i ≤ ell ∧ ell < m ∧ (ell = i ∨ (ell+1 < m ∧ E i (ell+1))) ∧
  ∀ t, i < t → t < m → E i t → t ≤ ell+1

def RightReach (E : Nat → Nat → Prop) (m j p : Nat) : Prop :=
  m ≤ p ∧ p ≤ j ∧ (p = j ∨ ∃ t, m ≤ t ∧ t+1 = p ∧ E t j) ∧
  ∀ t, m ≤ t → t < j → E t j → p ≤ t+1

theorem cross_iff (E : Nat → Nat → Prop) (cap : Capped E)
    {a m b i j f r : Nat} (hi : a ≤ i ∧ i < m) (hj : m ≤ j ∧ j < b)
    (hf : FirstRight E m b i f) (hr : LastLeft E a m j r) :
    E i j ↔ i ≤ r ∧ f ≤ j := by
  rcases hf with ⟨hmf,hfb,hif,hmin⟩
  rcases hr with ⟨har,hrm,hrj,hmax⟩
  constructor
  · intro h
    exact ⟨hmax i hi.1 hi.2 h, hmin j hj.1 hj.2 h⟩
  · rintro ⟨hir,hfj⟩
    by_cases hir' : i = r
    · simpa [hir'] using hrj
    by_cases hfj' : f = j
    · simpa [hfj'] using hif
    exact cap i r f j (by omega) (by omega) (by omega) hif hrj

theorem force_left (E : Nat → Nat → Prop) (cap : Capped E)
    {m i j r ell : Nat} (hj : m ≤ j) (hrj : E r j)
    (hl : LeftReach E m i ell) (hir : i ≤ r) (hre : r ≤ ell) : E i j := by
  by_cases h : i = r
  · simpa [h] using hrj
  rcases hl.2.2.1 with h' | ⟨htm,hit⟩
  · omega
  · exact cap i r (ell+1) j (by omega) (by omega) (by omega) hit hrj

theorem force_right (E : Nat → Nat → Prop) (cap : Capped E)
    {m i j f p : Nat} (hi : i < m) (hif : E i f)
    (hp : RightReach E m j p) (hpf : p ≤ f) (hfj : f ≤ j) : E i j := by
  by_cases h : f = j
  · simpa [h] using hif
  rcases hp.2.2.1 with h' | ⟨t,htm,htp,htj⟩
  · omega
  · exact cap i t f j (by omega) (by omega) (by omega) hif htj

structure DNode where
  start : Nat
  childHeight : Nat
  deriving DecidableEq

def DNode.mid (B : DNode) : Nat := B.start + 2^B.childHeight

def DNode.stop (B : DNode) : Nat := B.start + 2^(B.childHeight+1)

def DNode.left (B : DNode) (i : Nat) : Prop := B.start ≤ i ∧ i < B.mid

def DNode.right (B : DNode) (i : Nat) : Prop := B.mid ≤ i ∧ i < B.stop

def DNode.inside (a h : Nat) (B : DNode) : Prop :=
  a ≤ B.start ∧ B.stop ≤ a+2^h ∧ B.childHeight+1 ≤ h ∧
  ∃ q, B.start = a+q*2^(B.childHeight+1)

theorem mid_stop (B : DNode) : B.stop = B.mid + 2^B.childHeight := by
  simp [DNode.stop,DNode.mid,Nat.pow_succ,Nat.mul_two,Nat.add_assoc]

theorem split_order {B : DNode} {x y : Nat} (hx : B.left x) (hy : B.right y) : x < y :=
  Nat.lt_of_lt_of_le hx.2 hy.1

-- Existence of the separating node for two distinct points in a dyadic tree.
theorem dyadic_split (h a x y : Nat) (hax : a ≤ x) (hxy : x < y) (hy : y < a+2^h) :
    ∃ B : DNode, B.inside a h ∧ B.left x ∧ B.right y := by
  induction h generalizing a with
  | zero => simp at hy; omega
  | succ h ih =>
    have hp : 2^(h+1) = 2^h+2^h := by rw [Nat.pow_succ,Nat.mul_two]
    let c := a+2^h
    by_cases hxc : x < c
    · by_cases hyc : y < c
      · obtain ⟨B,hB,hBx,hBy⟩ := ih a hax (by simpa [c] using hyc)
        have hheight := hB.2.2.1
        refine ⟨B,⟨hB.1,?_,by omega,hB.2.2.2⟩,hBx,hBy⟩
        have hstop := hB.2.1
        omega
      · refine ⟨⟨a,h⟩,⟨by simp,by simp [DNode.stop],by simp,⟨0,by simp⟩⟩,?_,?_⟩
        · exact ⟨hax,hxc⟩
        · exact ⟨by change c ≤ y; omega,hy⟩
    · have hcx : c ≤ x := by omega
      have hy' : y < c+2^h := by dsimp [c]; omega
      obtain ⟨B,hB,hBx,hBy⟩ := ih c hcx hy'
      obtain ⟨hcs,hstop,hheight,q,hq⟩ := hB
      have hexp : h - (B.childHeight+1) + (B.childHeight+1) = h := by omega
      have hfactor : 2^h = 2^(h-(B.childHeight+1)) * 2^(B.childHeight+1) := by
        rw [← Nat.pow_add,hexp]
      refine ⟨B,⟨by dsimp [c] at hcs; omega,?_,by omega,?__⟩,hBx,hBy⟩
      · dsimp [c] at hstop
        omega
      · refine ⟨2^(h-(B.childHeight+1))+q,?_⟩
        rw [hq,Nat.add_mul,← hfactor]
        simp [c,Nat.add_assoc]

-- Alignment ensures a point lies in at most one node of any fixed height.
theorem dyadic_unique_height {a h : Nat} {B C : DNode} {x : Nat}
    (hB : B.inside a h) (hC : C.inside a h)
    (hxB : B.start ≤ x ∧ x < B.stop) (hxC : C.start ≤ x ∧ x < C.stop)
    (he : B.childHeight = C.childHeight) : B = C := by
  rcases B with ⟨u,k⟩; rcases C with ⟨v,l⟩
  simp only at he
  subst l
  rcases hB.2.2.2 with ⟨q,hq⟩
  rcases hC.2.2.2 with ⟨r,hr⟩
  simp [DNode.stop] at hxB hxC
  simp only at hq hr
  have hqr : q = r := by
    by_cases hn : q = r
    · exact hn
    rcases Nat.lt_or_gt_of_ne hn with hlt | hgt
    · have hh := Nat.mul_le_mul_right (2^(k+1)) (show q+1 ≤ r by omega)
      rw [Nat.add_mul,Nat.one_mul] at hh
      omega
    · have hh := Nat.mul_le_mul_right (2^(k+1)) (show r+1 ≤ q by omega)
      rw [Nat.add_mul,Nat.one_mul] at hh
      omega
  subst r
  have : u = v := by omega
  exact congrArg (fun z => DNode.mk z k) this

-- Exact residual rectangle: all four comparisons are separable into row/col
-- predicates. The filters are intentionally NOT tests on both endpoints;
-- this is a cover (overlap allowed), as in the original problem.
def ResidualRow (E : Nat → Nat → Prop) (a m b : Nat) (f ell : Nat → Nat)
    (B C : DNode) (i : Nat) : Prop :=
  a ≤ i ∧ i < m ∧ FirstRight E m b i (f i) ∧
  B.left i ∧ C.left (f i) ∧ ell i + 1 < B.stop

def ResidualCol (E : Nat → Nat → Prop) (a m b : Nat) (r p : Nat → Nat)
    (B C : DNode) (j : Nat) : Prop :=
  m ≤ j ∧ j < b ∧ LastLeft E a m j (r j) ∧
  B.right (r j) ∧ C.right j ∧ C.start < p j

theorem residual_sound (E : Nat → Nat → Prop) (cap : Capped E)
    {a m b i j : Nat} {f ell r p : Nat → Nat} {B C : DNode}
    (hi : ResidualRow E a m b f ell B C i)
    (hj : ResidualCol E a m b r p B C j) : i < j ∧ E i j := by
  rcases hi with ⟨hai,him,hf,hib,hfc,_⟩
  rcases hj with ⟨hmj,hjb,hr,hrb,hjc,_⟩
  refine ⟨by omega, (cross_iff E cap ⟨hai,him⟩ ⟨hmj,hjb⟩ hf hr).mpr ?_⟩
  exact ⟨Nat.le_of_lt (split_order hib hrb),Nat.le_of_lt (split_order hfc hjc)⟩

-- Every edge at a binary cut is forced left, forced right, or occurs in
-- a residual rectangle whose two nodes are genuinely inside their halves.
theorem cross_cover_complete (E : Nat → Nat → Prop) (cap : Capped E)
    {a h i j : Nat} {f ell r p : Nat → Nat}
    (hi : a ≤ i ∧ i < a+2^h) (hj : a+2^h ≤ j ∧ j < a+2^h+2^h)
    (hf : FirstRight E (a+2^h) (a+2^h+2^h) i (f i))
    (hr : LastLeft E a (a+2^h) j (r j))
    (hl : LeftReach E (a+2^h) i (ell i))
    (hp : RightReach E (a+2^h) j (p j)) (he : E i j) :
    (i ≤ r j ∧ r j ≤ ell i) ∨ (p j ≤ f i ∧ f i ≤ j) ∨
    ∃ B C : DNode, B.inside a h ∧ C.inside (a+2^h) h ∧
      ResidualRow E a (a+2^h) (a+2^h+2^h) f ell B C i ∧
      ResidualCol E a (a+2^h) (a+2^h+2^h) r p B C j := by
  have hd := (cross_iff E cap hi hj hf hr).mp he
  by_cases hl' : r j ≤ ell i
  · exact Or.inl ⟨hd.1,hl'⟩
  by_cases hp' : p j ≤ f i
  · exact Or.inr (Or.inl ⟨hp',hd.2⟩)
  have hir : i < r j := by have := hl.1; omega
  have hfj : f i < j := by have := hp.2.1; omega
  obtain ⟨B,hB,hBi,hBr⟩ := dyadic_split h a i (r j) hi.1 hir hr.2.1
  obtain ⟨C,hC,hCf,hCj⟩ := dyadic_split h (a+2^h) (f i) j hf.1 hfj hj.2
  exact Or.inr (Or.inr ⟨B,C,hB,hC,⟨hi.1,hi.2,hf,hBi,hCf,by have := hBr.2; omega⟩,
     ⟨hj.1,hj.2,hr,hBr,hCj,by have := hCf.1; omega⟩⟩)

-- The logarithmic charge is integer rank, no real-analysis or asymptotic axiom.
theorem rank_band {s u k : Nat} (hs : 0 < s) (hu : 0 < u)
    (hlo : s < 2^k) (hhi : 2^k ≤ 2*u) :
    s.log2 < k ∧ k ≤ u.log2+1 := by
  refine ⟨(Nat.log2_lt (by omega)).2 hlo,?_⟩
  by_cases hn : k ≤ u.log2+1
  · exact hn
  exfalso
  have hku : u.log2 < k-1 := by omega
  have hlt : u < 2^(k-1) := (Nat.log2_lt (by omega)).1 hku
  have hk : k-1+1 = k := by omega
  have he : 2^k = 2^(k-1)*2 := by rw [← Nat.pow_succ]; congr 1; omega
  omega

theorem left_node_charge {a h m i ell u : Nat} {B : DNode}
    (hB : B.inside a h) (hm : a+2^h = m) (hi : B.left i)
    (hel : i ≤ ell) (hfilter : ell+1 < B.stop) (hu : m ≤ i+u) :
    (ell-i+1).log2 < B.childHeight+1 ∧ B.childHeight+1 ≤ u.log2+1 := by
  have hstop := hB.2.1
  have he := mid_stop B
  have hpow : 2^(B.childHeight+1) = 2*2^B.childHeight := by rw [Nat.pow_succ,Nat.mul_comm]
  have hm' := hi.2
  have hs' := hi.1
  unfold DNode.mid at hm'
  unfold DNode.stop at hstop hfilter he
  apply rank_band (by omega) (by omega)
  · omega
  · omega

theorem right_node_charge {a h j p u : Nat} {C : DNode}
    (hC : C.inside a h) (hj : C.right j) (hp : p ≤ j)
    (hfilter : C.start < p) (hu : j+1 ≤ a+u) :
    (j-p+1).log2 < C.childHeight+1 ∧ C.childHeight+1 ≤ u.log2+1 := by
  have hstart := hC.1
  have hpow : 2^(C.childHeight+1) = 2*2^C.childHeight := by rw [Nat.pow_succ,Nat.mul_comm]
  have hm' := hj.1
  have hs' := hj.2
  unfold DNode.mid at hm'
  unfold DNode.stop at hs'
  apply rank_band (by omega) (by omega)
  · omega
  · omega

-- Each cut charge has at most (new rank - old rank + 1) heights; a distinct
-- set of heights fits into a consecutive integer interval of that length.
theorem height_count {old new : Nat} (h : old ≤ new) (l : List Nat)
    (hn : l.Nodup) (hb : ∀ k ∈ l, old < k ∧ k ≤ new+1) :
    l.length ≤ new+1-old := by
  have hsub : l ⊆ List.range' (old+1) (new+1-old) := by
    intro k hk
    have := hb k hk
    rw [List.mem_range'_1]
    omega
  have hr := hn.length_le_of_subset hsub
  simpa using hr

-- Sum the actual per-cut charge using only monotonicity of reach rank.
def costSum (cost : Nat → Nat) : Nat → Nat
  | 0 => 0
  | h+1 => costSum cost h + cost h

theorem telescope_cost (rank cost : Nat → Nat) (H : Nat)
    (mono : ∀ t, rank t ≤ rank (t+1))
    (charge : ∀ t, cost t ≤ H*(rank (t+1)-rank t+1)) (h : Nat) :
    costSum cost h ≤ H*(rank h-rank 0+h) := by
  have rmono : ∀ k, rank 0 ≤ rank k := by
    intro k; induction k with
    | zero => omega
    | succ k ih => exact Nat.le_trans ih (mono k)
  induction h with
  | zero => simp [costSum]
  | succ k ih =>
    have hc := charge k
    have hr := mono k
    have h0 := rmono k
    have he : rank (k+1)-rank 0+(k+1) = (rank k-rank 0+k)+(rank (k+1)-rank k+1) := by omega
    rw [costSum,he,Nat.mul_add]
    omega

theorem quadratic_cost (rank cost : Nat → Nat) (H : Nat)
    (mono : ∀ t, rank t ≤ rank (t+1))
    (charge : ∀ t, cost t ≤ H*(rank (t+1)-rank t+1))
    (hrank : rank H ≤ H) : costSum cost H ≤ 2*H*H := by
  have h := telescope_cost rank cost H mono charge H
  have hr : rank H-rank 0+H ≤ 2*H := by omega
  have hm := Nat.mul_le_mul_left H hr
  calc
    costSum cost H ≤ H*(rank H-rank 0+H) := h
    _ ≤ H*(2*H) := hm
    _ = 2*H*H := by rw [← Nat.mul_assoc,Nat.mul_comm H 2]

#print axioms cross_iff
#print axioms force_left
#print axioms force_right
#print axioms dyadic_split
#print axioms dyadic_unique_height
#print axioms residual_sound
#print axioms cross_cover_complete
#print axioms rank_band
#print axioms left_node_charge
#print axioms right_node_charge
#print axioms height_count
#print axioms telescope_cost
#print axioms quadratic_cost

end CappedQuadraticAgent14
