import Std
namespace Area17Agent115

def lower (inside : Bool) (i : Int) : Int :=
  if i < 0 then -4*i else if inside then (5*i)/3 else (5*i+2)/3
def upper (h i : Int) : Int := (h+i)/4
def left (h : Int) : Int := h/17
def right (inside : Bool) (h : Int) : Int :=
  3*(h/17) + (if h%17 ≥ (if inside then 3 else 7) then 1 else 0)
           + (if h%17 ≥ (if inside then 10 else 14) then 1 else 0)
def cols (inside : Bool) (h : Int) : Int := left h + right inside h + 1

theorem column_interval (inside : Bool) (h i : Int) (hh : 0 ≤ h) :
    lower inside i ≤ upper h i ↔ -left h ≤ i ∧ i ≤ right inside h := by
  cases inside <;> simp only [lower,upper,left,right,Bool.false_eq_true,ite_false,ite_true]
  all_goals repeat' (first | split | omega)

theorem column_empty (inside : Bool) (h i : Int) (hh : h < 0) :
    upper h i < lower inside i := by
  cases inside <;> simp only [lower,upper,Bool.false_eq_true,ite_false,ite_true]
  all_goals split <;> by_cases he : i = 0 <;> omega

theorem closed_literal (m i j : Int) :
    (0 ≤ j+4*i ∧ 0 ≤ 3*j-5*i ∧ 4*j ≤ i+17*m) ↔
    lower false i ≤ j ∧ j ≤ upper (17*m) i := by
  unfold lower upper
  simp only [Bool.false_eq_true,ite_false]
  split <;> omega

theorem interior_literal (m i j : Int) :
    (0 < j+1+4*i ∧ 0 < 3*(j+1)-5*i ∧ 4*(j+1) < i+17*m) ↔
    lower true i ≤ j ∧ j ≤ upper (17*m-5) i := by
  unfold lower upper
  simp only [ite_true]
  split <;> omega

theorem erosion (h i : Int) : upper (h-4) i = upper h i - 1 := by
  unfold upper; omega

theorem cols_shift (inside : Bool) (h k : Int) :
    cols inside (h+17*k) = cols inside h + 4*k := by
  have hr : (h+17*k)%17=h%17 := by omega
  have hq : (h+17*k)/17=h/17+k := by omega
  simp only [cols,left,right,hr,hq]
  omega

def dc (s : Int) : Int := cols false (-4*s) + s
def di (s : Int) : Int := cols true (-5-4*s) + s
theorem dc_period (s : Int) : dc s = dc (s%17)+s/17 := by
  unfold dc
  rw [show -4*s = -4*(s%17)+17*(-4*(s/17)) by omega, cols_shift]
  omega

theorem di_period (s : Int) : di s = di (s%17)+s/17 := by
  unfold di
  rw [show -5-4*s = -5-4*(s%17)+17*(-4*(s/17)) by omega, cols_shift]
  omega

theorem closed_residues : ∀ r : Fin 17,
    -1 ≤ dc r.val ∧ dc r.val ≤ 1 ∧
    (dc r.val = -1 ↔ r.val = 1) := by decide
theorem interior_residues : ∀ r : Fin 17,
    -1 ≤ di r.val ∧ di r.val ≤ 1 ∧
    (di r.val = 1 ↔ r.val = 15) := by decide
theorem spikes : dc 0 = 1 ∧ dc 1 = -1 ∧ di 15 = 1 ∧ di 16 = -1 := by decide

theorem closed_bounds (s : Int) (hs : 0 ≤ s) :
    -1 ≤ dc s ∧ dc s ≤ s/17+1 ∧ (2 ≤ s → 0 ≤ dc s) := by
  let r : Fin 17 := ⟨(s%17).toNat, by omega⟩
  have hr : (r.val : Int) = s%17 := by simp [r]; omega
  have h := closed_residues r
  rw [hr] at h
  have he := dc_period s
  rcases h with ⟨ha,hb,hc⟩
  refine ⟨by omega,by omega,?_⟩
  intro hs2
  by_cases hk : s/17 = 0
  · have hn : r.val ≠ 1 := by omega
    have hc' : dc (s%17) ≠ -1 := by
      intro h; exact hn (hc.mp h)
    omega
  · omega

theorem interior_bounds (s : Int) (hs : 0 ≤ s) :
    -1 ≤ di s ∧ di s ≤ s/17+1 ∧ (s < 15 → di s ≤ 0) := by
  let r : Fin 17 := ⟨(s%17).toNat, by omega⟩
  have hr : (r.val : Int) = s%17 := by simp [r]; omega
  have h := interior_residues r
  rw [hr] at h
  have he := di_period s
  rcases h with ⟨ha,hb,hc⟩
  refine ⟨by omega,by omega,?_⟩
  intro hs'
  have hn : r.val ≠ 15 := by omega
  have hc' : di (s%17) ≠ 1 := by
    intro h; exact hn (hc.mp h)
  omega

theorem closed_slack (m s : Int) :
    cols false (17*m-4*s)+s-4*m = dc s := by
  unfold dc
  rw [show 17*m-4*s = -4*s+17*m by omega, cols_shift]
  omega
theorem interior_slack (m s : Int) :
    cols true (17*m-5-4*s)+s-4*m = di s := by
  unfold di
  rw [show 17*m-5-4*s = -5-4*s+17*m by omega, cols_shift]
  omega
theorem low (inside : Bool) (m d s : Int) (hd : d ≤ 4*m-1) (hs : 0 ≤ s) :
    d-s ≤ cols inside (17*m-(if inside then 5 else 0)-4*s) := by
  cases inside
  · simp only [Bool.false_eq_true,ite_false,Int.sub_zero]
    have h := (closed_bounds s hs).1
    have he := closed_slack m s
    omega
  · simp only [ite_true]
    have h := (interior_bounds s hs).1
    have he := interior_slack m s
    omega

theorem high_divides (inside : Bool) (m k s : Int) (hs : 0 ≤ s)
    (hk : s < 17*k) :
    cols inside (17*m-(if inside then 5 else 0)-4*s) ≤ 4*m+k-s := by
  cases inside
  · simp only [Bool.false_eq_true,ite_false,Int.sub_zero]
    have h := (closed_bounds s hs).2.1
    have he := closed_slack m s
    omega
  · simp only [ite_true]
    have h := (interior_bounds s hs).2.1
    have he := interior_slack m s
    omega

def singleton (inside : Bool) (h i j : Int) : Prop :=
  lower inside i = j ∧ upper h i = j

theorem closed_triple (m : Int) (hm : 1 ≤ m) :
    right false (17*m) + left (17*m) = 4*m ∧
    singleton false (17*m) (-m) (4*m) ∧
    singleton false (17*m) (3*m-1) (5*m-1) ∧
    singleton false (17*m) (3*m) (5*m) := by
  simp only [right,left,singleton,lower,upper,Bool.false_eq_true,ite_false]
  repeat' (first | split | constructor)
  all_goals omega

theorem interior_triple (r : Int) (hr : 1 ≤ r) :
    right true (17*r+3) + left (17*r+3) = 4*r+1 ∧
    singleton true (17*r+3) (-r) (4*r) ∧
    singleton true (17*r+3) (3*r) (5*r) ∧
    singleton true (17*r+3) (3*r+1) (5*r+1) := by
  simp only [right,left,singleton,lower,upper,ite_true]
  repeat' (first | split | constructor)
  all_goals omega

-- Three singleton points are not on one affine line: the determinants.
theorem closed_noncollinear (r : Int) (hr : 1 ≤ r) :
    ((3*r-1)-(-r))*(5*r-4*r) - (3*r-(-r))*((5*r-1)-4*r) ≠ 0 := by
  have he : ((3*r-1)-(-r))*(5*r-4*r) - (3*r-(-r))*((5*r-1)-4*r) = 3*r := by grind
  omega

theorem interior_noncollinear (r : Int) (hr : 1 ≤ r) :
    (3*r-(-r))*((5*r+1)-4*r) - (3*r+1-(-r))*(5*r-4*r) ≠ 0 := by
  have he : (3*r-(-r))*((5*r+1)-4*r) - (3*r+1-(-r))*(5*r-4*r) = 3*r := by grind
  omega

theorem interior_m4_last (i j : Int) :
    (lower true i ≤ j ∧ j ≤ upper 3 i) ↔ ((i = 0 ∧ j = 0) ∨ (i = 1 ∧ j = 1)) := by
  unfold lower upper
  simp only [ite_true]
  split <;> omega

def pc2 (r : Int) : Int := r^2-r+2
def pi2 (r : Int) : Int := r^2-7*r+14
theorem closed_dim (m : Int) :
    pc2 m = (17*m^2+3*m+2)-(4*m)*(4*m+1) := by grind [pc2]
theorem interior_dim (m : Int) :
    pi2 m = (17*(m-4)^2-3*(m-4)+2)-(4*(m-4)-1)*(4*(m-4)) := by grind [pi2]
theorem closed_diff (r : Int) : pc2 r - pc2 (r-4) = 2*(4*r-10) := by grind [pc2]
theorem interior_diff (r : Int) : pi2 r - pi2 (r-4) = 2*(4*r-22) := by grind [pi2]
theorem interior_correction (m : Int) :
    (17*m^2-3*m+2)-(4*m-1)*(4*m)-pi2 m = 2*(4*m-6) := by grind [pi2]
theorem small_dims : pc2 0 = 2 ∧ pc2 1 = 2 ∧ pc2 2 = 4 ∧ pc2 3 = 8 ∧
    pi2 4 = 2 ∧ pi2 5 = 4 ∧ pi2 6 = 8 ∧ pi2 7 = 14 := by decide

-- Rational discrepancy after multiplying by (1-z)^2(1-q*z^4).
theorem reciprocity_defect (q z : Int) :
    (4*q*z - q*((2*z+4*z^2+5*z^3)*(1-z)^2 + 6*z^4*(1-z)))*(1-q*z^4)
      + q^2*z^4*(1+z+z^2+z^3)*(z^2-z+1)
      - q*(1+z+z^2+z^3)*(2-2*z+z^2)*z =
    q*z^4*(q-1)*(1-z)^2 := by grind

#print axioms column_interval
#print axioms column_empty
#print axioms closed_literal
#print axioms interior_literal
#print axioms closed_bounds
#print axioms interior_bounds
#print axioms low
#print axioms high_divides
#print axioms closed_triple
#print axioms interior_triple
#print axioms closed_noncollinear
#print axioms interior_noncollinear
#print axioms interior_m4_last
#print axioms closed_dim
#print axioms interior_dim
#print axioms closed_diff
#print axioms interior_diff
#print axioms interior_correction
#print axioms reciprocity_defect
end Area17Agent115
