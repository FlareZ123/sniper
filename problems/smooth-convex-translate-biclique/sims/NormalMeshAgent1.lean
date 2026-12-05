import Std

namespace NormalMeshAgent1

/-- Integer formulation: a strictly bounded perturbation of a half-unit
    upward intercept shift preserves every closed integer inequality. -/
theorem strict_margin_transfer (d g e : Int) (hd : 0 < d)
    (he1 : -d < e) (he2 : e < d) :
    (0 ≤ g ↔ 0 < (2*d)*g+d+e) ∧
    (g < 0 ↔ (2*d)*g+d+e < 0) := by
  have hd2 : 0 < 2*d := by omega
  by_cases hg : 0 ≤ g
  · have hm : 0 ≤ (2*d)*g := Int.mul_nonneg (Int.le_of_lt hd2) hg
    omega
  · have hgn : g ≤ -1 := by omega
    have hm := Int.mul_le_mul_of_nonneg_left hgn (Int.le_of_lt hd2)
    simp at hm
    omega

/-- For integer points and lines, perturb the slope numerator by `e`
    after scaling by `2*d`; move the intercept up by a half-unit. -/
theorem grid_sign_transfer (d x y a b e : Int) (hd : 0 < d)
    (he1 : -d < e*x) (he2 : e*x < d) :
    (y ≤ a*x+b ↔ 2*d*y < (2*d*a+e)*x+2*d*b+d) ∧
    (a*x+b < y ↔ (2*d*a+e)*x+2*d*b+d < 2*d*y) := by
  have h := strict_margin_transfer d (a*x+b-y) (e*x) hd he1 he2
  rw [Int.mul_sub, Int.mul_add, ← Int.mul_assoc] at h
  simp only [Int.add_mul] at *
  omega

/-- Sparse integer slopes: q different slopes in [0,W), q x-coordinates,
    and W*q intercepts. The indexed witness has W*q^3 distinct pairs. -/
abbrev Point := Nat × Nat
abbrev Line := Nat × Nat

def sparseGridPair (q W : Nat) (a : Fin q → Fin W)
    (t : Fin q × Fin (W*q) × Fin q) : Point × Line :=
  ((t.2.2.val, (a t.1).val*t.2.2.val+t.2.1.val), ((a t.1).val, t.2.1.val))

theorem sparse_grid_point_bound (q W : Nat) (a : Fin q → Fin W)
    (t : Fin q × Fin (W*q) × Fin q) : (sparseGridPair q W a t).1.2 < 2*(W*q) := by
  have hm := Nat.mul_le_mul (Nat.le_of_lt (a t.1).isLt) (Nat.le_of_lt t.2.2.isLt)
  have hb := t.2.1.isLt
  dsimp [sparseGridPair]
  omega

theorem sparse_grid_incidence (q W : Nat) (a : Fin q → Fin W)
    (t : Fin q × Fin (W*q) × Fin q) :
    (sparseGridPair q W a t).1.2 =
      (sparseGridPair q W a t).2.1 * (sparseGridPair q W a t).1.1 + (sparseGridPair q W a t).2.2 := rfl

theorem sparse_grid_injective (q W : Nat) (a : Fin q → Fin W)
    (ha : Function.Injective a) : Function.Injective (sparseGridPair q W a) := by
  intro s t h
  have hs := congrArg (fun z : Point × Line => z.2.1) h
  have hb := congrArg (fun z : Point × Line => z.2.2) h
  have hx := congrArg (fun z : Point × Line => z.1.1) h
  dsimp [sparseGridPair] at hs hb hx
  exact Prod.ext (ha (Fin.ext hs)) (Prod.ext (Fin.ext hb) (Fin.ext hx))

/-- Base-b coding, least significant digit first. Reversing the usual
    digit order merely permutes the tuples, not the set of codes. -/
def digitCode (b : Nat) : List (Fin b) → Nat
  | [] => 0
  | d :: ds => d.val + b * digitCode b ds

theorem digitCode_bound (b : Nat) (ds : List (Fin b)) : digitCode b ds < b^ds.length := by
  induction ds with
  | nil => simp [digitCode]
  | cons d ds ih =>
    have hb : digitCode b ds + 1 ≤ b^ds.length := by omega
    have hmul := Nat.mul_le_mul_left b hb
    rw [Nat.mul_add, Nat.mul_one] at hmul
    have hd := d.isLt
    simp only [digitCode, List.length_cons, Nat.pow_succ]
    rw [Nat.mul_comm (b^ds.length) b]
    omega

theorem digitCode_injective_fixed_length (b : Nat) (ds es : List (Fin b))
    (hlen : ds.length = es.length) (hcode : digitCode b ds = digitCode b es) : ds = es := by
  induction ds generalizing es with
  | nil => cases es <;> simp_all
  | cons d ds ih =>
    cases es with
    | nil => simp at hlen
    | cons e es =>
      have hmod := congrArg (fun x : Nat => x % b) hcode
      simp only [digitCode, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt d.isLt, Nat.mod_eq_of_lt e.isLt] at hmod
      have hde : d = e := Fin.ext hmod
      subst e
      have hmul : b * digitCode b ds = b * digitCode b es := by
        simp only [digitCode] at hcode
        omega
      have hpos : 0 < b := Nat.zero_lt_of_lt d.isLt
      have heq := Nat.mul_left_cancel hpos hmul
      have hlen' : ds.length = es.length := by simpa using hlen
      rw [ih es hlen' heq]

#print axioms sparse_grid_point_bound
#print axioms sparse_grid_incidence
#print axioms sparse_grid_injective
#print axioms digitCode_bound
#print axioms digitCode_injective_fixed_length
#print axioms strict_margin_transfer
#print axioms grid_sign_transfer

end NormalMeshAgent1
