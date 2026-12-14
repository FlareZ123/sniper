import Lean
namespace Ogle

def den (t : Rat) : Rat := 1 + t*t
def cx (t : Rat) : Rat := (1-t*t)/den t
def cy (t : Rat) : Rat := 2*t/den t

theorem den_pos (t : Rat) : 0 < den t := by
  have hs : 0 ≤ t*t := by
    rcases Rat.nonneg_total t with h | h
    · exact Rat.mul_nonneg h h
    · have h2 := Rat.mul_nonneg h h
      grind
  unfold den
  grind

theorem den_ne (t : Rat) : den t ≠ 0 := by
  have := den_pos t
  grind

theorem cx_mul_den (t : Rat) : cx t * den t = 1-t*t := by
  unfold cx
  apply Rat.div_mul_cancel (den_ne t)

theorem cy_mul_den (t : Rat) : cy t * den t = 2*t := by
  unfold cy
  apply Rat.div_mul_cancel (den_ne t)

theorem circle_identity (t : Rat) : cx t * cx t + cy t * cy t = 1 := by
  have hx := cx_mul_den t
  have hy := cy_mul_den t
  have hd := den_pos t
  unfold den at *
  grind

theorem parametrization_inj (t s : Rat) (hx : cx t = cx s) (hy : cy t = cy s) : t = s := by
  have hxt := cx_mul_den t
  have hxs := cx_mul_den s
  have hyt := cy_mul_den t
  have hys := cy_mul_den s
  have hdt := den_pos t
  have hds := den_pos s
  unfold den at *
  grind

structure Direction where
  x : Rat
  y : Rat
  z : Rat
  deriving DecidableEq

def lat (upper : Bool) : Rat := if upper then 4/5 else 3/5
def scale (upper : Bool) : Rat := if upper then 3/5 else 4/5
def point (upper : Bool) (k : Nat) : Direction :=
  ⟨scale upper * cx ((k : Rat)-1), scale upper * cy ((k : Rat)-1), lat upper⟩

theorem point_unit (upper : Bool) (k : Nat) :
    let p := point upper k
    p.x*p.x + p.y*p.y + p.z*p.z = 1 := by
  have h := circle_identity ((k : Rat)-1)
  cases upper <;> simp [point, lat, scale] <;> grind

theorem point_injective {u v : Bool} {i j : Nat} (h : point u i = point v j) :
    u = v ∧ i = j := by
  have hz := congrArg Direction.z h
  have hx := congrArg Direction.x h
  have hy := congrArg Direction.y h
  cases u <;> cases v <;> simp [point, lat, scale] at hz hx hy ⊢
  · have hx' : cx ((i : Rat)-1) = cx ((j : Rat)-1) := by grind
    have hy' : cy ((i : Rat)-1) = cy ((j : Rat)-1) := by grind
    have ht := parametrization_inj _ _ hx' hy'
    exact Rat.natCast_inj.mp (by grind)
  · grind
  · grind
  · have hx' : cx ((i : Rat)-1) = cx ((j : Rat)-1) := by grind
    have hy' : cy ((i : Rat)-1) = cy ((j : Rat)-1) := by grind
    have ht := parametrization_inj _ _ hx' hy'
    exact Rat.natCast_inj.mp (by grind)

structure Coeff where
  a : Rat
  b : Rat
  c : Rat
  d : Rat
  deriving DecidableEq

def eval (f : Coeff) (r : Rat) (p : Direction) : Rat :=
  f.a/r + (f.b*p.x + f.c*p.y + f.d*p.z)/(r*r)

def input : Coeff := ⟨-6,0,0,20⟩
def fit : Coeff := ⟨-3,0,0,5⟩
def data (u : Bool) : Rat := if u then 1 else 0

theorem input_data (u : Bool) (k : Nat) : eval input 2 (point u k) = data u := by
  cases u <;> simp [eval, input, point, lat, data] <;> decide +kernel

theorem fit_data (u : Bool) (k : Nat) : eval fit 1 (point u k) = data u := by
  cases u <;> simp [eval, fit, point, lat, data] <;> decide +kernel

theorem residual_data (u : Bool) (k : Nat) : eval input 2 (point u k) - eval fit 2 (point u k) =
    if u then 3/2 else 3/4 := by
  cases u <;> simp [eval, input, fit, point, lat] <;> decide +kernel

-- The first three points on the lower ring and one on the upper ring
-- already determine all four affine coefficients.
theorem full_rank_ref (m : Nat) (hm : 3 ≤ m) (f g : Coeff)
    (h : ∀ u k, k < m → eval f 1 (point u k) = eval g 1 (point u k)) : f = g := by
  have h0 := h false 0 (by omega)
  have h1 := h false 1 (by omega)
  have h2 := h false 2 (by omega)
  have h3 := h true 0 (by omega)
  have p0 : point false 0 = ⟨0,-4/5,3/5⟩ := by decide +kernel
  have p1 : point false 1 = ⟨4/5,0,3/5⟩ := by decide +kernel
  have p2 : point false 2 = ⟨0,4/5,3/5⟩ := by decide +kernel
  have p3 : point true 0 = ⟨0,-3/5,4/5⟩ := by decide +kernel
  rw [p0] at h0; rw [p1] at h1; rw [p2] at h2; rw [p3] at h3
  simp [eval] at h0 h1 h2 h3
  cases f; cases g
  simp_all
  grind

theorem full_rank_outer (m : Nat) (hm : 3 ≤ m) (f g : Coeff)
    (h : ∀ u k, k < m → eval f 2 (point u k) = eval g 2 (point u k)) : f = g := by
  have h0 := h false 0 (by omega)
  have h1 := h false 1 (by omega)
  have h2 := h false 2 (by omega)
  have h3 := h true 0 (by omega)
  have p0 : point false 0 = ⟨0,-4/5,3/5⟩ := by decide +kernel
  have p1 : point false 1 = ⟨4/5,0,3/5⟩ := by decide +kernel
  have p2 : point false 2 = ⟨0,4/5,3/5⟩ := by decide +kernel
  have p3 : point true 0 = ⟨0,-3/5,4/5⟩ := by decide +kernel
  rw [p0] at h0; rw [p1] at h1; rw [p2] at h2; rw [p3] at h3
  simp [eval] at h0 h1 h2 h3
  cases f; cases g
  simp_all
  grind

-- Exact squared norm on 2m distinct directions, indexed by Bool × Fin m.
def normSq (v : Bool → Nat → Rat) : Nat → Rat
  | 0 => 0
  | n+1 => normSq v n + v false n * v false n + v true n * v true n

theorem sq_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases Rat.nonneg_total x with h | h
  · exact Rat.mul_nonneg h h
  · have h2 := Rat.mul_nonneg h h
    grind

theorem normSq_nonneg (v : Bool → Nat → Rat) (m : Nat) : 0 ≤ normSq v m := by
  induction m with
  | zero => change (0 : Rat) ≤ 0; grind
  | succ m ih =>
    have h0 := sq_nonneg (v false m)
    have h1 := sq_nonneg (v true m)
    simp [normSq]
    grind

theorem normSq_zero_pointwise (v : Bool → Nat → Rat) (m : Nat)
    (h : normSq v m = 0) : ∀ u k, k < m → v u k = 0 := by
  induction m with
  | zero => omega
  | succ m ih =>
    have hn := normSq_nonneg v m
    have h0 := sq_nonneg (v false m)
    have h1 := sq_nonneg (v true m)
    simp [normSq] at h
    have hp : normSq v m = 0 := by grind
    have hs0 : v false m * v false m = 0 := by grind
    have hs1 : v true m * v true m = 0 := by grind
    have hz0 : v false m = 0 := (Rat.mul_eq_zero.mp hs0).elim id id
    have hz1 : v true m = 0 := (Rat.mul_eq_zero.mp hs1).elim id id
    intro u k hk
    by_cases hkm : k < m
    · exact ih hp u k hkm
    · have heq : k = m := by omega
      subst k
      cases u <;> assumption

def loss (m : Nat) (f : Coeff) : Rat := normSq (fun u k => data u - eval f 1 (point u k)) m

theorem fit_loss_zero (m : Nat) : loss m fit = 0 := by
  unfold loss
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [normSq, ih, fit_data, fit_data]
    grind

theorem fit_unique_least_squares (m : Nat) (hm : 3 ≤ m) :
    (∀ g : Coeff, loss m fit ≤ loss m g) ∧
    (∀ g : Coeff, loss m g ≤ loss m fit → g = fit) := by
  constructor
  · intro g
    rw [fit_loss_zero]
    exact normSq_nonneg _ _
  · intro g hg
    have hn : 0 ≤ loss m g := normSq_nonneg _ _
    rw [fit_loss_zero] at hg
    have hz : loss m g = 0 := by grind
    have h := normSq_zero_pointwise _ _ hz
    apply full_rank_ref m hm
    intro u k hk
    have hp := h u k hk
    rw [fit_data]
    grind

def inputValues (u : Bool) (k : Nat) : Rat := eval input 2 (point u k)
def residualValues (u : Bool) (k : Nat) : Rat := eval input 2 (point u k) - eval fit 2 (point u k)

theorem input_norm (m : Nat) : normSq inputValues m = (m : Rat) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    simp [normSq, inputValues, input_data, data, ih, Rat.natCast_add]
    grind

theorem residual_norm (m : Nat) : normSq residualValues m = (m : Rat)*(45/16) := by
  induction m with
  | zero => decide +kernel
  | succ m ih =>
    simp [normSq, residualValues, residual_data, ih, Rat.natCast_add]
    grind

-- The square-root-free exact counterexample to every strict contraction
-- of the unweighted sample norm, for arbitrary oversampling m >= 3.
theorem discrete_counterexample (m : Nat) (hm : 3 ≤ m) :
    normSq residualValues m = (45/16)*normSq inputValues m ∧
    0 < normSq inputValues m ∧
    normSq inputValues m < normSq residualValues m := by
  rw [input_norm, residual_norm]
  have hp : 0 < (m : Rat) := Rat.natCast_pos.mpr (by omega)
  grind

-- Four explicit rows have nonzero determinant, so full rank also holds
-- after extension of scalars from Q to R, not just for rational fits.
def mat4 (r : Rat) (i j : Fin 4) : Rat :=
  let p := if i.val = 3 then point true 0 else point false i.val
  if j.val = 0 then 1/r else
    if j.val = 1 then p.x/(r*r) else
      if j.val = 2 then p.y/(r*r) else p.z/(r*r)

def det3 (a b c d e f g h i : Rat) : Rat :=
  a*(e*i-f*h) - b*(d*i-f*g) + c*(d*h-e*g)
def det4 (A : Fin 4 → Fin 4 → Rat) : Rat :=
  A 0 0 * det3 (A 1 1) (A 1 2) (A 1 3) (A 2 1) (A 2 2) (A 2 3) (A 3 1) (A 3 2) (A 3 3) -
  A 0 1 * det3 (A 1 0) (A 1 2) (A 1 3) (A 2 0) (A 2 2) (A 2 3) (A 3 0) (A 3 2) (A 3 3) +
  A 0 2 * det3 (A 1 0) (A 1 1) (A 1 3) (A 2 0) (A 2 1) (A 2 3) (A 3 0) (A 3 1) (A 3 3) -
  A 0 3 * det3 (A 1 0) (A 1 1) (A 1 2) (A 2 0) (A 2 1) (A 2 2) (A 3 0) (A 3 1) (A 3 2)

theorem real_rank_certificate : det4 (mat4 1) = 32/125 ∧ det4 (mat4 2) = 1/500 := by decide +kernel

theorem arbitrarily_oversampled (bound : Nat) : ∃ m : Nat,
    3 ≤ m ∧ bound ≤ 2*m ∧
    (∀ u k, (point u k).x*(point u k).x + (point u k).y*(point u k).y + (point u k).z*(point u k).z = 1) ∧
    (∀ u v i j, point u i = point v j → u = v ∧ i = j) ∧
    (∀ u k, eval fit 1 (point u k) = eval input 2 (point u k)) ∧
    (∀ g : Coeff, loss m fit ≤ loss m g) ∧
    (∀ g : Coeff, loss m g ≤ loss m fit → g = fit) ∧
    0 < normSq inputValues m ∧
    normSq inputValues m < normSq residualValues m := by
  let m := bound+3
  have hm : 3 ≤ m := by omega
  have hls := fit_unique_least_squares m hm
  have hce := discrete_counterexample m hm
  refine ⟨m, hm, by omega, point_unit, ?_, ?_, hls.1, hls.2, hce.2.1, hce.2.2⟩
  · intro u v i j h
    exact point_injective h
  · intro u k
    rw [fit_data, input_data]

#print axioms point_unit
#print axioms point_injective
#print axioms full_rank_ref
#print axioms full_rank_outer
#print axioms fit_unique_least_squares
#print axioms discrete_counterexample
#print axioms real_rank_certificate
#print axioms arbitrarily_oversampled
end Ogle
