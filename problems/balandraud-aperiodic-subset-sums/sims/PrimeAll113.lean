import Std

namespace PrimeAll113
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def need (m : Nat) : Nat := (m+1)^2/4+1
def tri (m : Nat) : Nat := m*(m+1)/2
def h (p t : Nat) : Nat :=
  if t <= p-1 then 1+tri t
  else if t <= p+1 then (p*p+1)/2
  else min (tri t) ((p^3+1)/2)
def lam (p c : Nat) : Nat :=
  let q := c/(p-2)
  let s := c%(p-2)
  1+(p-2-s)*(h p q-1)+s*(h p (q+1)-1)

def fac : Nat -> Nat
  | 0 => 1
  | n+1 => (n+1)*fac n

def expNumer (a b n : Nat) : Nat :=
  (List.range (n+1)).foldl (fun s j => s+a^j*b^(n-j)*(fac n/fac j)) 0

def expDenom (b n : Nat) : Nat := b^n*fac n

theorem log_bounds : expNumer 81 25 15 > 25*expDenom 25 15 ∧
    expNumer 7 10 3 > 2*expDenom 10 3 := by decide

def cutoff (p s m : Nat) : Bool :=
  let a := 49*(s-100)*m
  let b := 10*s*p*p
  decide (s*s<=10000*p ∧ m*m<p^5 ∧ 4*expNumer a b 40 > (m+2)^2*expDenom b 40)

theorem small_cutoffs : cutoff 13 360 540 = true ∧ cutoff 17 412 980 = true ∧
    cutoff 19 435 1250 = true ∧ cutoff 23 479 1900 = true := by decide

-- Rational endpoints of increasing collision lower bounds in the large-p proof.
theorem collision_endpoints : 269^2<29*50^2 ∧
    10751477842>4*2666966875 ∧ 784*16*5*80> (4*80+7)*625*21 := by decide

def sparseRow (p m a : Nat) : Bool :=
  let b := max ((p+1)/2) (need a)
  if m<2*p-1 || a=0 || b>=p || 2^a<(p+1)/2 then true
  else decide (b*lam p (m-a)>=need m)
def sparse (p m0 : Nat) : Bool :=
  (List.range m0).all fun m => (List.range (2*p+1)).all fun a => sparseRow p m a

theorem sparse_check : sparse 13 540 = true ∧ sparse 17 980 = true ∧
    sparse 19 1250 = true ∧ sparse 23 1900 = true := by decide

def clog (n d : Nat) : Nat :=
  let t := (n+d-1)/d
  if t<=1 then 0 else (t-1).log2+1

def denseRow (p d m : Nat) : Bool :=
  let M := p^d
  if m=0 || m*m>4*M || need m<=(M+1)/2 then true else
    let D := min (M-1) (need m-1)
    let A := min (14*p*p*clog (M-1) 1) (7*p*p*clog ((M-1)*D) (M-D))
    let u := (5*A+98*m-1)/(98*m)
    let W := u*u+2*((List.range (p/2)).foldl (fun s i => s+(u-(i+1)^2)^2) 0)
    let V := 98*m*u-A
    let dirs := (List.range (d-1)).foldl (fun s i => s+p^i) 0
    decide (98*m*u>A ∧ V*V>98^2*W*(m+4*(p-2)*dirs) ∧ p*lam p (m-(2*p-1))>=need m)
def dense (p d : Nat) : Bool := (List.range (2*p*p+1)).all fun m => denseRow p d m

theorem dense_check : dense 13 3 = true ∧ dense 13 4 = true ∧
    dense 17 3 = true ∧ dense 17 4 = true ∧ dense 19 3 = true ∧ dense 19 4 = true ∧
    dense 23 3 = true ∧ dense 23 4 = true := by decide

-- Selecting all terms on the origin line never loses more than one extra term.
theorem line_loss (a : Nat) : a <= 2*(a*a/4)+1 := by
  by_cases ha : a<=1
  · omega
  · have h : 2*a<=a*a := by
      have := Nat.mul_le_mul_right a (show 2<=a by omega)
      simpa [Nat.mul_comm] using this
    omega

end PrimeAll113

#print axioms PrimeAll113.log_bounds
#print axioms PrimeAll113.small_cutoffs
#print axioms PrimeAll113.collision_endpoints
#print axioms PrimeAll113.sparse_check
#print axioms PrimeAll113.dense_check
#print axioms PrimeAll113.line_loss
