import Std

/-! Rational finite-dimensional core for the sharp pure-direction support bound.
The real-analytic PSD-ray lemma and the passage to real matrices are in the manuscript.
The algebraic elimination below is uniform in the number of variables and terms;
there is no finite enumeration or nonstandard axiom. -/
namespace DirectionalHessianAgent36

abbrev Vec (n : Nat) := Fin n → Rat

def dot : {n : Nat} → Vec n → Vec n → Rat
  | 0, _, _ => 0
  | n+1, x, y => x 0 * y 0 + dot (fun i : Fin n => x i.succ) (fun i => y i.succ)

def consVec {n : Nat} (a : Rat) (v : Vec n) : Vec (n+1) := Fin.cases a v

@[simp] theorem consVec_zero {n} (a : Rat) (v : Vec n) : consVec a v 0 = a := rfl
@[simp] theorem consVec_succ {n} (a : Rat) (v : Vec n) (i : Fin n) : consVec a v i.succ = v i := rfl

theorem dot_cons {n} (a : Vec (n+1)) (b : Rat) (v : Vec n) :
    dot a (consVec b v) = a 0*b + dot (fun i => a i.succ) v := by
  simp [dot]

theorem dot_zero_right {n} (a : Vec n) : dot a (fun _ => 0) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [dot, Rat.mul_zero, ih, Rat.zero_add]

theorem dot_sub_left {n} (x y v : Vec n) (c : Rat) :
    dot (fun i => x i - c*y i) v = dot x v - c*dot y v := by
  induction n with
  | zero => simp [dot, Rat.mul_zero, Rat.sub_self]
  | succ n ih =>
    simp only [dot, ih]
    grind

/-- Homogeneous rational equations in fewer rows than columns have a nonzero
solution. The proof explicitly removes a pivot row and column. -/
theorem fewer_rows_null {n : Nat} (rows : List (Vec n)) (h : rows.length < n) :
    ∃ v : Vec n, (∃ i, v i ≠ 0) ∧ ∀ a ∈ rows, dot a v = 0 := by
  classical
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases hz : ∀ a ∈ rows, a 0 = 0
    · refine ⟨consVec 1 (fun _ => 0), ⟨0, by rw [consVec_zero]; decide⟩, ?_⟩
      intro a ha
      rw [dot_cons, hz a ha, dot_zero_right]
      simp [Rat.zero_add]
    · have hpEx : ∃ p ∈ rows, p 0 ≠ 0 := by
        by_cases he : ∃ p ∈ rows, p 0 ≠ 0
        · exact he
        · exfalso
          apply hz
          intro a ha
          by_cases h0 : a 0 = 0
          · exact h0
          · exact False.elim (he ⟨a,ha,h0⟩)
      obtain ⟨p, hp, hp0⟩ := hpEx
      obtain ⟨l,r,hr⟩ := List.mem_iff_append.mp hp
      let rem := l ++ r
      let reduce : Vec (n+1) → Vec n := fun a i => a i.succ - (a 0 / p 0) * p i.succ
      have hm : (rem.map reduce).length < n := by
        simp [rem, hr] at h ⊢
        omega
      obtain ⟨v,hv,hvrows⟩ := ih (rem.map reduce) hm
      let pv := dot (fun i => p i.succ) v
      let b := -pv / p 0
      have hpv : p 0*b + pv = 0 := by
        unfold b
        rw [Rat.mul_comm (p 0), Rat.div_mul_cancel hp0]
        grind
      refine ⟨consVec b v, ?_, ?_⟩
      · obtain ⟨i,hi⟩ := hv
        exact ⟨i.succ, by simpa using hi⟩
      · intro a ha
        rw [dot_cons]
        have ham : a ∈ rem ∨ a = p := by
          rw [hr] at ha
          simp [rem] at ha ⊢
          rcases ha with hl | hp | hrr
          · exact Or.inl (Or.inl hl)
          · exact Or.inr hp
          · exact Or.inl (Or.inr hrr)
        rcases ham with ha | rfl
        · have hzred := hvrows (reduce a) (List.mem_map.mpr ⟨a,ha,rfl⟩)
          change dot (fun i => a i.succ - (a 0 / p 0) * p i.succ) v = 0 at hzred
          rw [dot_sub_left] at hzred
          change dot (fun i => a i.succ) v - (a 0 / p 0)*pv = 0 at hzred
          have he : a 0*b = -(a 0 / p 0)*pv := by
            unfold b
            rw [Rat.div_def, Rat.div_def]
            grind
          grind
        · exact hpv

/-- The monomial Hessian's diagonal correction is nonnegative.  Coefficients
`c i` below represent `2/a_i`; the gradient row is `g`. -/
def diagPenalty : {n : Nat} → Vec n → Vec n → Vec n → Rat
  | 0, _, _, _ => 0
  | n+1, c, g, v => c 0 * (g 0 * v 0) * (g 0 * v 0) +
      diagPenalty (fun i : Fin n => c i.succ) (fun i => g i.succ) (fun i => v i.succ)

theorem diagPenalty_nonneg {n} (c g v : Vec n) (hc : ∀ i, 0 ≤ c i) :
    0 ≤ diagPenalty c g v := by
  induction n with
  | zero => exact Rat.le_refl
  | succ n ih =>
    simp only [diagPenalty]
    have ht := ih (fun i => c i.succ) (fun i => g i.succ) (fun i => v i.succ) (fun i => hc i.succ)
    have hs : 0 ≤ (g 0 * v 0)*(g 0 * v 0) := by
      let x := g 0 * v 0
      change 0 ≤ x*x
      by_cases hx : 0 ≤ x
      · exact Rat.mul_nonneg hx hx
      · have hy : 0 ≤ -x := by grind
        have hp := Rat.mul_nonneg hy hy
        grind
    have hh := Rat.mul_nonneg (hc 0) hs
    rw [← Rat.mul_assoc] at hh
    grind

def hessTerm {n} (c g v : Vec n) : Rat := 4 * (dot g v) * (dot g v) - diagPenalty c g v

def weightedHess {n} (c : Vec n) (rows : List (Rat × Vec n)) (v : Vec n) : Rat :=
  (rows.map (fun p => p.1 * hessTerm c p.2 v)).sum

theorem weightedHess_nonpos {n} (c v : Vec n) (rows : List (Rat × Vec n))
    (hc : ∀ i, 0 ≤ c i) (hw : ∀ p ∈ rows, 0 ≤ p.1)
    (ho : ∀ p ∈ rows, dot p.2 v = 0) : weightedHess c rows v ≤ 0 := by
  induction rows with
  | nil => exact Rat.le_refl
  | cons p ps ih =>
    have hpw := hw p (by simp)
    have hpo := ho p (by simp)
    have hps := ih (fun q hq => hw q (by simp [hq])) (fun q hq => ho q (by simp [hq]))
    have hd := diagPenalty_nonneg c p.2 v hc
    change p.1 * hessTerm c p.2 v + weightedHess c ps v ≤ 0
    have he : hessTerm c p.2 v = -diagPenalty c p.2 v := by
      simp [hessTerm, hpo, Rat.mul_zero, Rat.sub_eq_add_neg, Rat.zero_add]
    rw [he]
    have hm : p.1 * -diagPenalty c p.2 v ≤ 0 := by
      have hh := Rat.mul_nonneg hpw hd
      grind
    grind

/-- Sharp rank obstruction, for arbitrary n, arbitrary positive weights and
arbitrary gradient rows.  It is stronger than a particular monomial example:
any quadratic sum with the exact rank-one-minus-diagonal structure fails
strict positivity if its number of summands is less than n. -/
theorem sharp_support_obstruction {n} (c : Vec n) (rows : List (Rat × Vec n))
    (hc : ∀ i, 0 ≤ c i) (hw : ∀ p ∈ rows, 0 ≤ p.1) (hlen : rows.length < n) :
    ∃ v : Vec n, (∃ i, v i ≠ 0) ∧ weightedHess c rows v ≤ 0 := by
  have hm : (rows.map Prod.snd).length < n := by simpa using hlen
  obtain ⟨v,hv,ho⟩ := fewer_rows_null (rows.map Prod.snd) hm
  refine ⟨v,hv,weightedHess_nonpos c v rows hc hw ?_⟩
  intro p hp
  exact ho p.2 (List.mem_map.mpr ⟨p,hp,rfl⟩)

/-- The diagonal coefficient of the Hessian of a squared coordinate power,
when `g` denotes its first derivative before squaring.  We use the exact
identity `a * f * f_ii = (a-1) * g^2`; no division by a coordinate is used. -/
theorem monomial_diagonal_identity (a f fii g : Rat) (_ha : a ≠ 0)
    (h : a*f*fii = (a-1)*g*g) :
    a*(2*g*g + 2*f*fii) = (4*a-2)*g*g := by
  grind

theorem monomial_offdiagonal_identity (f fij gi gj : Rat) (h : f*fij = gi*gj) :
    2*gi*gj + 2*f*fij = 4*gi*gj := by
  grind

/-- The scalar angular collision Hessian: the first logarithmic derivative
cancels when two weights are moved in opposite weighted directions. -/
theorem angular_collision (a b u : Rat) (ha : 0 < a) (hb : 0 < b) (hu : 0 < u) :
    -(2*(a*b*b + b*a*a)*u) < 0 := by
  have h1 := Rat.mul_pos (Rat.mul_pos ha hb) hb
  have h2 := Rat.mul_pos (Rat.mul_pos hb ha) ha
  have h3 : 0 < a*b*b + b*a*a := by grind
  have h4 : 0 < (2:Rat) := by decide
  have h5 := Rat.mul_pos (Rat.mul_pos h4 h3) hu
  grind

/-- Tangency to a PSD face: a real/rational quadratic in a perturbation
parameter, nonnegative for both signs and with zero constant, has zero linear
coefficient.  The explicit test parameter uses only ordered-field operations. -/
theorem tangent_linear_zero (a b : Rat) (hb : 0 ≤ b)
    (h : ∀ t : Rat, 0 ≤ a*t + b*t*t) : a = 0 := by
  have hpos : 0 < 2*(b+1) := by
    have hb1 : 0 < b+1 := by grind
    exact Rat.mul_pos (by decide) hb1
  have hd : 2*(b+1) ≠ 0 := Rat.ne_of_gt hpos
  let t := -a/(2*(b+1))
  have he : t*(2*(b+1)) = -a := Rat.div_mul_cancel hd
  have hq := h t
  have hsq : 0 ≤ t*t := by
    by_cases ht : 0 ≤ t
    · exact Rat.mul_nonneg ht ht
    · have hnt : 0 ≤ -t := by grind
      have hp := Rat.mul_nonneg hnt hnt
      grind
  have hp : 0 ≤ b*(t*t) := Rat.mul_nonneg hb hsq
  have hrel : a*t + b*t*t = -(b*(t*t)) - 2*(t*t) := by grind
  rw [hrel] at hq
  have hzero : t*t = 0 := by grind
  have ht : t = 0 := by grind
  rw [ht, Rat.zero_mul] at he
  grind

#print axioms fewer_rows_null
#print axioms sharp_support_obstruction
#print axioms monomial_diagonal_identity
#print axioms monomial_offdiagonal_identity
#print axioms angular_collision
#print axioms tangent_linear_zero
end DirectionalHessianAgent36
