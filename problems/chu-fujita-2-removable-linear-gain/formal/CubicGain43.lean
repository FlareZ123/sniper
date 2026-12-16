import Std
import Std.Tactic

namespace CubicGain

def mv {n : Nat} (B : Fin n → Fin n → Int) (x : Fin n → Int) (i : Fin n) : Int :=
  (List.ofFn fun j => B i j * x j).sum

private theorem doubleSum {n : Nat} (f : Fin n → Int) :
    (List.ofFn fun j => 2 * f j).sum = 2 * (List.ofFn f).sum := by
  induction n with
  | zero => simp
  | succ n ih =>
    simp only [List.ofFn_succ, List.sum_cons]
    rw [ih (fun j => f j.succ)]
    omega

theorem mv_double {n : Nat} (B : Fin n → Fin n → Int) (x : Fin n → Int) (i : Fin n) :
    mv B (fun j => 2 * x j) i = 2 * mv B x i := by
  unfold mv
  have h : (fun j => B i j * (2 * x j)) = (fun j => 2 * (B i j * x j)) := by
    funext j
    rw [← Int.mul_assoc, Int.mul_comm (B i j) 2, Int.mul_assoc]
  rw [h, doubleSum]

theorem odd_matrix_kernel {n : Nat} (B : Fin n → Fin n → Int) :
    ∀ x : Fin n → Int, (∀ i, x i + 2 * mv B x i = 0) → ∀ i, x i = 0 := by
  intro x h i
  let P (k : Nat) := ∀ y : Fin n → Int, (∀ j, y j + 2 * mv B y j = 0) → (y i).natAbs = k → y i = 0
  have main : ∀ k, P k := by
    intro k
    induction k using Nat.strongRecOn with
    | ind k ih =>
      intro y hy hk
      by_cases hz : y i = 0
      · exact hz
      let z : Fin n → Int := fun j => y j / 2
      have hyz : y = fun j => 2 * z j := by
        funext j
        have he := hy j
        dsimp [z]
        omega
      have hker : ∀ j, z j + 2 * mv B z j = 0 := by
        intro j
        have he := hy j
        rw [hyz] at he
        change 2 * z j + 2 * mv B (fun k => 2 * z k) j = 0 at he
        rw [mv_double] at he
        omega
      have habs : (y i).natAbs = 2 * (z i).natAbs := by
        rw [hyz]
        change (2 * z i).natAbs = _
        rw [Int.natAbs_mul]
        rfl
      have hp : (z i).natAbs > 0 := by
        have hyy := Int.natAbs_pos.mpr hz
        omega
      have hs : (z i).natAbs < k := by omega
      have zz := ih (z i).natAbs hs z hker rfl
      rw [hyz]
      change 2 * z i = 0
      rw [zz]
      decide
  exact main (x i).natAbs x h rfl

theorem factor_pointwise (w bw b2w : Int) :
    4*w+7*bw-2*b2w = 4*(2*bw+w)-(2*b2w+bw) := by omega

theorem gain_pair (r p p' : Int) (h : p' ≤ p + 5) :
    3*(r+4)-2*p' ≥ 3*r-2*p+2 := by omega

theorem gain_triangle (r p p' : Int) (h : p' ≤ p + 3) :
    3*(r+3)-2*p' ≥ 3*r-2*p+2 := by omega

theorem lift_gain (n nh r p k : Int)
    (hn : nh = n-2*r) (hg : 3*r-2*p ≥ 2*k) :
    3*nh-2*p+9*r ≥ 3*n+2*k := by omega

#print axioms odd_matrix_kernel
#print axioms factor_pointwise
#print axioms gain_pair
#print axioms gain_triangle
#print axioms lift_gain
end CubicGain
