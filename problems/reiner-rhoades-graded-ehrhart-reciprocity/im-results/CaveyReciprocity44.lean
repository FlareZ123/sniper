import Std

/- Arithmetic certificates for the exact closed and interior vanishing-order
   dimensions of P = conv((0,0),(7,56),(-45,30)). The linear-algebra bridge
   and generating-series summations are proved in the accompanying manuscript.
   All residues are certified by kernel reduction; unbounded indices by omega. -/
namespace Cavey44

def lower (inside : Bool) (i : Int) : Int :=
  if 0 ≤ i then 8*i else if inside then (-2*i)/3 else (-2*i+2)/3

def upper (h i : Int) : Int := (h+i)/2

def left (inside : Bool) (h : Int) : Int :=
  3*(h/7) + (if (if inside then 1 else 3) ≤ h%7 then 1 else 0) +
  (if (if inside then 4 else 6) ≤ h%7 then 1 else 0)

def right (h : Int) : Int := h/15

def cols (inside : Bool) (h : Int) : Int := left inside h + right h + 1

/-- Exact column support for arbitrary nonnegative h and integer column i. -/
theorem column_interval (inside : Bool) (h i : Int) (hh : 0 ≤ h) :
    lower inside i ≤ upper h i ↔ -left inside h ≤ i ∧ i ≤ right h := by
  cases inside <;> simp only [lower,upper,left,right,Bool.false_eq_true,ite_false,ite_true]
  all_goals split <;> split <;> split <;> omega

/-- No columns remain once erosion makes h negative. -/
theorem column_empty (inside : Bool) (h i : Int) (hh : h < 0) :
    upper h i < lower inside i := by
  cases inside <;> simp only [lower,upper,Bool.false_eq_true,ite_false,ite_true]
  all_goals split <;> omega

/-- The closed triangle inequalities are exactly the literal integer columns. -/
theorem closed_literal (m i j : Int) :
    (0 ≤ 3*j+2*i ∧ 0 ≤ j-8*i ∧ 2*j ≤ i+105*m) ↔
    lower false i ≤ j ∧ j ≤ upper (105*m) i := by
  unfold lower upper
  simp only [Bool.false_eq_true,ite_false]
  split <;> omega

/-- The translated interior (j -> j-1) has floor, not ceiling, on the left. -/
theorem interior_literal (m i j : Int) :
    (0 < 3*(j+1)+2*i ∧ 0 < (j+1)-8*i ∧ 2*(j+1) < i+105*m) ↔
    lower true i ≤ j ∧ j ≤ upper (105*m-3) i := by
  unfold lower upper
  simp only [ite_true]
  split <;> omega

/-- Erosion by one factor y-1 subtracts two from h. -/
theorem erosion (h i : Int) : upper (h-2) i = upper h i - 1 := by
  unfold upper; omega

/-- Raw column-count formula, extended to negative h for residue arithmetic. -/
theorem cols_shift (inside : Bool) (h k : Int) :
    cols inside (h+105*k) = cols inside h + 52*k := by
  cases inside <;> simp only [cols,left,right,Bool.false_eq_true,ite_false,ite_true]
  all_goals split <;> split <;> split <;> split <;> omega

def dc (s : Int) : Int := cols false (-2*s) + s
def di (s : Int) : Int := cols true (-3-2*s) + s

theorem dc_period (s : Int) : dc s = dc (s%105)+s/105 := by
  unfold dc
  have he : -2*s = -2*(s%105)+105*(-2*(s/105)) := by omega
  rw [he,cols_shift]; omega

theorem di_period (s : Int) : di s = di (s%105)+s/105 := by
  unfold di
  have he : -3-2*s = -3-2*(s%105)+105*(-2*(s/105)) := by omega
  rw [he,cols_shift]; omega

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem closed_residues : ∀ r : Fin 105,
    -1 ≤ dc r.val ∧ dc r.val ≤ 1 ∧
    (dc r.val = -1 ↔ r.val = 1 ∨ r.val = 8) := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem interior_residues : ∀ r : Fin 105,
    -1 ≤ di r.val ∧ di r.val ≤ 1 ∧
    (di r.val = 1 ↔ r.val = 96 ∨ r.val = 103) := by decide

theorem closed_first9 : (List.range 9).map (fun s : Nat => dc s) =
    [1,-1,0,0,0,0,0,1,-1] := by decide

theorem closed_bounds (s : Int) (hs : 0 ≤ s) :
    -1 ≤ dc s ∧ dc s ≤ s/105+1 ∧
    (9 ≤ s → 0 ≤ dc s) := by
  let r : Fin 105 := ⟨(s%105).toNat, by omega⟩
  have hr : (r.val : Int) = s%105 := by simp [r]; omega
  have h := closed_residues r
  rw [hr] at h
  have he := dc_period s
  rcases h with ⟨ha,hb,hc⟩
  refine ⟨by omega,by omega,?_⟩
  intro hs9
  by_cases hk : s/105 = 0
  · have hn : r.val ≠ 1 ∧ r.val ≠ 8 := by omega
    have hc' : dc (s%105) ≠ -1 := by
      intro h; exact (hc.mp h).elim hn.1 hn.2
    omega
  · omega

theorem interior_bounds (s : Int) (hs : 0 ≤ s) :
    -1 ≤ di s ∧ di s ≤ s/105+1 ∧
    (s < 105 ∧ s ≠ 96 ∧ s ≠ 103 → di s ≤ 0) := by
  let r : Fin 105 := ⟨(s%105).toNat, by omega⟩
  have hr : (r.val : Int) = s%105 := by simp [r]; omega
  have h := interior_residues r
  rw [hr] at h
  have he := di_period s
  rcases h with ⟨ha,hb,hc⟩
  refine ⟨by omega,by omega,?_⟩
  intro hs'
  have hn : r.val ≠ 96 ∧ r.val ≠ 103 := by omega
  have hc' : di (s%105) ≠ 1 := by
    intro h; exact (hc.mp h).elim hn.1 hn.2
  omega

theorem interior_two_spikes : di 96 = 1 ∧ di 103 = 1 ∧
    di 97 = -1 ∧ di 104 = -1 := by decide

/-- Literal relation of raw column counts to each order-boundary slack. -/
theorem closed_slack (m s : Int) :
    cols false (105*m-2*s)+s-52*m = dc s := by
  unfold dc
  rw [show 105*m-2*s = -2*s+105*m by omega, cols_shift]
  omega

theorem interior_slack (m s : Int) :
    cols true (105*m-3-2*s)+s-52*m = di s := by
  unfold di
  rw [show 105*m-3-2*s = -3-2*s+105*m by omega, cols_shift]
  omega

/-- Each column count suffices for all degrees below the two critical levels. -/
theorem closed_low (m d s : Int) (hd : d ≤ 52*m-1) (hs : 0 ≤ s) :
    d-s ≤ cols false (105*m-2*s) := by
  have h := (closed_bounds s hs).1
  have he := closed_slack m s
  omega

theorem interior_low (m d s : Int) (hd : d ≤ 52*m-1) (hs : 0 ≤ s) :
    d-s ≤ cols true (105*m-3-2*s) := by
  have h := (interior_bounds s hs).1
  have he := interior_slack m s
  omega

/-- The high-order band can divide through 105k consecutive vertical factors. -/
theorem high_divides (inside : Bool) (m k s : Int) (hs : 0 ≤ s)
    (hk : s < 105*k) :
    cols inside (105*m-(if inside then 3 else 0)-2*s) ≤ 52*m+k-s := by
  cases inside
  · simp only [Bool.false_eq_true,ite_false,Int.sub_zero]
    have h := (closed_bounds s hs).2.1
    have he := closed_slack m s
    omega
  · simp only [ite_true]
    have h := (interior_bounds s hs).2.1
    have he := interior_slack m s
    omega

/-- Specific 3-column obstruction data: two adjacent leftmost singleton columns
    at the same height, and the rightmost singleton at a different height. -/
def triple (inside : Bool) (h d a b : Int) : Prop :=
  let L := -left inside h
  let R := right h
  R-L = d ∧ 2 ≤ d ∧
  lower inside L = a ∧ upper h L = a ∧
  lower inside (L+1) = a ∧ upper h (L+1) = a ∧
  lower inside R = b ∧ upper h R = b ∧ a ≠ b

theorem closed_pair0 (m : Int) (hm : 1 ≤ m) :
    triple false (105*m) (52*m) (30*m) (56*m) := by
  unfold triple
  simp only [left,right,lower,upper,Bool.false_eq_true,ite_false]
  repeat' (first | split | constructor)
  all_goals omega

theorem closed_pair7 (m : Int) (hm : 1 ≤ m) :
    triple false (105*m-14) (52*m-7) (30*m-4) (56*m-8) := by
  unfold triple
  simp only [left,right,lower,upper,Bool.false_eq_true,ite_false]
  repeat' (first | split | constructor)
  all_goals omega

theorem interior_pair96 (m : Int) (hm : 2 ≤ m) :
    triple true (105*m-195) (52*m-96) (30*m-56) (56*m-104) := by
  unfold triple
  simp only [left,right,lower,upper,ite_true]
  repeat' (first | split | constructor)
  all_goals omega

theorem interior_pair103 (m : Int) (hm : 3 ≤ m) :
    triple true (105*m-209) (52*m-103) (30*m-60) (56*m-112) := by
  unfold triple
  simp only [left,right,lower,upper,ite_true]
  repeat' (first | split | constructor)
  all_goals omega

theorem interior_m2_last (i j : Int) :
    (lower true i ≤ j ∧ j ≤ upper 1 i) ↔ ((i = -1 ∨ i = 0) ∧ j = 0) := by
  unfold lower upper
  simp only [ite_true]
  split <;> omega

/-- The pair lemma's three coefficient equations force the leading scalar zero.
    Integer version also holds over every characteristic-zero field by division. -/
theorem pair_obstruction (a b d alpha beta gamma : Int) (hne : a ≠ b)
    (h0 : beta = -a*alpha) (h1 : gamma = b*alpha)
    (h2 : -(d-1)*beta + gamma = a*d*alpha) : alpha = 0 := by
  have hz : (b-a)*alpha = 0 := by grind
  rcases Int.mul_eq_zero.mp hz with h | h
  · omega
  · exact h

/-- Exact polynomial arithmetic for the closed and interior order dimensions. -/
def pc (r : Int) : Int := 13*r^2-2*r+1
def pi (r : Int) : Int := 13*r^2-50*r+49

theorem closed_dim (m : Int) :
    2*pc m = 2*(1365*m^2+24*m+1)-(52*m)*(52*m+1) := by grind [pc,pi]

theorem interior_dim (m : Int) :
    2*pi m = 2*(1365*(m-2)^2-24*(m-2)+1)-(52*(m-2)-1)*(52*(m-2)) := by grind [pc,pi]

theorem closed_diff (r : Int) : pc r - pc (r-2) = 52*r-56 := by grind [pc,pi]

theorem interior_diff (r : Int) : pi r - pi (r-2) = 52*r-152 := by grind [pc,pi]

theorem small_dims : pc 0 = 1 ∧ pc 1 = 12 ∧ pi 2 = 1 ∧ pi 3 = 16 := by decide

/-- After multiplication by (1-z)^2(1-q*z^2), the nonzero discrepancy
    equals q*z^2*(q-1)*(1-z)^2. This is the literal Laurent-series identity
    after summing the closed/interior coefficient formulas in the manuscript. -/
theorem reciprocity_defect (q z : Int) :
    (52*q*z - q*(48*z*(1-z)-12*z*(1-z)^2))*(1-q*z^2) +
    q^2*z^2*(1+z)^2*(1+12*z) - q*(z^4+10*z^3+25*z^2+16*z) =
    q*z^2*(q-1)*(1-z)^2 := by grind

#print axioms column_interval
#print axioms column_empty
#print axioms closed_literal
#print axioms interior_literal
#print axioms closed_bounds
#print axioms interior_bounds
#print axioms high_divides
#print axioms closed_pair0
#print axioms closed_pair7
#print axioms interior_pair96
#print axioms interior_pair103
#print axioms interior_m2_last
#print axioms pair_obstruction
#print axioms closed_dim
#print axioms interior_dim
#print axioms reciprocity_defect
end Cavey44
