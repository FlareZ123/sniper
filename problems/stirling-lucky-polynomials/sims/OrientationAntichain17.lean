import Std

/-! Abstract paired routing-forest certificate. Each leaf holds the common
numerical displacement at one hidden time. The three merge constructors are
the only possible pairs of comparable choices: both consume left, both
consume right, or P consumes left and Q consumes right. The label of a parent
or terminal must be smaller than the internal labels beneath it. -/
namespace OrientationAntichain17

structure Eval where
  p : Int
  q : Int
  sp : Int
  sq : Int
  deriving Repr

inductive Tree where
  | leaf (d : Int)
  | bothLeft (j : Int) (l r : Tree)
  | bothRight (j : Int) (l r : Tree)
  | flip (j : Int) (l r : Tree)
  deriving Repr

def Eval.left (j : Int) (a b : Eval) : Eval :=
  ⟨b.p, b.q, a.sp + b.sp + j*a.p, a.sq + b.sq + j*a.q⟩
def Eval.right (j : Int) (a b : Eval) : Eval :=
  ⟨a.p, a.q, a.sp + b.sp + j*b.p, a.sq + b.sq + j*b.q⟩
def Eval.cross (j : Int) (a b : Eval) : Eval :=
  ⟨b.p, a.q, a.sp + b.sp + j*a.p, a.sq + b.sq + j*b.q⟩

def Tree.eval : Tree → Eval
  | .leaf d => ⟨d,d,0,0⟩
  | .bothLeft j l r => Eval.left j l.eval r.eval
  | .bothRight j l r => Eval.right j l.eval r.eval
  | .flip j l r => Eval.cross j l.eval r.eval

def Tree.changed : Tree → Bool
  | .leaf _ => false
  | .bothLeft _ l r | .bothRight _ l r => l.changed || r.changed
  | .flip _ _ _ => true

def Tree.valid (k : Int) : Tree → Prop
  | .leaf _ => True
  | .bothLeft j l r | .bothRight j l r => k < j ∧ l.valid j ∧ r.valid j
  | .flip j l r => k < j ∧ l.valid j ∧ r.valid j ∧ r.eval.q < l.eval.p

def Eval.wp (a : Eval) (k : Int) := a.sp + k*a.p
def Eval.wq (a : Eval) (k : Int) := a.sq + k*a.q

def Good (a : Eval) (k : Int) (changed : Bool) : Prop :=
  a.p ≤ a.q ∧ a.wq k ≤ a.wp k ∧ (changed = true → a.wq k < a.wp k)

/-- The survivor inequality and strict score increase propagate through
one merge, independently of any tree size or integer displacement bounds. -/
theorem merge_bound (j k : Int) (a b out : Eval)
    (hjk : k < j) (ha : Good a j ca) (hb : Good b j cb)
    (hs : out.p ≤ out.q)
    (hp : out.sp + j*out.p = a.wp j + b.wp j)
    (hq : out.sq + j*out.q = a.wq j + b.wq j)
    (hc : changed = true → ca = true ∨ cb = true ∨ out.p < out.q) :
    Good out k changed := by
  have hw : out.wp j - out.wq j = (a.wp j - a.wq j) + (b.wp j - b.wq j) := by
    unfold Eval.wp Eval.wq at *
    omega
  have hdiff : out.wp k - out.wq k = out.wp j - out.wq j + (j-k)*(out.q-out.p) := by
    unfold Eval.wp Eval.wq
    rw [Int.mul_sub, Int.sub_mul, Int.sub_mul]
    omega
  have hnon := Int.mul_nonneg (a := j-k) (b := out.q-out.p) (by omega) (by omega)
  refine ⟨hs, ?_, ?_⟩
  · have := ha.2.1
    have := hb.2.1
    omega
  · intro h
    rcases hc h with hca | hcb | hout
    · have := ha.2.2 hca
      have := hb.2.1
      omega
    · have := ha.2.1
      have := hb.2.2 hcb
      omega
    · have hpos := Int.mul_pos (a := j-k) (b := out.q-out.p) (by omega) (by omega)
      have := ha.2.1
      have := hb.2.1
      omega

theorem left_bound (j k : Int) (a b : Eval) (hjk : k < j)
    (ha : Good a j ca) (hb : Good b j cb) :
    Good (Eval.left j a b) k (ca || cb) := by
  apply merge_bound j k a b (Eval.left j a b) hjk ha hb
  · exact hb.1
  · simp [Eval.left, Eval.wp]; omega
  · simp [Eval.left, Eval.wq]; omega
  · intro h
    cases ca <;> cases cb <;> simp_all

theorem right_bound (j k : Int) (a b : Eval) (hjk : k < j)
    (ha : Good a j ca) (hb : Good b j cb) :
    Good (Eval.right j a b) k (ca || cb) := by
  apply merge_bound j k a b (Eval.right j a b) hjk ha hb
  · exact ha.1
  · simp [Eval.right, Eval.wp]; omega
  · simp [Eval.right, Eval.wq]; omega
  · intro h
    cases ca <;> cases cb <;> simp_all

theorem cross_bound (j k : Int) (a b : Eval) (hjk : k < j)
    (ha : Good a j ca) (hb : Good b j cb) (hflip : b.q < a.p) :
    Good (Eval.cross j a b) k true := by
  have hs : b.p < a.q := by have := ha.1; have := hb.1; omega
  apply merge_bound j k a b (Eval.cross j a b) hjk ha hb
  · exact Int.le_of_lt hs
  · simp [Eval.cross, Eval.wp]; omega
  · simp [Eval.cross, Eval.wq]; omega
  · intro _
    exact Or.inr (Or.inr hs)

/-- All sizes, arbitrary integer leaf displacements, no computation or
finite enumeration: comparable valid choices with any changed bit give a
strictly larger weighted displacement score after the terminal is assigned. -/
theorem tree_bound (t : Tree) (k : Int) (h : t.valid k) :
    Good t.eval k t.changed := by
  induction t generalizing k with
  | leaf d => simp [Tree.eval, Tree.changed, Good, Eval.wp, Eval.wq]
  | bothLeft j l r il ir =>
    rcases h with ⟨hjk, hl, hr⟩
    exact left_bound j k l.eval r.eval hjk (il j hl) (ir j hr)
  | bothRight j l r il ir =>
    rcases h with ⟨hjk, hl, hr⟩
    exact right_bound j k l.eval r.eval hjk (il j hl) (ir j hr)
  | flip j l r il ir =>
    rcases h with ⟨hjk, hl, hr, hf⟩
    exact cross_bound j k l.eval r.eval hjk (il j hl) (ir j hr) hf

structure Component where
  tree : Tree
  terminal : Int

def Component.valid (c : Component) := c.tree.valid c.terminal
def Component.p (c : Component) := c.tree.eval.wp c.terminal
def Component.q (c : Component) := c.tree.eval.wq c.terminal

def forestP (f : List Component) : Int := (f.map Component.p).sum
def forestQ (f : List Component) : Int := (f.map Component.q).sum

theorem forest_bound (f : List Component) (h : ∀ c ∈ f, c.valid) :
    forestQ f ≤ forestP f ∧
    ((∃ c ∈ f, c.tree.changed = true) → forestQ f < forestP f) := by
  induction f with
  | nil => simp [forestP, forestQ]
  | cons c cs ih =>
    have hc : c.valid := h c (by simp)
    have ht : ∀ x ∈ cs, x.valid := fun x hx => h x (by simp [hx])
    have hh := tree_bound c.tree c.terminal hc
    have hs := ih ht
    have hcp : c.q ≤ c.p := hh.2.1
    simp only [forestP, forestQ, List.map_cons, List.sum_cons] at *
    refine ⟨by omega, ?_⟩
    intro hex
    rcases hex with ⟨x,hx,hchg⟩
    rcases List.mem_cons.mp hx with heq | hm
    · subst x
      have hstrict : c.q < c.p := hh.2.2 hchg
      omega
    · have hstrict := hs.2 ⟨x,hm,hchg⟩
      omega

/-- Equal weighted scores rule out even one changed comparable bit. -/
theorem equal_score_no_flip (f : List Component) (h : ∀ c ∈ f, c.valid)
    (heq : forestP f = forestQ f) : ∀ c ∈ f, c.tree.changed = false := by
  intro c hc
  cases hchg : c.tree.changed with
  | false => rfl
  | true =>
    have := (forest_bound f h).2 ⟨c,hc,hchg⟩
    omega

/-- Scalar endpoint-square expansion, used to identify the weighted score
from the fixed label, displacement, and endpoint multisets. -/
theorem endpoint_square (j d : Int) :
    (j+d)*(j+d) = j*j + d*d + 2*(j*d) := by
  rw [Int.add_mul, Int.mul_add, Int.mul_add, Int.mul_comm d j]
  omega

theorem min_envelope_lipschitz (a b amin bmin : Int)
    (hab : -1 ≤ a-b ∧ a-b ≤ 1) (hm : -1 ≤ amin-bmin ∧ amin-bmin ≤ 1) :
    -2 ≤ (a-amin)-(b-bmin) ∧ (a-amin)-(b-bmin) ≤ 2 := by omega

/-! Active wires are ordered and disjoint time spans, with one survivor
per wire in either completion. This formally checks the rank-one prefix
interlacing lemma, separately from the analytic construction of the wires. -/
structure Wire where
  lo : Int
  hi : Int
  p : Int
  q : Int

def Wire.valid (w : Wire) : Prop := w.lo ≤ w.p ∧ w.p ≤ w.hi ∧ w.lo ≤ w.q ∧ w.q ≤ w.hi

def Wire.delta (w : Wire) (t : Int) : Int := (if w.p < t then 1 else 0) - (if w.q < t then 1 else 0)

def Ordered : List Wire → Prop
  | [] => True
  | w :: ws => w.valid ∧ (∀ v ∈ ws, w.hi < v.lo) ∧ Ordered ws

def rankDelta (ws : List Wire) (t : Int) : Int := (ws.map (fun w => w.delta t)).sum

theorem single_delta (w : Wire) (t : Int) : -1 ≤ w.delta t ∧ w.delta t ≤ 1 := by
  unfold Wire.delta
  split <;> split <;> omega

theorem delta_before (w : Wire) (t : Int) (h : w.valid) (ht : t ≤ w.lo) : w.delta t = 0 := by
  have hp : ¬ w.p < t := by unfold Wire.valid at h; omega
  have hq : ¬ w.q < t := by unfold Wire.valid at h; omega
  simp [Wire.delta,hp,hq]

theorem delta_after (w : Wire) (t : Int) (h : w.valid) (ht : w.hi < t) : w.delta t = 0 := by
  have hp : w.p < t := by unfold Wire.valid at h; omega
  have hq : w.q < t := by unfold Wire.valid at h; omega
  simp [Wire.delta,hp,hq]

theorem all_before (ws : List Wire) (t : Int) (h : ∀ w ∈ ws, w.valid ∧ t ≤ w.lo) : rankDelta ws t = 0 := by
  induction ws with
  | nil => simp [rankDelta]
  | cons w ws ih =>
    have hw := h w (by simp)
    have ht := ih (fun v hv => h v (by simp [hv]))
    simp [rankDelta] at ht ⊢
    rw [delta_before w t hw.1 hw.2, ht]
    omega

theorem ordered_valid (ws : List Wire) (h : Ordered ws) : ∀ w ∈ ws, w.valid := by
  induction ws with
  | nil => simp
  | cons w ws ih =>
    intro v hv
    rcases h with ⟨hw, ho, ht⟩
    rcases List.mem_cons.mp hv with hEq | hmem
    · subst v; exact hw
    · exact ih ht v hmem

theorem wire_interlacing (ws : List Wire) (t : Int) (h : Ordered ws) :
    -1 ≤ rankDelta ws t ∧ rankDelta ws t ≤ 1 := by
  induction ws with
  | nil => simp [rankDelta]
  | cons w ws ih =>
    rcases h with ⟨hw,ho,ht⟩
    by_cases hcut : w.hi < t
    · have hzero := delta_after w t hw hcut
      have htail := ih ht
      simp [rankDelta] at htail ⊢
      rw [hzero]
      omega
    · have hz := all_before ws t (fun v hv => ⟨ordered_valid ws ht v hv, by have := ho v hv; omega⟩)
      have hs := single_delta w t
      simp [rankDelta] at hz ⊢
      omega

/-- The running minimum is 1-Lipschitz in the sup norm on prefix counts. -/
theorem min_lip (a b c d : Int) (h1 : -1 ≤ a-b ∧ a-b ≤ 1)
    (h2 : -1 ≤ c-d ∧ c-d ≤ 1) : -1 ≤ min a c - min b d ∧ min a c - min b d ≤ 1 := by
  simp only [Int.min_def]
  split <;> split <;> omega

def minP : List (Int × Int) → Int
  | [] => 0
  | (a,_) :: xs => min a (minP xs)
def minQ : List (Int × Int) → Int
  | [] => 0
  | (_,b) :: xs => min b (minQ xs)

theorem envelope_lip (xs : List (Int × Int))
    (h : ∀ x ∈ xs, -1 ≤ x.1-x.2 ∧ x.1-x.2 ≤ 1) :
    -1 ≤ minP xs - minQ xs ∧ minP xs - minQ xs ≤ 1 := by
  induction xs with
  | nil => simp [minP,minQ]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    exact min_lip x.1 x.2 (minP xs) (minQ xs) hx ht

#print axioms merge_bound
#print axioms tree_bound
#print axioms forest_bound
#print axioms equal_score_no_flip
#print axioms endpoint_square
#print axioms min_envelope_lipschitz
#print axioms wire_interlacing
#print axioms envelope_lip
end OrientationAntichain17
