import Std
open List
set_option maxRecDepth 100000
set_option maxHeartbeats 0
namespace WeightedPencil56

def vals := List.range 13
def nz := vals.drop 1
def pow (x : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => x * pow x n % 13
def sub (a b : Nat) := (a+13-b%13)%13
def inv (a : Nat) := pow a 11
def sq (a : Nat) := a == 0 || pow a 6 == 1
def squares := vals.filter sq
def eval (cs : List Nat) (x : Nat) := cs.reverse.foldl (fun r c => (r*x+c)%13) 0
def interp (xs ys : List Nat) (z : Nat) : Nat :=
  ((xs.zip ys).map (fun (x,y) =>
    let others := xs.filter (· != x)
    y * (others.foldl (fun r t => r * sub z t % 13) 1) *
      inv (others.foldl (fun r t => r * sub x t % 13) 1) % 13)).sum % 13

-- A quartic square-valued on F13* with <=3 roots there is a square.
-- Normalize a nonzero value to 1 at argument 1 by scaling argument/value.
def quarticOK (a b c d : Nat) : Bool :=
  let xs := [1,2,3,4,5]
  let ys := [1,a,b,c,d]
  let vs := nz.map (interp xs ys)
  if vs.all sq && (vs.filter (· == 0)).length <= 3 then
    (vals.filter (fun u => u*u%13 == a)).any (fun u =>
      (vals.filter (fun v => v*v%13 == b)).any (fun v =>
        (xs.zip ys).all (fun (x,y) => pow (interp [1,2,3] [1,u,v] x) 2 == y)))
  else true

def quarticAll (a : Nat) := squares.all fun b => squares.all fun c => squares.all fun d => quarticOK a b c d
theorem quartic_0 : quarticAll 0 = true := by decide
theorem quartic_1 : quarticAll 1 = true := by decide
theorem quartic_3 : quarticAll 3 = true := by decide
theorem quartic_4 : quarticAll 4 = true := by decide
theorem quartic_9 : quarticAll 9 = true := by decide
theorem quartic_10 : quarticAll 10 = true := by decide
theorem quartic_12 : quarticAll 12 = true := by decide

def isSquarePoly (a b c : Nat) := vals.any (fun u => vals.any (fun v => u*u%13==a && 2*u*v%13==b && v*v%13==c))
def classQuadOK (sgn : Bool) (a b c : Nat) : Bool :=
  if sq a && (nz.filter (fun x => sq x == sgn)).all (fun x => sq (eval [a,b,c] x)) then
    (a==0 && c==0) || isSquarePoly a b c
  else true

theorem class_quad_pos : vals.all (fun a => vals.all (fun b => vals.all (classQuadOK true a b))) = true := by decide
theorem class_quad_neg : vals.all (fun a => vals.all (fun b => vals.all (classQuadOK false a b))) = true := by decide

def allQuadOK (a b c : Nat) : Bool :=
  if vals.all (fun x => sq (eval [a,b,c] x)) then isSquarePoly a b c else true
theorem all_quad : vals.all (fun a => vals.all (fun b => vals.all (allQuadOK a b))) = true := by decide

-- Profile bounds at e=8. E = D_N-W = sum a_i i(7-i).
def cost (i : Nat) := i * (7-i)
def profiles : Nat → Nat → List (List Nat)
  | 0, _ => [[]]
  | i+1, B => (List.range (B / cost (i+1) + 1)).flatMap fun a =>
      (profiles i (B-a*cost (i+1))).map fun cs => cs ++ [a]
def weights := [1,2,3,4,5,6]
def dot (a b : List Nat) := ((a.zip b).map (fun (x,y) => x*y)).sum
def goodProfile (as : List Nat) : Bool :=
  let E := dot as (weights.map cost)
  let I := as.sum
  let w := dot as weights
  let F := (216-w)/7
  (216-w)%7==0 && (216+E)%13==0 && I<=11 &&
  ([0,2,4,6] : List Nat).any (fun J => 216+E<=13*(16+J) && (16+J-(216+E)/13)%2==0) &&
  (as.zip weights).all (fun (a,i) => a==0 || ((16-2*i)%13)*(15-I)<=F)

theorem profile_count : (profiles 6 70).length = 2340 := by decide
theorem unique_profile : (profiles 6 70).filter goodProfile = [[9,0,0,0,1,1]] := by decide

theorem clean_pair : (List.range 13).filter (fun n => (7*n+11)%13==8) = [7] := by decide
theorem clean_contradiction : 4*6+7 > 28 := by decide
theorem e8_budget (E J : Nat) (hJ : J <= 6) (hD : 216+E <= 13*(16+J)) : E <= 70 := by omega
theorem heavy_six (J : Nat) (hJ : J<=6) : 6*6-6-J > 0 := by omega
theorem heavy_seven (J : Nat) (hJ : J<=6) : 7*7-7-J > 28 := by omega

theorem radial_bound (a rho : Nat) (ha : 9<=a ∧ a<=12) (hr : 13+rho<=8+a-1) :
  rho < 13+rho-a ∧ 13+rho-a<=7 ∧ 13+rho-a<5+rho := by omega

theorem min_two (e J : Nat) (he : e<=7) (hJ : J<=6) :
  13*(2+(12-e)*6) > 13*(56+J)-65*e := by omega

theorem min_three (e J : Nat) (he : e<=7) (hJ : J<=6) :
  13*(3*(9-e)+5*(11-e))+(112+13*e) > 13*(56+J)-65*e := by omega

theorem equal_partner : (List.range 4).all (fun a => (List.range 3).all (fun b => (4*a+7*b != 14) || (a==0 && b==2))) = true := by decide

-- Exactly three negative rows for the difference of two shifted
-- quadratic characters. Check all two distinct F13 shifts.
def chi (x : Nat) : Int := if x%13==0 then 0 else if pow (x%13) 6 == 1 then 1 else -1
def negRows (a b : Nat) := (vals.filter (fun t => 1+chi (t+a)-chi (t+b)<0)).length
theorem three_negative_rows : vals.all (fun a => vals.all (fun b => a==b || negRows a b==3)) = true := by decide

theorem split_center (a b c : Nat) (hm : 6*a+6*b+c=8) (hc : c<=3) :
  c=2 ∧ ((a=1 ∧ b=0) ∨ (a=0 ∧ b=1)) := by omega

#print axioms quartic_0
#print axioms quartic_1
#print axioms quartic_3
#print axioms quartic_4
#print axioms quartic_9
#print axioms quartic_10
#print axioms quartic_12
#print axioms class_quad_pos
#print axioms class_quad_neg
#print axioms all_quad
#print axioms profile_count
#print axioms unique_profile
#print axioms clean_pair
#print axioms clean_contradiction
#print axioms e8_budget
#print axioms heavy_six
#print axioms heavy_seven
#print axioms radial_bound
#print axioms min_two
#print axioms min_three
#print axioms equal_partner
#print axioms three_negative_rows
#print axioms split_center
end WeightedPencil56
