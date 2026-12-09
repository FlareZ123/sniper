import Std
namespace DefectRepair59

def pos (x : Int) : Int := max 0 x

/-- The extra stock from earlier rank-one deletions cannot increase either
    current deficit. Both rank-one and rank-two repair counts together are
    at most the negative part of the unedited signed top deficit. -/
theorem repair_step (prev u0 v1 v2 cprev : Int)
    (hu : 0 ≤ u0) (h1 : 0 ≤ v1) (h2 : 0 ≤ v2)
    (hc : 0 ≤ cprev) (hp : 0 ≤ prev + cprev) :
    let raw := prev + u0 - v1
    let c := pos (-(raw+cprev))
    let next := raw+cprev+c
    let d := pos (v2-next)
    0 ≤ c ∧ c ≤ v1 ∧ 0 ≤ next ∧ 0 ≤ d ∧ d ≤ v2 ∧
       0 ≤ next-v2+d ∧ c+d ≤ pos (v2-raw) := by
  dsimp only [pos]
  by_cases h : 0 ≤ prev + u0 - v1 + cprev
  · have hmax : max (0:Int) (-(prev+u0-v1+cprev)) = 0 := Int.max_eq_left (by omega)
    rw [hmax]
    simp only [Int.add_zero]
    by_cases h' : v2 ≤ prev+u0-v1+cprev
    · rw [Int.max_eq_left (show v2-(prev+u0-v1+cprev) ≤ 0 by omega)]
      omega
    · rw [Int.max_eq_right (show 0 ≤ v2-(prev+u0-v1+cprev) by omega)]
      rw [Int.max_eq_right (show 0 ≤ v2-(prev+u0-v1) by omega)]
      omega
  · have hmax : max (0:Int) (-(prev+u0-v1+cprev)) = -(prev+u0-v1+cprev) := Int.max_eq_right (by omega)
    rw [hmax]
    have he : prev+u0-v1+cprev + -(prev+u0-v1+cprev) = 0 := by omega
    rw [he]
    simp only [Int.sub_zero, Int.max_eq_right h2]
    rw [Int.max_eq_right (show 0 ≤ v2-(prev+u0-v1) by omega)]
    omega

/-- Exact finite telescoping of a sequence A*W_i-W_(i-1). -/
theorem telescope (A : Int) (W : Nat → Int) (n : Nat) :
    (List.range (n+1)).foldl
      (fun s i => s + A^i*(A*W i - if i=0 then 0 else W (i-1))) 0
      = A^(n+1)*W n := by
  induction n with
  | zero => simp [Int.pow_succ]
  | succ n ih =>
    rw [List.range_succ, List.foldl_append, ih]
    simp [Int.pow_succ, Int.mul_sub]
    rw [Int.mul_assoc (A^n * A) A (W (n+1))]
    omega
#print axioms repair_step
#print axioms telescope
end DefectRepair59
