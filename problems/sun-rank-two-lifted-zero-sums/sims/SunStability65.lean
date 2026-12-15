import Std
set_option maxRecDepth 10000
set_option maxHeartbeats 0
set_option exponentiation.threshold 1000
namespace SunStability65
abbrev Vec := Int × Int

def add (u v : Vec) : Vec := (u.1+v.1,u.2+v.2)
def sub (u v : Vec) : Vec := (u.1-v.1,u.2-v.2)
def scale (a : Int) (u : Vec) : Vec := (a*u.1,a*u.2)
def e1 : Vec := (1,0)
def e2 : Vec := (0,1)
def dirs : List Vec := [e1,e2,(-1,0),(0,-1)]

def comps : Nat → Nat → List (List Nat)
 | 0,t => if t == 0 then [[]] else []
 | m+1,t => (List.range (t+1)).flatMap (fun x => (comps m (t-x)).map (x::·))

theorem composition_complete (d : List Nat) : d ∈ comps d.length d.sum := by
  induction d with
  | nil => decide
  | cons x xs ih =>
    rw [List.length_cons, List.sum_cons, comps]
    apply List.mem_flatMap.mpr
    refine ⟨x, ?_, ?_⟩
    · apply List.mem_range.mpr; omega
    · apply List.mem_map.mpr
      refine ⟨xs, ?_, rfl⟩
      simpa using ih

-- d_i=1-a_i, where q_{i-1}+q_{i+1}=a_i q_i.
def normalsPlus (d : List Nat) : List Vec :=
  (d.drop 1).foldl (fun q (di : Nat) => q ++ [sub (scale (1-(di:Int)) q[q.length-1]!) q[q.length-2]!]) [e1,e2]
def closes (d : List Nat) : Bool :=
  let q := normalsPlus d
  q[d.length]! == e1 && sub (scale (1-(d[0]!:Int)) e1) q[d.length-1]! == e2

def bit (b i : Nat) : Bool := ((b / 2^i) % 2) == 1
def admissible (d : List Nat) (b : Nat) : Bool :=
  (List.range d.length).all (fun i => (d[i]! == 0 || bit b i) && (bit b i || bit b ((i+d.length-1)%d.length)))
def selected (d : List Nat) (b : Nat) : List Vec :=
  let q := normalsPlus d
  ((List.range d.length).filter (bit b)).map (fun i => q[i]!)
def hasBound (d : List Nat) (b : Nat) : Bool :=
  let qs := selected d b
  dirs.all (fun e => qs.contains e || qs.any (fun u => qs.any (fun v => add u v == e)))
def check (d : List Nat) : Bool :=
  !closes d || (List.range (2^d.length)).all (fun b => !admissible d b || hasBound d b)
def allForms : List (List Nat) := ([3,4,5,6] : List Nat).flatMap (fun m => comps m (12-2*m))

theorem all_checked : allForms.all check = true := by decide
theorem exact_form_counts : ([3,4,5,6] : List Nat).map (fun m => ((comps m (12-2*m)).filter closes).length) = [1,5,5,1] := by decide

theorem general_checked (d : List Nat) (hlo : 3 ≤ d.length) (hhi : d.length ≤ 6) (hs : d.sum = 12-2*d.length) : check d = true := by
  have hd : d ∈ allForms := by
    apply List.mem_flatMap.mpr
    refine ⟨d.length, ?_, ?_⟩
    · have h : d.length = 3 ∨ d.length = 4 ∨ d.length = 5 ∨ d.length = 6 := by omega
      rcases h with h|h|h|h <;> simp [h]
    · rw [← hs]; exact composition_complete d
  exact List.all_eq_true.mp all_checked d hd

theorem every_mask (d : List Nat) (hlo : 3 ≤ d.length) (hhi : d.length ≤ 6) (hs : d.sum = 12-2*d.length)
  (hc : closes d = true) (b : Nat) (hb : b < 2^d.length) (ha : admissible d b = true) : hasBound d b = true := by
  have h := general_checked d hlo hhi hs
  simp [check, hc] at h
  have h' := h b hb
  simpa [ha] using h'

def coords : List Int := [-2,-1,0,1,2]
def grid : List Vec := coords.flatMap (fun x => coords.map (fun y => (x,y)))
def det (u v : Vec) : Int := u.1*v.2-u.2*v.1
def edgeDistance (u v : Vec) : Nat := (det u v).natAbs / Nat.gcd (u.1-v.1).natAbs (u.2-v.2).natAbs
-- Primitive integral facet right hand side is bounded by six for all grid edges.
theorem grid_distance_bound : grid.all (fun u => grid.all (fun v => decide (edgeDistance u v ≤ 6))) = true := by decide

theorem expanded_interior (b x : Int) (hb : 0 < b ∧ b ≤ 6) (hx : x ≤ b-1) : 7*x < 6*b := by omega
-- Counts and growth budget for the stronger basis extraction.
theorem triple_budget (p : Nat) (hp : 100000 ≤ p) : 2*(p/80+p/28)+1 ≤ p/10 := by omega
theorem seed_bound (p : Nat) (hp : 100000 ≤ p) : p ≤ 81*(p/80) ∧ p ≤ 29*(p/28) := by omega
theorem half_remaining (p : Nat) (hp : 100000 ≤ p) : 18*p ≤ 10*((4*p-4-6*(p/80))/2-2*(p/28)) := by omega
-- Exact integer checks for the rich-line heavy-type extraction (L=10^4).
def lineL : Nat := 10000
def poolHeight (p : Nat) : Nat := p/(8*lineL^2)
def poolMass (p : Nat) : Nat := p/lineL-2
theorem pool_mass_lower (p : Nat) (hp : 16*lineL^2 ≤ p) : 3*p/(4*lineL) ≤ poolMass p := by
  dsimp [poolMass, lineL] at *
  omega
theorem pool_height_lower (p : Nat) (hp : 16*lineL^2 ≤ p) : p/(16*lineL^2) ≤ poolHeight p := by
  dsimp [poolHeight, lineL] at *
  omega
theorem pool_length_budget (p : Nat) (hp : 100000 ≤ p) : poolMass p/2+1 ≤ p/10 := by
  dsimp [poolMass, lineL] at *
  omega
theorem pool_excludes_single_type (p : Nat) (hp : 16*lineL^2 ≤ p) : poolHeight p ≤ poolMass p := by
  dsimp [poolHeight, poolMass, lineL] at *
  omega
theorem pool_cauchy_margin (p : Nat) (hp : 16*lineL^2 ≤ p) :
    9*p/8-p/(32*lineL^2) > p-1 := by
  dsimp [lineL] at *
  omega
theorem growth_factor : 8^9 > 81^2*3^9 ∧ 4500 > 9*17*29 := by decide

def betaInv : Nat := 1600000000
def Q : Nat := 16*betaInv
def J : Nat := Q^2
def E : Nat := 482*J^2
def K : Nat := 6736*Q+2
def D0 : Nat := 70
def R : Nat := 8*K*D0
def S : Nat := 2+J*(2*R+1)^2
def M : Nat := max (8*S*D0) (2*betaInv)
def T : Nat := (128*betaInv)^2
def Imax : Nat := T*J^3
-- Integer upper bounds on ceiling logarithms, checked below.
def ell : Nat := 76
def ellBig : Nat := 285
def Dsmall : Nat := 6*(ell+3)*T*R^2
def Cgsmall : Nat := J*ell
def Csmall : Nat := Cgsmall+2*(3+Cgsmall)*R
def Cg : Nat := J*ellBig
def Cbig : Nat := Cg+2*(3*J+Cg)*R
def thresholds : List Nat := [100000,betaInv,Q,80*J,8*Q^3,8*(E+5)*D0,2*M,M*Dsmall*(Csmall+2)+1,64*M*(Cbig+J+2),128*betaInv*(Cbig+J+2),64*(Cbig+J+2),Imax*R+1]
theorem log_bounds : T ≤ 2^ell ∧ Imax ≤ 2^ellBig := by decide
theorem explicit_cutoff : thresholds.all (fun x => decide (x < 10^158)) = true := by decide

#print axioms composition_complete
#print axioms all_checked
#print axioms exact_form_counts
#print axioms general_checked
#print axioms every_mask
#print axioms grid_distance_bound
#print axioms expanded_interior
#print axioms triple_budget
#print axioms seed_bound
#print axioms half_remaining
#print axioms growth_factor
#print axioms log_bounds
#print axioms explicit_cutoff
#print axioms pool_mass_lower
#print axioms pool_height_lower
#print axioms pool_length_budget
#print axioms pool_excludes_single_type
#print axioms pool_cauchy_margin
end SunStability65
