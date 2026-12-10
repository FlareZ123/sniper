import Std

/-! Independent review of the global row formula and an exact abelian
Burnside-index formula. This file checks the filtration dimension arithmetic,
attainment/minimality over arbitrary integer witnesses, and sharp table bound.
The realization of a flag complement by cyclic subgroups, and the Burnside
and equivariant-bundle restriction identities, are proved in prose. -/
namespace GlobalFlag99

-- A list of rows of the socle filtration. For a subgroup disjoint from H,
-- k is its own filtration dimension, w its ambient socle-intersection
-- dimension, u the dimension for H, and r the ambient dimension.
structure Layer where
  r : Nat
  u : Nat
  w : Nat
  k : Nat
  deriving DecidableEq, Repr

def total (xs : List Layer) (f : Layer → Nat) : Nat := (xs.map f).sum

def Good (x : Layer) : Prop := x.k ≤ x.w ∧ x.u + x.w ≤ x.r

theorem flag_upper (xs : List Layer) (h : ∀ x ∈ xs, Good x) :
    total xs Layer.k + total xs Layer.u ≤ total xs Layer.r := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    unfold Good at hx
    simp only [total,List.map_cons,List.sum_cons] at *
    omega

-- When a basis is chosen compatibly with the filtration, the complementary
-- basis contributes r-u in every layer; there is no incompatible layer loss.
def capacity (xs : List Layer) : Nat := total xs (fun x => x.r-x.u)

theorem capacity_exact (xs : List Layer) (h : ∀ x ∈ xs, x.u≤x.r) :
    total xs Layer.u + capacity xs = total xs Layer.r := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [capacity,total,List.map_cons,List.sum_cons] at *
    omega

-- Exponent bookkeeping for a p-primary row. With log|G|=R, log|H|=h,
-- log|K|=k, a disjoint product has p^(R-h-k) free orbits. A flag-adapted
-- complement realizes k=R-U, where U is the sum of ambient H[p] dimensions.
def freeExponent (R h k : Nat) : Nat := R-h-k

theorem exponent_lower (R h U k : Nat) (hh : h≤U) (hk : U+k≤R) :
    U-h ≤ freeExponent R h k := by
  unfold freeExponent
  omega

theorem exponent_attained (R h U : Nat) (hh : h≤U) (hU : U≤R) :
    freeExponent R h (R-U) = U-h := by
  unfold freeExponent
  omega

-- Generic sum of free-orbit coefficients, allowing negative witnesses.
theorem dvd_signed_sum (d : Int) (xs : List Int) (h : ∀ x ∈ xs, d∣x) : d∣xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    simp only [List.sum_cons]
    exact Int.dvd_add (h x (by simp)) (ih (fun y hy => h y (by simp [hy])))

-- A nonzero free coefficient comes from a subgroup disjoint from H;
-- all other coefficients are zero. No positivity restriction is placed
-- on the witness, and no search bound on the subgroup index is assumed.
def coefficient (p R h : Nat) (k : Option Nat) : Int :=
  match k with
  | none => 0
  | some e => (p : Int) ^ freeExponent R h e

theorem free_coefficient_divides (p R h U : Nat) (hh : h≤U)
    (k : Option Nat) (hk : ∀ e, k=some e → U+e≤R) :
    (p : Int)^(U-h) ∣ coefficient p R h k := by
  cases k with
  | none => simp [coefficient]
  | some e =>
    have hle := exponent_lower R h U e hh (hk e rfl)
    have hn : (p : Int)^(U-h) ∣ (p : Int)^freeExponent R h e := by
      refine ⟨(p : Int)^(freeExponent R h e-(U-h)), ?_⟩
      rw [← Int.pow_add]
      congr 1
      omega
    exact hn

-- Witness vectors are lists of (row type, signed multiplicity).
def freeTotal (p R h : Nat) (ys : List (Option Nat × Int)) : Int :=
  (ys.map fun (k,c) => coefficient p R h k*c).sum

theorem free_total_divides (p R h U : Nat) (hh : h≤U)
    (ys : List (Option Nat × Int))
    (hk : ∀ y ∈ ys, ∀ e, y.1=some e → U+e≤R) :
    (p : Int)^(U-h) ∣ freeTotal p R h ys := by
  apply dvd_signed_sum
  intro x hx
  simp only [List.mem_map] at hx
  obtain ⟨y,hy,rfl⟩ := hx
  exact Int.dvd_mul_of_dvd_left (free_coefficient_divides p R h U hh y.1 (hk y hy))

-- The exact attainable multipliers of the free row are multiples of p^(U-h).
-- For actual virtual G-sets the condition ProductFree encodes the other
-- orbit coefficients vanishing; a disjoint single row is automatically free.
theorem exact_primary_multiplier (p R h U : Nat) (hh : h≤U) (hU : U≤R)
    (ProductFree : List (Option Nat × Int) → Prop)
    (hs : ∀ c : Int, ProductFree [(some (R-U),c)])
    (hb : ∀ ys, ProductFree ys → ∀ y ∈ ys, ∀ e, y.1=some e → U+e≤R)
    (n : Int) :
    (∃ ys, ProductFree ys ∧ freeTotal p R h ys=n) ↔ (p : Int)^(U-h)∣n := by
  constructor
  · intro hn
    obtain ⟨ys,hf,he⟩ := hn
    rw [← he]
    exact free_total_divides p R h U hh ys (hb ys hf)
  · intro hn
    obtain ⟨c,hc⟩ := hn
    refine ⟨[(some (R-U),c)],hs c,?_⟩
    simp [freeTotal,coefficient,exponent_attained R h U hh hU,hc]

-- Sharp table exponent: the elementary socle subgroup H=G[p] realizes
-- U=R and h=r_1. Every H has dim H[p]<=log|H| and U-r_1(H)<=R-r_1(G).
theorem table_exponent_bound (R r U u h : Nat)
    (hu : u≤h) (ht : U-u≤R-r) (huU : u≤U) : U-h≤R-r := by omega

theorem table_exponent_sharp (R r : Nat) : freeExponent R r 0=R-r := by
  simp [freeExponent]

end GlobalFlag99

#print axioms GlobalFlag99.flag_upper
#print axioms GlobalFlag99.capacity_exact
#print axioms GlobalFlag99.exponent_lower
#print axioms GlobalFlag99.exponent_attained
#print axioms GlobalFlag99.free_total_divides
#print axioms GlobalFlag99.exact_primary_multiplier
#print axioms GlobalFlag99.table_exponent_bound
#print axioms GlobalFlag99.table_exponent_sharp
