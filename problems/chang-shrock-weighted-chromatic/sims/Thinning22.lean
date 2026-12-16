import Lean

/- Finite fibre survival: Cartesian product choices, including empty factors. -/
def fibres {α : Type} : List (List α) → List (List α)
  | [] => [[]]
  | x :: xs => x.flatMap (fun a => (fibres xs).map (List.cons a))

theorem fibre_count {α : Type} (xs : List (List α)) :
    (fibres xs).length = (xs.map List.length).prod := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp [fibres, List.length_flatMap, ih]
    induction x with
    | nil => simp
    | cons a t h => simp [h, Nat.succ_mul, Nat.add_comm]

/- Normalized ULC of unsigned coefficients implies the factorial inequality.
   Multiplication by the nonnegative remaining-size factor is cancelled. -/
theorem ulc_factorial (n j a b c : Nat) (hj : j < n)
    (h : j * (n-j) * b^2 ≥ (j+1) * (n-j+1) * (a*c)) :
    j*b^2 ≥ (j+1)*(a*c) := by
  have hpos : 0 < n-j := by omega
  have h1 : (j*b^2)*(n-j) ≥ ((j+1)*(a*c))*(n-j+1) := by
    simpa [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h
  have h2 : ((j+1)*(a*c))*(n-j) ≤ ((j+1)*(a*c))*(n-j+1) :=
    Nat.mul_le_mul_left _ (Nat.le_succ _)
  exact Nat.le_of_mul_le_mul_right (Nat.le_trans h2 h1) hpos

/- A factorial inequality is strict on positive support. -/
theorem factorial_strict (j a b c : Nat) (ha : 0 < a) (hc : 0 < c)
    (h : (j+1)*(a*c) ≤ j*b^2) : a*c < b^2 := by
  have hp : 0 < a*c := Nat.mul_pos ha hc
  by_cases hn : a*c < b^2
  · exact hn
  have hn' : b^2 ≤ a*c := Nat.le_of_not_gt hn
  have h2 := Nat.mul_le_mul_left j hn'
  have h3 := Nat.le_trans h h2
  rw [Nat.add_mul, Nat.one_mul] at h3
  omega

/- Adding the cone's (q - 1/b) factor to a scaled polynomial shifts the
   signed numerator coefficient. The following inequality is its exact
   denominator-cleared form, with A_i the coefficients scaled by b^i. -/
theorem cone_coeff_sign (A B : Int) (j : Nat) :
    (-1 : Int)^(j+1)*A - (-1 : Int)^j*B =
      (-1 : Int)^(j+1)*(A+B) := by
  rw [Int.pow_succ]
  simp only [Int.mul_neg, Int.mul_one, Int.neg_mul, Int.mul_add]
  omega

#print axioms fibre_count
#print axioms ulc_factorial
#print axioms factorial_strict
#print axioms cone_coeff_sign

/- Multiaffine subset expansion: exact head finite difference and
   arbitrary prefix finite differences via recursion in the coefficient table. -/
def multiEval : List Int → (List Bool → Int) → Int
  | [], f => f []
  | p :: ps, f => multiEval ps (fun s => f (false :: s)) +
                    p * multiEval ps (fun s => f (true :: s))

theorem multi_difference (p q : Int) (ps : List Int) (f : List Bool → Int) :
    multiEval (p::ps) f - multiEval (q::ps) f =
      (p-q)*multiEval ps (fun s => f (true::s)) := by
  simp only [multiEval, Int.sub_mul]
  omega

def mixedDiff : List (Int × Int) → List Int → (List Bool → Int) → Int
  | [], ps, f => multiEval ps f
  | (p,q)::ds, ps, f => mixedDiff ds ps (fun s => f (false::s) + p*f (true::s)) -
                            mixedDiff ds ps (fun s => f (false::s) + q*f (true::s))

theorem multiEval_add (ps : List Int) (f g : List Bool → Int) :
    multiEval ps (fun s => f s + g s) = multiEval ps f + multiEval ps g := by
  induction ps generalizing f g with
  | nil => rfl
  | cons p ps ih =>
    simp only [multiEval, ih, Int.mul_add]
    omega

theorem multiEval_mul (ps : List Int) (c : Int) (f : List Bool → Int) :
    multiEval ps (fun s => c*f s) = c*multiEval ps f := by
  induction ps generalizing f with
  | nil => rfl
  | cons p ps ih =>
    simp only [multiEval, ih, Int.mul_add, Int.mul_left_comm]

def selectedPrefix (ds : List (Int × Int)) : List Bool := ds.map fun _ => true

def differenceProd (ds : List (Int × Int)) : Int := (ds.map fun (p,q) => p-q).prod

theorem all_mixed_differences (ds : List (Int × Int)) (ps : List Int) (f : List Bool → Int) :
    mixedDiff ds ps f = differenceProd ds * multiEval ps (fun s => f (selectedPrefix ds ++ s)) := by
  induction ds generalizing f with
  | nil => simp [mixedDiff, differenceProd, selectedPrefix]
  | cons pq ds ih =>
    rcases pq with ⟨p,q⟩
    simp only [mixedDiff, ih, selectedPrefix, List.map_cons, List.cons_append, differenceProd,
      List.prod_cons, multiEval_add, multiEval_mul, Int.mul_add, Int.sub_mul]
    simp only [Int.mul_left_comm, Int.mul_assoc] at *
    omega

#print axioms multi_difference
#print axioms all_mixed_differences
