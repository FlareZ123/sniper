import FrobeniusFiltration62

/-! Finite vertical-first elimination for a dependent two-periodic bicomplex.
There is no spectral sequence library or convergence hypothesis. The
`zigzag` relation is the actual local lift of a column representative,
and `positiveExact` is exactness of these local differentials modulo
vertical boundaries. The theorem reduces bounded cycles to the bottom
column and characterizes exactly which bottom cycles are boundaries. -/
namespace FrobeniusFiltration62
variable {A : Type u} [Ab A]

theorem neg_eq_of_add_eq_zero {x y : A} (h : x + y = 0) : y = -x := by
  calc
    y = 0 + y := (Ab.zeroAdd _).symm
    _ = (-x + x) + y := by rw [Ab.negAdd]
    _ = -x + (x+y) := Ab.assoc _ _ _
    _ = -x := by rw [h, add_zero]

theorem minus_eq_zero_of_eq {x y : A} (h : x = y) : x + -y = 0 := by rw [h, add_neg]

theorem eq_of_minus_eq_zero {x y : A} (h : x + -y = 0) : x = y := by
  have t := neg_eq_of_add_eq_zero h
  have t' := congrArg (fun z : A => -z) t
  simpa only [neg_neg] using t'.symm

theorem cancel_right (a b : A) : (a + b) + -b = a := by
  rw [Ab.assoc, add_neg, add_zero]

section Graded
variable {G : Nat -> Type u} [forall j, Ab (G j)]

 def cut (s : Nat) (c : Cochain G) : Cochain G := fun j => if s <= j then c j else 0
 theorem cut_low (s : Nat) (c : Cochain G) : low s (cut s c) := by
  intro j hj
  exact ite_eq_right (by omega)
 theorem cut_bounded (s : Nat) {c : Cochain G} {L : Nat} (hb : bounded L c) : bounded L (cut s c) := by
  intro j hj
  simp [cut, hb j hj]
 theorem spike_self (j : Nat) (x : G j) : spike j x j = x := by simp [spike]
 theorem spike_other {i j : Nat} (h : i ≠ j) (x : G j) : spike j x i = 0 := dite_eq_right h
 theorem spike_bounded {j L : Nat} (h : j <= L) (x : G j) : bounded L (spike j x) := by
  intro i hi
  exact spike_other (by omega) x
 theorem minus_bounded {c d : Cochain G} {L : Nat} (hc : bounded L c) (hd : bounded L d) :
  bounded L (minus c d) := by
  intro j hj
  simp only [minus, hc j hj, hd j hj, neg_zero, add_zero]
 theorem plus_bounded {c d : Cochain G} {L : Nat} (hc : bounded L c) (hd : bounded L d) :
  bounded L (plus c d) := by
  intro j hj
  simp only [plus, hc j hj, hd j hj, add_zero]
 theorem bounded_mono {c : Cochain G} {m L : Nat} (h : m <= L) (hc : bounded m c) : bounded L c :=
  fun j hj => hc j (by omega)
 theorem lower_bound_of_zero {c : Cochain G} {m : Nat} (hm : 0 < m) (hb : bounded m c)
    (hz : c m = 0) : bounded (m-1) c := by
  intro j hj
  by_cases he : j=m
  · rwa [he]
  · exact hb j (by omega)

namespace Bi
variable (B : Bi G)

 def vBoundary (b : Bool) (j : Nat) (x : G j) : Prop := exists t, B.v (!b) j t = x
 def vExactAt (j : Nat) : Prop := forall b x, B.v b j x = 0 -> B.vBoundary b j x
 def zigzag (b : Bool) (lo hi : Nat) (x : G hi) (y : G lo) : Prop :=
  exists w : Cochain G, low (lo+1) w /\ bounded hi w /\ w hi = x /\
    bounded lo (B.diff b w) /\ B.diff b w lo = y
 def positiveExact (q L : Nat) : Prop :=
  forall m, q <= m -> m <= L -> m % q = 0 -> forall b x y,
    B.zigzag b (m-q) m x y -> B.vBoundary (!b) (m-q) y ->
    exists w : Cochain G, low (m+1) w /\ bounded L w /\ bounded (m+q) w /\
      bounded m (B.diff (!b) w) /\ B.vBoundary b m (x + -(B.diff (!b) w m))
 def columnExact (q : Nat) : Prop := forall j, j % q ≠ 0 -> B.vExactAt j

 theorem diff_bounded {b c L} (hb : bounded L c) : bounded L (B.diff b c) := by
  intro j hj
  simp only [diff, hb j hj, hb (j+1) (by omega : L < j+1), Hom.zero, add_zero]
 theorem top_diff {b c m} (hb : bounded m c) : B.diff b c m = B.v b m (c m) := by
  simp only [diff, hb (m+1) (by omega : m < m+1), Hom.zero, add_zero]
 theorem diff_sub_boundary (b : Bool) (c w : Cochain G) :
    B.diff b (minus c (B.diff (!b) w)) = B.diff b c := by
  have h := B.diff_sq (!b) w
  have hbb : (!(!b)) = b := by cases b <;> rfl
  rw [hbb] at h
  rw [B.diff_minus]
  funext j
  simp only [minus, h j, neg_zero, add_zero]

 theorem remove_highest {b c m L} (hm : 0 < m) (hmL : m <= L) (hc : bounded m c)
    (ht : B.vBoundary b m (c m)) :
    exists w c', bounded L w /\ bounded (m-1) c' /\ B.diff b c' = B.diff b c /\
      c' = minus c (B.diff (!b) w) := by
  obtain ⟨t, ht⟩ := ht
  let w := spike m t
  let c' := minus c (B.diff (!b) w)
  have hw : bounded m w := spike_bounded (Nat.le_refl _) t
  refine ⟨w, c', bounded_mono hmL hw, ?_, B.diff_sub_boundary b c w, rfl⟩
  apply lower_bound_of_zero hm (minus_bounded hc (B.diff_bounded hw))
  change c m + -(B.diff (!b) w m) = 0
  rw [B.top_diff hw, show w m = t from spike_self m t, ht, add_neg]

 theorem truncate_zigzag {b c m lo} (hlm : lo < m) (hb : bounded m c)
    (hd : bounded lo (B.diff b c)) :
    B.zigzag b lo m (c m) (B.h lo (c (lo+1))) := by
  refine ⟨cut (lo+1) c, cut_low _ _, cut_bounded _ hb, ?_, ?_, ?_⟩
  · simp [cut, show lo+1 <= m by omega]
  · intro j hj
    have he : B.diff b (cut (lo+1) c) j = B.diff b c j := by
      simp only [diff, cut, ite_eq_left (show lo+1 <= j by omega), ite_eq_left (show lo+1 <= j+1 by omega)]
    rw [he, hd j hj]
  · simp only [diff, cut, ite_eq_right (show ¬ lo+1 <= lo by omega), ite_eq_left (Nat.le_refl _), Hom.zero, Ab.zeroAdd]

 theorem truncate_output_boundary {b c lo} (hz : B.diff b c lo = 0) :
    B.vBoundary (!b) lo (B.h lo (c (lo+1))) := by
  refine ⟨-(c lo), ?_⟩
  have hbb : (!(!b)) = b := by cases b <;> rfl
  rw [hbb, Hom.map_neg]
  exact (neg_eq_of_add_eq_zero hz).symm

 theorem remove_positive_multiple {q L b c m} (hq : 0 < q) (hm : q <= m) (hmL : m <= L)
    (hmod : m % q = 0) (he : B.positiveExact q L) (hc : bounded m c)
    (hd : bounded 0 (B.diff b c)) (hlo : 0 < m-q ∨ B.diff b c (m-q) = 0) :
    exists w c', bounded L w /\ bounded (m-1) c' /\ B.diff b c' = B.diff b c /\
      c' = minus c (B.diff (!b) w) := by
  have hdz : bounded (m-q) (B.diff b c) := bounded_mono (Nat.zero_le _) hd
  have hzero : B.diff b c (m-q) = 0 := hlo.elim (hd (m-q)) id
  have hrel := B.truncate_zigzag (show m-q < m by omega) hc hdz
  obtain ⟨w, _, hwL, _, hdw, htop⟩ := he m hm hmL hmod b _ _ hrel (B.truncate_output_boundary hzero)
  let d := minus c (B.diff (!b) w)
  have hdb : bounded m d := minus_bounded hc hdw
  have hdt : B.vBoundary b m (d m) := htop
  obtain ⟨z, c', hzL, hc', heq, heq'⟩ := B.remove_highest (by omega : 0 < m) hmL hdb hdt
  refine ⟨plus w z, c', plus_bounded hwL hzL, hc', ?_, ?_⟩
  · rw [heq, B.diff_sub_boundary]
  · rw [heq', B.diff_plus]
    funext j
    change (c j + -(B.diff (!b) w j)) + -(B.diff (!b) z j) = c j + -(B.diff (!b) w j + B.diff (!b) z j)
    -- uniqueness of additive inverse of a sum
    have h : -(B.diff (!b) w j + B.diff (!b) z j) = -(B.diff (!b) w j) + -(B.diff (!b) z j) := by
      apply Eq.symm
      apply neg_eq_of_add_eq_zero
      rw [rearrange, add_neg, add_neg, add_zero]
    rw [h, Ab.assoc]

 theorem remove_nonmultiple {q L b c m} (hm : 0 < m) (hmL : m <= L) (hmod : m % q ≠ 0)
    (he : B.columnExact q) (hc : bounded m c) (hd : bounded 0 (B.diff b c)) :
    exists w c', bounded L w /\ bounded (m-1) c' /\ B.diff b c' = B.diff b c /\
      c' = minus c (B.diff (!b) w) := by
  apply B.remove_highest hm hmL hc
  apply he m hmod b
  rw [← B.top_diff hc]
  exact hd m hm

 theorem sum_sub (b : Bool) (c w z : Cochain G) :
    minus (minus c (B.diff (!b) w)) (B.diff (!b) z) = minus c (B.diff (!b) (plus w z)) := by
  rw [B.diff_plus]
  funext j
  change (c j + -(B.diff (!b) w j)) + -(B.diff (!b) z j) = c j + -(B.diff (!b) w j + B.diff (!b) z j)
  have h : -(B.diff (!b) w j + B.diff (!b) z j) = -(B.diff (!b) w j) + -(B.diff (!b) z j) := by
    apply Eq.symm
    apply neg_eq_of_add_eq_zero
    rw [rearrange, add_neg, add_neg, add_zero]
  rw [h, Ab.assoc]

 theorem reduce_to (q L m k : Nat) (hq : 0 < q) (hmL : m <= L) (hce : B.columnExact q)
    (hpe : B.positiveExact q L) {b c} (hc : bounded m c) (hd : bounded 0 (B.diff b c))
    (hpermit : forall j, k < j -> j % q = 0 -> B.diff b c (j-q) = 0) :
    exists w c', bounded L w /\ bounded k c' /\ B.diff b c' = B.diff b c /\
      c' = minus c (B.diff (!b) w) := by
  by_cases hmk : m <= k
  · refine ⟨fun _ => 0, c, fun _ _ => rfl, bounded_mono hmk hc, rfl, ?_⟩
    funext j
    simp only [minus, diff, Hom.zero, add_zero, neg_zero]
  · have hm : 0 < m := by omega
    obtain ⟨w, c', hw, hc', heq, hdiff⟩ :
        exists w c', bounded L w /\ bounded (m-1) c' /\ B.diff b c' = B.diff b c /\
          c' = minus c (B.diff (!b) w) := by
      by_cases hmod : m % q = 0
      · have hqm : q <= m := by
          by_cases hn : q <= m
          · exact hn
          · have hh : m % q = m := Nat.mod_eq_of_lt (by omega)
            omega
        exact B.remove_positive_multiple hq hqm hmL hmod hpe hc hd (Or.inr (hpermit m (by omega) hmod))
      · exact B.remove_nonmultiple hm hmL hmod hce hc hd
    have hd' : bounded 0 (B.diff b c') := by rw [heq]; exact hd
    have hp' : forall j, k < j -> j % q = 0 -> B.diff b c' (j-q) = 0 := by rw [heq]; exact hpermit
    obtain ⟨z, c'', hz, hc'', heq', hdiff'⟩ := reduce_to q L (m-1) k hq (by omega) hce hpe hc' hd' hp'
    refine ⟨plus w z, c'', plus_bounded hw hz, hc'', heq'.trans heq, ?_⟩
    rw [hdiff', hdiff, B.sum_sub]
termination_by m

 theorem bottom_representative (q L : Nat) (hq : 0 < q) (hce : B.columnExact q)
    (hpe : B.positiveExact q L) {b c} (hb : bounded L c) (hc : B.cycle b c) :
    exists (w : Cochain G) (x : G 0), bounded L w /\ B.v b 0 x = 0 /\ c = plus (B.diff (!b) w) (spike 0 x) := by
  have hd : bounded 0 (B.diff b c) := fun j _ => hc j
  obtain ⟨w,c',hw,hb',heq,hdiff⟩ := B.reduce_to q L L 0 hq (Nat.le_refl _) hce hpe hb hd (fun j _ _ => hc (j-q))
  let x := c' 0
  have hx : B.v b 0 x = 0 := by rw [← B.top_diff hb', heq, hc]
  have hsp : c' = spike 0 x := by
    funext j
    by_cases hj : j = 0
    · subst j; exact (spike_self 0 x).symm
    · rw [spike_other hj, hb' j (by omega)]
  refine ⟨w,x,hw,hx,?_⟩
  rw [← hsp, hdiff]
  funext j
  exact (undo _ _).symm

 theorem cut_diff_lo {b c lo} :
    B.diff b (cut (lo+1) c) lo = B.h lo (c (lo+1)) := by
  simp only [diff, cut, ite_eq_right (show ¬ lo+1 <= lo by omega), ite_eq_left (Nat.le_refl _), Hom.zero, Ab.zeroAdd]
 theorem cut_diff_above {b c lo j} (hj : lo < j) :
    B.diff b (cut (lo+1) c) j = B.diff b c j := by
  simp only [diff, cut, ite_eq_left (show lo+1 <= j by omega), ite_eq_left (show lo+1 <= j+1 by omega)]
 theorem diff_spike_zero (b : Bool) (x : G 0) : B.diff b (spike 0 x) = spike 0 (B.v b 0 x) := by
  funext j
  by_cases hj : j = 0
  · subst j
    simp only [diff, spike_self, spike_other (show 1 ≠ 0 by omega), Hom.zero, add_zero]
  · simp only [diff, spike_other hj, spike_other (show j+1 ≠ 0 by omega), Hom.zero, add_zero]
 theorem as_spike_zero {c : Cochain G} (hc : bounded 0 c) : c = spike 0 (c 0) := by
  funext j
  by_cases hj : j = 0
  · subst j; exact (spike_self _ _).symm
  · rw [spike_other hj, hc j (by omega)]
 theorem bottom_boundary (q L : Nat) (hq : 0 < q) (hce : B.columnExact q)
    (hpe : B.positiveExact q L) (b : Bool) (x : G 0) :
    B.boundary L b (spike 0 x) ↔
    exists w : Cochain G, low 1 w /\ bounded L w /\ bounded q w /\
      bounded 0 (B.diff (!b) w) /\ B.vBoundary b 0 (x + -(B.diff (!b) w 0)) := by
  constructor
  · rintro ⟨z,hzL,hz⟩
    have hdz : bounded 0 (B.diff (!b) z) := by rw [hz]; exact spike_bounded (Nat.le_refl _) _
    obtain ⟨w,z',hw,hz'q,heq,_⟩ := B.reduce_to q L L q hq (Nat.le_refl _) hce hpe hzL hdz
      (fun j hj _ => by rw [hz]; exact spike_other (by omega) x)
    have hz' : B.diff (!b) z' = spike 0 x := heq.trans hz
    have hz'L : bounded L z' := by
      rename_i hsub
      rw [hsub]
      cases b <;> exact minus_bounded hzL (B.diff_bounded hw)
    refine ⟨cut 1 z',cut_low _ _,cut_bounded _ hz'L,cut_bounded _ hz'q,?_,?_⟩
    · intro j hj
      rw [B.cut_diff_above hj, hz']
      exact spike_other (by omega) x
    · refine ⟨z' 0,?_⟩
      have h := congrFun hz' 0
      rw [spike_self] at h
      rw [B.cut_diff_lo, ← h, diff, cancel_right]
  · rintro ⟨w,_,hw,_,hd,t,ht⟩
    refine ⟨plus w (spike 0 t),plus_bounded hw (spike_bounded (Nat.zero_le _) t),?_⟩
    rw [B.diff_plus, B.diff_spike_zero, as_spike_zero hd]
    funext j
    by_cases hj : j=0
    · subst j
      simp only [plus, spike_self, ht]
      exact undo _ _
    · simp only [plus, spike_other hj, add_zero]

 theorem diff_low {b c lo} (hl : low (lo+1) c) : low lo (B.diff b c) := by
  intro j hj
  simp only [diff, hl j (by omega : j < lo+1), hl (j+1) (by omega : j+1 < lo+1), Hom.zero, add_zero]
 theorem subtract_spike_low {c : Cochain G} {lo j} (hl : low lo c) (hj : lo <= j) (x : G j) :
    low lo (minus c (spike j x)) := by
  intro i hi
  simp only [minus, hl i hi, spike_other (by omega : i ≠ j), neg_zero, add_zero]
 theorem fill_down (lo hi m : Nat) (hm : m < hi)
    (hex : forall j, lo < j -> j < hi -> B.vExactAt j)
    {b w} (hwlow : low (lo+1) w) (hwb : bounded hi w) (hdb : bounded m (B.diff b w)) :
    exists z : Cochain G, low (lo+1) z /\ bounded hi z /\ z hi = w hi /\ bounded lo (B.diff b z) := by
  by_cases hml : m <= lo
  · exact ⟨w,hwlow,hwb,rfl,bounded_mono hml hdb⟩
  · have hmpos : 0 < m := by omega
    have hcyc : B.v (!b) m (B.diff b w m) = 0 := by
      rw [← B.top_diff hdb]
      exact B.diff_sq b w m
    obtain ⟨t,ht⟩ := hex m (by omega) hm (!b) _ hcyc
    have hbb : (!(!b)) = b := by cases b <;> rfl
    rw [hbb] at ht
    let z := minus w (spike m t)
    have hs : bounded m (spike m t) := spike_bounded (Nat.le_refl _) t
    have hzlow : low (lo+1) z := subtract_spike_low hwlow (by omega) t
    have hzb : bounded hi z := minus_bounded hwb (bounded_mono (by omega) hs)
    have hzt : z hi = w hi := by
      simp only [z, minus, spike_other (by omega : hi ≠ m), neg_zero, add_zero]
    have hzd : bounded (m-1) (B.diff b z) := by
      rw [show z = minus w (spike m t) from rfl, B.diff_minus]
      apply lower_bound_of_zero hmpos (minus_bounded hdb (B.diff_bounded hs))
      simp only [minus, B.top_diff hs, spike_self, ht, add_neg]
    obtain ⟨z',hz'low,hz'b,hz't,hz'd⟩ := fill_down lo hi (m-1) (by omega) hex hzlow hzb hzd
    exact ⟨z',hz'low,hz'b,hz't.trans hzt,hz'd⟩
termination_by m

 theorem zigzag_exists {lo hi : Nat} (hlh : lo < hi)
    (hex : forall j, lo < j -> j < hi -> B.vExactAt j)
    (b : Bool) (x : G hi) (hx : B.v b hi x = 0) : exists y, B.zigzag b lo hi x y := by
  let w := spike hi x
  have hwlow : low (lo+1) w := fun j hj => spike_other (by omega) x
  have hwb : bounded hi w := spike_bounded (Nat.le_refl _) x
  have hdb : bounded (hi-1) (B.diff b w) := by
    apply lower_bound_of_zero (by omega : 0 < hi) (B.diff_bounded hwb)
    rw [B.top_diff hwb, show w hi = x from spike_self _ _,hx]
  obtain ⟨z,hzl,hzb,hzt,hzd⟩ := B.fill_down lo hi (hi-1) (by omega) hex hwlow hwb hdb
  exact ⟨_,z,hzl,hzb,hzt.trans (spike_self _ _),hzd,rfl⟩

 theorem zigzag_source_cycle {lo hi b x y} (hlh : lo < hi) (h : B.zigzag b lo hi x y) :
    B.v b hi x = 0 := by
  obtain ⟨w,_,hw,ht,hd,_⟩ := h
  rw [← ht, ← B.top_diff hw]
  exact hd hi hlh
 theorem zigzag_target_cycle {lo hi b x y} (h : B.zigzag b lo hi x y) :
    B.v (!b) lo y = 0 := by
  obtain ⟨w,_,_,_,hd,hy⟩ := h
  rw [← hy, ← B.top_diff hd]
  exact B.diff_sq b w lo

 theorem reduce_exact_interval (lo hi m L : Nat) (hmh : m < hi) (hmL : m <= L)
    (hex : forall j, lo < j -> j < hi -> B.vExactAt j) {b c}
    (hc : bounded m c) (hd : bounded lo (B.diff b c)) :
    exists c' : Cochain G, bounded lo c' /\ B.diff b c' = B.diff b c := by
  by_cases hml : m <= lo
  · exact ⟨c,bounded_mono hml hc,rfl⟩
  · have ht : B.v b m (c m) = 0 := by rw [← B.top_diff hc]; exact hd m (by omega)
    obtain ⟨w,c',_,hc',heq,_⟩ := B.remove_highest (by omega : 0 < m) hmL hc (hex m (by omega) hmh b _ ht)
    have hd' : bounded lo (B.diff b c') := by rw [heq]; exact hd
    obtain ⟨z,hz,heq'⟩ := reduce_exact_interval lo hi (m-1) L (by omega) (by omega) hex hc' hd'
    exact ⟨z,hz,heq'.trans heq⟩
termination_by m

 theorem zigzag_well_defined {lo hi b x x' y y'} (hlh : lo < hi)
    (hex : forall j, lo < j -> j < hi -> B.vExactAt j)
    (h : B.zigzag b lo hi x y) (h' : B.zigzag b lo hi x' y')
    (hxx' : B.vBoundary b hi (x + -x')) : B.vBoundary (!b) lo (y + -y') := by
  obtain ⟨w,_,hw,ht,hd,hy⟩ := h
  obtain ⟨w',_,hw',ht',hd',hy'⟩ := h'
  let c := minus w w'
  have hc : bounded hi c := minus_bounded hw hw'
  have hdc : bounded lo (B.diff b c) := by
    rw [show c = minus w w' from rfl, B.diff_minus]
    exact minus_bounded hd hd'
  have hct : B.vBoundary b hi (c hi) := by simpa only [c,minus,ht,ht'] using hxx'
  obtain ⟨z,c',_,hc',heq,_⟩ := B.remove_highest (by omega : 0 < hi) (Nat.le_refl _) hc hct
  have hdc' : bounded lo (B.diff b c') := by rw [heq]; exact hdc
  obtain ⟨d,hdb,heqd⟩ := B.reduce_exact_interval lo hi (hi-1) hi (by omega) (by omega) hex hc' hdc'
  refine ⟨d lo,?_⟩
  have hbb : (!(!b)) = b := by cases b <;> rfl
  rw [hbb, ← B.top_diff hdb, heqd, heq, show c = minus w w' from rfl, B.diff_minus,minus,hy,hy']

 def totalExact (L : Nat) : Prop := forall b c, bounded L c -> B.cycle b c -> B.boundary L b c

 theorem two_column_injective {q : Nat} (hq : 0 < q) (he : B.totalExact q)
    {b x y} (h : B.zigzag b 0 q x y) (hy : B.vBoundary (!b) 0 y) : B.vBoundary b q x := by
  obtain ⟨w,hwl,hwb,hwt,hwd,hwy⟩ := h
  obtain ⟨t,ht⟩ := hy
  have hbb : (!(!b)) = b := by cases b <;> rfl
  rw [hbb] at ht
  let c := minus w (spike 0 t)
  have hc : bounded q c := minus_bounded hwb (spike_bounded (Nat.zero_le _) t)
  have hcyc : B.cycle b c := by
    intro j
    rw [show c = minus w (spike 0 t) from rfl, B.diff_minus, B.diff_spike_zero, as_spike_zero hwd, hwy, ht]
    exact add_neg _
  obtain ⟨z,hzb,hz⟩ := he b c hc hcyc
  refine ⟨z q,?_⟩
  rw [← B.top_diff hzb,hz]
  simp only [c,minus,hwt,spike_other (by omega : q ≠ 0),neg_zero,add_zero]
 theorem two_column_surjective {q : Nat} (hq : 0 < q) (he : B.totalExact q)
    {b : Bool} (y : G 0) (hy : B.v (!b) 0 y = 0) :
    exists x y', B.zigzag b 0 q x y' /\ B.vBoundary (!b) 0 (y + -y') := by
  have hc : B.cycle (!b) (spike 0 y) := by
    intro j
    rw [B.diff_spike_zero,hy]
    by_cases hj : j=0
    · subst j; exact spike_self _ _
    · exact spike_other hj _
  obtain ⟨z,hzb,hz⟩ := he (!b) (spike 0 y) (spike_bounded (Nat.zero_le _) y) hc
  have hbb : (!(!b)) = b := by cases b <;> rfl
  rw [hbb] at hz
  have hdz : bounded 0 (B.diff b z) := by rw [hz]; exact spike_bounded (Nat.le_refl _) y
  refine ⟨z q,B.h 0 (z 1),B.truncate_zigzag hq hzb hdz, z 0,?_⟩
  have hh := congrFun hz 0
  rw [spike_self] at hh
  rw [hbb, ← hh, diff, cancel_right]

 theorem zigzag_add {lo hi b x x' y y'} (h : B.zigzag b lo hi x y)
    (h' : B.zigzag b lo hi x' y') : B.zigzag b lo hi (x+x') (y+y') := by
  obtain ⟨w,hl,hb,ht,hd,hy⟩ := h
  obtain ⟨w',hl',hb',ht',hd',hy'⟩ := h'
  refine ⟨plus w w',?_,plus_bounded hb hb',?_,?_,?_⟩
  · intro j hj
    simp only [plus,hl j hj,hl' j hj,add_zero]
  · simp only [plus,ht,ht']
  · rw [B.diff_plus]
    exact plus_bounded hd hd'
  · rw [B.diff_plus,plus,hy,hy']
 theorem zigzag_scalar {lo hi b x y} (a : Scalar G) (ha : B.commutes a)
    (h : B.zigzag b lo hi x y) : B.zigzag b lo hi (a hi x) (a lo y) := by
  obtain ⟨w,hl,hb,ht,hd,hy⟩ := h
  refine ⟨action a w,action_low a hl,action_bounded a hb,?_,?_,?_⟩
  · simp only [action,ht]
  · rw [B.diff_action a ha]
    exact action_bounded a hd
  · rw [B.diff_action a ha,action,hy]

 theorem bottom_profile (q K L : Nat) (hq : 0 < q) (hKL : K <= L)
    (hce : B.columnExact q) (hpe : B.positiveExact q L)
    (ht : B.tailExact K) (hz : B.topZero L) (xs : List (Scalar G))
    (hlen : xs.length = K+1) (ha : B.stageFactors 0 xs) (b : Bool) (x : G 0)
    (hx : B.v b 0 x = 0) :
    exists w : Cochain G, low 1 w /\ bounded L w /\ bounded q w /\
      bounded 0 (B.diff (!b) w) /\
      B.vBoundary b 0 (applyList xs (spike 0 x) 0 + -(B.diff (!b) w 0)) := by
  have hcyc : B.cycle b (spike 0 x) := by
    intro j
    rw [B.diff_spike_zero,hx]
    by_cases hj : j=0
    · subst j; exact spike_self _ _
    · exact spike_other hj _
  have hb : bounded L (spike 0 x) := spike_bounded (Nat.zero_le _) x
  have h := B.profile_annihilation K L 0 hKL ht hz xs (by simpa using hlen) ha hcyc (fun _ hj => False.elim (Nat.not_lt_zero _ hj)) hb
  have hh : applyList xs (spike 0 x) = spike 0 (applyList xs (spike 0 x) 0) := as_spike_zero (list_bounded xs (spike_bounded (Nat.le_refl _) x))
  rw [hh] at h
  exact (B.bottom_boundary q L hq hce hpe b _).mp h

#print axioms bottom_profile
#print axioms zigzag_add
#print axioms zigzag_scalar
#print axioms remove_highest
#print axioms truncate_zigzag
#print axioms remove_positive_multiple
#print axioms reduce_to
#print axioms bottom_representative
#print axioms bottom_boundary
#print axioms zigzag_exists
#print axioms zigzag_source_cycle
#print axioms zigzag_target_cycle
#print axioms zigzag_well_defined
#print axioms two_column_injective
#print axioms two_column_surjective
end Bi

variable {H : Nat -> Type u} [forall j, Ab (H j)]
structure BiMap (B : Bi G) (C : Bi H) where
  f : (j : Nat) -> Hom (G j) (H j)
  h_comm : forall j x, f j (B.h j x) = C.h j (f (j+1) x)
  v_comm : forall b j x, f j (B.v b j x) = C.v b j (f j x)
namespace BiMap
variable {B : Bi G} {C : Bi H} (F : BiMap B C)
 def apply (c : Cochain G) : Cochain H := fun j => F.f j (c j)
 theorem map_diff (b : Bool) (c : Cochain G) : F.apply (B.diff b c) = C.diff b (F.apply c) := by
  funext j
  simp only [apply,Bi.diff,Hom.add,F.h_comm,F.v_comm]
 theorem map_low {s c} (hc : low s c) : low s (F.apply c) := by
  intro j hj
  rw [apply,hc j hj,Hom.zero]
 theorem map_bounded {s c} (hc : bounded s c) : bounded s (F.apply c) := by
  intro j hj
  rw [apply,hc j hj,Hom.zero]
 theorem map_zigzag {lo hi b x y} (h : B.zigzag b lo hi x y) : C.zigzag b lo hi (F.f hi x) (F.f lo y) := by
  obtain ⟨w,hl,hb,ht,hd,hy⟩ := h
  refine ⟨F.apply w,F.map_low hl,F.map_bounded hb,?_,?_,?_⟩
  · simp only [apply,ht]
  · rw [← F.map_diff]
    exact F.map_bounded hd
  · rw [← F.map_diff,apply,hy]
 theorem map_vertical_boundary {b j x} (h : B.vBoundary b j x) : C.vBoundary b j (F.f j x) := by
  obtain ⟨t,ht⟩ := h
  refine ⟨F.f j t,?_⟩
  rw [← F.v_comm,ht]
#print axioms map_zigzag
#print axioms map_vertical_boundary
end BiMap
end Graded
end FrobeniusFiltration62
