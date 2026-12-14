import Std

/-! Independent formal bridge from literal rank-two minors to exact-support
colorings by the projective line, over any field in core Lean's Field class.
No finite-field cardinality or polynomial counting result is assumed here. -/
namespace RankTwoSupport59
open Lean.Grind
variable {K : Type} [Field K]
abbrev V2 (K : Type) := K × K

def dot (u v : V2 K) : K := u.1*v.1 + u.2*v.2
def det (u v : V2 K) : K := u.1*v.2 - u.2*v.1
def nz (u : V2 K) : Prop := u.1 ≠ 0 ∨ u.2 ≠ 0

theorem cancel_nonzero (a b : K) (ha : a ≠ 0) (h : a*b = 0) : b = 0 := by
  have h1 := Field.mul_inv_cancel ha
  grind

theorem det_nonzero_nz (u v : V2 K) (h : det u v ≠ 0) : nz u ∧ nz v := by
  unfold nz det at *
  grind

theorem prod_nonzero (a b : K) (ha : a ≠ 0) (hb : b ≠ 0) : a*b ≠ 0 := by
  intro h
  exact hb (cancel_nonzero a b ha h)

noncomputable def dir (v : V2 K) : Option K := by
  classical
  exact if v.1 = 0 then none else some (v.2/v.1)

theorem direction_det (u v : V2 K) (hu : nz u) (hv : nz v) :
    dir u = dir v ↔ det u v = 0 := by
  classical
  unfold dir det nz at *
  by_cases h1 : u.1 = 0
  · by_cases h2 : v.1 = 0
    · simp [h1,h2]
      grind
    · have h3 : u.2 ≠ 0 := by grind
      have hp := prod_nonzero u.2 v.1 h3 h2
      simp [h1,h2]
      grind
  · by_cases h2 : v.1 = 0
    · have h3 : v.2 ≠ 0 := by grind
      have hp := prod_nonzero u.1 v.2 h1 h3
      simp [h1,h2]
      grind
    · simp [h1,h2]
      have hi := Field.mul_inv_cancel h1
      have hj := Field.mul_inv_cancel h2
      rw [Field.div_eq_mul_inv, Field.div_eq_mul_inv]
      grind

def kernelVector (u : V2 K) : V2 K := (-u.2,u.1)

theorem kernel_nonzero (u : V2 K) (hu : nz u) : nz (kernelVector u) := by
  unfold nz kernelVector at *
  grind

theorem kernel_det (u v : V2 K) : det (kernelVector u) (kernelVector v) = det u v := by
  unfold det kernelVector
  grind

noncomputable def rowColor (u : V2 K) : Option K := dir (kernelVector u)

theorem zero_iff_color (u v : V2 K) (hu : nz u) (hv : nz v) :
    dot u v = 0 ↔ rowColor u = dir v := by
  have h := direction_det (kernelVector u) v (kernel_nonzero u hu) hv
  unfold rowColor
  rw [h]
  unfold dot det kernelVector
  grind

theorem rowcolor_eq_iff_det (u v : V2 K) (hu : nz u) (hv : nz v) :
    rowColor u = rowColor v ↔ det u v = 0 := by
  unfold rowColor
  rw [direction_det _ _ (kernel_nonzero _ hu) (kernel_nonzero _ hv), kernel_det]

-- Every projective label has an explicit nonzero vector/covector representative.
def colRep : Option K → V2 K
  | none => (0,1)
  | some z => (1,z)

def rowRep : Option K → V2 K
  | none => (1,0)
  | some z => (z,-1)

theorem colRep_nz (d : Option K) : nz (colRep d) := by
  have h : (0 : K) ≠ 1 := Field.zero_ne_one
  cases d <;> unfold colRep nz <;> grind

theorem rowRep_nz (d : Option K) : nz (rowRep d) := by
  have h : (0 : K) ≠ 1 := Field.zero_ne_one
  cases d <;> unfold rowRep nz <;> grind

theorem colRep_dir (d : Option K) : dir (colRep d) = d := by
  classical
  have h : (0 : K) ≠ 1 := Field.zero_ne_one
  cases d with
  | none => simp [colRep,dir]
  | some z =>
    have h1 : (1 : K) ≠ 0 := Ne.symm h
    have hi := Field.mul_inv_cancel h1
    simp [colRep,dir,h1,Field.div_eq_mul_inv]
    grind

theorem rowRep_color (d : Option K) : rowColor (rowRep d) = d := by
  classical
  have h : (0 : K) ≠ 1 := Field.zero_ne_one
  cases d with
  | none => simp [rowRep,rowColor,kernelVector,dir]; grind
  | some z =>
    have h1 : (1 : K) ≠ 0 := Ne.symm h
    have hi := Field.mul_inv_cancel h1
    have e : -(-1 : K) = 1 := by grind
    simp [rowRep,rowColor,kernelVector,dir,e,h1,Field.div_eq_mul_inv]
    grind

variable {R C : Type}

def minor2 (M : R → C → K) (i i' : R) (j j' : C) : K :=
  M i j * M i' j' - M i j' * M i' j

def minor3 (M : R → C → K) (i i' i'' : R) (j j' j'' : C) : K :=
  M i j * (M i' j' * M i'' j'' - M i' j'' * M i'' j') -
  M i j' * (M i' j * M i'' j'' - M i' j'' * M i'' j) +
  M i j'' * (M i' j * M i'' j' - M i' j' * M i'' j)

/-- The usual determinantal definition of rank exactly two. Repeated indices
are harmless: those minors vanish identically. -/
def RankTwo (M : R → C → K) : Prop :=
  (∃ i i' j j', minor2 M i i' j j' ≠ 0) ∧
  ∀ i i' i'' j j' j'', minor3 M i i' i'' j j' j'' = 0

def Factors (M : R → C → K) (U : R → V2 K) (V : C → V2 K) : Prop :=
  (∀ i j, M i j = dot (U i) (V j)) ∧
  (∃ i i', det (U i) (U i') ≠ 0) ∧
  (∃ j j', det (V j) (V j') ≠ 0)

theorem dot_minor2 (u u' v v' : V2 K) :
    dot u v * dot u' v' - dot u v' * dot u' v = det u u' * det v v' := by
  unfold dot det
  grind

theorem dot_minor3 (u u' u'' v v' v'' : V2 K) :
    dot u v * (dot u' v' * dot u'' v'' - dot u' v'' * dot u'' v') -
    dot u v' * (dot u' v * dot u'' v'' - dot u' v'' * dot u'' v) +
    dot u v'' * (dot u' v * dot u'' v' - dot u' v' * dot u'' v) = 0 := by
  unfold dot
  grind

theorem factors_rankTwo (M : R → C → K) (U : R → V2 K) (V : C → V2 K)
    (h : Factors M U V) : RankTwo M := by
  obtain ⟨hm, ⟨i,i',hi⟩, ⟨j,j',hj⟩⟩ := h
  constructor
  · refine ⟨i,i',j,j',?_⟩
    unfold minor2
    rw [hm,hm,hm,hm,dot_minor2]
    exact prod_nonzero _ _ hi hj
  · intro a b c d e f
    unfold minor3
    simp only [hm]
    exact dot_minor3 _ _ _ _ _ _

-- Coordinates for a pivot formed by two columns and two rows.
def canonicalU (M : R → C → K) (j j' : C) (i : R) : V2 K := (M i j, M i j')
def canonicalV (M : R → C → K) (i i' : R) (j j' : C) (k : C) : V2 K :=
  let D := minor2 M i i' j j'
  (D⁻¹*(M i' j' * M i k - M i j' * M i' k),
   D⁻¹*(M i j * M i' k - M i' j * M i k))

theorem canonicalV_first (M : R → C → K) (i i' : R) (j j' : C)
    (h : minor2 M i i' j j' ≠ 0) : canonicalV M i i' j j' j = (1,0) := by
  have hi := Field.mul_inv_cancel h
  unfold canonicalV minor2 at *
  apply Prod.ext <;> dsimp <;> grind

theorem canonicalV_second (M : R → C → K) (i i' : R) (j j' : C)
    (h : minor2 M i i' j j' ≠ 0) : canonicalV M i i' j j' j' = (0,1) := by
  have hi := Field.mul_inv_cancel h
  unfold canonicalV minor2 at *
  apply Prod.ext <;> dsimp <;> grind

theorem canonical_factor_entry (M : R → C → K) (i i' k : R) (j j' l : C)
    (h : minor2 M i i' j j' ≠ 0) (h3 : minor3 M i i' k j j' l = 0) :
    M k l = dot (canonicalU M j j' k) (canonicalV M i i' j j' l) := by
  have hi := Field.mul_inv_cancel h
  unfold canonicalU canonicalV dot minor2 minor3 at *
  dsimp
  grind

theorem rankTwo_factors (M : R → C → K) (h : RankTwo M) :
    ∃ U V, Factors M U V := by
  obtain ⟨⟨i,i',j,j',hd⟩,h3⟩ := h
  refine ⟨canonicalU M j j',canonicalV M i i' j j', ?_, ?_, ?_⟩
  · intro k l
    exact canonical_factor_entry M i i' k j j' l hd (h3 i i' k j j' l)
  · exact ⟨i,i',hd⟩
  · refine ⟨j,j',?_⟩
    rw [canonicalV_first M i i' j j' hd, canonicalV_second M i i' j j' hd]
    unfold det
    have h1 : (0 : K) ≠ 1 := Field.zero_ne_one
    dsimp
    grind

-- A vector annihilating two independent vectors must be zero.
theorem annihilator (u v w : V2 K) (h : det v w ≠ 0)
    (hv : dot u v = 0) (hw : dot u w = 0) : ¬ nz u := by
  have hi := Field.mul_inv_cancel h
  unfold det dot nz at *
  grind

theorem dot_comm (u v : V2 K) : dot u v = dot v u := by
  unfold dot
  grind

def Active (M : R → C → K) : Prop :=
  (∀ i, ∃ j, M i j ≠ 0) ∧ (∀ j, ∃ i, M i j ≠ 0)

theorem factors_active_iff (M : R → C → K) (U : R → V2 K) (V : C → V2 K)
    (h : Factors M U V) : Active M ↔ (∀ i, nz (U i)) ∧ (∀ j, nz (V j)) := by
  classical
  obtain ⟨hm, ⟨i,i',hi⟩, ⟨j,j',hj⟩⟩ := h
  constructor
  · rintro ⟨hr,hc⟩
    constructor
    · intro k
      obtain ⟨l,hl⟩ := hr k
      rw [hm] at hl
      unfold dot nz at *
      grind
    · intro l
      obtain ⟨k,hk⟩ := hc l
      rw [hm] at hk
      unfold dot nz at *
      grind
  · rintro ⟨hr,hc⟩
    constructor
    · intro k
      by_cases h1 : dot (U k) (V j) = 0
      · have h2 : dot (U k) (V j') ≠ 0 := by
          intro h2
          exact annihilator _ _ _ hj h1 h2 (hr k)
        exact ⟨j',by rw [hm]; exact h2⟩
      · exact ⟨j,by rw [hm]; exact h1⟩
    · intro l
      by_cases h1 : dot (V l) (U i) = 0
      · have h2 : dot (V l) (U i') ≠ 0 := by
          intro h2
          exact annihilator _ _ _ hi h1 h2 (hc l)
        exact ⟨i',by rw [hm,dot_comm]; exact h2⟩
      · exact ⟨i,by rw [hm,dot_comm]; exact h1⟩

def ColorRealization (Z : R → C → Prop) : Prop :=
  ∃ (A : R → Option K) (B : C → Option K),
    (∀ i j, Z i j ↔ A i = B j) ∧
    (∃ i i', A i ≠ A i') ∧ (∃ j j', B j ≠ B j')

/-- Exact support of an active rank-two matrix is equivalent to equality of
projective colors across the two vertex classes, with neither monochromatic.
This covers all characteristics, including characteristic two. -/
theorem exact_support_iff (Z : R → C → Prop) :
    (∃ M : R → C → K, RankTwo M ∧ Active M ∧ ∀ i j, M i j = 0 ↔ Z i j) ↔
    ColorRealization (K:=K) Z := by
  constructor
  · rintro ⟨M,hr,ha,hz⟩
    obtain ⟨U,V,hf⟩ := rankTwo_factors M hr
    obtain ⟨hu,hv⟩ := (factors_active_iff M U V hf).mp ha
    obtain ⟨hm,⟨i,i',hi⟩,⟨j,j',hj⟩⟩ := hf
    refine ⟨fun k => rowColor (U k),fun l => dir (V l),?_,?_,?_⟩
    · intro k l
      rw [← hz,hm,zero_iff_color _ _ (hu k) (hv l)]
    · exact ⟨i,i',fun e => hi ((rowcolor_eq_iff_det _ _ (hu i) (hu i')).mp e)⟩
    · exact ⟨j,j',fun e => hj ((direction_det _ _ (hv j) (hv j')).mp e)⟩
  · rintro ⟨A,B,hz,⟨i,i',hi⟩,⟨j,j',hj⟩⟩
    let U : R → V2 K := fun k => rowRep (A k)
    let V : C → V2 K := fun l => colRep (B l)
    let M : R → C → K := fun k l => dot (U k) (V l)
    have hu : ∀ k, nz (U k) := fun k => rowRep_nz _
    have hv : ∀ l, nz (V l) := fun l => colRep_nz _
    have hf : Factors M U V := by
      refine ⟨fun _ _ => rfl,⟨i,i',?_⟩,⟨j,j',?_⟩⟩
      · intro h
        apply hi
        have e := (rowcolor_eq_iff_det _ _ (hu i) (hu i')).mpr h
        simpa [U,rowRep_color] using e
      · intro h
        apply hj
        have e := (direction_det _ _ (hv j) (hv j')).mpr h
        simpa [V,colRep_dir] using e
    refine ⟨M,factors_rankTwo M U V hf,(factors_active_iff M U V hf).mpr ⟨hu,hv⟩,?_⟩
    intro k l
    unfold M
    rw [zero_iff_color _ _ (hu k) (hv l)]
    simp [U,V,rowRep_color,colRep_dir,hz]

-- Every three alternating forbidden edges close their rectangle.
omit [Field K] in
theorem forbidden_rectangle (Z : R → C → Prop) (h : ColorRealization (K:=K) Z)
    (i i' : R) (j j' : C) (h1 : Z i j) (h2 : Z i' j) (h3 : Z i' j') : Z i j' := by
  obtain ⟨A,B,hz,_,_⟩ := h
  exact (hz _ _).mpr ((hz _ _).mp h1 |>.trans (((hz _ _).mp h2).symm.trans ((hz _ _).mp h3)))


-- A direction class has exactly the nonzero scalar multiples of one
-- representative, with a unique multiplier. This is the q-1 lift factor.
def scale (s : K) (u : V2 K) : V2 K := (s*u.1,s*u.2)

theorem scale_nz (s : K) (u : V2 K) (hs : s ≠ 0) (hu : nz u) : nz (scale s u) := by
  unfold nz scale at *
  rcases hu with h | h
  · exact Or.inl (prod_nonzero _ _ hs h)
  · exact Or.inr (prod_nonzero _ _ hs h)

theorem scale_dir (s : K) (u : V2 K) (hs : s ≠ 0) (hu : nz u) :
    dir (scale s u) = dir u := by
  apply (direction_det _ _ (scale_nz _ _ hs hu) hu).mpr
  unfold det scale
  grind

theorem scale_unique (s t : K) (u : V2 K) (hu : nz u)
    (h : scale s u = scale t u) : s = t := by
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  unfold scale at h1 h2
  dsimp at h1 h2
  rcases hu with hu | hu
  · have hi := Field.mul_inv_cancel hu
    grind
  · have hi := Field.mul_inv_cancel hu
    grind

theorem col_lift_unique (v : V2 K) (hv : nz v) :
    ∃ s : K, s ≠ 0 ∧ scale s (colRep (dir v)) = v ∧
      ∀ t : K, scale t (colRep (dir v)) = v → t = s := by
  classical
  by_cases h : v.1 = 0
  · have h2 : v.2 ≠ 0 := by unfold nz at hv; grind
    have he : scale v.2 (colRep (dir v)) = v := by
      simp [dir,h,colRep,scale]
      apply Prod.ext <;> dsimp <;> grind
    exact ⟨v.2,h2,he,fun t ht => scale_unique _ _ _ (colRep_nz _) (ht.trans he.symm)⟩
  · have hi := Field.mul_inv_cancel h
    have he : scale v.1 (colRep (dir v)) = v := by
      simp [dir,h,colRep,scale,Field.div_eq_mul_inv]
      apply Prod.ext <;> dsimp <;> grind
    exact ⟨v.1,h,he,fun t ht => scale_unique _ _ _ (colRep_nz _) (ht.trans he.symm)⟩

theorem row_lift_unique (u : V2 K) (hu : nz u) :
    ∃ s : K, s ≠ 0 ∧ scale s (rowRep (rowColor u)) = u ∧
      ∀ t : K, scale t (rowRep (rowColor u)) = u → t = s := by
  obtain ⟨s,hs,he,_⟩ := col_lift_unique (kernelVector u) (kernel_nonzero _ hu)
  have he' : kernelVector (rowRep (rowColor u)) = colRep (rowColor u) := by
    have e : -(-1 : K) = 1 := by grind
    cases rowColor u <;> unfold kernelVector rowRep colRep <;> apply Prod.ext <;> dsimp <;> grind
  have he'' : kernelVector (scale s (rowRep (rowColor u))) = kernelVector u := by
    have hsc : kernelVector (scale s (rowRep (rowColor u))) = scale s (kernelVector (rowRep (rowColor u))) := by
      unfold kernelVector scale
      apply Prod.ext <;> dsimp <;> grind
    rw [hsc,he']
    exact he
  have hh : scale s (rowRep (rowColor u)) = u := by
    have h1 := congrArg Prod.fst he''
    have h2 := congrArg Prod.snd he''
    unfold kernelVector at h1 h2
    dsimp at h1 h2
    apply Prod.ext <;> grind
  exact ⟨s,hs,hh,fun t ht => scale_unique _ _ _ (rowRep_nz _) (ht.trans hh.symm)⟩

theorem scale_rowColor (s : K) (u : V2 K) (hs : s ≠ 0) (hu : nz u) :
    rowColor (scale s u) = rowColor u := by
  apply (rowcolor_eq_iff_det _ _ (scale_nz _ _ hs hu) hu).mpr
  unfold det scale
  grind

-- A second factorization is determined precisely by the two column
-- coordinates at any fixed nonzero minor. This checks the GL_2 fiber.
def combine (P Q a : V2 K) : V2 K := (P.1*a.1+Q.1*a.2,P.2*a.1+Q.2*a.2)
def dual (P Q w : V2 K) : V2 K :=
  ((det P Q)⁻¹*(w.1*Q.2-w.2*P.2),
   (det P Q)⁻¹*(P.1*w.2-Q.1*w.1))

theorem dual_dot_first (P Q w : V2 K) (h : det P Q ≠ 0) : dot (dual P Q w) P = w.1 := by
  have hi := Field.mul_inv_cancel h
  unfold dot dual det at *
  dsimp
  grind

theorem dual_dot_second (P Q w : V2 K) (h : det P Q ≠ 0) : dot (dual P Q w) Q = w.2 := by
  have hi := Field.mul_inv_cancel h
  unfold dot dual det at *
  dsimp
  grind

theorem dot_combine (u P Q a : V2 K) :
    dot u (combine P Q a) = dot u P * a.1 + dot u Q * a.2 := by
  unfold dot combine
  dsimp
  grind

theorem dual_dot_combine (P Q w a : V2 K) (h : det P Q ≠ 0) :
    dot (dual P Q w) (combine P Q a) = dot w a := by
  rw [dot_combine,dual_dot_first _ _ _ h,dual_dot_second _ _ _ h]
  rfl

theorem combine_first (P Q : V2 K) : combine P Q (1,0) = P := by
  unfold combine
  apply Prod.ext <;> dsimp <;> grind

theorem combine_second (P Q : V2 K) : combine P Q (0,1) = Q := by
  unfold combine
  apply Prod.ext <;> dsimp <;> grind

theorem independent_coordinates (u u' P Q : V2 K) (h : det P Q ≠ 0)
    (h1 : dot u P = dot u' P) (h2 : dot u Q = dot u' Q) : u = u' := by
  have hi := Field.mul_inv_cancel h
  unfold dot det at *
  apply Prod.ext <;> grind

theorem pivot_factors_unique (M : R → C → K) (i i' : R) (j j' : C)
    (h : minor2 M i i' j j' ≠ 0) (U U' : R → V2 K) (V V' : C → V2 K)
    (hf : Factors M U V) (hf' : Factors M U' V')
    (h1 : V j = V' j) (h2 : V j' = V' j') : U = U' ∧ V = V' := by
  have hm := hf.1
  have hm' := hf'.1
  have hdet : minor2 M i i' j j' = det (U i) (U i') * det (V j) (V j') := by
    unfold minor2
    simp only [hm,dot_minor2]
  have hV : det (V j) (V j') ≠ 0 := by
    intro hV
    apply h
    rw [hdet,hV]
    grind
  have hU : det (U i) (U i') ≠ 0 := by
    intro hU
    apply h
    rw [hdet,hU]
    grind
  have hu : U = U' := by
    funext k
    apply independent_coordinates (U k) (U' k) (V j) (V j') hV
    · rw [← hm,h1,← hm']
    · rw [← hm,h2,← hm']
  refine ⟨hu,?_⟩
  funext l
  apply independent_coordinates (V l) (V' l) (U i) (U i') hU
  · rw [dot_comm (V l),dot_comm (V' l),← hm,hu,← hm']
  · rw [dot_comm (V l),dot_comm (V' l),← hm,hu,← hm']

theorem pivot_columns_independent (M : R → C → K) (i i' : R) (j j' : C)
    (h : minor2 M i i' j j' ≠ 0) (U : R → V2 K) (V : C → V2 K)
    (hf : Factors M U V) : det (V j) (V j') ≠ 0 := by
  intro hV
  apply h
  unfold minor2
  simp only [hf.1,dot_minor2,hV]
  grind

/-- The factorization set is in bijection with ordered independent pairs
(P,Q) in K^2: evaluate the two column coordinates at a fixed pivot. -/
theorem factorization_parameterization (M : R → C → K) (h : RankTwo M)
    (i i' : R) (j j' : C) (hp : minor2 M i i' j j' ≠ 0)
    (P Q : V2 K) (hPQ : det P Q ≠ 0) :
    ∃ (U : R → V2 K) (V : C → V2 K), Factors M U V ∧ V j = P ∧ V j' = Q ∧
      ∀ (U' : R → V2 K) (V' : C → V2 K), Factors M U' V' →
        V' j = P → V' j' = Q → U' = U ∧ V' = V := by
  let U := fun k => dual P Q (canonicalU M j j' k)
  let V := fun l => combine P Q (canonicalV M i i' j j' l)
  have h1 : V j = P := by
    unfold V
    rw [canonicalV_first _ _ _ _ _ hp,combine_first]
  have h2 : V j' = Q := by
    unfold V
    rw [canonicalV_second _ _ _ _ _ hp,combine_second]
  have hm : ∀ k l, M k l = dot (U k) (V l) := by
    intro k l
    unfold U V
    rw [dual_dot_combine _ _ _ _ hPQ]
    exact canonical_factor_entry M i i' k j j' l hp (h.2 i i' k j j' l)
  have hU : det (U i) (U i') ≠ 0 := by
    intro hU
    apply hp
    unfold minor2
    simp only [hm,dot_minor2,hU]
    grind
  have hV : det (V j) (V j') ≠ 0 := by rw [h1,h2]; exact hPQ
  have hf : Factors M U V := ⟨hm,⟨i,i',hU⟩,⟨j,j',hV⟩⟩
  refine ⟨U,V,hf,h1,h2,?_⟩
  intro U' V' hf' h1' h2'
  exact pivot_factors_unique _ _ _ _ _ hp _ _ _ _ hf' hf (h1'.trans h1.symm) (h2'.trans h2.symm)

#print axioms direction_det
#print axioms zero_iff_color
#print axioms colRep_dir
#print axioms rowRep_color
#print axioms factors_rankTwo
#print axioms rankTwo_factors
#print axioms factors_active_iff
#print axioms exact_support_iff
#print axioms forbidden_rectangle
#print axioms col_lift_unique
#print axioms row_lift_unique
#print axioms scale_dir
#print axioms scale_rowColor
#print axioms pivot_columns_independent
#print axioms factorization_parameterization
end RankTwoSupport59
