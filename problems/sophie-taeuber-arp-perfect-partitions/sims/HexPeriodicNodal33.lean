import Std
import Std.Tactic

namespace HexPeriodicNodal33
abbrev Pt := Int × Int

def add (a b : Pt) : Pt := (a.1+b.1,a.2+b.2)
def neg (a : Pt) : Pt := (-a.1,-a.2)
def det (a b : Pt) : Int := a.1*b.2-a.2*b.1

def unitSteps : List Pt := [(1,0),(0,1),(1,1),(-1,0),(0,-1),(-1,-1)]
def longSteps : List Pt := [(1,-1),(2,1),(1,2),(-1,1),(-2,-1),(-1,-2)]
def steps := unitSteps ++ longSteps

def area3 (a b : Pt) : Int := det a b
def area4 (a b c : Pt) : Int := det a b+det a c+det b c

def triOk (a b : Pt) : Bool :=
  if steps.contains (neg (add a b)) then decide ((area3 a b).natAbs ≤ 3) else true

def quadOk (a b c : Pt) : Bool :=
  let d := neg (add (add a b) c)
  if steps.contains d then
    decide ((area4 a b c).natAbs ≤ 6) &&
    (if (area4 a b c).natAbs == 6 then [a,b,c,d].all (fun v => longSteps.contains v) else true)
  else true

def paired (a b c d : Pt) : Bool :=
  (b == neg a && d == neg c) || (c == neg a && d == neg b) || (d == neg a && c == neg b)

def pairsOk (a b c : Pt) : Bool :=
  let d := neg (add (add a b) c)
  if longSteps.contains d then paired a b c d else true

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem triangle_area_bound : steps.all (fun a => steps.all (fun b => triOk a b)) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem quadrilateral_area_bound : steps.all (fun a => steps.all (fun b => steps.all (fun c => quadOk a b c))) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem four_long_steps_pair : longSteps.all (fun a => longSteps.all (fun b => longSteps.all (fun c => pairsOk a b c))) = true := by decide

theorem flat_star (h x y z u v w : Int)
    (hx : x+u-2*h=0) (hy : y+v-2*h=0)
    (hc : x+y-z-h=0) (he : u+v-w-h=0) :
    u=2*h-x ∧ v=2*h-y ∧ z=x+y-h ∧ w=3*h-x-y := by omega

theorem orthogonal_identity (t a b c x y z : Int) :
    t*t*(x*x+y*y+z*z)-(a*x+b*y+c*z)*(a*x+b*y+c*z) =
    (t*t-a*a-b*b-c*c)*(x*x+y*y+z*z)+
    (a*y-b*x)*(a*y-b*x)+(a*z-c*x)*(a*z-c*x)+(b*z-c*y)*(b*z-c*y) := by grind

theorem mixed_difference (a b c d : Int) : (a-b)*(c-d)=a*c+b*d-a*d-b*c := by grind

end HexPeriodicNodal33
#print axioms HexPeriodicNodal33.triangle_area_bound
#print axioms HexPeriodicNodal33.quadrilateral_area_bound
#print axioms HexPeriodicNodal33.four_long_steps_pair
#print axioms HexPeriodicNodal33.flat_star
#print axioms HexPeriodicNodal33.orthogonal_identity
#print axioms HexPeriodicNodal33.mixed_difference
