import Std

namespace BettiToken28

-- Labeled coordinate tokens: no finite-generation or rank assumption is needed
-- for the monoid application, since a fixed element has finite total norm.
abbrev Bits (n : Nat) := Fin n → Prop

def sub (x y : Bits n) : Prop := ∀ i, x i → y i
def disj (x y : Bits n) : Prop := ∀ i, x i → ¬ y i
def co (x : Bits n) : Bits n := fun i => ¬ x i
def un (x y : Bits n) : Bits n := fun i => x i ∨ y i
def inter (x y : Bits n) : Bits n := fun i => x i ∧ y i
def diff (x y : Bits n) : Bits n := fun i => x i ∧ ¬ y i
def ins (x : Bits n) (t : Fin n) : Bits n := fun i => x i ∨ i=t
def emp : Bits n := fun _ => False

theorem sub_refl (x : Bits n) : sub x x := fun _ h => h
theorem sub_trans {x y z : Bits n} (h : sub x y) (k : sub y z) : sub x z :=
  fun i hi => k i (h i hi)
theorem disj_symm {x y : Bits n} (h : disj x y) : disj y x := by
  intro i hi hx; exact h i hx hi
theorem disj_sub_co {x y : Bits n} (h : disj x y) : sub x (co y) := h
theorem sub_antisymm {x y : Bits n} (h : sub x y) (k : sub y x) : x=y :=
  funext fun i => propext ⟨h i,k i⟩
theorem co_co (x : Bits n) : co (co x) = x := by
  classical
  funext i; simp [co]
theorem sub_co {x y : Bits n} (h : sub x y) : sub (co y) (co x) := by
  intro i hi hx; exact hi (h i hx)
theorem sub_diff {x y z : Bits n} (h : sub x y) (d : disj x z) : sub x (diff y z) :=
  fun i hi => ⟨h i hi,d i hi⟩
theorem sub_inter {x y z : Bits n} (h : sub x y) (k : sub x z) : sub x (inter y z) :=
  fun i hi => ⟨h i hi,k i hi⟩
theorem sub_un_left (x y : Bits n) : sub x (un x y) := fun _ h => Or.inl h
theorem sub_un_right (x y : Bits n) : sub y (un x y) := fun _ h => Or.inr h
theorem sub_ins (x : Bits n) (t : Fin n) : sub x (ins x t) := fun _ h => Or.inl h
theorem diff_sub (x y : Bits n) : sub (diff x y) x := fun _ h => h.1
theorem diff_disj (x y : Bits n) : disj (diff x y) y := fun _ h => h.2
theorem inter_sub_left (x y : Bits n) : sub (inter x y) x := fun _ h => h.1
theorem inter_sub_right (x y : Bits n) : sub (inter x y) y := fun _ h => h.2

noncomputable def size (x : Bits n) : Nat := by
  classical
  exact (List.finRange n).countP (fun i => decide (x i))

private theorem count_le {α : Type} (p q : α → Bool) (l : List α)
    (h : ∀ i ∈ l, p i = true → q i = true) : l.countP p ≤ l.countP q := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have ht := ih (fun i hi => h i (List.mem_cons_of_mem _ hi))
    have ha := h a (by simp)
    rw [List.countP_cons, List.countP_cons]
    split <;> split <;> simp_all <;> omega

private theorem count_lt {α : Type} (p q : α → Bool) (l : List α)
    (h : ∀ i ∈ l, p i = true → q i = true)
    (hex : ∃ i ∈ l, p i = false ∧ q i = true) : l.countP p < l.countP q := by
  induction l with
  | nil => simp at hex
  | cons a l ih =>
    have htail : ∀ i ∈ l, p i = true → q i = true := fun i hi => h i (List.mem_cons_of_mem _ hi)
    have ha := h a (by simp)
    obtain ⟨i,hi,hpi,hqi⟩ := hex
    rw [List.mem_cons] at hi
    rw [List.countP_cons,List.countP_cons]
    rcases hi with rfl | hi
    · have hle := count_le p q l htail
      simp [hpi,hqi]; omega
    · have hlt := ih htail ⟨i,hi,hpi,hqi⟩
      split <;> split <;> simp_all <;> omega

theorem size_mono {x y : Bits n} (h : sub x y) : size x ≤ size y := by
  classical
  unfold size
  apply count_le
  intro i _ hi
  exact decide_eq_true (h i (of_decide_eq_true hi))

theorem size_lt {x y : Bits n} (h : sub x y) (hne : x ≠ y) : size x < size y := by
  classical
  have hw : ∃ i, ¬ x i ∧ y i := by
    apply Classical.byContradiction
    intro hn
    apply hne
    apply sub_antisymm h
    intro i hi
    apply Classical.byContradiction
    intro hx
    exact hn ⟨i,hx,hi⟩
  obtain ⟨i,hx,hy⟩ := hw
  unfold size
  apply count_lt
  · intro j _ hj; exact decide_eq_true (h j (of_decide_eq_true hj))
  · exact ⟨i,List.mem_finRange i,decide_eq_false hx,decide_eq_true hy⟩

-- Least score among any nonempty family (not an assumption of decidability).
theorem min_score {α : Type} (P : α → Prop) (score : α → Nat)
    (hex : ∃ a, P a) : ∃ a, P a ∧ ∀ b, P b → score a ≤ score b := by
  classical
  obtain ⟨a,ha⟩ := hex
  have h : ∀ k, (∃ x, P x ∧ score x = k) → ∃ a, P a ∧ ∀ b, P b → score a ≤ score b := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      rintro ⟨x,hx,hk⟩
      by_cases hmin : ∀ b, P b → score x ≤ score b
      · exact ⟨x,hx,hmin⟩
      · have hb : ∃ y, P y ∧ score y < score x := by
          apply Classical.byContradiction
          intro hno
          apply hmin
          intro y hy
          apply Nat.le_of_not_gt
          intro hlt
          exact hno ⟨y,hy,hlt⟩
        obtain ⟨y,hy,hylt⟩ := hb
        exact ih (score y) (by omega) ⟨y,hy,rfl⟩
  exact h (score a) ⟨a,ha,rfl⟩

def Up (E : Bits n → Prop) : Prop := ∀ x y, sub x y → E x → E y

def Atom (E : Bits n → Prop) (x : Bits n) : Prop :=
  E x ∧ ¬ ∃ p q, E p ∧ E q ∧ sub p x ∧ sub q x ∧ disj p q

def Fact (E : Bits n → Prop) (p x : Bits n) : Prop :=
  Atom E p ∧ sub p x ∧ (p=x ∨ E (diff x p))

def Div (E : Bits n → Prop) (p : Bits n) : Prop := Atom E p ∧ E (co p)

-- A factor atom is an atom which can occur in an actual decomposition,
-- not merely a coordinatewise-smaller atom.
theorem nonempty {E : Bits n → Prop} (he : ¬ E emp) {x : Bits n} (hx : E x) : ∃ i, x i := by
  classical
  apply Classical.byContradiction
  intro h
  apply he
  have eq : x=emp := by
    funext i; apply propext; exact ⟨fun hi => h ⟨i,hi⟩,False.elim⟩
  exact eq ▸ hx

theorem not_atom_split {E : Bits n → Prop} (up : Up E) {x : Bits n}
    (hx : E x) (hn : ¬ Atom E x) : ∃ a, E a ∧ sub a x ∧ E (diff x a) := by
  classical
  have h : ∃ p q, E p ∧ E q ∧ sub p x ∧ sub q x ∧ disj p q := by
    apply Classical.byContradiction
    intro h
    exact hn ⟨hx,h⟩
  obtain ⟨p,q,hp,hq,hpx,hqx,hpq⟩ := h
  exact ⟨p,hp,hpx,up q (diff x p) (sub_diff hqx (disj_symm hpq)) hq⟩

theorem fact_exists {E : Bits n → Prop} (up : Up E) (he : ¬ E emp)
    {x : Bits n} (hx : E x) : ∃ p, Fact E p x := by
  classical
  have h : ∀ k, ∀ x : Bits n, size x = k → E x → ∃ p, Fact E p x := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro x hk hx
      by_cases ha : Atom E x
      · exact ⟨x,ha,sub_refl x,Or.inl rfl⟩
      obtain ⟨a,ha,hax,har⟩ := not_atom_split up hx ha
      have hne : a ≠ x := by
        intro eq; subst a
        have e : diff x x = emp := by funext i; simp [diff,emp]
        exact he (e ▸ har)
      have hlt := size_lt hax hne
      obtain ⟨p,hp,hpa,_⟩ := ih (size a) (by omega) a rfl ha
      have hpx := sub_trans hpa hax
      have hsub : sub (diff x a) (diff x p) := by
        intro i hi; exact ⟨hi.1,fun hp => hi.2 (hpa i hp)⟩
      exact ⟨p,hp,hpx,Or.inr (up _ _ hsub har)⟩
  exact h (size x) x rfl hx

-- A coloring of divisor atoms is consistent with all cooccurrence edges.
-- Color values can be arbitrary, here encoded as natural component numbers.
def Consistent (E : Bits n → Prop) (col : Bits n → Nat) : Prop :=
  ∀ p q, Atom E p → Atom E q → disj p q → E (co (un p q)) → col p = col q

def NoTwo (E : Bits n → Prop) : Prop := ∀ x, Atom E x → ¬ Atom E (co x)

def SplitFact (E : Bits n → Prop) (p x : Bits n) : Prop := Fact E p x ∨ Fact E p (co x)

-- Opposite sides of an E/E split: a factor atom on each side must
-- cooccur; otherwise the two sides would themselves both be atoms.
theorem opposite {E : Bits n → Prop} {col : Bits n → Nat}
    (up : Up E) (hc : Consistent E col) (hn : NoTwo E)
    {p q x : Bits n} (hp : Fact E p x) (hq : Fact E q (co x)) : col p=col q := by
  obtain ⟨hpa,hpx,hpr⟩ := hp
  obtain ⟨hqa,hqx,hqr⟩ := hq
  have hd : disj p q := by intro i hi hqi; exact hqx i hqi (hpx i hi)
  rcases hpr with rfl | hr
  · rcases hqr with rfl | hr
    · exact False.elim (hn p hpa hqa)
    · apply hc p q hpa hqa hd
      apply up (diff (co p) q) _ _ hr
      intro i hi
      exact fun h => h.elim hi.1 hi.2
  · apply hc p q hpa hqa hd
    apply up (diff x p) _ _ hr
    intro i hi h
    exact h.elim hi.2 (fun hqi => hqx i hqi hi.1)

-- All factor atoms of either half of a split have one color.
theorem split_same {E : Bits n → Prop} {col : Bits n → Nat}
    (up : Up E) (he : ¬ E emp) (hc : Consistent E col) (hn : NoTwo E)
    {x p q : Bits n} (hx : E x) (hy : E (co x))
    (hp : SplitFact E p x) (hq : SplitFact E q x) : col p=col q := by
  rcases hp with hp | hp <;> rcases hq with hq | hq
  · obtain ⟨r,hr⟩ := fact_exists up he hy
    exact (opposite up hc hn hp hr).trans (opposite up hc hn hq hr).symm
  · exact opposite up hc hn hp hq
  · exact (opposite up hc hn hq hp).symm
  · obtain ⟨r,hr⟩ := fact_exists up he hx
    exact (opposite up hc hn hr hp).symm.trans (opposite up hc hn hr hq)

-- Factoring a subblock and leaving an E remainder gives a factor atom
-- of the whole block.
theorem fact_extend {E : Bits n → Prop} (up : Up E) {p a x : Bits n}
    (hp : Fact E p a) (hax : sub a x) (hr : E (diff x a)) : Fact E p x := by
  obtain ⟨hpa,hps,_⟩ := hp
  have hsub : sub (diff x a) (diff x p) := by
    intro i hi; exact ⟨hi.1,fun hpi => hi.2 (hps i hpi)⟩
  exact ⟨hpa,sub_trans hps hax,Or.inr (up _ _ hsub hr)⟩

theorem fact_larger {E : Bits n → Prop} (up : Up E) {p x y : Bits n}
    (hp : Fact E p x) (hn : ¬ Atom E x) (hxy : sub x y) : Fact E p y := by
  obtain ⟨ha,hs,hr⟩ := hp
  rcases hr with eq | hr
  · subst p; exact False.elim (hn ha)
  · have hsub : sub (diff x p) (diff y p) := by
      intro i hi; exact ⟨hxy i hi.1,hi.2⟩
    exact ⟨ha,sub_trans hs hxy,Or.inr (up _ _ hsub hr)⟩

-- A reducible block has a factor atom avoiding any one designated token.
theorem fact_avoid {E : Bits n → Prop} (up : Up E) (he : ¬ E emp)
    {x : Bits n} (hx : E x) (hn : ¬ Atom E x) (t : Fin n) :
    ∃ p, Fact E p x ∧ ¬ p t := by
  classical
  have h : ∃ a b, E a ∧ E b ∧ sub a x ∧ sub b x ∧ disj a b := by
    apply Classical.byContradiction
    intro h; exact hn ⟨hx,h⟩
  obtain ⟨a,b,ha,hb,hax,hbx,hd⟩ := h
  by_cases hat : a t
  · obtain ⟨p,hp⟩ := fact_exists up he hb
    have hbr : E (diff x b) := up a _ (sub_diff hax hd) ha
    exact ⟨p,fact_extend up hp hbx hbr,fun hpt => hd t hat (hp.2.1 t hpt)⟩
  · obtain ⟨p,hp⟩ := fact_exists up he ha
    have har : E (diff x a) := up b _ (sub_diff hbx (disj_symm hd)) hb
    exact ⟨p,fact_extend up hp hax har,fun hpt => hat (hp.2.1 t hpt)⟩

-- One-token transfer. Both before and after the transfer the two
-- halves must belong to E. The hard case is when x and the new
-- complement are atoms, making the other two halves reducible.
theorem split_step {E : Bits n → Prop} {col : Bits n → Nat}
    (up : Up E) (he : ¬ E emp) (hc : Consistent E col) (hn : NoTwo E)
    {x p q : Bits n} (t : Fin n) (hx : E x) (hy : E (co x))
    (hy' : E (co (ins x t)))
    (hp : SplitFact E p x) (hq : SplitFact E q (ins x t)) : col p=col q := by
  classical
  have hx' : E (ins x t) := up x _ (sub_ins x t) hx
  by_cases hxa : Atom E x
  · by_cases hya' : Atom E (co (ins x t))
    · have hxa' : ¬ Atom E (ins x t) := fun h => hn _ h hya'
      have hya : ¬ Atom E (co x) := hn _ hxa
      obtain ⟨r,hr,hrt⟩ := fact_avoid up he hx' hxa' t
      obtain ⟨s,hs,hst⟩ := fact_avoid up he hy hya t
      have hrx : sub r x := by
        intro i hi
        rcases hr.2.1 i hi with h | h
        · exact h
        · subst i; exact False.elim (hrt hi)
      have hsy' : sub s (co (ins x t)) := by
        intro i hi hj
        rcases hj with h | h
        · exact hs.2.1 i hi h
        · subst i; exact hst hi
      have hd : disj r s := by intro i hi hsi; exact hs.2.1 i hsi (hrx i hi)
      have hrem : E (diff (ins x t) r) := by
        rcases hr.2.2 with eq | hr'
        · exact False.elim (hxa' (eq ▸ hr.1))
        · exact hr'
      have hsub : sub (diff (ins x t) r) (co (un r s)) := by
        intro i hi hj
        exact hj.elim hi.2 (fun hsi => hsy' i hsi hi.1)
      have hlink := hc r s hr.1 hs.1 hd (up _ _ hsub hrem)
      exact (split_same up he hc hn hx hy hp (Or.inr hs)).trans
        (hlink.symm.trans (split_same up he hc hn hx' hy' (Or.inl hr) hq))
    · obtain ⟨r,hr⟩ := fact_exists up he hy'
      have hr' : Fact E r (co x) := fact_larger up hr hya' (sub_co (sub_ins x t))
      exact (split_same up he hc hn hx hy hp (Or.inr hr')).trans
        (split_same up he hc hn hx' hy' (Or.inr hr) hq)
  · obtain ⟨r,hr⟩ := fact_exists up he hx
    have hr' : Fact E r (ins x t) := fact_larger up hr hxa (sub_ins x t)
    exact (split_same up he hc hn hx hy hp (Or.inl hr)).trans
      (split_same up he hc hn hx' hy' (Or.inl hr') hq)

-- Monotone traversal of splits, decreasing the cardinality of the
-- untransferred tokens. Every disjoint pair of divisor atoms has one color.
theorem disjoint_div_color {E : Bits n → Prop} {col : Bits n → Nat}
    (up : Up E) (he : ¬ E emp) (hc : Consistent E col) (hn : NoTwo E)
    {p q : Bits n} (hp : Div E p) (hq : Div E q) (hd : disj p q) : col p=col q := by
  classical
  have traverse : ∀ k, ∀ x r : Bits n, size (diff (co q) x) = k →
      sub x (co q) → E x → SplitFact E r x → col r=col q := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro x r hk hs hx hr
      have hqx : sub q (co x) := by
        intro i hi hxi; exact hs i hxi hi
      have hy : E (co x) := up q _ hqx hq.1.1
      by_cases eq : x=co q
      · subst x
        have hqf : Fact E q (co (co q)) := by
          rw [co_co]; exact ⟨hq.1,sub_refl q,Or.inl rfl⟩
        exact split_same up he hc hn hx hy hr (Or.inr hqf)
      · have hex : ∃ t, ¬ x t ∧ ¬ q t := by
          apply Classical.byContradiction
          intro hno
          apply eq
          apply sub_antisymm hs
          intro i hi
          apply Classical.byContradiction
          intro hxi
          exact hno ⟨i,hxi,hi⟩
        obtain ⟨t,htx,htq⟩ := hex
        have hs' : sub (ins x t) (co q) := by
          intro i hi; rcases hi with h | h
          · exact hs i h
          · subst i; exact htq
        have hx' : E (ins x t) := up x _ (sub_ins x t) hx
        have hy' : E (co (ins x t)) := by
          apply up q _ _ hq.1.1
          intro i hi h; exact hs' i h hi
        obtain ⟨s,hss⟩ := fact_exists up he hx'
        have hsub : sub (diff (co q) (ins x t)) (diff (co q) x) := by
          intro i hi; exact ⟨hi.1,fun hxi => hi.2 (Or.inl hxi)⟩
        have hne : diff (co q) (ins x t) ≠ diff (co q) x := by
          intro e
          have h : diff (co q) x t := ⟨htq,htx⟩
          rw [← e] at h
          exact h.2 (Or.inr rfl)
        have hlt := size_lt hsub hne
        exact (split_step up he hc hn t hx hy hy' hr (Or.inl hss)).trans
          (ih (size (diff (co q) (ins x t))) (by omega) (ins x t) s rfl hs' hx' (Or.inl hss))
  exact traverse _ p p rfl hd hp.1.1 (Or.inl ⟨hp.1,sub_refl p,Or.inl rfl⟩)

-- A factor atom of the complement of a divisor atom gives a second,
-- disjoint divisor atom of the same color.
theorem companion {E : Bits n → Prop} {col : Bits n → Nat}
    (up : Up E) (he : ¬ E emp) (hc : Consistent E col) (hn : NoTwo E)
    {a : Bits n} (ha : Div E a) : ∃ c, Div E c ∧ col c=col a ∧ disj c a := by
  obtain ⟨c,hc'⟩ := fact_exists up he ha.2
  have hd : disj c a := hc'.2.1
  have hca : Div E c := ⟨hc'.1,up a _ (disj_symm hd) ha.1.1⟩
  exact ⟨c,hca,disjoint_div_color up he hc hn hca ha hd,hd⟩

-- Extract two disjoint atoms from a reducible block.
theorem two_atoms_below {E : Bits n → Prop} (up : Up E) (he : ¬ E emp)
    {x : Bits n} (hx : E x) (hn : ¬ Atom E x) :
    ∃ p q, Atom E p ∧ Atom E q ∧ sub p x ∧ sub q x ∧ disj p q := by
  obtain ⟨a,ha,hax,hr⟩ := not_atom_split up hx hn
  obtain ⟨p,hp⟩ := fact_exists up he ha
  obtain ⟨q,hq⟩ := fact_exists up he hr
  have hpx := sub_trans hp.2.1 hax
  have hqx := sub_trans hq.2.1 (diff_sub x a)
  have hd : disj p q := by
    intro i hi hqi; exact (hq.2.1 i hqi).2 (hp.2.1 i hi)
  exact ⟨p,q,hp.1,hq.1,hpx,hqx,hd⟩

-- If every eligible atom below a block has at least the intersection
-- score of the whole block, a nonempty scored region prevents splitting.
theorem atomic_by_min {E : Bits n → Prop} {col : Bits n → Nat}
    (up : Up E) (he : ¬ E emp) (hc : Consistent E col)
    {x partner d : Bits n} (hx : E x) (hp : Div E partner)
    (hs : sub partner (co x)) (hmeet : ∃ i, inter x d i)
    (hmin : ∀ a, Div E a → col a=col partner → sub a x →
      size (inter x d) ≤ size (inter a d)) : Atom E x := by
  classical
  by_cases h : Atom E x
  · exact h
  obtain ⟨a,b,ha,hb,hax,hbx,hd⟩ := two_atoms_below up he hx h
  have hap : disj a partner := by intro i hi hpi; exact hs i hpi (hax i hi)
  have hbp : disj b partner := by intro i hi hpi; exact hs i hpi (hbx i hi)
  have hadiv : Div E a := ⟨ha,up b _ (disj_symm hd) hb.1⟩
  have hbdiv : Div E b := ⟨hb,up a _ hd ha.1⟩
  have harem : E (co (un a partner)) := by
    apply up b _ _ hb.1
    intro i hi hj
    exact hj.elim (fun h => hd i h hi) (hbp i hi)
  have hbrem : E (co (un b partner)) := by
    apply up a _ _ ha.1
    intro i hi hj
    exact hj.elim (hd i hi) (hap i hi)
  have ham := hmin a hadiv (hc a partner ha hp.1 hap harem) hax
  have hbm := hmin b hbdiv (hc b partner hb hp.1 hbp hbrem) hbx
  have eq_a : inter a d = inter x d := by
    apply Classical.byContradiction
    intro hn
    have hsub : sub (inter a d) (inter x d) := fun i hi => ⟨hax i hi.1,hi.2⟩
    have hlt := size_lt hsub hn
    omega
  have eq_b : inter b d = inter x d := by
    apply Classical.byContradiction
    intro hn
    have hsub : sub (inter b d) (inter x d) := fun i hi => ⟨hbx i hi.1,hi.2⟩
    have hlt := size_lt hsub hn
    omega
  obtain ⟨i,hi⟩ := hmeet
  have hai : inter a d i := by rw [eq_a]; exact hi
  have hbi : inter b d i := by rw [eq_b]; exact hi
  exact False.elim (hd i hai.1 hbi.1)

-- MAIN THEOREM: in the absence of an atomic bipartition, every coloring
-- consistent with cooccurrence is constant on all divisor atoms.
theorem connected_colors {E : Bits n → Prop} {col : Bits n → Nat}
    (up : Up E) (he : ¬ E emp) (hc : Consistent E col) (hn : NoTwo E)
    {a0 b0 : Bits n} (ha0 : Div E a0) (hb0 : Div E b0) : col a0=col b0 := by
  classical
  apply Classical.byContradiction
  intro hneq
  obtain ⟨d2,hd2,hcd2,hdd⟩ := companion up he hc hn hb0
  let d1 := b0
  let A : Bits n → Prop := fun p => Div E p ∧ col p=col a0
  have meet : ∀ p, A p → ∀ d, Div E d → col d=col b0 → ∃ i, inter p d i := by
    intro p hp d hd hcd
    apply Classical.byContradiction
    intro hno
    have hdj : disj p d := by intro i hi hdi; exact hno ⟨i,hi,hdi⟩
    exact hneq (hp.2.symm.trans ((disjoint_div_color up he hc hn hp.1 hd hdj).trans hcd))
  obtain ⟨a,ha,hmin_a⟩ := min_score A (fun p => size (inter p d1)) ⟨a0,ha0,rfl⟩
  obtain ⟨c0,hc0,hcc0,hdc0⟩ := companion up he hc hn ha.1
  let C : Bits n → Prop := fun p => A p ∧ disj p a
  obtain ⟨c,hc',hmin_c⟩ := min_score C (fun p => size (inter p d2))
    ⟨c0,⟨hc0,hcc0.trans ha.2⟩,hdc0⟩
  let x := un a (diff d2 c)
  have hax : sub a x := sub_un_left _ _
  have hcy : sub c (co x) := by
    intro i hi hj
    exact hj.elim (hc'.2 i hi) (fun h => h.2 hi)
  have hx : E x := up a _ hax ha.1.1.1
  have hy : E (co x) := up c _ hcy hc'.1.1.1.1
  have eq1 : inter x d1 = inter a d1 := by
    funext i; apply propext
    constructor
    · intro hi
      refine ⟨?_,hi.2⟩
      rcases hi.1 with h | h
      · exact h
      · exact False.elim (hdd i h.1 hi.2)
    · intro hi; exact ⟨hax i hi.1,hi.2⟩
  have eq2 : inter (co x) d2 = inter c d2 := by
    funext i; apply propext
    constructor
    · intro hi
      refine ⟨?_,hi.2⟩
      apply Classical.byContradiction
      intro hno
      exact hi.1 (Or.inr ⟨hi.2,hno⟩)
    · intro hi; exact ⟨hcy i hi.1,hi.2⟩
  have hmeet1 : ∃ i, inter x d1 i := by
    rw [eq1]; exact meet a ha d1 hb0 rfl
  have hmeet2 : ∃ i, inter (co x) d2 i := by
    rw [eq2]; exact meet c hc'.1 d2 hd2 hcd2
  have hxa : Atom E x := by
    apply atomic_by_min up he hc hx hc'.1.1 hcy hmeet1
    intro p hp hpc _
    rw [eq1]
    exact hmin_a p ⟨hp,hpc.trans hc'.1.2⟩
  have hax' : sub a (co (co x)) := by rw [co_co]; exact hax
  have hya : Atom E (co x) := by
    apply atomic_by_min up he hc hy ha.1 hax' hmeet2
    intro p hp hpa hpy
    rw [eq2]
    have hpdisj : disj p a := by intro i hi hai; exact hpy i hi (hax i hai)
    exact hmin_c p ⟨⟨hp,hpa.trans ha.2⟩,hpdisj⟩
  exact hn x hxa hya

-- Direct statement of the finite combinatorial result. No connectivity,
-- atom-existence, or minimal-score lemma is assumed as an axiom.
theorem two_atom_partition_of_distinct_colors {E : Bits n → Prop} {col : Bits n → Nat}
    (up : Up E) (he : ¬ E emp) (hc : Consistent E col)
    (a b : Bits n) (ha : Div E a) (hb : Div E b) (hd : col a ≠ col b) :
    ∃ x, Atom E x ∧ Atom E (co x) := by
  classical
  apply Classical.byContradiction
  intro hno
  have hn : NoTwo E := fun x hx hy => hno ⟨x,hx,hy⟩
  exact hd (connected_colors up he hc hn ha hb)

#print axioms BettiToken28.fact_exists
#print axioms BettiToken28.split_step
#print axioms BettiToken28.disjoint_div_color
#print axioms BettiToken28.atomic_by_min
#print axioms BettiToken28.two_atom_partition_of_distinct_colors

end BettiToken28
