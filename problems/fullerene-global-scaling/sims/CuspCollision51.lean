import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 20000
namespace CuspCollision51

abbrev E := Int × Int

def addE (x y : E) : E := (x.1+y.1,x.2+y.2)
def subE (x y : E) : E := (x.1-y.1,x.2-y.2)
def mulE (x y : E) : E := (x.1*y.1-x.2*y.2,x.1*y.2+x.2*y.1+x.2*y.2)
def conjE (x : E) : E := (x.1+x.2,-x.2)
def theta : E := (1,1)
def thetaBar : E := (2,-1)
def coord (v : Array E) (i : Nat) : E := v[i]?.getD (0,0)
def gramRow (v : Array E) (i : Nat) : E :=
  addE (mulE (-3,0) (coord v i))
    (addE (if i=0 then (0,0) else mulE thetaBar (coord v (i-1)))
      (mulE theta (coord v (i+1))))

-- x_1 is the first star arm.  x_7-x_6 is a same-cap arm.
def root1 : Array E := #[(-2,1),(-2,2),(-1,2),(0,1),(0,0),(-1,0),(-2,1),(-2,2),(-1,2),(0,1)]
def root7 : Array E := #[(-1,0),(-2,1),(-2,2),(-1,2),(0,1),(0,0),(-2,1),(-2,2),(-1,2),(0,1)]

theorem root1_gram : (List.range 10).map (gramRow root1) =
  [(2,-1),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0),(0,0)] := by decide

theorem root7_gram : (List.range 10).map (gramRow root7) =
  [(0,0),(0,0),(0,0),(0,0),(0,0),(-2,1),(2,-1),(0,0),(0,0),(0,0)] := by decide

def pairRows (v : Array E) : List E → Nat → E
  | [], _ => (0,0)
  | x::xs, j => addE (mulE (conjE x) (coord v j)) (pairRows v xs (j+1))
def pair (r v : Array E) : E := pairRows v ((List.range 10).map (gramRow r)) 0

theorem root1_pair (v : Array E) : pair root1 v = mulE theta (coord v 0) := by
  unfold pair
  rw [root1_gram]
  simp [pairRows, addE, mulE, conjE, theta]

theorem root7_pair (v : Array E) : pair root7 v = mulE theta (subE (coord v 6) (coord v 5)) := by
  unfold pair
  rw [root7_gram]
  simp [pairRows, addE, mulE, conjE, subE, theta, Prod.mk.injEq] <;> omega

theorem root1_norm : pair root1 root1=(-3,0) := by decide
theorem root7_norm : pair root7 root7=(-3,0) := by decide
theorem root7_transverse : coord root7 5=(0,0) := by decide

-- Euler and Gauss-Bonnet yield t >= 2*p+k-2 and p >= 6-2*k.
-- Alexandrov-Huber and pi*sqrt(3)/6 > 4/5 give 4*(6-p)*t < 5*k^2.
-- These three exact integer inequalities rule out every side with <=5 defects.
theorem small_disk_impossible (k p t : Int) (hk : k=1 ∨ k=2)
    (hp : 6-2*k ≤ p) (hp5 : p≤5) (ht : 2*p+k-2≤t)
    (harea : 4*(6-p)*t < 5*k^2) : False := by
  have h : p=2 ∨ p=3 ∨ p=4 ∨ p=5 := by omega
  rcases hk with rfl|rfl <;> rcases h with rfl|rfl|rfl|rfl <;> omega

theorem small_cycle_six_six (p q b : Nat) (hs : p+q+b=12)
    (hp : 6≤p) (hq : 6≤q) : p=6 ∧ q=6 ∧ b=0 := by omega

-- A rank-eight block in the conjugate orientation, with first basis root fixed.
def q8 (a b c d e f g h : Int) : Int :=
  a*a+a*b+b*b+c*c+c*d+d*d+e*e+e*f+f*f+g*g+g*h+h*h-
    (a*c+a*d+b*d+c*e+c*f+d*f+e*g+e*h+f*h)
def q6 (a b e f g h : Int) : Int :=
  2*a*a+2*a*b+2*b*b-a*e-2*a*f+b*e-b*f+e*e+e*f-e*g-e*h+f*f-f*h+g*g+g*h+h*h

theorem complement_substitution (a b e f g h : Int) :
  q8 a b (a-b) (a+2*b) e f g h=q6 a b e f g h := by
  unfold q8 q6
  grind

def gram6 : List (List Int) := [[4,2,-1,-2,0,0],[2,4,1,-1,0,0],[-1,1,2,1,-1,-1],[-2,-1,1,2,0,-1],[0,0,-1,0,2,1],[0,0,-1,-1,1,2]]
def dotList (x y : List Int) : Int := (x.zipWith (·*·) y).sum
def vec6 (a b e f g h : Int) : List Int := [a,b,e,f,g,h]
theorem gram6_form (a b e f g h : Int) :
  dotList (vec6 a b e f g h) (gram6.map (fun row => dotList row (vec6 a b e f g h))) = 2*q6 a b e f g h := by
  simp [dotList,vec6,gram6,q6,List.zipWith,List.sum]
  grind

def det : Nat → List (List Int) → Int
  | 0, _ => 1
  | k+1, rows => ((List.range (k+1)).map fun j =>
      (-1)^j * (rows.headD [])[j]?.getD 0 * det k (rows.tail.map (fun row => row.eraseIdx j))).sum

theorem gram6_det : det 6 gram6 = 3 := by decide
theorem gram6_unit_minor : det 5 (gram6.tail.map List.tail) = 4 := by decide

-- Uniform g-factor cancellation in the bounded-rank congruence count.
theorem cancel_g (g N s C A : Nat) (hs : 0<s) (hA : A≤C*g^(2*s-1)) :
  g * N^s * A ≤ C * (g^2*N)^s := by
  calc
    g*N^s*A ≤ g*N^s*(C*g^(2*s-1)) := Nat.mul_le_mul_left _ hA
    _ = C*(g*g^(2*s-1))*N^s := by ac_rfl
    _ = C*(g^2*N)^s := by
      have hpow : g*g^(2*s-1)=g^(2*s) := by
        calc
          _ = g^1*g^(2*s-1) := by simp
          _ = g^(1+(2*s-1)) := by rw [Nat.pow_add]
          _ = _ := by congr 1; omega
      rw [hpow,Nat.mul_pow, ← Nat.pow_mul]
      ac_rfl

-- Character sign at p=2 and p=3 via literal transfer tables.
def states (p : Nat) : List E := (List.range p).flatMap (fun (a : Nat) => (List.range p).map (fun (b : Nat) => ((Int.ofNat a),(Int.ofNat b))))
def qNorm (x : E) : Int := x.1*x.1+x.1*x.2+x.2*x.2
def cross (x y : E) : Int := x.1*y.1+x.1*y.2+x.2*y.2
def cross6 (x y : E) : Int := (x.1-x.2)*y.1+(2*x.1+x.2)*y.2

-- DP state: (last lattice pair, residue, multiplicity), one row per state/residue.
def entries (p : Nat) : List (E × Nat) := (states p).flatMap (fun x => (List.range p).map (fun t => (x,t)))
def initial (p : Nat) (scale : Int) : List (E × Nat × Nat) :=
  (entries p).map (fun (x,t) => (x,t,if (scale*qNorm x)%(p:Int)=(t:Int) then 1 else 0))
def extend (p : Nat) (crossTerm : E → E → Int) (prev : List (E × Nat × Nat)) : List (E × Nat × Nat) :=
  (entries p).map fun (y,t) => (y,t,(prev.map (fun (x,u,c) =>
    if ((u:Int)+qNorm y-crossTerm x y)%(p:Int)=(t:Int) then c else 0)).sum)
def hist (p : Nat) (rows : List (E × Nat × Nat)) : List Nat :=
  (List.range p).map (fun t => (rows.map (fun (_,u,c) => if u=t then c else 0)).sum)
def hist8 (p : Nat) : List Nat := hist p (extend p cross (extend p cross (extend p cross (initial p 1))))
def hist6 (p : Nat) : List Nat := hist p (extend p cross (extend p cross6 (initial p 2)))

theorem hist8_two : hist8 2=[136,120] := by decide
theorem hist6_two : hist6 2=[28,36] := by decide
theorem hist8_three : hist8 3=[2241,2160,2160] := by decide
theorem hist6_three : hist6 3=[243,216,270] := by decide

-- Literal quadratic expressions of the transfer recurrence.
theorem q8_chain (a b c d e f g h : Int) :
  q8 a b c d e f g h = qNorm (a,b)+qNorm (c,d)+qNorm (e,f)+qNorm (g,h)
      -cross (a,b) (c,d)-cross (c,d) (e,f)-cross (e,f) (g,h) := by
  simp [q8,qNorm,cross]
  grind

theorem q6_chain (a b e f g h : Int) :
  q6 a b e f g h = 2*qNorm (a,b)+qNorm (e,f)+qNorm (g,h)
      -cross6 (a,b) (e,f)-cross (e,f) (g,h) := by
  simp [q6,qNorm,cross,cross6]
  grind

def normE (x : E) : Int := qNorm x

theorem norm_mul (x y : E) : normE (mulE x y)=normE x*normE y := by
  simp [normE,qNorm,mulE]
  grind

-- A nontrivial unit reflection requires N(alpha-1)=3*d^2*t <=4, t>=1.
theorem reflection_norm (d t N : Nat) (hd : 1≤d) (ht : 1≤t)
    (hN : N=3*d*d*t) (hN4 : N≤4) : d=1 ∧ N=3 := by
  have hD : d=1 := by
    by_cases h : d=1
    · exact h
    · have h2 : 2≤d := by omega
      have h12 : 12≤3*d*d*t := calc
        12 = 3*2*2*1 := by decide
        _ ≤ 3*d*d*t := Nat.mul_le_mul (Nat.mul_le_mul (Nat.mul_le_mul (by decide) h2) h2) ht
      omega
  subst d
  simp at hN
  omega

def units : List E := [(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)]
theorem reflection_units : (units.filter fun a => normE (subE a (1,0))==3)=[(-1,1),(0,-1)] := by decide

-- The rank-14 hexagonal shell leading coefficient.
def coeff14 : List Int := [1,-7,28,-77,161,-266,357,-393,357,-266,161,-77,28,-7,1]
def poly14 (x : Int) : Int := ((List.range 15).map fun i => coeff14[i]?.getD 0*x^i).sum

theorem poly14_identity (x : Int) : poly14 x=(1-x+x*x)^7 := by
  simp [poly14,coeff14,List.range,List.range.loop,List.sum]
  grind

def integralNumer14 : Int := 6*((List.range 15).map fun (i : Nat) => coeff14[i]?.getD 0*(360360/(Int.ofNat i+1))).sum
theorem integral14_value : 572*integralNumer14=1139*360360 := by decide
theorem pair14_coeff : (1139 : Nat)*2*82368=67*572*16*17*18 := by decide

#print axioms q8_chain
#print axioms q6_chain
#print axioms norm_mul
#print axioms reflection_norm
#print axioms reflection_units
#print axioms poly14_identity
#print axioms integral14_value
#print axioms pair14_coeff

#print axioms root1_pair
#print axioms root7_pair
#print axioms root1_norm
#print axioms root7_norm
#print axioms root7_transverse
#print axioms small_disk_impossible
#print axioms small_cycle_six_six
#print axioms complement_substitution
#print axioms gram6_form
#print axioms gram6_det
#print axioms gram6_unit_minor
#print axioms cancel_g
#print axioms hist8_two
#print axioms hist6_two
#print axioms hist8_three
#print axioms hist6_three
end CuspCollision51
