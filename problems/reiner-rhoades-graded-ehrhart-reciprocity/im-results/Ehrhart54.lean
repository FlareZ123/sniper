import Std

set_option autoImplicit false
namespace Ehrhart54

-- The literal triangle conv((0,0),(1,7),(-5,4)). All divisions are Euclidean.
def lower (inside : Bool) (x : Int) : Int :=
  if 0 ≤ x then 7*x else (-4*x + (if inside then 0 else 4))/5

def upper (h x : Int) : Int := (h+x)/2

def left (inside : Bool) (h : Int) : Int :=
  5*(h/13) + (h%13 + (if inside then 2 else 0))/3

def right (h : Int) : Int := h/13

def cols (inside : Bool) (h : Int) : Int := left inside h + right h + 1

theorem literal_closed (m x y : Int) :
    (0 ≤ 5*y+4*x ∧ 0 ≤ y-7*x ∧ 2*y-x ≤ 13*m) ↔
    lower false x ≤ y ∧ y ≤ upper (13*m) x := by
  simp only [lower,upper,Bool.false_eq_true,ite_false]
  split <;> omega

theorem literal_interior (m x y : Int) :
    (0 < 5*(y+1)+4*x ∧ 0 < (y+1)-7*x ∧ 2*(y+1)-x < 13*m) ↔
    lower true x ≤ y ∧ y ≤ upper (13*m-3) x := by
  simp only [lower,upper,ite_true]
  split <;> omega

theorem column_interval (inside : Bool) (h x : Int) (hh : 0 ≤ h) :
    lower inside x ≤ upper h x ↔ -left inside h ≤ x ∧ x ≤ right h := by
  cases inside <;> simp only [lower,upper,left,right,Bool.false_eq_true,ite_false,ite_true]
  all_goals split <;> omega

theorem column_empty (inside : Bool) (h x : Int) (hh : h < 0) :
    upper h x < lower inside x := by
  cases inside <;> simp only [lower,upper,Bool.false_eq_true,ite_false,ite_true]
  all_goals split <;> omega

theorem cols_positive (inside : Bool) (h : Int) (hh : 0 ≤ h) : 1 ≤ cols inside h := by
  cases inside <;> simp only [cols,left,right,Bool.false_eq_true,ite_false,ite_true] <;> omega

theorem erosion_upper (h x : Int) : upper (h-2) x = upper h x-1 := by
  unfold upper; omega

theorem cols_shift (inside : Bool) (h k : Int) : cols inside (h+13*k) = cols inside h+6*k := by
  cases inside <;> simp only [cols,left,right,Bool.false_eq_true,ite_false,ite_true] <;> omega

def dc (s : Int) : Int := cols false (-2*s)+s
def di (s : Int) : Int := cols true (-3-2*s)+s

theorem dc_period (s : Int) : dc s = dc (s%13)+s/13 := by
  unfold dc
  rw [show -2*s = -2*(s%13)+13*(-2*(s/13)) by omega, cols_shift]
  omega

theorem di_period (s : Int) : di s = di (s%13)+s/13 := by
  unfold di
  rw [show -3-2*s = -3-2*(s%13)+13*(-2*(s/13)) by omega, cols_shift]
  omega

theorem residues_closed : ∀ r : Fin 13,
    -1 ≤ dc r.val ∧ dc r.val ≤ 1 ∧ (dc r.val = -1 ↔ r.val = 1) := by decide

theorem residues_interior : ∀ r : Fin 13,
    -1 ≤ di r.val ∧ di r.val ≤ 1 ∧ (di r.val = 1 ↔ r.val = 11) := by decide

theorem residue_tables :
    (List.range 13).map (fun s : Nat => dc s) = [1,-1,0,0,0,1,1,0,0,0,1,1,1] ∧
    (List.range 13).map (fun s : Nat => di s) = [-1,-1,-1,0,0,0,-1,-1,0,0,0,1,-1] := by decide

theorem closed_bounds (s : Int) (hs : 0 ≤ s) :
    -1 ≤ dc s ∧ dc s ≤ s/13+1 ∧ (2 ≤ s → 0 ≤ dc s) := by
  let r : Fin 13 := ⟨(s%13).toNat, by omega⟩
  have hr : (r.val : Int) = s%13 := by simp [r]; omega
  have h := residues_closed r
  rw [hr] at h
  have he := dc_period s
  rcases h with ⟨ha,hb,hc⟩
  refine ⟨by omega,by omega,?_⟩
  intro hs2
  by_cases hk : s/13 = 0
  · have hn : r.val ≠ 1 := by omega
    have hc' : dc (s%13) ≠ -1 := fun h => hn (hc.mp h)
    omega
  · omega

theorem interior_bounds (s : Int) (hs : 0 ≤ s) :
    -1 ≤ di s ∧ di s ≤ s/13+1 ∧ (s<11 → di s≤0) := by
  let r : Fin 13 := ⟨(s%13).toNat, by omega⟩
  have hr : (r.val : Int) = s%13 := by simp [r]; omega
  have h := residues_interior r
  rw [hr] at h
  have he := di_period s
  rcases h with ⟨ha,hb,hc⟩
  refine ⟨by omega,by omega,?_⟩
  intro ht
  have hn : r.val ≠ 11 := by omega
  have hc' : di (s%13) ≠ 1 := fun h => hn (hc.mp h)
  omega

theorem closed_slack (m s : Int) : cols false (13*m-2*s)+s-6*m = dc s := by
  unfold dc
  rw [show 13*m-2*s = -2*s+13*m by omega, cols_shift]
  omega

theorem interior_slack (m s : Int) : cols true (13*m-3-2*s)+s-6*m = di s := by
  unfold di
  rw [show 13*m-3-2*s = -3-2*s+13*m by omega, cols_shift]
  omega

theorem low_jet_bound (inside : Bool) (m d s : Int) (_hm : 1 ≤ m)
    (hd : d≤6*m-1) (hs : 0≤s) (hst : s<d) :
    0 ≤ 13*m-(if inside then 3 else 0)-2*s ∧
    d-s ≤ cols inside (13*m-(if inside then 3 else 0)-2*s) := by
  cases inside
  · simp only [Bool.false_eq_true,ite_false,Int.sub_zero]
    have hb := (closed_bounds s hs).1
    have he := closed_slack m s
    omega
  · simp only [ite_true]
    have hb := (interior_bounds s hs).1
    have he := interior_slack m s
    omega

theorem high_forced_bound (inside : Bool) (m k s : Int) (hs : 0≤s) (hk : s<13*k) :
    cols inside (13*m-(if inside then 3 else 0)-2*s) ≤ 6*m+k-s := by
  cases inside
  · simp only [Bool.false_eq_true,ite_false,Int.sub_zero]
    have hb := (closed_bounds s hs).2.1
    have he := closed_slack m s
    omega
  · simp only [ite_true]
    have hb := (interior_bounds s hs).2.1
    have he := interior_slack m s
    omega

def triple (inside : Bool) (h d a b : Int) : Prop :=
  let L := -left inside h
  let R := right h
  R-L=d ∧ 2≤d ∧ lower inside L=a ∧ upper h L=a ∧
  lower inside (L+1)=a ∧ upper h (L+1)=a ∧ lower inside R=b ∧ upper h R=b ∧ a≠b

theorem pair_closed (m : Int) (hm : 1≤m) : triple false (13*m) (6*m) (4*m) (7*m) := by
  simp only [triple,left,right,lower,upper,Bool.false_eq_true,ite_false]
  repeat' (first | split | constructor)
  all_goals omega

theorem pair_interior (m : Int) (hm : 3≤m) :
    triple true (13*m-25) (6*m-11) (4*(m-2)) (7*(m-2)) := by
  simp only [triple,left,right,lower,upper,ite_true]
  repeat' (first | split | constructor)
  all_goals omega

theorem interior_m2_last (x y : Int) :
    (lower true x≤y ∧ y≤upper 1 x) ↔ ((x=-1 ∨ x=0) ∧ y=0) := by
  simp only [lower,upper,ite_true]
  split <;> omega

-- Generic iteration of the analytic forced-erosion identity; no assumption
-- about values at negative orders is needed on nonempty supports.
theorem iterate_erosion (F : Int → Int → Nat) (N : Int → Int)
    (h d : Int) (T : Nat)
    (empty : ∀ h' d', h'<0 → F h' d'=0)
    (positive : ∀ h', 0≤h' → 1≤N h')
    (forced : ∀ h' d', 0≤h' → 1≤d' → N h'≤d' → F h' d'=F (h'-2) (d'-1))
    (bound : ∀ s : Nat, s<T → 0≤h-2*(s:Int) → N (h-2*(s:Int))≤d-(s:Int)) :
    F h d = F (h-2*(T:Int)) (d-(T:Int)) := by
  have aux : ∀ t : Nat, t≤T → F h d=F (h-2*(t:Int)) (d-(t:Int)) := by
    intro t
    induction t with
    | zero => intro _; simp
    | succ t ih =>
      intro ht
      rw [ih (by omega)]
      by_cases hh : 0≤h-2*(t:Int)
      · have hb := bound t (by omega) hh
        have hp := positive _ hh
        have hf := forced _ _ hh (by omega) hb
        rw [show h-2*((t+1:Nat):Int) = h-2*(t:Int)-2 by omega,
          show d-((t+1:Nat):Int)=d-(t:Int)-1 by omega]
        exact hf
      · have h1 := empty (h-2*(t:Int)) (d-(t:Int)) (by omega)
        have h2 := empty (h-2*((t+1:Nat):Int)) (d-((t+1:Nat):Int)) (by omega)
        exact h1.trans h2.symm
  exact aux T (Nat.le_refl T)

-- All-order high-band reduction for this literal triangle, conditional only
-- on the analytic two facts (empty and forced) about vanishing dimensions.
theorem high_reduce (inside : Bool) (F : Int → Int → Nat) (m k : Nat)
    (empty : ∀ h d, h<0 → F h d=0)
    (forced : ∀ h d, 0≤h → 1≤d → cols inside h≤d → F h d=F (h-2) (d-1)) :
    F (13*(m:Int)-(if inside then 3 else 0)) (6*(m:Int)+(k:Int)) =
    F (13*((m:Int)-2*(k:Int))-(if inside then 3 else 0)) (6*((m:Int)-2*(k:Int))) := by
  have hr := iterate_erosion F (cols inside)
    (13*(m:Int)-(if inside then 3 else 0)) (6*(m:Int)+(k:Int)) (13*k)
    empty (cols_positive inside) forced
    (fun s hs _ => high_forced_bound inside m k s (by omega) (by omega))
  rw [show (13*(m:Int)-(if inside then 3 else 0))-2*((13*k:Nat):Int) =
      13*((m:Int)-2*(k:Int))-(if inside then 3 else 0) by omega,
    show 6*(m:Int)+(k:Int)-((13*k:Nat):Int)=6*((m:Int)-2*(k:Int)) by omega] at hr
  exact hr

-- Integer coefficient obstruction (over Q/R the identical field argument).
theorem pair_obstruction (a b d alpha beta gamma : Int) (hne : a≠b)
    (h0 : beta = -a*alpha) (h1 : gamma=b*alpha)
    (h2 : gamma-(d-1)*beta=a*d*alpha) : alpha=0 := by
  have hz : (b-a)*alpha=0 := by grind
  rcases Int.mul_eq_zero.mp hz with h | h
  · omega
  · exact h

-- Twice the critical dimensions, avoiding division in polynomial identities.
def pc2 (m : Int) : Int := 3*m^2-m+2
def pi2 (m : Int) : Int := 3*m^2-11*m+12

theorem closed_dimension (m : Int) :
    pc2 m = 39*m^2+5*m+2-(6*m)*(6*m+1) := by grind [pc2]

theorem interior_dimension (m : Int) :
    pi2 m = 39*(m-2)^2-5*(m-2)+2-(6*(m-2)-1)*(6*(m-2)) := by grind [pi2]

theorem coefficient_differences (r : Int) :
    pc2 r-pc2 (r-2)=2*(6*r-7) ∧ pi2 r-pi2 (r-2)=2*(6*r-17) := by grind [pc2,pi2]

theorem small_dims : pc2 0=2 ∧ pc2 1=4 ∧ pi2 2=2 ∧ pi2 3=6 := by decide

theorem low_interior_coefficient (m : Int) :
    39*m^2-5*m+2-(6*m-1)*(6*m)-pi2 m = 2*(6*m-5) := by grind [pi2]

theorem discrepancy (q z : Int) :
    (6*q*z-q*(5*z*(1-z)-2*z*(1-z)^2))*(1-q*z^2) +
    q^2*(z^2+z^3+2*z^4+2*z^5)-q*(z^4+2*z^2+3*z) =
    q*z^2*(q-1)*(1-z)^2 := by grind

-- Indecomposability in the bigraded specialization image: two positive-m
-- components strictly below the slope W cannot sum to deficit one.
theorem deficit_one_indecomposable (W m1 m2 d1 d2 : Int)
    (h1 : d1<W*m1) (h2 : d2<W*m2) : d1+d2<W*(m1+m2)-1 := by
  have e : W*(m1+m2)=W*m1+W*m2 := Int.mul_add ..
  omega

#print axioms literal_closed
#print axioms literal_interior
#print axioms column_interval
#print axioms column_empty
#print axioms cols_positive
#print axioms erosion_upper
#print axioms cols_shift
#print axioms residue_tables
#print axioms closed_bounds
#print axioms interior_bounds
#print axioms low_jet_bound
#print axioms high_forced_bound
#print axioms pair_closed
#print axioms pair_interior
#print axioms interior_m2_last
#print axioms iterate_erosion
#print axioms high_reduce
#print axioms pair_obstruction
#print axioms closed_dimension
#print axioms interior_dimension
#print axioms coefficient_differences
#print axioms small_dims
#print axioms low_interior_coefficient
#print axioms discrepancy
#print axioms deficit_one_indecomposable
end Ehrhart54
