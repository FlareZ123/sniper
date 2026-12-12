import Std

/-! Independent exact-arithmetic cross checks. Q stores an unnormalized
fraction n/d; the denominators of every expression here are positive.
These are kernel-decided integer cross products, not native_decide or a
formalization of the graph-theoretic metric decomposition. -/
namespace NBEvenMulti
set_option maxRecDepth 10000
set_option maxHeartbeats 0
structure Q where
  n : Int
  d : Int
  deriving Repr

def qi (n : Int) : Q := ⟨n, 1⟩
def frac (n d : Int) : Q := ⟨n,d⟩
def add (x y : Q) : Q := ⟨x.n*y.d+y.n*x.d,x.d*y.d⟩
def sub (x y : Q) : Q := ⟨x.n*y.d-y.n*x.d,x.d*y.d⟩
def mul (x y : Q) : Q := ⟨x.n*y.n,x.d*y.d⟩
def div (x y : Q) : Q := if y.n < 0 then ⟨-x.n*y.d,-x.d*y.n⟩ else ⟨x.n*y.d,x.d*y.n⟩
def le (x y : Q) : Bool := decide (x.n*y.d ≤ y.n*x.d)
def lt (x y : Q) : Bool := decide (x.n*y.d < y.n*x.d)
def eqv (x y : Q) : Bool := decide (x.n*y.d = y.n*x.d)
def qmax (x y : Q) : Q := if le x y then y else x
instance : OfNat Q n where ofNat := qi n
instance : Add Q := ⟨add⟩
instance : Sub Q := ⟨sub⟩
instance : Mul Q := ⟨mul⟩
instance : Div Q := ⟨div⟩

def A (d k : Q) : Q :=
  let z := d+1-k
  let lam := (d-1)/(d-2)
  z*(z-1)/(d*k*(d+1))/(1+d*lam) + z/(z+1)/(1+(k-1)*lam) + k*(k-2)/(d*(z+1)*(d+2))/(1+(d+1)*lam)
def c (d : Q) : Q := (2/3-1/d+A d (d-2))/(d+2)
def M0 (d r : Nat) : Q := if r=0 then 0 else qmax (A (qi d) (qi (2*r))-qi (d+1)*c (qi d)) (qi r*(A (qi d) 2-qi (d+1)*c (qi d)))
def M (d : Nat) (eps : Q) (r : Nat) : Q := qmax (M0 d r) (qi r/qi (d/2-1)*M0 d (d/2-1)-eps)
def h (d : Nat) (eps : Q) (b : Nat) : Q := 1/qi d+c (qi d)-M d eps ((d-b)/2)
def a (d : Nat) : Q := 2/qi d
def alpha (d : Nat) : Q := (1-a d)/2
def w0 (d : Nat) : Q := 2/qi (d+1)
def A0 (d : Nat) : Q := 3/2-w0 d
def sigma (d : Nat) : Q := A0 d/(1+a d)-alpha d-1/(2*(1+a d)*(1+a d))-a d*a d/(2*(1+a d))
def base (d : Nat) : Q := 3-A0 d+alpha d+sigma d
def R (d : Nat) (eps : Q) (r : Nat) : Q := h d eps (2*r)-M d eps r
def bead (d : Nat) (eps w : Q) : Q :=
  let n := qi (d+1)
  let k := (2-n*w)/(2*n*(n-2))
  let sw2 := (n-2)*(n-3)/2*w0 d*w0 d+2*(n-2)*(w0 d+k)*(w0 d+k)+w*w
  let grad := 2*(n-2)*k*k+4/n*((n-1)/n+2*k)
  let Ruv := 2/(n-2)*(1-w)
  3*n*h d eps d-(3-A0 d)-3/2*(sw2+grad)+(1-w)*(w0 d+Ruv/2-3*w/2)
def quad (d : Nat) (eps : Q) : Q := 2*(bead d eps 1+bead d eps 0-2*bead d eps (1/2))
def lin (d : Nat) (eps : Q) : Q := bead d eps 1-bead d eps 0-quad d eps

def checks (d : Nat) (eps charge kappa : Q) : Bool :=
  eqv (M d eps 0) 0 && eqv (M d eps (d/2-1)) (M0 d (d/2-1)) && eqv (h d eps 2) (2/3) &&
  (List.range (d/2)).all (fun i => (List.range (d/2-i)).all (fun j => le (M d eps i+M d eps j) (M d eps (i+j)))) &&
  le (0-2*(1+1/qi (d-2))/(3*(3+2/qi (d-2)))) (M d eps 1) && le (M d eps 1) (c (qi d)) &&
  le (sigma d) (alpha d+a d) && le (sigma d+1/(2*(1+a d)*(1+a d))) (2*(alpha d+a d)) &&
  (List.range (d/2-1)).all (fun j => lt (3*R d eps (j+1)) (base d-charge)) &&
  lt (3*R d eps 1) (base d-2*charge) && lt (alpha d) (bead d eps 0) &&
  lt ((2/qi (d-1))*(0-lin d eps-quad d eps*(2/qi (d-1))/(2*(1+a d)))) kappa &&
  lt (kappa/(2*(1+a d))) charge && lt (kappa/(1+a d)) (1/(6*(1+a d)*(1+a d)))

theorem coeff_24 : eqv (24*c 24) (frac 44826257159 73114634775) = true := by decide
theorem scalar_24 : checks 24 (1/25) (57/1000) (123/1000) = true := by decide
#print axioms coeff_24
#print axioms scalar_24
theorem coeff_26 : eqv (26*c 26) (frac 12798445978 20742028839) = true := by decide
theorem scalar_26 : checks 26 (43/1000) (53/1000) (57/500) = true := by decide
#print axioms coeff_26
#print axioms scalar_26
theorem coeff_32 : eqv (32*c 32) (frac 110534451649 176568409017) = true := by decide
theorem scalar_32 : checks 32 (1/20) (11/250) (93/1000) = true := by decide
#print axioms coeff_32
#print axioms scalar_32
end NBEvenMulti
