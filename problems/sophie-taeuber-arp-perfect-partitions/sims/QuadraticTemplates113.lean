import Std

/-! Arithmetic and cut certificates for the six- and eight-piece Pell families.
The geometric interpretation of `cutL`, `cutR`, `rot`, `flip` is proved in prose. -/
namespace QuadraticTemplates113

structure Shape where
  a : Int
  b : Int
  c : Int
  d : Int
  deriving DecidableEq, Repr

def area (s : Shape) : Int := 2*s.a*s.b-s.c*s.c-s.d*s.d

def rot (s : Shape) : Shape := ⟨s.b,s.a+s.b-s.c-s.d,s.b-s.c,s.b-s.d⟩
def flip (s : Shape) : Shape := ⟨s.b,s.a,s.c,s.d⟩
def R : Nat → Shape → Shape
  | 0, s => s
  | k+1, s => rot (R k s)
def orient (k : Nat) (f : Bool) (s : Shape) : Shape := if f then flip (R k s) else R k s

def cutL (s : Shape) (x : Int) : Shape :=
  let lo := max 0 (s.c-x)
  ⟨x,s.b-lo,s.c-lo,max 0 (x-s.a+s.d)⟩
def cutR (s : Shape) (x : Int) : Shape :=
  let hi := min s.b (s.a+s.b-s.d-x)
  ⟨s.a-x,hi,max 0 (s.c-x),max 0 (hi-s.b+s.d)⟩

def valid (s : Shape) : Prop := 0 < s.a ∧ 0 < s.b ∧ 0 ≤ s.c ∧ 0 ≤ s.d ∧
  s.c ≤ s.a ∧ s.c ≤ s.b ∧ s.d ≤ s.a ∧ s.d ≤ s.b

def leastA (s : Shape) : Prop := valid s ∧ s.a ≤ s.b ∧ s.c+s.d ≤ s.b

def split (s : Shape) (x : Int) (l : Shape) (lk : Nat) (lf : Bool)
    (r : Shape) (rk : Nat) (rf : Bool) : Prop :=
  0 < x ∧ x < s.a ∧ orient lk lf (cutL s x)=l ∧ orient rk rf (cutR s x)=r

-- Six-piece certificate. All shape coordinates are multiplied by 12.
def root6 (n : Int) : Shape := ⟨24*n,24*n,12*n,12*n⟩
def s60 (n m : Int) : Shape := ⟨12*(m-n),12*m,0,12*(m-n)⟩
def s61 (n m : Int) : Shape := ⟨12*(3*n-m),24*n,12*(2*n-m),12*n⟩
def s610 (n m : Int) : Shape := ⟨3*(3*n+m),12*(3*n-m),0,12*n⟩
def s611 (n m : Int) : Shape := ⟨3*(5*n-m),12*(3*n-m),0,12*(2*n-m)⟩
def l61 (n m : Int) : Shape := ⟨12*(m-n),3*(3*m-n),0,12*(m-n)⟩
def l62 (n m : Int) : Shape := ⟨3*(n+m),12*(m-n),0,0⟩
def l63 (n m : Int) : Shape := ⟨3*(7*n-3*m),3*(3*n+m),3*(m-n),3*(m-n)⟩
def l64 (n : Int) : Shape := ⟨12*n,12*n,0,12*n⟩
def l65 (n m : Int) : Shape := ⟨3*n+m,12*(3*n-m),0,0⟩
def l66 (n m : Int) : Shape := ⟨12*n-4*m,12*(3*n-m),0,12*(2*n-m)⟩

set_option maxHeartbeats 0 in
 theorem six_cuts (n m : Int) (hn : 0<n) (hl : 17*n ≤ 10*m) (hh : 5*m<9*n) :
  split (root6 n) (12*(m-n)) (s60 n m) 3 false (s61 n m) 0 false ∧
  split (R 1 (s60 n m)) (3*(3*m-n)) (l61 n m) 1 true (l62 n m) 2 true ∧
  split (R 1 (s61 n m)) (3*(3*n+m)) (s610 n m) 5 true (s611 n m) 2 true ∧
  split (R 2 (s610 n m)) (3*(7*n-3*m)) (l63 n m) 0 false (l64 n) 0 false ∧
  split (s611 n m) (3*n+m) (l65 n m) 0 false (l66 n m) 0 false := by
  simp [split,orient,R,rot,flip,cutL,cutR,root6,s60,s61,s610,s611,l61,l62,l63,l64,l65,l66,Shape.mk.injEq]
  omega

 theorem six_distinct (n m : Int) (hn : 0<n) (hl : 17*n≤10*m) (hh : 5*m<9*n) :
  leastA (l61 n m) ∧ leastA (l62 n m) ∧ leastA (l63 n m) ∧ leastA (l64 n) ∧
  leastA (l65 n m) ∧ leastA (l66 n m) ∧
  (l65 n m).a < (l66 n m).a ∧ (l66 n m).a < (l63 n m).a ∧
  (l63 n m).a < (l62 n m).a ∧ (l62 n m).a < (l61 n m).a ∧ (l61 n m).a < (l64 n).a := by
  simp [leastA,valid,l61,l62,l63,l64,l65,l66]
  omega

 theorem six_area (n m : Int) (z : Int) (hz : z=m*m-3*n*n) :
  area (l61 n m)=144*n*n+72*z ∧ area (l62 n m)=144*n*n+72*z ∧
  area (l63 n m)=144*n*n-72*z ∧ area (l64 n)=144*n*n ∧
  area (l65 n m)=144*n*n-24*z ∧ area (l66 n m)=144*n*n-48*z := by
  subst z
  simp [area,l61,l62,l63,l64,l65,l66]
  grind

 theorem six_step_norm (n m : Int) :
  (2*m+3*n)^2-3*(m+2*n)^2=m*m-3*n*n := by grind

 theorem six_step_guards (n m : Int) (hn : 0<n) (hl : 17*n≤10*m) (hh : 5*m<9*n)
    (he : n%2=0) (hc : (m-3*n)%12=0) :
  n < m+2*n ∧ 17*(m+2*n)≤10*(2*m+3*n) ∧ 5*(2*m+3*n)<9*(m+2*n) ∧
  (m+2*n)%2=0 ∧ ((2*m+3*n)-3*(m+2*n))%12=0 := by omega

 theorem six_cut_integrality (n m : Int) (he : n%2=0) (hc : (m-3*n)%12=0) :
    (3*(3*m-n))%12=0 ∧ (3*(3*n+m))%12=0 ∧ (3*(7*n-3*m))%12=0 ∧ (3*n+m)%12=0 := by omega

 theorem six_seed : 0<(38:Int) ∧ 17*38≤10*66 ∧ 5*66<9*38 ∧
    38%2=0 ∧ (66-3*38)%12=0 ∧ 66*66-3*38*38=24 := by decide

-- Eight-piece certificate. Here actual side is n=8q and parameter m=8p.
def root8 (q : Int) : Shape := ⟨16*q,16*q,8*q,8*q⟩
def s80 (p q : Int) : Shape := ⟨4*p-8*q,4*p,0,4*p-8*q⟩
def s81 (p q : Int) : Shape := ⟨24*q-4*p,16*q,16*q-4*p,8*q⟩
def s810 (p q : Int) : Shape := ⟨16*q-4*p,16*q,0,16*q-4*p⟩
def s811 (q : Int) : Shape := ⟨8*q,16*q,0,8*q⟩
def s8111 (q : Int) : Shape := ⟨8*q,13*q,0,8*q⟩
def s81111 (q : Int) : Shape := ⟨6*q,11*q,0,6*q⟩
def l81 (p q : Int) : Shape := ⟨4*p-8*q,3*p-2*q,0,4*p-8*q⟩
def l82 (p q : Int) : Shape := ⟨4*p-8*q,p+2*q,0,0⟩
def l83 (p q : Int) : Shape := ⟨16*q-4*p,12*q-p,0,16*q-4*p⟩
def l84 (p q : Int) : Shape := ⟨16*q-4*p,4*q+p,0,0⟩
def l85 (q : Int) : Shape := ⟨3*q,8*q,0,0⟩
def l86 (q : Int) : Shape := ⟨2*q,13*q,0,2*q⟩
def l87 (q : Int) : Shape := ⟨6*q,7*q,0,6*q⟩
def l88 (q : Int) : Shape := ⟨4*q,6*q,0,0⟩

set_option maxHeartbeats 0 in
 theorem eight_cuts (p q : Int) (hq : 0<q) (hl : 31*q≤10*p) (hh : 10*p≤32*q) :
  split (root8 q) (4*p-8*q) (s80 p q) 3 false (s81 p q) 0 false ∧
  split (R 1 (s80 p q)) (3*p-2*q) (l81 p q) 1 true (l82 p q) 2 false ∧
  split (s81 p q) (16*q-4*p) (s810 p q) 3 false (s811 q) 0 false ∧
  split (R 1 (s810 p q)) (12*q-p) (l83 p q) 1 true (l84 p q) 2 false ∧
  split (R 1 (s811 q)) (13*q) (s8111 q) 1 true (l85 q) 2 true ∧
  split (s8111 q) (2*q) (l86 q) 0 false (s81111 q) 0 false ∧
  split (R 1 (s81111 q)) (7*q) (l87 q) 1 true (l88 q) 2 true := by
  simp [split,orient,R,rot,flip,cutL,cutR,root8,s80,s81,s810,s811,s8111,s81111,l81,l82,l83,l84,l85,l86,l87,l88,Shape.mk.injEq]
  omega

 theorem eight_distinct (p q : Int) (hq : 0<q) (hl : 31*q≤10*p) (hh : 10*p≤32*q) :
  leastA (l81 p q) ∧ leastA (l82 p q) ∧ leastA (l83 p q) ∧ leastA (l84 p q) ∧
  leastA (l85 q) ∧ leastA (l86 q) ∧ leastA (l87 q) ∧ leastA (l88 q) ∧
  (l86 q).a < (l85 q).a ∧ (l85 q).a < (l83 p q).a ∧ (l83 p q).a=(l84 p q).a ∧
  (l83 p q).a < (l88 q).a ∧ (l88 q).a < (l81 p q).a ∧ (l81 p q).a=(l82 p q).a ∧
  (l81 p q).a < (l87 q).a ∧ (l81 p q).d>0 ∧ (l82 p q).d=0 ∧
  (l83 p q).d>0 ∧ (l84 p q).d=0 := by
  simp [leastA,valid,l81,l82,l83,l84,l85,l86,l87,l88]
  omega

 theorem eight_area (p q : Int) (e : Int) (he : e=p*p-10*q*q) :
  area (l81 p q)=48*q*q+8*e ∧ area (l82 p q)=48*q*q+8*e ∧
  area (l83 p q)=48*q*q-8*e ∧ area (l84 p q)=48*q*q-8*e ∧
  area (l85 q)=48*q*q ∧ area (l86 q)=48*q*q ∧ area (l87 q)=48*q*q ∧ area (l88 q)=48*q*q := by
  subst e
  simp [area,l81,l82,l83,l84,l85,l86,l87,l88]
  grind

 theorem eight_step_norm (p q : Int) :
  (19*p+60*q)^2-10*(6*p+19*q)^2=p*p-10*q*q := by grind

 theorem eight_step_guards (p q : Int) (hq : 0<q) (hl : 31*q≤10*p) (hh : 10*p≤32*q) :
  q<6*p+19*q ∧ 31*(6*p+19*q)≤10*(19*p+60*q) ∧ 10*(19*p+60*q)≤32*(6*p+19*q) := by omega

 theorem eight_seed : 0<(6:Int) ∧ 31*6≤10*19 ∧ 10*19≤32*6 ∧ 19*19-10*6*6=1 := by decide

-- General Pell conversion and recurrence arithmetic, used in the classification.
theorem discriminant_identity (a b c n m : Int) :
  (2*a*m+b*n)^2-(b*b-4*a*c)*n*n=4*a*(a*m*m+b*m*n+c*n*n) := by grind

theorem norm_preservation (D x y u v : Int) (h : u*u-D*v*v=1) :
  (u*x+D*v*y)^2-D*(v*x+u*y)^2=x*x-D*y*y := by grind

theorem pell_recurrence (D x y u v : Int) (h : u*u-D*v*v=1) :
  v*(u*x+D*v*y)+u*(v*x+u*y)=2*u*(v*x+u*y)-y := by grind

#print axioms six_cuts
#print axioms six_distinct
#print axioms six_area
#print axioms six_step_norm
#print axioms six_step_guards
#print axioms six_cut_integrality
#print axioms six_seed
#print axioms eight_cuts
#print axioms eight_distinct
#print axioms eight_area
#print axioms eight_step_norm
#print axioms eight_step_guards
#print axioms eight_seed
#print axioms discriminant_identity
#print axioms norm_preservation
#print axioms pell_recurrence
end QuadraticTemplates113
