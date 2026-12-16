import Std

set_option linter.unusedSimpArgs false

namespace ScalarCut49

/-- Exact strict feasibility of a common overlap mass. -/
theorem overlapFeasible (h u v : Rat) (hh : 0 ≤ h) :
    (∃ x : Rat, 0 ≤ x ∧ x ≤ h ∧ h - u < x ∧ x < v) ↔
    0 < u ∧ 0 < v ∧ h < u + v := by
  constructor
  · rintro ⟨x, hx0, hxh, hxu, hxv⟩
    grind
  · rintro ⟨hu, hv, huv⟩
    by_cases h0 : h = 0
    · exact ⟨0, by grind, by grind, by grind, hv⟩
    · by_cases hu' : h - u < 0
      · exact ⟨0, by grind, hh, hu', hv⟩
      · by_cases hv' : h < v
        · exact ⟨h, hh, by grind, by grind, hv'⟩
        · refine ⟨(h-u+v)/2, ?_, ?_, ?_, ?_⟩ <;> grind

/-- Scalar-center gap condition with overlap of positive and negative cuts. -/
theorem gapCriterion (h r s e q0 q1 : Rat) (hh : 0 ≤ h) :
    (∃ x : Rat, 0 ≤ x ∧ x ≤ h ∧ e < r-h+x-q0*r ∧ e < q1*s-x) ↔
    0 < (1-q0)*r-e ∧ 0 < q1*s-e ∧ h < (1-q0)*r-e+(q1*s-e) := by
  have t := overlapFeasible h ((1-q0)*r-e) (q1*s-e) hh
  constructor
  · rintro ⟨x, a, b, c, d⟩
    apply t.mp
    refine ⟨x,a,b,?_,?_⟩ <;> grind
  · intro hyp
    obtain ⟨x,a,b,c,d⟩ := t.mpr hyp
    exact ⟨x,a,b,by grind,by grind⟩

/-- Strict next-center threshold. -/
theorem gapThreshold (h s e u q : Rat) (_hs : 0 < s) :
    (0 < u ∧ 0 < q*s-e ∧ h < u+(q*s-e)) ↔
    0 < u ∧ e + max 0 (h-u) < q*s := by
  constructor <;> intro H
  · obtain ⟨hu,hv,hh⟩ := H
    exact ⟨hu,by grind⟩
  · obtain ⟨hu,hv⟩ := H
    refine ⟨hu,?_,?_⟩ <;> grind

/-- Complement discrepancy expressed by missing pieces; key strip enlargement inequality. -/
theorem stripEnlargement (a b c d h t alpha beta : Rat)
    (hb : b ≤ 1) (hd : d ≤ 1) (hh : 0 ≤ h)
    (ht : 1-t ≤ (1-b)+(1-d))
    (ha : h ≤ alpha*a) (hc : h ≤ beta*c) :
    alpha*a*b+beta*c*d-h*t ≤ alpha*a+beta*c-h := by
  have e1 : 0 ≤ (alpha*a-h)*(1-b) := by exact Rat.mul_nonneg (by grind) (by grind)
  have e2 : 0 ≤ (beta*c-h)*(1-d) := by exact Rat.mul_nonneg (by grind) (by grind)
  have e3 : 0 ≤ h*((1-b)+(1-d)-(1-t)) := by exact Rat.mul_nonneg (by grind) (by grind)
  grind

/-- All weights in a finite cell family, with a Boolean mask for each cut. -/
def mass {α : Type} (l : List α) (f : α → Rat) : Rat := (l.map f).sum

def cutMass {α : Type} (l : List α) (r : α → Bool) (a : α → Rat) : Rat :=
  mass l (fun i => if r i then a i else 0)

def cutCard {α : Type} (l : List α) (r : α → Bool) : Rat := cutMass l r (fun _ => 1)

def both {α : Type} (r s : α → Bool) : α → Bool := fun i => r i && s i

def only {α : Type} (r s : α → Bool) : α → Bool := fun i => r i && !s i

theorem massMono {α : Type} (l : List α) (f g : α → Rat) (h : ∀ i, f i ≤ g i) :
    mass l f ≤ mass l g := by
  induction l with
  | nil => simp [mass]
  | cons i l ih =>
    simp [mass, List.sum_cons] at *
    have := h i
    grind

theorem massScale {α : Type} (l : List α) (f : α → Rat) (c : Rat) :
    mass l (fun i => c * f i) = c * mass l f := by
  induction l with
  | nil => simp [mass]
  | cons i l ih =>
    simp [mass, List.sum_cons] at *
    grind

theorem massZero {α : Type} (l : List α) : mass l (fun _ => 0) = 0 := by
  induction l with
  | nil => simp [mass]
  | cons i l ih => simp [mass, List.sum_cons] at *; grind

theorem cutDecompose {α : Type} (l : List α) (r s : α → Bool) (a : α → Rat) :
    cutMass l r a = cutMass l (both r s) a + cutMass l (only r s) a := by
  induction l with
  | nil => simp [cutMass, mass]; grind
  | cons i l ih =>
    simp [cutMass, mass, List.sum_cons, both, only] at *
    cases hr : r i <;> cases hs : s i <;> simp [hr,hs] <;> grind

theorem cutSwap {α : Type} (l : List α) (r s : α → Bool) (a : α → Rat) :
    cutMass l (both r s) a = cutMass l (both s r) a := by
  congr 1
  funext i
  simp [both, Bool.and_comm]

theorem cutMono {α : Type} (l : List α) (r : α → Bool) (a b : α → Rat)
    (h : ∀ i, a i ≤ b i) : cutMass l r a ≤ cutMass l r b := by
  apply massMono
  intro i
  split <;> grind

theorem cutZero {α : Type} (l : List α) (r : α → Bool) : cutMass l r (fun _ => 0) = 0 := by
  simp [cutMass, massZero]

theorem cutConst {α : Type} (l : List α) (r : α → Bool) (c : Rat) :
    cutMass l r (fun _ => c) = c * cutCard l r := by
  unfold cutCard cutMass
  rw [← massScale]
  congr 1
  funext i
  split <;> simp

theorem cutCongr {α : Type} (l : List α) (r : α → Bool) (a b : α → Rat)
    (h : ∀ i, r i = true → a i = b i) : cutMass l r a = cutMass l r b := by
  unfold cutMass
  congr 1
  funext i
  cases hr : r i <;> simp [hr, h]

theorem cutBounds {α : Type} (l : List α) (r : α → Bool) (a : α → Rat)
    (h : ∀ i, 0 ≤ a i ∧ a i ≤ 1) : 0 ≤ cutMass l r a ∧ cutMass l r a ≤ cutCard l r := by
  have t := cutMono l r (fun _ => 0) a (fun i => (h i).1)
  rw [cutZero] at t
  exact ⟨t, cutMono l r a (fun _ => 1) (fun i => (h i).2)⟩

/-- Exact finite-matrix gap criterion, proved over rationals, with arbitrary finite cell masks. -/
theorem finiteGapCriterion {α : Type} (l : List α) (r s : α → Bool) (e q0 q1 : Rat) :
    (∃ a : α → Rat, (∀ i, 0 ≤ a i ∧ a i ≤ 1) ∧
      e < cutMass l r a - q0 * cutCard l r ∧ e < q1 * cutCard l s - cutMass l s a) ↔
    0 < (1-q0)*cutCard l r-e ∧ 0 < q1*cutCard l s-e ∧
      cutCard l (both r s) < (1-q0)*cutCard l r-e+(q1*cutCard l s-e) := by
  let h := cutCard l (both r s)
  have hh : 0 ≤ h := (cutBounds l (both r s) (fun _ => 1) (by intro; grind)).1
  have dr := cutDecompose l r s (fun _ => 1)
  have ds := cutDecompose l s r (fun _ => 1)
  have swapC := cutSwap l r s (fun _ => 1)
  change cutCard l r = h + cutCard l (only r s) at dr
  change cutCard l s = cutCard l (both s r) + cutCard l (only s r) at ds
  change h = cutCard l (both s r) at swapC
  rw [← swapC] at ds
  constructor
  · rintro ⟨a, ha, hp, hn⟩
    apply (gapCriterion h (cutCard l r) (cutCard l s) e q0 q1 hh).mp
    refine ⟨cutMass l (both r s) a, ?_, ?_, ?_, ?_⟩
    · exact (cutBounds l (both r s) a ha).1
    · exact (cutBounds l (both r s) a ha).2
    · have d := cutDecompose l r s a
      have b := (cutBounds l (only r s) a ha).2
      grind
    · have d := cutDecompose l s r a
      have b := (cutBounds l (only s r) a ha).1
      rw [← cutSwap l r s a] at d
      grind
  · intro H
    obtain ⟨x, hx0, hxh, hp, hn⟩ :=
      (gapCriterion h (cutCard l r) (cutCard l s) e q0 q1 hh).mpr H
    let c := if h = 0 then 0 else x / h
    have hc : 0 ≤ c ∧ c ≤ 1 := by
      dsimp [c]
      split
      · grind
      · have hh' : 0 < h := by grind
        have he := Rat.div_mul_cancel (a := x) (b := h) (by grind)
        constructor
        · exact Rat.mul_nonneg hx0 (Rat.le_of_lt (Rat.inv_pos.mpr hh'))
        · by_cases hle : x/h ≤ 1
          · exact hle
          · have hl : 1 < x/h := by grind
            have hm := Rat.mul_lt_mul_of_pos_right hl hh'
            grind
    have hcx : c*h = x := by
      dsimp [c]
      split
      · grind
      · exact Rat.div_mul_cancel (by grind)
    let a : α → Rat := fun i => if r i then if s i then c else 1 else 0
    have ha : ∀ i, 0 ≤ a i ∧ a i ≤ 1 := by
      intro i
      dsimp [a]
      split <;> (try split) <;> grind
    have hab : cutMass l (both r s) a = x := by
      calc
        cutMass l (both r s) a = cutMass l (both r s) (fun _ => c) := by
          apply cutCongr
          intro i hi
          cases hr : r i <;> cases hs : s i <;> simp [both,hr,hs,a] at *
        _ = c * h := cutConst l (both r s) c
        _ = x := hcx
    have har : cutMass l (only r s) a = cutCard l (only r s) := by
      apply cutCongr
      intro i hi
      cases hr : r i <;> cases hs : s i <;> simp [only,hr,hs,a] at *
    have has : cutMass l (only s r) a = 0 := by
      rw [← cutZero l (only s r)]
      apply cutCongr
      intro i hi
      cases hr : r i <;> cases hs : s i <;> simp [only,hr,hs,a] at *
    refine ⟨a,ha,?_,?_⟩
    · have d := cutDecompose l r s a
      rw [hab,har] at d
      grind
    · have d := cutDecompose l s r a
      rw [← cutSwap l r s a,hab,has] at d
      grind

/-- Mask cardinality is an integer count. -/
theorem cardCount {α : Type} (l : List α) (r : α → Bool) :
    cutCard l r = (l.countP r : Rat) := by
  induction l with
  | nil => simp [cutCard, cutMass, mass]
  | cons i l ih =>
    simp [cutCard, cutMass, mass, List.sum_cons] at *
    cases hr : r i <;> simp [hr, List.countP_cons] <;> grind

theorem countOverlapLower {α : Type} (l : List α) (r s : α → Bool) :
    l.countP r + l.countP s ≤ l.length + l.countP (both r s) := by
  induction l with
  | nil => simp
  | cons i l ih =>
    simp [List.countP_cons, both]
    cases hr : r i <;> cases hs : s i <;> simp [hr,hs] <;> omega

def productCells {α β : Type} (l : List α) (m : List β) : List (α × β) :=
  l.flatMap (fun i => m.map (fun j => (i,j)))

def rectangle {α β : Type} (r : α → Bool) (s : β → Bool) : α × β → Bool :=
  fun ij => r ij.1 && s ij.2

theorem productCount {α β : Type} (l : List α) (m : List β) (r : α → Bool) (s : β → Bool) :
    (productCells l m).countP (rectangle r s) = l.countP r * m.countP s := by
  induction l with
  | nil => simp [productCells]
  | cons i l ih =>
    simp [productCells, List.countP_cons] at *
    cases hr : r i <;> simp [Function.comp_def, rectangle, hr] <;> grind

theorem rectangleOverlap {α β : Type} (r s : α → Bool) (u v : β → Bool) :
    both (rectangle r u) (rectangle s v) = rectangle (both r s) (both u v) := by
  funext ij
  simp [both, rectangle, Bool.and_assoc, Bool.and_left_comm, Bool.and_comm]

def prefixMask (a : Nat) : Nat → Bool := fun i => decide (i < a)
def suffixMask (b : Nat) : Nat → Bool := fun i => decide (b ≤ i)

theorem prefixCount (n a : Nat) : (List.range n).countP (prefixMask a) = min n a := by
  induction n with
  | zero => simp [prefixMask]
  | succ n ih =>
    rw [List.range_succ, List.countP_append, ih]
    simp [prefixMask]
    split <;> omega

theorem intervalCount (n a b : Nat) :
    (List.range n).countP (both (prefixMask a) (suffixMask b)) = min n a - b := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [List.range_succ, List.countP_append, ih]
    simp [both, prefixMask, suffixMask]
    split <;> omega

theorem suffixCount (n b : Nat) : (List.range n).countP (suffixMask b) = n - b := by
  have t := intervalCount n n b
  rw [Nat.min_self] at t
  have e : (List.range n).countP (both (prefixMask n) (suffixMask b)) =
      (List.range n).countP (suffixMask b) := by
    apply Nat.le_antisymm <;> apply List.countP_mono_left
    · intro i hi h
      simp [both,prefixMask,suffixMask] at *
      omega
    · intro i hi h
      simp [both,prefixMask,suffixMask] at *
      omega
  rwa [e] at t

theorem minimumOverlapRealized (n a c : Nat) (ha : a ≤ n) (hc : c ≤ n) :
    ∃ r s : Nat → Bool, (List.range n).countP r = a ∧
      (List.range n).countP s = c ∧
      (List.range n).countP (both r s) = a + c - n := by
  refine ⟨prefixMask a,suffixMask (n-c),?_,?_,?_⟩
  · rw [prefixCount]; omega
  · rw [suffixCount]; omega
  · rw [intervalCount]; omega

def grid (n : Nat) : List (Nat × Nat) := productCells (List.range n) (List.range n)

theorem rectCard (n : Nat) (r s : Nat → Bool) :
    cutCard (grid n) (rectangle r s) =
    (((List.range n).countP r * (List.range n).countP s : Nat) : Rat) := by
  rw [cardCount, grid, productCount]

theorem overlapCard (n : Nat) (r s u v : Nat → Bool) :
    cutCard (grid n) (both (rectangle r u) (rectangle s v)) =
    (((List.range n).countP (both r s) * (List.range n).countP (both u v) : Nat) : Rat) := by
  rw [rectangleOverlap, rectCard]

/-- Existence of a positive cut failure at q0 and a negative one at q1,
    on an actual finite n-by-n rational matrix, with rectangle masks. -/
def HasGap (n : Nat) (e q0 q1 : Rat) : Prop :=
  ∃ r s u v : Nat → Bool, ∃ a : Nat × Nat → Rat,
    (∀ i, 0 ≤ a i ∧ a i ≤ 1) ∧
    e < cutMass (grid n) (rectangle r u) a - q0 * cutCard (grid n) (rectangle r u) ∧
    e < q1 * cutCard (grid n) (rectangle s v) - cutMass (grid n) (rectangle s v) a

/-- The gap test searches only four integer side lengths. -/
def ShapeGap (n : Nat) (e q0 q1 : Rat) : Prop :=
  ∃ a b c d : Nat, a ≤ n ∧ b ≤ n ∧ c ≤ n ∧ d ≤ n ∧
    0 < (1-q0)*((a*b : Nat) : Rat)-e ∧ 0 < q1*((c*d : Nat) : Rat)-e ∧
    (((a+c-n)*(b+d-n) : Nat) : Rat) <
      (1-q0)*((a*b : Nat) : Rat)-e+(q1*((c*d : Nat) : Rat)-e)

theorem shapeGapExact (n : Nat) (e q0 q1 : Rat) : HasGap n e q0 q1 ↔ ShapeGap n e q0 q1 := by
  constructor
  · rintro ⟨r,s,u,v,w,hw,hp,hn⟩
    let a := (List.range n).countP r
    let b := (List.range n).countP u
    let c := (List.range n).countP s
    let d := (List.range n).countP v
    have ha : a ≤ n := by dsimp [a]; simpa using List.countP_le_length (p := r) (l := List.range n)
    have hb : b ≤ n := by dsimp [b]; simpa using List.countP_le_length (p := u) (l := List.range n)
    have hc : c ≤ n := by dsimp [c]; simpa using List.countP_le_length (p := s) (l := List.range n)
    have hd : d ≤ n := by dsimp [d]; simpa using List.countP_le_length (p := v) (l := List.range n)
    have x := (finiteGapCriterion (grid n) (rectangle r u) (rectangle s v) e q0 q1).mp ⟨w,hw,hp,hn⟩
    rw [rectCard,rectCard,overlapCard] at x
    have h1 := countOverlapLower (List.range n) r s
    have h2 := countOverlapLower (List.range n) u v
    simp only [List.length_range] at h1 h2
    have k1 : a+c-n ≤ (List.range n).countP (both r s) := by dsimp [a,c]; omega
    have k2 : b+d-n ≤ (List.range n).countP (both u v) := by dsimp [b,d]; omega
    have hmin := Nat.mul_le_mul k1 k2
    have hrat := Rat.natCast_le_natCast.mpr hmin
    refine ⟨a,b,c,d,ha,hb,hc,hd,x.1,x.2.1,?_⟩
    have hh := x.2.2
    grind
  · rintro ⟨a,b,c,d,ha,hb,hc,hd,hp,hn,hh⟩
    obtain ⟨r,s,hr,hs,hrs⟩ := minimumOverlapRealized n a c ha hc
    obtain ⟨u,v,hu,hv,huv⟩ := minimumOverlapRealized n b d hb hd
    refine ⟨r,s,u,v,?_⟩
    apply (finiteGapCriterion (grid n) (rectangle r u) (rectangle s v) e q0 q1).mpr
    rw [rectCard,rectCard,overlapCard,hr,hs,hu,hv,hrs,huv]
    exact ⟨hp,hn,hh⟩

end ScalarCut49

#print axioms ScalarCut49.overlapFeasible
#print axioms ScalarCut49.gapCriterion
#print axioms ScalarCut49.gapThreshold
#print axioms ScalarCut49.stripEnlargement

#print axioms ScalarCut49.finiteGapCriterion

#print axioms ScalarCut49.minimumOverlapRealized
#print axioms ScalarCut49.rectCard
#print axioms ScalarCut49.overlapCard

#print axioms ScalarCut49.shapeGapExact
