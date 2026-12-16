import Std

/- Arithmetic and finite incidence certificates for the exact upper-spectrum
   theorem.  The analytic incidence double counts and Weiner--Szonyi
   stability theorem are not asserted as kernel-proved. -/
namespace UpperSpectrum27

def cost : Nat → Nat
  | 0 => 0
  | n+1 => cost n + (n-1)

theorem twice_cost (t : Nat) : 2 * cost t = (t-1)*(t-2) := by
  induction t with
  | zero => rfl
  | succ t ih =>
    cases t with
    | zero => rfl
    | succ t =>
      cases t with
      | zero => rfl
      | succ u =>
        change 2 * cost (u+2) = (u+1)*u at ih
        change 2 * cost (u+3) = (u+2)*(u+1)
        have h : cost (u+3) = cost (u+2)+(u+1) := rfl
        rw [h]
        simp only [Nat.add_mul, Nat.mul_add] at *
        omega

theorem odd_local (t : Nat) :
    t*(t-2) + (if 3 ≤ t ∧ t%2 = 1 then 1 else 0) ≤ 4*cost t := by
  cases t with
  | zero => decide
  | succ t => cases t with
    | zero => decide
    | succ t => cases t with
      | zero => decide
      | succ u =>
        have h := twice_cost (u+3)
        have h1 : u+3-1 = u+2 := by omega
        have h2 : u+3-2 = u+1 := by omega
        change (u+3)*(u+3-2) + (if 3 ≤ u+3 ∧ (u+3)%2 = 1 then 1 else 0) ≤ 4*cost (u+3)
        rw [h1,h2] at h
        rw [h2]
        simp only [Nat.add_mul, Nat.mul_add] at *
        split <;> omega

theorem even_local (t : Nat) (ht : t%2=0) :
    3*t*(t-2) ≤ 8*cost t := by
  cases t with
  | zero => decide
  | succ t => cases t with
    | zero => omega
    | succ t => cases t with
      | zero => decide
      | succ t => cases t with
        | zero => omega
        | succ u =>
          have h := twice_cost (u+4)
          have h1 : u+4-1 = u+3 := by omega
          have h2 : u+4-2 = u+2 := by omega
          change 3*(u+4)*(u+4-2) ≤ 8*cost (u+4)
          rw [Nat.mul_assoc]
          rw [h1,h2] at h
          rw [h2]
          simp only [Nat.add_mul, Nat.mul_add] at *
          omega

theorem local_add_bound (t r : Nat) (hr : r ≤ t) :
    t/2 ≤ (t-r-1)+r := by omega

theorem local_remove_bound (t original : Nat) (h : t ≤ original) :
    cost (t-1) + (original-2) ≥ cost t := by
  cases t with
  | zero => simp [cost]
  | succ t =>
    change cost t + (original-2) ≥ cost t + (t-1)
    omega

theorem local_add_interaction (t : Nat) :
    cost (t+2) + cost t = 2*cost (t+1) + (if 1 ≤ t then 1 else 0) := by
  simp only [cost]
  split <;> omega

-- A finite list of occupancy/deletion pairs: adding an outside point
-- costs at least half the original even-set size minus the removals.
theorem pencil_gain (xs : List (Nat × Nat))
    (h : ∀ x ∈ xs, x.2 ≤ x.1) :
    (xs.map (fun x => x.1 / 2)).sum ≤
      (xs.map (fun x => x.1 - x.2 - 1)).sum + (xs.map Prod.snd).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := local_add_bound x.1 x.2 (h x (by simp))
    have hh : ∀ x ∈ xs, x.2 ≤ x.1 := by
      intro y hy
      exact h y (by simp [hy])
    have htail := ih hh
    simp only [List.map_cons, List.sum_cons]
    omega

-- All possible (number removed, number added) after parity stability.
theorem edit_cases (r a : Nat) (hsize : a+1 ≤ r)
    (hpar : (r-a)%2 = 1) (hbudget : r+a ≤ 5) :
    (r=1 ∧ a=0) ∨ (r=2 ∧ a=1) ∨ (r=3 ∧ a=2) ∨
    (r=3 ∧ a=0) ∨ (r=4 ∧ a=1) ∨ (r=5 ∧ a=0) := by omega

-- q=4m, q>=32; the endpoint under study is 5m-7.
theorem threshold_arith (m s : Nat) (hm : 8 ≤ m) (hs : 5 ≤ s)
    (hsq : s*s ≤ 4*m) :
    6*(4*m)-27 < (s+1)*(4*m+1-s) := by
  have hsq' : s*5 ≤ s*s := Nat.mul_le_mul_left s hs
  have hnon : s+5 ≤ 4*m := by omega
  have hex : (s+1)*(4*m+1-s) = 6*(4*m-4)+(s-5)*(4*m-s-5) := by
    -- Work in Nat using expansion after writing s=5+u.
    obtain ⟨u, rfl⟩ := Nat.exists_eq_add_of_le hs
    have hu : u+10 ≤ 4*m := by omega
    obtain ⟨v,hv⟩ := Nat.exists_eq_add_of_le hu
    have hq : 4*m = u+10+v := hv
    have hA : 4*m+1-(5+u)=6+v := by omega
    have hB : 4*m-4=u+6+v := by omega
    have hC : 5+u-5=u := by omega
    have hD : 4*m-(5+u)-5=v := by omega
    rw [hA,hB,hC,hD]
    simp only [Nat.add_mul, Nat.mul_add]
    omega
  omega

theorem bound_exclusions (m D : Nat) (hm : 8 ≤ m) (hD : D ≤ 5*m-7) :
    ¬ (6*m-11 ≤ D) ∧ (5*m-7 ≤ D → D=5*m-7) := by omega

theorem four_block_removal (m a b c : Nat)
    (h : a+2*b+3*c=3) :
    -- a,b,c count 4-lines losing exactly 1,2,3 points respectively.
    3*m+3-(2*a+3*b+3*c)=3*m-3 ∨
    3*m+3-(2*a+3*b+3*c)=3*m-2 ∨
    3*m+3-(2*a+3*b+3*c)=3*m := by omega

theorem hyperoval_two_edits (m x y z : Nat)
    (hm : 8 ≤ m) (hx : x ≤ 1) (hy : y ≤ 1) (hz : z ≤ 1) :
    4*m-4 ≤ 4*m-4+x+y+z ∧ 4*m-4+x+y+z ≤ 4*m-1 := by omega

-- Literal GF(32) arithmetic and incidence.  The polynomial x^5+x^2+1
-- is irreducible: it has no linear factor and its remainder mod x^2+x+1
-- is 1.  Hence polynomial-basis multiplication below implements GF(32).
private def mulAux : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, z => z
  | n+1, x, y, z =>
    let z' := if y % 2 = 1 then z ^^^ x else z
    let x' := if 32 ≤ 2*x then (2*x) ^^^ 37 else 2*x
    mulAux n x' (y/2) z'

def mul (x y : Nat) : Nat := mulAux 5 x y 0
abbrev Point := Nat × Nat × Nat

def points : List Point :=
  (List.range 32).flatMap (fun y => (List.range 32).map (fun z => (1,y,z))) ++
  (List.range 32).map (fun z => (0,1,z)) ++ [(0,0,1)]

def incident (p l : Point) : Bool :=
  ((mul p.1 l.1 ^^^ mul p.2.1 l.2.1) ^^^ mul p.2.2 l.2.2) == 0

def occupancy (S : List Point) (l : Point) : Nat := S.countP (fun p => incident p l)

def spectrum (S : List Point) : Nat := (points.map (occupancy S)).map cost |>.sum

def valid (S : List Point) : Bool := S.all (fun p => points.contains p) && S.eraseDups.length == S.length

set_option maxRecDepth 1000000
set_option maxHeartbeats 0

def H : List Point := [(1,0,0), (1,1,1), (1,2,4), (1,3,5), (1,4,16), (1,5,17), (1,6,20), (1,7,21), (1,8,10), (1,9,11), (1,10,14), (1,11,15), (1,12,26), (1,13,27), (1,14,30), (1,15,31), (1,16,13), (1,17,12), (1,18,9), (1,19,8), (1,20,29), (1,21,28), (1,22,25), (1,23,24), (1,24,7), (1,25,6), (1,26,3), (1,27,2), (1,28,23), (1,29,22), (1,30,19), (1,31,18), (0,1,0), (0,0,1)]
def E : List Point := [(0,1,0), (0,1,15), (0,1,22), (0,1,25), (1,0,0), (1,0,11), (1,0,22), (1,0,29), (1,4,7), (1,4,12), (1,4,17), (1,4,26), (1,2,5), (1,2,14), (1,2,19), (1,2,24), (1,6,3), (1,6,8), (1,6,21), (1,6,30), (1,1,1), (1,1,10), (1,1,23), (1,1,28), (1,5,2), (1,5,9), (1,5,20), (1,5,31), (1,3,6), (1,3,13), (1,3,16), (1,3,27), (1,7,4), (1,7,15), (1,7,18), (1,7,25)]
theorem hyperoval_literal : H.length = 34 ∧ valid H = true ∧ points.all (fun l => let n := occupancy H l; n == 0 || n == 2) = true := by native_decide
theorem km_literal : E.length = 36 ∧ valid E = true ∧ points.all (fun l => let n := occupancy E l; n == 0 || n == 2 || n == 4) = true := by native_decide
def W0 : List Point := (H.filter (fun p => !( [(1,0,0)] : List Point).contains p)) ++ []
theorem W0_literal : W0.length = 33 ∧ valid W0 = true ∧ spectrum W0 = 0 := by native_decide
def W15 : List Point := (H.filter (fun p => !( [(1,0,0), (1,1,1)] : List Point).contains p)) ++ [(1,0,1)]
theorem W15_literal : W15.length = 33 ∧ valid W15 = true ∧ spectrum W15 = 15 := by native_decide
def W16 : List Point := (H.filter (fun p => !( [(1,0,0), (0,0,1)] : List Point).contains p)) ++ [(1,0,1)]
theorem W16_literal : W16.length = 33 ∧ valid W16 = true ∧ spectrum W16 = 16 := by native_decide
def W21 : List Point := (E.filter (fun p => !( [(0,1,0), (1,4,7), (1,1,1)] : List Point).contains p)) ++ []
theorem W21_literal : W21.length = 33 ∧ valid W21 = true ∧ spectrum W21 = 21 := by native_decide
def W22 : List Point := (E.filter (fun p => !( [(0,1,0), (0,1,15), (1,1,1)] : List Point).contains p)) ++ []
theorem W22_literal : W22.length = 33 ∧ valid W22 = true ∧ spectrum W22 = 22 := by native_decide
def W24 : List Point := (E.filter (fun p => !( [(0,1,0), (0,1,15), (0,1,22)] : List Point).contains p)) ++ []
theorem W24_literal : W24.length = 33 ∧ valid W24 = true ∧ spectrum W24 = 24 := by native_decide
def W28 : List Point := (H.filter (fun p => !( [(1,0,0), (1,1,1), (1,2,4)] : List Point).contains p)) ++ [(1,0,1), (1,1,0)]
theorem W28_literal : W28.length = 33 ∧ valid W28 = true ∧ spectrum W28 = 28 := by native_decide
def W29 : List Point := (H.filter (fun p => !( [(1,0,0), (1,2,4), (1,18,9)] : List Point).contains p)) ++ [(1,0,1), (1,1,0)]
theorem W29_literal : W29.length = 33 ∧ valid W29 = true ∧ spectrum W29 = 29 := by native_decide
def W30 : List Point := (H.filter (fun p => !( [(1,0,0), (1,1,1), (0,1,0)] : List Point).contains p)) ++ [(1,0,1), (1,1,0)]
theorem W30_literal : W30.length = 33 ∧ valid W30 = true ∧ spectrum W30 = 30 := by native_decide
def W31 : List Point := (H.filter (fun p => !( [(1,0,0), (1,1,1), (1,2,4)] : List Point).contains p)) ++ [(0,1,1), (0,1,2)]
theorem W31_literal : W31.length = 33 ∧ valid W31 = true ∧ spectrum W31 = 31 := by native_decide
def W33 : List Point := (E.filter (fun p => !( [(0,1,0), (1,0,11), (1,4,7), (1,2,5)] : List Point).contains p)) ++ [(1,8,0)]
theorem W33_literal : W33.length = 33 ∧ valid W33 = true ∧ spectrum W33 = 33 := by native_decide
#print axioms twice_cost
#print axioms odd_local
#print axioms even_local
#print axioms local_add_bound
#print axioms local_remove_bound
#print axioms local_add_interaction
#print axioms pencil_gain
#print axioms edit_cases
#print axioms threshold_arith
#print axioms bound_exclusions
#print axioms four_block_removal
#print axioms hyperoval_two_edits
#print axioms hyperoval_literal
#print axioms km_literal
#print axioms W0_literal
#print axioms W15_literal
#print axioms W16_literal
#print axioms W21_literal
#print axioms W22_literal
#print axioms W24_literal
#print axioms W28_literal
#print axioms W29_literal
#print axioms W30_literal
#print axioms W31_literal
#print axioms W33_literal

end UpperSpectrum27
