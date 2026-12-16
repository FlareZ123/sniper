import Std
namespace Q12A20

structure RatN where
  num : Nat
  den : Nat
  deriving Repr

def leR (a b : RatN) : Bool := a.num * b.den <= b.num * a.den
def maxR (a b : RatN) : RatN := if leR a b then b else a
def zeroR : RatN := ⟨0,1⟩
def plusR (a b : RatN) : RatN := ⟨a.num*b.den+b.num*a.den,a.den*b.den⟩
def timesR (a b : RatN) : RatN := ⟨a.num*b.num,a.den*b.den⟩
def subR (a b : RatN) : RatN := ⟨a.num*b.den-b.num*a.den,a.den*b.den⟩
def choose (n k : Nat) : Nat :=
  if k > n then 0 else
  (List.range (min k (n-k))).foldl (fun c i => c*(n-i)/(i+1)) 1

def stripPrimary (q x fuel : Nat) : Nat :=
  match fuel with
  | 0 => x
  | f+1 =>
    let g := Nat.gcd q x
    if g == 1 then x else stripPrimary q (x/g) f

def primaryPart (q n : Nat) : Nat := n / stripPrimary q n n.log2
def primeDivisors (n : Nat) : List Nat :=
  ((List.range (n-1)).map (·+2)).filter (fun p => n%p==0 && !(List.range (p.sqrt-1)).any (fun i => p%(i+2)==0))
def fullPass (m r N q t : Nat) : Bool :=
  (t+1)*N <= (r+1)*primaryPart q N*choose m t

def plotkinLoop (m r N : Nat) (w B fuel : Nat) : Bool :=
  match fuel with
  | 0 => true
  | f+1 =>
    let B' := B*(m-w+1)/w
    if m*(w-r-1) >= w*w then true else
    let D := w*w-m*(w-r-1)
    let K := (B'+N-1)/N
    let b := K*w/m
    let u := K*w%m
    K*D <= m*(r+1) && (m>=3*(r+1) || K<=2) &&
      m*b*(b-1)+2*b*u <= K*(K-1)*(w-r-1) && plotkinLoop m r N (w+1) B' f

def plotkinPass (m r N : Nat) : Bool := plotkinLoop m r N (r+1) N (m/2-r)
def falling (n d : Nat) : Nat := (List.range d).foldl (fun z i => z*(n-i)) 1
def alpha (m r s D d : Nat) : RatN :=
  ⟨(D-d)*falling r d*falling (m-r) d,falling s d*falling (m-s) d⟩

def overlapPass (m r N q t : Nat) : Bool :=
  if t == r then Nat.gcd q N == 1 else
  let g := Nat.gcd q N
  let e := if g == primaryPart 3 g then 3 else 2
  let D := r/2+1
  let s := m/2
  let C : RatN := ⟨e*s*(m-s),m*(m-1)⟩
  let beta := (List.range (D-2)).foldl (fun x i => maxR x (alpha m r s D (i+2))) zeroR
  let loss := plusR beta (timesR C (subR (alpha m r s D 1) beta))
  leR ⟨D,1⟩ (plusR loss ⟨(r-t)*(r+1+2*t),r+1⟩)

def powMod (a e p : Nat) : Nat := (List.range e).foldl (fun x _ => x*a%p) 1
def momentPass (m r N q t : Nat) : Bool :=
  if t != r then true else
  (List.range (r-1)).all fun i =>
    let j := i+1
    (primeDivisors (m-j)).all fun p =>
      if p>r && (m-j)%p==0 && powMod (p-q%p) j p != 1 then
        N%(p*p)==0 && p<=choose (r+j-1) (j-1)
      else true

def passes (m r : Nat) : Bool :=
  let N := choose m r
  let q := m/(r+1)
  let t := m%(r+1)
  fullPass m r N q t && plotkinPass m r N && overlapPass m r N q t && momentPass m r N q t

def survivors (r : Nat) : List Nat :=
  ((List.range (69*r-2)).map (fun i => 2*r+2+i)).filter (fun m => passes m r)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem r4 : survivors 4 = [] := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem r7 : survivors 7 = [245] := by decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem completeBox : ((List.range 64).map (fun i => (i+4,survivors (i+4)))).filter (fun x => !x.2.isEmpty) = [(7,[245])] := by native_decide

def kraw (m r : Nat) (x : Int) : Int :=
  ((List.range (r-1)).foldl (fun (a,b) i => (b,x*b-((i+1)*(m-i):Nat)*a)) (1,x)).2

theorem finalParity : ((List.range 246).all (fun i => kraw 245 7 (2*(i:Int)-245) != 0)) = true := by decide +kernel
theorem finalEven : choose 245 7 % 2 = 0 := by decide +kernel

#print axioms r4
#print axioms r7
#print axioms completeBox
#print axioms finalParity
#print axioms finalEven
end Q12A20
