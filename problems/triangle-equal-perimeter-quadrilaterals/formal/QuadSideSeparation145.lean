import Lean
import Std

namespace QuadSideSeparation145

-- A topology-free high-perimeter margin for long triangles. The largest
-- angle C is adjacent to a,b and opposite c, with cos(C)=k.
theorem largest_cos_strict (a b c k : Rat)
    (ha : 0 < a) (hab : a ≤ b) (hbc : b ≤ c) (hne : a < c)
    (hcos : 2*a*b*k = a*a+b*b-c*c) : 2*k < 1 := by
  have hb : 0 < b := by grind
  have hc : 0 < c := by grind
  have hu : 0 ≤ b-a := by grind
  have hv : 0 ≤ c-b := by grind
  have hw : 0 < c+b := by grind
  have h1 : 0 ≤ a*(b-a) := Rat.mul_nonneg (Rat.le_of_lt ha) hu
  have h2 : 0 ≤ (c-b)*(c+b) := Rat.mul_nonneg hv (Rat.le_of_lt hw)
  have hgap : 0 < a*(b-a)+(c-b)*(c+b) := by
    by_cases h : a < b
    · have h' : 0 < b-a := by grind
      have hp := Rat.mul_pos ha h'
      grind
    · have h' : 0 < c-b := by grind
      have hp := Rat.mul_pos h' hw
      grind
  have habp : 0 < a*b := Rat.mul_pos ha hb
  by_cases h : 2*k < 1
  · exact h
  · have hh : 0 ≤ 2*k-1 := by grind
    have hp := Rat.mul_nonneg (Rat.le_of_lt habp) hh
    grind

theorem largest_corner_chord (x y k chord : Rat)
    (hx : 0 < x) (hy : 0 < y) (hk : 2*k < 1)
    (hc : 0 ≤ chord) (hlaw : chord*chord = x*x+y*y-2*k*x*y) :
    x+y < 2*chord := by
  have hs : 0 ≤ (x-y)*(x-y) := by
    by_cases h : 0 ≤ x-y
    · exact Rat.mul_nonneg h h
    · have hn : 0 ≤ y-x := by grind
      have hp := Rat.mul_nonneg hn hn
      grind
  have hk' : 0 < 1-2*k := by grind
  have hp := Rat.mul_pos (Rat.mul_pos hk' hx) hy
  have hsq : (x+y)*(x+y) < 4*chord*chord := by grind
  by_cases h : x+y < 2*chord
  · exact h
  · have h1 : 0 ≤ x+y-2*chord := by grind
    have h2 : 0 ≤ x+y+2*chord := by grind
    have hh := Rat.mul_nonneg h1 h2
    grind

theorem long_triangle_perimeter (a h chord diameter : Rat)
    (hL : 4*a ≤ 3*h) (hc : h < 2*chord) (hd : chord ≤ diameter) :
    2*a < h+diameter := by grind

-- Nonhomothetic strip perturbation. For fixed difference d=x-y and
-- K=s-D>0, the positive solution of D^2=alpha*s^2+beta*d^2 is
-- beta*s=K+sqrt(alpha*K^2+beta^2*d^2). The root is abstracted by w.
theorem strip_inverse_root (alpha beta K d w s : Rat)
    (ha : 0 < alpha) (hb : 0 < beta) (hsum : alpha+beta = 1)
    (hK : 0 < K) (hw : 0 ≤ w)
    (hw2 : w*w = alpha*K*K+beta*beta*d*d)
    (hs : beta*s = K+w) :
    K < s ∧ d < s ∧ -d < s ∧
      (s-K)*(s-K) = alpha*s*s+beta*d*d := by
  have hpos := Rat.mul_pos (Rat.mul_pos ha hK) hK
  have hsq : (beta*d)*(beta*d) < w*w := by grind
  have hwd : beta*d < w := by
    by_cases h : beta*d < w
    · exact h
    · have h1 : 0 ≤ beta*d-w := by grind
      have h2 : 0 ≤ beta*d+w := by grind
      have hm := Rat.mul_nonneg h1 h2
      grind
  have hwd' : -(beta*d) < w := by
    by_cases h : -(beta*d) < w
    · exact h
    · have h1 : 0 ≤ -(beta*d)-w := by grind
      have h2 : 0 ≤ -(beta*d)+w := by grind
      have hm := Rat.mul_nonneg h1 h2
      grind
  have hKs : K < s := by
    by_cases h : K < s
    · exact h
    · have h1 : 0 ≤ K-s := by grind
      have hm := Rat.mul_nonneg (Rat.le_of_lt hb) h1
      have haK := Rat.mul_pos ha hK
      have he : beta*(K-s) = -(alpha*K+w) := by grind
      grind
  have hds : d < s := by
    by_cases h : d < s
    · exact h
    · have h1 : 0 ≤ d-s := by grind
      have hm := Rat.mul_nonneg (Rat.le_of_lt hb) h1
      grind
  have hd's : -d < s := by
    by_cases h : -d < s
    · exact h
    · have h1 : 0 ≤ -d-s := by grind
      have hm := Rat.mul_nonneg (Rat.le_of_lt hb) h1
      grind
  have hsq' : (beta*s-K)*(beta*s-K) = alpha*K*K+beta*beta*d*d := by grind
  have hmul : beta*((s-K)*(s-K)-(alpha*s*s+beta*d*d)) = 0 := by grind
  have hzero : (s-K)*(s-K)-(alpha*s*s+beta*d*d) = 0 := by
    rcases Rat.mul_eq_zero.mp hmul with hz | hz
    · grind
    · exact hz
  exact ⟨hKs,hds,hd's,by grind⟩

theorem strip_perimeter_backward (p K s0 s1 D0 D1 : Rat)
    (h0 : D0 = s0-K) (h1 : K = s1+D1-p) :
    D0+D1+s1-s0 = p := by grind

theorem strip_legs_distinct (S d0 d1 : Rat) (h : d0 ≠ d1) :
    S+d1-d0 ≠ S-d1+d0 := by grind

-- Two distinct parameter values cannot support the same nonidentical
-- affine matching; used for the finite strip side-signature exceptions.
theorem affine_two_points (a b c d u v : Rat) (hne : u ≠ v)
    (hu : a+b*u = c+d*u) (hv : a+b*v = c+d*v) :
    a = c ∧ b = d := by
  have hprod : (b-d)*(u-v) = 0 := by grind
  have hbd : b=d := by
    rcases (Rat.mul_eq_zero.mp hprod) with h | h
    · grind
    · grind
  exact ⟨by grind,hbd⟩

-- The three perimeter equations of a 3-corner fan determine each spoke
-- from the OPPOSITE boundary arc. All formulas here are rational scalars.
theorem radial_recovery (p L l1 l2 l3 r1 r2 r3 : Rat)
    (hl : l1+l2+l3 = L)
    (h1 : r1+r2+l1 = p) (h2 : r2+r3+l2 = p)
    (h3 : r3+r1+l3 = p) :
    2*r1 = p-L+2*l2 ∧ 2*r2 = p-L+2*l3 ∧
    2*r3 = p-L+2*l1 := by
  grind

-- Close is a symmetric, non-strict interval predicate, with no division.
def Close (d x y : Rat) : Prop := x-y ≤ d ∧ y-x ≤ d

instance (d x y : Rat) : Decidable (Close d x y) := by
  unfold Close
  infer_instance

theorem close_common_target (d x y t : Rat)
    (hx : Close d x t) (hy : Close d y t) : Close (2*d) x y := by
  unfold Close at *
  grind

theorem close_affine_cancel (d k x y : Rat)
    (h : Close d (k+x) (k+y)) : Close d x y := by
  unfold Close at *
  grind

theorem close_mono (d D x y : Rat) (hd : d ≤ D)
    (h : Close d x y) : Close D x y := by
  unfold Close at *
  grind

structure Arcs where
  x : Rat
  y : Rat
  z : Rat

def zeroSum (a : Arcs) : Prop := a.x+a.y+a.z = 0

-- Corner 0 sees perturbations x,y, corner 1 sees y,z, and corner 2
-- sees z,x. The order can be chosen to match their fixed sorted ranks.
def radialPair (k : Rat) (a : Arcs) (j : Nat) : Rat × Rat :=
  if j = 0 then (k+a.x,k+a.y)
  else if j = 1 then (k+a.y,k+a.z)
  else (k+a.z,k+a.x)

theorem two_radii_control (d k : Rat) (a b : Arcs)
    (hd : 0 ≤ d) (ha : zeroSum a) (hb : zeroSum b)
    (j : Nat)
    (h1 : Close d (radialPair k a j).1 (radialPair k b j).1)
    (h2 : Close d (radialPair k a j).2 (radialPair k b j).2) :
    Close (2*d) a.x b.x ∧ Close (2*d) a.y b.y ∧
    Close (2*d) a.z b.z := by
  unfold zeroSum at ha hb
  by_cases hj0 : j = 0
  · simp [radialPair, hj0, Close] at h1 h2 ⊢
    grind
  · by_cases hj1 : j = 1
    · simp [radialPair, hj1, Close] at h1 h2 ⊢
      grind
    · simp [radialPair, hj0, hj1, Close] at h1 h2 ⊢
      grind

-- Grid indices spaced by Delta cannot have coordinate discrepancy
-- at most 4*d, once Delta > 4*d.
theorem grid_index_unique (i j : Nat) (base delta d : Rat)
    (hd : 0 ≤ d) (hs : 4*d < delta)
    (hc : Close (4*d) (base+delta*(i : Rat)) (base+delta*(j : Rat))) :
    i = j := by
  have hpos : 0 < delta := by grind
  by_cases hij : i = j
  · exact hij
  · rcases Nat.lt_or_gt_of_ne hij with hlt | hgt
    · have hcast : (i : Rat)+1 ≤ (j : Rat) := by
        have h : i+1 ≤ j := by omega
        have h' := Rat.natCast_le_natCast.mpr h
        simpa using h'
      have hm := Rat.mul_le_mul_of_nonneg_left hcast (Rat.le_of_lt hpos)
      unfold Close at hc
      grind
    · have hcast : (j : Rat)+1 ≤ (i : Rat) := by
        have h : j+1 ≤ i := by omega
        have h' := Rat.natCast_le_natCast.mpr h
        simpa using h'
      have hm := Rat.mul_le_mul_of_nonneg_left hcast (Rat.le_of_lt hpos)
      unfold Close at hc
      grind

def gridArcs (baseX baseY delta : Rat) (point : Nat × Nat) : Arcs :=
  let x := baseX+delta*(point.1 : Rat)
  let y := baseY+delta*(point.2 : Rat)
  ⟨x,y,-x-y⟩

theorem grid_zeroSum (bx by' delta : Rat) (p : Nat × Nat) :
    zeroSum (gridArcs bx by' delta p) := by
  simp [zeroSum, gridArcs]
  grind

-- A forbidden sorted side tuple supplies two fixed target entries for each
-- corner. It blocks a grid point only if both radial entries are close.
-- This is a safe OVERestimate of actual side-signature collisions.
def hit (bx by' delta d k : Rat) (target : Nat → Rat × Rat)
    (j : Nat) (p : Nat × Nat) : Bool :=
  let r := radialPair k (gridArcs bx by' delta p) j
  let t := target j
  decide (Close d r.1 t.1 ∧ Close d r.2 t.2)

theorem one_hit_per_corner (bx by' delta d k : Rat)
    (hd : 0 ≤ d) (hs : 4*d < delta)
    (target : Nat → Rat × Rat) (j : Nat) (p q : Nat × Nat)
    (hp : hit bx by' delta d k target j p = true)
    (hq : hit bx by' delta d k target j q = true) : p = q := by
  have hp' := of_decide_eq_true hp
  have hq' := of_decide_eq_true hq
  change Close d (radialPair k (gridArcs bx by' delta p) j).1 (target j).1 ∧
    Close d (radialPair k (gridArcs bx by' delta p) j).2 (target j).2 at hp'
  change Close d (radialPair k (gridArcs bx by' delta q) j).1 (target j).1 ∧
    Close d (radialPair k (gridArcs bx by' delta q) j).2 (target j).2 at hq'
  have h1 := close_common_target d _ _ _ hp'.1 hq'.1
  have h2 := close_common_target d _ _ _ hp'.2 hq'.2
  have hd2 : 0 ≤ 2*d := by grind
  have h := two_radii_control (2*d) k _ _ hd2
    (grid_zeroSum bx by' delta p) (grid_zeroSum bx by' delta q) j h1 h2
  have he : 2*(2*d) = 4*d := by grind
  rw [he] at h
  have hx : p.1 = q.1 := grid_index_unique p.1 q.1 bx delta d hd hs h.1
  have hy : p.2 = q.2 := grid_index_unique p.2 q.2 by' delta d hd hs h.2.1
  exact Prod.ext hx hy

-- Finite counting, with no computability or geometric assumptions.
theorem nodup_unique_length_le_one {α : Type} (xs : List α)
    (hn : xs.Nodup)
    (hu : ∀ a b, a ∈ xs → b ∈ xs → a = b) : xs.length ≤ 1 := by
  cases xs with
  | nil => simp
  | cons a as =>
    cases as with
    | nil => simp
    | cons b bs =>
      have he : a = b := hu a b (by simp) (by simp)
      have hnot := (List.nodup_cons.mp hn).1
      exact False.elim (hnot (by simp [he]))

theorem flatMap_length_le_one_per_label {α β : Type}
    (labels : List β) (f : β → List α)
    (h : ∀ b ∈ labels, (f b).length ≤ 1) :
    (labels.flatMap f).length ≤ labels.length := by
  induction labels with
  | nil => simp
  | cons b bs ih =>
    have hb := h b (by simp)
    have ht := ih (fun a ha => h a (by simp [ha]))
    simp only [List.flatMap_cons, List.length_append, List.length_cons]
    omega

def product {α β : Type} (as : List α) (bs : List β) : List (α × β) :=
  as.flatMap (fun a => bs.map (fun b => (a,b)))

theorem product_length {α β : Type} (as : List α) (bs : List β) :
    (product as bs).length = as.length*bs.length := by
  induction as with
  | nil => simp [product]
  | cons a as ih =>
    simp only [product, List.flatMap_cons, List.length_append, List.length_map,
      List.length_cons] at *
    rw [ih, Nat.add_mul]
    omega

theorem product_mem {α β : Type} (as : List α) (bs : List β) (a : α) (b : β) :
    (a,b) ∈ product as bs ↔ a ∈ as ∧ b ∈ bs := by
  constructor
  · intro h
    unfold product at h
    rcases List.mem_flatMap.mp h with ⟨x,hx,hm⟩
    rcases List.mem_map.mp hm with ⟨y,hy,he⟩
    simp only [Prod.mk.injEq] at he
    exact ⟨he.1 ▸ hx, he.2 ▸ hy⟩
  · intro h
    exact List.mem_flatMap.mpr ⟨a,h.1,List.mem_map.mpr ⟨b,h.2,rfl⟩⟩

theorem product_nodup {α β : Type} (as : List α) (bs : List β)
    (ha : as.Nodup) (hb : bs.Nodup) : (product as bs).Nodup := by
  induction as with
  | nil => simp [product]
  | cons a as ih =>
    have hn := List.nodup_cons.mp ha
    unfold product
    rw [List.flatMap_cons, List.nodup_append]
    refine ⟨?_,ih hn.2,?_⟩
    · change List.Pairwise (fun a b => a ≠ b) (List.map (fun b => (a,b)) bs)
      exact List.Pairwise.map _ (fun x y hne he => hne (congrArg Prod.snd he)) hb
    · intro x hx y hy he
      rcases List.mem_map.mp hx with ⟨b,hb',rfl⟩
      subst y
      exact hn.1 ((product_mem as bs a b).mp hy).1

def grid (n : Nat) : List (Nat × Nat) := product (List.range n) (List.range n)

theorem grid_length (n : Nat) : (grid n).length = n*n := by
  simp [grid, product_length]

theorem grid_nodup (n : Nat) : (grid n).Nodup :=
  product_nodup _ _ List.nodup_range List.nodup_range

-- Each forbidden shape times each corner excludes at most one candidate.
-- More than 3*M candidates leave at least one free of all M shapes.
theorem avoid_three {α β : Type} (xs : List α) (forbidden : List β)
    (bad : β → Nat → α → Bool)
    (hn : xs.Nodup) (hc : 3*forbidden.length < xs.length)
    (hu : ∀ b ∈ forbidden, ∀ j < 3, ∀ x ∈ xs, ∀ y ∈ xs,
      bad b j x = true → bad b j y = true → x = y) :
    ∃ x ∈ xs, ∀ b ∈ forbidden, ∀ j < 3, bad b j x = false := by
  classical
  let labels := product forbidden (List.range 3)
  let f : β × Nat → List α := fun l => xs.filter (bad l.1 l.2)
  have hlen : labels.length = 3*forbidden.length := by
    simp [labels, product_length, Nat.mul_comm]
  have hf : ∀ l ∈ labels, (f l).length ≤ 1 := by
    intro l hl
    have hl' : l.1 ∈ forbidden ∧ l.2 ∈ List.range 3 :=
      (product_mem forbidden (List.range 3) l.1 l.2).mp hl
    apply nodup_unique_length_le_one
    · exact List.Nodup.sublist List.filter_sublist hn
    · intro x y hx hy
      have hx' := List.mem_filter.mp hx
      have hy' := List.mem_filter.mp hy
      exact hu l.1 hl'.1 l.2 (List.mem_range.mp hl'.2)
        x hx'.1 y hy'.1 hx'.2 hy'.2
  have hcovered := flatMap_length_le_one_per_label labels f hf
  by_cases hgood : ∃ x ∈ xs, ∀ b ∈ forbidden, ∀ j < 3, bad b j x = false
  · exact hgood
  · have hsub : xs ⊆ labels.flatMap f := by
      intro x hx
      have hbad : ∃ b ∈ forbidden, ∃ j < 3, bad b j x = true := by
        by_cases hsome : ∃ b ∈ forbidden, ∃ j < 3, bad b j x = true
        · exact hsome
        · exfalso
          apply hgood
          refine ⟨x,hx,?_⟩
          intro b hb j hj
          cases hh : bad b j x with
          | false => rfl
          | true => exact False.elim (hsome ⟨b,hb,j,hj,hh⟩)
      rcases hbad with ⟨b,hb,j,hj,htrue⟩
      exact List.mem_flatMap.mpr ⟨(b,j),
        (product_mem forbidden (List.range 3) b j).mpr ⟨hb,List.mem_range.mpr hj⟩,
        List.mem_filter.mpr ⟨hx,htrue⟩⟩
    have hsmall := hn.length_le_of_subset hsub
    omega

-- Fully quantified rational scalar selection theorem. For each forbidden
-- side signature, target j gives its two entries occupying the fixed
-- radial ranks of corner j. No claim is made here about constructing the
-- real geometric patch; the analytic proof supplies that correspondence.
theorem exists_separated_grid (n : Nat) (forbidden : List (Nat → Rat × Rat))
    (bx by' delta d k : Rat) (hd : 0 ≤ d) (hs : 4*d < delta)
    (hc : 3*forbidden.length < n*n) :
    ∃ x ∈ grid n, ∀ target ∈ forbidden, ∀ j < 3,
      hit bx by' delta d k target j x = false := by
  apply avoid_three (grid n) forbidden (hit bx by' delta d k)
    (grid_nodup n)
  · simpa [grid_length] using hc
  · intro target _ j _ p _ q _ hp hq
    exact one_hit_per_corner bx by' delta d k hd hs target j p q hp hq

#print axioms largest_cos_strict
#print axioms largest_corner_chord
#print axioms long_triangle_perimeter
#print axioms strip_inverse_root
#print axioms strip_perimeter_backward
#print axioms strip_legs_distinct
#print axioms affine_two_points
#print axioms radial_recovery
#print axioms close_common_target
#print axioms two_radii_control
#print axioms grid_index_unique
#print axioms one_hit_per_corner
#print axioms nodup_unique_length_le_one
#print axioms flatMap_length_le_one_per_label
#print axioms product_length
#print axioms product_mem
#print axioms product_nodup
#print axioms grid_length
#print axioms grid_nodup
#print axioms avoid_three
#print axioms exists_separated_grid

end QuadSideSeparation145
