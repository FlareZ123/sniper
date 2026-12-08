import MeteredCluster18

namespace MeteredRun18
open MeteredCluster18

/-- The earlier of two different parked positions is occupied at the same
    column by an earlier label in the trace choosing the later position.
    No equality of the two active-label sets is needed. -/
theorem earlier_choice_parent {keep : Nat → Prop} {a b pref x y : Nat → Nat}
    {k S : Nat} (hx : Trace keep a pref x) (hy : Trace keep b pref y)
    (boundsA : ∀ r, a r ≤ S) (boundsB : ∀ r, b r ≤ S)
    (hk : keep k) (hne : x k ≠ y k) :
    ∃ r, keep r ∧ r < k ∧ k-r ≤ S ∧
      (x r = min (x k) (y k) ∨ y r = min (x k) (y k)) := by
  obtain ⟨_, hxle, _, hxblock⟩ := hx k hk
  obtain ⟨_, hyle, _, hyblock⟩ := hy k hk
  rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
  · obtain ⟨r, hr, ha, he⟩ := hyblock (x k) hxle hlt
    exact ⟨r, hr, ha.1, Nat.le_trans ha.2 (boundsB r), Or.inr (by simpa [Nat.min_eq_left (Nat.le_of_lt hlt)] using he)⟩
  · obtain ⟨r, hr, ha, he⟩ := hxblock (y k) hyle hgt
    exact ⟨r, hr, ha.1, Nat.le_trans ha.2 (boundsA r), Or.inl (by simpa [Nat.min_eq_right (Nat.le_of_lt hgt)] using he)⟩

/-- Every bottom cell of a maximal vertical run in the union of two traces
    contains a primary (larger/common) choice.  This holds even with
    coincident cells from arbitrarily many labels and non-FIFO lifetimes. -/
theorem primary_at_bottom {keep : Nat → Prop} {a b pref x y : Nat → Nat}
    {S row col : Nat} (hs : 0 < S)
    (hx : Trace keep a pref x) (hy : Trace keep b pref y)
    (boundsA : ∀ r, a r ≤ S) (boundsB : ∀ r, b r ≤ S)
    (noPrev : ∀ r, keep r → r/S + 1 = row → x r ≠ col ∧ y r ≠ col) :
    ∀ k, keep k → k/S = row → (x k = col ∨ y k = col) →
      ∃ r, keep r ∧ r/S = row ∧ max (x r) (y r) = col := by
  intro k
  induction k using Nat.strongRecOn with
  | ind k ih =>
    intro hk hrow hcell
    by_cases hmax : max (x k) (y k) = col
    · exact ⟨k, hk, hrow, hmax⟩
    have hne : x k ≠ y k := by
      intro he
      rcases hcell with h | h
      · exact hmax (by simp [← he, h])
      · exact hmax (by simp [he, h])
    have hmin : min (x k) (y k) = col := by
      rcases hcell with h | h
      · have hxle : x k ≤ y k := by
          by_cases hle : x k ≤ y k
          · exact hle
          · exact False.elim (hmax (by rw [Nat.max_eq_left (by omega), h]))
        rw [Nat.min_eq_left hxle, h]
      · have hyle : y k ≤ x k := by
          by_cases hle : y k ≤ x k
          · exact hle
          · exact False.elim (hmax (by rw [Nat.max_eq_right (by omega), h]))
        rw [Nat.min_eq_right hyle, h]
    obtain ⟨r, hr, hlt, hgap, hparent⟩ := earlier_choice_parent hx hy boundsA boundsB hk hne
    rw [hmin] at hparent
    have hadj := slab_adjacent hs hlt hgap
    by_cases hrowr : r/S = row
    · exact ih r hlt hr hrowr hparent
    · have hprev : r/S+1=row := by omega
      have hbad := noPrev r hr hprev
      exact False.elim (hparent.elim hbad.1 hbad.2)

/-- A bottom-primary representative can serve only one cell. This is the
    injection underlying the vertical-run and distinct-column bound. -/
theorem primary_cell_injective {x y : Nat → Nat} {S k row1 col1 row2 col2 : Nat}
    (h1 : k/S = row1 ∧ max (x k) (y k) = col1)
    (h2 : k/S = row2 ∧ max (x k) (y k) = col2) :
    (row1,col1) = (row2,col2) := by
  rw [← h1.1, ← h2.1, ← h1.2, ← h2.2]

/-- At the one affected arrival the shorter schedule's new site is no later,
    and any gain requires two later distinct mismatches, for any lifetime
    extension d up to S (not just adjacent uniform meters). -/
theorem arbitrary_lifetime_gain {d j k n : Nat} {a b pref x y : Nat → Nat}
    {rel : Nat → Nat → Prop}
    (hd : 1 ≤ d) (ha : a j = d-1) (hb : b j = d)
    (other : ∀ r, r ≠ j → a r = b r)
    (hx : Trace (fun _ => True) a pref x)
    (hy : Trace (fun _ => True) b pref y)
    (trans : ∀ u v w, rel u v → rel v w → rel u w)
    (linkA : ∀ r k, Alive a r k → pref k ≤ x r → x r < x k → rel r k)
    (linkB : ∀ r k, Alive b r k → pref k ≤ y r → y r < y k → rel r k)
    (fail : n < x k) (succ : ∀ r, r ≤ k → y r ≤ n) :
    ∃ h, j+d < h ∧ h < k ∧ x (j+d) ≠ y (j+d) ∧ x h ≠ y h ∧
      rel j (j+d) ∧ rel j h ∧ rel j k :=
  gain_four_labels hd ha hb other hx hy trans linkA linkB fail succ

/-- Elementary arithmetic for the quantitative count comparison. The balance
    and the two normalized count inequalities imply a strict reduction. -/
theorem quantitative_count {a b g l n S : Nat} (hn : 0 < n) (ha : 0 < a)
    (_hs : 1024*S ≤ n) (balance : b + l = a + g)
    (gain : 200*n*n*g ≤ b)
    (loss : 20*n*n*l ≥ 19*a) : b < a := by
  by_cases h : b < a
  · exact h
  exfalso
  have hlg : l ≤ g := by omega
  have hcg : 19*a ≤ 20*n*n*g := Nat.le_trans loss (Nat.mul_le_mul_left (20*n*n) hlg)
  have heq : 200*n*n*g = 10*(20*n*n*g) := by
    change (10*20)*n*n*g = 10*(20*n*n*g)
    ac_rfl
  rw [heq] at gain
  have hbg : b ≤ a + g := by omega
  have hpos : 1 ≤ 20*n*n := by
    have := Nat.mul_pos (Nat.mul_pos (by decide : 0 < 20) hn) hn
    omega
  have hgg : g ≤ 20*n*n*g := by simpa using Nat.mul_le_mul_right g hpos
  omega

-- Exact scalar verification uses ordinary kernel reduction, not native_decide.
def fac : Nat → Nat
  | 0 => 1
  | k+1 => (k+1) * fac k

def C : Nat := 1024
def d : Nat := C-2
def K : Nat := 817
def L : Nat := 192
def Q : Nat := L+1

def lowDen : Nat := fac (L-2) * d^(L-2)
def lowNum : Nat := (List.range (L-3)).foldl (fun acc h =>
  let q := h+4
  acc + (q-1)^q * min ((2*q)^(q-2)) (q^(q-1)) * (fac (L-2) / fac (q-2)) * d^(L-q)) 0

def tailNum : Nat := Q^6 * K^Q
def tailDen : Nat := 50 * d^(Q-3) * (Q^3*d - (Q+1)^3*K)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem gain_scalar :
    200 * C^2 * (lowNum * tailDen + tailNum * lowDen) < d^2 * lowDen * tailDen := by
  decide

theorem tail_positive : (Q+1)^3*K < Q^3*d := by decide

-- Single-trace nonsingleton and boundary-cell bounds, common denominators.
def tagLowDen : Nat := fac 9 * d^9
def tagLowNum : Nat := (List.range 9).foldl (fun acc h =>
  let q := h+2
  acc + (2*q)^(2*q-2) * (fac 9 / fac (q-1)) * d^(10-q)) 0

def tagTailNum : Nat := 11^2 * 99^11
def tagTailDen : Nat := d^9 * (11*d - 12*99)
def cellLowDen : Nat := fac 10 * d^10
def cellLowNum : Nat := (List.range 10).foldl (fun acc h =>
  let q := h+1
  acc + (2*q*q)^q * (fac 10 / fac q) * d^(10-q)) 0

def cellTailNum : Nat := 99^11
def cellTailDen : Nat := d^10*(d-99)

def tagNum : Nat := C*(tagLowNum*tagTailDen + tagTailNum*tagLowDen)
def tagDen : Nat := d*tagLowDen*tagTailDen
def cellNum : Nat := cellLowNum*cellTailDen + cellTailNum*cellLowDen
def cellDen : Nat := cellLowDen*cellTailDen

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem good_scalar : 20*(2*tagNum*cellDen + 4*cellNum*tagDen) < tagDen*cellDen := by decide

-- The rational constants in the run-animal and factorial estimates.
theorem run_base : 13202588763 < 99*134217728 := by decide
theorem run_prefactor : 40*2956824 < 3*42104375 := by decide
theorem tail_prefactor : 50*48*16 < 40*33^2 := by decide
theorem single_animal_base : 7^7 < 18*6^6 := by decide

#print axioms earlier_choice_parent
#print axioms primary_at_bottom
#print axioms primary_cell_injective
#print axioms arbitrary_lifetime_gain
#print axioms quantitative_count
#print axioms gain_scalar
#print axioms tail_positive
#print axioms good_scalar
#print axioms run_base
#print axioms run_prefactor
#print axioms tail_prefactor
#print axioms single_animal_base

end MeteredRun18
