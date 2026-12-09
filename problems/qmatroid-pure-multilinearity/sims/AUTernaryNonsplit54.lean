import Std

/- Arithmetic cores for the Fourier noncancellation and affine-slice reduction.
   These do not assert formalization of the finite-field/geometric bridges or
   the compiled exhaustive search. -/

theorem direction_count_nonzero (a b c : Nat)
    (h : a+b+c = 1 ∨ a+b+c = 4 ∨ a+b+c = 13) :
    ¬ (a=b ∧ b=c) := by omega

def exps : Fin 4 → Nat := fun i => #[12,3,9,10][i.val]!
def pairsAt (e : Nat) : List (Nat × Nat) :=
  ((List.range 4).flatMap fun i => (List.range 4).map fun j => (i,j)).filter
    fun (i,j) => (3 * #[12,3,9,10][i]! + #[12,3,9,10][j]!) % 13 == e

theorem fourth_power_forbidden_table :
    pairsAt 1 = [(3,3)] ∧ pairsAt 4 = [(2,1)] ∧
    pairsAt 5 = [(1,2)] ∧ pairsAt 6 = [(0,2),(1,3)] ∧
    pairsAt 8 = [(1,0)] ∧ pairsAt 9 = [(0,0)] ∧
    pairsAt 10 = [(2,2)] ∧ pairsAt 12 = [(1,1)] := by decide

theorem rank_two_support_elimination (a b c d : Bool)
    (hd : d = false) (hbc : (b && c) = false)
    (hab : (a && b) = false) (hac : (a && c) = false) :
    (a && !b && !c && !d) || (!a && b && !c && !d) ||
    (!a && !b && c && !d) || (!a && !b && !c && !d) := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all

def neg3 (x : Nat) := (3-x%3)%3
def enc (a b c : Nat) := a+3*b+9*c
def negv (x : Nat) := enc (neg3 x) (neg3 (x/3)) (neg3 (x/9))
def rep (x : Nat) := min x (negv x)
def dirs := ((List.range 27).filter fun x => x != 0 && x < negv x)

def affineBasisDirs := [1,3,rep (enc 1 1 0),rep (enc 1 2 0)] ++
  (List.range 3).flatMap (fun i => (List.range 3).map fun j => rep (enc i j 1))

theorem thirteen_basis_directions :
    affineBasisDirs.length = 13 ∧ affineBasisDirs.Nodup ∧
    ∀ x : Fin 27, x.val ≠ 0 → rep x.val ∈ affineBasisDirs := by decide

/- The algebraic absorption is componentwise, before reduction mod 3. -/
theorem affine_absorption (Hs Zh s Jx Jy Kx Ky : Int) :
    Hs + Zh - s*(Jx+Jy) - (Kx+Ky) =
      (Hs-s*Jy-Kx)+(Zh-Ky)-s*Jx := by
  simp [Int.mul_add]
  omega

#print axioms direction_count_nonzero
#print axioms fourth_power_forbidden_table
#print axioms rank_two_support_elimination
#print axioms thirteen_basis_directions
#print axioms affine_absorption
