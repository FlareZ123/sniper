import Std

namespace FourExterior31

-- Integer coordinates avoid spurious truncation in rank differences.
theorem left_three_long (r t j R : Int)
    (hj : j <= r-1) (hR : t-2 <= R) :
    2*r+t+1 <= 4*r+1-2*j+R := by omega

theorem right_three_long (r t j L : Int)
    (hj : j <= r-1) (hL : L <= 2) :
    2*r+t+1 <= 4*r+1-2*j+t-L := by omega

theorem cut_intersection (r t j i R L : Int)
    (hR : R <= t) (hL : 0 <= L)
    (hx : j = i+L) (hy : 4*r+1-j+R = 4*r+1-i+t) :
    R = t ∧ L = 0 ∧ j = i := by omega

theorem first_X_at_inner (r t j R : Int)
    (hj : j <= r-1) (hR : t-4 <= R)
    (hX : 4*r+1-2*j+R <= 2*r+t) : j = r-1 := by omega

theorem left_cut_label (r t j R u h : Int)
    (hj : j = r-1) (hR : t-u+1 <= R)
    (hh : h = 2*r+1-2*j+R) (hX : h <= t) :
    t+4-u <= h ∧ h <= t := by omega

-- The mixed prefix uses R=t-1; L jumps from 0 to 1 at j0.
-- It avoids the greedy left cut, since its R=t-1 cut occurs no
-- earlier than j0, and the R=t cut occurs exactly at j0.
theorem mixed_early_avoids_left (r t j j0 i R : Int)
    (hj : j < j0) (hi : j0 <= i)
    (hx : j = i) (hy : 4*r+1-j+t-1 = 4*r+1-i+R) : False := by omega

theorem mixed_late_avoids_left (r t j j0 i R : Int)
    (hj : j0 <= j) (hfirst : R = t → i = j0)
    (hx : j+1 = i) (hy : 4*r+1-j+t-1 = 4*r+1-i+R) : False := by
  have hR : R = t := by omega
  have hi := hfirst hR
  omega

theorem mixed_early_avoids_right (r t j i L : Int)
    (hL : 0 <= L) (hx : j = i+L)
    (hy : 4*r+1-j+t-1 = 4*r+1-i+t) : False := by omega

theorem mixed_late_avoids_right (r t j j0 i L : Int)
    (hj : j0 <= j) (hL : 0 <= L) (hfirst : L = 0 → i = j0)
    (hx : j+1 = i+L) (hy : 4*r+1-j+t-1 = 4*r+1-i+t) : False := by
  have hzero : L = 0 := by omega
  have hi := hfirst hzero
  omega

theorem mixed_prefix_long_exterior (r t j L : Int)
    (hj : j <= r-2) (hL : L <= 1) :
    j+L <= r-1 ∧ 2*r+t+1 <= 4*r+1-2*j+t-1-L := by omega

theorem mixed_last_edge (r t b c : Int)
    (hbc : b < c) (hc : c <= t+1) :
    b-1 <= c-2 ∧ c-2 <= t-1 ∧
    (r-1)+1 = r ∧ 4*r+1-(r-1)+(c-2) = 3*r+c := by omega

theorem replacement_coordinates (r h s : Int)
    (hs : 1 <= s) (hs2 : s <= 2) :
    (r-1)+s = r+(s-1) ∧ (r-1)+2*r+h = 3*r+(h-1) := by omega

theorem replacement_column (t u h : Int)
    (humin : u <= t+1) (hh : t+4-u <= h) (ht : h <= t) :
    2 <= h-1 ∧ t+2-u <= h-1 ∧ h-1 <= t+1 := by omega

abbrev Col := Bool × Bool

def rowMass : List Col → Nat
  | [] => 0
  | c::cs => (if c.1 then 1 else 0) + (if c.2 then 1 else 0) + rowMass cs

def emptyCount : List Col → Nat
  | [] => 0
  | c::cs => (if !c.1 && !c.2 then 1 else 0) + emptyCount cs

def doubleCount : List Col → Nat
  | [] => 0
  | c::cs => (if c.1 && c.2 then 1 else 0) + doubleCount cs

def ordered : List Col → Prop
  | [] => True
  | c::cs => (c.2 = true → ∀ d ∈ cs, d.1 = false) ∧ ordered cs

theorem column_identity (cs : List Col) :
    rowMass cs + emptyCount cs = cs.length + doubleCount cs := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    rcases c with ⟨x,y⟩
    cases x <;> cases y <;> simp [rowMass,emptyCount,doubleCount] <;> omega

theorem no_first_no_double (cs : List Col)
    (h : ∀ c ∈ cs, c.1 = false) : doubleCount cs = 0 := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    have hc : c.1 = false := h c (by simp)
    have hcs : ∀ d ∈ cs, d.1 = false := by
      intro d hd
      exact h d (by simp [hd])
    simp [doubleCount,hc,ih hcs]

theorem double_at_most_one (cs : List Col) (h : ordered cs) :
    doubleCount cs <= 1 := by
  induction cs with
  | nil => simp [doubleCount]
  | cons c cs ih =>
    rcases h with ⟨h0,h1⟩
    rcases c with ⟨x,y⟩
    cases x <;> cases y
    · simpa [doubleCount] using ih h1
    · simpa [doubleCount] using ih h1
    · simpa [doubleCount] using ih h1
    · have htail : doubleCount cs = 0 := no_first_no_double cs (h0 rfl)
      simp [doubleCount,htail]

theorem two_row_capacity (cs : List Col) (h : ordered cs) :
    rowMass cs + emptyCount cs <= cs.length+1 := by
  have h1 := column_identity cs
  have h2 := double_at_most_one cs h
  omega

theorem one_row_capacity (cs : List Col)
    (h : ∀ c ∈ cs, c.2 = false) :
    rowMass cs + emptyCount cs = cs.length := by
  induction cs with
  | nil => rfl
  | cons c cs ih =>
    have hc : c.2 = false := h c (by simp)
    have hcs : ∀ d ∈ cs, d.2 = false := by
      intro d hd
      exact h d (by simp [hd])
    rcases c with ⟨x,y⟩
    cases x <;> cases y <;> simp_all [rowMass,emptyCount] <;> omega

theorem mark_floor (m H : Nat) (h : H <= m) :
    m/2 <= H+(m-H)/2 := by omega

theorem final_charge (m B K eX eN zX zN marks lam : Nat)
    (hmark : marks <= m) (hlam : (m-marks)/2 <= lam)
    (hdisj : zN+marks <= eN)
    (hK : K+lam <= m+eX-zX+zX+zN)
    (hX : zX <= eX) (hF : K <= B+m) :
    B+m/2 <= B+m-K+eX+eN := by omega

#print axioms left_three_long
#print axioms right_three_long
#print axioms cut_intersection
#print axioms first_X_at_inner
#print axioms left_cut_label
#print axioms mixed_early_avoids_left
#print axioms mixed_late_avoids_left
#print axioms mixed_early_avoids_right
#print axioms mixed_late_avoids_right
#print axioms mixed_prefix_long_exterior
#print axioms mixed_last_edge
#print axioms replacement_coordinates
#print axioms replacement_column
#print axioms column_identity
#print axioms no_first_no_double
#print axioms double_at_most_one
#print axioms two_row_capacity
#print axioms one_row_capacity
#print axioms mark_floor
#print axioms final_charge

end FourExterior31
