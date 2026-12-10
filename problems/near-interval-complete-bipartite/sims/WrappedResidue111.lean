import Std

/-! Prefix rounding for circular interval capacity: all rational weights are
scaled by a common denominator k. Every circular interval is a difference of
extended prefix sums. The analytic bridge chooses the two prefix offsets;
the exact averaging and clipping identity below holds for arbitrary offsets.
Also an arithmetic certificate and Latin-block upper bound for a new exact
family of near-interval complete bipartite colorings. -/
namespace WrappedResidue111

def total : Nat → (Nat → Nat) → Nat
  | 0, _ => 0
  | k+1, f => total k f + f k

theorem total_congr (k : Nat) (f g : Nat → Nat)
    (h : ∀ i, i < k → f i = g i) : total k f = total k g := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [total]
    rw [ih (fun i hi => h i (by omega)), h k (by omega)]

theorem total_zero (k : Nat) : total k (fun _ => 0) = 0 := by
  induction k with
  | zero => rfl
  | succ k ih => simp [total, ih]

theorem total_add (k : Nat) (f g : Nat → Nat) :
    total k (fun i => f i + g i) = total k f + total k g := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [total, ih]; omega

theorem total_le (k : Nat) (f g : Nat → Nat)
    (h : ∀ i, i < k → f i ≤ g i) : total k f ≤ total k g := by
  induction k with
  | zero => exact Nat.le_refl 0
  | succ k ih =>
    simp only [total]
    have h1 := ih (fun i hi => h i (by omega))
    have h2 := h k (by omega)
    omega

theorem total_const (k c : Nat) : total k (fun _ => c) = k*c := by
  induction k with
  | zero => simp [total]
  | succ k ih => simp [total, ih, Nat.succ_mul]

theorem total_shift (k : Nat) (f : Nat → Nat) :
    total k (fun i => f (i+1)) + f 0 = total k f + f k := by
  induction k with
  | zero => simp [total]
  | succ k ih => simp only [total]; omega

theorem floor_sum (k a : Nat) (hk : 0 < k) :
    total k (fun i => (a+i)/k) = a := by
  induction a with
  | zero =>
    calc
      total k (fun i => (0+i)/k) = total k (fun _ => 0) := by
        apply total_congr
        intro i hi
        simpa using Nat.div_eq_of_lt hi
      _ = 0 := total_zero k
  | succ a ih =>
    have hs := total_shift k (fun i => (a+i)/k)
    have he : (a+k)/k = a/k+1 := by
      exact Nat.add_div_right a hk
    have hc : total k (fun i => (a+1+i)/k) = total k (fun i => (a+(i+1))/k) := by
      apply total_congr
      intro i _
      congr 1 <;> omega
    change total k (fun i => (a+1+i)/k) = a+1
    rw [hc]
    simp only [Nat.add_zero, ih, he] at hs
    omega

def rounded (k a b θ : Nat) : Nat := (a+b+θ)/k - (a+θ)/k

theorem rounded_sum (k a b : Nat) (hk : 0 < k) :
    total k (fun θ => rounded k a b θ) = b := by
  have ha := floor_sum k a hk
  have hb := floor_sum k (a+b) hk
  have h := total_add k (fun θ => rounded k a b θ) (fun θ => (a+θ)/k)
  have he : total k (fun θ => rounded k a b θ + (a+θ)/k) =
      total k (fun θ => (a+b+θ)/k) := by
    apply total_congr
    intro θ _
    unfold rounded
    exact Nat.sub_add_cancel (Nat.div_le_div_right (by omega))
  rw [he, ha, hb] at h
  omega

theorem rounded_bound_below (k a b r θ : Nat) (hk : 0 < k)
    (h : b ≤ r*k) : rounded k a b θ ≤ r := by
  have h1 : (a+b+θ)/k ≤ (a+θ+r*k)/k := Nat.div_le_div_right (by omega)
  have h2 : (a+θ+r*k)/k = (a+θ)/k+r := Nat.add_mul_div_right (a+θ) r hk
  unfold rounded
  omega

theorem rounded_bound_above (k a b r θ : Nat) (hk : 0 < k)
    (h : r*k ≤ b) : r ≤ rounded k a b θ := by
  have h1 : (a+θ+r*k)/k ≤ (a+b+θ)/k := Nat.div_le_div_right (by omega)
  have h2 : (a+θ+r*k)/k = (a+θ)/k+r := Nat.add_mul_div_right (a+θ) r hk
  unfold rounded
  omega

/-- The expected capped load equals the original rational capped load,
    after multiplication by the common denominator. -/
theorem clipped_rounding_sum (k a b r : Nat) (hk : 0 < k) :
    total k (fun θ => min r (rounded k a b θ)) = min (k*r) b := by
  by_cases h : b ≤ r*k
  · have hb : b ≤ k*r := by rwa [Nat.mul_comm]
    rw [Nat.min_eq_right hb]
    calc
      total k (fun θ => min r (rounded k a b θ)) = total k (fun θ => rounded k a b θ) := by
        apply total_congr
        intro θ _
        exact Nat.min_eq_right (rounded_bound_below k a b r θ hk h)
      _ = b := rounded_sum k a b hk
  · have hb : r*k ≤ b := by omega
    have hb' : k*r ≤ b := by rwa [Nat.mul_comm]
    rw [Nat.min_eq_left hb', ← total_const k r]
    apply total_congr
    intro θ _
    exact Nat.min_eq_left (rounded_bound_above k a b r θ hk hb)

def objective (k r θ : Nat) (intervals : List (Nat × Nat)) : Nat :=
  (intervals.map fun p => min r (rounded k p.1 p.2 θ)).sum

theorem all_intervals_average (k r : Nat) (hk : 0 < k)
    (intervals : List (Nat × Nat)) :
    total k (fun θ => objective k r θ intervals) =
      (intervals.map fun p => min (k*r) p.2).sum := by
  induction intervals with
  | nil => simp [objective, total_zero]
  | cons p ps ih =>
    simp only [objective, List.map_cons, List.sum_cons]
    rw [total_add, clipped_rounding_sum k p.1 p.2 r hk]
    exact congrArg (min (k*r) p.2 + ·) ih

theorem some_rounding_attains (k r target : Nat) (hk : 0 < k)
    (intervals : List (Nat × Nat))
    (h : k*target ≤ (intervals.map fun p => min (k*r) p.2).sum) :
    ∃ θ, θ < k ∧ target ≤ objective k r θ intervals := by
  apply Classical.byContradiction
  intro hn
  have hnot (θ : Nat) (hθ : θ < k) : objective k r θ intervals < target := by
    by_cases hle : target ≤ objective k r θ intervals
    · exact False.elim (hn ⟨θ,hθ,hle⟩)
    · omega
  have ht : 0 < target := by
    have hh := hnot 0 hk
    omega
  have he := all_intervals_average k r hk intervals
  have hle := total_le k (fun θ => objective k r θ intervals) (fun _ => target-1)
    (fun θ hθ => by have hh := hnot θ hθ; omega)
  rw [he, total_const] at hle
  have hh : k*(target-1) < k*target := Nat.mul_lt_mul_of_pos_left (by omega) hk
  omega

/-- Arithmetic deficit for L=g*d, H=L-1, D=d+1, a=g-1, b=d-g.
    Integer m=g*d-1, r=d+q. The nonwrapping capacity upper bound is F.
    This theorem avoids truncated subtraction through additive equalities. -/
theorem deletion_family_deficit (g q d m r b a : Nat)
    (hg : 2 ≤ g) (_hq : 1 ≤ q)
    (hd : g + (g*g-1)*q < d)
    (hm : m+1=g*d) (hr : r=d+q) (ha : a+1=g) (hb : b+g=d) :
    b*m+(g+1)*a*r < m*d := by
  have hgg : 0 < g*g := Nat.mul_pos (by omega) (by omega)
  have hr0 : (g+1)*a = g*g-1 := by
    have ha' : a=g-1 := by omega
    rw [ha', Nat.mul_sub_left_distrib, Nat.add_mul, Nat.one_mul, Nat.mul_one]
    omega
  have hleft : b*m+(g+1)*a*r + (d-g-(g*g-1)*q) = m*d := by
    have hgm : g*m+g = (g*g)*d := by
      calc
        g*m+g = g*(m+1) := by simp [Nat.mul_add]
        _ = (g*g)*d := by rw [hm, Nat.mul_assoc]
    have hbm : b*m+g*m=d*m := by rw [← Nat.add_mul,hb]
    have hrr : (g+1)*a*r = (g*g-1)*d+(g*g-1)*q := by rw [hr0,hr,Nat.mul_add]
    have hdd : (g*g-1)*d+d=g*g*d := by
      calc
        (g*g-1)*d+d = (g*g-1+1)*d := by simp [Nat.add_mul]
        _ = g*g*d := by congr 1; omega
    have hmd : m*d=d*m := Nat.mul_comm m d
    omega
  have hpos : 0 < d-g-(g*g-1)*q := by omega
  omega

/-- Literal block-Latin entry for K_{g*d,b*d}. One row can be deleted. -/
def color (d i u j v : Nat) : Nat := d*(i+j)+(u+v)%d

theorem local_mod_inj (d u v w : Nat) (hd : 0 < d)
    (hu : u < d) (hv : v < d) (hw : w < d)
    (h : (u+v)%d=(u+w)%d) : v=w := by
  have h1 := Nat.mod_add_div (u+v) d
  have h2 := Nat.mod_add_div (u+w) d
  have h3 : (u+v)/d < 2 := (Nat.div_lt_iff_lt_mul hd).mpr (by rw [Nat.two_mul]; exact Nat.add_lt_add hu hv)
  have h4 : (u+w)/d < 2 := (Nat.div_lt_iff_lt_mul hd).mpr (by rw [Nat.two_mul]; exact Nat.add_lt_add hu hw)
  have small (z : Nat) (hz : z < 2) : z=0 ∨ z=1 := by omega
  have hvd := small _ h3
  have hwd := small _ h4
  rcases hvd with hvd|hvd <;> rcases hwd with hwd|hwd <;>
    rw [hvd] at h1 <;> rw [hwd] at h2 <;> simp only [Nat.mul_zero, Nat.mul_one, Nat.add_zero] at h1 h2 <;> omega

theorem color_div (d i u j v : Nat) (hd : 0 < d) :
    color d i u j v / d = i+j := by
  unfold color
  rw [Nat.mul_add_div hd, Nat.div_eq_of_lt (Nat.mod_lt _ hd), Nat.add_zero]

theorem color_mod (d i u j v : Nat) :
    color d i u j v % d = (u+v)%d := by
  simp [color]

theorem row_injective (d i u j v j' v' : Nat) (hd : 0 < d)
    (hu : u < d) (hv : v < d) (hv' : v' < d)
    (h : color d i u j v = color d i u j' v') : j=j' ∧ v=v' := by
  have hdiv := congrArg (· / d) h
  rw [color_div d i u j v hd, color_div d i u j' v' hd] at hdiv
  have hmod := congrArg (· % d) h
  rw [color_mod, color_mod] at hmod
  exact ⟨by omega, local_mod_inj d u v v' hd hu hv hv' hmod⟩

theorem color_swap (d i u j v : Nat) : color d i u j v = color d j v i u := by
  simp [color,Nat.add_comm]

theorem column_injective (d i u j v i' u' : Nat) (hd : 0 < d)
    (hu : u < d) (hu' : u' < d) (hv : v < d)
    (h : color d i u j v = color d i' u' j v) : i=i' ∧ u=u' := by
  rw [color_swap d i u j v, color_swap d i' u' j v] at h
  exact row_injective d j v i u i' u' hd hv hu hu' h

theorem row_bounds (d i u j v b : Nat) (hd : 0 < d) (hj : j < b) :
    d*i ≤ color d i u j v ∧ color d i u j v < d*i+d*b := by
  unfold color
  have hm := Nat.mod_lt (u+v) hd
  have hle : d*(j+1) ≤ d*b := Nat.mul_le_mul_left d (by omega)
  rw [Nat.mul_add, Nat.mul_one] at hle
  rw [Nat.mul_add]
  omega

theorem column_bounds (d i u j v g : Nat) (hd : 0 < d) (hi : i < g) :
    d*j ≤ color d i u j v ∧ color d i u j v < d*j+d*g := by
  rw [color_swap]
  exact row_bounds d j v i u g hd hi

/-- Every color in the full interval is still used after deleting the
    last local row of the last row block; choose local row u=0. -/
theorem deletion_surjective (d g b z : Nat) (hd : 2 ≤ d) (hg : 0 < g) (hb : 0 < b)
    (hz : z < d*(g+b-1)) :
    ∃ i u j v : Nat, i<g ∧ u<d ∧ j<b ∧ v<d ∧
      (i≠g-1 ∨ u≠d-1) ∧ color d i u j v=z := by
  have hdpos : 0<d := by omega
  let k := z/d
  let v := z%d
  have hkv : d*k+v=z := Nat.div_add_mod z d
  have hv : v<d := Nat.mod_lt z hdpos
  have hk : k<g+b-1 := by
    apply (Nat.div_lt_iff_lt_mul hdpos).mpr
    simpa [Nat.mul_comm] using hz
  let i := min k (g-1)
  let j := k-i
  have hi : i<g := by
    dsimp [i]
    have hh := Nat.min_le_right k (g-1)
    omega
  have hik : i≤k := Nat.min_le_left k (g-1)
  have hij : i+j=k := by dsimp [j]; omega
  have hj : j<b := by
    by_cases hkg : k≤g-1
    · have h : i=k := Nat.min_eq_left hkg
      dsimp [j]; omega
    · have h : i=g-1 := Nat.min_eq_right (by omega)
      dsimp [j]; omega
  refine ⟨i,0,j,v,hi,by omega,hj,hv,Or.inr (by omega),?_⟩
  unfold color
  rw [hij,Nat.zero_add,Nat.mod_eq_of_lt hv]
  exact hkv

/-- Direct matrix form on ordinary 0-based row and column indices. -/
def matrix (d row col : Nat) : Nat := color d (row/d) (row%d) (col/d) (col%d)

theorem matrix_rows_distinct (d row j j' : Nat) (hd : 0<d)
    (h : matrix d row j=matrix d row j') : j=j' := by
  obtain ⟨hdiv,hmod⟩ := row_injective d (row/d) (row%d) (j/d) (j%d) (j'/d) (j'%d)
    hd (Nat.mod_lt _ hd) (Nat.mod_lt _ hd) (Nat.mod_lt _ hd) h
  have h1 := Nat.div_add_mod j d
  have h2 := Nat.div_add_mod j' d
  rw [hdiv,hmod] at h1
  exact h1.symm.trans h2

theorem matrix_columns_distinct (d i i' col : Nat) (hd : 0<d)
    (h : matrix d i col=matrix d i' col) : i=i' := by
  obtain ⟨hdiv,hmod⟩ := column_injective d (i/d) (i%d) (col/d) (col%d) (i'/d) (i'%d)
    hd (Nat.mod_lt _ hd) (Nat.mod_lt _ hd) (Nat.mod_lt _ hd) h
  have h1 := Nat.div_add_mod i d
  have h2 := Nat.div_add_mod i' d
  rw [hdiv,hmod] at h1
  exact h1.symm.trans h2

theorem matrix_row_span (d b row j : Nat) (hd : 0<d) (hj : j<d*b) :
    d*(row/d) ≤ matrix d row j ∧ matrix d row j < d*(row/d)+d*b := by
  apply row_bounds d (row/d) (row%d) (j/d) (j%d) b hd
  exact (Nat.div_lt_iff_lt_mul hd).mpr (by simpa [Nat.mul_comm] using hj)

theorem matrix_col_span (d g i col : Nat) (hd : 0<d) (hi : i<d*g-1) :
    d*(col/d) ≤ matrix d i col ∧ matrix d i col < d*(col/d)+d*g := by
  apply column_bounds d (i/d) (i%d) (col/d) (col%d) g hd
  exact (Nat.div_lt_iff_lt_mul hd).mpr (by rw [Nat.mul_comm]; omega)

#print axioms floor_sum
#print axioms rounded_sum
#print axioms clipped_rounding_sum
#print axioms all_intervals_average
#print axioms some_rounding_attains
#print axioms deletion_family_deficit
#print axioms row_injective
#print axioms column_injective
#print axioms deletion_surjective
#print axioms matrix_rows_distinct
#print axioms matrix_columns_distinct
#print axioms matrix_row_span
#print axioms matrix_col_span
end WrappedResidue111
