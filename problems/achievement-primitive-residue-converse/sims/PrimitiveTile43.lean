import Std

/-! Base-12 primitive nonstandard digit set, with a universal finite-prefix
    injectivity certificate. The Lebesgue measure argument and general
    two-string classification are in the accompanying manuscript. -/
namespace PrimitiveTile43

/-- The two strings have 3 and 4 possible multiplicities. -/
def digits : List Nat := (List.range 4).flatMap (fun j => (List.range 3).map (fun i => i + 18*j))

theorem digit_list : digits = [0,1,2,18,19,20,36,37,38,54,55,56] := by decide

theorem digit_card : digits.Nodup ∧ digits.length = 12 := by decide

theorem residues : digits.map (· % 12) = [0,1,2,6,7,8,0,1,2,6,7,8] := by decide

theorem primitive_atoms : (Nat.gcd 18 1 = 1) ∧ (18 % 12 ≠ 0) ∧ (1 % 12 ≠ 0) := by decide

/-- A nonzero least-significant carry must be +3 or -3. -/
theorem first_carry {i j c : Int}
    (hi : -2 ≤ i ∧ i ≤ 2) (hj : -3 ≤ j ∧ j ≤ 3)
    (h : i+18*j = 12*c) :
    (i = 0 ∧ j = 0 ∧ c = 0) ∨ c = 3 ∨ c = -3 := by omega

/-- Such a carry cannot take even one additional digit step. -/
theorem dead_carry {i j c z : Int}
    (hi : -2 ≤ i ∧ i ≤ 2) (_hj : -3 ≤ j ∧ j ≤ 3)
    (hc : c = 3 ∨ c = -3) (h : c+i+18*j = 12*z) : False := by omega

abbrev D := Fin 3 × Fin 4

def value (d : D) : Int := (d.1.val : Int) + 18*(d.2.val : Int)

/-- Least-significant-first evaluation of a finite digit word. -/
def eval : List D → Int
  | [] => 0
  | d :: ds => value d + 12 * eval ds

theorem eval_not_carry (xs ys : List D) (hlen : xs.length = ys.length) :
    eval xs - eval ys ≠ 3 ∧ eval xs - eval ys ≠ -3 := by
  cases xs with
  | nil =>
    cases ys with
    | nil => simp [eval]
    | cons y ys => simp at hlen
  | cons x xs =>
    cases ys with
    | nil => simp at hlen
    | cons y ys =>
      have hx1 := x.1.isLt
      have hx2 := x.2.isLt
      have hy1 := y.1.isLt
      have hy2 := y.2.isLt
      simp only [eval, value]
      constructor <;> intro he <;> omega

/-- Every length-k base-12 prefix has a different integer value.
    This checks the induction for arbitrary lengths, not merely a search. -/
theorem eval_injective_equal_length (xs ys : List D) (hlen : xs.length = ys.length)
    (heq : eval xs = eval ys) : xs = ys := by
  induction xs generalizing ys with
  | nil =>
    cases ys with
    | nil => rfl
    | cons y ys => simp at hlen
  | cons x xs ih =>
    cases ys with
    | nil => simp at hlen
    | cons y ys =>
      have hl : xs.length = ys.length := by simpa using hlen
      have hx1 := x.1.isLt
      have hx2 := x.2.isLt
      have hy1 := y.1.isLt
      have hy2 := y.2.isLt
      have hc : ((x.1.val : Int) - y.1.val) + 18*((x.2.val : Int) - y.2.val) = 12*(eval ys - eval xs) := by
        simp only [eval, value] at heq
        omega
      have h := first_carry (i := (x.1.val : Int)-y.1.val) (j := (x.2.val : Int)-y.2.val) (c := eval ys-eval xs) (by omega) (by omega) hc
      have hn := eval_not_carry ys xs hl.symm
      rcases h with h | h | h
      · have hd1 : x.1 = y.1 := Fin.ext (by omega)
        have hd2 : x.2 = y.2 := Fin.ext (by omega)
        have hd : x = y := Prod.ext hd1 hd2
        have ht : eval xs = eval ys := by omega
        rw [hd, ih ys hl ht]
      · exact False.elim (hn.1 h)
      · exact False.elim (hn.2 h)

#print axioms digit_list
#print axioms digit_card
#print axioms residues
#print axioms primitive_atoms
#print axioms first_carry
#print axioms dead_carry
#print axioms eval_not_carry
#print axioms eval_injective_equal_length
end PrimitiveTile43
