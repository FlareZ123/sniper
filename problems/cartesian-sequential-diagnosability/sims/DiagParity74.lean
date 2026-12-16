import Std

namespace DiagParity74

-- Each coordinate records the two code signs and the alphabet label.
abbrev Coord := Int × Int × Int

def gap (xs : List Coord) : Int :=
  (xs.map fun p => (p.1 - p.2.1) * p.2.2).sum

def negs (xs : List Coord) : Nat :=
  (xs.filter fun p => p.2.2 == -1).length

def admissible (p : Coord) : Prop :=
  (p.1 = -1 ∨ p.1 = 1) ∧ (p.2.1 = -1 ∨ p.2.1 = 1) ∧
  (-1 ≤ p.2.2 ∧ p.2.2 ≤ 1)

-- A difference of literal sign scores is even (including zero labels).
theorem gap_even (xs : List Coord) (h : ∀ p ∈ xs, admissible p) :
    ∃ z : Int, gap xs = 2 * z := by
  induction xs with
  | nil => exact ⟨0, rfl⟩
  | cons p xs ih =>
    have hp := h p (by simp)
    obtain ⟨z, hz⟩ := ih (fun q hq => h q (by simp [hq]))
    rcases p with ⟨a,b,c⟩
    change (a = -1 ∨ a = 1) ∧ (b = -1 ∨ b = 1) ∧ (-1 ≤ c ∧ c ≤ 1) at hp
    rcases hp.1 with ha | ha <;> rcases hp.2.1 with hb | hb
    · refine ⟨z, ?_⟩; simp [gap, ha, hb] at hz ⊢; omega
    · refine ⟨z-c, ?_⟩; simp [gap, ha, hb] at hz ⊢; omega
    · refine ⟨z+c, ?_⟩; simp [gap, ha, hb] at hz ⊢; omega
    · refine ⟨z, ?_⟩; simp [gap, ha, hb] at hz ⊢; omega

-- The one-coordinate crossing forces both endpoint gaps to be exactly two
-- and a plus/minus symbol swap (a zero-label edge cannot cross).
theorem crossing_scalar (a b x y u v : Int)
    (ha : a = -1 ∨ a = 1) (hb : b = -1 ∨ b = 1)
    (hx : -1 ≤ x ∧ x ≤ 1) (hy : -1 ≤ y ∧ y ≤ 1)
    (hu : 2 ≤ u) (hv : v ≤ -2)
    (he : v-u = (a-b)*(y-x)) :
    u = 2 ∧ v = -2 ∧ ((x = -1 ∧ y = 1) ∨ (x = 1 ∧ y = -1)) := by
  rcases ha with ha | ha <;> rcases hb with hb | hb <;>
    rw [ha,hb] at he <;> simp at he <;> omega

-- The exact literal list score difference at a one-coordinate edit.
theorem gap_edit (pre post : List Coord) (a b x y : Int) :
    gap (pre ++ (a,b,y)::post) - gap (pre ++ (a,b,x)::post)
      = (a-b)*(y-x) := by
  simp [gap, List.sum_append, Int.mul_sub]
  omega

-- Count the actual negative labels, not just an abstract edge coloring.
theorem negs_edit (pre post : List Coord) (a b x : Int) :
    negs (pre ++ (a,b,x)::post) = negs pre + negs post +
      (if x = -1 then 1 else 0) := by
  by_cases h : x = -1 <;> simp [negs,h,List.filter_append] <;> omega

theorem crossing_literal (pre post : List Coord) (a b x y : Int)
    (ha : a = -1 ∨ a = 1) (hb : b = -1 ∨ b = 1)
    (hx : -1 ≤ x ∧ x ≤ 1) (hy : -1 ≤ y ∧ y ≤ 1)
    (hu : 2 ≤ gap (pre ++ (a,b,x)::post))
    (hv : gap (pre ++ (a,b,y)::post) ≤ -2) :
    gap (pre ++ (a,b,x)::post) = 2 ∧
    gap (pre ++ (a,b,y)::post) = -2 ∧
    negs (pre ++ (a,b,x)::post) % 2 ≠ negs (pre ++ (a,b,y)::post) % 2 := by
  obtain ⟨hu', hv', hs⟩ := crossing_scalar a b x y _ _ ha hb hx hy hu hv (gap_edit pre post a b x y)
  refine ⟨hu', hv', ?_⟩
  rw [negs_edit, negs_edit]
  rcases hs with ⟨hx',hy'⟩ | ⟨hx',hy'⟩ <;> simp [hx',hy'] <;> omega

-- Thus keeping gap-two vertices of only one parity can never keep both
-- endpoints of any crossing. This is the precise separator assertion.
theorem one_parity_cuts_crossing (pre post : List Coord) (a b x y : Int)
    (e : Nat) (he : e < 2)
    (ha : a = -1 ∨ a = 1) (hb : b = -1 ∨ b = 1)
    (hx : -1 ≤ x ∧ x ≤ 1) (hy : -1 ≤ y ∧ y ≤ 1)
    (hu : 2 ≤ gap (pre ++ (a,b,x)::post))
    (hv : gap (pre ++ (a,b,y)::post) ≤ -2) :
    (gap (pre ++ (a,b,x)::post) = 2 ∧ negs (pre ++ (a,b,x)::post) % 2 = e) ∨
    (gap (pre ++ (a,b,y)::post) = -2 ∧ negs (pre ++ (a,b,y)::post) % 2 = e) := by
  obtain ⟨hx',hy',hp⟩ := crossing_literal pre post a b x y ha hb hx hy hu hv
  omega

-- A single label edit changes any signed score by at most two.
theorem score_edit_bound (a x y u v : Int)
    (ha : a = -1 ∨ a = 1) (hx : -1 ≤ x ∧ x ≤ 1)
    (hy : -1 ≤ y ∧ y ≤ 1) (h : v-u = a*(y-x)) :
    -2 ≤ v-u ∧ v-u ≤ 2 := by
  rcases ha with ha | ha <;> rw [ha] at h <;> simp at h <;> omega

-- If a neighbor is a unique winner, any possible touching cell's winner
-- is within two of the old maximum.  Near-max multiplicity expands by 4.
theorem touching_gap (a b a' b' : Int)
    (ha : -2 ≤ a'-a ∧ a'-a ≤ 2)
    (hb : -2 ≤ b'-b ∧ b'-b ≤ 2) (hw : b'+2 ≤ a') : b-a ≤ 2 := by omega

theorem multiplicity_gap (m z m' z' : Int)
    (hm : m'-m ≤ 2) (hz : -2 ≤ z'-z) (h : m-z ≤ 2) : m'-z' ≤ 6 := by omega

-- With one exceptional parity removed, the deficit budget charges all ties
-- and only half of gap-two vertices, rather than both gap-two parities.
theorem parity_budget (T G0 G1 K B : Nat)
    (h : K*(2*T+G0+G1) ≤ B) :
    2*K*(T+min G0 G1) ≤ B := by
  have hm0 := Nat.min_le_left G0 G1
  have hm1 := Nat.min_le_right G0 G1
  have hs : 2*(T+min G0 G1) ≤ 2*T+G0+G1 := by omega
  have hh := Nat.mul_le_mul_left K hs
  have he : K*(2*(T+min G0 G1)) = 2*K*(T+min G0 G1) := by ac_rfl
  omega

-- A30's two-flip identity counts each signed coordinate term n-1 times.
theorem sum_add_const (x : Int) (xs : List Int) :
    (xs.map (fun y => x+y)).sum = (xs.length : Int)*x + xs.sum := by
  induction xs with
  | nil => simp
  | cons y ys ih =>
    simp [ih, Int.add_mul]
    omega

def pairSum : List Int → Int
  | [] => 0
  | x::xs => (xs.map (fun y => x+y)).sum + pairSum xs

theorem pairSum_eq (xs : List Int) :
    pairSum xs = ((xs.length : Int)-1)*xs.sum := by
  induction xs with
  | nil => simp [pairSum]
  | cons x ys ih =>
    simp [pairSum, sum_add_const, ih, Int.sub_mul, Int.mul_add]
    omega

-- In the actual two-score model, each favorable sign flip increases the
-- competitor-minus-winner gap by four; two favorable flips give >= 4.
theorem two_flip_gap (a b x c d y u v : Int)
    (ha : a*x = 1) (hb : b*x = -1)
    (hc : c*y = 1) (hd : d*y = -1)
    (hu : u ≤ 4)
    (he : v-u = (a-b)*(-x-x) + (c-d)*(-y-y)) : v ≤ -4 := by
  have e1 : (a-b)*(-x-x) = -2*(a*x-b*x) := by grind
  have e2 : (c-d)*(-y-y) = -2*(c*y-d*y) := by grind
  omega

-- Arithmetic in the count of unordered favorable pairs.
theorem pair_count_budget (m n : Nat) (hn : 32 ≤ n) (hm : n ≤ 16*m) :
    n*n ≤ 512*m*(m-1) := by
  have h2 : n ≤ 32*(m-1) := by omega
  have h := Nat.mul_le_mul hm h2
  have he : (16*m)*(32*(m-1)) = 512*m*(m-1) := by
    change (16*m)*(32*(m-1)) = (16*32)*m*(m-1)
    ac_rfl
  omega

end DiagParity74

#print axioms DiagParity74.gap_even
#print axioms DiagParity74.crossing_scalar
#print axioms DiagParity74.gap_edit
#print axioms DiagParity74.negs_edit
#print axioms DiagParity74.crossing_literal
#print axioms DiagParity74.one_parity_cuts_crossing
#print axioms DiagParity74.score_edit_bound
#print axioms DiagParity74.touching_gap
#print axioms DiagParity74.multiplicity_gap
#print axioms DiagParity74.parity_budget
#print axioms DiagParity74.sum_add_const
#print axioms DiagParity74.pairSum_eq
#print axioms DiagParity74.two_flip_gap
#print axioms DiagParity74.pair_count_budget
