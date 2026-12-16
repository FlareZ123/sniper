import Std
open Lean.Grind
namespace LPPSpectrum59
set_option maxHeartbeats 0
set_option maxRecDepth 100000
variable {K : Type} [Field K]

-- Cross-multiplied identities for u(t)=(t-1)/(t+1).
theorem mobius_doubling (t u v : K)
    (hu : (t+1)*u=t-1) (hv : (t*t+1)*v=t*t-1)
    (ht : t+1≠0) (h2 : (2:K)≠0) : (1+u*u)*v=2*u := by
  have h := congrArg (fun x : K => x*(t+1)) hu
  have h' := congrArg (fun x : K => x*u) hu
  have hsq : (t+1)*(t+1)*u*u=(t-1)*(t-1) := by grind
  have H : (t+1)*(t+1)*((1+u*u)*v-2*u)=0 := by grind
  have Ht : (t+1)*(t+1)≠0 := by grind
  grind

theorem mobius_injective (t s u : K)
    (ht : (t+1)*u=t-1) (hs : (s+1)*u=s-1)
    (h2 : (2:K)≠0) : t=s := by
  have h : (t-1)*(s+1)=(s-1)*(t+1) := by grind
  grind

theorem inverse_pair (t s u v : K)
    (ht : (t+1)*u=t-1) (hs : (s+1)*v=s-1)
    (h : u*u=v*v) (h2 : (2:K)≠0) : t=s ∨ t*s=1 := by
  have hp : (u-v)*(u+v)=0 := by grind
  rcases Field.of_mul_eq_zero hp with ha|hb
  · left
    have huv : u=v := by grind
    subst v
    exact mobius_injective t s u ht hs h2
  · right
    have huv : v= -u := by grind
    subst v
    have h' : (t-1)*(s+1)= -(s-1)*(t+1) := by grind
    grind

-- A=lambda^h/E, v=u^p; these are linked by A*u=v.
theorem root_equiv (u v A E lam : K)
    (hu : u≠0) (he : E≠0) (hl : lam= -u*u) (ha : A*u=v) :
    E*A*(lam-1)= -2*E ↔ (1+u*u)*v=2*u := by
  constructor
  · intro h
    have H : E*(A*(1+u*u)-2)=0 := by grind
    have : A*(1+u*u)=2 := by grind
    grind
  · intro h
    have H : u*(A*(1+u*u)-2)=0 := by grind
    have : A*(1+u*u)=2 := by grind
    grind

-- Exact polynomial arithmetic in F_p[X]/f, f monic; little-endian arrays.
def pmul (p : Nat) (f a b : Array Nat) : Array Nat := Id.run do
  let n := f.size-1
  let mut c := Array.replicate (2*n-1) 0
  for i in [:n] do
    for j in [:n] do
      c := c.set! (i+j) ((c[i+j]!+a[i]!*b[j]!)%p)
  for i in [:n-1] do
    let k := 2*n-2-i
    let z := c[k]!
    for j in [:n] do
      let ij := k-n+j
      c := c.set! ij ((c[ij]!+p-(z*f[j]!)%p)%p)
    c := c.set! k 0
  return c.extract 0 n

def powAux (p : Nat) (f : Array Nat) : Nat → Nat → Array Nat → Array Nat → Array Nat
  | 0, _, _, b => b
  | fuel+1, k, a, b =>
    if k=0 then b else
      powAux p f fuel (k/2) (pmul p f a a) (if k%2=1 then pmul p f b a else b)

def powerX (p : Nat) (f : Array Nat) (k : Nat) : Array Nat :=
  let n:=f.size-1
  powAux p f (Nat.log2 k+1) k ((Array.replicate n 0).set! 1 1) ((Array.replicate n 0).set! 0 1)

def nonscalar (a : Array Nat) : Bool := (a.toList.drop 1).any (· ≠ 0)
def f7 : Array Nat := #[5,4,1]
def f13 : Array Nat := #[2,9,6,5,10,1]
def f31 : Array Nat := #[29,4,25,8,21,12,17,16,13,20,9,24,5,28,1]

theorem projective7 : nonscalar (powerX 7 f7 4)=true := by decide +kernel
theorem projective13 : nonscalar (powerX 13 f13 1)=true := by decide +kernel

def lucas (p a : Nat) (f : List Nat) : Bool :=
  f.foldl (·*·) 1 == p-1 && Nat.powMod a (p-1) p == 1 &&
  f.all (fun l => Nat.powMod a ((p-1)/l) p != 1)
-- If all listed factors are prime, the Lucas test proves that a has order p-1
-- in the units of Z/p and hence p is prime. The factor graph ends at 2.
theorem lucas_chain :
    lucas 3 2 [2]=true ∧ lucas 5 2 [2,2]=true ∧ lucas 7 3 [2,3]=true ∧
    lucas 11 2 [2,5]=true ∧ lucas 13 2 [2,2,3]=true ∧
    lucas 17 3 [2,2,2,2]=true ∧ lucas 19 2 [2,3,3]=true ∧
    lucas 31 3 [2,3,5]=true ∧ lucas 331 3 [2,3,5,11]=true ∧
    lucas 30941 2 [2,2,5,7,13,17]=true ∧
    lucas 71821 2 [2,2,3,3,3,5,7,19]=true ∧
    lucas 11971 10 [2,3,3,5,7,19]=true ∧
    lucas 917087137 5 [2,2,2,2,2,3,7,7,19,31,331]=true := by decide +kernel

theorem factors : (7^2-1)/(7-1)=8 ∧ (13^5-1)/(13-1)=30941 ∧
    (31^14-1)/(31-1)=25231464507359877344 ∧
    25231464507359877344=2^5*71821*11971*917087137 ∧
    (13^4-1)/(13-1)=2380 ∧ (31^13-1)/(31-1)=813918209914834753 := by decide +kernel

-- Irreducibility by the cyclotomic orbit theorem: doubling transitive
-- on inverse pairs of nontrivial m-th roots, m=5,11,29 respectively.
def inverseRep (m a : Nat) : Nat := min (a%m) (m-a%m)
def orbit (m n : Nat) : List Nat := (List.range n).map fun i => inverseRep m (Nat.powMod 2 i m)
theorem orbit7 : orbit 5 2=[1,2] := by decide +kernel
theorem orbit13 : orbit 11 5=[1,2,4,3,5] := by decide +kernel
theorem orbit31 : orbit 29 14=[1,2,4,8,13,3,6,12,5,10,9,11,7,14] := by decide +kernel
#print axioms mobius_doubling
#print axioms mobius_injective
#print axioms inverse_pair
#print axioms root_equiv
#print axioms projective7
#print axioms projective13
#print axioms lucas_chain
#print axioms factors
#print axioms orbit7
#print axioms orbit13
#print axioms orbit31
end LPPSpectrum59
