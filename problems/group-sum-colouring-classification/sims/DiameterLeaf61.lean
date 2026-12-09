import Std

/-! Exact arithmetic of the leaf-budget extremal level-count model.
A state is the count of vertices on the current minority level and the
remaining allowed branching surplus on majority vertices.  The rooted-tree
reduction, graph construction, and Abelian-group counting are analytic. -/
namespace DiameterLeaf61

structure State where
  count : Nat
  fuel : Nat
  deriving Repr, DecidableEq

def Dom (a b : State) : Prop :=
  a.count <= b.count /\ a.count + a.fuel <= b.count + b.fuel

def greedy (base cap fuel : Nat) : State :=
  let c := min cap (base + fuel)
  { count := c, fuel := base + fuel - c }

theorem greedy_total (m c f : Nat) :
    (greedy m c f).count + (greedy m c f).fuel = m + f := by
  have h := Nat.min_le_right c (m+f)
  simp only [greedy]
  omega

theorem greedy_at_least_base (m c f : Nat) (h : m <= c) :
    m <= (greedy m c f).count := by
  exact Nat.le_min.mpr ⟨h, by omega⟩

theorem greedy_monotone {m n c d f g : Nat}
    (hc : c <= d) (ht : m+f <= n+g) :
    Dom (greedy m c f) (greedy n d g) := by
  constructor
  · exact Nat.le_min.mpr ⟨Nat.le_trans (Nat.min_le_left _ _) hc,
      Nat.le_trans (Nat.min_le_right _ _) ht⟩
  · rw [greedy_total, greedy_total]
    exact ht

theorem greedy_dominates_step {m M c C f F e z : Nat}
    (hc : c <= C) (ht : m+f <= M+F)
    (he : e <= f) (hz : z <= c) (hb : z <= m+e) :
    Dom ⟨z, f-e⟩ (greedy M C F) := by
  constructor
  · change z <= min C (M+F)
    exact Nat.le_min.mpr ⟨Nat.le_trans hz hc, by omega⟩
  · change z + (f-e) <= (greedy M C F).count + (greedy M C F).fuel
    rw [greedy_total]
    omega

theorem scale_dom {a b : State} (q : Nat) (hq : 1 <= q) (h : Dom a b) :
    q*a.count <= q*b.count /\ q*a.count + a.fuel <= q*b.count + b.fuel := by
  refine ⟨Nat.mul_le_mul_left q h.1, ?_⟩
  have hm := Nat.mul_le_mul_left (q-1) h.1
  have hqa : q = q-1+1 := by omega
  calc
    q*a.count+a.fuel = (q-1)*a.count + (a.count+a.fuel) := by
      conv => lhs; rw [hqa, Nat.add_mul, Nat.one_mul]
      omega
    _ <= (q-1)*b.count + (b.count+b.fuel) := Nat.add_le_add hm h.2
    _ = q*b.count+b.fuel := by
      conv => rhs; rw [hqa, Nat.add_mul, Nat.one_mul]
      omega

def next (q : Nat) (s : State) : State :=
  greedy (q*s.count) (q*(q*s.count)) s.fuel

theorem next_mono {a b : State} {q : Nat} (hq : 1 <= q) (h : Dom a b) :
    Dom (next q a) (next q b) := by
  have hs := scale_dom q hq h
  exact greedy_monotone (Nat.mul_le_mul_left q hs.1) hs.2

def tailGreedy (q : Nat) (s : State) : Nat -> Nat
  | 0 => s.count
  | t+1 => s.count + tailGreedy q (next q s) t

theorem tail_mono {q : Nat} (hq : 1 <= q) (t : Nat) {a b : State} (h : Dom a b) :
    tailGreedy q a t <= tailGreedy q b t := by
  induction t generalizing a b with
  | zero => exact h.1
  | succ t ih =>
    exact Nat.add_le_add h.1 (ih (next_mono hq h))

/-! A feasible chain allows unused slots, deficient minority degrees,
majority-branching costs, and unused budget.  Its total counts every minority
level, not just the final one. -/
inductive Chain (q : Nat) : State -> Nat -> Nat -> Prop where
  | stop (s : State) : Chain q s 0 s.count
  | step (s : State) (e z t total : Nat)
      (he : e <= s.fuel) (hz : z <= q*(q*s.count))
      (hb : z <= q*s.count+e)
      (h : Chain q ⟨z,s.fuel-e⟩ t total) :
      Chain q s (t+1) (s.count+total)

theorem chain_upper {q : Nat} (hq : 1 <= q) {s : State} {t total : Nat}
    (h : Chain q s t total) {g : State} (hd : Dom s g) :
    total <= tailGreedy q g t := by
  induction h generalizing g with
  | stop s => exact hd.1
  | step s e z t total he hz hb h ih =>
    have hs := scale_dom q hq hd
    have hn : Dom ⟨z,s.fuel-e⟩ (next q g) :=
      greedy_dominates_step (Nat.mul_le_mul_left q hs.1) hs.2 he hz hb
    exact Nat.add_le_add hd.1 (ih hn)

theorem next_is_feasible {q : Nat} (hq : 1 <= q) (s : State) :
    let m := q*s.count
    let n := next q s
    ∃ e : Nat, e <= s.fuel /\ n.count <= q*m /\
      n.count <= m+e /\ n.fuel = s.fuel-e := by
  dsimp only
  have hm : q*s.count <= q*(q*s.count) := by
    have h := Nat.mul_le_mul_right (q*s.count) hq
    simpa using h
  have hbase := greedy_at_least_base (q*s.count) (q*(q*s.count)) s.fuel hm
  have hcap : (next q s).count <= q*(q*s.count) := Nat.min_le_left _ _
  have htot := greedy_total (q*s.count) (q*(q*s.count)) s.fuel
  change (next q s).count + (next q s).fuel = q*s.count+s.fuel at htot
  change q*s.count <= (next q s).count at hbase
  refine ⟨(next q s).count-q*s.count, ?_, hcap, ?_, ?_⟩ <;> omega

theorem greedy_chain {q : Nat} (hq : 1 <= q) (s : State) (t : Nat) :
    Chain q s t (tailGreedy q s t) := by
  induction t generalizing s with
  | zero => exact Chain.stop s
  | succ t ih =>
    obtain ⟨e, he, hc, hb, hf⟩ := next_is_feasible hq s
    have hs : (⟨(next q s).count, s.fuel-e⟩ : State) = next q s := by
      cases h : next q s with
      | mk count fuel => simp_all
    have hc' : Chain q ⟨(next q s).count,s.fuel-e⟩ t
          (tailGreedy q (next q s) t) := by rw [hs]; exact ih _
    exact Chain.step s e (next q s).count t _ he hc hb hc'

/-! First levels for the two possible center colours. -/
def startA (q E : Nat) : State := greedy 2 (q+1) E

def startBnext (q E : Nat) : State := greedy (q+1) (q*(q+1)) E

def capA (q E : Nat) : Nat -> Nat
  | 0 => 0
  | t+1 => tailGreedy q (startA q E) t

def capB (q E : Nat) : Nat -> Nat
  | 0 => 1
  | t+1 => 1 + tailGreedy q (startBnext q E) t

theorem startA_ge2 {q : Nat} (hq : 2 <= q) (E : Nat) :
    2 <= (startA q E).count := greedy_at_least_base 2 (q+1) E (by omega)

theorem odd_center {q : Nat} (hq : 2 <= q) (E t : Nat) :
    capA q E t <= capB q E t := by
  cases t with
  | zero => simp [capA, capB]
  | succ t =>
    have hcap : q+1 <= q*(q+1) := by
      have hm := Nat.mul_le_mul_right (q+1) (show 1 <= q by omega)
      simpa using hm
    have hd : Dom (startA q E) (startBnext q E) :=
      greedy_monotone hcap (by omega)
    have hm := tail_mono (show 1 <= q by omega) t hd
    simp only [capA, capB]
    omega

theorem even_center {q : Nat} (hq : 2 <= q) (E t : Nat) :
    capB q E t <= capA q E (t+1) := by
  have ha := startA_ge2 hq E
  cases t with
  | zero => simpa [capA, capB, tailGreedy] using Nat.le_trans (by decide : 1 <= 2) ha
  | succ t =>
    have ht := greedy_total 2 (q+1) E
    change (startA q E).count + (startA q E).fuel = 2+E at ht
    have hmul := Nat.mul_le_mul_left q ha
    have hm : q+1 <= q*(startA q E).count := by
      rw [Nat.mul_succ, Nat.mul_one] at hmul
      omega
    have hsurplus : (q-1)*(startA q E).count >= q-1 := by
      simpa using Nat.mul_le_mul_left (q-1) (show 1 <= (startA q E).count by omega)
    have hqeq : q = q-1+1 := by omega
    have hsum : q+1+E <= q*(startA q E).count+(startA q E).fuel := by
      calc
        q+1+E <= (q-1)*(startA q E).count + ((startA q E).count+(startA q E).fuel) := by omega
        _ = ((q-1)+1)*(startA q E).count+(startA q E).fuel := by
          rw [Nat.add_mul, Nat.one_mul]
          omega
        _ = q*(startA q E).count+(startA q E).fuel := by
          rw [Nat.sub_add_cancel (show 1 <= q by omega)]
    have hd : Dom (startBnext q E) (next q (startA q E)) :=
      greedy_monotone (Nat.mul_le_mul_left q hm) hsum
    have htail := tail_mono (show 1 <= q by omega) t hd
    simp only [capA, capB, tailGreedy]
    omega


/-! The two literal initial-level models.  The A-root count is at most
2 + its branching surplus, and the B-root first transition has D slots,
not q slots.  The maxima are attained in these models. -/
inductive ALevels (q E : Nat) : Nat -> Nat -> Prop where
  | empty : ALevels q E 0 0
  | levels (e z t total : Nat) (he : e <= E) (hc : z <= q+1)
      (hb : z <= 2+e) (h : Chain q ⟨z,E-e⟩ t total) :
      ALevels q E (t+1) total

inductive BLevels (q E : Nat) : Nat -> Nat -> Prop where
  | single : BLevels q E 0 1
  | levels (e z t total : Nat) (he : e <= E) (hc : z <= q*(q+1))
      (hb : z <= q+1+e) (h : Chain q ⟨z,E-e⟩ t total) :
      BLevels q E (t+1) (1+total)

theorem greedy_feasible {m c E : Nat} (h : m <= c) :
    ∃ e : Nat, e <= E /\ (greedy m c E).count <= c /\
      (greedy m c E).count <= m+e /\
      (greedy m c E).fuel = E-e := by
  have hb := greedy_at_least_base m c E h
  have hc : (greedy m c E).count <= c := Nat.min_le_left _ _
  have ht := greedy_total m c E
  refine ⟨(greedy m c E).count-m, ?_, hc, ?_, ?_⟩ <;> omega

theorem ALevels_upper {q E t total : Nat} (hq : 2 <= q)
    (h : ALevels q E t total) : total <= capA q E t := by
  cases h with
  | empty => exact Nat.le_refl _
  | levels e z t total he hc hb h =>
    have hd : Dom ⟨z,E-e⟩ (startA q E) :=
      greedy_dominates_step (Nat.le_refl _) (Nat.le_refl _) he hc hb
    exact chain_upper (show 1 <= q by omega) h hd

theorem BLevels_upper {q E t total : Nat} (hq : 2 <= q)
    (h : BLevels q E t total) : total <= capB q E t := by
  cases h with
  | single => exact Nat.le_refl _
  | levels e z t total he hc hb h =>
    have hd : Dom ⟨z,E-e⟩ (startBnext q E) :=
      greedy_dominates_step (Nat.le_refl _) (Nat.le_refl _) he hc hb
    exact Nat.add_le_add_left (chain_upper (show 1 <= q by omega) h hd) 1

theorem ALevels_attained {q : Nat} (hq : 2 <= q) (E t : Nat) :
    ALevels q E t (capA q E t) := by
  cases t with
  | zero => exact ALevels.empty
  | succ t =>
    obtain ⟨e, he, hc, hb, hf⟩ := greedy_feasible (m := 2) (c := q+1) (E := E) (by omega)
    change (startA q E).count <= q+1 at hc
    change (startA q E).count <= 2+e at hb
    change (startA q E).fuel = E-e at hf
    have hs : (⟨(startA q E).count,E-e⟩ : State) = startA q E := by
      cases h : startA q E with
      | mk count fuel => simp_all
    -- Keep the total in its original form to match the theorem statement.
    have h' : Chain q ⟨(startA q E).count,E-e⟩ t
          (tailGreedy q (startA q E) t) := by rw [hs]; exact greedy_chain (show 1 <= q by omega) _ _
    exact ALevels.levels e _ t _ he hc hb h'

theorem BLevels_attained {q : Nat} (hq : 2 <= q) (E t : Nat) :
    BLevels q E t (capB q E t) := by
  cases t with
  | zero => exact BLevels.single
  | succ t =>
    have hcap : q+1 <= q*(q+1) := by
      have hm := Nat.mul_le_mul_right (q+1) (show 1 <= q by omega)
      simpa using hm
    obtain ⟨e, he, hc, hb, hf⟩ := greedy_feasible (E := E) hcap
    change (startBnext q E).count <= q*(q+1) at hc
    change (startBnext q E).count <= q+1+e at hb
    change (startBnext q E).fuel = E-e at hf
    have hs : (⟨(startBnext q E).count,E-e⟩ : State) = startBnext q E := by
      cases h : startBnext q E with
      | mk count fuel => simp_all
    have h' : Chain q ⟨(startBnext q E).count,E-e⟩ t
          (tailGreedy q (startBnext q E) t) := by rw [hs]; exact greedy_chain (show 1 <= q by omega) _ _
    exact BLevels.levels e _ t _ he hc hb h'

/-! Model both center colours and both radius parities.  The indexed t is
half the radius (rounded down), with an extra B-level for odd radii. -/
theorem odd_radius_exact {q : Nat} (hq : 2 <= q) (E t : Nat) :
    (∀ n, ALevels q E t n ∨ BLevels q E t n → n <= capB q E t) /\
    BLevels q E t (capB q E t) := by
  constructor
  · intro n h
    cases h with
    | inl ha => exact Nat.le_trans (ALevels_upper hq ha) (odd_center hq E t)
    | inr hb => exact BLevels_upper hq hb
  · exact BLevels_attained hq E t

theorem even_radius_exact {q : Nat} (hq : 2 <= q) (E t : Nat) :
    (∀ n, ALevels q E (t+1) n ∨ BLevels q E t n → n <= capA q E (t+1)) /\
    ALevels q E (t+1) (capA q E (t+1)) := by
  constructor
  · intro n h
    cases h with
    | inl ha => exact ALevels_upper hq ha
    | inr hb => exact Nat.le_trans (BLevels_upper hq hb) (even_center hq E t)
  · exact ALevels_attained hq E (t+1)

/-! Geometric capacity and exact order arithmetic. -/
def geom (q : Nat) : Nat -> Nat
  | 0 => 0
  | r+1 => q*geom q r+1

theorem geom_identity (k r : Nat) : k*geom (k+1) r+1 = (k+1)^r := by
  induction r with
  | zero => simp [geom]
  | succ r ih =>
    calc
      k*geom (k+1) (r+1)+1 = (k+1)*(k*geom (k+1) r+1) := by
        simp only [geom, Nat.mul_add, Nat.mul_one, Nat.add_mul]
        simp only [Nat.one_mul]
        omega
      _ = (k+1)^(r+1) := by rw [ih, Nat.pow_succ, Nat.mul_comm]

def minorityMin (k j : Nat) : Nat := (j-2)/k+1

theorem minority_rounding {k j : Nat} (hk : 0 < k) (hj : 2 <= j) :
    let b := minorityMin k j
    0 < b /\ k*(b-1)+1 < j /\ j <= k*b+1 /\ k*b+1-j < k := by
  dsimp [minorityMin]
  have hm := Nat.mod_lt (j-2) hk
  have hd := Nat.mod_add_div (j-2) k
  rw [Nat.mul_add, Nat.mul_one]
  generalize (j-2)/k = x at *
  generalize (j-2)%k = y at *
  omega

theorem minority_minimal {k j b : Nat} (hk : 0 < k) (hj : 2 <= j)
    (h : j <= k*b+1) : minorityMin k j <= b := by
  obtain ⟨hp, hl, hu, hs⟩ := minority_rounding hk hj
  by_cases hn : minorityMin k j <= b
  · exact hn
  · have hb : b <= minorityMin k j-1 := by omega
    have hm := Nat.mul_le_mul_left k hb
    omega

theorem geometric_threshold {k j r : Nat} (hk : 0 < k) (hj : 2 <= j) :
    minorityMin k j <= geom (k+1) r ↔ j <= (k+1)^r := by
  rw [← geom_identity k r]
  constructor
  · intro h
    have hm := Nat.mul_le_mul_left k h
    have hu := (minority_rounding hk hj).2.2.1
    omega
  · exact minority_minimal hk hj

#print axioms greedy_total
#print axioms greedy_dominates_step
#print axioms scale_dom
#print axioms chain_upper
#print axioms greedy_chain
#print axioms odd_center
#print axioms even_center
#print axioms ALevels_upper
#print axioms BLevels_upper
#print axioms ALevels_attained
#print axioms BLevels_attained
#print axioms odd_radius_exact
#print axioms even_radius_exact
#print axioms geom_identity
#print axioms minority_rounding
#print axioms minority_minimal
#print axioms geometric_threshold

end DiameterLeaf61
