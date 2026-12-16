import Std
import Lean
namespace MatroidRankSeven26

abbrev V := BitVec 7

def clean (x p : V) : Bool := x != 0 && x != 4 && (x ^^^ p) != 0 && (x ^^^ p) != 4

def disjointPairs (x p y q : V) : Bool :=
  x != y && x != (y ^^^ q) && (x ^^^ p) != y && (x ^^^ p) != (y ^^^ q)

def dep5 (x y : V) : Bool :=
(x == 0) ||
  ((x ^^^ 1) == 0) ||
  (y == 0) ||
  ((y ^^^ 2) == 0) ||
  ((4 : V) == 0) ||
  (x ^^^ (x ^^^ 1) == 0) ||
  (x ^^^ y == 0) ||
  (x ^^^ (y ^^^ 2) == 0) ||
  (x ^^^ (4 : V) == 0) ||
  ((x ^^^ 1) ^^^ y == 0) ||
  ((x ^^^ 1) ^^^ (y ^^^ 2) == 0) ||
  ((x ^^^ 1) ^^^ (4 : V) == 0) ||
  (y ^^^ (y ^^^ 2) == 0) ||
  (y ^^^ (4 : V) == 0) ||
  ((y ^^^ 2) ^^^ (4 : V) == 0) ||
  (x ^^^ (x ^^^ 1) ^^^ y == 0) ||
  (x ^^^ (x ^^^ 1) ^^^ (y ^^^ 2) == 0) ||
  (x ^^^ (x ^^^ 1) ^^^ (4 : V) == 0) ||
  (x ^^^ y ^^^ (y ^^^ 2) == 0) ||
  (x ^^^ y ^^^ (4 : V) == 0) ||
  (x ^^^ (y ^^^ 2) ^^^ (4 : V) == 0) ||
  ((x ^^^ 1) ^^^ y ^^^ (y ^^^ 2) == 0) ||
  ((x ^^^ 1) ^^^ y ^^^ (4 : V) == 0) ||
  ((x ^^^ 1) ^^^ (y ^^^ 2) ^^^ (4 : V) == 0) ||
  (y ^^^ (y ^^^ 2) ^^^ (4 : V) == 0) ||
  (x ^^^ (x ^^^ 1) ^^^ y ^^^ (y ^^^ 2) == 0) ||
  (x ^^^ (x ^^^ 1) ^^^ y ^^^ (4 : V) == 0) ||
  (x ^^^ (x ^^^ 1) ^^^ (y ^^^ 2) ^^^ (4 : V) == 0) ||
  (x ^^^ y ^^^ (y ^^^ 2) ^^^ (4 : V) == 0) ||
  ((x ^^^ 1) ^^^ y ^^^ (y ^^^ 2) ^^^ (4 : V) == 0) ||
  (x ^^^ (x ^^^ 1) ^^^ y ^^^ (y ^^^ 2) ^^^ (4 : V) == 0)

def pairHit (x p z : V) : Bool := x == z || (x ^^^ p) == z

def cross4 (x y : V) : Bool :=
  x ^^^ y == 4 || x ^^^ (y ^^^ 2) == 4 ||
  (x ^^^ 1) ^^^ y == 4 || (x ^^^ 1) ^^^ (y ^^^ 2) == 4

def reducedDep (x y : V) : Bool :=
  pairHit x 1 2 || pairHit x 1 6 || pairHit y 2 1 || pairHit y 2 5 || cross4 x y

theorem xor_left_comm (x y z : V) : x ^^^ (y ^^^ z) = y ^^^ (x ^^^ z) := by ac_rfl

@[simp] theorem xor_twice (x y : V) : x ^^^ (x ^^^ y) = y := by rw [← BitVec.xor_assoc, BitVec.xor_self, BitVec.zero_xor]

theorem xor_eq_iff (x y z : V) : x ^^^ y = z ↔ x = y ^^^ z := by
  constructor
  · intro h; rw [← h, xor_left_comm y x y, BitVec.xor_self, BitVec.xor_zero]
  · intro h; rw [h, BitVec.xor_comm (y ^^^ z) y, xor_twice]

theorem dependence_reduction (x y : V)
    (hx : clean x 1 = true) (hy : clean y 2 = true)
    (hxy : disjointPairs x 1 y 2 = true) : dep5 x y = reducedDep x y := by
  unfold clean disjointPairs dep5 reducedDep pairHit cross4 at *
  rw [Bool.eq_iff_iff]
  simp only [Bool.or_eq_true, beq_iff_eq]
  simp [BitVec.xor_assoc, BitVec.xor_comm, xor_left_comm, BitVec.xor_eq_zero_iff] at *
  simp [xor_eq_iff, BitVec.xor_comm, xor_left_comm] at *
  grind


-- Incidence with a point, expressed as a proposition.
def H (x p z : V) : Prop := pairHit x p z = true

def DP (x p y q : V) : Prop := disjointPairs x p y q = true

def insideP (x : V) : Prop := H x 1 2 ∨ H x 1 6

def insideQ (y : V) : Prop := H y 2 1 ∨ H y 2 5

theorem hit_disjoint (x p y q z : V) (hd : DP x p y q)
    (hx : H x p z) (hy : H y q z) : False := by
  unfold DP H disjointPairs pairHit at *
  simp at *
  grind

theorem pLowCommon (x : V) (h : H x 1 2) : H x 1 3 := by
  unfold H pairHit at *
  simp [xor_eq_iff] at *
  grind

theorem pHighCommon (x : V) (h : H x 1 6) : H x 1 7 := by
  unfold H pairHit at *
  simp [xor_eq_iff] at *
  grind

theorem qLowCommon (y : V) (h : H y 2 1) : H y 2 3 := by
  unfold H pairHit at *
  simp [xor_eq_iff, BitVec.xor_comm] at *
  grind

theorem qHighCommon (y : V) (h : H y 2 5) : H y 2 7 := by
  unfold H pairHit at *
  simp [xor_eq_iff] at *
  grind

theorem no_p_inside_three (x y z : V) (hxy : DP x 1 y 1)
    (hxz : DP x 1 z 1) (hyz : DP y 1 z 1)
    (hx : insideP x) (hy : insideP y) (hz : insideP z) : False := by
  unfold insideP at *
  have hxy2 : ¬(H x 1 2 ∧ H y 1 2) := fun h => hit_disjoint x 1 y 1 2 hxy h.1 h.2
  have hxy6 : ¬(H x 1 6 ∧ H y 1 6) := fun h => hit_disjoint x 1 y 1 6 hxy h.1 h.2
  have hxz2 : ¬(H x 1 2 ∧ H z 1 2) := fun h => hit_disjoint x 1 z 1 2 hxz h.1 h.2
  have hxz6 : ¬(H x 1 6 ∧ H z 1 6) := fun h => hit_disjoint x 1 z 1 6 hxz h.1 h.2
  have hyz2 : ¬(H y 1 2 ∧ H z 1 2) := fun h => hit_disjoint y 1 z 1 2 hyz h.1 h.2
  have hyz6 : ¬(H y 1 6 ∧ H z 1 6) := fun h => hit_disjoint y 1 z 1 6 hyz h.1 h.2
  grind

theorem no_q_inside_three (x y z : V) (hxy : DP x 2 y 2)
    (hxz : DP x 2 z 2) (hyz : DP y 2 z 2)
    (hx : insideQ x) (hy : insideQ y) (hz : insideQ z) : False := by
  unfold insideQ at *
  have hxy1 : ¬(H x 2 1 ∧ H y 2 1) := fun h => hit_disjoint x 2 y 2 1 hxy h.1 h.2
  have hxy5 : ¬(H x 2 5 ∧ H y 2 5) := fun h => hit_disjoint x 2 y 2 5 hxy h.1 h.2
  have hxz1 : ¬(H x 2 1 ∧ H z 2 1) := fun h => hit_disjoint x 2 z 2 1 hxz h.1 h.2
  have hxz5 : ¬(H x 2 5 ∧ H z 2 5) := fun h => hit_disjoint x 2 z 2 5 hxz h.1 h.2
  have hyz1 : ¬(H y 2 1 ∧ H z 2 1) := fun h => hit_disjoint y 2 z 2 1 hyz h.1 h.2
  have hyz5 : ¬(H y 2 5 ∧ H z 2 5) := fun h => hit_disjoint y 2 z 2 5 hyz h.1 h.2
  grind

theorem cross_hitsQ (x y : V) (h : cross4 x y = true) :
    H y 2 (x ^^^ 4) ∨ H y 2 ((x ^^^ 1) ^^^ 4) := by
  unfold H pairHit cross4 at *
  simp [xor_eq_iff, BitVec.xor_assoc, BitVec.xor_comm, xor_left_comm] at *
  grind

theorem cross_hitsP (x y : V) (h : cross4 x y = true) :
    H x 1 (y ^^^ 4) ∨ H x 1 ((y ^^^ 2) ^^^ 4) := by
  unfold H pairHit cross4 at *
  simp [xor_eq_iff, BitVec.xor_assoc, BitVec.xor_comm, xor_left_comm] at *
  grind

theorem no_three_q_cross (x a b c : V)
    (hab : DP a 2 b 2) (hac : DP a 2 c 2) (hbc : DP b 2 c 2)
    (ha : cross4 x a = true) (hb : cross4 x b = true) (hc : cross4 x c = true) : False := by
  have ha' := cross_hitsQ x a ha
  have hb' := cross_hitsQ x b hb
  have hc' := cross_hitsQ x c hc
  have hab0 : ¬(H a 2 (x ^^^ 4) ∧ H b 2 (x ^^^ 4)) := fun h => hit_disjoint a 2 b 2 _ hab h.1 h.2
  have hab1 : ¬(H a 2 ((x ^^^ 1) ^^^ 4) ∧ H b 2 ((x ^^^ 1) ^^^ 4)) := fun h => hit_disjoint a 2 b 2 _ hab h.1 h.2
  have hac0 : ¬(H a 2 (x ^^^ 4) ∧ H c 2 (x ^^^ 4)) := fun h => hit_disjoint a 2 c 2 _ hac h.1 h.2
  have hac1 : ¬(H a 2 ((x ^^^ 1) ^^^ 4) ∧ H c 2 ((x ^^^ 1) ^^^ 4)) := fun h => hit_disjoint a 2 c 2 _ hac h.1 h.2
  have hbc0 : ¬(H b 2 (x ^^^ 4) ∧ H c 2 (x ^^^ 4)) := fun h => hit_disjoint b 2 c 2 _ hbc h.1 h.2
  have hbc1 : ¬(H b 2 ((x ^^^ 1) ^^^ 4) ∧ H c 2 ((x ^^^ 1) ^^^ 4)) := fun h => hit_disjoint b 2 c 2 _ hbc h.1 h.2
  grind

theorem no_three_p_cross (y a b c : V)
    (hab : DP a 1 b 1) (hac : DP a 1 c 1) (hbc : DP b 1 c 1)
    (ha : cross4 a y = true) (hb : cross4 b y = true) (hc : cross4 c y = true) : False := by
  have ha' := cross_hitsP a y ha
  have hb' := cross_hitsP b y hb
  have hc' := cross_hitsP c y hc
  have hab0 : ¬(H a 1 (y ^^^ 4) ∧ H b 1 (y ^^^ 4)) := fun h => hit_disjoint a 1 b 1 _ hab h.1 h.2
  have hab1 : ¬(H a 1 ((y ^^^ 2) ^^^ 4) ∧ H b 1 ((y ^^^ 2) ^^^ 4)) := fun h => hit_disjoint a 1 b 1 _ hab h.1 h.2
  have hac0 : ¬(H a 1 (y ^^^ 4) ∧ H c 1 (y ^^^ 4)) := fun h => hit_disjoint a 1 c 1 _ hac h.1 h.2
  have hac1 : ¬(H a 1 ((y ^^^ 2) ^^^ 4) ∧ H c 1 ((y ^^^ 2) ^^^ 4)) := fun h => hit_disjoint a 1 c 1 _ hac h.1 h.2
  have hbc0 : ¬(H b 1 (y ^^^ 4) ∧ H c 1 (y ^^^ 4)) := fun h => hit_disjoint b 1 c 1 _ hbc h.1 h.2
  have hbc1 : ¬(H b 1 ((y ^^^ 2) ^^^ 4) ∧ H c 1 ((y ^^^ 2) ^^^ 4)) := fun h => hit_disjoint b 1 c 1 _ hbc h.1 h.2
  grind

theorem outside_cross (x y : V) (hp : ¬insideP x) (hq : ¬insideQ y)
    (h : reducedDep x y = true) : cross4 x y = true := by
  unfold insideP insideQ H reducedDep at *
  simp only [Bool.or_eq_true] at h
  grind

-- All three disjoint p-pairs cannot be outside when there is an outside q-pair.
theorem no_p_outside_three (y a b c : V) (hab : DP a 1 b 1)
    (hac : DP a 1 c 1) (hbc : DP b 1 c 1) (hy : ¬insideQ y)
    (ha : ¬insideP a) (hb : ¬insideP b) (hc : ¬insideP c)
    (hda : reducedDep a y = true) (hdb : reducedDep b y = true)
    (hdc : reducedDep c y = true) : False :=
  no_three_p_cross y a b c hab hac hbc (outside_cross a y ha hy hda)
    (outside_cross b y hb hy hdb) (outside_cross c y hc hy hdc)

theorem no_q_outside_three (x a b c : V) (hab : DP a 2 b 2)
    (hac : DP a 2 c 2) (hbc : DP b 2 c 2) (hx : ¬insideP x)
    (ha : ¬insideQ a) (hb : ¬insideQ b) (hc : ¬insideQ c)
    (hda : reducedDep x a = true) (hdb : reducedDep x b = true)
    (hdc : reducedDep x c = true) : False :=
  no_three_q_cross x a b c hab hac hbc (outside_cross x a hx ha hda)
    (outside_cross x b hx hb hdb) (outside_cross x c hx hc hdc)

-- Two inside pairs from one side and one from the other always collide.
theorem no_p_inside_two_q_inside (a b y : V) (hab : DP a 1 b 1)
    (hay : DP a 1 y 2) (hby : DP b 1 y 2)
    (ha : insideP a) (hb : insideP b) (hy : insideQ y) : False := by
  unfold insideP insideQ at *
  have h0 : ¬(H a 1 2 ∧ H b 1 2) := fun h => hit_disjoint a 1 b 1 2 hab h.1 h.2
  have h1 : ¬(H a 1 6 ∧ H b 1 6) := fun h => hit_disjoint a 1 b 1 6 hab h.1 h.2
  have h2 : ¬(H a 1 2 ∧ H y 2 1) := fun h => hit_disjoint a 1 y 2 3 hay (pLowCommon a h.1) (qLowCommon y h.2)
  have h3 : ¬(H a 1 6 ∧ H y 2 5) := fun h => hit_disjoint a 1 y 2 7 hay (pHighCommon a h.1) (qHighCommon y h.2)
  have h4 : ¬(H b 1 2 ∧ H y 2 1) := fun h => hit_disjoint b 1 y 2 3 hby (pLowCommon b h.1) (qLowCommon y h.2)
  have h5 : ¬(H b 1 6 ∧ H y 2 5) := fun h => hit_disjoint b 1 y 2 7 hby (pHighCommon b h.1) (qHighCommon y h.2)
  grind

theorem no_q_inside_two_p_inside (a b x : V) (hab : DP a 2 b 2)
    (hxa : DP x 1 a 2) (hxb : DP x 1 b 2)
    (ha : insideQ a) (hb : insideQ b) (hx : insideP x) : False := by
  unfold insideP insideQ at *
  have h0 : ¬(H a 2 1 ∧ H b 2 1) := fun h => hit_disjoint a 2 b 2 1 hab h.1 h.2
  have h1 : ¬(H a 2 5 ∧ H b 2 5) := fun h => hit_disjoint a 2 b 2 5 hab h.1 h.2
  have h2 : ¬(H x 1 2 ∧ H a 2 1) := fun h => hit_disjoint x 1 a 2 3 hxa (pLowCommon x h.1) (qLowCommon a h.2)
  have h3 : ¬(H x 1 6 ∧ H a 2 5) := fun h => hit_disjoint x 1 a 2 7 hxa (pHighCommon x h.1) (qHighCommon a h.2)
  have h4 : ¬(H x 1 2 ∧ H b 2 1) := fun h => hit_disjoint x 1 b 2 3 hxb (pLowCommon x h.1) (qLowCommon b h.2)
  have h5 : ¬(H x 1 6 ∧ H b 2 5) := fun h => hit_disjoint x 1 b 2 7 hxb (pHighCommon x h.1) (qHighCommon b h.2)
  grind

theorem two_inside_hit (x y : V) (hd : DP x 1 y 2) (hx : insideP x) (hy : insideQ y) :
    H x 1 2 ∨ H y 2 1 := by
  unfold insideP insideQ at *
  have h : ¬(H x 1 6 ∧ H y 2 5) := fun hh => hit_disjoint x 1 y 2 7 hd (pHighCommon x hh.1) (qHighCommon y hh.2)
  grind

-- Three pairs on each side force at least one inside and one outside pair on each.
theorem bothThree (x0 x1 x2 y0 y1 y2 : V)
    (hx0_x1 : DP x0 1 x1 1)
    (hx0_x2 : DP x0 1 x2 1)
    (_hx0_y0 : DP x0 1 y0 2)
    (_hx0_y1 : DP x0 1 y1 2)
    (_hx0_y2 : DP x0 1 y2 2)
    (hx1_x2 : DP x1 1 x2 1)
    (_hx1_y0 : DP x1 1 y0 2)
    (_hx1_y1 : DP x1 1 y1 2)
    (_hx1_y2 : DP x1 1 y2 2)
    (_hx2_y0 : DP x2 1 y0 2)
    (_hx2_y1 : DP x2 1 y1 2)
    (_hx2_y2 : DP x2 1 y2 2)
    (hy0_y1 : DP y0 2 y1 2)
    (hy0_y2 : DP y0 2 y2 2)
    (hy1_y2 : DP y1 2 y2 2)
    (dx0_y0 : reducedDep x0 y0 = true)
    (dx0_y1 : reducedDep x0 y1 = true)
    (dx0_y2 : reducedDep x0 y2 = true)
    (dx1_y0 : reducedDep x1 y0 = true)
    (dx1_y1 : reducedDep x1 y1 = true)
    (dx1_y2 : reducedDep x1 y2 = true)
    (dx2_y0 : reducedDep x2 y0 = true)
    (dx2_y1 : reducedDep x2 y1 = true)
    (dx2_y2 : reducedDep x2 y2 = true)
    : (insideP x0 ∨ insideP x1 ∨ insideP x2) ∧
      (insideQ y0 ∨ insideQ y1 ∨ insideQ y2) ∧
      (¬insideP x0 ∨ ¬insideP x1 ∨ ¬insideP x2) ∧
      (¬insideQ y0 ∨ ¬insideQ y1 ∨ ¬insideQ y2) := by
  have xn : ¬(insideP x0 ∧ insideP x1 ∧ insideP x2) :=
    fun h => no_p_inside_three x0 x1 x2 hx0_x1 hx0_x2 hx1_x2 h.1 h.2.1 h.2.2
  have yn : ¬(insideQ y0 ∧ insideQ y1 ∧ insideQ y2) :=
    fun h => no_q_inside_three y0 y1 y2 hy0_y1 hy0_y2 hy1_y2 h.1 h.2.1 h.2.2
  have xo : ¬insideP x0 ∨ ¬insideP x1 ∨ ¬insideP x2 := by grind
  have yo : ¬insideQ y0 ∨ ¬insideQ y1 ∨ ¬insideQ y2 := by grind
  have xx0 : ¬(¬insideP x0 ∧ ¬insideP x1 ∧ ¬insideP x2 ∧ ¬insideQ y0) :=
    fun h => no_p_outside_three y0 x0 x1 x2 hx0_x1 hx0_x2 hx1_x2 h.2.2.2 h.1 h.2.1 h.2.2.1 dx0_y0 dx1_y0 dx2_y0
  have xx1 : ¬(¬insideP x0 ∧ ¬insideP x1 ∧ ¬insideP x2 ∧ ¬insideQ y1) :=
    fun h => no_p_outside_three y1 x0 x1 x2 hx0_x1 hx0_x2 hx1_x2 h.2.2.2 h.1 h.2.1 h.2.2.1 dx0_y1 dx1_y1 dx2_y1
  have xx2 : ¬(¬insideP x0 ∧ ¬insideP x1 ∧ ¬insideP x2 ∧ ¬insideQ y2) :=
    fun h => no_p_outside_three y2 x0 x1 x2 hx0_x1 hx0_x2 hx1_x2 h.2.2.2 h.1 h.2.1 h.2.2.1 dx0_y2 dx1_y2 dx2_y2
  have yy0 : ¬(¬insideQ y0 ∧ ¬insideQ y1 ∧ ¬insideQ y2 ∧ ¬insideP x0) :=
    fun h => no_q_outside_three x0 y0 y1 y2 hy0_y1 hy0_y2 hy1_y2 h.2.2.2 h.1 h.2.1 h.2.2.1 dx0_y0 dx0_y1 dx0_y2
  have yy1 : ¬(¬insideQ y0 ∧ ¬insideQ y1 ∧ ¬insideQ y2 ∧ ¬insideP x1) :=
    fun h => no_q_outside_three x1 y0 y1 y2 hy0_y1 hy0_y2 hy1_y2 h.2.2.2 h.1 h.2.1 h.2.2.1 dx1_y0 dx1_y1 dx1_y2
  have yy2 : ¬(¬insideQ y0 ∧ ¬insideQ y1 ∧ ¬insideQ y2 ∧ ¬insideP x2) :=
    fun h => no_q_outside_three x2 y0 y1 y2 hy0_y1 hy0_y2 hy1_y2 h.2.2.2 h.1 h.2.1 h.2.2.1 dx2_y0 dx2_y1 dx2_y2
  grind

theorem three_three_offset_hit (x0 x1 x2 y0 y1 y2 : V)
    (hx0_x1 : DP x0 1 x1 1)
    (hx0_x2 : DP x0 1 x2 1)
    (hx0_y0 : DP x0 1 y0 2)
    (hx0_y1 : DP x0 1 y1 2)
    (hx0_y2 : DP x0 1 y2 2)
    (hx1_x2 : DP x1 1 x2 1)
    (hx1_y0 : DP x1 1 y0 2)
    (hx1_y1 : DP x1 1 y1 2)
    (hx1_y2 : DP x1 1 y2 2)
    (hx2_y0 : DP x2 1 y0 2)
    (hx2_y1 : DP x2 1 y1 2)
    (hx2_y2 : DP x2 1 y2 2)
    (hy0_y1 : DP y0 2 y1 2)
    (hy0_y2 : DP y0 2 y2 2)
    (hy1_y2 : DP y1 2 y2 2)
    (dx0_y0 : reducedDep x0 y0 = true)
    (dx0_y1 : reducedDep x0 y1 = true)
    (dx0_y2 : reducedDep x0 y2 = true)
    (dx1_y0 : reducedDep x1 y0 = true)
    (dx1_y1 : reducedDep x1 y1 = true)
    (dx1_y2 : reducedDep x1 y2 = true)
    (dx2_y0 : reducedDep x2 y0 = true)
    (dx2_y1 : reducedDep x2 y1 = true)
    (dx2_y2 : reducedDep x2 y2 = true)
    : H x0 1 2 ∨ H x1 1 2 ∨ H x2 1 2 ∨ H y0 2 1 ∨ H y1 2 1 ∨ H y2 2 1 := by
  obtain ⟨xi, yi, _, _⟩ := bothThree x0 x1 x2 y0 y1 y2 hx0_x1 hx0_x2 hx0_y0 hx0_y1 hx0_y2 hx1_x2 hx1_y0 hx1_y1 hx1_y2 hx2_y0 hx2_y1 hx2_y2 hy0_y1 hy0_y2 hy1_y2 dx0_y0 dx0_y1 dx0_y2 dx1_y0 dx1_y1 dx1_y2 dx2_y0 dx2_y1 dx2_y2
  have h0_0 := fun a b => two_inside_hit x0 y0 hx0_y0 a b
  have h0_1 := fun a b => two_inside_hit x0 y1 hx0_y1 a b
  have h0_2 := fun a b => two_inside_hit x0 y2 hx0_y2 a b
  have h1_0 := fun a b => two_inside_hit x1 y0 hx1_y0 a b
  have h1_1 := fun a b => two_inside_hit x1 y1 hx1_y1 a b
  have h1_2 := fun a b => two_inside_hit x1 y2 hx1_y2 a b
  have h2_0 := fun a b => two_inside_hit x2 y0 hx2_y0 a b
  have h2_1 := fun a b => two_inside_hit x2 y1 hx2_y1 a b
  have h2_2 := fun a b => two_inside_hit x2 y2 hx2_y2 a b
  grind

theorem four_three_impossible (x0 x1 x2 x3 y0 y1 y2 : V)
    (hx0_x1 : DP x0 1 x1 1)
    (hx0_x2 : DP x0 1 x2 1)
    (hx0_x3 : DP x0 1 x3 1)
    (hx0_y0 : DP x0 1 y0 2)
    (hx0_y1 : DP x0 1 y1 2)
    (hx0_y2 : DP x0 1 y2 2)
    (hx1_x2 : DP x1 1 x2 1)
    (hx1_x3 : DP x1 1 x3 1)
    (hx1_y0 : DP x1 1 y0 2)
    (hx1_y1 : DP x1 1 y1 2)
    (hx1_y2 : DP x1 1 y2 2)
    (hx2_x3 : DP x2 1 x3 1)
    (hx2_y0 : DP x2 1 y0 2)
    (hx2_y1 : DP x2 1 y1 2)
    (hx2_y2 : DP x2 1 y2 2)
    (hx3_y0 : DP x3 1 y0 2)
    (hx3_y1 : DP x3 1 y1 2)
    (hx3_y2 : DP x3 1 y2 2)
    (hy0_y1 : DP y0 2 y1 2)
    (hy0_y2 : DP y0 2 y2 2)
    (hy1_y2 : DP y1 2 y2 2)
    (dx0_y0 : reducedDep x0 y0 = true)
    (dx0_y1 : reducedDep x0 y1 = true)
    (dx0_y2 : reducedDep x0 y2 = true)
    (dx1_y0 : reducedDep x1 y0 = true)
    (dx1_y1 : reducedDep x1 y1 = true)
    (dx1_y2 : reducedDep x1 y2 = true)
    (dx2_y0 : reducedDep x2 y0 = true)
    (dx2_y1 : reducedDep x2 y1 = true)
    (dx2_y2 : reducedDep x2 y2 = true)
    (dx3_y0 : reducedDep x3 y0 = true)
    (dx3_y1 : reducedDep x3 y1 = true)
    (dx3_y2 : reducedDep x3 y2 = true)
    : False := by
  obtain ⟨xi, yi, xo, yo⟩ := bothThree x0 x1 x2 y0 y1 y2 hx0_x1 hx0_x2 hx0_y0 hx0_y1 hx0_y2 hx1_x2 hx1_y0 hx1_y1 hx1_y2 hx2_y0 hx2_y1 hx2_y2 hy0_y1 hy0_y2 hy1_y2 dx0_y0 dx0_y1 dx0_y2 dx1_y0 dx1_y1 dx1_y2 dx2_y0 dx2_y1 dx2_y2
  have hOut_x0_x1_x2_y0 : ¬(¬insideP x0 ∧ ¬insideP x1 ∧ ¬insideP x2 ∧ ¬insideQ y0) :=
    fun h => no_p_outside_three y0 x0 x1 x2 hx0_x1 hx0_x2 hx1_x2 h.2.2.2 h.1 h.2.1 h.2.2.1 dx0_y0 dx1_y0 dx2_y0
  have hOut_x0_x1_x2_y1 : ¬(¬insideP x0 ∧ ¬insideP x1 ∧ ¬insideP x2 ∧ ¬insideQ y1) :=
    fun h => no_p_outside_three y1 x0 x1 x2 hx0_x1 hx0_x2 hx1_x2 h.2.2.2 h.1 h.2.1 h.2.2.1 dx0_y1 dx1_y1 dx2_y1
  have hOut_x0_x1_x2_y2 : ¬(¬insideP x0 ∧ ¬insideP x1 ∧ ¬insideP x2 ∧ ¬insideQ y2) :=
    fun h => no_p_outside_three y2 x0 x1 x2 hx0_x1 hx0_x2 hx1_x2 h.2.2.2 h.1 h.2.1 h.2.2.1 dx0_y2 dx1_y2 dx2_y2
  have hOut_x0_x1_x3_y0 : ¬(¬insideP x0 ∧ ¬insideP x1 ∧ ¬insideP x3 ∧ ¬insideQ y0) :=
    fun h => no_p_outside_three y0 x0 x1 x3 hx0_x1 hx0_x3 hx1_x3 h.2.2.2 h.1 h.2.1 h.2.2.1 dx0_y0 dx1_y0 dx3_y0
  have hOut_x0_x1_x3_y1 : ¬(¬insideP x0 ∧ ¬insideP x1 ∧ ¬insideP x3 ∧ ¬insideQ y1) :=
    fun h => no_p_outside_three y1 x0 x1 x3 hx0_x1 hx0_x3 hx1_x3 h.2.2.2 h.1 h.2.1 h.2.2.1 dx0_y1 dx1_y1 dx3_y1
  have hOut_x0_x1_x3_y2 : ¬(¬insideP x0 ∧ ¬insideP x1 ∧ ¬insideP x3 ∧ ¬insideQ y2) :=
    fun h => no_p_outside_three y2 x0 x1 x3 hx0_x1 hx0_x3 hx1_x3 h.2.2.2 h.1 h.2.1 h.2.2.1 dx0_y2 dx1_y2 dx3_y2
  have hOut_x0_x2_x3_y0 : ¬(¬insideP x0 ∧ ¬insideP x2 ∧ ¬insideP x3 ∧ ¬insideQ y0) :=
    fun h => no_p_outside_three y0 x0 x2 x3 hx0_x2 hx0_x3 hx2_x3 h.2.2.2 h.1 h.2.1 h.2.2.1 dx0_y0 dx2_y0 dx3_y0
  have hOut_x0_x2_x3_y1 : ¬(¬insideP x0 ∧ ¬insideP x2 ∧ ¬insideP x3 ∧ ¬insideQ y1) :=
    fun h => no_p_outside_three y1 x0 x2 x3 hx0_x2 hx0_x3 hx2_x3 h.2.2.2 h.1 h.2.1 h.2.2.1 dx0_y1 dx2_y1 dx3_y1
  have hOut_x0_x2_x3_y2 : ¬(¬insideP x0 ∧ ¬insideP x2 ∧ ¬insideP x3 ∧ ¬insideQ y2) :=
    fun h => no_p_outside_three y2 x0 x2 x3 hx0_x2 hx0_x3 hx2_x3 h.2.2.2 h.1 h.2.1 h.2.2.1 dx0_y2 dx2_y2 dx3_y2
  have hOut_x1_x2_x3_y0 : ¬(¬insideP x1 ∧ ¬insideP x2 ∧ ¬insideP x3 ∧ ¬insideQ y0) :=
    fun h => no_p_outside_three y0 x1 x2 x3 hx1_x2 hx1_x3 hx2_x3 h.2.2.2 h.1 h.2.1 h.2.2.1 dx1_y0 dx2_y0 dx3_y0
  have hOut_x1_x2_x3_y1 : ¬(¬insideP x1 ∧ ¬insideP x2 ∧ ¬insideP x3 ∧ ¬insideQ y1) :=
    fun h => no_p_outside_three y1 x1 x2 x3 hx1_x2 hx1_x3 hx2_x3 h.2.2.2 h.1 h.2.1 h.2.2.1 dx1_y1 dx2_y1 dx3_y1
  have hOut_x1_x2_x3_y2 : ¬(¬insideP x1 ∧ ¬insideP x2 ∧ ¬insideP x3 ∧ ¬insideQ y2) :=
    fun h => no_p_outside_three y2 x1 x2 x3 hx1_x2 hx1_x3 hx2_x3 h.2.2.2 h.1 h.2.1 h.2.2.1 dx1_y2 dx2_y2 dx3_y2
  have hIn_x0_x1_y0 : ¬(insideP x0 ∧ insideP x1 ∧ insideQ y0) :=
    fun h => no_p_inside_two_q_inside x0 x1 y0 hx0_x1 hx0_y0 hx1_y0 h.1 h.2.1 h.2.2
  have hIn_x0_x1_y1 : ¬(insideP x0 ∧ insideP x1 ∧ insideQ y1) :=
    fun h => no_p_inside_two_q_inside x0 x1 y1 hx0_x1 hx0_y1 hx1_y1 h.1 h.2.1 h.2.2
  have hIn_x0_x1_y2 : ¬(insideP x0 ∧ insideP x1 ∧ insideQ y2) :=
    fun h => no_p_inside_two_q_inside x0 x1 y2 hx0_x1 hx0_y2 hx1_y2 h.1 h.2.1 h.2.2
  have hIn_x0_x2_y0 : ¬(insideP x0 ∧ insideP x2 ∧ insideQ y0) :=
    fun h => no_p_inside_two_q_inside x0 x2 y0 hx0_x2 hx0_y0 hx2_y0 h.1 h.2.1 h.2.2
  have hIn_x0_x2_y1 : ¬(insideP x0 ∧ insideP x2 ∧ insideQ y1) :=
    fun h => no_p_inside_two_q_inside x0 x2 y1 hx0_x2 hx0_y1 hx2_y1 h.1 h.2.1 h.2.2
  have hIn_x0_x2_y2 : ¬(insideP x0 ∧ insideP x2 ∧ insideQ y2) :=
    fun h => no_p_inside_two_q_inside x0 x2 y2 hx0_x2 hx0_y2 hx2_y2 h.1 h.2.1 h.2.2
  have hIn_x0_x3_y0 : ¬(insideP x0 ∧ insideP x3 ∧ insideQ y0) :=
    fun h => no_p_inside_two_q_inside x0 x3 y0 hx0_x3 hx0_y0 hx3_y0 h.1 h.2.1 h.2.2
  have hIn_x0_x3_y1 : ¬(insideP x0 ∧ insideP x3 ∧ insideQ y1) :=
    fun h => no_p_inside_two_q_inside x0 x3 y1 hx0_x3 hx0_y1 hx3_y1 h.1 h.2.1 h.2.2
  have hIn_x0_x3_y2 : ¬(insideP x0 ∧ insideP x3 ∧ insideQ y2) :=
    fun h => no_p_inside_two_q_inside x0 x3 y2 hx0_x3 hx0_y2 hx3_y2 h.1 h.2.1 h.2.2
  have hIn_x1_x2_y0 : ¬(insideP x1 ∧ insideP x2 ∧ insideQ y0) :=
    fun h => no_p_inside_two_q_inside x1 x2 y0 hx1_x2 hx1_y0 hx2_y0 h.1 h.2.1 h.2.2
  have hIn_x1_x2_y1 : ¬(insideP x1 ∧ insideP x2 ∧ insideQ y1) :=
    fun h => no_p_inside_two_q_inside x1 x2 y1 hx1_x2 hx1_y1 hx2_y1 h.1 h.2.1 h.2.2
  have hIn_x1_x2_y2 : ¬(insideP x1 ∧ insideP x2 ∧ insideQ y2) :=
    fun h => no_p_inside_two_q_inside x1 x2 y2 hx1_x2 hx1_y2 hx2_y2 h.1 h.2.1 h.2.2
  have hIn_x1_x3_y0 : ¬(insideP x1 ∧ insideP x3 ∧ insideQ y0) :=
    fun h => no_p_inside_two_q_inside x1 x3 y0 hx1_x3 hx1_y0 hx3_y0 h.1 h.2.1 h.2.2
  have hIn_x1_x3_y1 : ¬(insideP x1 ∧ insideP x3 ∧ insideQ y1) :=
    fun h => no_p_inside_two_q_inside x1 x3 y1 hx1_x3 hx1_y1 hx3_y1 h.1 h.2.1 h.2.2
  have hIn_x1_x3_y2 : ¬(insideP x1 ∧ insideP x3 ∧ insideQ y2) :=
    fun h => no_p_inside_two_q_inside x1 x3 y2 hx1_x3 hx1_y2 hx3_y2 h.1 h.2.1 h.2.2
  have hIn_x2_x3_y0 : ¬(insideP x2 ∧ insideP x3 ∧ insideQ y0) :=
    fun h => no_p_inside_two_q_inside x2 x3 y0 hx2_x3 hx2_y0 hx3_y0 h.1 h.2.1 h.2.2
  have hIn_x2_x3_y1 : ¬(insideP x2 ∧ insideP x3 ∧ insideQ y1) :=
    fun h => no_p_inside_two_q_inside x2 x3 y1 hx2_x3 hx2_y1 hx3_y1 h.1 h.2.1 h.2.2
  have hIn_x2_x3_y2 : ¬(insideP x2 ∧ insideP x3 ∧ insideQ y2) :=
    fun h => no_p_inside_two_q_inside x2 x3 y2 hx2_x3 hx2_y2 hx3_y2 h.1 h.2.1 h.2.2
  grind

theorem three_four_impossible (x0 x1 x2 y0 y1 y2 y3 : V)
    (hx0_x1 : DP x0 1 x1 1)
    (hx0_x2 : DP x0 1 x2 1)
    (hx0_y0 : DP x0 1 y0 2)
    (hx0_y1 : DP x0 1 y1 2)
    (hx0_y2 : DP x0 1 y2 2)
    (hx0_y3 : DP x0 1 y3 2)
    (hx1_x2 : DP x1 1 x2 1)
    (hx1_y0 : DP x1 1 y0 2)
    (hx1_y1 : DP x1 1 y1 2)
    (hx1_y2 : DP x1 1 y2 2)
    (hx1_y3 : DP x1 1 y3 2)
    (hx2_y0 : DP x2 1 y0 2)
    (hx2_y1 : DP x2 1 y1 2)
    (hx2_y2 : DP x2 1 y2 2)
    (hx2_y3 : DP x2 1 y3 2)
    (hy0_y1 : DP y0 2 y1 2)
    (hy0_y2 : DP y0 2 y2 2)
    (hy0_y3 : DP y0 2 y3 2)
    (hy1_y2 : DP y1 2 y2 2)
    (hy1_y3 : DP y1 2 y3 2)
    (hy2_y3 : DP y2 2 y3 2)
    (dx0_y0 : reducedDep x0 y0 = true)
    (dx0_y1 : reducedDep x0 y1 = true)
    (dx0_y2 : reducedDep x0 y2 = true)
    (dx0_y3 : reducedDep x0 y3 = true)
    (dx1_y0 : reducedDep x1 y0 = true)
    (dx1_y1 : reducedDep x1 y1 = true)
    (dx1_y2 : reducedDep x1 y2 = true)
    (dx1_y3 : reducedDep x1 y3 = true)
    (dx2_y0 : reducedDep x2 y0 = true)
    (dx2_y1 : reducedDep x2 y1 = true)
    (dx2_y2 : reducedDep x2 y2 = true)
    (dx2_y3 : reducedDep x2 y3 = true)
    : False := by
  obtain ⟨xi, yi, xo, yo⟩ := bothThree x0 x1 x2 y0 y1 y2 hx0_x1 hx0_x2 hx0_y0 hx0_y1 hx0_y2 hx1_x2 hx1_y0 hx1_y1 hx1_y2 hx2_y0 hx2_y1 hx2_y2 hy0_y1 hy0_y2 hy1_y2 dx0_y0 dx0_y1 dx0_y2 dx1_y0 dx1_y1 dx1_y2 dx2_y0 dx2_y1 dx2_y2
  have hOut_y0_y1_y2_x0 : ¬(¬insideQ y0 ∧ ¬insideQ y1 ∧ ¬insideQ y2 ∧ ¬insideP x0) :=
    fun h => no_q_outside_three x0 y0 y1 y2 hy0_y1 hy0_y2 hy1_y2 h.2.2.2 h.1 h.2.1 h.2.2.1 dx0_y0 dx0_y1 dx0_y2
  have hOut_y0_y1_y2_x1 : ¬(¬insideQ y0 ∧ ¬insideQ y1 ∧ ¬insideQ y2 ∧ ¬insideP x1) :=
    fun h => no_q_outside_three x1 y0 y1 y2 hy0_y1 hy0_y2 hy1_y2 h.2.2.2 h.1 h.2.1 h.2.2.1 dx1_y0 dx1_y1 dx1_y2
  have hOut_y0_y1_y2_x2 : ¬(¬insideQ y0 ∧ ¬insideQ y1 ∧ ¬insideQ y2 ∧ ¬insideP x2) :=
    fun h => no_q_outside_three x2 y0 y1 y2 hy0_y1 hy0_y2 hy1_y2 h.2.2.2 h.1 h.2.1 h.2.2.1 dx2_y0 dx2_y1 dx2_y2
  have hOut_y0_y1_y3_x0 : ¬(¬insideQ y0 ∧ ¬insideQ y1 ∧ ¬insideQ y3 ∧ ¬insideP x0) :=
    fun h => no_q_outside_three x0 y0 y1 y3 hy0_y1 hy0_y3 hy1_y3 h.2.2.2 h.1 h.2.1 h.2.2.1 dx0_y0 dx0_y1 dx0_y3
  have hOut_y0_y1_y3_x1 : ¬(¬insideQ y0 ∧ ¬insideQ y1 ∧ ¬insideQ y3 ∧ ¬insideP x1) :=
    fun h => no_q_outside_three x1 y0 y1 y3 hy0_y1 hy0_y3 hy1_y3 h.2.2.2 h.1 h.2.1 h.2.2.1 dx1_y0 dx1_y1 dx1_y3
  have hOut_y0_y1_y3_x2 : ¬(¬insideQ y0 ∧ ¬insideQ y1 ∧ ¬insideQ y3 ∧ ¬insideP x2) :=
    fun h => no_q_outside_three x2 y0 y1 y3 hy0_y1 hy0_y3 hy1_y3 h.2.2.2 h.1 h.2.1 h.2.2.1 dx2_y0 dx2_y1 dx2_y3
  have hOut_y0_y2_y3_x0 : ¬(¬insideQ y0 ∧ ¬insideQ y2 ∧ ¬insideQ y3 ∧ ¬insideP x0) :=
    fun h => no_q_outside_three x0 y0 y2 y3 hy0_y2 hy0_y3 hy2_y3 h.2.2.2 h.1 h.2.1 h.2.2.1 dx0_y0 dx0_y2 dx0_y3
  have hOut_y0_y2_y3_x1 : ¬(¬insideQ y0 ∧ ¬insideQ y2 ∧ ¬insideQ y3 ∧ ¬insideP x1) :=
    fun h => no_q_outside_three x1 y0 y2 y3 hy0_y2 hy0_y3 hy2_y3 h.2.2.2 h.1 h.2.1 h.2.2.1 dx1_y0 dx1_y2 dx1_y3
  have hOut_y0_y2_y3_x2 : ¬(¬insideQ y0 ∧ ¬insideQ y2 ∧ ¬insideQ y3 ∧ ¬insideP x2) :=
    fun h => no_q_outside_three x2 y0 y2 y3 hy0_y2 hy0_y3 hy2_y3 h.2.2.2 h.1 h.2.1 h.2.2.1 dx2_y0 dx2_y2 dx2_y3
  have hOut_y1_y2_y3_x0 : ¬(¬insideQ y1 ∧ ¬insideQ y2 ∧ ¬insideQ y3 ∧ ¬insideP x0) :=
    fun h => no_q_outside_three x0 y1 y2 y3 hy1_y2 hy1_y3 hy2_y3 h.2.2.2 h.1 h.2.1 h.2.2.1 dx0_y1 dx0_y2 dx0_y3
  have hOut_y1_y2_y3_x1 : ¬(¬insideQ y1 ∧ ¬insideQ y2 ∧ ¬insideQ y3 ∧ ¬insideP x1) :=
    fun h => no_q_outside_three x1 y1 y2 y3 hy1_y2 hy1_y3 hy2_y3 h.2.2.2 h.1 h.2.1 h.2.2.1 dx1_y1 dx1_y2 dx1_y3
  have hOut_y1_y2_y3_x2 : ¬(¬insideQ y1 ∧ ¬insideQ y2 ∧ ¬insideQ y3 ∧ ¬insideP x2) :=
    fun h => no_q_outside_three x2 y1 y2 y3 hy1_y2 hy1_y3 hy2_y3 h.2.2.2 h.1 h.2.1 h.2.2.1 dx2_y1 dx2_y2 dx2_y3
  have hIn_y0_y1_x0 : ¬(insideQ y0 ∧ insideQ y1 ∧ insideP x0) :=
    fun h => no_q_inside_two_p_inside y0 y1 x0 hy0_y1 hx0_y0 hx0_y1 h.1 h.2.1 h.2.2
  have hIn_y0_y1_x1 : ¬(insideQ y0 ∧ insideQ y1 ∧ insideP x1) :=
    fun h => no_q_inside_two_p_inside y0 y1 x1 hy0_y1 hx1_y0 hx1_y1 h.1 h.2.1 h.2.2
  have hIn_y0_y1_x2 : ¬(insideQ y0 ∧ insideQ y1 ∧ insideP x2) :=
    fun h => no_q_inside_two_p_inside y0 y1 x2 hy0_y1 hx2_y0 hx2_y1 h.1 h.2.1 h.2.2
  have hIn_y0_y2_x0 : ¬(insideQ y0 ∧ insideQ y2 ∧ insideP x0) :=
    fun h => no_q_inside_two_p_inside y0 y2 x0 hy0_y2 hx0_y0 hx0_y2 h.1 h.2.1 h.2.2
  have hIn_y0_y2_x1 : ¬(insideQ y0 ∧ insideQ y2 ∧ insideP x1) :=
    fun h => no_q_inside_two_p_inside y0 y2 x1 hy0_y2 hx1_y0 hx1_y2 h.1 h.2.1 h.2.2
  have hIn_y0_y2_x2 : ¬(insideQ y0 ∧ insideQ y2 ∧ insideP x2) :=
    fun h => no_q_inside_two_p_inside y0 y2 x2 hy0_y2 hx2_y0 hx2_y2 h.1 h.2.1 h.2.2
  have hIn_y0_y3_x0 : ¬(insideQ y0 ∧ insideQ y3 ∧ insideP x0) :=
    fun h => no_q_inside_two_p_inside y0 y3 x0 hy0_y3 hx0_y0 hx0_y3 h.1 h.2.1 h.2.2
  have hIn_y0_y3_x1 : ¬(insideQ y0 ∧ insideQ y3 ∧ insideP x1) :=
    fun h => no_q_inside_two_p_inside y0 y3 x1 hy0_y3 hx1_y0 hx1_y3 h.1 h.2.1 h.2.2
  have hIn_y0_y3_x2 : ¬(insideQ y0 ∧ insideQ y3 ∧ insideP x2) :=
    fun h => no_q_inside_two_p_inside y0 y3 x2 hy0_y3 hx2_y0 hx2_y3 h.1 h.2.1 h.2.2
  have hIn_y1_y2_x0 : ¬(insideQ y1 ∧ insideQ y2 ∧ insideP x0) :=
    fun h => no_q_inside_two_p_inside y1 y2 x0 hy1_y2 hx0_y1 hx0_y2 h.1 h.2.1 h.2.2
  have hIn_y1_y2_x1 : ¬(insideQ y1 ∧ insideQ y2 ∧ insideP x1) :=
    fun h => no_q_inside_two_p_inside y1 y2 x1 hy1_y2 hx1_y1 hx1_y2 h.1 h.2.1 h.2.2
  have hIn_y1_y2_x2 : ¬(insideQ y1 ∧ insideQ y2 ∧ insideP x2) :=
    fun h => no_q_inside_two_p_inside y1 y2 x2 hy1_y2 hx2_y1 hx2_y2 h.1 h.2.1 h.2.2
  have hIn_y1_y3_x0 : ¬(insideQ y1 ∧ insideQ y3 ∧ insideP x0) :=
    fun h => no_q_inside_two_p_inside y1 y3 x0 hy1_y3 hx0_y1 hx0_y3 h.1 h.2.1 h.2.2
  have hIn_y1_y3_x1 : ¬(insideQ y1 ∧ insideQ y3 ∧ insideP x1) :=
    fun h => no_q_inside_two_p_inside y1 y3 x1 hy1_y3 hx1_y1 hx1_y3 h.1 h.2.1 h.2.2
  have hIn_y1_y3_x2 : ¬(insideQ y1 ∧ insideQ y3 ∧ insideP x2) :=
    fun h => no_q_inside_two_p_inside y1 y3 x2 hy1_y3 hx2_y1 hx2_y3 h.1 h.2.1 h.2.2
  have hIn_y2_y3_x0 : ¬(insideQ y2 ∧ insideQ y3 ∧ insideP x0) :=
    fun h => no_q_inside_two_p_inside y2 y3 x0 hy2_y3 hx0_y2 hx0_y3 h.1 h.2.1 h.2.2
  have hIn_y2_y3_x1 : ¬(insideQ y2 ∧ insideQ y3 ∧ insideP x1) :=
    fun h => no_q_inside_two_p_inside y2 y3 x1 hy2_y3 hx1_y2 hx1_y3 h.1 h.2.1 h.2.2
  have hIn_y2_y3_x2 : ¬(insideQ y2 ∧ insideQ y3 ∧ insideP x2) :=
    fun h => no_q_inside_two_p_inside y2 y3 x2 hy2_y3 hx2_y2 hx2_y3 h.1 h.2.1 h.2.2
  grind

-- Censused upper bounds enter only as explicit hypotheses in this arithmetic
-- reduction.  The exhaustive C++ orbit enumeration is a separate certificate.
def upper (h : Nat) : Nat := if h == 1 then 117 else if h == 2 then 112 else if h == 3 then 108 else 96

theorem sparse_deletion_impossible (h k m : Nat) (hh : 0 < h) (hk : h ≤ k) (hk4 : k ≤ 4)
    (hm : m ≤ upper h)
    (he : 124 ≤ m + 3*h + h*(k-h) + h*(h-1)/2) : False := by
  have cases : h = 1 ∨ h = 2 ∨ h = 3 ∨ h = 4 := by omega
  rcases cases with h1 | h2 | h3 | h4 <;> subst h <;> simp [upper] at * <;> omega

-- Stronger extremal consequence for each 13 <= n <= 19, not only n=19.
def M7 (n : Nat) : Nat := match n with
  | 13 => 75 | 14 => 85 | 15 => 96 | 16 => 108 | 17 => 112 | 18 => 117 | 19 => 123
  | _ => 0

def kBound (n : Nat) : Nat := match n with
  | 15 => 1 | 16 => 1 | 17 => 2 | 18 => 3 | 19 => 4 | _ => 0

theorem root_bound_table (n : Nat) (hn : 13 ≤ n) (hn' : n ≤ 19) :
    n*(kBound n + 1) > n*(n-1) - 2*(M7 n + 1) := by
  have nc : n=13 ∨ n=14 ∨ n=15 ∨ n=16 ∨ n=17 ∨ n=18 ∨ n=19 := by omega
  rcases nc with h|h|h|h|h|h|h <;> subst n <;> decide

theorem all_sparse_table (n k h : Nat) (hn : 13 ≤ n) (hn' : n ≤ 19)
    (hk : k ≤ kBound n) (hh : h ≤ k) :
    M7 (n-h) + 3*h + h*(k-h) + h*(h-1)/2 ≤ M7 n := by
  have nc : n=13 ∨ n=14 ∨ n=15 ∨ n=16 ∨ n=17 ∨ n=18 ∨ n=19 := by omega
  have hc : h=0 ∨ h=1 ∨ h=2 ∨ h=3 ∨ h=4 := by
    rcases nc with hn|hn|hn|hn|hn|hn|hn <;> subst n <;> simp [kBound] at hk <;> omega
  rcases nc with hn|hn|hn|hn|hn|hn|hn <;> subst n <;> rcases hc with h0|h1|h2|h3|h4 <;> subst h <;>
    simp [kBound, M7] at * <;> omega

def coverage (xs : List Nat) : Nat := ((List.range 128).filter (fun z =>
  z != 0 && xs.any (fun x => xs.any (fun y => (x ^^^ y) == z)))).length

def w15 : List Nat := [0,1,2,3,4,8,16,28,32,45,54,59,64,78,87]
def w16 : List Nat := [0,1,2,3,4,8,16,28,32,45,54,59,64,78,87,89]
def w17 : List Nat := [0,1,2,3,4,8,12,16,21,32,38,56,63,64,90,107,113]
def w18 : List Nat := [0,1,2,3,4,8,12,16,21,26,32,38,43,53,64,95,109,114]
def w19 : List Nat := [0,1,2,3,4,8,12,16,21,26,32,38,43,53,59,64,95,109,114]
def w20 : List Nat := [1,5,15,19,22,36,37,48,54,59,63,64,66,71,80,81,88,93,124,127]

def valid (xs : List Nat) (t d : Nat) : Prop := xs.length = t ∧ xs.Nodup ∧
  xs.all (fun x => decide (x < 128)) = true ∧ coverage xs = d
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem witness15 : valid w15 15 96 := by unfold valid; decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem witness16 : valid w16 16 108 := by unfold valid; decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem witness17 : valid w17 17 112 := by unfold valid; decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem witness18 : valid w18 18 117 := by unfold valid; decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem witness19 : valid w19 19 123 := by unfold valid; decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem witness20 : valid w20 20 127 := by unfold valid; decide

#print axioms root_bound_table
#print axioms all_sparse_table
#print axioms sparse_deletion_impossible
#print axioms witness15
#print axioms witness16
#print axioms witness17
#print axioms witness18
#print axioms witness19
#print axioms witness20
#print axioms dependence_reduction
#print axioms three_three_offset_hit
#print axioms four_three_impossible
#print axioms three_four_impossible
end MatroidRankSeven26
