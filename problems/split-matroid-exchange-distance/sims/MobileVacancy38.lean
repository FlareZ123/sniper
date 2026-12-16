import Std

/-! Supporting kernel lemmas for the mobile-vacancy argument. These are
not an end-to-end formalization of matroid geometry or cycle extraction.
Outside labels are actual labels; a distinguished vacancy P is represented
by `Row.free`. -/
namespace MobileVacancy38

inductive Row (A : Type) where
  | free (a b : A)
  | hole (a b c : A)

def outside : Row A → List A
  | .free a b => [a,b]
  | .hole a b c => [a,b,c]

def valid (col : A → A → A → Prop) : Row A → Prop
  | .free a b => a ≠ b
  | .hole a b c => a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ ¬ col a b c

-- A literal vacancy swap, taking the first token of the donor hole.
-- The donor's other two outside points remain distinct; the recipient
-- must be a basis of the paving restriction after filling the vacancy.
theorem vacancy_swap_valid {A : Type} (col : A → A → A → Prop)
    (a b c u v : A)
    (hDonor : valid col (.hole c u v))
    (hFill : valid col (.hole a b c)) :
    valid col (.hole a b c) ∧ valid col (.free u v) := by
  exact ⟨hFill, hDonor.2.2.1⟩

-- Preservation of the literal outside multiset, here even as an ordered
-- concatenation (the old vacancy and donor are placed consecutively).
theorem vacancy_outside_preserved {A : Type} (a b c u v : A) :
    outside (.free a b) ++ outside (.hole c u v) =
    outside (.hole a b c) ++ outside (.free u v) := rfl

def badToken [DecidableEq A] (target : Row A) (x : A) : Nat :=
  match (outside target).contains x with
  | true => 0
  | false => 1

def wrong [DecidableEq A] (row target : Row A) : Nat :=
  match row with
  | .free a b => badToken target a + badToken target b
  | .hole a b c => badToken target a + badToken target b + badToken target c

-- A monotone vacancy step fills a desired label and removes one wrong
-- occurrence from its donor, including when labels repeat across rows.
theorem vacancy_wrong_decreases {A : Type} [DecidableEq A]
    (a b c u v : A) (ti tj : Row A)
    (hc : (outside ti).contains c = true)
    (hw : (outside tj).contains c = false) :
    wrong (.hole a b c) ti + wrong (.free u v) tj + 1 =
    wrong (.free a b) ti + wrong (.hole c u v) tj := by
  have hci : badToken ti c = 0 := by simp only [badToken, hc]
  have hwj : badToken tj c = 1 := by simp only [badToken, hw]
  simp only [wrong, hci, hwj]
  omega

-- The rank-two line through distinct points c,x is unique. The
-- transport implications below express precisely the needed collinearity
-- consequences when c,x,y are collinear. No field representability is used.
theorem invalid_double_forces_both_crosses {A : Type}
    (col : A → A → A → Prop) (a b c x y : A)
    (hLine1 : col c x y → col c b y → col c b x)
    (hLine2 : col c x y → col c a x → col c a y)
    (hBad : col c x y)
    (hSingle1 : ¬ col c b x) (hSingle2 : ¬ col c a y) :
    ¬ col c b y ∧ ¬ col c a x := by
  exact ⟨fun h => hSingle1 (hLine1 hBad h), fun h => hSingle2 (hLine2 hBad h)⟩

-- Two distinct outgoing labels cannot both reject the same missing
-- label at a simple rank-three paving row. The three-visit exclusion
-- uses two candidate cuts closing a shorter cycle containing the pivot.
theorem two_candidate_cuts {A : Type} (bad : A → A → Prop)
    (a b x : A) (hne : a ≠ b)
    (hAtMostOne : ∀ u v z, bad u z → bad v z → u = v) :
    ¬ (bad a x ∧ bad b x) := by
  intro h; exact hne (hAtMostOne a b x h.1 h.2)

-- A directed path segment can be closed by rewiring a free-row edge
-- to the formerly unmatched incoming label. Walk lengths are literal.
inductive Walk (E : A → A → Prop) : A → A → Nat → Prop where
  | nil (a : A) : Walk E a a 0
  | cons {a b c : A} {n : Nat} : E a b → Walk E b c n → Walk E a c (n+1)

theorem walk_append {A : Type} {E : A → A → Prop} {a b c : A} {m n : Nat}
    (p : Walk E a b m) (q : Walk E b c n) : Walk E a c (m+n) := by
  induction p with
  | nil => simpa using q
  | cons h _ ih =>
    have r := Walk.cons h (ih q)
    simpa [Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using r

theorem rewire_closes {A : Type} {E : A → A → Prop} {a b : A} {n : Nat}
    (p : Walk E b a n) (hRewire : E a b) : Walk E b b (n+1) := by
  exact walk_append p (Walk.cons hRewire (Walk.nil b))

-- Exact length budget for the recursive free-pivot present/absent cut.
inductive CutTree : Nat → Type where
  | leaf : CutTree 2
  | split {s t u : Nat} : t+u=s+1 → CutTree t → CutTree u → CutTree s

def cost : CutTree n → Nat
  | .leaf => 1
  | .split _ a b => cost a + cost b

theorem cutTree_cost {n : Nat} (t : CutTree n) : cost t + 1 = n := by
  induction t with
  | leaf => rfl
  | split h a b ha hb => simp [cost]; omega

-- Cost accounting for literal sequences of corrections. `spent` is
-- the total number of exchanges, `fixed` the decrease of W, and
-- `credit` the number of cheap pivot-cycle savings.
structure Budget where
  spent : Nat
  fixed : Nat
  credit : Nat

def Budget.add (a b : Budget) : Budget :=
  ⟨a.spent+b.spent,a.fixed+b.fixed,a.credit+b.credit⟩

def balanced (b : Budget) : Prop := b.spent+b.credit=b.fixed

theorem balanced_add (a b : Budget) (ha : balanced a) (hb : balanced b) :
    balanced (a.add b) := by
  simp [balanced, Budget.add] at *; omega

theorem opening_paid (b : Budget) (h : balanced b) (hCredit : 1 ≤ b.credit) :
    b.spent+1 ≤ b.fixed := by
  simp [balanced] at h; omega

theorem triple_start_saves (b : Budget) (h : balanced b) (hCredit : 2 ≤ b.credit) :
    b.spent+2 ≤ b.fixed := by
  simp [balanced] at h; omega

-- Generic well-founded high-discrepancy elimination: local paid
-- transitions imply a global paid path to a state with no high row.
inductive Route {S : Type} (step : S → S → Nat → Prop) : S → S → Nat → Prop where
  | nil (s : S) : Route step s s 0
  | cons {s t u : S} {c d : Nat} : step s t c → Route step t u d → Route step s u (c+d)

theorem eliminate_high {S : Type} (W : S → Nat) (high : S → Prop)
    (step : S → S → Nat → Prop)
    (progress : ∀ s, high s → ∃ t c, step s t c ∧ W t < W s ∧ c+W t ≤ W s)
    (s : S) : ∃ t c, Route step s t c ∧ ¬ high t ∧ c+W t ≤ W s := by
  classical
  by_cases hs : high s
  · obtain ⟨t,c,hstep,ht,hcost⟩ := progress s hs
    obtain ⟨u,d,hr,hn,hdu⟩ := eliminate_high W high step progress t
    exact ⟨u,c+d,.cons hstep hr,hn,by omega⟩
  · exact ⟨s,0,.nil s,hs,by omega⟩
termination_by W s

decreasing_by omega

-- One unit of excess is charged only to residual cycles with >=6 slots.
theorem long_cycle_count {w n : Nat} (h : 6*n ≤ w) : n ≤ w/6 := by omega

theorem global_bound (k G g0 W S highSaving h1 long cost : Nat)
    (hk : 1 ≤ k) (hg : g0 ≤ 2) (hG : g0 ≤ G)
    (hW : W+G=3*k-1) (hS : 2 ≤ S+g0)
    (hh : h1 ≤ k-1) (hl : 6*long ≤ h1)
    (hcost : cost+S+highSaving ≤ W+long) :
    cost ≤ 3*(k-1)+(k-1)/6 := by omega

theorem sharp_through_six (k G g0 W S highSaving h1 long cost : Nat)
    (hk : 1 ≤ k) (hk6 : k ≤ 6) (hg : g0 ≤ 2) (hG : g0 ≤ G)
    (hW : W+G=3*k-1) (hS : 2 ≤ S+g0)
    (hh : h1 ≤ k-1) (hl : 6*long ≤ h1)
    (hcost : cost+S+highSaving ≤ W+long) :
    cost ≤ 3*(k-1) := by omega

theorem sharp_with_credit (k G g0 W S highSaving h1 long cost : Nat)
    (hk : 1 ≤ k) (hg : g0 ≤ 2) (hG : g0 ≤ G)
    (hW : W+G=3*k-1) (hS : 2 ≤ S+g0)
    (hl : 6*long ≤ h1)
    (hcredit : h1/6 + 2 ≤ G+S+highSaving)
    (hcost : cost+S+highSaving ≤ W+long) :
    cost ≤ 3*(k-1) := by omega

theorem aligned_support_bound (k p G g0 W S highSaving h1 long cost : Nat)
    (hp : 1 ≤ p) (hpk : p ≤ k) (hG : g0 ≤ G)
    (hW : W+G=3*k-p) (hS : 2 ≤ S+g0)
    (hh : h1 ≤ k-p) (hl : 6*long ≤ h1)
    (hcost : cost+S+highSaving ≤ W+long) :
    cost ≤ 3*k-p-2+(k-p)/6 := by omega

theorem aligned_support_sharp (k p G g0 W S highSaving h1 long cost A : Nat)
    (hp : 1 ≤ p) (hpk : p ≤ k) (hG : g0 ≤ G)
    (hW : W+G=3*k-p) (hS : 2 ≤ S+g0)
    (hh : h1 ≤ k-p) (hl : 6*long ≤ h1)
    (hcost : cost+S+highSaving ≤ W+long)
    (hmargin : A+(k-p)/6 ≤ p-1) :
    cost+A ≤ 3*(k-1) := by omega

theorem misaligned_through_seven (k G g0 W S highSaving h1 long cost : Nat)
    (hk : 2 ≤ k) (hk7 : k ≤ 7) (hG : g0 ≤ G)
    (hW : W+G=3*k-1) (hS : 2 ≤ S+g0)
    (hh : h1 ≤ k-2) (hl : 6*long ≤ h1)
    (hcost : cost+S+highSaving ≤ W+long) :
    cost ≤ 3*(k-1) := by omega

theorem fixed_pair_through_thirteen (k G W S highSaving h1 long cost : Nat)
    (hk : 1 ≤ k) (hk13 : k ≤ 13) (hG : 2 ≤ G)
    (hW : W+G=3*k-1) (hh : h1 ≤ k-1) (hl : 6*long ≤ h1)
    (hcost : cost+S+highSaving ≤ W+long)
    (hstrong : G ≥ 4 ∨ (G+S+highSaving ≥ 3 ∧ h1 ≤ k-2) ∨ h1 ≤ 5) :
    cost ≤ 3*(k-1) := by omega

#print axioms aligned_support_bound
#print axioms aligned_support_sharp
#print axioms misaligned_through_seven
#print axioms fixed_pair_through_thirteen
#print axioms vacancy_swap_valid
#print axioms vacancy_outside_preserved
#print axioms vacancy_wrong_decreases
#print axioms invalid_double_forces_both_crosses
#print axioms two_candidate_cuts
#print axioms walk_append
#print axioms rewire_closes
#print axioms cutTree_cost
#print axioms balanced_add
#print axioms opening_paid
#print axioms triple_start_saves
#print axioms eliminate_high
#print axioms long_cycle_count
#print axioms global_bound
#print axioms sharp_through_six
#print axioms sharp_with_credit
end MobileVacancy38
