import Std

namespace SlowGapRectangle128

def InBlock (start width : Nat) (x : Nat) : Prop :=
  start ≤ x ∧ x < start + width

/-- The finite pigeonhole step: fewer forbidden entries than integer positions. -/
theorem freshInBlock (s w : Nat) (bad : List Nat) (h : bad.length < w) :
    ∃ x, InBlock s w x ∧ x ∉ bad := by
  classical
  by_cases hex : ∃ x, InBlock s w x ∧ x ∉ bad
  · exact hex
  · exfalso
    have hsub : List.range' s w ⊆ bad := by
      intro x hx
      obtain ⟨i, hi, he⟩ := List.mem_range'.mp hx
      have hx' : InBlock s w x := by
        unfold InBlock
        simp at he
        omega
      by_cases hm : x ∈ bad
      · exact hm
      · exact False.elim (hex ⟨x, hx', hm⟩)
    have hlen := (List.nodup_range' (s := s) (n := w) 1).length_le_of_subset hsub
    rw [List.length_range'] at hlen
    omega

/-- A history assigns a valid block representative to every earlier index. -/
def History (start width : Nat → Nat) (n : Nat) :=
  {x : Nat → Nat // ∀ i, i < n → InBlock (start i) (width i) (x i)}

variable (start width : Nat → Nat) (unary : Nat → Nat → Prop)
  (pairOK : Nat → Nat → Nat → Prop)

/-- A finite extension hypothesis, with the constraints imposed at the later stage. -/
def Extendible : Prop := ∀ n (h : History start width n),
  ∃ x, InBlock (start n) (width n) x ∧ unary n x ∧
    ∀ i, i < n → pairOK n (h.val i) x

noncomputable def histories (he : Extendible start width unary pairOK) :
    (n : Nat) → History start width n
  | 0 => ⟨fun _ => 0, by omega⟩
  | n + 1 =>
    let prev := histories he n
    let chosen := Classical.choose (he n prev)
    ⟨fun i => if i = n then chosen else prev.val i, by
      intro i hi
      by_cases hh : i = n
      · subst i
        simpa [chosen] using (Classical.choose_spec (he n prev)).1
      · simp only [ite_eq_right hh]
        exact prev.property i (by omega)⟩

noncomputable def representatives (he : Extendible start width unary pairOK) (i : Nat) : Nat :=
  (histories start width unary pairOK he (i + 1)).val i

variable {start width unary pairOK}

theorem histories_step_old (he : Extendible start width unary pairOK) (i n : Nat)
    (hi : i < n) :
    (histories start width unary pairOK he (n + 1)).val i =
      (histories start width unary pairOK he n).val i := by
  simp [histories, Nat.ne_of_lt hi]

theorem histories_stable (he : Extendible start width unary pairOK) (i n : Nat)
    (hi : i < n) :
    (histories start width unary pairOK he n).val i =
      representatives start width unary pairOK he i := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : i = n
    · subst i
      rfl
    · rw [histories_step_old he i n (by omega)]
      exact ih (by omega)

/-- Coherent infinite greedy selection, not just independently satisfiable finite prefixes. -/
theorem infiniteGreedy (he : Extendible start width unary pairOK) :
    ∃ x : Nat → Nat,
      (∀ i, InBlock (start i) (width i) (x i) ∧ unary i (x i)) ∧
      (∀ i j, i < j → pairOK j (x i) (x j)) := by
  let x := representatives start width unary pairOK he
  refine ⟨x, ?_, ?_⟩
  · intro i
    have hs := Classical.choose_spec (he i (histories start width unary pairOK he i))
    have hval : x i = Classical.choose (he i (histories start width unary pairOK he i)) := by
      simp [x, representatives, histories]
    rw [hval]
    exact ⟨hs.1, hs.2.1⟩
  · intro i j hij
    have hs := Classical.choose_spec (he j (histories start width unary pairOK he j))
    have hval : x j = Classical.choose (he j (histories start width unary pairOK he j)) := by
      simp [x, representatives, histories]
    rw [hval]
    have hold : (histories start width unary pairOK he j).val i = x i :=
      histories_stable he i j hij
    exact hold ▸ hs.2.2 i hij

/-- The valuation obstruction uses only complete additivity on positive inputs. -/
theorem valuationCorner (v : Nat → Nat) (a b x y x0 y0 : Nat)
    (hadd : ∀ u w, 0 < u → 0 < w → v (u * w) = v u + v w)
    (hx : 0 < x) (hy : 0 < y) (hx0 : 0 < x0) (hy0 : 0 < y0)
    (hzx : v x0 = 0) (hzy : v y0 = 0)
    (h1 : a ≤ v (x * y0)) (h2 : a ≤ v (x0 * y))
    (h3 : v (x * y) ≤ b) (hsep : b < a + a) : False := by
  rw [hadd x y0 hx hy0, hzy] at h1
  rw [hadd x0 y hx0 hy, hzx] at h2
  rw [hadd x y hx hy] at h3
  omega

/-- Unbounded positive integer sets cannot form a full product rectangle under
realizable positive-input valuation hypotheses. Unlike additivity on all Nat,
these hypotheses allow nonzero prime valuations. -/
theorem noProductRectangle
    (A B C : Nat → Prop) (Q : Nat → Nat → Nat) (lo hi cutoff : Nat → Nat)
    (hadd : ∀ j b c, 0 < b → 0 < c → Q j (b * c) = Q j b + Q j c)
    (hsep : ∀ j, hi j < lo j + lo j)
    (ha : ∀ j n, A n → cutoff j ≤ n → lo j ≤ Q j n ∧ Q j n ≤ hi j)
    (hB : ∀ K, ∃ b, B b ∧ K ≤ b)
    (hC : ∀ K, ∃ c, C c ∧ K ≤ c)
    (hzero : ∀ b c, 0 < b → 0 < c → ∃ j, Q j b = 0 ∧ Q j c = 0)
    (hprod : ∀ b c, B b → C c → A (b * c)) : False := by
  obtain ⟨b0, hb0, hb0pos⟩ := hB 1
  obtain ⟨c0, hc0, hc0pos⟩ := hC 1
  obtain ⟨j, hzb, hzc⟩ := hzero b0 c0 (by omega) (by omega)
  obtain ⟨b, hb, hbge⟩ := hB (max 1 (cutoff j))
  obtain ⟨c, hc, hcge⟩ := hC (max 1 (cutoff j))
  have bn : cutoff j ≤ b := Nat.le_trans (Nat.le_max_right _ _) hbge
  have cn : cutoff j ≤ c := Nat.le_trans (Nat.le_max_right _ _) hcge
  have bp : 0 < b := by omega
  have cp : 0 < c := by omega
  have h1 : b ≤ b * c0 := Nat.le_mul_of_pos_right b (by omega)
  have h2 : c ≤ b0 * c := Nat.le_mul_of_pos_left c (by omega)
  have h3 : b ≤ b * c := Nat.le_mul_of_pos_right b cp
  exact valuationCorner (Q j) (lo j) (hi j) b c b0 c0 (hadd j)
    bp cp (by omega) (by omega) hzb hzc
    (ha j (b * c0) (hprod b c0 hb hc0) (Nat.le_trans bn h1)).1
    (ha j (b0 * c) (hprod b0 c hb0 hc) (Nat.le_trans cn h2)).1
    (ha j (b * c) (hprod b c hb hc) (Nat.le_trans bn h3)).2 (hsep j)

/-- The extension from a valuation-window set to a thin exceptional set.
The map F and its two positive factors are abstract; the hypotheses are exactly
the eventual row/column growth, anchor avoidance, and thinness used analytically.
No product rectangle can occur in A ∪ E. -/
theorem noThinRectangle
    (A E B C : Nat → Prop) (F : Nat → Nat → Nat)
    (L R : Nat → Nat) (Q : Nat → Nat → Nat) (lo hi cutoff : Nat → Nat)
    (hL : ∀ b, B b → 0 < L b) (hR : ∀ c, C c → 0 < R c)
    (hadd : ∀ j b c, 0 < b → 0 < c → Q j (b * c) = Q j b + Q j c)
    (hsep : ∀ j, hi j < lo j + lo j)
    (ha : ∀ j b c, B b → C c → A (F b c) → cutoff j ≤ F b c →
       lo j ≤ Q j (L b * R c) ∧ Q j (L b * R c) ≤ hi j)
    (hB : ∀ K, ∃ b, B b ∧ K ≤ b)
    (hC : ∀ K, ∃ c, C c ∧ K ≤ c)
    (hzero : ∀ b0 b1 c0 c1, B b0 → B b1 → C c0 → C c1 →
      ∃ j, Q j (L b0) = 0 ∧ Q j (L b1) = 0 ∧
        Q j (R c0) = 0 ∧ Q j (R c1) = 0)
    (hrow : ∀ j c0 c1, C c0 → C c1 → c0 < c1 →
      ∃ K, ∀ b, B b → K ≤ b →
        cutoff j ≤ F b c0 ∧ cutoff j ≤ F b c1 ∧ ¬(E (F b c0) ∧ E (F b c1)))
    (hcol : ∀ j b0 b1, B b0 → B b1 → b0 < b1 →
      ∃ K, ∀ c, C c → K ≤ c →
        cutoff j ≤ F b0 c ∧ cutoff j ≤ F b1 c ∧ ¬(E (F b0 c) ∧ E (F b1 c)))
    (hlarge : ∀ j, ∃ K, ∀ b c, B b → C c → K ≤ b → K ≤ c → cutoff j ≤ F b c)
    (hrect : ∀ b c, B b → C c → A (F b c) ∨ E (F b c)) : False := by
  obtain ⟨b0,hb0,_⟩ := hB 1
  obtain ⟨b1,hb1,hbb⟩ := hB (b0+1)
  obtain ⟨c0,hc0,_⟩ := hC 1
  obtain ⟨c1,hc1,hcc⟩ := hC (c0+1)
  obtain ⟨j,hzb0,hzb1,hzc0,hzc1⟩ := hzero b0 b1 c0 c1 hb0 hb1 hc0 hc1
  obtain ⟨Kb,hKb⟩ := hrow j c0 c1 hc0 hc1 (by omega)
  obtain ⟨Kc,hKc⟩ := hcol j b0 b1 hb0 hb1 (by omega)
  obtain ⟨Kl,hKl⟩ := hlarge j
  have lowerB : ∀ b, B b → Kb ≤ b → lo j ≤ Q j (L b) := by
    intro b hb hge
    obtain ⟨hc0ge,hc1ge,hnot⟩ := hKb b hb hge
    rcases hrect b c0 hb hc0 with hA | hE
    · have h := (ha j b c0 hb hc0 hA hc0ge).1
      rw [hadd j (L b) (R c0) (hL b hb) (hR c0 hc0), hzc0] at h
      omega
    · rcases hrect b c1 hb hc1 with hA | hE1
      · have h := (ha j b c1 hb hc1 hA hc1ge).1
        rw [hadd j (L b) (R c1) (hL b hb) (hR c1 hc1), hzc1] at h
        omega
      · exact False.elim (hnot ⟨hE,hE1⟩)
  have lowerC : ∀ c, C c → Kc ≤ c → lo j ≤ Q j (R c) := by
    intro c hc hge
    obtain ⟨hb0ge,hb1ge,hnot⟩ := hKc c hc hge
    rcases hrect b0 c hb0 hc with hA | hE
    · have h := (ha j b0 c hb0 hc hA hb0ge).1
      rw [hadd j (L b0) (R c) (hL b0 hb0) (hR c hc), hzb0] at h
      omega
    · rcases hrect b1 c hb1 hc with hA | hE1
      · have h := (ha j b1 c hb1 hc hA hb1ge).1
        rw [hadd j (L b1) (R c) (hL b1 hb1) (hR c hc), hzb1] at h
        omega
      · exact False.elim (hnot ⟨hE,hE1⟩)
  let K := max Kb (max Kc Kl)
  have htail : ∀ b c, B b → C c → K ≤ b → K ≤ c → E (F b c) := by
    intro b c hb hc hbg hcg
    have hb' : Kb ≤ b := Nat.le_trans (Nat.le_max_left _ _) hbg
    have hc' : Kc ≤ c := Nat.le_trans (Nat.le_trans (Nat.le_max_left _ _) (Nat.le_max_right _ _)) hcg
    have hlb : Kl ≤ b := Nat.le_trans (Nat.le_trans (Nat.le_max_right _ _) (Nat.le_max_right _ _)) hbg
    have hlc : Kl ≤ c := Nat.le_trans (Nat.le_trans (Nat.le_max_right _ _) (Nat.le_max_right _ _)) hcg
    rcases hrect b c hb hc with hA | hE
    · have hu := (ha j b c hb hc hA (hKl b c hb hc hlb hlc)).2
      rw [hadd j (L b) (R c) (hL b hb) (hR c hc)] at hu
      have hbv := lowerB b hb hb'
      have hcv := lowerC c hc hc'
      have hs := hsep j
      omega
    · exact hE
  obtain ⟨b,hb,hbg⟩ := hB K
  obtain ⟨b',hb',hb'g⟩ := hB (b+1)
  obtain ⟨K',hK'⟩ := hcol j b b' hb hb' (by omega)
  obtain ⟨c,hc,hcg⟩ := hC (max K K')
  have h1 : K ≤ c := Nat.le_trans (Nat.le_max_left _ _) hcg
  have h2 : K' ≤ c := Nat.le_trans (Nat.le_max_right _ _) hcg
  exact (hK' c hc h2).2.2 ⟨htail b c hb hc hbg h1, htail b' c hb' hc (by omega) h1⟩

/-- Every point of a block sees a representative either in that block or the next. -/
theorem forwardGap (s w v n x y f : Nat)
    (hn : InBlock s w n) (hx : InBlock s w x)
    (hy : InBlock (s + w) v y) (hw : w + v ≤ f) :
    ∃ z, (z = x ∨ z = y) ∧ n ≤ z ∧ z ≤ n + f := by
  unfold InBlock at hn hx hy
  by_cases h : n ≤ x
  · exact ⟨x, Or.inl rfl, h, by omega⟩
  · exact ⟨y, Or.inr rfl, by omega, by omega⟩

#print axioms freshInBlock
#print axioms infiniteGreedy
#print axioms valuationCorner
#print axioms noProductRectangle
#print axioms noThinRectangle
#print axioms forwardGap

end SlowGapRectangle128
