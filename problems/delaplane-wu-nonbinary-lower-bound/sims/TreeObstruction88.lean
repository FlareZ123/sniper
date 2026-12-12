import Lean
namespace TreeObstruction88

def sumX : List (Int × Int) → Int
  | [] => 0
  | (_,x)::xs => x + sumX xs

def diff2 : List (Int × Int) → Int
  | [] => 0
  | (d,x)::xs => x*(2*d+x-1) + diff2 xs

def good (d0 : Int) : List (Int × Int) → Prop
  | [] => True
  | (d,x)::xs => d0 ≤ d ∧ 0 ≤ x ∧ good d0 xs

theorem diff_bound (d0 : Int) (xs : List (Int × Int)) (h : good d0 xs) :
    2*d0*sumX xs ≤ diff2 xs := by
  induction xs with
  | nil => simp [sumX, diff2]
  | cons p xs ih =>
    rcases p with ⟨d,x⟩
    simp only [good] at h
    have ht := ih h.2.2
    have hd := Int.mul_nonneg (a := 2*(d-d0)) (b := x) (by omega) h.2.1
    have hx : 0 ≤ x*(x-1) := by
      by_cases hz : x = 0
      · simp [hz]
      · exact Int.mul_nonneg h.2.1 (by omega)
    simp only [sumX, diff2]
    grind

theorem second_derivative_obstruction (d0 : Int) (xs : List (Int × Int))
    (hp : 0 < d0) (h : good d0 xs) (hs : sumX xs = d0) :
    0 < diff2 xs-d0*(d0-1) := by
  have hh := diff_bound d0 xs h
  rw [hs] at hh
  have hsq := Int.mul_nonneg (a:=d0) (b:=d0) (by omega) (by omega)
  grind

end TreeObstruction88
#print axioms TreeObstruction88.diff_bound
#print axioms TreeObstruction88.second_derivative_obstruction
