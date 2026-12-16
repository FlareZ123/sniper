import Std

set_option warningAsError true
namespace Bicyclic24

/-- The factor on an edge when both endpoint occupancies are fixed. -/
def edge (i j : Bool) : Nat := if i && j then 0 else 1
abbrev Root := Nat × Nat

/-- Weighted independent configurations of an ordered list of internal
    rooted-tree sites, with unweighted external endpoint occupations. -/
def transfer : List Root → Bool → Bool → Nat
  | [], i, j => edge i j
  | (a,b)::xs, i, j =>
      a * transfer xs false j + (if i then 0 else b * transfer xs true j)

/-- Append a rooted site: the last internal root can be in or out when
    the last endpoint is out. -/
theorem append_out (xs : List Root) (r : Root) (i : Bool) :
    transfer (xs ++ [r]) i false =
      transfer xs i false * r.1 + transfer xs i true * r.2 := by
  induction xs generalizing i with
  | nil => cases i <;> simp [transfer, edge]
  | cons h t ih =>
    rcases h with ⟨a,b⟩
    cases i <;> simp [transfer, ih, Nat.mul_add, Nat.add_mul, Nat.mul_assoc]
    ac_rfl

/-- If the external last endpoint is occupied, the appended root is out. -/
theorem append_in (xs : List Root) (r : Root) (i : Bool) :
    transfer (xs ++ [r]) i true = transfer xs i false * r.1 := by
  induction xs generalizing i with
  | nil => cases i <;> simp [transfer, edge]
  | cons h t ih =>
    rcases h with ⟨a,b⟩
    cases i <;> simp [transfer, ih, Nat.add_mul, Nat.mul_assoc]

/-- The literal matrix used by the enumerator, with row and column indexed
    by endpoint bits. -/
def matrix (xs : List Root) : Nat × Nat × Nat × Nat :=
  (transfer xs false false, transfer xs false true,
   transfer xs true false, transfer xs true true)

theorem matrix_empty : matrix [] = (1,1,1,0) := by decide

theorem matrix_append (xs : List Root) (r : Root) :
    matrix (xs ++ [r]) =
    ((matrix xs).1 * r.1 + (matrix xs).2.1 * r.2,
     (matrix xs).1 * r.1,
     (matrix xs).2.2.1 * r.1 + (matrix xs).2.2.2 * r.2,
     (matrix xs).2.2.1 * r.1) := by
  simp [matrix, append_out, append_in]

/-- Finite product factorization: sum weights of all independent choices
    from two disjoint collections. -/
def pairsum (xs ys : List Nat) : Nat :=
  (xs.flatMap fun a => ys.map fun b => a*b).sum

theorem map_mul_sum (a : Nat) (ys : List Nat) :
    (ys.map fun b => a*b).sum = a * ys.sum := by
  induction ys with
  | nil => simp
  | cons b ys ih => simp [ih, Nat.mul_add]

theorem pairsum_eq (xs ys : List Nat) :
    pairsum xs ys = xs.sum * ys.sum := by
  induction xs with
  | nil => simp [pairsum]
  | cons a xs ih =>
    unfold pairsum at ih ⊢
    simp [map_mul_sum, Nat.add_mul, ih]

/-- A root weight chosen by its occupancy. -/
def site (r : Root) (i : Bool) : Nat := if i then r.2 else r.1

/-- Pointwise multiplication followed by summing the four endpoint choices. -/
def twoSum (f : Bool → Bool → Nat) : Nat :=
    f false false + f false true + f true false + f true true

/-- Two cycle lobes glued at the same branch root. -/
theorem figure_formula (r : Root) (a b : List Root) :
    (site r false * transfer a false false * transfer b false false +
     site r true * transfer a true true * transfer b true true) =
    r.1 * (matrix a).1 * (matrix b).1 +
    r.2 * (matrix a).2.2.2 * (matrix b).2.2.2 := by rfl

/-- Two rooted cycle lobes joined by a path. -/
theorem dumbbell_formula (r s : Root) (a b h : List Root) :
    twoSum (fun i j =>
      (site r i * transfer a i i) * (site s j * transfer b j j) * transfer h i j) =
    (r.1 * (matrix a).1) * (s.1 * (matrix b).1) * (matrix h).1 +
    (r.1 * (matrix a).1) * (s.2 * (matrix b).2.2.2) * (matrix h).2.1 +
    (r.2 * (matrix a).2.2.2) * (s.1 * (matrix b).1) * (matrix h).2.2.1 +
    (r.2 * (matrix a).2.2.2) * (s.2 * (matrix b).2.2.2) * (matrix h).2.2.2 := by rfl

/-- Three internally disjoint paths joining the same pair of roots. -/
theorem theta_formula (r s : Root) (a b c : List Root) :
    twoSum (fun i j => site r i * site s j *
      (transfer a i j * transfer b i j * transfer c i j)) =
    r.1*s.1*((matrix a).1*(matrix b).1*(matrix c).1) +
    r.1*s.2*((matrix a).2.1*(matrix b).2.1*(matrix c).2.1) +
    r.2*s.1*((matrix a).2.2.1*(matrix b).2.2.1*(matrix c).2.2.1) +
    r.2*s.2*((matrix a).2.2.2*(matrix b).2.2.2*(matrix c).2.2.2) := by rfl

/-- The branch-excess list in a connected bicyclic 2-core has sum two.
    After degree-two suppression, all entries are positive. -/
theorem positive_excess_two (xs : List Nat)
    (pos : ∀ x ∈ xs, 0 < x) (total : xs.sum = 2) :
    xs = [2] ∨ xs = [1,1] := by
  cases xs with
  | nil => simp at total
  | cons a ys =>
    have ha := pos a (by simp)
    cases ys with
    | nil => simp at total; subst a; exact Or.inl rfl
    | cons b zs =>
      have hb := pos b (by simp)
      cases zs with
      | nil =>
        simp at total
        have ha1 : a = 1 := by omega
        have hb1 : b = 1 := by omega
        exact Or.inr (by simp [ha1,hb1])
      | cons c ws =>
        have hc := pos c (by simp)
        simp at total
        omega

/-- One degree-four branch vertex has precisely two loop paths. -/
theorem one_branch (loops : Nat) (h : 2*loops = 4) : loops = 2 := by omega

/-- Two degree-three branch vertices: connectedness means a positive
    number of cross paths. The only possible kernels are theta/dumbbell. -/
theorem two_branch (l r c : Nat) (hl : 2*l+c = 3)
    (hr : 2*r+c = 3) (_hc : 0 < c) :
    (l=0 ∧ r=0 ∧ c=3) ∨ (l=1 ∧ r=1 ∧ c=1) := by omega

#print axioms append_out
#print axioms append_in
#print axioms matrix_empty
#print axioms matrix_append
#print axioms pairsum_eq
#print axioms figure_formula
#print axioms dumbbell_formula
#print axioms theta_formula
#print axioms positive_excess_two
#print axioms one_branch
#print axioms two_branch
end Bicyclic24
