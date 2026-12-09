import Std

/-! Agent 110. Upper-path rank-deficit rectangle. The arithmetic core counts
actual good cells; the order-theoretic core proves their chosen maximum
common lowers are distinct and outside the two endpoint ideals. -/
namespace UpperGrid110

set_option linter.unusedVariables false

def sumN (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sumN f n + f n

theorem sumN_add (f g : Nat → Nat) (n : Nat) :
    sumN (fun i => f i + g i) n = sumN f n + sumN g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN, ih]; omega

theorem sumN_mono {f g : Nat → Nat} (n : Nat)
    (h : ∀ i, i < n → f i ≤ g i) : sumN f n ≤ sumN g n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    have h1 := ih (fun i hi => h i (by omega))
    have h2 := h n (by omega)
    simp only [sumN]; omega

theorem sumN_congr {f g : Nat → Nat} (n : Nat)
    (h : ∀ i, i < n → f i = g i) : sumN f n = sumN g n := by
  apply Nat.le_antisymm
  · exact sumN_mono n (fun i hi => Nat.le_of_eq (h i hi))
  · exact sumN_mono n (fun i hi => Nat.le_of_eq (h i hi).symm)

theorem sumN_const (c n : Nat) : sumN (fun _ => c) n = c*n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp [sumN, ih, Nat.mul_succ]

theorem sumN_split (f : Nat → Nat) (a b : Nat) :
    sumN f (a+b) = sumN f a + sumN (fun j => f (a+j)) b := by
  induction b with
  | zero => simp [sumN]
  | succ b ih =>
    change sumN f (a+b) + f (a+b) =
      sumN f a + (sumN (fun j => f (a+j)) b + f (a+b))
    omega

theorem telescope (f : Nat → Nat) (n : Nat)
    (h : ∀ i, i < n → f i ≤ f (i+1)) :
    sumN (fun i => f (i+1)-f i) n + f 0 = f n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    have h1 := ih (fun i hi => h i (by omega))
    have h2 := h n (by omega)
    simp only [sumN]; omega

theorem sumN_swap (f : Nat → Nat → Nat) (a b : Nat) :
    sumN (fun i => sumN (f i) b) a =
      sumN (fun j => sumN (fun i => f i j) a) b := by
  induction a with
  | zero => simp only [sumN]; rw [sumN_const]; simp
  | succ a ih =>
    rw [sumN, ih]
    symm
    exact sumN_add (fun j => sumN (fun i => f i j) a) (f a) b

def tri (e : Nat) : Nat := sumN (fun k => k+1) e

theorem twice_tri (e : Nat) : tri e + tri e = e*(e+1) := by
  induction e with
  | zero => rfl
  | succ e ih =>
    unfold tri at *
    simp only [sumN, Nat.add_mul, Nat.mul_add] at *
    omega

def fx (D : Nat → Nat → Nat) (i j : Nat) : Nat :=
  D (i+1) (j+1) - D i (j+1)
def fy (D : Nat → Nat → Nat) (i j : Nat) : Nat :=
  D (i+1) (j+1) - D (i+1) j
def good (D : Nat → Nat → Nat) (i j : Nat) : Nat :=
  if fx D i j = 0 ∧ fy D i j = 0 then 1 else 0

def gridSum (f : Nat → Nat → Nat) (a b : Nat) : Nat :=
  sumN (fun i => sumN (f i) b) a

theorem grid_mono {f g : Nat → Nat → Nat} (a b : Nat)
    (h : ∀ i j, i < a → j < b → f i j ≤ g i j) :
    gridSum f a b ≤ gridSum g a b := by
  apply sumN_mono
  intro i hi
  exact sumN_mono b (fun j hj => h i j hi hj)

theorem grid_add (f g : Nat → Nat → Nat) (a b : Nat) :
    gridSum (fun i j => f i j + g i j) a b =
      gridSum f a b + gridSum g a b := by
  unfold gridSum
  rw [← sumN_add]
  exact sumN_congr a (fun i _ => sumN_add (f i) (g i) b)

theorem grid_const (c a b : Nat) : gridSum (fun _ _ => c) a b = c*b*a := by
  unfold gridSum
  rw [← sumN_const (c*b) a]
  exact sumN_congr a (fun _ _ => sumN_const c b)

theorem axis_lower (f : Nat → Nat) (p e : Nat)
    (h : ∀ j, j < e → j+1 ≤ f (p+j+1)) :
    tri e ≤ sumN (fun j => f (j+1)) (p+e) := by
  rw [sumN_split]
  have h1 : tri e ≤ sumN (fun j => f (p+j+1)) e :=
    sumN_mono e h
  omega

theorem row_budget (D : Nat → Nat → Nat) (a b e : Nat)
    (mono : ∀ i j, i < a → j ≤ b → D i j ≤ D (i+1) j)
    (edge : ∀ j, j ≤ b → D a j = e) :
    gridSum (fx D) a b + sumN (fun j => D 0 (j+1)) b = e*b := by
  unfold gridSum
  rw [sumN_swap]
  rw [← sumN_add]
  rw [← sumN_const e b]
  apply sumN_congr
  intro j hj
  have h1 := telescope (fun i => D i (j+1)) a
    (fun i hi => mono i (j+1) hi (by omega))
  rw [edge (j+1) (by omega)] at h1
  exact h1

theorem col_budget (D : Nat → Nat → Nat) (a b e : Nat)
    (mono : ∀ i j, i ≤ a → j < b → D i j ≤ D i (j+1))
    (edge : ∀ i, i ≤ a → D i b = e) :
    gridSum (fy D) a b + sumN (fun i => D (i+1) 0) a = e*a := by
  unfold gridSum
  rw [← sumN_add]
  rw [← sumN_const e a]
  apply sumN_congr
  intro i hi
  have h1 := telescope (fun j => D (i+1) j) b
    (fun j hj => mono (i+1) j (by omega) hj)
  rw [edge (i+1) (by omega)] at h1
  exact h1

theorem good_cell_bound (D : Nat → Nat → Nat) (p q e : Nat)
    (mx : ∀ i j, i < q+e → j ≤ p+e → D i j ≤ D (i+1) j)
    (my : ∀ i j, i ≤ q+e → j < p+e → D i j ≤ D i (j+1))
    (rx : ∀ j, j ≤ p+e → D (q+e) j = e)
    (ry : ∀ i, i ≤ q+e → D i (p+e) = e)
    (ax : ∀ j, j < e → j+1 ≤ D 0 (p+j+1))
    (ay : ∀ i, i < e → i+1 ≤ D (q+i+1) 0) :
    p*q+e ≤ gridSum (good D) (q+e) (p+e) := by
  have hrow := row_budget D (q+e) (p+e) e mx rx
  have hcol := col_budget D (q+e) (p+e) e my ry
  have hax := axis_lower (D 0) p e ax
  have hay := axis_lower (fun i => D i 0) q e ay
  have htri := twice_tri e
  have hg := grid_mono (f := fun _ _ => 1)
    (g := fun i j => good D i j + fx D i j + fy D i j) (q+e) (p+e) (by
      intro i j _ _
      unfold good
      split <;> omega)
  rw [grid_const, grid_add, grid_add] at hg
  simp only [Nat.one_mul] at hg
  have hid : (p+e)*(q+e) + e*(e+1) = p*q+e+e*(p+e)+e*(q+e) := by
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one]
    rw [Nat.mul_comm p e]
    omega
  omega

theorem axis_lower_bonus (f : Nat → Nat) (q e : Nat)
    (pre : ∀ i, i < q → 1 ≤ f (i+1))
    (tail : ∀ i, i < e → i+1 ≤ f (q+i+1)) :
    tri e + q ≤ sumN (fun i => f (i+1)) (q+e) := by
  rw [sumN_split]
  have h1 := sumN_mono q pre
  rw [sumN_const] at h1
  have h2 : tri e ≤ sumN (fun i => f (q+i+1)) e := sumN_mono e tail
  omega

theorem good_cell_bonus (D : Nat → Nat → Nat) (p q e : Nat)
    (mx : ∀ i j, i < q+e → j ≤ p+e → D i j ≤ D (i+1) j)
    (my : ∀ i j, i ≤ q+e → j < p+e → D i j ≤ D i (j+1))
    (rx : ∀ j, j ≤ p+e → D (q+e) j = e)
    (ry : ∀ i, i ≤ q+e → D i (p+e) = e)
    (ax : ∀ j, j < e → j+1 ≤ D 0 (p+j+1))
    (ay : ∀ i, i < e → i+1 ≤ D (q+i+1) 0)
    (pre : ∀ i, i < q → 1 ≤ D (i+1) 0) :
    p*q+e+q ≤ gridSum (good D) (q+e) (p+e) := by
  have hrow := row_budget D (q+e) (p+e) e mx rx
  have hcol := col_budget D (q+e) (p+e) e my ry
  have hax := axis_lower (D 0) p e ax
  have hay := axis_lower_bonus (fun i => D i 0) q e pre ay
  have htri := twice_tri e
  have hg := grid_mono (f := fun _ _ => 1)
    (g := fun i j => good D i j + fx D i j + fy D i j) (q+e) (p+e) (by
      intro i j _ _
      unfold good
      split <;> omega)
  rw [grid_const, grid_add, grid_add] at hg
  simp only [Nat.one_mul] at hg
  have hid : (p+e)*(q+e) + e*(e+1) = p*q+e+e*(p+e)+e*(q+e) := by
    simp only [Nat.add_mul, Nat.mul_add, Nat.mul_one]
    rw [Nat.mul_comm p e]
    omega
  omega

/- The abstract order bridge does not assume uniqueness of common lowers.
The map M selects a maximum-rank common lower at every cell. -/
structure GridOrder (V : Type) where
  below : V → V → Prop
  trans : ∀ {x y z}, below x y → below y z → below x z
  height : V → Nat
  X : Nat → V
  Y : Nat → V
  M : Nat → Nat → V
  monoX : ∀ {i k}, i ≤ k → below (X i) (X k)
  monoY : ∀ {j k}, j ≤ k → below (Y j) (Y k)
  mx : ∀ i j, below (M i j) (X i)
  my : ∀ i j, below (M i j) (Y j)
  maximal : ∀ i j z, below z (X i) → below z (Y j) → height z ≤ height (M i j)

def GridOrder.strictCorner {V : Type} (G : GridOrder V) (i j : Nat) : Prop :=
  G.height (G.M i (j+1)) < G.height (G.M (i+1) (j+1)) ∧
  G.height (G.M (i+1) j) < G.height (G.M (i+1) (j+1))

theorem GridOrder.corner_outside {V : Type} (G : GridOrder V) {i j : Nat}
    (h : G.strictCorner i j) :
    ¬ G.below (G.M (i+1) (j+1)) (G.X 0) ∧
    ¬ G.below (G.M (i+1) (j+1)) (G.Y 0) := by
  constructor
  · intro hx
    have hb := G.trans hx (G.monoX (Nat.zero_le i))
    have he := G.maximal i (j+1) _ hb (G.my (i+1) (j+1))
    exact Nat.not_lt_of_ge he h.1
  · intro hy
    have hb := G.trans hy (G.monoY (Nat.zero_le j))
    have he := G.maximal (i+1) j _ (G.mx (i+1) (j+1)) hb
    exact Nat.not_lt_of_ge he h.2

theorem GridOrder.corner_injective {V : Type} (G : GridOrder V) {i j k b : Nat}
    (h : G.strictCorner i j) (h' : G.strictCorner k b)
    (he : G.M (i+1) (j+1) = G.M (k+1) (b+1)) : i = k ∧ j = b := by
  have hi : ¬ i < k := by
    intro hik
    have hb := G.trans (G.mx (i+1) (j+1)) (G.monoX (by omega : i+1 ≤ k))
    rw [he] at hb
    have hm := G.maximal k (b+1) _ hb (G.my (k+1) (b+1))
    exact Nat.not_lt_of_ge hm h'.1
  have hk : ¬ k < i := by
    intro hki
    have hb := G.trans (G.mx (k+1) (b+1)) (G.monoX (by omega : k+1 ≤ i))
    rw [← he] at hb
    have hm := G.maximal i (j+1) _ hb (G.my (i+1) (j+1))
    exact Nat.not_lt_of_ge hm h.1
  have hj : ¬ j < b := by
    intro hjb
    have hb := G.trans (G.my (i+1) (j+1)) (G.monoY (by omega : j+1 ≤ b))
    rw [he] at hb
    have hm := G.maximal (k+1) b _ (G.mx (k+1) (b+1)) hb
    exact Nat.not_lt_of_ge hm h'.2
  have hb : ¬ b < j := by
    intro hbj
    have hb := G.trans (G.my (k+1) (b+1)) (G.monoY (by omega : b+1 ≤ j))
    rw [← he] at hb
    have hm := G.maximal (i+1) j _ (G.mx (i+1) (j+1)) hb
    exact Nat.not_lt_of_ge hm h.2
  omega

/- A bounded rank metric: p,q are one less than the endpoint excesses.
The hypotheses below follow from the literal graph distance, the two
monotone paths, and the maximum-common-lower rank formula. -/
structure RankMetric (p q e l : Nat) where
  H : Nat → Nat → Nat
  d : Nat → Nat → Nat
  base : H 0 0 = l
  rankFormula : ∀ i j, i ≤ q+e → j ≤ p+e →
    2 * H i j + d i j = (l+p+1+i) + (l+q+1+j)
  xLipschitz : ∀ i j, i < q+e → j ≤ p+e →
    d (i+1) j ≤ d i j + 1 ∧ d i j ≤ d (i+1) j + 1
  yLipschitz : ∀ i j, i ≤ q+e → j < p+e →
    d i (j+1) ≤ d i j + 1 ∧ d i j ≤ d i (j+1) + 1
  upperPath : ∀ i j, i ≤ q+e → j ≤ p+e →
    d i j ≤ (q+e+1-i)+(p+e+1-j)
  strictBelow : ∀ i j, i ≤ q+e → j ≤ p+e →
    H i j ≤ l+p+i ∧ H i j ≤ l+q+j

namespace RankMetric
variable {p q e l : Nat} (R : RankMetric p q e l)

def deficit (i j : Nat) : Nat := l+i+j-R.H i j

theorem x_step {i j : Nat} (hi : i < q+e) (hj : j ≤ p+e) :
    R.H i j ≤ R.H (i+1) j ∧ R.H (i+1) j ≤ R.H i j + 1 := by
  have h0 := R.rankFormula i j (by omega) hj
  have h1 := R.rankFormula (i+1) j (by omega) hj
  have h2 := R.xLipschitz i j hi hj
  omega

theorem y_step {i j : Nat} (hi : i ≤ q+e) (hj : j < p+e) :
    R.H i j ≤ R.H i (j+1) ∧ R.H i (j+1) ≤ R.H i j + 1 := by
  have h0 := R.rankFormula i j hi (by omega)
  have h1 := R.rankFormula i (j+1) hi (by omega)
  have h2 := R.yLipschitz i j hi hj
  omega

theorem height_upper {i j : Nat} (hi : i ≤ q+e) (hj : j ≤ p+e) :
    R.H i j ≤ l+i+j := by
  have hx : ∀ i, i ≤ q+e → R.H i 0 ≤ l+i := by
    intro i hi
    induction i with
    | zero => rw [R.base]; omega
    | succ i ih =>
      have h := ih (by omega)
      have h' := R.x_step (i:=i) (j:=0) (by omega) (by omega)
      omega
  have hh := hx i hi
  induction j with
  | zero => omega
  | succ j ih =>
    have h := ih (by omega)
    have h' := R.y_step (i:=i) (j:=j) hi (by omega)
    omega

theorem deficit_le {i j : Nat} (hi : i ≤ q+e) (hj : j ≤ p+e) : R.deficit i j ≤ e := by
  have h := R.rankFormula i j hi hj
  have hu := R.upperPath i j hi hj
  unfold deficit
  omega

theorem x_mono (i j : Nat) (hi : i < q+e) (hj : j ≤ p+e) :
    R.deficit i j ≤ R.deficit (i+1) j := by
  have h := R.x_step hi hj
  unfold deficit
  omega

theorem y_mono (i j : Nat) (hi : i ≤ q+e) (hj : j < p+e) :
    R.deficit i j ≤ R.deficit i (j+1) := by
  have h := R.y_step hi hj
  unfold deficit
  omega

theorem x_edge (j : Nat) (hj : j ≤ p+e) : R.deficit (q+e) j = e := by
  have h := R.deficit_le (i:=q+e) (by omega) hj
  have hs := R.strictBelow (q+e) j (by omega) hj
  unfold deficit at *
  omega

theorem y_edge (i : Nat) (hi : i ≤ q+e) : R.deficit i (p+e) = e := by
  have h := R.deficit_le (j:=p+e) hi (by omega)
  have hs := R.strictBelow i (p+e) hi (by omega)
  unfold deficit at *
  omega

theorem y_axis (j : Nat) (hj : j < e) : j+1 ≤ R.deficit 0 (p+j+1) := by
  have hs := R.strictBelow 0 (p+j+1) (by omega) (by omega)
  unfold deficit
  omega

theorem x_axis (i : Nat) (hi : i < e) : i+1 ≤ R.deficit (q+i+1) 0 := by
  have hs := R.strictBelow (q+i+1) 0 (by omega) (by omega)
  unfold deficit
  omega

theorem metric_good_bound : p*q+e ≤ gridSum (good R.deficit) (q+e) (p+e) :=
  good_cell_bound R.deficit p q e R.x_mono R.y_mono R.x_edge R.y_edge R.y_axis R.x_axis

theorem metric_bonus (h : R.deficit 1 0 = 1) :
    p*q+e+q ≤ gridSum (good R.deficit) (q+e) (p+e) := by
  apply good_cell_bonus R.deficit p q e R.x_mono R.y_mono R.x_edge R.y_edge R.y_axis R.x_axis
  intro i hi
  induction i with
  | zero => simpa using Nat.le_of_eq h.symm
  | succ i ih =>
    have h1 := ih (by omega)
    have h2 := R.x_mono (i+1) 0 (by omega) (by omega)
    omega

theorem good_implies_strict {i j : Nat} (hi : i < q+e) (hj : j < p+e)
    (hg : good R.deficit i j = 1) :
    R.H i (j+1) < R.H (i+1) (j+1) ∧ R.H (i+1) j < R.H (i+1) (j+1) := by
  unfold good at hg
  split at hg
  next h =>
    rcases h with ⟨hx,hy⟩
    simp only [fx, fy, deficit] at hx hy
    have hb := R.height_upper (i:=i+1) (j:=j+1) (by omega) (by omega)
    have hx' := R.height_upper (i:=i) (j:=j+1) (by omega) (by omega)
    have hy' := R.height_upper (i:=i+1) (j:=j) (by omega) (by omega)
    have hxm := R.x_mono i (j+1) hi (by omega)
    have hym := R.y_mono (i+1) j (by omega) hj
    unfold deficit at hxm hym
    omega
  next h => omega
end RankMetric

def cells (a b : Nat) : List (Nat × Nat) :=
  (List.range a).flatMap (fun i => (List.range b).map (fun j => (i,j)))

theorem mem_cells {a b i j : Nat} : (i,j) ∈ cells a b ↔ i < a ∧ j < b := by
  simp [cells, List.mem_flatMap, List.mem_map, List.mem_range, Prod.mk.injEq]

theorem cells_nodup (a b : Nat) : (cells a b).Nodup := by
  unfold cells List.Nodup
  rw [List.pairwise_flatMap]
  constructor
  · intro i _
    rw [List.pairwise_map]
    exact List.nodup_range.imp (by intro j k h e; exact h (congrArg Prod.snd e))
  · apply List.nodup_range.imp
    intro i k h x hx y hy he
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp hx
    obtain ⟨m,_,rfl⟩ := List.mem_map.mp hy
    exact h (congrArg Prod.fst he)

def selected (D : Nat → Nat → Nat) (a b : Nat) : List (Nat × Nat) :=
  (cells a b).filter (fun ij => decide (good D ij.1 ij.2 = 1))

theorem row_length (D : Nat → Nat → Nat) (i b : Nat) :
    (((List.range b).map (fun j => (i,j))).filter
      (fun ij => decide (good D ij.1 ij.2 = 1))).length = sumN (good D i) b := by
  induction b with
  | zero => rfl
  | succ b ih =>
    rw [List.range_succ, List.map_append, List.filter_append, List.length_append, ih]
    simp only [List.map_cons, List.map_nil, List.filter_cons, List.filter_nil, sumN]
    have hb : good D i b = 0 ∨ good D i b = 1 := by unfold good; split <;> simp
    rcases hb with hb | hb <;> simp [hb]

theorem selected_length (D : Nat → Nat → Nat) (a b : Nat) :
    (selected D a b).length = gridSum (good D) a b := by
  induction a with
  | zero => rfl
  | succ a ih =>
    unfold selected cells at *
    rw [List.range_succ, List.flatMap_append, List.filter_append, List.length_append]
    rw [ih]
    simp only [List.flatMap_cons, List.flatMap_nil, List.append_nil, gridSum, sumN]
    rw [row_length]

theorem selected_spec {D : Nat → Nat → Nat} {a b i j : Nat}
    (h : (i,j) ∈ selected D a b) : i < a ∧ j < b ∧ good D i j = 1 := by
  obtain ⟨h1,h2⟩ := List.mem_filter.mp h
  have h3 := mem_cells.mp h1
  simpa using And.intro h3.1 (And.intro h3.2 (of_decide_eq_true h2))

/- The exact finite lower bound: any complete vertex list containing the
prior lower/upper paths and all selected cells must have the stated size.
The prior list's nodup and disjointness are explicit, not inferred. -/
theorem finite_addition_of_bound {V : Type} {p q e l : Nat} (R : RankMetric p q e l)
    (G : GridOrder V) (agree : ∀ i j, G.height (G.M i j) = R.H i j)
    (K : Nat) (hbound : K ≤ gridSum (good R.deficit) (q+e) (p+e))
    (prior all : List V) (hn : prior.Nodup) (hs : prior ⊆ all)
    (complete : ∀ v, v ∈ all)
    (disjoint : ∀ i j, i < q+e → j < p+e → G.strictCorner i j →
        G.M (i+1) (j+1) ∉ prior) :
    prior.length + K ≤ all.length := by
  let C := selected R.deficit (q+e) (p+e)
  let W := C.map (fun ij => G.M (ij.1+1) (ij.2+1))
  have cs : ∀ ij : Nat × Nat, ij ∈ C → G.strictCorner ij.1 ij.2 := by
    intro ⟨i,j⟩ h
    have h' := selected_spec h
    unfold GridOrder.strictCorner
    simp only [agree]
    exact R.good_implies_strict h'.1 h'.2.1 h'.2.2
  have hc : C.Nodup := (List.filter_sublist).nodup (cells_nodup _ _)
  have hw : W.Nodup := by
    unfold W List.Nodup
    rw [List.pairwise_map]
    apply List.Pairwise.imp_of_mem _ hc
    intro a b ha hb hne he
    have eq := G.corner_injective (cs a ha) (cs b hb) he
    exact hne (Prod.ext eq.1 eq.2)
  have hd : (prior ++ W).Nodup := by
    rw [List.nodup_append]
    refine ⟨hn,hw,?_⟩
    intro a ha b hb he
    obtain ⟨⟨i,j⟩,hm,rfl⟩ := List.mem_map.mp hb
    have h' := selected_spec hm
    exact disjoint i j h'.1 h'.2.1 (cs (i,j) hm) (he ▸ ha)
  have hlen := hd.length_le_of_subset (fun v _ => complete v)
  rw [List.length_append] at hlen
  have hc' : W.length = gridSum (good R.deficit) (q+e) (p+e) := by
    unfold W C
    rw [List.length_map, selected_length]
  rw [hc'] at hlen
  omega

#print axioms finite_addition_of_bound
#print axioms RankMetric.metric_bonus
#print axioms RankMetric.metric_good_bound
#print axioms RankMetric.good_implies_strict
#print axioms good_cell_bound
#print axioms GridOrder.corner_outside
#print axioms GridOrder.corner_injective
end UpperGrid110
