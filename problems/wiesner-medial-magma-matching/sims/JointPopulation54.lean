import Std
namespace JointPopulation54

inductive ZipRel {α β : Type} (R : α → β → Prop) : List α → List β → Prop where
  | nil : ZipRel R [] []
  | cons {x y xs ys} : R x y → ZipRel R xs ys → ZipRel R (x::xs) (y::ys)

def overlap (x y : List Nat) : Nat := (List.zipWith min x y).sum
def envelope (x y : List Nat) : Nat := (List.zipWith max x y).sum

theorem overlap_union (x y : List Nat) (h : x.length = y.length) :
    overlap x y + envelope x y = x.sum + y.sum := by
  induction x generalizing y with
  | nil => cases y <;> simp_all [overlap, envelope]
  | cons a xs ih =>
    cases y with
    | nil => simp at h
    | cons b ys =>
      have ht : xs.length = ys.length := by simpa using h
      have hh := ih ys ht
      simp only [overlap, envelope, List.zipWith_cons_cons, List.sum_cons] at hh ⊢
      have hab : min a b + max a b = a + b := by omega
      omega

theorem lower_orthant (x y w : List Nat) (hx : ZipRel (· ≥ ·) x w)
    (hy : ZipRel (· ≥ ·) y w) : w.sum ≤ overlap x y := by
  induction hx generalizing y with
  | nil => cases hy; simp [overlap]
  | cons hx hxs ih =>
    cases hy with
    | cons hy hys =>
      have hh := ih _ hys
      simp only [overlap, List.zipWith_cons_cons, List.sum_cons] at hh ⊢
      omega

theorem upper_envelope (x y w : List Nat) (hx : ZipRel (· ≤ ·) x w)
    (hy : ZipRel (· ≤ ·) y w) : envelope x y ≤ w.sum := by
  induction hx generalizing y with
  | nil => cases hy; simp [envelope]
  | cons hx hxs ih =>
    cases hy with
    | cons hy hys =>
      have hh := ih _ hys
      simp only [envelope, List.zipWith_cons_cons, List.sum_cons] at hh ⊢
      omega

theorem upper_orthant (x y w : List Nat) (hx : ZipRel (· ≤ ·) x w)
    (hy : ZipRel (· ≤ ·) y w) (hl : x.length = y.length) :
    x.sum + y.sum ≤ overlap x y + w.sum := by
  have h := overlap_union x y hl
  have h' := upper_envelope x y w hx hy
  omega

theorem no_lower_orthant_pair (x y w : List Nat) (hx : ZipRel (· ≥ ·) x w)
    (hy : ZipRel (· ≥ ·) y w) (hw : 10 ≤ w.sum) (hp : overlap x y ≤ 9) : False := by
  have := lower_orthant x y w hx hy
  omega

theorem no_upper_orthant_pair (x y w : List Nat) (hx : ZipRel (· ≤ ·) x w)
    (hy : ZipRel (· ≤ ·) y w) (hl : x.length = y.length)
    (hmx : x.sum = 19) (hmy : y.sum = 19) (hw : w.sum ≤ 28) (hp : overlap x y ≤ 9) : False := by
  have := upper_orthant x y w hx hy hl
  omega

def weightedLeft (xs : List (Int × Int × Int)) : Int := (xs.map fun p => p.1 * p.2.1).sum
def weightedRight (xs : List (Int × Int × Int)) : Int := (xs.map fun p => p.1 * p.2.2).sum

theorem weighted_constraints (xs : List (Int × Int × Int))
    (h : ∀ p ∈ xs, 0 ≤ p.1 ∧ p.2.1 ≤ p.2.2) : weightedLeft xs ≤ weightedRight xs := by
  induction xs with
  | nil => simp [weightedLeft, weightedRight]
  | cons p ps ih =>
    have hp := h p (by simp)
    have hps := ih (fun q hq => h q (by simp [hq]))
    have hmul := Int.mul_le_mul_of_nonneg_left hp.2 hp.1
    simp only [weightedLeft, weightedRight, List.map_cons, List.sum_cons] at hps ⊢
    omega

theorem sum_lower (x lo : List Int) (h : ZipRel (· ≥ ·) x lo) : lo.sum ≤ x.sum := by
  induction h with
  | nil => simp
  | cons h ht ih => simp only [List.sum_cons]; omega

theorem row_population_lower (xs : List Int) (u : Int) (h : ∀ x ∈ xs, u ≤ x) :
    (xs.length : Int)*u ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.length_cons, List.sum_cons]
    have he : ((xs.length + 1 : Nat) : Int) = (xs.length : Int) + 1 := by omega
    rw [he, Int.add_mul, Int.one_mul]
    omega

def edgeLower (cs : List Int) : Int := (cs.map (min 0)).sum

theorem binary_edge_lower (cs : List Int) (selected : List Bool)
    (hl : cs.length = selected.length) :
    edgeLower cs ≤ (List.zipWith (fun c b => if b then c else 0) cs selected).sum := by
  induction cs generalizing selected with
  | nil => simp [edgeLower]
  | cons c cs ih =>
    cases selected with
    | nil => simp at hl
    | cons b bs =>
      have h := ih bs (by simpa using hl)
      simp only [edgeLower, List.map_cons, List.zipWith_cons_cons, List.sum_cons] at h ⊢
      cases b <;> simp <;> omega

theorem certificate_contradiction (constraints : List (Int × Int × Int))
    (hc : ∀ p ∈ constraints, 0 ≤ p.1 ∧ p.2.1 ≤ p.2.2)
    (rankActual rankMin edgeActual edgeCoeff rowActual : List Int)
    (u : Int)
    (hr : ZipRel (· ≥ ·) rankActual rankMin)
    (he : edgeLower edgeCoeff ≤ edgeActual.sum)
    (hp : ∀ x ∈ rowActual, u ≤ x)
    (hdecomp : weightedLeft constraints = rankActual.sum + edgeActual.sum + rowActual.sum)
    (hstrict : weightedRight constraints < rankMin.sum + edgeLower edgeCoeff + (rowActual.length : Int)*u) : False := by
  have h1 := weighted_constraints constraints hc
  have h2 := sum_lower rankActual rankMin hr
  have h3 := row_population_lower rowActual u hp
  omega

#print axioms overlap_union
#print axioms lower_orthant
#print axioms upper_envelope
#print axioms upper_orthant
#print axioms no_lower_orthant_pair
#print axioms no_upper_orthant_pair
#print axioms weighted_constraints
#print axioms sum_lower
#print axioms row_population_lower
#print axioms binary_edge_lower
#print axioms certificate_contradiction
end JointPopulation54
