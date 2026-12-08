import Std

namespace WeightedTreePort21

/-! Coordinate reset and finite counting certificates for the weighted-tree
medico-locus theorem.  Graph decomposition and incidence hypotheses are
established in the accompanying mathematical proof, not assumed to be
formalized here. -/

def maj (a b c : Bool) : Bool := (a && b) || (a && c) || (b && c)

def reset (s z lo hi : Bool) (orient : Bool) : Bool :=
  maj s z (if orient then lo else hi)

theorem reset_preserves_interval (s z lo hi : Bool)
    (hl : lo = true → z = true) (hu : z = true → hi = true) :
    reset s z lo hi s = z := by
  cases s <;> cases z <;> cases lo <;> cases hi <;> simp_all [reset, maj]

theorem reset_matches_target (s z t : Bool) (orient : Bool) :
    reset s z t t orient = (if s = t then t else z) := by
  cases s <;> cases z <;> cases t <;> cases orient <;> decide

theorem reset_on_block {α : Type} (s z lo hi : α → Bool) (B : α → Prop)
    (orient : Bool) (hs : ∀ i, B i → s i = orient)
    (hl : ∀ i, B i → lo i = true → z i = true)
    (hu : ∀ i, B i → z i = true → hi i = true) :
    ∀ i, B i → reset (s i) (z i) (lo i) (hi i) orient = z i := by
  intro i h
  rw [← hs i h]
  exact reset_preserves_interval _ _ _ _ (hl i h) (hu i h)

theorem reset_off_block {α : Type} (s z lo hi target : α → Bool)
    (B : α → Prop) (orient : Bool)
    (hl : ∀ i, ¬B i → lo i = target i)
    (hh : ∀ i, ¬B i → hi i = target i) :
    ∀ i, ¬B i → reset (s i) (z i) (lo i) (hi i) orient =
      (if s i = target i then target i else z i) := by
  intro i h
  rw [hl i h, hh i h]
  exact reset_matches_target _ _ _ _

/-! A mixed two-bit witness at one tree root can only be at distance two
from a different root if exactly one of its bits is on their connecting path;
then its remaining differences lie in the same branch at the other root. -/
theorem mixed_distance (r common : Nat) (hr : 0 < r) (hc : common ≤ 1)
    (heq : r + 2 = 2 + 2 * common) : r = 2 ∧ common = 1 := by omega

theorem mixed_other_branch {α : Type} (a b : α) (W : α → Prop)
    (P : α → Prop) (branch : α → Nat) (toward : Nat)
    (ha : W a)
    (hW : ∀ i, W i → branch i = toward)
    (hB : branch b = toward)
    (hP : ∀ i, P i ↔ i = a ∨ i = b) :
    ∀ i, (W i ∧ ¬P i) ∨ (P i ∧ ¬W i) → branch i = toward := by
  intro i h
  rcases h with ⟨hw, _⟩ | ⟨hp, hw⟩
  · exact hW i hw
  · rcases (hP i).mp hp with h | h
    · subst i; contradiction
    · subst i; exact hB

/-! Finite sum identities for incidence multiplicities. -/

def level (xs : List Nat) (j : Nat) : Nat := xs.countP (fun n => decide (j ≤ n))

def excess (xs : List Nat) : Nat := (xs.map (fun n => n-2)).sum

theorem multiplicity_split (xs : List Nat) :
    xs.sum = level xs 1 + level xs 2 + excess xs := by
  induction xs with
  | nil => simp [level, excess]
  | cons n xs ih =>
    simp only [level, excess, List.sum_cons, List.map_cons, List.countP_cons, decide_eq_true_eq] at *
    split <;> split <;> omega

/- Each individual nonempty port hull is a tree, and the level-1 and level-2
incidence subgraphs are forests. Their Euler identities supply the three
premises. No cancellation of truncated natural subtraction is needed. -/
theorem multiplicity_euler (vs es : List Nat) (np C1 C2 : Nat)
    (hull : vs.sum = es.sum + np)
    (first : level vs 1 = level es 1 + C1)
    (second : level vs 2 = level es 2 + C2) :
    excess vs + C1 + C2 = np + excess es := by
  have hv := multiplicity_split vs
  have he := multiplicity_split es
  omega

theorem cap_penalty (t m cap : Nat) (ht : t ≤ m)
    (hc : cap = 1 ∨ cap = 2) :
    t-cap ≤ m-2 + (if cap = 1 ∧ 2 ≤ m then 1 else 0) := by
  rcases hc with rfl | rfl <;> split <;> omega

theorem non_two_edge_charge (m x cost : Nat)
    (hc : m ≤ cost) (hx : x ≤ 2) (hm : 0 < x → 2 ≤ m) :
    m-2+x ≤ cost := by
  by_cases h : x = 0
  · omega
  · have := hm (by omega); omega

theorem two_edge_charge (m selected cost : Nat)
    (hs : selected ≤ 2) (hf : 2*m ≤ cost+2*selected) :
    m-2 ≤ cost := by omega

theorem sum_le_of_pointwise (xs : List α) (f g : α → Nat)
    (h : ∀ x ∈ xs, f x ≤ g x) : (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs : ∀ y ∈ xs, f y ≤ g y := by intro y hy; exact h y (by simp [hy])
    have hrest := ih hxs
    simp; omega

/- The exact exceptional case is a single connected level-1 forest, with
all level-2 components isolated cap-1 vertices and every active fiber
having a nonempty hull. The analytic light-bypass argument pays its deficit. -/
theorem local_port (n np C1 C2 I E delta Vpen Epen charges penalty : Nat)
    (hn : 2 ≤ n) (hnp : np ≤ n) (hC : 1 ≤ C1)
    (hI : I ≤ C2) (heuler : Vpen+C1+C2 = np+Epen)
    (hcharge : Epen+charges ≤ E) (hpen : penalty ≤ Vpen+I+charges)
    (hex : np = n → C1 = 1 → C2 = I → 1 ≤ E+delta)
    (hexBound : np = n → C1 = 1 → C2 = I → penalty ≤ n-1) :
    penalty+2 ≤ n+E+delta := by
  by_cases hx : np = n ∧ C1 = 1 ∧ C2 = I
  · have hx1 := hex hx.1 hx.2.1 hx.2.2
    have hx2 := hexBound hx.1 hx.2.1 hx.2.2
    omega
  · omega

theorem heavy_piece (h f n E delta penalty : Nat)
    (hf : f = 4*h+E) (hp : penalty+2 ≤ n+E+delta) :
    4*h+2+penalty ≤ f+n+delta := by omega

/-! Junction savings.  If k crossing fibers use t_i incident pieces each,
then the total saving is sum of port usages minus k; k is at least each
individual port usage.  Designate a maximum-cap port. -/
structure Port where
  t : Nat
  cap : Nat


def totalUse (xs : List Port) : Nat := (xs.map Port.t).sum

def totalCap (xs : List Port) : Nat := (xs.map Port.cap).sum

def totalPenalty (xs : List Port) : Nat := (xs.map (fun p => p.t-p.cap)).sum

theorem port_clip_sum (xs : List Port) :
    totalUse xs ≤ totalCap xs + totalPenalty xs := by
  induction xs with
  | nil => simp [totalUse, totalCap, totalPenalty]
  | cons p xs ih => simp [totalUse, totalCap, totalPenalty] at *; omega

theorem junction_saving (p : Port) (xs : List Port) (k : Nat)
    (hk : p.t ≤ k) :
    totalUse (p::xs) ≤ k+totalPenalty (p::xs)+totalCap xs := by
  have h := port_clip_sum xs
  simp [totalUse, totalPenalty, totalCap] at *
  omega

def capOne (xs : List Port) : Nat := xs.countP (fun p => decide (1 ≤ p.cap))

def capTwo (xs : List Port) : Nat := xs.countP (fun p => decide (2 ≤ p.cap))

theorem cap_split (xs : List Port) (hc : ∀ p ∈ xs, p.cap ≤ 2) :
    totalCap xs = capOne xs + capTwo xs := by
  induction xs with
  | nil => simp [totalCap, capOne, capTwo]
  | cons p xs ih =>
    have hp := hc p (by simp)
    have hxs : ∀ q ∈ xs, q.cap ≤ 2 := by intro q hq; exact hc q (by simp [hq])
    have hrest := ih hxs
    simp only [totalCap, capOne, capTwo, List.sum_cons, List.map_cons, List.countP_cons, decide_eq_true_eq] at *
    split <;> split <;> omega

theorem junction_cap (C m m2 largest : Nat)
    (hc : C = m+m2) (hm : m2 ≤ m)
    (hmax : largest = (if 0 < m2 then 2 else if 0 < m then 1 else 0)) :
    C-largest = (m-1)+(m2-1) := by
  split at hmax
  · omega
  · split at hmax <;> omega

/- Global incidence identities derive from sums of tree orders. -/
theorem piece_mixing (k P U incid : Nat)
    (hinc : incid = k+P) (hU : 2*k ≤ U+incid) : k ≤ U+P := by omega

theorem piece_sharing (edges J R sumOrders unionOrder : Nat)
    (hs : sumOrders = edges+J) (hu : unionOrder = edges+R) :
    sumOrders-unionOrder = J-R := by omega

theorem global_bound (g c a A J R l L P U delta Nout base0 base : Nat)
    (hA : A ≤ a) (hL : L ≤ l) (hmerge : c ≤ R+l-L)
    (hP : P = J+L) (hmix : g+l ≤ U+P)
    (hout : 4*g+J+R ≤ Nout+delta+A)
    (hbase : base0+U+delta ≤ base) :
    base0+5*g+c-a ≤ base+Nout := by omega

theorem sharp_count (g c z c2 B0 : Nat) (hc : c ≤ g) (hz : z ≤ g) (hc2 : c2 ≤ z) :
    B0+6*g-((g-c)+(z-c2)) = B0+5*g+c-(z-c2) := by omega

theorem all_two_equality (g base0 base f q out : Nat)
    (hq : 2 ≤ q) (hf : 4*g ≤ f) (ho : f+q ≤ out)
    (hb : base0 ≤ base) (heq : base+out = base0+4*g+2) :
    base = base0 ∧ q = 2 ∧ f = 4*g ∧ out = f+q := by omega

#print axioms reset_preserves_interval
#print axioms reset_matches_target
#print axioms reset_on_block
#print axioms reset_off_block
#print axioms mixed_distance
#print axioms mixed_other_branch
#print axioms multiplicity_split
#print axioms multiplicity_euler
#print axioms cap_penalty
#print axioms non_two_edge_charge
#print axioms two_edge_charge
#print axioms sum_le_of_pointwise
#print axioms local_port
#print axioms heavy_piece
#print axioms port_clip_sum
#print axioms junction_saving
#print axioms cap_split
#print axioms junction_cap
#print axioms piece_mixing
#print axioms piece_sharing
#print axioms global_bound
#print axioms sharp_count
#print axioms all_two_equality

end WeightedTreePort21
