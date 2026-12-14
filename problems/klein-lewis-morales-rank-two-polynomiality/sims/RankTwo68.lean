import Std

namespace RankTwo68
open Lean.Grind
universe u v w
variable {K : Type u} [Field K]

structure V2 (K : Type u) where
  x : K
  y : K

def V2.zero : V2 K := ⟨0, 0⟩
def V2.e0 : V2 K := ⟨1, 0⟩
def V2.e1 : V2 K := ⟨0, 1⟩
def V2.scale (a : K) (p : V2 K) : V2 K := ⟨a * p.x, a * p.y⟩
def V2.dot (p q : V2 K) : K := p.x * q.x + p.y * q.y
def V2.det (p q : V2 K) : K := p.x * q.y - p.y * q.x
def V2.rot (p : V2 K) : V2 K := ⟨-p.y, p.x⟩

omit [Field K] in
theorem v2ext {p q : V2 K} (hx : p.x = q.x) (hy : p.y = q.y) : p = q := by
  cases p; cases q; simp_all

theorem nonzero_coord (p : V2 K) : p ≠ V2.zero ↔ p.x ≠ 0 ∨ p.y ≠ 0 := by
  constructor
  · intro h
    by_cases hx : p.x = 0
    · right; intro hy; exact h (v2ext hx hy)
    · exact Or.inl hx
  · intro h he
    subst p
    exact h.elim (fun h => h rfl) (fun h => h rfl)

theorem rot_nonzero (p : V2 K) (h : p ≠ V2.zero) : p.rot ≠ V2.zero := by
  rw [nonzero_coord] at h ⊢
  simp only [V2.rot]
  grind

theorem rot_det_dot (p q : V2 K) : p.rot.det q = -p.dot q := by
  simp only [V2.rot, V2.det, V2.dot]
  grind

-- The actual projective line is Option K: infinity or the slope in K.
noncomputable def direction (p : V2 K) : Option K := by
  classical
  exact if p.x = 0 then none else some (p.y / p.x)

def rep : Option K → V2 K
  | none => ⟨0, 1⟩
  | some z => ⟨1, z⟩

noncomputable def amplitude (p : V2 K) : K := by
  classical
  exact if p.x = 0 then p.y else p.x

theorem amplitude_nonzero (p : V2 K) (h : p ≠ V2.zero) : amplitude p ≠ 0 := by
  classical
  rw [nonzero_coord] at h
  unfold amplitude
  split <;> grind

theorem projective_decomp (p : V2 K) : p = V2.scale (amplitude p) (rep (direction p)) := by
  classical
  unfold direction amplitude
  by_cases hx : p.x = 0
  · simp only [hx, ite_eq_left, rep, V2.scale]
    apply v2ext <;> simp [hx, Semiring.mul_zero, Semiring.mul_one]
  · simp only [hx, rep, V2.scale]
    apply v2ext
    · simp [Semiring.mul_one]
    · rw [Field.div_eq_mul_inv]
      have hi := Field.mul_inv_cancel hx
      grind

theorem rep_nonzero (d : Option K) : rep d ≠ V2.zero := by
  rw [nonzero_coord]
  cases d <;> simp [rep, Field.zero_ne_one.symm]

theorem scale_rep_nonzero (a : K) (d : Option K) (ha : a ≠ 0) :
    V2.scale a (rep d) ≠ V2.zero := by
  rw [nonzero_coord]
  cases d <;> simp [rep, V2.scale, Semiring.mul_zero, Semiring.mul_one, ha]

theorem amplitude_scale_rep (a : K) (d : Option K) (ha : a ≠ 0) :
    amplitude (V2.scale a (rep d)) = a := by
  classical
  cases d <;> simp [amplitude, rep, V2.scale, Semiring.mul_zero, Semiring.mul_one, ha]

theorem direction_scale_rep (a : K) (d : Option K) (ha : a ≠ 0) :
    direction (V2.scale a (rep d)) = d := by
  classical
  cases d with
  | none => simp [direction, rep, V2.scale, Semiring.mul_zero]
  | some z =>
    simp [direction, rep, V2.scale, Semiring.mul_one, ha, Field.div_eq_mul_inv]
    have hi := Field.mul_inv_cancel ha
    grind

theorem projective_unique (a b : K) (d e : Option K) (ha : a ≠ 0) (hb : b ≠ 0)
    (h : V2.scale a (rep d) = V2.scale b (rep e)) : a = b ∧ d = e := by
  have h1 := congrArg amplitude h
  have h2 := congrArg direction h
  rw [amplitude_scale_rep a d ha, amplitude_scale_rep b e hb] at h1
  rw [direction_scale_rep a d ha, direction_scale_rep b e hb] at h2
  exact ⟨h1,h2⟩

theorem rep_det_zero_iff (d e : Option K) : (rep d).det (rep e) = 0 ↔ d = e := by
  cases d <;> cases e <;> simp only [rep, V2.det] <;> grind [Field.zero_ne_one]

theorem det_scale (a b : K) (p q : V2 K) :
    (V2.scale a p).det (V2.scale b q) = a*b*(p.det q) := by
  simp only [V2.scale, V2.det]
  grind

theorem det_zero_iff_direction (p q : V2 K) (hp : p ≠ V2.zero) (hq : q ≠ V2.zero) :
    p.det q = 0 ↔ direction p = direction q := by
  have ha := amplitude_nonzero p hp
  have hb := amplitude_nonzero q hq
  have h := calc
    p.det q = (V2.scale (amplitude p) (rep (direction p))).det
          (V2.scale (amplitude q) (rep (direction q))) := by
      rw [← projective_decomp p, ← projective_decomp q]
    _ = amplitude p * amplitude q * ((rep (direction p)).det (rep (direction q))) := det_scale ..
  rw [h, ← rep_det_zero_iff]
  constructor
  · intro hz
    rcases Field.of_mul_eq_zero hz with hab | hde
    · rcases Field.of_mul_eq_zero hab with hpa | hqa <;> contradiction
    · exact hde
  · intro hz; rw [hz, Semiring.mul_zero]

noncomputable def kernelDirection (p : V2 K) : Option K := direction p.rot

theorem dot_zero_iff_labels (p q : V2 K) (hp : p ≠ V2.zero) (hq : q ≠ V2.zero) :
    p.dot q = 0 ↔ kernelDirection p = direction q := by
  unfold kernelDirection
  rw [← det_zero_iff_direction _ _ (rot_nonzero p hp) hq, rot_det_dot]
  grind

theorem kernelDirection_det_iff (p q : V2 K) (hp : p ≠ V2.zero) (hq : q ≠ V2.zero) :
    p.det q = 0 ↔ kernelDirection p = kernelDirection q := by
  unfold kernelDirection
  rw [← det_zero_iff_direction _ _ (rot_nonzero p hp) (rot_nonzero q hq)]
  have h : p.rot.det q.rot = p.det q := by simp only [V2.rot, V2.det]; grind
  rw [h]


-- A rank-two factorization is expressed on literal matrix entries.
def factor {I : Type v} {J : Type w} (U : I → V2 K) (V : J → V2 K) : I → J → K :=
  fun i j => (U i).dot (V j)

def minor2 {I : Type v} {J : Type w} (M : I → J → K) (i i' : I) (j j' : J) : K :=
  M i j * M i' j' - M i j' * M i' j

def minor3 {I : Type v} {J : Type w} (M : I → J → K)
    (i i' i'' : I) (j j' j'' : J) : K :=
  M i j * minor2 M i' i'' j' j'' - M i j' * minor2 M i' i'' j j'' +
  M i j'' * minor2 M i' i'' j j'

-- Equivalent to ordinary matrix rank exactly two over any field by the standard minor criterion.
def Rank2 {I : Type v} {J : Type w} (M : I → J → K) : Prop :=
  (∃ i i' j j', minor2 M i i' j j' ≠ 0) ∧
  (∀ i i' i'' j j' j'', minor3 M i i' i'' j j' j'' = 0)

def Span2 {I : Type v} (U : I → V2 K) : Prop := ∃ i i', (U i).det (U i') ≠ 0

def Active {I : Type v} {J : Type w} (M : I → J → K) : Prop :=
  (∀ i, ∃ j, M i j ≠ 0) ∧ (∀ j, ∃ i, M i j ≠ 0)

def AllNonzero {I : Type v} (U : I → V2 K) : Prop := ∀ i, U i ≠ V2.zero

theorem factor_minor2 {I : Type v} {J : Type w} (U : I → V2 K) (V : J → V2 K)
    (i i' : I) (j j' : J) :
    minor2 (factor U V) i i' j j' = (U i).det (U i') * (V j).det (V j') := by
  simp only [minor2, factor, V2.dot, V2.det]
  grind

theorem factor_minor3_zero {I : Type v} {J : Type w} (U : I → V2 K) (V : J → V2 K)
    (i i' i'' : I) (j j' j'' : J) : minor3 (factor U V) i i' i'' j j' j'' = 0 := by
  simp only [minor3, minor2, factor, V2.dot]
  grind

theorem factor_rank2_iff {I : Type v} {J : Type w} (U : I → V2 K) (V : J → V2 K) :
    Rank2 (factor U V) ↔ Span2 U ∧ Span2 V := by
  constructor
  · rintro ⟨⟨i,i',j,j',hn⟩,_⟩
    rw [factor_minor2] at hn
    exact ⟨⟨i,i',fun hz => hn (by rw [hz, Semiring.zero_mul])⟩,
      ⟨j,j',fun hz => hn (by rw [hz, Semiring.mul_zero])⟩⟩
  · rintro ⟨⟨i,i',hi⟩,⟨j,j',hj⟩⟩
    refine ⟨⟨i,i',j,j',?_⟩, factor_minor3_zero U V⟩
    rw [factor_minor2]
    intro hz
    exact (Field.of_mul_eq_zero hz).elim hi hj

theorem span2_direction_iff {I : Type v} (U : I → V2 K) (hU : AllNonzero U) :
    Span2 U ↔ ∃ i i', direction (U i) ≠ direction (U i') := by
  constructor <;> rintro ⟨i,i',h⟩ <;> refine ⟨i,i',?_⟩
  · intro he; exact h ((det_zero_iff_direction _ _ (hU i) (hU i')).2 he)
  · intro he; exact h ((det_zero_iff_direction _ _ (hU i) (hU i')).1 he)

theorem span2_kernel_iff {I : Type v} (U : I → V2 K) (hU : AllNonzero U) :
    Span2 U ↔ ∃ i i', kernelDirection (U i) ≠ kernelDirection (U i') := by
  constructor <;> rintro ⟨i,i',h⟩ <;> refine ⟨i,i',?_⟩
  · intro he; exact h ((kernelDirection_det_iff _ _ (hU i) (hU i')).2 he)
  · intro he; exact h ((kernelDirection_det_iff _ _ (hU i) (hU i')).1 he)

theorem dot_two_equal_unique (p q a b : V2 K) (h : a.det b ≠ 0)
    (ha : p.dot a = q.dot a) (hb : p.dot b = q.dot b) : p = q := by
  apply v2ext
  · have h1 : (p.x-q.x) * (a.det b) = 0 := by
      simp only [V2.det, V2.dot] at *
      grind
    rcases Field.of_mul_eq_zero h1 with hz | hz
    · grind
    · contradiction
  · have h1 : (p.y-q.y) * (a.det b) = 0 := by
      simp only [V2.det, V2.dot] at *
      grind
    rcases Field.of_mul_eq_zero h1 with hz | hz
    · grind
    · contradiction

theorem dot_comm (p q : V2 K) : p.dot q = q.dot p := by simp only [V2.dot]; grind

theorem zero_dot (a : V2 K) : (V2.zero : V2 K).dot a = 0 := by
  simp [V2.zero, V2.dot, Semiring.zero_mul, Semiring.add_zero]

theorem factor_active_iff {I : Type v} {J : Type w} (U : I → V2 K) (V : J → V2 K)
    (hU : Span2 U) (hV : Span2 V) : Active (factor U V) ↔ AllNonzero U ∧ AllNonzero V := by
  constructor
  · rintro ⟨hR,hC⟩
    refine ⟨?_,?_⟩
    · intro i hz
      obtain ⟨j,hj⟩ := hR i
      apply hj
      simp [factor, hz, zero_dot]
    · intro j hz
      obtain ⟨i,hi⟩ := hC j
      apply hi
      rw [factor, hz, dot_comm, zero_dot]
  · rintro ⟨hu,hv⟩
    rcases hU with ⟨i0,i1,hi⟩
    rcases hV with ⟨j0,j1,hj⟩
    constructor
    · intro i
      by_cases h0 : (U i).dot (V j0) = 0
      · by_cases h1 : (U i).dot (V j1) = 0
        · exfalso; apply hu i
          apply dot_two_equal_unique _ _ _ _ hj
          · rw [h0, zero_dot]
          · rw [h1, zero_dot]
        · exact ⟨j1,h1⟩
      · exact ⟨j0,h0⟩
    · intro j
      by_cases h0 : (V j).dot (U i0) = 0
      · by_cases h1 : (V j).dot (U i1) = 0
        · exfalso; apply hv j
          apply dot_two_equal_unique _ _ _ _ hi
          · rw [h0, zero_dot]
          · rw [h1, zero_dot]
        · exact ⟨i1,by simpa only [factor, dot_comm (U i1) (V j)] using h1⟩
      · exact ⟨i0,by simpa only [factor, dot_comm (U i0) (V j)] using h0⟩

def ForcedZero {I : Type v} {J : Type w} (F : I → J → Prop) (M : I → J → K) : Prop :=
  ∀ i j, F i j → M i j = 0

theorem forced_zero_iff_labels {I : Type v} {J : Type w} (F : I → J → Prop)
    (U : I → V2 K) (V : J → V2 K) (hU : AllNonzero U) (hV : AllNonzero V) :
    ForcedZero F (factor U V) ↔ ∀ i j, F i j → kernelDirection (U i) = direction (V j) := by
  constructor
  · intro h i j hij
    exact (dot_zero_iff_labels _ _ (hU i) (hV j)).1 (h i j hij)
  · intro h i j hij
    exact (dot_zero_iff_labels _ _ (hU i) (hV j)).2 (h i j hij)

-- Cramer's rule with the chosen pivot rows, hence no quotient by GL_2 is needed.
def colsOnRows {I : Type v} {J : Type w} (M : I → J → K) (i0 i1 : I) (j : J) : V2 K :=
  ⟨M i0 j, M i1 j⟩

def normalizedRows {I : Type v} {J : Type w} (M : I → J → K)
    (i0 i1 : I) (j0 j1 : J) (i : I) : V2 K :=
  ⟨minor2 M i i1 j0 j1 / minor2 M i0 i1 j0 j1,
   minor2 M i0 i j0 j1 / minor2 M i0 i1 j0 j1⟩

theorem normalized_rows_e0 {I : Type v} {J : Type w} (M : I → J → K)
    (i0 i1 : I) (j0 j1 : J) (h : minor2 M i0 i1 j0 j1 ≠ 0) :
    normalizedRows M i0 i1 j0 j1 i0 = V2.e0 := by
  simp only [normalizedRows, V2.e0]
  apply v2ext
  · simp only [Field.div_eq_mul_inv]
    exact Field.mul_inv_cancel h
  · simp only [minor2, Field.div_eq_mul_inv]
    grind

theorem normalized_rows_e1 {I : Type v} {J : Type w} (M : I → J → K)
    (i0 i1 : I) (j0 j1 : J) (h : minor2 M i0 i1 j0 j1 ≠ 0) :
    normalizedRows M i0 i1 j0 j1 i1 = V2.e1 := by
  simp only [normalizedRows, V2.e1]
  apply v2ext
  · simp only [minor2, Field.div_eq_mul_inv]
    grind
  · simp only [Field.div_eq_mul_inv]
    exact Field.mul_inv_cancel h

theorem cols_det {I : Type v} {J : Type w} (M : I → J → K)
    (i0 i1 : I) (j0 j1 : J) :
    (colsOnRows M i0 i1 j0).det (colsOnRows M i0 i1 j1) = minor2 M i0 i1 j0 j1 := by
  simp only [colsOnRows, V2.det, minor2]
  grind

theorem normalized_factor {I : Type v} {J : Type w} (M : I → J → K)
    (i0 i1 : I) (j0 j1 : J) (h : minor2 M i0 i1 j0 j1 ≠ 0)
    (hr : ∀ i i' i'' j j' j'', minor3 M i i' i'' j j' j'' = 0) :
    factor (normalizedRows M i0 i1 j0 j1) (colsOnRows M i0 i1) = M := by
  funext i j
  have hz := hr i0 i1 i j0 j1 j
  have hinv := Field.mul_inv_cancel h
  simp only [factor, normalizedRows, colsOnRows, V2.dot, Field.div_eq_mul_inv]
  simp only [minor3, minor2] at hz hinv ⊢
  grind

theorem e0_dot (v : V2 K) : (V2.e0 : V2 K).dot v = v.x := by simp [V2.e0, V2.dot, Semiring.one_mul, Semiring.zero_mul, Semiring.add_zero]
theorem e1_dot (v : V2 K) : (V2.e1 : V2 K).dot v = v.y := by simp only [V2.e1, V2.dot]; grind

theorem normalized_factor_unique {I : Type v} {J : Type w} (M : I → J → K)
    (i0 i1 : I) (j0 j1 : J) (h : minor2 M i0 i1 j0 j1 ≠ 0)
    (U U' : I → V2 K) (V V' : J → V2 K)
    (hf : factor U V = M) (hf' : factor U' V' = M)
    (h0 : U i0 = V2.e0) (h1 : U i1 = V2.e1)
    (h0' : U' i0 = V2.e0) (h1' : U' i1 = V2.e1) : U = U' ∧ V = V' := by
  have hv : V = colsOnRows M i0 i1 := by
    funext j
    apply v2ext
    · have he := congrFun (congrFun hf i0) j
      simpa only [factor, h0, e0_dot, colsOnRows] using he
    · have he := congrFun (congrFun hf i1) j
      simpa only [factor, h1, e1_dot, colsOnRows] using he
  have hv' : V' = colsOnRows M i0 i1 := by
    funext j
    apply v2ext
    · have he := congrFun (congrFun hf' i0) j
      simpa only [factor, h0', e0_dot, colsOnRows] using he
    · have he := congrFun (congrFun hf' i1) j
      simpa only [factor, h1', e1_dot, colsOnRows] using he
  have hVV : V = V' := hv.trans hv'.symm
  refine ⟨?_,hVV⟩
  rw [← hVV] at hf'
  funext i
  apply dot_two_equal_unique (U i) (U' i) (V j0) (V j1)
  · rw [hv, cols_det]; exact h
  · exact (congrFun (congrFun hf i) j0).trans (congrFun (congrFun hf' i) j0).symm
  · exact (congrFun (congrFun hf i) j1).trans (congrFun (congrFun hf' i) j1).symm

theorem normalized_factor_exists_unique {I : Type v} {J : Type w} (M : I → J → K)
    (i0 i1 : I) (hRank : Rank2 M) (hPivot : ∃ j0 j1, minor2 M i0 i1 j0 j1 ≠ 0) :
    ∃ (U : I → V2 K) (V : J → V2 K),
      factor U V = M ∧ U i0 = V2.e0 ∧ U i1 = V2.e1 ∧
      (∀ U' V', factor U' V' = M → U' i0 = V2.e0 → U' i1 = V2.e1 → U = U' ∧ V = V') := by
  obtain ⟨j0,j1,h⟩ := hPivot
  let U := normalizedRows M i0 i1 j0 j1
  let V := colsOnRows M i0 i1
  have hf : factor U V = M := normalized_factor M i0 i1 j0 j1 h hRank.2
  have h0 : U i0 = V2.e0 := normalized_rows_e0 M i0 i1 j0 j1 h
  have h1 : U i1 = V2.e1 := normalized_rows_e1 M i0 i1 j0 j1 h
  exact ⟨U,V,hf,h0,h1,fun U' V' hf' h0' h1' => normalized_factor_unique M i0 i1 j0 j1 h U U' V V' hf hf' h0 h1 h0' h1'⟩

theorem row_pivot_iff {I : Type v} {J : Type w} (U : I → V2 K) (V : J → V2 K)
    (hV : Span2 V) (i0 i1 : I) :
    (∃ j0 j1, minor2 (factor U V) i0 i1 j0 j1 ≠ 0) ↔ (U i0).det (U i1) ≠ 0 := by
  constructor
  · rintro ⟨j0,j1,h⟩ he
    apply h; rw [factor_minor2, he, Semiring.zero_mul]
  · intro h
    obtain ⟨j0,j1,hj⟩ := hV
    refine ⟨j0,j1,?_⟩
    rw [factor_minor2]
    intro hz; exact (Field.of_mul_eq_zero hz).elim h hj


-- Canonical row covector with the specified kernel label.
def covRep : Option K → V2 K
  | none => V2.e0
  | some z => ⟨-z,1⟩

noncomputable def rowAmplitude (p : V2 K) : K := by
  classical
  exact if p.y = 0 then p.x else p.y

theorem rowAmplitude_nonzero (p : V2 K) (hp : p ≠ V2.zero) : rowAmplitude p ≠ 0 := by
  classical
  rw [nonzero_coord] at hp
  unfold rowAmplitude
  split <;> grind

theorem row_projective_decomp (p : V2 K) : p = V2.scale (rowAmplitude p) (covRep (kernelDirection p)) := by
  classical
  simp only [rowAmplitude, kernelDirection, direction, V2.rot]
  by_cases hy : p.y = 0
  · simp only [hy, AddCommGroup.neg_zero, ite_eq_left, covRep, V2.scale, V2.e0]
    apply v2ext <;> simp [hy, Semiring.mul_zero, Semiring.mul_one]
  · have hn : -p.y ≠ 0 := by grind
    simp only [hy, hn, ite_false, covRep, V2.scale]
    apply v2ext
    · simp only [Field.div_eq_mul_inv]
      have hi := Field.mul_inv_cancel hn
      grind
    · simp [Semiring.mul_one]

theorem cov_scale_nonzero (a : K) (d : Option K) (ha : a ≠ 0) :
    V2.scale a (covRep d) ≠ V2.zero := by
  rw [nonzero_coord]
  cases d <;> simp [covRep, V2.e0, V2.scale, Semiring.mul_zero, Semiring.mul_one, ha]

theorem rowAmplitude_scale (a : K) (d : Option K) (ha : a ≠ 0) :
    rowAmplitude (V2.scale a (covRep d)) = a := by
  classical
  cases d <;> simp [rowAmplitude, covRep, V2.e0, V2.scale, Semiring.mul_zero, Semiring.mul_one, ha]

theorem kernelDirection_scale (a : K) (d : Option K) (ha : a ≠ 0) :
    kernelDirection (V2.scale a (covRep d)) = d := by
  classical
  cases d with
  | none =>
    simp [kernelDirection, direction, covRep, V2.e0, V2.scale, V2.rot, Semiring.mul_zero,
      Semiring.mul_one, AddCommGroup.neg_zero]
  | some z =>
    have hn : -a ≠ 0 := by grind
    simp [kernelDirection, direction, covRep, V2.scale, V2.rot, Semiring.mul_one, hn,
      Field.div_eq_mul_inv]
    have hi := Field.mul_inv_cancel hn
    grind

theorem row_projective_unique (a b : K) (d e : Option K) (ha : a ≠ 0) (hb : b ≠ 0)
    (h : V2.scale a (covRep d) = V2.scale b (covRep e)) : a = b ∧ d = e := by
  have h1 := congrArg rowAmplitude h
  have h2 := congrArg kernelDirection h
  rw [rowAmplitude_scale a d ha, rowAmplitude_scale b e hb] at h1
  rw [kernelDirection_scale a d ha, kernelDirection_scale b e hb] at h2
  exact ⟨h1,h2⟩

theorem row_e0_parameters : rowAmplitude (V2.e0 : V2 K) = 1 ∧ kernelDirection (V2.e0 : V2 K) = none := by
  classical
  simp [rowAmplitude, kernelDirection, direction, V2.e0, V2.rot, AddCommGroup.neg_zero]

theorem row_e1_parameters : rowAmplitude (V2.e1 : V2 K) = 1 ∧ kernelDirection (V2.e1 : V2 K) = some 0 := by
  classical
  have hn : -(1 : K) ≠ 0 := by grind [Field.zero_ne_one]
  simp [rowAmplitude, kernelDirection, direction, V2.e1, V2.rot, Field.zero_ne_one.symm, hn,
    Field.div_eq_mul_inv, Semiring.zero_mul]

structure Parameters (I : Type v) (J : Type w) (K : Type u) where
  ra : I → K
  ca : J → K
  rl : I → Option K
  cl : J → Option K

def Parameters.rows {I : Type v} {J : Type w} (p : Parameters I J K) : I → V2 K :=
  fun i => V2.scale (p.ra i) (covRep (p.rl i))
def Parameters.cols {I : Type v} {J : Type w} (p : Parameters I J K) : J → V2 K :=
  fun j => V2.scale (p.ca j) (rep (p.cl j))
def Parameters.matrix {I : Type v} {J : Type w} (p : Parameters I J K) : I → J → K :=
  factor p.rows p.cols

def GoodParameters {I : Type v} {J : Type w} (F : I → J → Prop) (i0 i1 : I)
    (p : Parameters I J K) : Prop :=
  (∀ i, p.ra i ≠ 0) ∧ (∀ j, p.ca j ≠ 0) ∧
  p.ra i0 = 1 ∧ p.ra i1 = 1 ∧ p.rl i0 = none ∧ p.rl i1 = some 0 ∧
  (∃ j j', p.cl j ≠ p.cl j') ∧
  (∀ i j, F i j → p.rl i = p.cl j)

def FixedPivotStratum {I : Type v} {J : Type w} (F : I → J → Prop) (i0 i1 : I)
    (M : I → J → K) : Prop :=
  Rank2 M ∧ Active M ∧ ForcedZero F M ∧ (∃ j j', minor2 M i0 i1 j j' ≠ 0)

theorem good_params_properties {I : Type v} {J : Type w} (F : I → J → Prop) (i0 i1 : I)
    (p : Parameters I J K) (hp : GoodParameters F i0 i1 p) :
    AllNonzero p.rows ∧ AllNonzero p.cols ∧ p.rows i0 = V2.e0 ∧ p.rows i1 = V2.e1 ∧
    Span2 p.rows ∧ Span2 p.cols ∧ ForcedZero F p.matrix := by
  obtain ⟨ha,hb,h0,h1,hl0,hl1,hc,hz⟩ := hp
  have hu : AllNonzero p.rows := fun i => cov_scale_nonzero _ _ (ha i)
  have hv : AllNonzero p.cols := fun j => scale_rep_nonzero _ _ (hb j)
  have he0 : p.rows i0 = V2.e0 := by
    simp only [Parameters.rows, h0, hl0, covRep, V2.e0, V2.scale]
    apply v2ext <;> simp [Semiring.one_mul]
  have he1 : p.rows i1 = V2.e1 := by
    simp only [Parameters.rows, h1, hl1, covRep, V2.e1, V2.scale]
    apply v2ext <;> simp [Semiring.one_mul, AddCommGroup.neg_zero]
  have hU : Span2 p.rows := by
    refine ⟨i0,i1,?_⟩
    rw [he0,he1]
    simp only [V2.e0, V2.e1, V2.det]
    grind [Field.zero_ne_one]
  have hV : Span2 p.cols := by
    apply (span2_direction_iff _ hv).2
    obtain ⟨j,j',hne⟩ := hc
    refine ⟨j,j',?_⟩
    simpa only [Parameters.cols, direction_scale_rep _ _ (hb j), direction_scale_rep _ _ (hb j')] using hne
  have hZ : ForcedZero F p.matrix := by
    apply (forced_zero_iff_labels F p.rows p.cols hu hv).2
    intro i j hij
    simp only [Parameters.rows, Parameters.cols, kernelDirection_scale _ _ (ha i), direction_scale_rep _ _ (hb j)]
    exact hz i j hij
  exact ⟨hu,hv,he0,he1,hU,hV,hZ⟩

theorem good_params_to_matrix {I : Type v} {J : Type w} (F : I → J → Prop) (i0 i1 : I)
    (p : Parameters I J K) (hp : GoodParameters F i0 i1 p) : FixedPivotStratum F i0 i1 p.matrix := by
  obtain ⟨hu,hv,h0,h1,hU,hV,hZ⟩ := good_params_properties F i0 i1 p hp
  refine ⟨(factor_rank2_iff _ _).2 ⟨hU,hV⟩,(factor_active_iff _ _ hU hV).2 ⟨hu,hv⟩,hZ,?_⟩
  apply (row_pivot_iff _ _ hV i0 i1).2
  rw [h0,h1]
  simp only [V2.e0,V2.e1,V2.det]
  grind [Field.zero_ne_one]

theorem fixed_pivot_params_exist {I : Type v} {J : Type w} (F : I → J → Prop) (i0 i1 : I)
    (M : I → J → K) (hM : FixedPivotStratum F i0 i1 M) :
    ∃ p : Parameters I J K, GoodParameters F i0 i1 p ∧ p.matrix = M := by
  obtain ⟨hr,ha,hz,hp⟩ := hM
  obtain ⟨U,V,hf,h0,h1,_⟩ := normalized_factor_exists_unique M i0 i1 hr hp
  have hsp := (factor_rank2_iff U V).1 (hf ▸ hr)
  have hn := (factor_active_iff U V hsp.1 hsp.2).1 (hf ▸ ha)
  have hZ := (forced_zero_iff_labels F U V hn.1 hn.2).1 (hf ▸ hz)
  let p : Parameters I J K := ⟨fun i => rowAmplitude (U i),fun j => amplitude (V j),
    fun i => kernelDirection (U i),fun j => direction (V j)⟩
  have hrow : p.rows = U := by
    funext i; exact (row_projective_decomp (U i)).symm
  have hcol : p.cols = V := by
    funext j; exact (projective_decomp (V j)).symm
  refine ⟨p,?_,?_⟩
  · refine ⟨fun i => rowAmplitude_nonzero _ (hn.1 i),fun j => amplitude_nonzero _ (hn.2 j),?_,?_,?_,?_,?_,hZ⟩
    · exact (congrArg rowAmplitude h0).trans row_e0_parameters.1
    · exact (congrArg rowAmplitude h1).trans row_e1_parameters.1
    · exact (congrArg kernelDirection h0).trans row_e0_parameters.2
    · exact (congrArg kernelDirection h1).trans row_e1_parameters.2
    · exact (span2_direction_iff V hn.2).1 hsp.2
  · unfold Parameters.matrix
    rw [hrow,hcol,hf]

theorem fixed_pivot_params_unique {I : Type v} {J : Type w} (F : I → J → Prop) (i0 i1 : I)
    (p q : Parameters I J K) (hp : GoodParameters F i0 i1 p) (hq : GoodParameters F i0 i1 q)
    (he : p.matrix = q.matrix) : p = q := by
  obtain ⟨_,_,p0,p1,_,_,_⟩ := good_params_properties F i0 i1 p hp
  obtain ⟨_,_,q0,q1,_,_,_⟩ := good_params_properties F i0 i1 q hq
  obtain ⟨j0,j1,hj⟩ := (good_params_to_matrix F i0 i1 p hp).2.2.2
  have h := normalized_factor_unique p.matrix i0 i1 j0 j1 hj p.rows q.rows p.cols q.cols rfl he.symm p0 p1 q0 q1
  have hre : ∀ i, p.ra i = q.ra i ∧ p.rl i = q.rl i := fun i =>
    row_projective_unique _ _ _ _ (hp.1 i) (hq.1 i) (congrFun h.1 i)
  have hce : ∀ j, p.ca j = q.ca j ∧ p.cl j = q.cl j := fun j =>
    projective_unique _ _ _ _ (hp.2.1 j) (hq.2.1 j) (congrFun h.2 j)
  have ha : p.ra = q.ra := funext (fun i => (hre i).1)
  have hb : p.ca = q.ca := funext (fun j => (hce j).1)
  have hl : p.rl = q.rl := funext (fun i => (hre i).2)
  have hm : p.cl = q.cl := funext (fun j => (hce j).2)
  cases p; cases q; simp_all

-- Exact bijection theorem for the literal fixed-pivot rank-two matrix stratum.
theorem fixed_pivot_parameter_bijection {I : Type v} {J : Type w} (F : I → J → Prop) (i0 i1 : I)
    (M : I → J → K) : FixedPivotStratum F i0 i1 M ↔
    ∃ p : Parameters I J K, GoodParameters F i0 i1 p ∧ p.matrix = M ∧
      ∀ q : Parameters I J K, GoodParameters F i0 i1 q → q.matrix = M → q = p := by
  constructor
  · intro hm
    obtain ⟨p,hp,he⟩ := fixed_pivot_params_exist F i0 i1 M hm
    exact ⟨p,hp,he,fun q hq hqM => fixed_pivot_params_unique F i0 i1 q p hq hp (hqM.trans he.symm)⟩
  · rintro ⟨p,hp,rfl,_⟩
    exact good_params_to_matrix F i0 i1 p hp


-- Projective equality conditions can be expressed without a choice of pivot.
theorem same_row_label_iff_minors_zero {I : Type v} {J : Type w}
    (U : I → V2 K) (V : J → V2 K) (hV : Span2 V)
    (i i' : I) (hi : U i ≠ V2.zero) (hi' : U i' ≠ V2.zero) :
    kernelDirection (U i) = kernelDirection (U i') ↔
    ∀ j j', minor2 (factor U V) i i' j j' = 0 := by
  rw [← kernelDirection_det_iff _ _ hi hi']
  constructor
  · intro h j j'; rw [factor_minor2,h,Semiring.zero_mul]
  · intro h
    obtain ⟨j,j',hne⟩ := hV
    have hz := h j j'
    rw [factor_minor2] at hz
    exact (Field.of_mul_eq_zero hz).resolve_right hne

theorem same_col_label_iff_minors_zero {I : Type v} {J : Type w}
    (U : I → V2 K) (V : J → V2 K) (hU : Span2 U)
    (j j' : J) (hj : V j ≠ V2.zero) (hj' : V j' ≠ V2.zero) :
    direction (V j) = direction (V j') ↔
    ∀ i i', minor2 (factor U V) i i' j j' = 0 := by
  rw [← det_zero_iff_direction _ _ hj hj']
  constructor
  · intro h i i'; rw [factor_minor2,h,Semiring.mul_zero]
  · intro h
    obtain ⟨i,i',hne⟩ := hU
    have hz := h i i'
    rw [factor_minor2] at hz
    exact (Field.of_mul_eq_zero hz).resolve_left hne

theorem rank2_factor_exists {I : Type v} {J : Type w} (M : I → J → K) (hM : Rank2 M) :
    ∃ (U : I → V2 K) (V : J → V2 K), factor U V = M ∧ Span2 U ∧ Span2 V := by
  obtain ⟨i,i',j,j',h⟩ := hM.1
  obtain ⟨U,V,hf,_,_,_⟩ := normalized_factor_exists_unique M i i' hM ⟨j,j',h⟩
  obtain ⟨hU,hV⟩ := (factor_rank2_iff U V).1 (hf ▸ hM)
  exact ⟨U,V,hf,hU,hV⟩

-- Reachability in the literal forbidden bipartite graph, including isolated vertices.
inductive FReach {I : Type v} {J : Type w} (F : I → J → Prop) : Sum I J → Sum I J → Prop
  | refl (a : Sum I J) : FReach F a a
  | edge (i : I) (j : J) : F i j → FReach F (.inl i) (.inr j)
  | symm {a b : Sum I J} : FReach F a b → FReach F b a
  | trans {a b c : Sum I J} : FReach F a b → FReach F b c → FReach F a c

def componentSetoid {I : Type v} {J : Type w} (F : I → J → Prop) : Setoid (Sum I J) where
  r := FReach F
  iseqv := ⟨FReach.refl, FReach.symm, FReach.trans⟩

theorem component_label_constant {I : Type v} {J : Type w} {L : Type u}
    (F : I → J → Prop) (l : Sum I J → L)
    (hedge : ∀ i j, F i j → l (.inl i) = l (.inr j))
    {a b : Sum I J} (h : FReach F a b) : l a = l b := by
  induction h with
  | refl _ => rfl
  | edge i j h => exact hedge i j h
  | symm _ ih => exact ih.symm
  | trans _ _ ih ih' => exact ih.trans ih'

def componentLabel {I : Type v} {J : Type w} {L : Type u}
    (F : I → J → Prop) (l : Sum I J → L)
    (hedge : ∀ i j, F i j → l (.inl i) = l (.inr j)) : Quotient (componentSetoid F) → L :=
  Quotient.lift l (fun _ _ h => component_label_constant F l hedge h)

theorem component_label_bijection {I : Type v} {J : Type w} {L : Type u}
    (F : I → J → Prop) (l : Sum I J → L) :
    (∀ i j, F i j → l (.inl i) = l (.inr j)) ↔
    ∃ q : Quotient (componentSetoid F) → L,
      (∀ a, q (Quotient.mk (componentSetoid F) a) = l a) ∧
      ∀ q' : Quotient (componentSetoid F) → L,
        (∀ a, q' (Quotient.mk (componentSetoid F) a) = l a) → q' = q := by
  constructor
  · intro h
    refine ⟨componentLabel F l h,fun _ => rfl,?_⟩
    intro q' hq
    funext a
    refine Quotient.inductionOn a ?_
    intro b
    exact hq b
  · rintro ⟨q,hq,_⟩ i j he
    rw [← hq (.inl i), ← hq (.inr j)]
    congr 1
    exact Quotient.sound (FReach.edge i j he)

-- All inherited mixed entries and same-side minors are zero, not merely those indexed by edges.
theorem inherited_component_equations {I : Type v} {J : Type w}
    (F : I → J → Prop) (U : I → V2 K) (V : J → V2 K)
    (hU : AllNonzero U) (hV : AllNonzero V) (hz : ForcedZero F (factor U V)) :
    (∀ i j, FReach F (.inl i) (.inr j) → factor U V i j = 0) ∧
    (∀ i i', FReach F (.inl i) (.inl i') → ∀ j j', minor2 (factor U V) i i' j j' = 0) ∧
    (∀ j j', FReach F (.inr j) (.inr j') → ∀ i i', minor2 (factor U V) i i' j j' = 0) := by
  let l : Sum I J → Option K := Sum.elim (fun i => kernelDirection (U i)) (fun j => direction (V j))
  have he : ∀ i j, F i j → l (.inl i) = l (.inr j) := (forced_zero_iff_labels F U V hU hV).1 hz
  have hl : ∀ a b, FReach F a b → l a = l b := fun _ _ h => component_label_constant F l he h
  refine ⟨?_,?_,?_⟩
  · intro i j h
    exact (dot_zero_iff_labels _ _ (hU i) (hV j)).2 (hl _ _ h)
  · intro i i' h j j'
    have hh := (kernelDirection_det_iff _ _ (hU i) (hU i')).2 (hl _ _ h)
    rw [factor_minor2,hh,Semiring.zero_mul]
  · intro j j' h i i'
    have hh := (det_zero_iff_direction _ _ (hV j) (hV j')).2 (hl _ _ h)
    rw [factor_minor2,hh,Semiring.mul_zero]


-- A partial labeling extends iff it satisfies every inherited component equality.
theorem extend_component_labels {I : Type v} {J : Type w} {L : Type u}
    (F : I → J → Prop) (A : Sum I J → Prop) (l : {x // A x} → L) (default : L)
    (h : ∀ a b : {x // A x}, FReach F a.val b.val → l a = l b) :
    ∃ full : Sum I J → L,
      (∀ a : {x // A x}, full a.val = l a) ∧
      (∀ a b, FReach F a b → full a = full b) := by
  classical
  let S := componentSetoid F
  let Q := Quotient S
  let P (c : Q) : Prop := ∃ x : {x // A x}, Quotient.mk S x.val = c
  let label (c : Q) : L := if hc : P c then l (Classical.choose hc) else default
  let full (x : Sum I J) : L := label (Quotient.mk S x)
  refine ⟨full,?_,?_⟩
  · intro a
    have hc : P (Quotient.mk S a.val) := ⟨a,rfl⟩
    change (if hh : P (Quotient.mk S a.val) then l (Classical.choose hh) else default) = l a
    rw [dite_eq_left hc]
    apply h
    exact Quotient.exact (Classical.choose_spec hc)
  · intro a b hab
    unfold full
    exact congrArg label (Quotient.sound hab)

theorem dot_scale (a b : K) (p q : V2 K) :
    (V2.scale a p).dot (V2.scale b q) = a*b*(p.dot q) := by
  simp only [V2.scale,V2.dot]
  grind

theorem scale_nonzero (a : K) (p : V2 K) (ha : a ≠ 0) (hp : p ≠ V2.zero) :
    V2.scale a p ≠ V2.zero := by
  rw [nonzero_coord] at hp ⊢
  simp only [V2.scale]
  rcases hp with h | h
  · left; intro he; exact (Field.of_mul_eq_zero he).elim ha h
  · right; intro he; exact (Field.of_mul_eq_zero he).elim ha h

theorem one_scale (p : V2 K) : V2.scale 1 p = p := by
  apply v2ext <;> simp [V2.scale,Semiring.one_mul]

theorem zero_scale (p : V2 K) : V2.scale 0 p = V2.zero := by
  apply v2ext <;> simp [V2.scale,V2.zero,Semiring.zero_mul]

-- A polynomial one-parameter degeneration that turns off specified vertices.
-- The preserved submatrix retains its rank-two pivot throughout.
noncomputable def cutScale {I : Type v} (A : I → Prop) (t : K) (U : I → V2 K) : I → V2 K := by
  classical
  exact fun i => V2.scale (if A i then 1 else t) (U i)

theorem cutScale_preserved {I : Type v} (A : I → Prop) (t : K) (U : I → V2 K)
    (i : I) (hi : A i) : cutScale A t U i = U i := by
  classical
  simp [cutScale,hi,one_scale]

theorem cutScale_zero {I : Type v} (A : I → Prop) (U : I → V2 K)
    (i : I) (hi : ¬ A i) : cutScale A 0 U i = V2.zero := by
  classical
  simp [cutScale,hi,zero_scale]

theorem cutScale_all_nonzero {I : Type v} (A : I → Prop) (t : K) (U : I → V2 K)
    (hU : AllNonzero U) (ht : t ≠ 0) : AllNonzero (cutScale A t U) := by
  classical
  intro i
  unfold cutScale
  apply scale_nonzero _ _ _ (hU i)
  by_cases hi : A i <;> simp [hi,Field.zero_ne_one.symm,ht]

theorem cutScale_span2 {I : Type v} (A : I → Prop) (t : K) (U : I → V2 K)
    (h : ∃ i i', A i ∧ A i' ∧ (U i).det (U i') ≠ 0) : Span2 (cutScale A t U) := by
  obtain ⟨i,i',hi,hi',hdet⟩ := h
  exact ⟨i,i',by rwa [cutScale_preserved A t U i hi,cutScale_preserved A t U i' hi']⟩

theorem cutScale_forced_zero {I : Type v} {J : Type w} (F : I → J → Prop)
    (A : I → Prop) (B : J → Prop) (U : I → V2 K) (V : J → V2 K) (t : K)
    (h : ForcedZero F (factor U V)) :
    ForcedZero F (factor (cutScale A t U) (cutScale B t V)) := by
  classical
  intro i j hij
  have hz : (U i).dot (V j) = 0 := h i j hij
  simp only [factor,cutScale,dot_scale,hz,Semiring.mul_zero]

theorem degeneration_preserves_rank {I : Type v} {J : Type w} (F : I → J → Prop)
    (A : I → Prop) (B : J → Prop) (U : I → V2 K) (V : J → V2 K)
    (hU : AllNonzero U) (hV : AllNonzero V)
    (hpU : ∃ i i', A i ∧ A i' ∧ (U i).det (U i') ≠ 0)
    (hpV : ∃ j j', B j ∧ B j' ∧ (V j).det (V j') ≠ 0)
    (hz : ForcedZero F (factor U V)) :
    ∀ t : K,
      Rank2 (factor (cutScale A t U) (cutScale B t V)) ∧
      ForcedZero F (factor (cutScale A t U) (cutScale B t V)) ∧
      (t ≠ 0 → Active (factor (cutScale A t U) (cutScale B t V))) ∧
      (∀ i j, A i → B j → factor (cutScale A t U) (cutScale B t V) i j = factor U V i j) ∧
      (t = 0 → ∀ i j, ¬ (A i ∧ B j) → factor (cutScale A t U) (cutScale B t V) i j = 0) := by
  classical
  intro t
  have hspU := cutScale_span2 A t U hpU
  have hspV := cutScale_span2 B t V hpV
  refine ⟨(factor_rank2_iff _ _).2 ⟨hspU,hspV⟩, cutScale_forced_zero F A B U V t hz,?_,?_,?_⟩
  · intro ht
    exact (factor_active_iff _ _ hspU hspV).2 ⟨cutScale_all_nonzero A t U hU ht,cutScale_all_nonzero B t V hV ht⟩
  · intro i j hi hj
    simp only [factor,cutScale_preserved A t U i hi,cutScale_preserved B t V j hj]
  · rintro rfl i j h
    by_cases hi : A i
    · have hj : ¬ B j := fun hj => h ⟨hi,hj⟩
      simp only [factor,cutScale_zero B V j hj,dot_comm _ (V2.zero : V2 K),zero_dot]
    · simp only [factor,cutScale_zero A U i hi,zero_dot]


-- Restriction to an arbitrary subset of rows and columns.
def restrictMatrix {I : Type v} {J : Type w} (A : I → Prop) (B : J → Prop)
    (M : I → J → K) : {i // A i} → {j // B j} → K := fun i j => M i.val j.val

def InheritedZeros {I : Type v} {J : Type w} (F : I → J → Prop)
    (A : I → Prop) (B : J → Prop) (M : {i // A i} → {j // B j} → K) : Prop :=
    (∀ i j, FReach F (.inl i.val) (.inr j.val) → M i j = 0) ∧
    (∀ i i', FReach F (.inl i.val) (.inl i'.val) → ∀ j j', minor2 M i i' j j' = 0) ∧
    (∀ j j', FReach F (.inr j.val) (.inr j'.val) → ∀ i i', minor2 M i i' j j' = 0)

-- All restrictions of a fully active matrix satisfy the inherited component equations.
theorem restriction_inherited_zeros {I : Type v} {J : Type w} (F : I → J → Prop)
    (A : I → Prop) (B : J → Prop) (N : I → J → K) (hr : Rank2 N) (ha : Active N)
    (hz : ForcedZero F N) : InheritedZeros F A B (restrictMatrix A B N) := by
  obtain ⟨U,V,hf,hspU,hspV⟩ := rank2_factor_exists N hr
  have hn := (factor_active_iff U V hspU hspV).1 (hf ▸ ha)
  obtain ⟨hm,hrow,hcol⟩ := inherited_component_equations F U V hn.1 hn.2 (hf ▸ hz)
  refine ⟨?_,?_,?_⟩
  · intro i j h
    change N i.val j.val = 0
    rw [← hf]
    exact hm _ _ h
  · intro i i' h j j'
    change minor2 N i.val i'.val j.val j'.val = 0
    rw [← hf]
    exact hrow _ _ h _ _
  · intro j j' h i i'
    change minor2 N i.val i'.val j.val j'.val = 0
    rw [← hf]
    exact hcol _ _ h _ _

-- Construct full nonzero factors extending the given factors on preserved vertices.
theorem extend_factors {I : Type v} {J : Type w} (F : I → J → Prop)
    (A : I → Prop) (B : J → Prop) (u : {i // A i} → V2 K) (v : {j // B j} → V2 K)
    (hu : AllNonzero u) (hv : AllNonzero v) (hsu : Span2 u) (hsv : Span2 v)
    (hz : InheritedZeros F A B (factor u v)) :
    ∃ (U : I → V2 K) (V : J → V2 K),
      AllNonzero U ∧ AllNonzero V ∧
      (∀ i : {i // A i}, U i.val = u i) ∧ (∀ j : {j // B j}, V j.val = v j) ∧
      (∃ i i', A i ∧ A i' ∧ (U i).det (U i') ≠ 0) ∧
      (∃ j j', B j ∧ B j' ∧ (V j).det (V j') ≠ 0) ∧
      ForcedZero F (factor U V) := by
  classical
  let P : Sum I J → Prop := Sum.elim A B
  let l (x : {x // P x}) : Option K := match x with
    | ⟨.inl i,hi⟩ => kernelDirection (u ⟨i,hi⟩)
    | ⟨.inr j,hj⟩ => direction (v ⟨j,hj⟩)
  have he : ∀ a b : {x // P x}, FReach F a.val b.val → l a = l b := by
    rintro ⟨a,ha⟩ ⟨b,hb⟩ h
    cases a with
    | inl i =>
      cases b with
      | inl i' =>
        exact (same_row_label_iff_minors_zero u v hsv ⟨i,ha⟩ ⟨i',hb⟩ (hu _) (hu _)).2
          (hz.2.1 ⟨i,ha⟩ ⟨i',hb⟩ h)
      | inr j =>
        exact (dot_zero_iff_labels _ _ (hu ⟨i,ha⟩) (hv ⟨j,hb⟩)).1 (hz.1 ⟨i,ha⟩ ⟨j,hb⟩ h)
    | inr j =>
      cases b with
      | inl i =>
        exact ((dot_zero_iff_labels _ _ (hu ⟨i,hb⟩) (hv ⟨j,ha⟩)).1
          (hz.1 ⟨i,hb⟩ ⟨j,ha⟩ (FReach.symm h))).symm
      | inr j' =>
        exact (same_col_label_iff_minors_zero u v hsu ⟨j,ha⟩ ⟨j',hb⟩ (hv _) (hv _)).2
          (hz.2.2 ⟨j,ha⟩ ⟨j',hb⟩ h)
  obtain ⟨full,hfull,hconst⟩ := extend_component_labels F P l none he
  let U (i : I) := if hi : A i then u ⟨i,hi⟩ else covRep (full (.inl i))
  let V (j : J) := if hj : B j then v ⟨j,hj⟩ else rep (full (.inr j))
  have hU : AllNonzero U := by
    intro i
    unfold U
    split
    · exact hu _
    · have h := cov_scale_nonzero 1 (full (.inl i)) (Field.zero_ne_one.symm : (1 : K) ≠ 0)
      rw [one_scale] at h; exact h
  have hV : AllNonzero V := by
    intro j
    unfold V
    split
    · exact hv _
    · exact rep_nonzero _
  have hrestU : ∀ i : {i // A i}, U i.val = u i := by
    intro i; simp [U,i.property]
  have hrestV : ∀ j : {j // B j}, V j.val = v j := by
    intro j; simp [V,j.property]
  have hlU : ∀ i, kernelDirection (U i) = full (.inl i) := by
    intro i
    by_cases hi : A i
    · rw [hrestU ⟨i,hi⟩]; exact (hfull ⟨.inl i,hi⟩).symm
    · simp only [U,hi]
      have h := kernelDirection_scale 1 (full (.inl i)) (Field.zero_ne_one.symm : (1 : K) ≠ 0)
      rw [one_scale] at h; exact h
  have hlV : ∀ j, direction (V j) = full (.inr j) := by
    intro j
    by_cases hj : B j
    · rw [hrestV ⟨j,hj⟩]; exact (hfull ⟨.inr j,hj⟩).symm
    · simp only [V,hj]
      have h := direction_scale_rep 1 (full (.inr j)) (Field.zero_ne_one.symm : (1 : K) ≠ 0)
      rw [one_scale] at h; exact h
  obtain ⟨i,i',hdi⟩ := hsu
  obtain ⟨j,j',hdj⟩ := hsv
  refine ⟨U,V,hU,hV,hrestU,hrestV,⟨i.val,i'.val,i.property,i'.property,?_⟩,
    ⟨j.val,j'.val,j.property,j'.property,?_⟩,?_⟩
  · rwa [hrestU i,hrestU i']
  · rwa [hrestV j,hrestV j']
  · apply (forced_zero_iff_labels F U V hU hV).2
    intro i j h
    rw [hlU i,hlV j]
    exact hconst _ _ (FReach.edge i j h)

-- Exact extension criterion, stated entirely in literal matrix entries and minors.
theorem active_extension_iff {I : Type v} {J : Type w} (F : I → J → Prop)
    (A : I → Prop) (B : J → Prop) (M : {i // A i} → {j // B j} → K)
    (hr : Rank2 M) (ha : Active M) : InheritedZeros F A B M ↔
    ∃ N : I → J → K, Rank2 N ∧ Active N ∧ ForcedZero F N ∧ restrictMatrix A B N = M := by
  constructor
  · intro hz
    obtain ⟨u,v,hf,hspu,hspv⟩ := rank2_factor_exists M hr
    obtain ⟨hu,hv⟩ := (factor_active_iff u v hspu hspv).1 (hf ▸ ha)
    obtain ⟨U,V,hU,hV,hrestU,hrestV,hpu,hpv,hZ⟩ := extend_factors F A B u v hu hv hspu hspv (hf ▸ hz)
    obtain ⟨i,i',_,_,hdi⟩ := hpu
    obtain ⟨j,j',_,_,hdj⟩ := hpv
    have hsU : Span2 U := ⟨i,i',hdi⟩
    have hsV : Span2 V := ⟨j,j',hdj⟩
    refine ⟨factor U V,(factor_rank2_iff _ _).2 ⟨hsU,hsV⟩,(factor_active_iff _ _ hsU hsV).2 ⟨hU,hV⟩,hZ,?_⟩
    rw [← hf]
    funext a b
    simp only [restrictMatrix,factor,hrestU a,hrestV b]
  · rintro ⟨N,hN,hNa,hNz,hNM⟩
    rw [← hNM]
    exact restriction_inherited_zeros F A B N hN hNa hNz

-- The actual matrix-extension theorem includes a single family valid at every parameter,
-- not merely a formal closure condition or a finite-field numerical check.
theorem inherited_zeros_deformation {I : Type v} {J : Type w} (F : I → J → Prop)
    (A : I → Prop) (B : J → Prop) (M : {i // A i} → {j // B j} → K)
    (hr : Rank2 M) (ha : Active M) (hz : InheritedZeros F A B M) :
    ∃ (U : I → V2 K) (V : J → V2 K), ∀ t : K,
      Rank2 (factor (cutScale A t U) (cutScale B t V)) ∧
      ForcedZero F (factor (cutScale A t U) (cutScale B t V)) ∧
      (t ≠ 0 → Active (factor (cutScale A t U) (cutScale B t V))) ∧
      restrictMatrix A B (factor (cutScale A t U) (cutScale B t V)) = M ∧
      (t = 0 → ∀ i j, ¬ (A i ∧ B j) → factor (cutScale A t U) (cutScale B t V) i j = 0) := by
  obtain ⟨u,v,hf,hspu,hspv⟩ := rank2_factor_exists M hr
  obtain ⟨hu,hv⟩ := (factor_active_iff u v hspu hspv).1 (hf ▸ ha)
  obtain ⟨U,V,hU,hV,hrestU,hrestV,hpu,hpv,hZ⟩ := extend_factors F A B u v hu hv hspu hspv (hf ▸ hz)
  refine ⟨U,V,?_⟩
  intro t
  obtain ⟨h1,h2,h3,h4,h5⟩ := degeneration_preserves_rank F A B U V hU hV hpu hpv hZ t
  refine ⟨h1,h2,h3,?_,h5⟩
  funext i j
  change factor (cutScale A t U) (cutScale B t V) i.val j.val = M i j
  rw [h4 _ _ i.property j.property, ← hf]
  simp only [factor,hrestU i,hrestV j]

#print axioms projective_decomp
#print axioms projective_unique
#print axioms det_zero_iff_direction
#print axioms dot_zero_iff_labels
#print axioms kernelDirection_det_iff
#print axioms factor_minor2
#print axioms factor_minor3_zero
#print axioms factor_rank2_iff
#print axioms factor_active_iff
#print axioms forced_zero_iff_labels
#print axioms normalized_factor
#print axioms normalized_factor_exists_unique
#print axioms row_projective_decomp
#print axioms row_projective_unique
#print axioms fixed_pivot_parameter_bijection
#print axioms same_row_label_iff_minors_zero
#print axioms same_col_label_iff_minors_zero
#print axioms rank2_factor_exists
#print axioms component_label_bijection
#print axioms inherited_component_equations
#print axioms extend_component_labels
#print axioms degeneration_preserves_rank
#print axioms restriction_inherited_zeros
#print axioms extend_factors
#print axioms active_extension_iff
#print axioms inherited_zeros_deformation

end RankTwo68
