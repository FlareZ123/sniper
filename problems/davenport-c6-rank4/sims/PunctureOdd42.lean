import Std

namespace DavenportPuncture42
abbrev F := Fin 5
abbrev Point := Fin 4 → F

def negPoint (x : Point) : Point := fun i => -x i

def zeroPoint : Point := fun _ => 0

def basis (i : Fin 4) : Point := fun j => if i = j then 1 else 0

def pairProbe (i j : Fin 4) : Point := fun k => if i = k ∨ j = k then 1 else 0

-- All modular algebra lemmas are kernel-decided on their literal finite domain.
theorem fadd_assoc : ∀ a b c : F, a+b+c=a+(b+c) := by decide
theorem fadd_comm : ∀ a b : F, a+b=b+a := by decide
theorem fmul_add : ∀ a b c : F, a*(b+c)=a*b+a*c := by decide
theorem fadd_mul : ∀ a b c : F, (a+b)*c=a*c+b*c := by decide
theorem fdouble_zero : ∀ a : F, a+a=0 → a=0 := by decide
theorem fadd_neg : ∀ a : F, a+(-a)=0 := by decide
theorem fneg_product : ∀ a b c : F, a*(-b)*(-c)=a*b*c := by decide
theorem fsum_cancel : ∀ a b : F, (a+b)+(a+(-b))=a+a := by decide
theorem fodd : ∀ a b : F, a+b=0 → b= -a := by decide

structure Quad where
  c : F
  d0 : F
  d1 : F
  d2 : F
  d3 : F
  p01 : F
  p02 : F
  p03 : F
  p12 : F
  p13 : F
  p23 : F
  deriving DecidableEq

def Quad.eval (q : Quad) (x : Point) : F :=
  q.c + q.d0*x 0*x 0 + q.d1*x 1*x 1 + q.d2*x 2*x 2 + q.d3*x 3*x 3 +
  q.p01*x 0*x 1 + q.p02*x 0*x 2 + q.p03*x 0*x 3 +
  q.p12*x 1*x 2 + q.p13*x 1*x 3 + q.p23*x 2*x 3

theorem eval_neg (q : Quad) (x : Point) : q.eval (negPoint x) = q.eval x := by
  simp only [Quad.eval,negPoint,fneg_product]

@[simp] theorem eval_zero (q : Quad) : q.eval zeroPoint = q.c := by
  simp [Quad.eval,zeroPoint,Fin.mul_zero,Fin.add_zero]

theorem eval_e0 (q : Quad) : q.eval (basis 0) = q.c+q.d0 := by simp [Quad.eval,basis,Fin.mul_zero,Fin.mul_one,Fin.add_zero]
theorem eval_e1 (q : Quad) : q.eval (basis 1) = q.c+q.d1 := by simp [Quad.eval,basis,Fin.mul_zero,Fin.mul_one,Fin.add_zero]
theorem eval_e2 (q : Quad) : q.eval (basis 2) = q.c+q.d2 := by simp [Quad.eval,basis,Fin.mul_zero,Fin.mul_one,Fin.add_zero]
theorem eval_e3 (q : Quad) : q.eval (basis 3) = q.c+q.d3 := by simp [Quad.eval,basis,Fin.mul_zero,Fin.mul_one,Fin.add_zero]

theorem eval_e01 (q : Quad) : q.eval (pairProbe 0 1) = q.c+q.d0+q.d1+q.p01 := by simp [Quad.eval,pairProbe,Fin.mul_zero,Fin.mul_one,Fin.add_zero]
theorem eval_e02 (q : Quad) : q.eval (pairProbe 0 2) = q.c+q.d0+q.d2+q.p02 := by simp [Quad.eval,pairProbe,Fin.mul_zero,Fin.mul_one,Fin.add_zero]
theorem eval_e03 (q : Quad) : q.eval (pairProbe 0 3) = q.c+q.d0+q.d3+q.p03 := by simp [Quad.eval,pairProbe,Fin.mul_zero,Fin.mul_one,Fin.add_zero]
theorem eval_e12 (q : Quad) : q.eval (pairProbe 1 2) = q.c+q.d1+q.d2+q.p12 := by simp [Quad.eval,pairProbe,Fin.mul_zero,Fin.mul_one,Fin.add_zero]
theorem eval_e13 (q : Quad) : q.eval (pairProbe 1 3) = q.c+q.d1+q.d3+q.p13 := by simp [Quad.eval,pairProbe,Fin.mul_zero,Fin.mul_one,Fin.add_zero]
theorem eval_e23 (q : Quad) : q.eval (pairProbe 2 3) = q.c+q.d2+q.d3+q.p23 := by simp [Quad.eval,pairProbe,Fin.mul_zero,Fin.mul_one,Fin.add_zero]

/-- Eleven probes determine a quadratic even polynomial in four variables. -/
theorem quad_probe_zero (q : Quad)
  (h0 : q.eval zeroPoint=0)
  (he : ∀ i, q.eval (basis i)=0)
  (hp : ∀ i j : Fin 4, i<j → q.eval (pairProbe i j)=0) : ∀ x, q.eval x=0 := by
  have hc : q.c=0 := by simpa using h0
  have h1 : q.d0=0 := by simpa [eval_e0,hc,Fin.zero_add] using he 0
  have h2 : q.d1=0 := by simpa [eval_e1,hc,Fin.zero_add] using he 1
  have h3 : q.d2=0 := by simpa [eval_e2,hc,Fin.zero_add] using he 2
  have h4 : q.d3=0 := by simpa [eval_e3,hc,Fin.zero_add] using he 3
  have h01 : q.p01=0 := by simpa [eval_e01,hc,h1,h2,Fin.zero_add] using hp 0 1 (by decide)
  have h02 : q.p02=0 := by simpa [eval_e02,hc,h1,h3,Fin.zero_add] using hp 0 2 (by decide)
  have h03 : q.p03=0 := by simpa [eval_e03,hc,h1,h4,Fin.zero_add] using hp 0 3 (by decide)
  have h12 : q.p12=0 := by simpa [eval_e12,hc,h2,h3,Fin.zero_add] using hp 1 2 (by decide)
  have h13 : q.p13=0 := by simpa [eval_e13,hc,h2,h4,Fin.zero_add] using hp 1 3 (by decide)
  have h23 : q.p23=0 := by simpa [eval_e23,hc,h3,h4,Fin.zero_add] using hp 2 3 (by decide)
  intro x
  simp [Quad.eval,hc,h1,h2,h3,h4,h01,h02,h03,h12,h13,h23,Fin.zero_mul]

/-- Rank-free test: if the symmetric sum of a centered polynomial is quadratic,
zero and the ten literal probes suffice for full oddness. -/
theorem odd_probe (f : Point → F) (q : Quad)
  (hquad : ∀ x, f x + f (negPoint x) = q.eval x)
  (h0 : f zeroPoint = 0)
  (he : ∀ i, f (basis i) + f (negPoint (basis i))=0)
  (hp : ∀ i j : Fin 4, i<j → f (pairProbe i j)+f (negPoint (pairProbe i j))=0) :
  ∀ x, f (negPoint x)= -f x := by
  have hn : negPoint zeroPoint = zeroPoint := by funext i; change -(0 : F) = 0; decide
  have hz : q.eval zeroPoint=0 := by rw [←hquad,hn,h0]; decide
  have qe : ∀ i, q.eval (basis i)=0 := by intro i; rw [←hquad]; exact he i
  have qp : ∀ i j : Fin 4, i<j → q.eval (pairProbe i j)=0 := by intro i j h; rw [←hquad]; exact hp i j h
  intro x
  apply fodd (f x) (f (negPoint x))
  rw [hquad]
  exact quad_probe_zero q hz qe qp x

-- Degree-at-most-three monomials, allowing repeated coordinate indices.
local instance : Std.Associative (fun (a b : F) => a+b) := ⟨fadd_assoc⟩
local instance : Std.Commutative (fun (a b : F) => a+b) := ⟨fadd_comm⟩
local instance : Std.Associative (fun (a b : F) => a*b) := ⟨Fin.mul_assoc⟩
local instance : Std.Commutative (fun (a b : F) => a*b) := ⟨Fin.mul_comm⟩

def addPoint (a b : Point) : Point := fun i => a i + b i

def Quad.zero : Quad := ⟨0,0,0,0,0,0,0,0,0,0,0⟩
def Quad.const (a : F) : Quad := ⟨a,0,0,0,0,0,0,0,0,0,0⟩
def Quad.add (q r : Quad) : Quad := ⟨q.c+r.c,q.d0+r.d0,q.d1+r.d1,q.d2+r.d2,q.d3+r.d3,q.p01+r.p01,q.p02+r.p02,q.p03+r.p03,q.p12+r.p12,q.p13+r.p13,q.p23+r.p23⟩

def Quad.pair (a : F) (i j : Fin 4) : Quad :=
  ⟨0,if (i = 0 ∧ j = 0) then a else 0,
  if (i = 1 ∧ j = 1) then a else 0,
  if (i = 2 ∧ j = 2) then a else 0,
  if (i = 3 ∧ j = 3) then a else 0,
  if (i = 0 ∧ j = 1) ∨ (i = 1 ∧ j = 0) then a else 0,
  if (i = 0 ∧ j = 2) ∨ (i = 2 ∧ j = 0) then a else 0,
  if (i = 0 ∧ j = 3) ∨ (i = 3 ∧ j = 0) then a else 0,
  if (i = 1 ∧ j = 2) ∨ (i = 2 ∧ j = 1) then a else 0,
  if (i = 1 ∧ j = 3) ∨ (i = 3 ∧ j = 1) then a else 0,
  if (i = 2 ∧ j = 3) ∨ (i = 3 ∧ j = 2) then a else 0⟩

theorem eval_const (a : F) (x : Point) : (Quad.const a).eval x = a := by
  simp [Quad.const,Quad.eval,Fin.zero_mul,Fin.add_zero]

theorem eval_Qzero (x : Point) : Quad.zero.eval x=0 := by
  simp [Quad.zero,Quad.eval,Fin.zero_mul]

theorem eval_add (q r : Quad) (x : Point) : (q.add r).eval x = q.eval x+r.eval x := by
  simp only [Quad.add,Quad.eval,fadd_mul]
  ac_rfl

theorem fin4_cases (i : Fin 4) : i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by decide +revert

theorem eval_pair (a : F) (i j : Fin 4) (x : Point) : (Quad.pair a i j).eval x = a*x i*x j := by
  rcases fin4_cases i with h|h|h|h <;> subst i <;>
  rcases fin4_cases j with h|h|h|h <;> subst j <;>
  simp [Quad.pair,Quad.eval,Fin.zero_mul,Fin.zero_add,Fin.add_zero] <;> ac_rfl

-- The three short scalar shift identities are checked on all field elements.
theorem symLin : ∀ c x : F, (c+x)+(c+(-x))=2*c := by decide
theorem symQuad : ∀ c d x y : F,
  (c+x)*(d+y)+(c+(-x))*(d+(-y))=2*c*d+2*x*y := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 8192 in
theorem symCub : ∀ c d e x y z : F,
  (c+x)*(d+y)*(e+z)+(c+(-x))*(d+(-y))*(e+(-z))=
  2*c*d*e+2*c*y*z+2*d*x*z+2*e*x*y := by decide

inductive Monomial where
  | constant (a : F)
  | linear (a : F) (i : Fin 4)
  | quadratic (a : F) (i j : Fin 4)
  | cubic (a : F) (i j k : Fin 4)

def Monomial.eval (m : Monomial) (x : Point) : F := match m with
  | .constant a => a
  | .linear a i => a*x i
  | .quadratic a i j => a*(x i*x j)
  | .cubic a i j k => a*(x i*x j*x k)

def Monomial.symPart (m : Monomial) (c : Point) : Quad := match m with
  | .constant a => .const (a+a)
  | .linear a i => .const (a*(2*c i))
  | .quadratic a i j => (Quad.const (a*(2*c i*c j))).add (Quad.pair (2*a) i j)
  | .cubic a i j k =>
      (((Quad.const (a*(2*c i*c j*c k))).add (Quad.pair (2*a*c i) j k)).add
        (Quad.pair (2*a*c j) i k)).add (Quad.pair (2*a*c k) i j)

theorem eval_symPart (m : Monomial) (c x : Point) :
  m.eval (addPoint c x)+m.eval (addPoint c (negPoint x)) = (m.symPart c).eval x := by
  cases m with
  | constant a => simp [Monomial.eval,Monomial.symPart,eval_const]
  | linear a i =>
    simp only [Monomial.eval,Monomial.symPart,eval_const,addPoint,negPoint,← fmul_add,symLin]
  | quadratic a i j =>
    simp only [Monomial.eval,Monomial.symPart,eval_const,eval_add,eval_pair,addPoint,negPoint,← fmul_add,symQuad]
    rw [fmul_add]
    ac_rfl
  | cubic a i j k =>
    simp only [Monomial.eval,Monomial.symPart,eval_const,eval_add,eval_pair,addPoint,negPoint,← fmul_add,symCub]
    simp only [fmul_add]
    ac_rfl

def polyEval (p : List Monomial) (x : Point) : F :=
  p.foldr (fun m r => m.eval x+r) 0

def polySymPart (p : List Monomial) (c : Point) : Quad :=
  p.foldr (fun m r => (m.symPart c).add r) Quad.zero

theorem poly_sym (p : List Monomial) (c x : Point) :
  polyEval p (addPoint c x)+polyEval p (addPoint c (negPoint x)) = (polySymPart p c).eval x := by
  induction p with
  | nil => simp [polyEval,polySymPart,eval_Qzero]
  | cons m p ih =>
    simp only [polyEval,polySymPart,List.foldr_cons,eval_add] at ih ⊢
    rw [← eval_symPart,← ih]
    ac_rfl

/-- Full literal polynomial interface, including arbitrary center and all
monomials of total degree <=3. No rank or distinct-label assumptions. -/
theorem centered_cubic_odd_probe (p : List Monomial) (c : Point)
  (h0 : polyEval p (addPoint c zeroPoint)=0)
  (he : ∀ i, polyEval p (addPoint c (basis i)) + polyEval p (addPoint c (negPoint (basis i)))=0)
  (hp : ∀ i j : Fin 4, i<j → polyEval p (addPoint c (pairProbe i j)) + polyEval p (addPoint c (negPoint (pairProbe i j)))=0) :
  ∀ x, polyEval p (addPoint c (negPoint x))= -(polyEval p (addPoint c x)) := by
  exact odd_probe (fun x => polyEval p (addPoint c x)) (polySymPart p c) (poly_sym p c) h0 he hp

#print axioms eval_symPart
#print axioms poly_sym
#print axioms centered_cubic_odd_probe

#print axioms quad_probe_zero
#print axioms odd_probe
end DavenportPuncture42
