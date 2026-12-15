import Lean

namespace FiniteRibbonMerge73

/-- Factorial, used only to keep the finite rational checks in Nat arithmetic. -/
def fac : Nat → Nat
  | 0 => 1
  | n+1 => (n+1) * fac n

/-- Numerator and denominator of the exact finite merge ratio. -/
def mergeNum (u v s t : Nat) : Nat :=
  fac (u+v-1) * fac (s+u) * fac (t+v) * fac (s+t)

def mergeDen (u v s t : Nat) : Nat :=
  fac u * fac (v-1) * fac s * fac t * fac (s+t+u+v)

def centralNum (u : Nat) : Nat := fac (2*u)
def centralDen (u : Nat) : Nat := 4^u * fac u * fac u

def finiteMergeGrid : Bool :=
  (List.range 5).all fun ui =>
    (List.range 5).all fun vi =>
      (List.range 5).all fun si =>
        (List.range 5).all fun ti =>
          let u := ui+1
          let v := vi+1
          let s := u+si
          let t := v+ti
          decide (mergeNum u v s t * centralDen u ≤
                  centralNum u * mergeDen u v s t)

def centralTailGrid : Bool :=
  (List.range 20).all fun i =>
    decide (4 * fac (2*(i+5)) < 4^(i+5) * fac (i+5) * fac (i+5))

def central63Grid : Bool :=
  (List.range 20).all fun i =>
    decide (256 * fac (2*(i+5)) ≤ 63 * 4^(i+5) * fac (i+5) * fac (i+5))

def finiteBGrid : Bool :=
  (List.range 5).all fun mi =>
    (List.range 6).all fun ui =>
      (List.range 6).all fun vi =>
        (List.range 3).all fun si =>
          (List.range 3).all fun ti =>
            let m := mi+2
            let u := ui+1
            let v := vi+1
            let s := u+si
            let t := v+ti
            let B := 200*m*m*m
            if u ≤ m ∧ v ≤ m then
              if 5 ≤ u then
                decide (mergeNum u v s t * (B+u) * 204800 ≤
                        mergeDen u v s t * B * 50463)
              else
                decide (mergeNum u v s t * (B+u) * 1600 ≤
                        mergeDen u v s t * B * 801)
            else true

theorem finite_merge_grid : finiteMergeGrid = true := by decide
theorem central_tail_grid : centralTailGrid = true := by decide
theorem central_63_grid : central63Grid = true := by decide
theorem finite_b_grid : finiteBGrid = true := by decide

/-- The path matching recurrence keeps a positive ratio above one half
    whenever the edge cost is at most one quarter. -/
theorem matching_step (x y c d e : Rat) (hx : 0 ≤ x)
    (hd : 0 ≤ 1-d) (hprev : c*x ≤ y) (hedge : e ≤ c*(1-d)) :
    d*y ≤ y-e*x := by
  have h1 := Rat.mul_le_mul_of_nonneg_right hedge hx
  have h2 := Rat.mul_le_mul_of_nonneg_left hprev hd
  have h3 : e*x ≤ (1-d)*y := by
    apply Rat.le_trans h1
    rw [Rat.mul_comm c (1-d), Rat.mul_assoc]
    exact h2
  apply Rat.le_sub_iff.mpr
  calc
    d*y + e*x ≤ d*y + (1-d)*y := Rat.add_le_add_left.mpr h3
    _ = (d + (1-d))*y := (Rat.add_mul d (1-d) y).symm
    _ = y := by rw [Rat.add_comm d (1-d), Rat.sub_add_cancel, Rat.one_mul]

#print axioms finite_merge_grid
#print axioms central_tail_grid
#print axioms central_63_grid
#print axioms finite_b_grid
#print axioms matching_step

end FiniteRibbonMerge73
