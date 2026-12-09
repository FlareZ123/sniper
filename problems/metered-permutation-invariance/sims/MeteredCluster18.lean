import Std

namespace MeteredCluster18

/-- At time k, car r is still present before the new arrival. -/
def Alive (life : Nat → Nat) (r k : Nat) : Prop :=
  r < k ∧ k - r ≤ life r

/-- First-free semantics on positive integer sites, with some arrivals skipped.
    Absolute arrival indices and lifetimes are not compressed. -/
def Trace (keep : Nat → Prop) (life pref pos : Nat → Nat) : Prop :=
  ∀ k, keep k →
    0 < pref k ∧ pref k ≤ pos k ∧
    (∀ r, keep r → Alive life r k → pos r ≠ pos k) ∧
    (∀ y, pref k ≤ y → y < pos k →
      ∃ r, keep r ∧ Alive life r k ∧ pos r = y)

/-- Restricting to any subset closed under actual blockers preserves a trace. -/
theorem delete_closed {keep keep' : Nat → Prop} {life pref pos : Nat → Nat}
    (h : Trace keep life pref pos)
    (sub : ∀ k, keep' k → keep k)
    (closed : ∀ k r, keep' k → keep r → Alive life r k →
      pref k ≤ pos r → pos r < pos k → keep' r) :
    Trace keep' life pref pos := by
  intro k hk
  obtain ⟨hp, hle, hvac, hblock⟩ := h k (sub k hk)
  refine ⟨hp, hle, ?_, ?_⟩
  · intro r hr ha
    exact hvac r (sub r hr) ha
  · intro y hy hy'
    obtain ⟨r, hr, ha, heq⟩ := hblock y hy hy'
    exact ⟨r, closed k r hk hr ha (by omega) (by omega), ha, heq⟩

/-- Two first-free traces of the same (possibly skipped) word are unique on
    retained indices. -/
theorem unique_trace {keep : Nat → Prop} {life pref x y : Nat → Nat}
    (hx : Trace keep life pref x) (hy : Trace keep life pref y) :
    ∀ k, keep k → x k = y k := by
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro hk
    obtain ⟨_, hxle, hxvac, hxblock⟩ := hx k hk
    obtain ⟨_, hyle, hyvac, hyblock⟩ := hy k hk
    by_cases hne : x k = y k
    · exact hne
    exfalso
    rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
    · obtain ⟨r, hr, ha, hrx⟩ := hyblock (x k) hxle hlt
      exact hxvac r hr ha (by rw [ih r ha.1 hr, hrx])
    · obtain ⟨r, hr, ha, hry⟩ := hxblock (y k) hyle hgt
      exact hyvac r hr ha (by rw [← ih r ha.1 hr, hry])

/-- Insert arbitrary new lucky arrivals, protecting every outside path
    (including its final vacancy) and preventing collisions among insertions. -/
theorem insert_lucky {outside : Nat → Prop} {life pref pos fresh : Nat → Nat}
    [DecidablePred outside]
    (h : Trace outside life pref pos)
    (positive : ∀ r, ¬ outside r → 0 < fresh r)
    (oldAvoid : ∀ r k, outside r → ¬ outside k → Alive life r k → pos r ≠ fresh k)
    (pathAvoid : ∀ r k, ¬ outside r → outside k → Alive life r k →
      fresh r < pref k ∨ pos k < fresh r)
    (newAvoid : ∀ r k, ¬ outside r → ¬ outside k → Alive life r k → fresh r ≠ fresh k) :
    Trace (fun _ => True) life
      (fun r => if outside r then pref r else fresh r)
      (fun r => if outside r then pos r else fresh r) := by
  intro k _
  by_cases hk : outside k
  · obtain ⟨hp, hle, hvac, hblock⟩ := h k hk
    simp only [ite_eq_left hk]
    refine ⟨hp, hle, ?_, ?_⟩
    · intro r _ ha
      by_cases hr : outside r
      · simpa [hr] using hvac r hr ha
      · have hv := pathAvoid r k hr hk ha
        simp [hr]
        omega
    · intro y h1 h2
      obtain ⟨r, hr, ha, heq⟩ := hblock y h1 h2
      exact ⟨r, trivial, ha, by simp [hr, heq]⟩
  · simp only [ite_eq_right hk]
    refine ⟨positive k hk, Nat.le_refl _, ?_, ?_⟩
    · intro r _ ha
      by_cases hr : outside r
      · simpa [hr] using oldAvoid r k hr hk ha
      · simpa [hr] using newAvoid r k hr hk ha
    · intro y h1 h2
      omega

/-- A car delayed by one extra step is an additional blocker at exactly one
    arrival; all other lifetime choices may be arbitrary. -/
theorem one_extra {s j r k : Nat} {a b : Nat → Nat}
    (hs : 1 ≤ s) (ha : a j = s-1) (hb : b j = s)
    (other : ∀ r, r ≠ j → a r = b r) :
    Alive b r k ↔ Alive a r k ∨ (r = j ∧ k = j+s) := by
  by_cases hr : r = j
  · subst r
    simp only [Alive, ha, hb, true_and]
    omega
  · simp [Alive, other r hr, hr]

/-- Given equal active-label sets, a disagreement in the next parked site
    requires an earlier disagreeing blocker. -/
theorem disagreement_parent {a b pref x y : Nat → Nat} {k : Nat}
    (hx : Trace (fun _ => True) a pref x)
    (hy : Trace (fun _ => True) b pref y)
    (same : ∀ r, Alive a r k ↔ Alive b r k)
    (hne : x k ≠ y k) :
    ∃ r, Alive a r k ∧ x r ≠ y r ∧ (x r = y k ∨ y r = x k) := by
  obtain ⟨_, hxle, hxvac, hxblock⟩ := hx k trivial
  obtain ⟨_, hyle, hyvac, hyblock⟩ := hy k trivial
  rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
  · obtain ⟨r, _, ha, heq⟩ := hyblock (x k) hxle hlt
    have hb := (same r).mpr ha
    exact ⟨r, hb, by intro e; exact hxvac r trivial hb (e.trans heq), Or.inr heq⟩
  · obtain ⟨r, _, ha, heq⟩ := hxblock (y k) hyle hgt
    have hb := (same r).mp ha
    exact ⟨r, ha, by intro e; exact hyvac r trivial hb (e.symm.trans heq), Or.inl heq⟩

/-- At the one changed arrival, with all earlier positions equal, the short
    process can only park earlier. If its choice differs it is the extra tag. -/
theorem extra_tag_choice {a b pref x y : Nat → Nat} {k j : Nat}
    (hx : Trace (fun _ => True) a pref x)
    (hy : Trace (fun _ => True) b pref y)
    (old : ∀ r, r < k → x r = y r)
    (extra : ∀ r, Alive b r k ↔ Alive a r k ∨ r = j) :
    x k ≤ y k ∧ (x k ≠ y k → x k = x j) := by
  obtain ⟨_, hxle, hxvac, hxblock⟩ := hx k trivial
  obtain ⟨_, hyle, hyvac, hyblock⟩ := hy k trivial
  have hle : x k ≤ y k := by
    by_cases hn : x k ≤ y k
    · exact hn
    exfalso
    obtain ⟨r, _, ha, heq⟩ := hxblock (y k) hyle (by omega)
    exact hyvac r trivial ((extra r).mpr (Or.inl ha)) (by rw [← old r ha.1, heq])
  refine ⟨hle, ?_⟩
  intro hne
  obtain ⟨r, _, ha, heq⟩ := hyblock (x k) hxle (by omega)
  rcases (extra r).mp ha with hr | hr
  · exact False.elim (hxvac r trivial hr (by rw [old r hr.1, heq]))
  · subst r
    rw [old j ha.1, heq]

/-- One lower short-process position alone cannot cause a short-only failure:
    the higher long-process tag site would be a short-process vacancy. -/
theorem one_lower_no_gain {n p lo hi : Nat} {common : Nat → Prop}
    (lt : lo < hi) (hiN : hi ≤ n) (hiFree : ¬ common hi)
    (fail : ∀ z, p ≤ z → z ≤ n → common z ∨ z = lo)
    (succ : ∃ z, p ≤ z ∧ z ≤ n ∧ ¬ common z ∧ z ≠ hi) : False := by
  obtain ⟨z, hp, hn, hc, _⟩ := succ
  have e : z = lo := (fail z hp hn).resolve_left hc
  have hh := fail hi (by omega) hiN
  exact Nat.ne_of_gt lt (hh.resolve_left hiFree)

/-- Any two active earlier cars occupy distinct sites. -/
theorem active_distinct {life pref pos : Nat → Nat} {r h k : Nat}
    (ht : Trace (fun _ => True) life pref pos)
    (hr : Alive life r k) (hh : Alive life h k) (hne : r ≠ h) : pos r ≠ pos h := by
  rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
  · have ha : Alive life r h := ⟨hlt, by have := hr.2; have := hh.1; omega⟩
    exact (ht h trivial).2.2.1 r trivial ha
  · have ha : Alive life h r := ⟨hgt, by have := hh.2; have := hr.1; omega⟩
    exact Ne.symm ((ht r trivial).2.2.1 h trivial ha)

/-- A blocker belongs to the current or immediately preceding time slab. -/
theorem slab_adjacent {r k s : Nat} (hs : 0 < s) (hr : r < k)
    (hgap : k-r ≤ s) : r/s ≤ k/s ∧ k/s ≤ r/s+1 := by
  refine ⟨Nat.div_le_div_right (by omega), ?_⟩
  have hmod := Nat.mod_lt r hs
  have hdec := Nat.mod_add_div r s
  have hbound : k < (r/s+2)*s := by
    rw [Nat.add_mul, Nat.mul_comm (r/s) s]
    omega
  have ht := (Nat.div_lt_iff_lt_mul hs).2 hbound
  omega

/-- Distinct labels in one time slab are separated by fewer than s steps. -/
theorem same_slab_gap {r k s : Nat} (hs : 0 < s) (hr : r < k)
    (hslab : r/s = k/s) : k-r < s := by
  have hm := Nat.mod_lt k hs
  have h1 := Nat.mod_add_div r s
  have h2 := Nat.mod_add_div k s
  rw [← hslab] at h2
  omega

/-- Avoiding outside positions in the symmetric s-window protects all
    future outside first-free paths. -/
theorem local_avoid_path {outside : Nat → Prop} {life pref pos : Nat → Nat}
    {r k s fresh : Nat} (ht : Trace outside life pref pos)
    (bound : ∀ j, life j ≤ s) (hk : outside k) (ha : Alive life r k)
    (avoid : ∀ h, outside h → r ≤ h+s → h ≤ r+s → pos h ≠ fresh) :
    fresh < pref k ∨ pos k < fresh := by
  have htime := ha.1
  have hgap := ha.2
  have hb := bound r
  obtain ⟨_, _, _, hblock⟩ := ht k hk
  by_cases hp : fresh < pref k
  · exact Or.inl hp
  by_cases hlt : pos k < fresh
  · exact Or.inr hlt
  exfalso
  by_cases heq : fresh = pos k
  · exact avoid k hk (by omega) (by omega) heq.symm
  · obtain ⟨h, hh, hhA, he⟩ := hblock fresh (by omega) (by omega)
    have hb2 := bound h
    have hh1 := hhA.1
    have hh2 := hhA.2
    exact avoid h hh (by omega) (by omega) he

/-- All disagreements are descendants of the unique extra tag. The relation
    may be the connectivity relation of the union of occupied slab cells. -/
theorem causal_component {s j : Nat} {a b pref x y : Nat → Nat}
    {rel : Nat → Nat → Prop}
    (hs : 1 ≤ s) (ha : a j = s-1) (hb : b j = s)
    (other : ∀ r, r ≠ j → a r = b r)
    (hx : Trace (fun _ => True) a pref x)
    (hy : Trace (fun _ => True) b pref y)
    (trans : ∀ u v w, rel u v → rel v w → rel u w)
    (linkA : ∀ r k, Alive a r k → pref k ≤ x r → x r < x k → rel r k)
    (linkB : ∀ r k, Alive b r k → pref k ≤ y r → y r < y k → rel r k) :
    ∀ k, x k ≠ y k → j+s ≤ k ∧ rel j k := by
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro hne
    by_cases hspecial : k = j+s
    · have old : ∀ r, r < k → x r = y r := by
        intro r hr
        by_cases he : x r = y r
        · exact he
        · have hp := (ih r hr he).1
          omega
      have extra : ∀ r, Alive b r k ↔ Alive a r k ∨ r = j := by
        intro r
        simpa [hspecial] using (one_extra (r:=r) (k:=k) hs ha hb other)
      have hc := extra_tag_choice hx hy old extra
      have htag := hc.2 hne
      have hjlt : j < k := by omega
      have hJ : Alive b j k := (extra j).2 (Or.inr rfl)
      have hp := (hx k trivial).2.1
      refine ⟨by omega, linkB j k hJ ?_ ?_⟩
      · rw [← old j hjlt, ← htag]
        exact hp
      · rw [← old j hjlt, ← htag]
        omega
    · have same : ∀ r, Alive a r k ↔ Alive b r k := by
        intro r
        have he := one_extra (r:=r) (k:=k) hs ha hb other
        simpa [hspecial] using he.symm
      obtain ⟨_, hxle, hxvac, hxblock⟩ := hx k trivial
      obtain ⟨_, hyle, hyvac, hyblock⟩ := hy k trivial
      rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
      · obtain ⟨r, _, har, heq⟩ := hyblock (x k) hxle hlt
        have harA := (same r).2 har
        have hd : x r ≠ y r := by
          intro he
          exact hxvac r trivial harA (he.trans heq)
        obtain ⟨hri, hrj⟩ := ih r har.1 hd
        exact ⟨by have := har.1; omega, trans j r k hrj
          (linkB r k har (by omega) (by omega))⟩
      · obtain ⟨r, _, har, heq⟩ := hxblock (y k) hyle hgt
        have harB := (same r).1 har
        have hd : x r ≠ y r := by
          intro he
          exact hyvac r trivial harB (he.symm.trans heq)
        obtain ⟨hri, hrj⟩ := ih r har.1 hd
        exact ⟨by have := har.1; omega, trans j r k hrj
          (linkA r k har (by omega) (by omega))⟩

/-- A short-only failure with a successful long prefix requires two
    distinct post-tag disagreements before the failing label. Consequently
    the tag, first divergence, intermediate disagreement and failure are
    four distinct labels of the same union component. -/
theorem gain_four_labels {s j k n : Nat} {a b pref x y : Nat → Nat}
    {rel : Nat → Nat → Prop}
    (hs : 1 ≤ s) (ha : a j = s-1) (hb : b j = s)
    (other : ∀ r, r ≠ j → a r = b r)
    (hx : Trace (fun _ => True) a pref x)
    (hy : Trace (fun _ => True) b pref y)
    (trans : ∀ u v w, rel u v → rel v w → rel u w)
    (linkA : ∀ r k, Alive a r k → pref k ≤ x r → x r < x k → rel r k)
    (linkB : ∀ r k, Alive b r k → pref k ≤ y r → y r < y k → rel r k)
    (fail : n < x k) (succ : ∀ r, r ≤ k → y r ≤ n) :
    ∃ h, j+s < h ∧ h < k ∧ x (j+s) ≠ y (j+s) ∧ x h ≠ y h ∧
      rel j (j+s) ∧ rel j h ∧ rel j k := by
  let i := j+s
  have causal := causal_component hs ha hb other hx hy trans linkA linkB
  have hkne : x k ≠ y k := by have := succ k (by omega); omega
  have hki := (causal k hkne).1
  have old : ∀ r, r < i → x r = y r := by
    intro r hr
    by_cases e : x r = y r
    · exact e
    · have hh := (causal r e).1
      have hi : i = j+s := rfl
      omega
  have extra : ∀ r, Alive b r i ↔ Alive a r i ∨ r = j := by
    intro r
    simpa [i] using (one_extra (r:=r) (k:=i) hs ha hb other)
  have hchoice := extra_tag_choice hx hy old extra
  have hik : i < k := by
    have hki' : i ≤ k := hki
    by_cases he : i=k
    · have hle := hchoice.1
      rw [he] at hle
      have := succ k (by omega)
      omega
    · omega
  -- A mismatch at any later time descends to an earlier one, so i differs.
  have first : ∀ z, i ≤ z → x z ≠ y z → x i ≠ y i := by
    intro z
    induction z using Nat.strongRecOn with
    | ind z ih =>
      intro hz hd
      by_cases he : z=i
      · simpa [he] using hd
      · have same : ∀ r, Alive a r z ↔ Alive b r z := by
          intro r
          have hh := one_extra (r:=r) (k:=z) hs ha hb other
          have hn : z ≠ j+s := he
          simpa [hn] using hh.symm
        obtain ⟨r, hr, hne, _⟩ := disagreement_parent hx hy same hd
        exact ih r hr.1 (causal r hne).1 hne
  have hfirst := first k (by omega) hkne
  by_cases middle : ∃ h, i < h ∧ h < k ∧ x h ≠ y h
  · obtain ⟨h, h1, h2, h3⟩ := middle
    exact ⟨h, h1, h2, hfirst, h3, (causal i hfirst).2, (causal h h3).2, (causal k hkne).2⟩
  · exfalso
    have same : ∀ r, Alive a r k ↔ Alive b r k := by
      intro r
      have hh := one_extra (r:=r) (k:=k) hs ha hb other
      have hn : k ≠ j+s := by have : i = j+s := rfl; omega
      simpa [hn] using hh.symm
    have allOld : ∀ r, r < k → r ≠ i → x r = y r := by
      intro r hr hne
      by_cases he : x r = y r
      · exact he
      · have hri : i ≤ r := (causal r he).1
        exact False.elim (middle ⟨r, by omega, hr, he⟩)
    obtain ⟨r, har, hd, _⟩ := disagreement_parent hx hy same hkne
    have eri : r=i := by
      by_cases he : r=i
      · exact he
      · exact False.elim (hd (allOld r har.1 he))
    subst r
    have hiB := (same i).1 har
    let common : Nat → Prop := fun z => ∃ r, Alive a r k ∧ r ≠ i ∧ x r = z
    have hfree : ¬ common (y i) := by
      intro hh
      obtain ⟨r, hr, hne, hpos⟩ := hh
      have hB := (same r).1 hr
      exact active_distinct hy hB hiB hne (by rw [← allOld r hr.1 hne, hpos])
    have hfail : ∀ z, pref k ≤ z → z ≤ n → common z ∨ z=x i := by
      intro z hp hn
      obtain ⟨r, _, hr, heq⟩ := (hx k trivial).2.2.2 z hp (by omega)
      by_cases hri : r=i
      · exact Or.inr (by rw [← hri, heq])
      · exact Or.inl ⟨r, hr, hri, heq⟩
    have hsucc : ∃ z, pref k ≤ z ∧ z ≤ n ∧ ¬ common z ∧ z ≠ y i := by
      refine ⟨y k, (hy k trivial).2.1, succ k (by omega), ?_, ?_⟩
      · intro hh
        obtain ⟨r, hr, hne, heq⟩ := hh
        exact (hy k trivial).2.2.1 r trivial ((same r).1 hr)
          (by rw [← allOld r hr.1 hne, heq])
      · exact Ne.symm ((hy k trivial).2.2.1 i trivial hiB)
    exact one_lower_no_gain (by have := hchoice.1; omega)
      (succ i (by omega)) hfree hfail hsucc

/-- Integer comparison from gain/loss estimates. -/
theorem count_separation {a b gain loss n : Nat}
    (hn : 0 < n) (ha : 0 < a)
    (balance : b + loss = a + gain)
    (g : 8*n*n*gain ≤ b) (l : a ≤ 2*n*n*loss) : b < a := by
  by_cases h : b < a
  · exact h
  exfalso
  have hlg : loss ≤ gain := by omega
  have hcg : a ≤ 2*n*n*gain := Nat.le_trans l (Nat.mul_le_mul_left (2*n*n) hlg)
  have h1 : 1 ≤ 2*n*n := by
    have hp : 0 < 2*n*n := Nat.mul_pos (Nat.mul_pos (by decide) hn) hn
    omega
  have hle : gain ≤ 2*n*n*gain := by
    simpa using Nat.mul_le_mul_right gain h1
  have hfour : 8*n*n*gain = 4*(2*n*n*gain) := by
    simp [Nat.mul_assoc, Nat.mul_comm]
  omega

#print axioms delete_closed
#print axioms unique_trace
#print axioms insert_lucky
#print axioms one_extra
#print axioms disagreement_parent
#print axioms extra_tag_choice
#print axioms one_lower_no_gain
#print axioms active_distinct
#print axioms slab_adjacent
#print axioms same_slab_gap
#print axioms local_avoid_path
#print axioms causal_component
#print axioms gain_four_labels
#print axioms count_separation

end MeteredCluster18
