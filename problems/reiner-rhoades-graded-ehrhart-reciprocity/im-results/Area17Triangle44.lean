import Std

/- Arithmetic for P = conv((0,0),(1,0),(-3,17)). -/
namespace Area17Triangle44

def lower (inside : Bool) (i : Int) : Int :=
  if 0 ≤ i then 0 else if inside then (-17*i)/3 else (-17*i+2)/3

def upper (h i : Int) : Int := (h-17*i)/4

def left (inside : Bool) (h : Int) : Int :=
  3*(h/17) + (if (if inside then 3 else 7) ≤ h%17 then 1 else 0) +
  (if (if inside then 10 else 14) ≤ h%17 then 1 else 0)

def right (h : Int) : Int := h/17

def cols (inside : Bool) (h : Int) : Int := left inside h + right h + 1

theorem column_interval (inside : Bool) (h i : Int) (hh : 0 ≤ h) :
    lower inside i ≤ upper h i ↔ -left inside h ≤ i ∧ i ≤ right h := by
  cases inside <;> simp only [lower,upper,left,right,Bool.false_eq_true,ite_false,ite_true]
  all_goals
    have hmod : (-i) % 3 = 0 ∨ (-i) % 3 = 1 ∨ (-i) % 3 = 2 := by omega
    rcases hmod with hmod | hmod | hmod
    all_goals split <;> split <;> split <;> omega

theorem column_empty (inside : Bool) (h i : Int) (hh : h < 0) :
    upper h i < lower inside i := by
  cases inside <;> simp only [lower,upper,Bool.false_eq_true,ite_false,ite_true]
  all_goals split <;> omega

theorem closed_literal (m i j : Int) :
    (0 ≤ 3*j+17*i ∧ 0 ≤ j ∧ 4*j ≤ 17*m-17*i) ↔
    lower false i ≤ j ∧ j ≤ upper (17*m) i := by
  unfold lower upper
  simp only [Bool.false_eq_true,ite_false]
  split <;> omega

theorem interior_literal (m i j : Int) :
    (0 < 3*(j+1)+17*i ∧ 0 < j+1 ∧ 4*(j+1) < 17*m-17*i) ↔
    lower true i ≤ j ∧ j ≤ upper (17*m-5) i := by
  unfold lower upper
  simp only [ite_true]
  split <;> omega

theorem erosion (h i : Int) : upper (h-4) i = upper h i - 1 := by
  unfold upper; omega

theorem cols_shift (inside : Bool) (h k : Int) :
    cols inside (h+17*k) = cols inside h + 4*k := by
  cases inside <;> simp only [cols,left,right,Bool.false_eq_true,ite_false,ite_true]
  all_goals split <;> split <;> split <;> split <;> omega

def dc (s : Int) : Int := cols false (-4*s) + s
def di (s : Int) : Int := cols true (-5-4*s) + s

theorem dc_period (s : Int) : dc s = dc (s%17)+s/17 := by
  unfold dc
  have he : -4*s = -4*(s%17)+17*(-4*(s/17)) := by omega
  rw [he,cols_shift]; omega

theorem di_period (s : Int) : di s = di (s%17)+s/17 := by
  unfold di
  have he : -5-4*s = -5-4*(s%17)+17*(-4*(s/17)) := by omega
  rw [he,cols_shift]; omega

theorem closed_residues : ∀ r : Fin 17,
    -1 ≤ dc r.val ∧ dc r.val ≤ 1 ∧ (dc r.val = -1 ↔ r.val = 1) := by decide

theorem interior_residues : ∀ r : Fin 17,
    -1 ≤ di r.val ∧ di r.val ≤ 1 ∧ (di r.val = 1 ↔ r.val = 15) := by decide

theorem closed_pair_slacks : dc 0 = 1 ∧ dc 1 = -1 := by decide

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
    -1 ≤ di s ∧ di s ≤ s/17+1 ∧
    (s < 17 ∧ s ≠ 15 → di s ≤ 0) := by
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

theorem interior_spike : di 15 = 1 ∧ di 16 = -1 := by decide

theorem closed_slack (m s : Int) : cols false (17*m-4*s)+s-4*m = dc s := by
  unfold dc
  rw [show 17*m-4*s = -4*s+17*m by omega, cols_shift]
  omega

theorem interior_slack (m s : Int) : cols true (17*m-5-4*s)+s-4*m = di s := by
  unfold di
  rw [show 17*m-5-4*s = -5-4*s+17*m by omega, cols_shift]
  omega

theorem closed_low (m d s : Int) (hd : d ≤ 4*m-1) (hs : 0 ≤ s) :
    d-s ≤ cols false (17*m-4*s) := by
  have h := (closed_bounds s hs).1
  have he := closed_slack m s
  omega

theorem interior_low (m d s : Int) (hd : d ≤ 4*m-1) (hs : 0 ≤ s) :
    d-s ≤ cols true (17*m-5-4*s) := by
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

def triple (inside : Bool) (h d a a1 b : Int) : Prop :=
  let L := -left inside h
  let R := right h
  R-L = d ∧ 2 ≤ d ∧
  lower inside L = a ∧ upper h L = a ∧
  lower inside (L+1) = a1 ∧ upper h (L+1) = a1 ∧
  lower inside R = b ∧ upper h R = b ∧ b-a ≠ d*(a1-a)

theorem closed_pair0 (m : Int) (hm : 1 ≤ m) :
    triple false (17*m) (4*m) (17*m) (17*m-5) 0 := by
  unfold triple
  simp only [left,right,lower,upper,Bool.false_eq_true,ite_false]
  repeat' (first | split | constructor)
  all_goals first | omega | grind

theorem interior_pair15 (m : Int) (hm : 5 ≤ m) :
    triple true (17*m-65) (4*m-15) (17*m-63) (17*m-68) 0 := by
  unfold triple
  simp only [left,right,lower,upper,ite_true]
  repeat' (first | split | constructor)
  all_goals first | omega | grind

theorem interior_m4_last (i j : Int) :
    (lower true i ≤ j ∧ j ≤ upper 3 i) ↔ ((i = -1 ∧ j = 5) ∨ (i = 0 ∧ j = 0)) := by
  unfold lower upper
  simp only [ite_true]
  split <;> omega

-- Twice the critical-order dimensions and Ehrhart counts.
def pc2 (r : Int) : Int := r^2-r+2
def pi2 (r : Int) : Int := r^2-7*r+14

theorem closed_dim (m : Int) :
    pc2 m = (17*m^2+3*m+2)-(4*m)*(4*m+1) := by grind [pc2]

theorem interior_dim (m : Int) :
    pi2 m = (17*(m-4)^2-3*(m-4)+2)-(4*(m-4)-1)*(4*(m-4)) := by grind [pi2]

theorem closed_diff (r : Int) : pc2 r - pc2 (r-4) = 2*(4*r-10) := by grind [pc2]

theorem interior_diff (r : Int) : pi2 r - pi2 (r-4) = 2*(4*r-22) := by grind [pi2]

theorem small_dims : pc2 0 = 2 ∧ pc2 1 = 2 ∧ pc2 2 = 4 ∧ pc2 3 = 8 ∧
    pi2 4 = 2 ∧ pi2 5 = 4 ∧ pi2 6 = 8 ∧ pi2 7 = 14 := by decide

theorem last_low (m : Int) :
    (17*m^2-3*m+2)-(4*m-1)*(4*m)-pi2 m = 2*(4*m-6) := by grind [pi2]

theorem reciprocity_defect (q z : Int) :
    (4*q*z - q*(6*z*(1-z)-(4*z+2*z^2+z^3)*(1-z)^2))*(1-q*z^4) +
    q^2*(z^4+z^6+z^7+z^9) - q*(z^6-z^5+z^4+z^3+2*z) =
    q*z^4*(q-1)*(1-z)^2 := by grind

#print axioms column_interval
#print axioms column_empty
#print axioms closed_literal
#print axioms interior_literal
#print axioms closed_bounds
#print axioms interior_bounds
#print axioms high_divides
#print axioms closed_pair0
#print axioms interior_pair15
#print axioms interior_m4_last
#print axioms closed_dim
#print axioms interior_dim
#print axioms last_low
#print axioms reciprocity_defect
end Area17Triangle44
