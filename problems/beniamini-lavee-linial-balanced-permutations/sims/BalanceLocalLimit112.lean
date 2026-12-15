import Std

namespace BalanceLocalLimit112

-- Exact finite arithmetic certificates; no analytical probability assertion.
def det : Nat → List (List Int) → Int
  | 0, _ => 1
  | Nat.succ _, [] => 0
  | n+1, row :: rows =>
      (List.range row.length).foldl
        (fun acc j =>
          acc + (if j % 2 = 0 then row[j]! else -row[j]!) *
            det n (rows.map (fun r => r.take j ++ r.drop (j+1))))
        0

theorem coarse_rank :
    det 5 [[10,4,6,6,4],[5,11,3,-1,1],[-7,1,-1,3,11],
           [1,-1,7,-5,-11],[-3,-11,-5,7,-1]] = 61440 := by decide

theorem derivative_rank :
    det 4 [[1,-3,3,-1],[-4,3,-4,1],[-1,4,-3,4],[4,-1,4,-3]] = 64 := by decide

theorem endpoint_unimodular :
    det 4 [[1,0,0,-1],[-1,0,-1,1],[-1,1,0,1],[1,-1,1,0]] = 1 := by decide

theorem first_order_rank :
    det 4 [[6,-5,-6,1],[3,-4,9,-4],[-9,5,-3,-1],[-9,4,-3,4]] = 1728 := by decide

theorem lattice_inverse (m x0 x1 x2 x3 x4 : Int) :
    let z5 := m*x0-3*x1-2*x2-2*x3-x4
    let z6 := -m*x0+2*x1+x2+x3
    x1+x2+x3+x4+z5+z6 = 0 ∧
      3*x1+2*x2+2*x3+x4+z5 = m*x0 := by
  dsimp
  simp only [Int.neg_mul]
  omega

theorem lattice_primitive : (1:Int)-0=1 := by decide

theorem bernstein_covariance_eigenvectors :
    let a : Rat := 4/45
    let b : Rat := -1/90
    let c : Rat := -7/90
    let d : Rat := 1/45
    a-c=1/6 ∧ a-2*b+c=1/30 ∧ 2*b-2*d = -2/30 ∧
      a+b+c=0 ∧ 2*b+d=0 := by decide

theorem gaussian_covariance_eigenvalues :
    ((3:Rat)/16)*(1/6)*(1/6)=1/192 ∧
    ((3:Rat)/16)*(1/6)*(1/30)=1/960 ∧
    ((3:Rat)/16)*(1/30)*(1/30)=1/4800 := by decide

theorem gaussian_determinant :
    (1:Rat)/192/960/960/4800 = 1/(921600*921600) := by decide

theorem parity_row_kernel (a : Int) :
    (2*a-3*a*a)-(1-2*a)+(1-4*a+3*a*a)=0 := by omega

#print axioms coarse_rank
#print axioms derivative_rank
#print axioms endpoint_unimodular
#print axioms first_order_rank
#print axioms lattice_inverse
#print axioms lattice_primitive
#print axioms bernstein_covariance_eigenvectors
#print axioms gaussian_covariance_eigenvalues
#print axioms gaussian_determinant
#print axioms parity_row_kernel

end BalanceLocalLimit112
