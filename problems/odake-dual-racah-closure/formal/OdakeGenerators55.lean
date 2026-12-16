import Std
namespace OdakeGenerators55
set_option maxHeartbeats 10000000

section QuadraticRemainders
variable {K : Type} [Lean.Grind.CommRing K]

-- Polynomial expressions of arbitrary degree. Coefficients may be in a
-- quotient ring K[t]/Xi: no division or field hypothesis is used here.
inductive Expr (K : Type) where
  | c : K → Expr K
  | x : Expr K
  | add : Expr K → Expr K → Expr K
  | mul : Expr K → Expr K → Expr K

def pAdd (a b : K × K) : K × K := (a.1+b.1,a.2+b.2)
def pMul (s p : K) (a b : K × K) : K × K :=
  (s*a.1*b.1+a.1*b.2+a.2*b.1,a.2*b.2-p*a.1*b.1)

def Expr.rem (s p : K) : Expr K → K × K
  | .c a => (0,a)
  | .x => (1,0)
  | .add f g => pAdd (f.rem s p) (g.rem s p)
  | .mul f g => pMul s p (f.rem s p) (g.rem s p)

def Expr.eval (v : K) : Expr K → K
  | .c a => a
  | .x => v
  | .add f g => f.eval v+g.eval v
  | .mul f g => f.eval v*g.eval v

def Expr.deriv (v : K) : Expr K → K
  | .c _ => 0
  | .x => 1
  | .add f g => f.deriv v+g.deriv v
  | .mul f g => f.deriv v*g.eval v+f.eval v*g.deriv v

def admissible (s p : K) (f : Expr K) : Prop := (f.rem s p).1=0

theorem pairMulAssoc (s p : K) (a b c : K × K) :
    pMul s p (pMul s p a b) c=pMul s p a (pMul s p b c) := by
  apply Prod.ext <;> simp only [pMul] <;> grind

theorem pairMulComm (s p : K) (a b : K × K) : pMul s p a b=pMul s p b a := by
  apply Prod.ext <;> simp only [pMul] <;> grind

theorem pairMulDistrib (s p : K) (a b c : K × K) :
    pMul s p a (pAdd b c)=pAdd (pMul s p a b) (pMul s p a c) := by
  apply Prod.ext <;> simp only [pMul,pAdd] <;> grind

theorem admissibleAdd (s p : K) (f g : Expr K)
    (hf : admissible s p f) (hg : admissible s p g) : admissible s p (.add f g) := by
  simp only [admissible,Expr.rem,pAdd] at *
  grind

theorem admissibleMul (s p : K) (f g : Expr K)
    (hf : admissible s p f) (hg : admissible s p g) : admissible s p (.mul f g) := by
  simp only [admissible,Expr.rem,pMul] at *
  grind

-- The conductor criterion now holds for ALL polynomial multiples, rather
-- than only the scalar remainder test. This is the exact universal quotient.
theorem conductorAll (s p : K) (f : Expr K) :
    (∀ g : Expr K, admissible s p (.mul f g)) ↔ f.rem s p=(0,0) := by
  constructor
  · intro h
    have h1 := h (.c 1)
    have hx := h .x
    simp only [admissible,Expr.rem,pMul] at h1 hx
    apply Prod.ext <;> grind
  · intro h g
    simp only [admissible,Expr.rem,pMul,h]
    grind

theorem conductorTwo (s p : K) (f : Expr K) :
    (admissible s p f ∧ admissible s p (.mul f .x)) ↔
    (∀ g : Expr K, admissible s p (.mul f g)) := by
  rw [conductorAll]
  simp only [admissible,Expr.rem,pMul]
  constructor
  · intro h
    apply Prod.ext <;> grind
  · intro h
    rw [h]
    constructor <;> grind

theorem remainderEval (s p v : K) (hv : v^2=s*v-p) (f : Expr K) :
    f.eval v=(f.rem s p).1*v+(f.rem s p).2 := by
  induction f with
  | c a => simp only [Expr.eval,Expr.rem]; grind
  | x => simp only [Expr.eval,Expr.rem]; grind
  | add f g hf hg => simp only [Expr.eval,Expr.rem,pAdd]; grind
  | mul f g hf hg => simp only [Expr.eval,Expr.rem,pMul]; grind

theorem remainderDifference (s p a b : K) (ha : a^2=s*a-p) (hb : b^2=s*b-p)
    (f : Expr K) : f.eval a-f.eval b=(a-b)*(f.rem s p).1 := by
  have h1 := remainderEval s p a ha f
  have h2 := remainderEval s p b hb f
  grind

-- The repeated-node condition is literally a derivative condition.
theorem repeatedNode (v : K) (f : Expr K) :
    (f.rem (2*v) (v^2)).1=f.deriv v := by
  induction f with
  | c a => rfl
  | x => rfl
  | add f g hf hg => simp only [Expr.rem,Expr.deriv,pAdd,hf,hg]
  | mul f g hf hg =>
    have hv : v^2=(2*v)*v-v^2 := by grind
    have he := remainderEval (2*v) (v^2) v hv f
    have he' := remainderEval (2*v) (v^2) v hv g
    simp only [Expr.rem,Expr.deriv,pMul]
    grind

end QuadraticRemainders

-- Arithmetic of the even/odd jet module at a ramified endpoint.
def a (r : Nat) : Nat := (r+1)/2
def b (r : Nat) : Nat := r/2
def parity (r : Nat) : Nat := r%2

theorem abSplit (r : Nat) : a r=b r+parity r := by
  unfold a b parity
  omega

theorem aPositive (r : Nat) (hr : 0<r) : 0<a r := by
  unfold a
  omega

theorem bZero (r : Nat) (hr : 0<r) : b r=0 ↔ r=1 := by
  unfold b
  omega

theorem parityLe (r : Nat) : parity r≤1 := by unfold parity; omega

theorem oddEvenExponent (r t : Nat) :
    b r+(parity r+b t) = a r+b t := by rw [abSplit]; omega

theorem oddOddExponent (r t : Nat) :
    a t+(b r+(1-parity t)) = 1+b r+b t := by
  have h := parityLe t
  rw [abSplit]
  omega

theorem mixedKilled (r t : Nat) (ht : 0<t) :
    parity r+b t=0 ↔ parity r=0 ∧ t=1 := by
  rw [← bZero t ht]
  omega

theorem oddKilled (r t : Nat) (hr : 0<r) :
    b r+(1-parity t)=0 ↔ r=1 ∧ parity t=1 := by
  have h := parityLe t
  rw [← bZero r hr]
  omega

section TailModule
variable {K : Type} [Lean.Grind.CommRing K]

def tail (i : Nat) (c : K) (j : Nat) : K := if i≤j then c else 0

theorem tailProduct (i j k : Nat) (c d : K) :
    tail i c k*tail j d k=tail (max i j) (c*d) k := by
  unfold tail
  by_cases hi : i≤k <;> by_cases hj : j≤k <;> simp_all <;> grind

theorem tailScale (i k : Nat) (c d : K) : c*tail i d k=tail i (c*d) k := by
  unfold tail
  split <;> grind

def G (r : Nat → Nat) (T : K) (i k : Nat) : K := tail i (T^a (r i)) k
def H (r : Nat → Nat) (T z : K) (i k : Nat) : K := tail i (z*T^b (r i)) k

theorem GG (r : Nat → Nat) (T : K) (i j k : Nat) (h : i≤j) :
    G r T i k*G r T j k=T^a (r i)*G r T j k := by
  unfold G
  rw [tailProduct, Nat.max_eq_right h, tailScale]

theorem GHForward (r : Nat → Nat) (T z : K) (i j k : Nat) (h : i≤j) :
    G r T i k*H r T z j k=T^a (r i)*H r T z j k := by
  unfold G H
  rw [tailProduct, Nat.max_eq_right h, tailScale]

theorem GHBackward (r : Nat → Nat) (T z : K) (i j k : Nat) (h : j≤i) :
    G r T i k*H r T z j k=T^(parity (r i)+b (r j))*H r T z i k := by
  unfold G H
  rw [tailProduct, Nat.max_eq_left h, tailScale]
  have he := oddEvenExponent (r i) (r j)
  rw [abSplit (r i), Lean.Grind.Semiring.pow_add T (b (r i)) (parity (r i)),
    Lean.Grind.Semiring.pow_add T (parity (r i)) (b (r j))]
  congr 1
  grind

theorem HH (r : Nat → Nat) (T z : K) (hz : z*z=T) (i j k : Nat) (h : i≤j) :
    H r T z i k*H r T z j k=T^(b (r i)+(1-parity (r j)))*G r T j k := by
  unfold G H
  rw [tailProduct, Nat.max_eq_right h, tailScale]
  have hp : (b (r i)+(1-parity (r j)))+a (r j)=1+b (r i)+b (r j) := by
    have he := oddOddExponent (r i) (r j)
    omega
  rw [← Lean.Grind.Semiring.pow_add, hp, Lean.Grind.Semiring.pow_add T (1+b (r i)) (b (r j)),
    Lean.Grind.Semiring.pow_add T 1 (b (r i))]
  congr 1
  grind

-- A loop of multiplicity r0 has the extra diagonal generator z*T^r0.
-- Products involving it always have a positive T factor.
theorem loopGExponentPositive (r0 r : Nat) (h : 0<r0) :
    0<r0+parity r := by omega

theorem loopHExponentPositive (r0 r : Nat) (h : 0<r0) :
    0<r0+(1-parity r) := by omega

theorem loopSquare (T z : K) (r0 : Nat) (hz : z*z=T) :
    (z*T^r0)^2=T^(1+r0+r0) := by
  rw [Lean.Grind.Semiring.pow_add T (1+r0) r0, Lean.Grind.Semiring.pow_add T 1 r0]
  grind

end TailModule

-- Count the independent cotangent directions killed by non-T multiples.
-- At each edge at or after the first multiplicity-one edge, exactly one
-- of G_i (odd multiplicity) and H_i (even multiplicity) is killed.
def killG (seen : Bool) (r : Nat) : Bool := (r%2==1) && (seen || r==1)
def killH (seen : Bool) (r : Nat) : Bool := (r%2==0) && seen

def flag (x : Bool) : Nat := if x then 1 else 0

theorem killExclusive (seen : Bool) (r : Nat) : ¬(killG seen r=true ∧ killH seen r=true) := by
  unfold killG killH
  simp
  omega

theorem killCountAt (seen : Bool) (r : Nat) :
    flag (killG seen r)+flag (killH seen r)=flag (seen || r==1) := by
  cases seen <;> unfold flag killG killH <;> simp
  · split <;> simp_all <;> omega
  · split <;> split <;> simp_all <;> omega

def countKilled (seen : Bool) : List Nat → Nat
  | [] => 0
  | r::rs => flag (killG seen r)+flag (killH seen r)+countKilled (seen || r==1) rs

def firstOne : List Nat → Nat
  | [] => 0
  | r::rs => if r==1 then 0 else 1+firstOne rs

theorem firstOneLe (rs : List Nat) : firstOne rs≤rs.length := by
  induction rs with
  | nil => simp [firstOne]
  | cons r rs ih => simp only [firstOne,List.length_cons]; split <;> omega

theorem countKilledSeen (rs : List Nat) : countKilled true rs=rs.length := by
  induction rs with
  | nil => rfl
  | cons r rs ih =>
    rw [countKilled,killCountAt]
    simp only [Bool.true_or,flag,ite_true,ih,List.length_cons]
    omega

theorem countKilledExact (rs : List Nat) : countKilled false rs=rs.length-firstOne rs := by
  induction rs with
  | nil => rfl
  | cons r rs ih =>
    rw [countKilled,killCountAt]
    simp only [Bool.false_or,firstOne,List.length_cons]
    by_cases h : r=1
    · have he : (r==1)=true := by simp [h]
      rw [he,countKilledSeen]
      simp [flag]
      omega
    · have he : (r==1)=false := by simpa using h
      rw [he,ih]
      simp [flag]
      have := firstOneLe rs
      omega

theorem tangentCotangentCount (rs : List Nat) :
    1+2*rs.length-countKilled false rs=1+rs.length+firstOne rs := by
  rw [countKilledExact]
  have := firstOneLe rs
  omega

theorem loopCotangentCount (rs : List Nat) :
    2+2*rs.length-countKilled false rs=2+rs.length+firstOne rs := by
  rw [countKilledExact]
  have := firstOneLe rs
  omega

#print axioms pairMulAssoc
#print axioms pairMulComm
#print axioms pairMulDistrib
#print axioms admissibleAdd
#print axioms admissibleMul
#print axioms conductorAll
#print axioms conductorTwo
#print axioms remainderEval
#print axioms remainderDifference
#print axioms repeatedNode
#print axioms abSplit
#print axioms aPositive
#print axioms bZero
#print axioms parityLe
#print axioms oddEvenExponent
#print axioms oddOddExponent
#print axioms mixedKilled
#print axioms oddKilled
#print axioms tailProduct
#print axioms tailScale
#print axioms GG
#print axioms GHForward
#print axioms GHBackward
#print axioms HH
#print axioms loopGExponentPositive
#print axioms loopHExponentPositive
#print axioms loopSquare
#print axioms killExclusive
#print axioms killCountAt
#print axioms firstOneLe
#print axioms countKilledSeen
#print axioms countKilledExact
#print axioms tangentCotangentCount
#print axioms loopCotangentCount
end OdakeGenerators55
