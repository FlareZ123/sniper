import Std

/- Integer and binary-profile components of the uniform exterior-fiber
   theorem. The Fourier and affine packing bridges are in the manuscript. -/
namespace ExteriorDeficit118

def types : List Nat := (List.range 12).map (· + 4)
def chars : List Nat := (List.range 15).map (· + 1)
def on (w g : Nat) : Bool := ((List.range 4).countP (fun i => (w &&& g).testBit i)) % 2 == 1
def support (w : Nat) : List Nat := types.filter (on w)
def delta (d : List Int) (g : Nat) : Int := d[g-4]!
def gap (d : List Int) (w : Nat) : Int :=
  (support w).length - 2 * ((support w).map (delta d)).sum

def cert (d : List Int) (marked : List Nat) : Bool :=
  d.length == 12 && d.sum == 3 &&
  types.all (fun g => if marked.contains g then (-1 <= delta d g && delta d g <= 0) else (0 <= delta d g && delta d g <= 1)) &&
  chars.all (fun w => gap d w >= 0 && (gap d w != 0 || marked.all (fun g => !on w g)))

def samePair : List Int := [-1,-1,0,1, 0,0,0,0, 1,1,1,1]
def crossPair : List Int := [-1,0,0,1, -1,0,0,1, 1,1,1,0]
def oneDeficit : List Int := [-1,0,0,0, 0,0,0,0, 1,1,1,1]
def crossSingleton : List Int := [-1,0,0,1, 0,0,0,0, 0,1,1,1]

theorem same_pair_orbit : cert samePair [4,5] = true := by decide
theorem cross_pair_orbit : cert crossPair [4,8] = true := by decide
theorem one_deficit_orbit : cert oneDeficit [4] = true := by decide
theorem same_singleton_orbit : cert oneDeficit [4,5] = true := by decide
theorem cross_singleton_orbit : cert crossSingleton [4,8] = true := by decide

theorem sole_majority (p m M : Int) (hp : 5 <= p) (hm : 1 <= m)
    (hM : M <= 2*m+1) (hcap : p-1 <= max 0 (M-m-2)) :
    p <= m ∧ 2*p+1 <= M := by omega

theorem nonconstant_projection_cap (p m M B : Int)
    (hM : M <= 2*p-2) (hB : B = max 0 (M-m-1))
    (_hm : 0 <= m) (hN : M <= 2*m+1) (hp : 5 <= p) : B <= p-2 := by omega

theorem two_exterior_budget (p m n X Y : Int) (_hp : 5 <= p)
    (hx : X <= m-1) (hy : Y <= n-1) (hcap : p-1 <= X+Y) : p+1 <= m+n := by omega

theorem two_variable_majorities (p B C : Int) (hp : 5 <= p)
    (hb : B <= p-2) (hc : C <= p-2)
    (hcap : p-1 <= max 0 (B-1)+max 0 (C-1)) :
    3 <= B ∧ 3 <= C ∧ p+1 <= B+C := by omega

theorem sole_constant_length (p m : Int) (_hp : 5 <= p)
    (hm : p <= m) (hupper : 2*m <= 3*p-5) :
    2*p < 2*m+1 ∧ 2*m+1 < 3*p := by omega

theorem two_exterior_rank_one (p m n : Int) (_hp : 5 <= p)
    (hm : 2*m <= 3*p-5) (hn : 2*n <= 3*p-5) :
    m+n-2 < 3*(p-1) := by omega

#print axioms same_pair_orbit
#print axioms cross_pair_orbit
#print axioms one_deficit_orbit
#print axioms same_singleton_orbit
#print axioms cross_singleton_orbit
#print axioms sole_majority
#print axioms nonconstant_projection_cap
#print axioms two_exterior_budget
#print axioms two_variable_majorities
#print axioms sole_constant_length
#print axioms two_exterior_rank_one
end ExteriorDeficit118
