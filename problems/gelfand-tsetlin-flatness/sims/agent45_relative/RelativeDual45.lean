import Std

/-! Finite character-point and four-point dual certificate for the order-12
characteristic-three kernel. No group-algebra formalization is claimed. -/
namespace RelativeDual45
abbrev Shape := List Nat
abbrev Pt := List Int
abbrev State := Shape × Pt

def replace (s : Shape) (i x : Nat) : Shape :=
  (s.take i) ++ [x] ++ (s.drop (i+1))

def addBox (s : Shape) (i : Nat) : Option (Shape × Int) :=
  if i ≤ s.length && (i == 0 || s[i]?.getD 0 < s[i-1]?.getD 0) then
    let c : Int := (s[i]?.getD 0 : Int) - i
    some (replace s i (s[i]?.getD 0 + 1), c)
  else none

def remBox (s : Shape) (i : Nat) : Option (Shape × Int) :=
  if i < s.length && s[i]?.getD 0 > s[i+1]?.getD 0 then
    let x := s[i]?.getD 0
    let c : Int := (x : Int) - 1 - i
    let t := if x == 1 then s.take i else replace s i (x-1)
    some (t,c)
  else none

def extend (r : Int) (remove : Bool) (a : State) : List State :=
  let (s,p) := a
  (List.range (s.length+1)).filterMap fun i =>
    match (if remove then remBox s i else addBox s i) with
    | none => none
    | some (t,c) => if c % 3 == r then some (t,p ++ [(c-r)/3]) else none

def walk (rs : List Int) (remove : Bool) (xs : List State) : List State :=
  rs.foldl (fun ys r => ys.flatMap (extend r remove)) xs

def points : List Pt :=
  (walk [0,1] true (walk [0,1,2,0,1,2,0,1,0,2] false [([],[])])).map Prod.snd

def P : Pt := [0,0,-1,0,-1,0,-1,0,1,-2,1,0]
def Q : Pt := [0,0,-1,0,-1,0,-1,0,1,-1,-1,0]
def U : Pt := [0,0,-1,0,-1,0,1,0,-1,-2,1,0]
def V : Pt := [0,0,-1,0,-1,0,1,0,-1,-1,-1,0]

def q (p : Pt) : Int := p[6]?.getD 0 * (p[9]?.getD 0 + p[10]?.getD 0 + p[11]?.getD 0)
def ell (f : Pt → Int) : Int := f P + f V - f Q - f U

theorem point_count : points.length = 14 := by decide

theorem four_points : P ∈ points ∧ Q ∈ points ∧ U ∈ points ∧ V ∈ points := by decide

theorem affine_cancellation : List.zipWith (· + ·) P V = List.zipWith (· + ·) Q U := by decide

theorem quadratic_values : (q P,q Q,q U,q V) = (1,2,-1,-2) := by decide

theorem dual_value : ell (fun p => 9*q p) = -18 := by decide

theorem dual_not_multiple : ¬ (27 : Int) ∣ ell (fun p => 9*q p) := by decide

theorem affine_coordinate_cancel (i : Nat) : ell (fun p => p[i]?.getD 0) = 0 := by
  have h : ∀ i : Fin 12, ell (fun p => p[i.val]?.getD 0) = 0 := by decide
  by_cases hi : i < 12
  · exact h ⟨i,hi⟩
  · have hP : P.length ≤ i := by simpa [P] using Nat.le_of_not_gt hi
    have hQ : Q.length ≤ i := by simpa [Q] using Nat.le_of_not_gt hi
    have hU : U.length ≤ i := by simpa [U] using Nat.le_of_not_gt hi
    have hV : V.length ≤ i := by simpa [V] using Nat.le_of_not_gt hi
    simp [ell,List.getElem?_eq_none hP,List.getElem?_eq_none hQ,
      List.getElem?_eq_none hU,List.getElem?_eq_none hV]

-- If the dual value of every polynomial in the integral order is a multiple
-- of nine, the quadratic certificate cannot be three times such a value.
theorem no_lift (z : Int) (h : 9 ∣ z) : ell (fun p => 9*q p) ≠ 3*z := by
  rw [dual_value]
  obtain ⟨k,hk⟩ := h
  intro he
  omega

def involutions : Nat → Nat
  | 0 => 1
  | 1 => 1
  | n+2 => involutions (n+1) + (n+1)*involutions n

theorem relative_rank_target : 10*9*involutions 8 = 68760 := by decide

theorem transfer_rank : 2*involutions 11 + 68758 = involutions 12 - 2 := by decide

#print axioms point_count
#print axioms four_points
#print axioms affine_cancellation
#print axioms quadratic_values
#print axioms dual_value
#print axioms dual_not_multiple
#print axioms affine_coordinate_cancel
#print axioms no_lift
#print axioms relative_rank_target
#print axioms transfer_rank
end RelativeDual45
