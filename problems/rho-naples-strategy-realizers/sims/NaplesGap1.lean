import Std

namespace NaplesGap1

/-- The literal strict greedy priority: eligible sites at or below the
    preference in descending order, followed by sites above it ascending. -/
def Better (a x y : Nat) : Prop :=
  (x ≤ a ∧ (a < y ∨ y < x)) ∨ (a < x ∧ a < y ∧ x < y)

def Chosen (H : Nat → Prop) (a b z : Nat) : Prop :=
  H z ∧ b ≤ z ∧ ∀ x, H x → b ≤ x → x = z ∨ Better a z x

def Replace (H : Nat → Prop) (q p : Nat) : Nat → Prop :=
  fun x => x = p ∨ (H x ∧ x ≠ q)

def Erase (H : Nat → Prop) (z : Nat) : Nat → Prop :=
  fun x => H x ∧ x ≠ z

theorem better_trans {a x y z : Nat} (h : Better a x y) (k : Better a y z) :
    Better a x z := by
  unfold Better at *
  omega

theorem chosen_unique {H : Nat → Prop} {a b x y : Nat}
    (hx : Chosen H a b x) (hy : Chosen H a b y) : x = y := by
  have h := hx.2.2 y hy.1 hy.2.1
  have k := hy.2.2 x hx.1 hx.2.1
  unfold Better at *
  omega

/-- If the removed original choice is shifted left inside its adjacent free
    gap but remains eligible, the shifted site is exactly the new choice. -/
theorem replace_own_eligible {H : Nat → Prop} {a b z p : Nat}
    (h : Chosen H a b z) (hp : p ≤ z) (hb : b ≤ p)
    (gap : ∀ x, H x → p ≤ x → x < z → False) :
    Chosen (Replace H z p) a b p := by
  refine ⟨Or.inl rfl, hb, ?_⟩
  intro x hx hbx
  rcases hx with rfl | ⟨hx, hne⟩
  · exact Or.inl rfl
  have old := h.2.2 x hx hbx
  have g : x < p ∨ z < x := by
    by_cases hlt : x < z
    · by_cases hpx : p ≤ x
      · exact False.elim (gap x hx hpx hlt)
      · omega
    · omega
  unfold Better at *
  omega

/-- If the shifted site is ineligible, the next original free site to the
    right is exactly the new choice, if it exists. -/
theorem replace_own_ineligible {H : Nat → Prop} {a b z p s : Nat}
    (h : Chosen H a b z) (hp : p ≤ z) (hb : p < b)
    (gap : ∀ x, H x → p ≤ x → x < z → False)
    (hs : H s) (hzs : z < s)
    (succ : ∀ x, H x → z < x → s ≤ x) :
    Chosen (Replace H z p) a b s := by
  refine ⟨Or.inr ⟨hs, by omega⟩, by have := h.2.1; omega, ?_⟩
  intro x hx hbx
  rcases hx with rfl | ⟨hx, hne⟩
  · omega
  have hzx : z < x := by
    by_cases hn : z < x
    · exact hn
    · have hlt : x < z := by omega
      exact False.elim (gap x hx (by omega) hlt)
  have hsx := succ x hx hzx
  have old := h.2.2 s hs (by have := h.2.1; omega)
  unfold Better at *
  omega

/-- With no right successor, the ineligible replacement causes failure. -/
theorem replace_own_failure {H : Nat → Prop} {a b z p : Nat}
    (h : Chosen H a b z) (hp : p ≤ z) (hb : p < b)
    (gap : ∀ x, H x → p ≤ x → x < z → False)
    (last : ∀ x, H x → x ≤ z) :
    ∀ x, Replace H z p x → x < b := by
  intro x hx
  rcases hx with rfl | ⟨hx, hne⟩
  · exact hb
  have hxz := last x hx
  by_cases hn : x < b
  · exact hn
  · exact False.elim (gap x hx (by omega) (by omega))

/-- Moving a different free site left across no free sites can change the
    choice only when the old choice is below the shifted site and the
    shifted site is still at or below the preference. -/
theorem replace_other_swap {H : Nat → Prop} {a b z q p : Nat}
    (h : Chosen H a b z) (hq : H q) (hzq : z ≠ q) (hp : p ≤ q)
    (hswap : z < p ∧ p ≤ a) :
    Chosen (Replace H q p) a b p := by
  have hb : b ≤ p := by have := h.2.1; omega
  have hz : Better a p z := by unfold Better; omega
  refine ⟨Or.inl rfl, hb, ?_⟩
  intro x hx hbx
  rcases hx with rfl | ⟨hx, _⟩
  · exact Or.inl rfl
  rcases h.2.2 x hx hbx with rfl | k
  · exact Or.inr hz
  · exact Or.inr (better_trans hz k)

theorem replace_other_same {H : Nat → Prop} {a b z q p : Nat}
    (h : Chosen H a b z) (hq : H q) (hzq : z ≠ q) (hp : p ≤ q)
    (gap : ∀ x, H x → p ≤ x → x < q → False)
    (hno : ¬ (z < p ∧ p ≤ a)) :
    Chosen (Replace H q p) a b z := by
  refine ⟨Or.inr ⟨h.1, hzq⟩, h.2.1, ?_⟩
  intro x hx hbx
  rcases hx with hpEq | ⟨hx, _⟩
  · subst x
    have g : z < p ∨ q < z := by
      by_cases hzlt : z < q
      · by_cases hpz : p ≤ z
        · exact False.elim (gap z h.1 hpz hzlt)
        · omega
      · omega
    have old := h.2.2 q hq (by omega)
    unfold Better at *
    omega
  · exact h.2.2 x hx hbx

/-- The swap case necessarily removes the immediate free predecessor. -/
theorem swap_predecessor {H : Nat → Prop} {a b z q p : Nat}
    (h : Chosen H a b z) (hq : H q) (hp : p ≤ q)
    (gap : ∀ x, H x → p ≤ x → x < q → False)
    (hswap : z < p ∧ p ≤ a) :
    ∀ x, H x → x < q → x ≤ z := by
  intro x hx hxq
  have hxp : x < p := by
    by_cases hn : x < p
    · exact hn
    · exact False.elim (gap x hx (by omega) hxq)
  by_cases hn : x ≤ z
  · exact hn
  · have hb : b ≤ x := by have := h.2.1; omega
    have old := h.2.2 x hx hb
    unfold Better at old
    omega

/-- If z is chosen and s is a later free site, s lies strictly above the
    preference (otherwise it is a better eligible backward choice). -/
theorem successor_above_preference {H : Nat → Prop} {a b z s : Nat}
    (h : Chosen H a b z) (hs : H s) (hzs : z < s) : a < s := by
  have old := h.2.2 s hs (by have := h.2.1; omega)
  unfold Better at old
  omega

/-- Exact free-set identities after a single greedy step. -/
theorem own_converge {H : Nat → Prop} {z p : Nat}
    (hp : p = z ∨ ¬ H p) :
    Erase (Replace H z p) p = Erase H z := by
  funext x
  apply propext
  unfold Erase Replace
  rcases hp with rfl | hp <;> grind

theorem own_move_right {H : Nat → Prop} {z p s : Nat} (hps : p ≠ s) (hzs : z ≠ s) :
    Erase (Replace H z p) s = Replace (Erase H z) s p := by
  funext x
  apply propext
  unfold Erase Replace
  grind

theorem other_swap_set {H : Nat → Prop} {z p q : Nat}
    (hz : H z) (hzq : z ≠ q) (hzp : z ≠ p) (hp : ¬ H p) :
    Erase (Replace H q p) p = Replace (Erase H z) q z := by
  funext x
  apply propext
  unfold Erase Replace
  grind

theorem other_same_set {H : Nat → Prop} {z p q : Nat} (hzp : z ≠ p) :
    Erase (Replace H q p) z = Replace (Erase H z) q p := by
  funext x
  apply propext
  unfold Erase Replace
  grind

/-- Backward threshold recurrence at the removed site.  The successor
    threshold t is in the enlarged gap after the original deletion. -/
theorem removed_threshold (l z p b t : Nat)
    (hlp : l < p) (hpz : p ≤ z) (hbz : b ≤ z) :
    (b ≤ p ∨ (p < b ∧ t ≤ p)) ↔ max (l+1) (min b t) ≤ p := by omega

theorem removed_last_threshold (l z p b : Nat)
    (hlp : l < p) (hpz : p ≤ z) (hbz : b ≤ z) :
    b ≤ p ↔ max (l+1) b ≤ p := by omega

/-- Backward threshold at the next free site, whose preceding gap has
    expanded.  If its old lower endpoint already succeeds, all p succeed. -/
theorem successor_threshold (z q p a t : Nat)
    (hzp : z < p) (hpq : p ≤ q) (haq : a < q) :
    ((p ≤ a ∧ t ≤ z) ∨ (a < p ∧ t ≤ p)) ↔
      (if t ≤ z then z+1 else max t (a+1)) ≤ p := by
  split <;> omega

#print axioms better_trans
#print axioms chosen_unique
#print axioms replace_own_eligible
#print axioms replace_own_ineligible
#print axioms replace_own_failure
#print axioms replace_other_swap
#print axioms replace_other_same
#print axioms swap_predecessor
#print axioms successor_above_preference
#print axioms own_converge
#print axioms own_move_right
#print axioms other_swap_set
#print axioms other_same_set
#print axioms removed_threshold
#print axioms removed_last_threshold
#print axioms successor_threshold

/-- Successful sequential parking, with each pair encoding preference and
    the smallest eligible site. A chosen site is then removed. -/
def Succeeds : List (Nat × Nat) → (Nat → Prop) → Prop
  | [], _ => True
  | (a,b)::cs, H => ∃ z, Chosen H a b z ∧ Succeeds cs (Erase H z)

theorem succeeds_step {cs : List (Nat × Nat)} {H : Nat → Prop} {a b z : Nat}
    (h : Chosen H a b z) :
    Succeeds ((a,b)::cs) H ↔ Succeeds cs (Erase H z) := by
  constructor
  · intro hs
    obtain ⟨w, hw, ht⟩ := hs
    have he := chosen_unique hw h
    subst w
    exact ht
  · intro hs
    exact ⟨z,h,hs⟩

/-- All intermediate positions p,...,q-1 are already occupied. p=q is
    the unmodified free set. Positivity is the one-based street convention. -/
def Gap (H : Nat → Prop) (q p : Nat) : Prop :=
  0 < p ∧ p ≤ q ∧ ∀ x, H x → p ≤ x → x < q → False

def Next (H : Nat → Prop) (z s : Nat) : Prop :=
  H s ∧ z < s ∧ ∀ x, H x → z < x → s ≤ x

def ValidThreshold (cs : List (Nat × Nat)) (H : Nat → Prop) (t : Nat → Nat) : Prop :=
  ∀ q p, H q → Gap H q p → (Succeeds cs (Replace H q p) ↔ t q ≤ p)

/-- Unclipped thresholds: clipping at the lower end of the gap is optional.
    A threshold zero means every admissible position succeeds. -/
def Update (a b z : Nat) (s : Option Nat) (t : Nat → Nat) (q : Nat) : Nat :=
  if q = z then
    match s with
    | none => b
    | some w => min b (t w)
  else
    match s with
    | none => t q
    | some w => if q = w then (if t w ≤ z then 0 else max (t w) (a+1)) else t q

theorem gap_absent {H : Nat → Prop} {q p : Nat} (g : Gap H q p) (h : p < q) : ¬ H p :=
  fun hp => g.2.2 p hp (by omega) h

theorem gap_erase {H : Nat → Prop} {q p z : Nat} (g : Gap H q p) : Gap (Erase H z) q p :=
  ⟨g.1,g.2.1,fun x hx => g.2.2 x hx.1⟩

theorem gap_merge {H : Nat → Prop} {z s p : Nat} (g : Gap H z p) (hs : Next H z s) :
    Gap (Erase H z) s p := by
  refine ⟨g.1, by have := g.2.1; have := hs.2.1; omega, ?_⟩
  intro x hx hpx hxs
  by_cases hxz : x < z
  · exact g.2.2 x hx.1 hpx hxz
  · have hzs := hs.2.2 x hx.1 (by have := hx.2; omega)
    omega

theorem gap_at_deleted {H : Nat → Prop} {z s : Nat} (hz : 0 < z) (hs : Next H z s) :
    Gap (Erase H z) s z := by
  refine ⟨hz, by have := hs.2.1; omega, ?_⟩
  intro x hx hzx hxs
  have h := hs.2.2 x hx.1 (by have := hx.2; omega)
  omega

theorem gap_step_some {cs : List (Nat × Nat)} {H : Nat → Prop} {a b z s : Nat}
    {t : Nat → Nat} (h : Chosen H a b z) (hz : 0 < z) (hs : Next H z s)
    (hTail : Succeeds cs (Erase H z))
    (ht : ValidThreshold cs (Erase H z) t) :
    ValidThreshold ((a,b)::cs) H (Update a b z (some s) t) := by
  intro q p hq g
  have hsz : s ≠ z := by have := hs.2.1; omega
  have hsa : a < s := successor_above_preference h hs.1 hs.2.1
  by_cases hqz : q = z
  · subst q
    simp only [Update, if_true]
    by_cases hb : b ≤ p
    · have hch := replace_own_eligible h g.2.1 hb g.2.2
      have he := own_converge (H := H) (z := z) (p := p) (by
        by_cases he : p=z
        · exact Or.inl he
        · exact Or.inr (gap_absent g (by have := g.2.1; omega)))
      rw [succeeds_step hch, he]
      have hm : min b (t s) ≤ p := by omega
      simp [hTail, hm]
    · have hch := replace_own_ineligible h g.2.1 (by omega) g.2.2 hs.1 hs.2.1 hs.2.2
      rw [succeeds_step hch, own_move_right (by have := g.2.1; have := hs.2.1; omega) (by omega)]
      rw [ht s p ⟨hs.1,hsz⟩ (gap_merge g hs)]
      omega
  · by_cases hqs : q = s
    · subst q
      have hzp : z < p := by
        by_cases hn : z < p
        · exact hn
        · exact False.elim (g.2.2 z h.1 (by omega) hs.2.1)
      simp only [Update, hsz, if_false, if_true]
      by_cases hpa : p ≤ a
      · have hch := replace_other_swap h hs.1 (by omega) g.2.1 ⟨hzp,hpa⟩
        have he := other_swap_set h.1 (by omega : z ≠ s) (by omega : z ≠ p)
          (gap_absent g (by omega))
        rw [succeeds_step hch, he, ht s z ⟨hs.1,hsz⟩ (gap_at_deleted hz hs)]
        split <;> omega
      · have hch := replace_other_same h hs.1 (by omega) g.2.1 g.2.2 (by omega)
        rw [succeeds_step hch, other_same_set (by omega : z ≠ p), ht s p ⟨hs.1,hsz⟩ (gap_erase g)]
        split <;> omega
    · have hno : ¬ (z < p ∧ p ≤ a) := by
        intro hh
        have hzq : z < q := by have := g.2.1; omega
        have hsq := hs.2.2 q hq hzq
        have hsp := swap_predecessor h hq g.2.1 g.2.2 hh s hs.1 (by omega)
        have := hs.2.1
        omega
      have hzp : z ≠ p := by
        intro he
        have hzq : z < q := by have := g.2.1; omega
        exact g.2.2 z h.1 (by omega) hzq
      have hch := replace_other_same h hq (by omega) g.2.1 g.2.2 hno
      rw [succeeds_step hch, other_same_set hzp, ht q p ⟨hq,hqz⟩ (gap_erase g)]
      simp [Update,hqz,hqs]

theorem gap_step_none {cs : List (Nat × Nat)} {H : Nat → Prop} {a b z : Nat}
    {t : Nat → Nat} (h : Chosen H a b z) (last : ∀ x, H x → x ≤ z)
    (hTail : Succeeds cs (Erase H z))
    (ht : ValidThreshold cs (Erase H z) t) :
    ValidThreshold ((a,b)::cs) H (Update a b z none t) := by
  intro q p hq g
  by_cases hqz : q = z
  · subst q
    simp only [Update, if_true]
    by_cases hb : b ≤ p
    · have hch := replace_own_eligible h g.2.1 hb g.2.2
      have he := own_converge (H := H) (z := z) (p := p) (by
        by_cases he : p=z
        · exact Or.inl he
        · exact Or.inr (gap_absent g (by have := g.2.1; omega)))
      rw [succeeds_step hch, he]
      simp [hTail,hb]
    · have hf := replace_own_failure h g.2.1 (by omega) g.2.2 last
      constructor
      · intro hh
        obtain ⟨w,hw,_⟩ := hh
        have := hf w hw.1
        have := hw.2.1
        omega
      · intro hh
        omega
  · have hno : ¬ (z < p ∧ p ≤ a) := by
      have := last q hq
      have := g.2.1
      omega
    have hzp : z ≠ p := by
      have := last q hq
      have := g.2.1
      omega
    have hch := replace_other_same h hq (by omega) g.2.1 g.2.2 hno
    rw [succeeds_step hch, other_same_set hzp, ht q p ⟨hq,hqz⟩ (gap_erase g)]
    simp [Update,hqz]

/-- A nonempty predicate on natural numbers has a least witness, without
    any finite-set library or decidability hypothesis. -/
theorem least_nat (P : Nat → Prop) (h : ∃ k, P k) : ∃ k, P k ∧ ∀ x, P x → k ≤ x := by
  obtain ⟨k,hk⟩ := h
  induction k using Nat.strongRecOn with
  | ind k ih =>
    by_cases hs : ∃ x, x < k ∧ P x
    · obtain ⟨x,hx,hpx⟩ := hs
      exact ih x hx hpx
    · refine ⟨k,hk,?_⟩
      intro x hx
      by_cases hh : k ≤ x
      · exact hh
      · exact False.elim (hs ⟨x,by omega,hx⟩)

theorem next_or_last (H : Nat → Prop) (z : Nat) :
    (∃ s, Next H z s) ∨ ∀ x, H x → x ≤ z := by
  by_cases hh : ∃ x, H x ∧ z < x
  · obtain ⟨s,hs,hm⟩ := least_nat (fun x => H x ∧ z < x) hh
    exact Or.inl ⟨s,hs.1,hs.2,fun x hx hz => hm x ⟨hx,hz⟩⟩
  · exact Or.inr (fun x hx => by
      by_cases hle : x ≤ z
      · exact hle
      · exact False.elim (hh ⟨x,hx,by omega⟩))

/-- Universal all-length gap-threshold theorem. The witness is constructed
    backwards along the unique successful trace by the exact Update rule.
    No finiteness of the ambient Nat set is needed, only positivity of sites. -/
theorem all_suffix_thresholds (cs : List (Nat × Nat)) (H : Nat → Prop)
    (hpos : ∀ x, H x → 0 < x) (h : Succeeds cs H) :
    ∃ t, ValidThreshold cs H t := by
  induction cs generalizing H with
  | nil =>
    refine ⟨fun _ => 0,?_⟩
    intro q p hq hg
    simp [Succeeds]
  | cons c cs ih =>
    obtain ⟨a,b⟩ := c
    obtain ⟨z,hz,htail⟩ := h
    obtain ⟨t,ht⟩ := ih (Erase H z) (fun x hx => hpos x hx.1) htail
    rcases next_or_last H z with ⟨s,hs⟩ | hlast
    · exact ⟨Update a b z (some s) t, gap_step_some hz (hpos z hz.1) hs htail ht⟩
    · exact ⟨Update a b z none t, gap_step_none hz hlast htail ht⟩

#print axioms succeeds_step
#print axioms gap_step_some
#print axioms gap_step_none
#print axioms all_suffix_thresholds

/-- A positive canonical budget that parks at z=a-r has smallest eligible
    site z. Reducing the budget by one makes z ineligible. -/
theorem decrement_cutoff (a r z : Nat) (hr : 0 < r) (hz : 0 < z)
    (he : z = a-r) : max 1 (a-(r-1)) = z+1 := by omega

theorem decrement_next {H : Nat → Prop} {a z s : Nat}
    (h : Chosen H a z z) (hs : Next H z s) :
    Chosen H a (z+1) s := by
  have hsa := successor_above_preference h hs.1 hs.2.1
  refine ⟨hs.1,by have := hs.2.1; omega,?_⟩
  intro x hx hbx
  have hxs := hs.2.2 x hx (by omega)
  unfold Better
  omega

theorem decrement_last {H : Nat → Prop} {a z : Nat} {cs : List (Nat × Nat)}
    (last : ∀ x, H x → x ≤ z) : ¬ Succeeds ((a,z+1)::cs) H := by
  intro h
  obtain ⟨x,hx,_⟩ := h
  have := last x hx.1
  have := hx.2.1
  omega

theorem decrement_set {H : Nat → Prop} {z s : Nat}
    (hz : H z) (hsz : z ≠ s) : Erase H s = Replace (Erase H z) s z := by
  funext x
  apply propext
  unfold Erase Replace
  grind

/-- Exact, literal single-coordinate sensitivity for every suffix length.
    Here the original positive canonical backward budget has cutoff z. -/
theorem decrement_success_iff {H : Nat → Prop} {a z s : Nat} {cs : List (Nat × Nat)}
    {t : Nat → Nat} (h : Chosen H a z z) (hz : 0 < z) (hs : Next H z s)
    (ht : ValidThreshold cs (Erase H z) t) :
    Succeeds ((a,z+1)::cs) H ↔ t s ≤ z := by
  rw [succeeds_step (decrement_next h hs), decrement_set h.1 (by have := hs.2.1; omega)]
  exact ht s z ⟨hs.1,by have := hs.2.1; omega⟩ (gap_at_deleted hz hs)

/-- The order-theoretic bridge: a monotone success predicate on a finite
    product of Nat coordinates is minimal exactly when every positive
    one-coordinate unit decrement fails. This version uses any finite
    coordinate type and does not require bounded coordinates. -/
theorem min_iff_decrements {ι : Type} [DecidableEq ι] (F : (ι → Nat) → Prop)
    (up : ∀ r s, (∀ i, r i ≤ s i) → F r → F s) (r : ι → Nat) (hr : F r) :
    (∀ s, F s → (∀ i, s i ≤ r i) → s = r) ↔
    ∀ i, 0 < r i → ¬ F (fun j => if j=i then r j-1 else r j) := by
  constructor
  · intro hm i hi hf
    have he := hm _ hf (by intro j; split <;> omega)
    have he' := congrFun he i
    simp at he'
    omega
  · intro hd s hs hle
    funext i
    by_cases he : s i = r i
    · exact he
    · have hlt : s i < r i := by have := hle i; omega
      have hf := up s (fun j => if j=i then r j-1 else r j) (by
        intro j
        by_cases hij : j=i
        · subst j
          simp
          omega
        · simpa [hij] using hle j) hs
      exact False.elim (hd i (by omega) hf)

#print axioms decrement_cutoff
#print axioms decrement_next
#print axioms decrement_last
#print axioms decrement_success_iff
#print axioms min_iff_decrements
end NaplesGap1
