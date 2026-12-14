import Std

set_option warningAsError true

namespace TensorDeficit82

/-- The two projected deficits are at least two, and increasing either cannot help. -/
theorem monotone_deficit (a b r s alpha beta : Int)
    (ha : 2 <= alpha ∧ alpha <= a) (hb : 2 <= beta ∧ beta <= b)
    (hr : 1 <= r) (hs : 1 <= s) :
    2*b*s+2*a*r-4 <= b*alpha*s+a*beta*r-alpha*beta := by
  have hbs : b <= b*s := by
    have h := Int.mul_le_mul_of_nonneg_left hs (by omega : 0 <= b)
    simpa only [Int.mul_one] using h
  have har : a <= a*r := by
    have h := Int.mul_le_mul_of_nonneg_left hr (by omega : 0 <= a)
    simpa only [Int.mul_one] using h
  have h1 : 0 <= (alpha-2)*(b*s-beta) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 <= (beta-2)*(a*r-2) := Int.mul_nonneg (by omega) (by omega)
  have he : (alpha-2)*(b*s-beta)+(beta-2)*(a*r-2) =
      b*alpha*s+a*beta*r-alpha*beta-(2*b*s+2*a*r-4) := by
    simp only [Int.mul_sub, Int.sub_mul, Int.mul_assoc]
    have hba : alpha*(b*s)=b*(alpha*s) := by ac_rfl
    have hab : beta*(a*r)=a*(beta*r) := by ac_rfl
    rw [hba, hab, Int.mul_comm beta 2]
    omega
  omega

/-- At the unique reverse witness, the larger deficits pay for the excess correction. -/
theorem pay_excess (a b r s alpha beta k : Int)
    (ha : 3 <= alpha ∧ alpha+1 <= a) (hb : 3 <= beta ∧ beta+1 <= b)
    (hr : 1 <= r) (hs : 1 <= s) (hk : 1 <= k)
    (hak : k+1 <= alpha) (hbk : k+1 <= beta) :
    2*b*s+2*a*r-4+k <= b*alpha*s+a*beta*r-alpha*beta := by
  have hbs : b <= b*s := by
    have h := Int.mul_le_mul_of_nonneg_left hs (by omega : 0 <= b)
    simpa only [Int.mul_one] using h
  have har : a <= a*r := by
    have h := Int.mul_le_mul_of_nonneg_left hr (by omega : 0 <= a)
    simpa only [Int.mul_one] using h
  have h1 : alpha-2 <= (alpha-2)*(b*s-beta) := by
    have h := Int.mul_le_mul_of_nonneg_left (a:=1) (b:=b*s-beta) (c:=alpha-2) (by omega) (by omega)
    simpa only [Int.mul_one] using h
  have h2 : beta-2 <= (beta-2)*(a*r-2) := by
    have h := Int.mul_le_mul_of_nonneg_left (a:=1) (b:=a*r-2) (c:=beta-2) (by omega) (by omega)
    simpa only [Int.mul_one] using h
  have he : (alpha-2)*(b*s-beta)+(beta-2)*(a*r-2) =
      b*alpha*s+a*beta*r-alpha*beta-(2*b*s+2*a*r-4) := by
    simp only [Int.mul_sub, Int.sub_mul, Int.mul_assoc]
    have hba : alpha*(b*s)=b*(alpha*s) := by ac_rfl
    have hab : beta*(a*r)=a*(beta*r) := by ac_rfl
    rw [hba, hab, Int.mul_comm beta 2]
    omega
  omega

/-- Integer squared form of the exact 4 sqrt(n)-5 bound. -/
theorem squared_bound (x y n D : Int)
    (hx : 0 <= x) (hy : 0 <= y) (hn : n=x*y)
    (hD : 0 <= D+5) (h : 2*x+2*y <= D+5) :
    16*n <= (D+5)*(D+5) := by
  have hd : 0 <= (x-y)*(x-y) := by
    by_cases h : 0 <= x-y
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  have h1 : 0 <= 2*x+2*y := by omega
  have h2 := Int.mul_le_mul_of_nonneg_right h h1
  have h3 := Int.mul_le_mul_of_nonneg_left h hD
  have he1 : (x-y)*(x-y)=x*x+y*y-2*(x*y) := by
    simp only [Int.mul_sub, Int.sub_mul]
    rw [Int.mul_comm y x]
    omega
  have he2 : (2*x+2*y)*(2*x+2*y)=4*(x*x+y*y+2*(x*y)) := by
    simp only [Int.mul_add, Int.add_mul, Int.mul_assoc]
    have hxx : 2*(x*(2*x))=4*(x*x) := by calc
      _ = (2*2)*(x*x) := by ac_rfl
      _ = _ := by rfl
    have hyy : 2*(y*(2*y))=4*(y*y) := by calc
      _ = (2*2)*(y*y) := by ac_rfl
      _ = _ := by rfl
    have hxy : 2*(x*(2*y))=4*(x*y) := by calc
      _ = (2*2)*(x*y) := by ac_rfl
      _ = _ := by rfl
    have hyx : 2*(y*(2*x))=4*(x*y) := by calc
      _ = (2*2)*(x*y) := by ac_rfl
      _ = _ := by rfl
    have h8 : 4*(2*(x*y))=8*(x*y) := by rw [← Int.mul_assoc]; rfl
    rw [hxx,hyy,hxy,hyx,h8]
    omega
  omega

#print axioms monotone_deficit
#print axioms pay_excess
#print axioms squared_bound
end TensorDeficit82
