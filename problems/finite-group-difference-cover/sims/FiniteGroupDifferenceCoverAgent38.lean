import Std

/-! A six-element difference basis in (Z/3Z)^3. -/

abbrev G := Fin 3 × Fin 3 × Fin 3

def c (n : Nat) : Fin 3 := ⟨n % 3, Nat.mod_lt _ (by decide)⟩
def c0 : Fin 3 := c 0
def c1 : Fin 3 := c 1
def c2 : Fin 3 := c 2

def subG (x y : G) : G :=
  (⟨(x.1.val + 3 - y.1.val) % 3, Nat.mod_lt _ (by omega)⟩,
   ⟨(x.2.1.val + 3 - y.2.1.val) % 3, Nat.mod_lt _ (by omega)⟩,
   ⟨(x.2.2.val + 3 - y.2.2.val) % 3, Nat.mod_lt _ (by omega)⟩)

def A : List G :=
  [(c0, c0, c0), (c0, c0, c1), (c0, c0, c2),
   (c0, c1, c0), (c1, c0, c0), (c2, c2, c1)]

theorem A_nodup : A.Nodup := by decide
theorem A_card : A.length = 6 := by decide

def covered (g : G) : Bool := A.any (fun a => A.any (fun b => subG b a == g))
def allPoints : List G :=
  (List.range 3).flatMap (fun x =>
    (List.range 3).flatMap (fun y =>
      (List.range 3).map (fun z => (c x, c y, c z))))

theorem difference_cover : allPoints.all covered = true := by decide

/-! If positive integer sizes sum to 11 and their product is at least 27,
the only possibilities are (4,7), (5,6), and their reversals. -/
theorem size_cases (u v : Nat) (hu : 0 < u) (hv : 0 < v)
    (hprod : 27 ≤ u * v) (hsum : u + v = 11) :
    (u = 4 ∧ v = 7) ∨ (u = 5 ∧ v = 6) ∨
    (u = 6 ∧ v = 5) ∨ (u = 7 ∧ v = 4) := by
  by_cases h : u ≤ v
  · have hsmall : u = 1 ∨ u = 2 ∨ u = 3 ∨ u = 4 ∨ u = 5 := by omega
    rcases hsmall with h1 | h2 | h3 | h4 | h5 <;> subst u <;> omega
  · have hsmall : v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 := by omega
    rcases hsmall with h1 | h2 | h3 | h4 | h5 <;> subst v <;> omega

/-! Exhaustive arithmetic check of the five possible multiplicity partitions
of a sum of five cube roots of unity. The squared norm is one of
{1, 4, 7, 13, 25}. -/
def norm3 (a b c : Nat) : Nat :=
  a*a + b*b + c*c - a*b - b*c - c*a

def allowedFiveNorm (n : Nat) : Bool :=
  n == 1 || n == 4 || n == 7 || n == 13 || n == 25

def allFiveNorms : Bool :=
  (List.range 6).all (fun a =>
    (List.range 6).all (fun b =>
      (List.range 6).all (fun c =>
        if a + b + c == 5 then allowedFiveNorm (norm3 a b c) else true)))

theorem five_point_character_norm_values : allFiveNorms = true := by decide

#print axioms A_nodup
#print axioms A_card
#print axioms difference_cover
#print axioms size_cases
#print axioms five_point_character_norm_values
