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

-- Integer identities after clearing the common denominator 90.
-- Covariance entries (4/45, -1/90, -7/90, 1/45) become (8,-1,-7,2).
theorem bernstein_covariance_eigenvectors :
    let a : Int := 8
    let b : Int := -1
    let c : Int := -7
    let d : Int := 2
    a-c=15 ∧ a-2*b+c=3 ∧ 2*b-2*d = -6 ∧
      a+b+c=0 ∧ 2*b+d=0 := by decide

-- Cross-multiplication of the three exact rational products.
theorem gaussian_covariance_eigenvalues :
    (3:Int)*192 = 16*6*6 ∧
    (3:Int)*960 = 16*6*30 ∧
    (3:Int)*4800 = 16*30*30 := by decide

theorem gaussian_determinant :
    (192:Int)*960*960*4800 = 921600*921600 := by decide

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
