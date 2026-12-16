import Std
namespace Ogle47

-- Core rational lemmas for the original concrete witnesses and the
-- general single-radius mechanism. No geometry/integration axioms.
theorem sq_nonneg (q : Rat) : 0 ≤ q*q := by
  rcases (Rat.le_total : (0:Rat) ≤ q ∨ q ≤ 0) with h | h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -q := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

def X (q : Rat) : Rat := (1-q*q)/(1+q*q)
def Y (q : Rat) : Rat := (2*q)/(1+q*q)

theorem circle_identity (q : Rat) : X q * X q + Y q * Y q = 1 := by
  have hq := sq_nonneg q
  have h : 0 < 1+q*q := by grind
  unfold X Y
  grind

theorem circle_injective (s t : Rat) (hx : X s = X t) (hy : Y s = Y t) : s=t := by
  have hs : 0 < 1+s*s := by have := sq_nonneg s; grind
  have ht : 0 < 1+t*t := by have := sq_nonneg t; grind
  have hi : Y s = s*(1+X s) := by unfold X Y; grind
  have hj : Y t = t*(1+X t) := by unfold X Y; grind
  have hp : 1+X t ≠ 0 := by unfold X; grind
  grind

def Z (b : Bool) : Rat := if b then 4/5 else 3/5
def R (b : Bool) : Rat := if b then 3/5 else 4/5
def sample (b : Bool) (k : Nat) : Rat × Rat × Rat :=
  (R b*X (k:Rat), R b*Y (k:Rat), Z b)

theorem sample_unit (b : Bool) (k : Nat) :
  (sample b k).1*(sample b k).1 + (sample b k).2.1*(sample b k).2.1 + (sample b k).2.2*(sample b k).2.2 = 1 := by
  have h := circle_identity (k:Rat)
  cases b <;> simp [sample,R,Z] <;> grind

theorem sample_injective (b c : Bool) (i j : Nat) (h : sample b i = sample c j) : b=c ∧ i=j := by
  have hz := congrArg (fun p : Rat × Rat × Rat => p.2.2) h
  have hx := congrArg (fun p : Rat × Rat × Rat => p.1) h
  have hy := congrArg (fun p : Rat × Rat × Rat => p.2.1) h
  cases b <;> cases c <;> simp [sample,R,Z] at hz hx hy ⊢ <;>
    first | (exfalso; grind) | (have he := circle_injective (i:Rat) (j:Rat) (by grind) (by grind); exact Rat.natCast_inj.mp he)

def eval (r a b c d : Rat) (p : Rat × Rat × Rat) : Rat :=
  a/r + (b*p.1+c*p.2.1+d*p.2.2)/(r*r)

-- Distinct rank anchors t=0,1,2 on lower ring and t=0 on upper.
theorem four_anchors (a b c d : Rat)
    (h0 : eval 1 a b c d (sample false 0)=0)
    (h1 : eval 1 a b c d (sample false 1)=0)
    (h2 : eval 1 a b c d (sample false 2)=0)
    (h3 : eval 1 a b c d (sample true 0)=0) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 := by
  simp [eval,sample,R,Z,X,Y] at h0 h1 h2 h3
  grind

theorem fit_and_growth (b : Bool) (k : Nat) :
    eval 2 (-6) 0 0 20 (sample b k) = (if b then 1 else 0) ∧
    eval 1 (-3) 0 0 5 (sample b k) = (if b then 1 else 0) ∧
    eval 2 (-6) 0 0 20 (sample b k) - eval 2 (-3) 0 0 5 (sample b k) = (if b then 3/2 else 3/4) := by
  cases b <;> simp [eval,sample,R,Z] <;> grind

-- The literal sum of squares over m copies of each ring's value.
def mass (m : Nat) (a b : Rat) : Rat :=
  ((List.range m).map (fun _ => a*a)).sum + ((List.range m).map (fun _ => b*b)).sum

theorem sum_constant (m : Nat) (a : Rat) : ((List.range m).map (fun _ => a)).sum = (m:Rat)*a := by
  induction m with
  | zero => simp
  | succ m ih => rw [List.range_succ,List.map_append,List.sum_append,ih]; simp; grind

theorem amplification (m : Nat) (hm : 0<m) : mass m 0 1 > 0 ∧ mass m (3/4) (3/2) = 45/16*mass m 0 1 ∧ mass m (3/4) (3/2) > mass m 0 1 := by
  simp [mass,sum_constant]
  have h : (0:Rat)<(m:Rat) := by exact_mod_cast hm
  grind

-- General degree-independent mechanism: any full-rank set with
-- normalized angular latitudes y in [0,1] and eta>0 sees this residual.
theorem band_identity (t c eta y : Rat) (he : eta ≠ 0) :
    y - ((-c/eta)*t + ((c+eta*y)/eta)*t*t) = c*t*(1-t)/eta+(1-t*t)*y := by grind

theorem band_growth (t c eta y : Rat)
    (ht : 0<t) (ht1 : t<1) (hc : 0<c) (he : 0<eta) (hy : 0≤y) (hy1 : y≤1) :
    let a := c*t*(1-t)/eta
    let v := y - ((-c/eta)*t + ((c+eta*y)/eta)*t*t)
    0<a ∧ a≤v ∧ a*a*y*y≤v*v := by
  dsimp
  have hi := band_identity t c eta y (by grind)
  have hct := Rat.mul_pos hc ht
  have ha0 := Rat.mul_pos hct (show 0<1-t by grind)
  have heinv := Rat.inv_pos.mpr he
  have ha : 0<c*t*(1-t)/eta := by
    rw [Rat.div_def]
    exact Rat.mul_pos ha0 heinv
  have htp : 0≤(1-t)*(1+t) := Rat.mul_nonneg (by grind) (by grind)
  have ht2 : 0≤1-t*t := by grind
  have hyt := Rat.mul_nonneg ht2 hy
  let a := c*t*(1-t)/eta
  let v := y - ((-c/eta)*t + ((c+eta*y)/eta)*t*t)
  have hav : a≤v := by dsimp [a,v]; grind
  have haz : 0≤a := by dsimp [a]; grind
  have hyz : 0≤a*y := Rat.mul_nonneg haz hy
  have hab : a*y≤a := by
    have hp := Rat.mul_nonneg haz (show 0≤1-y by grind)
    grind
  have hsq := Rat.mul_nonneg (show 0≤v-a*y by grind) (show 0≤v+a*y by grind)
  change 0<a ∧ a≤v ∧ a*a*y*y≤v*v
  grind

-- Finite explicit continuous bound (analytic measure estimates remain paper proof).
theorem continuous_constants :
    (4/9+64/27:Rat)<3 ∧ (22/27:Rat)<1 ∧
    (6/(3/2)+9/(3/2)^2:Rat)=8 ∧
    (36+49*(16/4^2+16/4^3+8):Rat)<500 ∧
    (1/8-35/(2*280):Rat)=1/16 ∧
    (3*1000^2/(1024000):Rat)=375/128 ∧ (1:Rat)<375/128 := by grind

#print axioms circle_identity
#print axioms circle_injective
#print axioms sample_unit
#print axioms sample_injective
#print axioms four_anchors
#print axioms fit_and_growth
#print axioms amplification
#print axioms band_identity
#print axioms band_growth
#print axioms continuous_constants
end Ogle47
