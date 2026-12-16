import Std

/-! Core-intersection and cyclic-descent lemmas for arbitrary weight-one
    blocks. All sizes and bead positions are unbounded. -/
namespace WeightOneCyclic85

def DownClosed (p : Int) (B : Int → Prop) : Prop :=
  ∀ t, B t → B (t-p)
def Top (p : Int) (B : Int → Prop) (x : Int) : Prop := B x ∧ ¬ B (x+p)
def Transfer (p : Int) (B : Int → Prop) (x y : Int) : Int → Prop :=
  fun t => (B t ∧ t ≠ x) ∨ t = y+p

/-- Remove the top of one runner and add a bead immediately above the
    top of another. This preserves p-core downward closure. -/
theorem transfer_closed (p x y : Int) (B : Int → Prop)
    (hc : DownClosed p B) (hx : Top p B x) (hy : Top p B y) (hne : x ≠ y) :
    DownClosed p (Transfer p B x y) := by
  intro t ht
  rcases ht with ⟨hb,hn⟩ | h
  · left
    refine ⟨hc t hb, ?_⟩
    intro he
    have et : t=x+p := by omega
    exact hx.2 (et ▸ hb)
  · left
    have et : t-p=y := by omega
    exact ⟨et.symm ▸ hy.1, by omega⟩

-- Threshold count of the intersection of the two one-hook additions.
def bump (p x t : Int) : Int := if x < t ∧ t ≤ x+p then 1 else 0
def common (p x y t : Int) : Int := min (bump p x t) (bump p y t)

theorem common_interval (p x y t : Int) (hxy : y < x) :
    common p x y t = (if x < t ∧ t ≤ y+p then 1 else 0) := by
  unfold common bump
  split <;> split <;> split <;> omega

/-- For a nonempty overlap, another added hook contains the intersection
    exactly when its source top lies between the two source tops. -/
theorem common_support (p x y z : Int) (hxy : y < x) (hg : x < y+p) :
    (∀ t, common p x y t ≤ bump p z t) ↔ y ≤ z ∧ z ≤ x := by
  constructor
  · intro h
    have h1 := h (x+1)
    have h2 := h (y+p)
    rw [common_interval p x y (x+1) hxy] at h1
    rw [common_interval p x y (y+p) hxy] at h2
    simp only [ite_eq_left (show x < x+1 ∧ x+1 ≤ y+p by omega)] at h1
    simp only [ite_eq_left (show x < y+p ∧ y+p ≤ y+p by omega)] at h2
    unfold bump at h1 h2
    split at h1 <;> split at h2 <;> omega
  · intro h t
    rw [common_interval p x y t hxy]
    unfold bump
    split <;> split <;> omega

theorem empty_overlap (p x y t : Int) (hxy : y+p ≤ x) (h : y < x) :
    common p x y t = 0 := by
  rw [common_interval p x y t h]
  split <;> omega

-- A cyclic orientation is specified by a boolean list of edges, true
-- for a descent. Give each ascent the step d and each descent the step
-- -(p-d). Their total is zero. This constructs a cyclic potential.
def step (p d : Int) (b : Bool) : Int := if b then d-p else d

theorem sum_steps (es : List Bool) (p d : Int) :
    (es.map (step p d)).sum = (es.length:Int)*d - (es.count true:Int)*p := by
  induction es with
  | nil => simp
  | cons e es ih =>
    cases e <;> simp [step,ih,Int.add_mul] <;> omega

-- Prefix sums on arbitrary lists, including the last edge of the cycle.
theorem take_succ_sum {xs : List Int} (i : Nat) (hi : i < xs.length) :
    (xs.take (i+1)).sum = (xs.take i).sum + xs[i] := by
  induction xs generalizing i with
  | nil => simp at hi
  | cons a xs ih =>
    cases i with
    | zero => simp
    | succ i =>
      have h := ih i (by simpa using hi)
      simp only [List.take_succ_cons,List.sum_cons,List.getElem_cons_succ]
      omega

def potential (es : List Bool) (i : Nat) : Int :=
  ((es.map (step (es.length:Int) (es.count true:Int))).take i).sum

theorem potential_zero (es : List Bool) : potential es 0 = 0 := by simp [potential]
theorem potential_wrap (es : List Bool) : potential es es.length = 0 := by
  unfold potential
  rw [List.take_of_length_le (by simp),sum_steps]
  grind

theorem potential_step (es : List Bool) (i : Nat) (hi : i < es.length) :
    potential es (i+1) = potential es i + step (es.length:Int) (es.count true:Int) es[i] := by
  unfold potential
  rw [take_succ_sum i (by simpa using hi),List.getElem_map]

-- Perturb the integer potential by the position index, on a larger
-- scale. Distinct indices give distinct labels even when the potential
-- has equal values at nonadjacent positions.
def label (es : List Bool) (i : Nat) : Int := (es.length:Int)*potential es i + (i:Int)

theorem label_inj (es : List Bool) (i j : Nat)
    (hi : i < es.length) (hj : j < es.length) (h : label es i = label es j) : i = j := by
  unfold label at h
  have hp : (0:Int) < es.length := by omega
  by_cases he : potential es i = potential es j
  · rw [he] at h
    omega
  · rcases Int.lt_or_gt_of_ne he with hl|hl
    · have hmul : (es.length:Int) ≤ (es.length:Int)*(potential es j-potential es i) := by
        have hn : 0 ≤ (es.length:Int)*(potential es j-potential es i-1) := Int.mul_nonneg (by omega) (by omega)
        rw [Int.mul_sub,Int.mul_one] at hn
        omega
      rw [Int.mul_sub] at hmul
      omega
    · have hmul : (es.length:Int) ≤ (es.length:Int)*(potential es i-potential es j) := by
        have hn : 0 ≤ (es.length:Int)*(potential es i-potential es j-1) := Int.mul_nonneg (by omega) (by omega)
        rw [Int.mul_sub,Int.mul_one] at hn
        omega
      rw [Int.mul_sub] at hmul
      omega

def next (es : List Bool) (i : Nat) : Nat := if i+1 = es.length then 0 else i+1

/-- Any nonconstant cyclic edge orientation admits distinct integer labels
    realizing all strict comparisons, including the wrap-around edge.
    Ranking these finitely many labels gives a permutation realization. -/
theorem label_realizes (es : List Bool) (i : Nat) (hi : i < es.length)
    (hd : 0 < es.count true) (ha : es.count true < es.length) :
    (if es[i] then label es (next es i) < label es i
              else label es i < label es (next es i)) := by
  have hstep := potential_step es i hi
  have hp : (0:Int) < es.length := by omega
  have hd' : (0:Int) < es.count true := by omega
  have ha' : (es.count true:Int) < es.length := by omega
  have hn := potential_wrap es
  have h0 := potential_zero es
  by_cases he : i+1 = es.length
  · have hnext : next es i = 0 := by simp [next,he]
    rw [hnext]
    have hlabel0 : label es 0 = 0 := by simp [label,potential_zero]
    rw [hlabel0]
    unfold label
    rw [he,hn] at hstep
    cases hb : es[i] <;> simp [hb,step] at hstep ⊢
    · have hneg : potential es i < 0 := by omega
      have hm : (es.length:Int)*potential es i ≤ -(es.length:Int) := by
        have hprod : 0 ≤ (es.length:Int)*(-1-potential es i) := Int.mul_nonneg (by omega) (by omega)
        rw [Int.mul_sub,Int.mul_neg,Int.mul_one] at hprod
        omega
      omega
    · have hpos : 0 < potential es i := by omega
      exact (by have := Int.mul_pos hp hpos; omega)
  · have hnext : next es i = i+1 := by simp [next,he]
    rw [hnext]
    unfold label
    rw [hstep,Int.mul_add]
    cases hb : es[i] <;> simp [step]
    · have hm := Int.mul_pos hp hd'
      omega
    · have hn' : (es.count true:Int)-(es.length:Int) < 0 := by omega
      have hm : (es.length:Int)*((es.count true:Int)-(es.length:Int)) ≤ -(es.length:Int) := by
        have hprod : 0 ≤ (es.length:Int)*(-1-((es.count true:Int)-(es.length:Int))) := Int.mul_nonneg (by omega) (by omega)
        rw [Int.mul_sub,Int.mul_neg,Int.mul_one] at hprod
        omega
      omega

-- Splitting at one missing comparison partitions the linear-at-cut
-- assignments into the two cyclic descent patterns, disjointly.
def Realizes {V : Type} (f : V → Int) (nxt : V → V) (R : V → Bool) : Prop :=
  ∀ i, (f i > f (nxt i)) ↔ R i = true

def AtCut {V : Type} (f : V → Int) (nxt : V → V) (R : V → Bool) (cut : V) : Prop :=
  ∀ i, i ≠ cut → ((f i > f (nxt i)) ↔ R i = true)

def SetCut {V : Type} [DecidableEq V] (R : V → Bool) (cut : V) (b : Bool) : V → Bool :=
  fun i => if i = cut then b else R i

theorem cut_split {V : Type} [DecidableEq V] (f : V → Int) (nxt : V → V)
    (R : V → Bool) (c : V) : AtCut f nxt R c ↔
    Realizes f nxt (SetCut R c false) ∨ Realizes f nxt (SetCut R c true) := by
  constructor
  · intro h
    by_cases hcut : f c > f (nxt c)
    · right
      intro i
      by_cases hi : i=c
      · subst i; simp [SetCut,hcut]
      · simpa [SetCut,hi] using h i hi
    · left
      intro i
      by_cases hi : i=c
      · subst i; simp [SetCut,hcut]
      · simpa [SetCut,hi] using h i hi
  · intro h i hi
    rcases h with h|h <;> simpa [SetCut,hi] using h i

theorem cut_disjoint {V : Type} [DecidableEq V] (f : V → Int) (nxt : V → V)
    (R : V → Bool) (c : V) : ¬ (Realizes f nxt (SetCut R c false) ∧
      Realizes f nxt (SetCut R c true)) := by
  intro h
  have h0 := h.1 c
  have h1 := h.2 c
  simp [SetCut] at h0 h1
  omega

/-- The projective multiplicity recurrence is solved by the cyclic counts
    C_j, once each ordinary multiplicity splits as C_j+C_(j+1). -/
theorem edge_recurrence (M C m : Nat → Int) (hC : C 0 = 0) (hm : m 0 = 0)
    (hM : ∀ i, M i = C i+C (i+1)) (hrec : ∀ i, m (i+1)=M i-m i) :
    ∀ i, m i = C i := by
  intro i
  induction i with
  | zero => rw [hm,hC]
  | succ i ih => rw [hrec,hM,ih]; omega

#print axioms transfer_closed
#print axioms common_support
#print axioms empty_overlap
#print axioms sum_steps
#print axioms take_succ_sum
#print axioms potential_wrap
#print axioms potential_step
#print axioms label_inj
#print axioms label_realizes
#print axioms cut_split
#print axioms cut_disjoint
#print axioms edge_recurrence
end WeightOneCyclic85
