import Std

namespace JointAnalytic6
/- Integer-scaled exact data: A2=2A, mu30=30mu, p30=30p,
S12600=12600Sigma, Gamma900=900Gamma. -/
def A2 : List (List Int) := [[-1,0,0],[1,-3,0],[0,1,-2]]
def mu30 : List Int := [20,4,1]
def p30 : List Int := [15,4,1,2,8]
def jumps : List (List Int) := [[1,0,0],[1,-1,0],[1,0,-1],[0,0,1],[0,1,0]]
def S12600 : List (List Int) := [[1400,-700,-420],[-700,1029,71],[-420,71,439]]
def dot (x y : List Int) : Int := (List.zipWith (· * ·) x y).foldl (· + ·) 0
def get (M : List (List Int)) (i j : Nat) : Int := M[i]![j]!
def inds : List Nat := [0,1,2]
def pairs : List (Nat × Nat) := inds.flatMap fun i => inds.map fun j => (i,j)
def Gamma900 (i j : Nat) : Int := 30 * (List.zipWith (fun w v => w*v[i]!*v[j]!) p30 jumps).foldl (· + ·) 0 - mu30[i]!*mu30[j]!
def cross (i j : Nat) : Int := (inds.map (fun k => get A2 i k * get S12600 k j + get S12600 i k * get A2 j k)).foldl (· + ·) 0

theorem probabilities : p30.foldl (· + ·) 0 = 30 ∧ p30.all (fun x => decide (x > 0)) = true := by decide
theorem expected_jumps : inds.all (fun i => (List.zipWith (fun w v => w*v[i]!) p30 jumps).foldl (· + ·) 0 == mu30[i]!) = true := by decide
theorem drift_equilibrium : inds.all (fun i => 2*mu30[i]! - dot A2[i]! mu30 == (if i=0 then 60 else 0)) = true := by decide
theorem lyapunov : pairs.all (fun (i,j) => 2*get S12600 i j - cross i j == 28*Gamma900 i j) = true := by decide

def det2 (i j : Nat) : Int := get S12600 i i * get S12600 j j - get S12600 i j * get S12600 j i
def det3 : Int := get S12600 0 0*(get S12600 1 1*get S12600 2 2-get S12600 1 2*get S12600 2 1)-get S12600 0 1*(get S12600 1 0*get S12600 2 2-get S12600 1 2*get S12600 2 0)+get S12600 0 2*(get S12600 1 0*get S12600 2 1-get S12600 1 1*get S12600 2 0)
theorem positive_minors : get S12600 0 0 * 9 = 12600 ∧ det2 0 1 * 16200 = 97*12600^2 ∧ det3*238140000 = 32201*12600^3 ∧ get S12600 0 0 > 0 ∧ det2 0 1 > 0 ∧ det3 > 0 := by decide
theorem published_pairs : (get S12600 0 1 + get S12600 0 2)*45 = -4*12600 ∧ (get S12600 1 1 + get S12600 1 2 + get S12600 2 1 + get S12600 2 2)*180 = 23*12600 ∧ get S12600 0 1*18 = -12600 ∧ get S12600 1 1*600 = 49*12600 := by decide

#print axioms probabilities
#print axioms expected_jumps
#print axioms drift_equilibrium
#print axioms lyapunov
#print axioms positive_minors
#print axioms published_pairs
end JointAnalytic6
