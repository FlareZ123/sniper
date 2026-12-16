import Std

/- Arithmetic for P = conv((0,0),(1,7),(-5,4)), a smaller
   counterexample to Reiner--Rhoades graded Ehrhart reciprocity. -/
namespace SmallTriangle44

def lower (inside : Bool) (i : Int) : Int :=
  if 0 ≤ i then 7*i else if inside then (-4*i)/5 else (-4*i+4)/5

def upper (h i : Int) : Int := (h+i)/2

def left (inside : Bool) (h : Int) : Int :=
  5*(h/13)+(h%13+(if inside then 2 else 0))/3

def right (h : Int) : Int := h/13

def cols (inside : Bool) (h : Int) : Int := left inside h + right h + 1

theorem column_interval (inside : Bool) (h i : Int) (hh : 0 ≤ h) :
    lower inside i ≤ upper h i ↔ -left inside h ≤ i ∧ i ≤ right h := by
  cases inside <;> simp only [lower,upper,left,right,Bool.false_eq_true,ite_false,ite_true,Int.add_zero]
  all_goals split <;> omega

theorem column_empty (inside : Bool) (h i : Int) (hh : h < 0) :
    upper h i < lower inside i := by
  cases inside <;> simp only [lower,upper,Bool.false_eq_true,ite_false,ite_true]
  all_goals split <;> omega

theorem closed_literal (m i j : Int) :
    (0 ≤ 5*j+4*i ∧ 0 ≤ j-7*i ∧ 2*j ≤ i+13*m) ↔
    lower false i ≤ j ∧ j ≤ upper (13*m) i := by
  unfold lower upper
  simp only [Bool.false_eq_true,ite_false]
  split <;> omega

theorem interior_literal (m i j : Int) :
    (0 < 5*(j+1)+4*i ∧ 0 < (j+1)-7*i ∧ 2*(j+1) < i+13*m) ↔
    lower true i ≤ j ∧ j ≤ upper (13*m-3) i := by
  unfold lower upper
  simp only [ite_true]
  split <;> omega

theorem erosion (h i : Int) : upper (h-2) i = upper h i - 1 := by
  unfold upper; omega

theorem cols_shift (inside : Bool) (h k : Int) :
    cols inside (h+13*k) = cols inside h + 6*k := by
  cases inside <;> simp only [cols,left,right,Bool.false_eq_true,ite_false,ite_true]
  all_goals omega

def dc (s : Int) : Int := cols false (-2*s) + s
def di (s : Int) : Int := cols true (-3-2*s) + s

theorem dc_period (s : Int) : dc s = dc (s%13)+s/13 := by
  unfold dc
  have he : -2*s = -2*(s%13)+13*(-2*(s/13)) := by omega
  rw [he,cols_shift]; omega

theorem di_period (s : Int) : di s = di (s%13)+s/13 := by
  unfold di
  have he : -3-2*s = -3-2*(s%13)+13*(-2*(s/13)) := by omega
  rw [he,cols_shift]; omega

theorem closed_residues : ∀ r : Fin 13,
    -1 ≤ dc r.val ∧ dc r.val ≤ 1 ∧
    (dc r.val = -1 ↔ r.val = 1) := by decide

theorem interior_residues : ∀ r : Fin 13,
    -1 ≤ di r.val ∧ di r.val ≤ 1 ∧
    (di r.val = 1 ↔ r.val = 11) := by decide

theorem closed_pair_slacks : dc 0 = 1 ∧ dc 1 = -1 := by decide

theorem closed_bounds (s : Int) (hs : 0 ≤ s) :
    -1 ≤ dc s ∧ dc s ≤ s/13+1 ∧ (2 ≤ s → 0 ≤ dc s) := by
  let r : Fin 13 := ⟨(s%13).toNat, by omega⟩
  have hr : (r.val : Int) = s%13 := by simp [r]; omega
  have h := closed_residues r
  rw [hr] at h
  have he := dc_period s
  rcases h with ⟨ha,hb,hc⟩
  refine ⟨by omega,by omega,?_⟩
  intro hs2
  by_cases hk : s/13 = 0
  · have hn : r.val ≠ 1 := by omega
    have hc' : dc (s%13) ≠ -1 := by
      intro h; exact hn (hc.mp h)
    omega
  · omega

theorem interior_bounds (s : Int) (hs : 0 ≤ s) :
    -1 ≤ di s ∧ di s ≤ s/13+1 ∧
    (s < 13 ∧ s ≠ 11 → di s ≤ 0) := by
  let r : Fin 13 := ⟨(s%13).toNat, by omega⟩
  have hr : (r.val : Int) = s%13 := by simp [r]; omega
  have h := interior_residues r
  rw [hr] at h
  have he := di_period s
  rcases h with ⟨ha,hb,hc⟩
  refine ⟨by omega,by omega,?_⟩
  intro hs'
  have hn : r.val ≠ 11 := by omega
  have hc' : di (s%13) ≠ 1 := by
    intro h; exact hn (hc.mp h)
  omega

theorem interior_spike : di 11 = 1 ∧ di 12 = -1 := by decide

theorem closed_slack (m s : Int) :
    cols false (13*m-2*s)+s-6*m = dc s := by
  unfold dc
  rw [show 13*m-2*s = -2*s+13*m by omega, cols_shift]
  omega

theorem interior_slack (m s : Int) :
    cols true (13*m-3-2*s)+s-6*m = di s := by
  unfold di
  rw [show 13*m-3-2*s = -3-2*s+13*m by omega, cols_shift]
  omega

theorem closed_low (m d s : Int) (hd : d ≤ 6*m-1) (hs : 0 ≤ s) :
    d-s ≤ cols false (13*m-2*s) := by
  have h := (closed_bounds s hs).1
  have he := closed_slack m s
  omega

theorem interior_low (m d s : Int) (hd : d ≤ 6*m-1) (hs : 0 ≤ s) :
    d-s ≤ cols true (13*m-3-2*s) := by
  have h := (interior_bounds s hs).1
  have he := interior_slack m s
  omega

theorem high_divides (inside : Bool) (m k s : Int) (hs : 0 ≤ s)
    (hk : s < 13*k) :
    cols inside (13*m-(if inside then 3 else 0)-2*s) ≤ 6*m+k-s := by
  cases inside
  · simp only [Bool.false_eq_true,ite_false,Int.sub_zero]
    have h := (closed_bounds s hs).2.1
    have he := closed_slack m s
    omega
  · simp only [ite_true]
    have h := (interior_bounds s hs).2.1
    have he := interior_slack m s
    omega

def triple (inside : Bool) (h d a b : Int) : Prop :=
  let L := -left inside h
  let R := right h
  R-L = d ∧ 2 ≤ d ∧
  lower inside L = a ∧ upper h L = a ∧
  lower inside (L+1) = a ∧ upper h (L+1) = a ∧
  lower inside R = b ∧ upper h R = b ∧ a ≠ b

theorem closed_pair0 (m : Int) (hm : 1 ≤ m) :
    triple false (13*m) (6*m) (4*m) (7*m) := by
  unfold triple
  simp only [left,right,lower,upper,Bool.false_eq_true,ite_false]
  repeat' (first | split | constructor)
  all_goals omega

theorem interior_pair11 (m : Int) (hm : 3 ≤ m) :
    triple true (13*m-25) (6*m-11) (4*m-8) (7*m-14) := by
  unfold triple
  simp only [left,right,lower,upper,ite_true]
  repeat' (first | split | constructor)
  all_goals omega

theorem interior_m2_last (i j : Int) :
    (lower true i ≤ j ∧ j ≤ upper 1 i) ↔ ((i = -1 ∨ i = 0) ∧ j = 0) := by
  unfold lower upper
  simp only [ite_true]
  split <;> omega

-- Twice the critical-order dimensions and Ehrhart counts, avoiding fractions.
def pc2 (r : Int) : Int := 3*r^2-r+2
def pi2 (r : Int) : Int := 3*r^2-11*r+12

theorem closed_dim (m : Int) :
    pc2 m = (39*m^2+5*m+2)-(6*m)*(6*m+1) := by grind [pc2]

theorem interior_dim (m : Int) :
    pi2 m = (39*(m-2)^2-5*(m-2)+2)-(6*(m-2)-1)*(6*(m-2)) := by grind [pi2]

theorem closed_diff (r : Int) : pc2 r - pc2 (r-2) = 2*(6*r-7) := by grind [pc2]

theorem interior_diff (r : Int) : pi2 r - pi2 (r-2) = 2*(6*r-17) := by grind [pi2]

theorem small_dims : pc2 0 = 2 ∧ pc2 1 = 4 ∧ pi2 2 = 2 ∧ pi2 3 = 6 := by decide

theorem reciprocity_defect (q z : Int) :
    (6*q*z - q*(5*z*(1-z)-2*z*(1-z)^2))*(1-q*z^2) +
    q^2*z^2*(1+z)*(1+2*z^2) - q*(z^4+2*z^2+3*z) =
    q*z^2*(q-1)*(1-z)^2 := by grind

#print axioms column_interval
#print axioms column_empty
#print axioms closed_literal
#print axioms interior_literal
#print axioms closed_bounds
#print axioms interior_bounds
#print axioms high_divides
#print axioms closed_pair0
#print axioms interior_pair11
#print axioms interior_m2_last
#print axioms closed_dim
#print axioms interior_dim
#print axioms reciprocity_defect
end SmallTriangle44
